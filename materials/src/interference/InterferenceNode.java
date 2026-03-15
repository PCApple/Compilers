package interference;

import java.util.ArrayList;

public class InterferenceNode {
    public String nodeID;
    public int color; // -1 means not colored yet
    public ArrayList<InterferenceNode> neighbors;
    public InterferenceNode(String nodeID, int color, ArrayList<InterferenceNode> neighbors)
    {
        this.nodeID = nodeID;
        this.color = color;
        this.neighbors = neighbors;
    }
    public InterferenceNode(String nodeID, int color) {
        this.nodeID = nodeID;
        this.color = color;
        this.neighbors = new ArrayList<InterferenceNode>();
    }
    public InterferenceNode(String nodeID)
    {
        this.nodeID = nodeID;
        this.color = -1;
        this.neighbors = new ArrayList<InterferenceNode>();
    }
    public void addNeighbor(InterferenceNode node)
    {
        this.neighbors.add(node);
    }
    public void setColor(int color)
    {
        this.color = color;
    }
    public int getColor()
    {
        return this.color;
    }
    public String getNodeID()
    {
        return this.nodeID;
    }
    public ArrayList<InterferenceNode> getNeighbors()
    {
        return this.neighbors;
    }
    public String toString(){
        return "Node " + this.nodeID + " with color " + this.color + " and neighbors " + this.neighbors;
    }
    

    
}
