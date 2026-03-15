package cfg;

import java.util.List;
import ir.IRInstruction;

public class BasicBlock { 
    private List<IRInstruction> instructions;
    private List<BasicBlock> children;
    private int blockID;   

    public BasicBlock(List<IRInstruction> instructions, List<BasicBlock> children, int blockID)
    {
        this.instructions = instructions;
        this.children = children;
        this.blockID = blockID;
    }

    public void addChild(BasicBlock block)
    {
        this.children.add(block);
    }
    
    public int getStartLineNumber()
    {
        int min = Integer.MAX_VALUE;
        for (IRInstruction i: instructions) 
        {
            if (i.irLineNumber < min) { min = i.irLineNumber; }
        }
        return min;
    }
    public int getEndLineNumber()
    {
        int max = 0;
        for (IRInstruction i: instructions){
            if (i.irLineNumber >= max){
                max = i.irLineNumber;
            }
            
        }
        return max;
    }
    public int getBlockID()
    {
        return this.blockID;
    }
    public String toString()
    {
        String s = "Block " + this.blockID + " (";
        for (IRInstruction i: instructions)
        {
            s += i.irLineNumber + ", ";
        }
        s += ")";
        return s;
    }
    public List<BasicBlock> getChildren()
    {
        return this.children;
    }
    public List<IRInstruction> getInstructions()
    {
        return this.instructions;
    }
}
