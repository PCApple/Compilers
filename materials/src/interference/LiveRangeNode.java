package interference;

import java.util.ArrayList;

import ir.IRInstruction;

public class LiveRangeNode {
    private String var;
    private ArrayList<IRInstruction> liveInstructions;
    public LiveRangeNode(String var, ArrayList<IRInstruction> liveInstructions)
    {
        this.var = var;
        this.liveInstructions = liveInstructions;
    }
    public LiveRangeNode(String var){
        this(var, new ArrayList<IRInstruction>());
    }
    public String getVar()
    {
        return this.var;
    }
    public ArrayList<IRInstruction> getLiveInstructions()
    {
        return this.liveInstructions;
    }
    public void addLiveInstruction(IRInstruction inst)
    {
        this.liveInstructions.add(inst);
    }


}
