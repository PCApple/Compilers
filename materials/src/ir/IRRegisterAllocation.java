package ir;

import java.io.FileNotFoundException;
import java.lang.IllegalArgumentException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import cfg.BasicBlock;
import cfg.CFG;
import interference.InterferenceGraph;
import interference.InterferenceNode;
import interference.LiveRangeNode;
import ir.datatype.IRArrayType;
import ir.operand.IROperand;
import ir.operand.IRVariableOperand;

public class IRRegisterAllocation {
    private IRProgram program;
    private HashMap<Integer, HashMap<String, Boolean>> isVirtual;
    private int maxRegs;
    private List<HashMap<Integer, String>> functionIdToArrayLocalVarMappings;
    

    public IRRegisterAllocation(String irFile, int maxRegs, String type) throws IRException, IllegalArgumentException {
        IRReader reader = new IRReader();
        isVirtual = new HashMap<Integer, HashMap<String, Boolean>>();
        try {
            this.program = reader.parseIRFile(irFile);
        } catch (FileNotFoundException e) {
            System.out.println("ir reading exception");
        }
        if (this.maxRegs > 7) {
            throw new IllegalArgumentException("Illegal Argument Exception: Max Registers is larger than 7");
        }
        this.maxRegs = maxRegs;

        if (type.equals("naive")) {
            allocateNaive();
        } else if (type.equals("greedy")) {
            allocateInterBlock();
        } else {
            throw new IllegalArgumentException("type passed in is not valid: " + type);
        }

    }

    public List<HashMap<Integer, String>> getArrayLocalVars()
    {
        return functionIdToArrayLocalVarMappings;
    }

    private void allocateNaive() {
        
        List<IRFunction> newFunctions = new ArrayList<IRFunction>();
        for (int i = 0; i < program.functions.size(); i++) {
            if (program.functions.get(i).instructions.size() == 0) { // ignoring empty functions
                newFunctions.add(program.functions.get(i));
                continue;
            }
            ArrayList<String> paramNames = new ArrayList<String>();
            for (IRVariableOperand param : program.functions.get(i).parameters) {
                paramNames.add(param.getName());
            }
            IRFunction function = program.functions.get(i);
            CFG cfg = new CFG(function);
            HashMap<String, Integer> varMap = cfg.getVarMap();
            HashMap<String, Boolean> isVirtual = new HashMap<String, Boolean>();
            for (IRInstruction inst : function.instructions) {
                IROperand[] operands = inst.operands;
                for (int j = 0; j < operands.length; j++) {
                    if (operands[j] instanceof IRVariableOperand) {
                        IRVariableOperand varOp = (IRVariableOperand) operands[j];
                        if (paramNames.contains(varOp.getName()) || varOp.type instanceof IRArrayType) {
                            continue;
                        }
                        String newVar = "$t" + varMap.get(varOp.getName());
                        IROperand newOp =
                                new IRVariableOperand(varOp.type, newVar, varOp.getParent());
                        operands[j] = newOp;
                    }
                }
                inst.operands = operands;
            }
            /*List<IRVariableOperand> newParams = new ArrayList<IRVariableOperand>();
            for (IRVariableOperand param : function.parameters) {
                String newVarName = "$t" + varMap.get(param.getName());
                newParams.add(new IRVariableOperand(param.type, newVarName, param.getParent()));
            }
            function.parameters = newParams;*/
            List<IRVariableOperand> newVars = new ArrayList<>();
            for (IRVariableOperand var : function.variables) {
                if (paramNames.contains(var.getName()) || var.type instanceof IRArrayType) {
                    newVars.add(var);
                    continue;
                }
                String newVarName = "$t" + varMap.get(var.getName());
                newVars.add(new IRVariableOperand(var.type, newVarName, var.getParent()));
            }
            function.variables = newVars;
            for (IRVariableOperand var : function.variables) {
                if (paramNames.contains(var.getName())|| var.type instanceof IRArrayType) {
                    continue;
                }
                isVirtual.put(var.getName(), true);
            }
            this.isVirtual.put(i, isVirtual);
            newFunctions.add(function);


        }
        this.program.functions = newFunctions;    
    }

    private void allocateInterBlock() {
        List<IRFunction> newFunctions = new ArrayList<IRFunction>();

        for (int i = 0; i < program.functions.size(); i++) {
            IRFunction function = program.functions.get(i);

            if (function.instructions.size() == 0) { // ignoring empty functions
                newFunctions.add(function);
                continue;
            }

            newFunctions.add(allocate(function, i));
        }

        this.program.functions = newFunctions;
    }

    private IRFunction allocate(IRFunction function, int functionID) {
        ArrayList<String> paramNames = new ArrayList<String>();
            for (IRVariableOperand param : function.parameters) {
                paramNames.add(param.getName());
            }
        HashMap<String, Boolean> isVirtual = new HashMap<String, Boolean>();
        InterferenceGraph ig = new InterferenceGraph(function);
        // fixing instructions
        for (IRInstruction inst : function.instructions) {
            for(int i = 0; i < inst.operands.length; i++) {
                IROperand operand = inst.operands[i];
                if (operand instanceof IRVariableOperand) {
                    IRVariableOperand varOp = (IRVariableOperand) operand;
                    if (paramNames.contains(varOp.getName()) || varOp.type instanceof IRArrayType) {
                        continue;
                    }
                    for (InterferenceNode iNode : ig.getNodes()) {
                        if (iNode.getNodeID().equals(varOp.toString())){
                            String newVar = "$t" +iNode.getColor();
                            IRVariableOperand newVarOp = new IRVariableOperand(varOp.type, newVar, inst);
                            inst.operands[i] = newVarOp;
                        }
                    }
                                            
                }
            }
        }
        // finding new parameters
        /*List<IRVariableOperand> newParams = new ArrayList<IRVariableOperand>();
        for (IRVariableOperand parameter : function.parameters) {
            for (InterferenceNode iNode : ig.getNodes()) {
                if (iNode.getNodeID().equals(parameter.toString())){
                    String newVar = "$t" +iNode.getColor();
                    IRVariableOperand newVarOp = new IRVariableOperand(parameter.type, newVar, parameter.getParent());
                    newParams.add(newVarOp);
                }
            }
        }
        function.parameters = newParams;*/
        // finding new variables
        List<IRVariableOperand> newVars = new ArrayList<IRVariableOperand>();
        for (IRVariableOperand variable : function.variables) {
            if (paramNames.contains(variable.getName())) {
                newVars.add(variable);
                continue;
            }
            if (variable.type instanceof IRArrayType) {
                newVars.add(variable);
                continue;
            }
            for (InterferenceNode iNode : ig.getNodes()) {
                if (iNode.getNodeID().equals(variable.toString())){
                    String newVar = "$t" +iNode.getColor();
                    boolean inNewVars = false;
                    for (IRVariableOperand newVarOp : newVars) {
                        if (newVarOp.toString().equals(newVar)) {
                            inNewVars = true;
                        }
                    } if (inNewVars) continue;
                    IRVariableOperand newVarOp = new IRVariableOperand(variable.type, newVar, variable.getParent());
                    newVars.add(newVarOp);
                }
            }
        }
        function.variables = newVars;
        //finding virtual vars
        HashMap<String, Integer> varCount = new HashMap<String, Integer>();
        /*for (IRInstruction inst : function.instructions) {
            ArrayList<String> seenVars = new ArrayList<String>();
            for(int i = 0; i < inst.operands.length; i++) {
                IROperand operand = inst.operands[i];
                if (operand instanceof IRVariableOperand && !seenVars.contains(operand.toString())) {
                    IRVariableOperand varOp = (IRVariableOperand) operand;
                    if (paramNames.contains(varOp.getName()) || varOp.type instanceof IRArrayType) {
                        continue;
                    }
                    Integer count = varCount.get(operand.toString());
                    if (count == null) count = 1;
                    else count++;
        
                    varCount.put(operand.toString(), count);
                    seenVars.add(operand.toString());
                }
            }
        }*/
        InterferenceGraph newIG = new InterferenceGraph(function);
        ArrayList<LiveRangeNode> liveRangeList = newIG.getLiveRangeList();
        for (LiveRangeNode lrNode : liveRangeList) {
            String varName = lrNode.getVar();
            int count = lrNode.getLiveInstructions().size();
            varCount.put(varName, count);
        }

        ArrayList<String> allocatedVars = new ArrayList<String>();
        for (int i = 0; i < maxRegs; i++) {
            int max = 0;
            String maxVar = "";
            for (IRVariableOperand varOperand : function.variables) {
                if (paramNames.contains(varOperand.getName()) || varOperand.type instanceof IRArrayType) {
                    continue;
                }
                if (allocatedVars.contains(varOperand.toString())) continue;
                Integer count = varCount.get(varOperand.toString());
                if (count == null) count = 0;
                if (count > max) {
                    max = count;
                    maxVar = varOperand.toString();
                }
            }
            if (maxVar.equals("")) break;
            isVirtual.put(maxVar, false);
            allocatedVars.add(maxVar);
        }
        for(int i = 0; i < function.variables.size(); i++) {
            IRVariableOperand varOp = function.variables.get(i);
            if (paramNames.contains(varOp.getName())|| varOp.type instanceof IRArrayType) {
                continue;
            }
            if (allocatedVars.contains(varOp.toString())){
                continue;
            } else {
                isVirtual.put(varOp.toString(), true);
            }                
        } 
        this.isVirtual.put(functionID, isVirtual);

        return function;
    }
    public HashMap<Integer, HashMap<String, Boolean>> getIsVirtual() {
        return isVirtual;
    }
    public IRProgram getProgram() {
        return program;
    }

}
