package ir;
import cfg.BasicBlock;
import cfg.CFG;
import ir.operand.IROperand;
import ir.operand.IRVariableOperand;

import java.io.FileNotFoundException;
import java.util.*;

import java.lang.Integer;
public class IROptimizer {
    private IRProgram program;
    private IRReader irReader;
        
    public IROptimizer(String irFile) throws IRException {
        this.irReader = new IRReader();
        try {
            this.program = irReader.parseIRFile(irFile);
        } catch (FileNotFoundException e) {
            System.out.println(irFile + " is not found");
        } catch (IRException p) {
            System.out.println("ir excpetion");
        };
        optimize();
        
    }
    public IRProgram getProgram() {
        return this.program;
    }

    public void optimize() {
        IRProgram newProgram = new IRProgram();
        for (int i = 0; i < program.functions.size(); i++) {
            newProgram.functions.add(optimizeFunction(program, i));

        }
        this.program = newProgram;
    }

    private IRFunction optimizeFunction(IRProgram program, int functionNum) {
        if (program.functions.get(functionNum).instructions.size() == 0) {
            IRFunction newFunction = new IRFunction(program.functions.get(functionNum).name,
                program.functions.get(functionNum).returnType, program.functions.get(functionNum).parameters,
                new ArrayList<IRVariableOperand>(), new ArrayList<IRInstruction>());

            return newFunction;
        }
        IRFunction newFunction = new IRFunction(program.functions.get(functionNum).name,
                program.functions.get(functionNum).returnType, program.functions.get(functionNum).parameters,
                program.functions.get(functionNum).variables, new ArrayList<IRInstruction>());
        //making cfg
        CFG cfg = new CFG(program.functions.get(functionNum));
        
        /*while(!changedList.isEmpty()){ // need to add outlier where the reach instruction is in the current block
            int blockNum = changedList.remove(0);
            ArrayList<Integer> newIn = new ArrayList<Integer>();
            ArrayList<Integer> newOut = new ArrayList<Integer>();
            for (int i = 0; i < cfg.getNumInts(); i++){
                newIn.add(0);
            }
            ArrayList<Integer> oldOut = cfg.getOut(blockNum);
            ArrayList<BasicBlock> predecessors = new ArrayList<BasicBlock>();
            predecessors = cfg.getPredecessors(blockNum);
            //union of all predecessors' out sets to in
            for (int i = 0; i < predecessors.size(); i++) {
                newIn = cfg.union(newIn, cfg.getOut(predecessors.get(i).getBlockID()));
            }
            ArrayList<Integer> diff = cfg.difference(newIn, cfg.getKill(blockNum));
            newOut = cfg.union(cfg.getGen(blockNum), diff);
            cfg.setIn(blockNum, newIn);
            cfg.setOut(blockNum, newOut);
            if (!cfg.compareSets(oldOut, newOut)) {
                List<BasicBlock> children = cfg.getBlock(blockNum).getChildren();
                for (int i = 0; i < children.size(); i++) {
                    if (!changedList.contains(children.get(i).getBlockID()))
                        changedList.add(children.get(i).getBlockID());
                }
            }
        
        }*/
        /*
            CRITICAL
            --------
            - goto
            - br
            - return
            - function call
            - bin_op (global)
            - array store/load (global)
            - label
        
            NON-CRITICAL
            ------------
            - bin_op (local)
            - assign 
         */
        IRInstruction.OpCode[] critOps = { IRInstruction.OpCode.GOTO, IRInstruction.OpCode.BREQ,
                IRInstruction.OpCode.BRNEQ, IRInstruction.OpCode.BRLT, IRInstruction.OpCode.BRLEQ,
                IRInstruction.OpCode.BRGT, IRInstruction.OpCode.BRGEQ, IRInstruction.OpCode.RETURN,
                IRInstruction.OpCode.CALL, IRInstruction.OpCode.CALLR, IRInstruction.OpCode.LABEL,
                IRInstruction.OpCode.ARRAY_STORE, IRInstruction.OpCode.ASSIGN };
        IRInstruction.OpCode[] writeCodes = { IRInstruction.OpCode.ASSIGN, IRInstruction.OpCode.ADD,
                IRInstruction.OpCode.SUB,
                IRInstruction.OpCode.MULT, IRInstruction.OpCode.DIV, IRInstruction.OpCode.AND,
                IRInstruction.OpCode.OR, IRInstruction.OpCode.CALLR, IRInstruction.OpCode.ARRAY_LOAD };
        ArrayList<Integer> workList = new ArrayList<Integer>();
        ArrayList<Integer> markedList = new ArrayList<Integer>();
        //marking critical instructions
        for (int i = 0; i < program.functions.get(functionNum).instructions.size(); i++) {
            if (Arrays.asList(critOps).contains(program.functions.get(functionNum).instructions.get(i).opCode)) {
                if (program.functions.get(functionNum).instructions.get(i).opCode == IRInstruction.OpCode.ASSIGN) {
                    if (program.functions.get(functionNum).instructions.get(i).operands.length == 3) {
                        markedList.add(program.functions.get(functionNum).instructions.get(i).irLineNumber);
                        workList.add(program.functions.get(functionNum).instructions.get(i).irLineNumber);
                    }
                } else {
                    markedList.add(program.functions.get(functionNum).instructions.get(i).irLineNumber);
                    workList.add(program.functions.get(functionNum).instructions.get(i).irLineNumber);
                }

            }
        }
        //running worklist
        while (!workList.isEmpty()) {
            //workList.sort((a, b) -> b-a);
            int instNum = workList.remove(0);
            IRInstruction currInst = null;

            boolean inBlock = false;
            int blockNum = cfg.getBlockForInstruction(instNum);
            //finding current instruction
            BasicBlock currblock = cfg.getBlock(blockNum);
            for (int i = 0; i < currblock.getInstructions().size(); i++) {
                if (instNum == currblock.getInstructions().get(i).irLineNumber) {
                    currInst = currblock.getInstructions().get(i);
                }
            }
            // looking for if the current def is killed locally
            HashMap<String, IRInstruction> lastInst = new HashMap<String, IRInstruction>();
            for (int i = 0; i < currblock.getInstructions().size(); i++) {
                if (currblock.getInstructions().get(i).irLineNumber == instNum) {
                    break;
                }
                IRInstruction curr = currblock.getInstructions().get(i);
                //int currLine = curr.irLineNumber;
                if (Arrays.asList(writeCodes).contains(curr.opCode)) {
                    //checking read operands
                    IROperand[] operands = cfg.findReadOperands(currInst);
                    for (int j = 0; j < operands.length; j++) {
                        if (operands[j] instanceof IRVariableOperand) {
                            String operand = curr.operands[0].toString();
                            String operand2 = operands[j].toString();
                            if (operand.equals(operand2)) {
                                inBlock = true;
                                lastInst.put(operand, currblock.getInstructions().get(i));
                            }
                        }

                    }
                }
            }

            ArrayList<Integer> inSet = cfg.getIn(cfg.getBlockForInstruction(instNum));
            int exhuaustedOperands = currInst.operands.length - 1;
            ArrayList<String> operandsUsed = new ArrayList<String>();
            if (inBlock) {
                for (String key : lastInst.keySet()) {
                    exhuaustedOperands--;
                    operandsUsed.add(key);
                    if (!markedList.contains(lastInst.get(key).irLineNumber)) {
                        markedList.add(lastInst.get(key).irLineNumber);
                        if (!workList.contains(lastInst.get(key).irLineNumber)) {
                            workList.add(lastInst.get(key).irLineNumber);
                        }
                    }

                }

            }
            if (exhuaustedOperands > 0 || !inBlock) {
                for (int i = 0; i < program.functions.get(functionNum).instructions.size(); i++) {
                    IRInstruction jinst = program.functions.get(functionNum).instructions.get(i);
                    int irLineNumber = jinst.irLineNumber;
                    //checking in sets
                    if (cfg.isSet(inSet, irLineNumber) && !markedList.contains(irLineNumber)) {
                        //checking read operands
                        IROperand[] operands = cfg.findReadOperands(currInst);
                        for (int j = 0; j < operands.length; j++) {

                            String operand = operands[j].toString();
                            String operand2 = jinst.operands[0].toString();
                            if (operand.equals(operand2)) {
                                if (operandsUsed.contains(operand)) {
                                    continue;
                                }
                                if (!markedList.contains(irLineNumber)) {
                                    markedList.add(irLineNumber);
                                    if (!workList.contains(irLineNumber)) {
                                        workList.add(irLineNumber);
                                    }
                                }

                            }
                        }

                    }
                }
            }

        }
        //sweeping
        for (int i = 0; i < program.functions.get(functionNum).instructions.size(); i++) {
            IRInstruction inst = program.functions.get(functionNum).instructions.get(i);
            if (markedList.contains(inst.irLineNumber)) {
                newFunction.instructions.add(program.functions.get(functionNum).instructions.get(i));
            }
        }
        //cleaning up variables
        ArrayList<String> usedVariables = new ArrayList<String>();
        for (int i = 0; i < newFunction.instructions.size(); i++) {
            IRInstruction inst = newFunction.instructions.get(i);
            for (IROperand operand : inst.operands) {
                if (operand instanceof IRVariableOperand) {
                    if (!usedVariables.contains(operand.toString())) {
                        usedVariables.add(operand.toString());
                    }
                }
            }
        }
        for (int i = 0; i < newFunction.variables.size(); i++) {
            if (!usedVariables.contains(newFunction.variables.get(i).toString())) {
                newFunction.variables.remove(i);
                i--;
            }
        }
        return newFunction;
    }

}

