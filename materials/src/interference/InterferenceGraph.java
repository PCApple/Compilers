package interference;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;

import cfg.BasicBlock;
import cfg.CFG;
import ir.IRFunction;
import ir.IRInstruction;
import ir.datatype.IRArrayType;
import ir.operand.IROperand;
import ir.operand.IRVariableOperand;

public class InterferenceGraph {
    private IRFunction function;
    private ArrayList<InterferenceNode> nodes;
    private CFG cfg;
    private ArrayList<LiveRangeNode> LiveRangeList;
    private IRInstruction.OpCode[] writeCodes = {IRInstruction.OpCode.ASSIGN, IRInstruction.OpCode.ADD, IRInstruction.OpCode.SUB, 
        IRInstruction.OpCode.MULT, IRInstruction.OpCode.DIV, IRInstruction.OpCode.AND, 
        IRInstruction.OpCode.OR, IRInstruction.OpCode.CALLR, IRInstruction.OpCode.ARRAY_LOAD};
    public InterferenceGraph(IRFunction function) {
        nodes = new ArrayList<InterferenceNode>();
        this.function = function;
        cfg = new CFG(function);
        buildLiveRangeList();
        buildInterferenceGraph();
        colorGraph();

    }
    private void buildInterferenceGraph() {
        HashMap<String, Integer> indexMap = new HashMap<String, Integer>();
        for (LiveRangeNode node : LiveRangeList) {
            InterferenceNode newNode = new InterferenceNode(node.getVar());
            nodes.add(newNode);
            indexMap.put(node.getVar(), nodes.size() - 1);
        }
        for (LiveRangeNode node : LiveRangeList) {
            for (LiveRangeNode comparedNode : LiveRangeList) {
                if (node.getVar() == comparedNode.getVar())
                    continue;
                
                for (IRInstruction nodeInst : node.getLiveInstructions()) {
                    for (IRInstruction comparedNodeInst : comparedNode.getLiveInstructions()) {
                        if (nodeInst.irLineNumber == comparedNodeInst.irLineNumber){
                            int indexNode = indexMap.get(node.getVar());
                            int indexComp = indexMap.get(comparedNode.getVar());
                            boolean inNeighbors = false;
                            for (InterferenceNode neighbor : nodes.get(indexNode).getNeighbors()) {
                                if (neighbor.nodeID == comparedNode.getVar()) {
                                    inNeighbors = true;
                                    break;
                                }
                            }
                            if (!inNeighbors)
                                nodes.get(indexNode).addNeighbor(nodes.get(indexComp));
                        }
                            
                    }
            
                }
            }
            
        }
        return;

    }
    private void buildLiveRangeList() {
        LiveRangeList = new ArrayList<LiveRangeNode>();
        //init vars, building index map
        HashMap<String, Integer> indexMap = new HashMap<String, Integer>(); // maps var name to index in LiveRangeList
        for (IRVariableOperand var : function.variables) {
            boolean isParamOrArray = false;
            for (IRVariableOperand param : function.parameters) {
                if (param.toString().equals(var.toString()) || var.type instanceof IRArrayType)
                    isParamOrArray = true;
            }
            if (isParamOrArray)
                continue;
            LiveRangeList.add(new LiveRangeNode(var.toString()));
            indexMap.put(var.toString(), LiveRangeList.size() - 1);
        }
        
        int numBlocks = cfg.getNumBlocks();
        HashMap<String, Integer> varMap = cfg.getVarMap(); // includes params
        ArrayList <Integer> searched = new ArrayList<Integer>();
        ArrayList<BasicBlock> worklist = new ArrayList<BasicBlock>();
        worklist.add(cfg.getRootBlock());
        
        while (searched.size() < numBlocks) {
            BasicBlock block = worklist.remove(0);
            int blockID = block.getBlockID();
            if (searched.contains(blockID)) {
                continue;
            }
            searched.add(block.getBlockID());
            ArrayList<Integer> liveIn = cfg.getLiveIn(blockID);
            ArrayList<Integer> liveOut = cfg.getLiveOut(blockID);
            // finding vars that are live in and live out and adding all instructions to their live range
            ArrayList<Integer> inAndOut = new ArrayList<Integer>(); // variables that are both live in and live out
            ArrayList<Integer> inNotOut = new ArrayList<Integer>(); // variables that are live in but not live out
            ArrayList<Integer> notInOut = new ArrayList<Integer>(); // variables that are not live in but are live out
            ArrayList<Integer> notInNotOut = new ArrayList<Integer>(); // variables that are not live in and not live out
            int bitmask = (1<<(varMap.size()))-1;
            for (int i = 0; i < liveIn.size(); i++){
                inAndOut.add((liveIn.get(i) & liveOut.get(i))&bitmask);
                inNotOut.add((liveIn.get(i) & ~liveOut.get(i))&bitmask);
                notInOut.add((~liveIn.get(i) & liveOut.get(i))&bitmask);
                notInNotOut.add((~liveIn.get(i) & ~liveOut.get(i))&bitmask);
            }
            for (String var : varMap.keySet()) {
                IRVariableOperand varKeyOperand = null;
                for (IRVariableOperand functionVariable : function.variables) {
                    if (functionVariable.toString().equals(var))
                        varKeyOperand = functionVariable;
                }
                boolean isParamOrArray = false;
                if (varKeyOperand.type instanceof IRArrayType){
                    isParamOrArray = true;
                }

                for (IRVariableOperand param : function.parameters) {
                    if (param.toString().equals(var))
                        isParamOrArray = true;
                }
                if (isParamOrArray)
                    continue;
                int varID = varMap.get(var);
                if (cfg.isSet(inAndOut, varID)) {
                    for (IRInstruction inst : block.getInstructions()) {
                        LiveRangeList.get(indexMap.get(var)).addLiveInstruction(inst); // adding all instructions to the live range
                    }
                }
                int lastUse = -1;
                if (cfg.isSet(inNotOut, varID)){
                    for (int i = block.getEndLineNumber(); i >= block.getStartLineNumber(); i--) {
                        IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                        IROperand[] readOperands = cfg.findReadOperands(currInst);
                        boolean found = false;
                        for (IROperand varOp : readOperands) {
                            if (varOp instanceof IRVariableOperand && varOp.toString().equals(var)) {
                                lastUse = i;
                                found = true;
                                break;
                            }
                        }
                        if (found) {
                            break;
                        }
                    }
                    if (lastUse != -1) {
                        for (int i = block.getStartLineNumber(); i <= lastUse; i++) {
                            IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                            LiveRangeList.get(indexMap.get(var)).addLiveInstruction(currInst);
                        }
                    }
                    continue; 
                }
                
                int firstDef = -1;
                if (cfg.isSet(notInOut, varID)) {
                    for (int i = block.getStartLineNumber(); i <= block.getEndLineNumber(); i++) {
                        IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                        if (Arrays.asList(writeCodes).contains(currInst.opCode)) {
                            if (currInst.operands[0] instanceof IRVariableOperand
                                    && currInst.operands[0].toString().equals(var)) {
                                firstDef = i;
                                break;
                            }
                        }
                    }
                    if (firstDef != -1) {
                        for (int i = firstDef; i <= block.getEndLineNumber(); i++) {
                            IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                            LiveRangeList.get(indexMap.get(var)).addLiveInstruction(currInst);
                        }
                    }
                    continue;
                }
                
                if (cfg.isSet(notInNotOut, varID)) {
                    int firstLine = -1;
                    int lastLine = -1;
                    for (int i = block.getStartLineNumber(); i <= block.getEndLineNumber(); i++) {
                        IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                        if (Arrays.asList(writeCodes).contains(currInst.opCode)) {
                            if (currInst.operands[0] instanceof IRVariableOperand && currInst.operands[0].toString().equals(var)) {
                                firstLine = i;
                                break;
                            }
                        }
                    }
                    for (int i = block.getEndLineNumber(); i>= block.getStartLineNumber(); i--) {
                        IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                        IROperand[] readOperands = cfg.findReadOperands(currInst);
                        boolean found = false;
                        for (IROperand varOp : readOperands){
                            if (varOp instanceof IRVariableOperand && varOp.toString().equals(var)){
                                lastLine = i;
                                found = true;
                                break;
                            }
                        }
                        if (found){
                            break;
                        }
                    }
                    if (firstLine != -1 && lastLine == -1) { // I assume lastLine cannot be -1 if firstLine is not -1 (p sure this is true assuming livein is correct for parameters)
                        IRInstruction cInstruction = cfg.getInstructionByLineNumber(firstLine);
                        LiveRangeList.get(indexMap.get(var)).addLiveInstruction(cInstruction);
                    } else if (firstLine == -1 && lastLine == -1) {
                        continue;
                    } else {
                        for (int i = firstLine; i <= lastLine-1; i++) {
                            IRInstruction currInst = cfg.getInstructionByLineNumber(i);
                            LiveRangeList.get(indexMap.get(var)).addLiveInstruction(currInst);
                        }
                    }
                }
            }
            for (BasicBlock child : block.getChildren()) {
                if (!searched.contains(child.getBlockID())) {
                    worklist.add(child);
                }
            }    
        }
        return;
    }
    private void colorGraph(){
        for (InterferenceNode node : nodes) {
            ArrayList<Integer> usedColors = new ArrayList<Integer>();
            for (InterferenceNode neighbor : node.neighbors) {
                if (neighbor.color != -1) {
                    usedColors.add(neighbor.color);
                }
            }
            for (int i = 0; i < function.variables.size(); i++) {
                if (!usedColors.contains(i)) {
                    node.color = i;
                    break;
                }
            }
        }
        return;
    }
    public ArrayList<InterferenceNode> getNodes() {
        return nodes;
    }

    public InterferenceNode getNodeByVar(String var) {
        for (InterferenceNode node : nodes) {
            if (node.nodeID.equals(var)) {
                return node;
            }
        }
        return null;
    }
    public ArrayList<LiveRangeNode> getLiveRangeList() {
        return LiveRangeList;
    }
}

