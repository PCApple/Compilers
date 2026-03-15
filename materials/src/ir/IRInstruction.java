package ir;

import ir.operand.IROperand;

public class IRInstruction {
    
    public enum OpCode {
        ASSIGN,
        ADD, SUB, MULT, DIV, AND, OR,
        GOTO,
        BREQ, BRNEQ, BRLT, BRGT, BRLEQ, BRGEQ,
        RETURN,
        CALL, CALLR,
        ARRAY_STORE, ARRAY_LOAD,
        LABEL;

        @Override
        public String toString() {
            return name().toLowerCase();
        }
    }

    public OpCode opCode;

    public IROperand[] operands;

    public int irLineNumber;

    public IRInstruction() {}

    public IRInstruction(OpCode opCode, IROperand[] operands, int irLineNumber) {
        this.opCode = opCode;
        this.operands = operands;
        this.irLineNumber = irLineNumber;
    }

    public String toString() {
        String result = "Line " + irLineNumber + ": " + opCode.toString();
        for (IROperand operand : operands) {
            result += " " + operand.toString();
        }
        return result;
    }

    public String[] getDefNames() {
        String[] newOperands;
        switch (this.opCode) {
            case ASSIGN:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case ADD:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case SUB:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case MULT:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case DIV:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case AND:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case OR:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case CALLR:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case ARRAY_LOAD:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            default:
                newOperands = new String[0];
        }
        return newOperands;

    }

    public String[] getUseNames() {
        String[] newOperands;
        switch (this.opCode) {
            case ASSIGN:
                if (this.operands.length > 2) {
                    newOperands = new String[2];
                    newOperands[0] = this.operands[1].toString();
                    newOperands[1] = this.operands[2].toString();
                } else {
                    newOperands = new String[1];
                    newOperands[0] = this.operands[1].toString();
                }
                break;
            case ADD:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            case SUB:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            case MULT:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            case DIV:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            case AND:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            case OR:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            case GOTO:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case BREQ:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case BRNEQ:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case BRLT:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case BRGT:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case BRGEQ:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case BRLEQ:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case RETURN:
                newOperands = new String[1];
                newOperands[0] = this.operands[0].toString();
                break;
            case CALL:
                newOperands = new String[this.operands.length];
                for (int i = 0; i < this.operands.length; i++) {
                    newOperands[i] = this.operands[i].toString();
                }

                break;
            case CALLR:
                newOperands = new String[this.operands.length - 1];
                for (int i = 1; i < this.operands.length; i++) {
                    newOperands[i - 1] = this.operands[i].toString();
                }
                break;
            case ARRAY_STORE:
                newOperands = new String[3];
                newOperands[0] = this.operands[0].toString();
                newOperands[1] = this.operands[1].toString();
                newOperands[2] = this.operands[2].toString();
                break;
            case ARRAY_LOAD:
                newOperands = new String[2];
                newOperands[0] = this.operands[1].toString();
                newOperands[1] = this.operands[2].toString();
                break;
            default:
                newOperands = new String[0];
        }
        return newOperands;
    }
    

}
