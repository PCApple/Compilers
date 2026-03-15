package cfg;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

import ir.IRFunction;
import ir.IRInstruction;
import ir.operand.IRLabelOperand;
import ir.operand.IROperand;
import ir.operand.IRVariableOperand;

public class CFG {
    // We need Block_i to list of line #s mapping
    
    //private IRProgram program;
    private IRFunction function;
    private ArrayList<ArrayList<Integer>> gen;
    private ArrayList<ArrayList<Integer>> kill;
    private ArrayList<ArrayList<Integer>> in;
    private ArrayList<ArrayList<Integer>> out;
    private ArrayList<ArrayList<Integer>> liveIn; 
    private ArrayList<ArrayList<Integer>> liveOut;
    private ArrayList<ArrayList<Integer>> use; 
    private ArrayList<ArrayList<Integer>> def;
    private HashMap<String, Integer> varMap;
    private BasicBlock rootBlock;
    private ArrayList<BasicBlock> blocks;
    private int numInts;
    private int numBlocks;
    private int numVars;
    private int numVarInts;

    private IRInstruction.OpCode[] writeCodes = {IRInstruction.OpCode.ASSIGN, IRInstruction.OpCode.ADD, IRInstruction.OpCode.SUB, 
        IRInstruction.OpCode.MULT, IRInstruction.OpCode.DIV, IRInstruction.OpCode.AND, 
        IRInstruction.OpCode.OR, IRInstruction.OpCode.CALLR, IRInstruction.OpCode.ARRAY_LOAD};
    /** sets up the CFG data structure and generates the gen and kill lists.
     * @param program the IRProgram that the CFG is being generated for
     * @param functionNum the function number of the function that the CFG is being generated for
     */
    public CFG(IRFunction function) {
        //setting up CFG
        this.function = function;
        cleanUpNullInstructions();
        //this.functionNum = functionNum;
        this.numVars = function.variables.size();
        this.numInts = (int) Math.ceil((double) (getMaxIRLineNumber() + 1) / Integer.SIZE);
        this.numVarInts = (int) Math.ceil((double) (this.numVars) / Integer.SIZE);
        //most of the work setting up the cfg data structure
        this.rootBlock = generateBlocks();
        //setting up gen and kill lists
        this.gen = new ArrayList<ArrayList<Integer>>();
        this.kill = new ArrayList<ArrayList<Integer>>();
        this.use = new ArrayList<ArrayList<Integer>>();
        this.def = new ArrayList<ArrayList<Integer>>();
        initVarMap();
        for (int i = 0; i < this.numBlocks; i++) {
            this.def.add(computeDefList(i));
            this.gen.add(computeGenList(i));
            // need gen list for kill list
        }
        for (int i = 0; i < this.numBlocks; i++) {
            this.use.add(computeUEVarList(i));
            this.kill.add(computeKillList(i));
        }
        this.in = new ArrayList<ArrayList<Integer>>();
        this.out = new ArrayList<ArrayList<Integer>>();
        this.liveIn = new ArrayList<ArrayList<Integer>>();
        this.liveOut = new ArrayList<ArrayList<Integer>>();
        initVarMap();
        //init in and out lists
        for (int i = 0; i < this.getNumBlocks(); i++) {
            ArrayList<Integer> newIn = new ArrayList<Integer>();
            ArrayList<Integer> newOut = new ArrayList<Integer>();
            ArrayList<Integer> newLiveIn = new ArrayList<Integer>();
            ArrayList<Integer> newLiveOut = new ArrayList<Integer>();
            for (int j = 0; j < this.numVarInts; j++) {
                newLiveIn.add(0);
                newLiveOut.add(0);
            }
            for (int j = 0; j < this.numInts; j++) {

                newIn.add(0);
                newOut.add(0);
            }
            this.in.add(newIn);
            this.out.add(newOut);
            this.liveIn.add(newLiveIn);
            this.liveOut.add(newLiveOut);
        }
        computeInAndOutList();
        computeLiveInAndOutList();

    }

    private void cleanUpNullInstructions() {
        for (int i = 0; i < this.function.instructions.size(); i++) {
            if (this.function.instructions.get(i) == null) {
                this.function.instructions.remove(i);
                i--;
            }
        }
    }

    /** This method will generate the main CFG structure from the given IRProgram and function number. This really should only be called in the constructor.
     * @return the root block of the CFG structure
     */
    private BasicBlock generateBlocks(){
        BasicBlock root = null;
        ArrayList<BasicBlock> blocks = new ArrayList<BasicBlock>();
        ArrayList<Integer> leaders = new ArrayList<Integer>();
        Map<Integer, ArrayList<BasicBlock>> familyMap = new HashMap<Integer, ArrayList<BasicBlock>>();
        IRInstruction.OpCode[] branchCodes = {IRInstruction.OpCode.BREQ, IRInstruction.OpCode.BRNEQ, IRInstruction.OpCode.BRLT, IRInstruction.OpCode.BRGT, IRInstruction.OpCode.BRLEQ, IRInstruction.OpCode.BRGEQ};
        
        
        /** finding leaders
        * iterates over all the instructions in the function looking for control flow instructions
        * automatically adds the first instruction as a leader
        * if it finds a control flow instruction, it adds the next instruction as a leader and the label destination as a leader
        */
        for (int i = 0; i < this.function.instructions.size(); i++){
            int lineNumber = getInstructionByIndex(i).irLineNumber;
            if (i == 0){
                leaders.add(lineNumber);
            }
            if (Arrays.asList(branchCodes).contains(getInstructionByIndex(i).opCode)){
                if (!leaders.contains(lineNumber+1)){
                    leaders.add(lineNumber+1);
                }
                
                String label = getInstructionByIndex(i).operands[0].toString();
                if (!leaders.contains(getLabelLineNumber(label))){
                    leaders.add(getLabelLineNumber(label)); // need to checkif label is an int
                }
            } else if (getInstructionByIndex(i).opCode == IRInstruction.OpCode.GOTO){
                if (!leaders.contains(getLabelLineNumber(getInstructionByIndex(i).operands[0].toString()))){
                    leaders.add(getLabelLineNumber(getInstructionByIndex(i).operands[0].toString()));
                }
            }
        }


        /** making blocks
        * iterates over the leaders list
        * for each leader, it will add each instruction after the leader until it reaches the next leader or the end of the function.
        * it will then create a new block with the instructions it found and add it to the blocks list
        */

        for (int i = 0; i < leaders.size(); i++)
        {
            ArrayList<IRInstruction> blockInstrustions = new ArrayList<IRInstruction>();
            int j = leaders.get(i);
            do {
                IRInstruction instruction = getInstructionByLineNumber(j);
                if (instruction != null)
                    blockInstrustions.add(instruction);
                j++;
            } while (j <= getMaxIRLineNumber() && !leaders.contains(j));
            //blockInstrustions.removeAll(Collections.singleton(null));
            blockInstrustions.sort((a, b) -> a.irLineNumber - b.irLineNumber);
            BasicBlock newBlock = new BasicBlock(blockInstrustions, new ArrayList<BasicBlock>(), i);
            if (i == 0){
                root = newBlock;
            }
            blocks.add(newBlock);
        }
        // sorting blocks by line number of first instruction
        blocks.sort((a, b) -> a.getInstructions().get(0).irLineNumber - b.getInstructions().get(0).irLineNumber);
        /** finding the parent - child relationships
         * iterates over the blocks list
         * for each block, it will look at the last instruction in the block and determine if it is a cfg opcode
         * if it is a 2 outcom cfg opcode(branch), it will find the label instruction and then find the block that contains that label instruction and the next block and add
         * them to the children list of the current block
         * if it is a 1 outcome cfg opcode(goto), it will find the label instruction and then find the block that contains that label instruction and add it to the children list of the current block
         * if it is not a cfg opcode, it will add the next block to the children list of the current block
         * if there is no next block, it will not add anything to the children list (children list will be empty)
         */

        for (int i = 0; i < blocks.size(); i++){
            ArrayList<BasicBlock> children = new ArrayList<BasicBlock>();
            IRInstruction lastInstruction = blocks.get(i).getInstructions().get(blocks.get(i).getInstructions().size()-1);
            if (lastInstruction.opCode == IRInstruction.OpCode.GOTO){
                IRInstruction labelInstruction = getInstructionByLineNumber(getLabelLineNumber(lastInstruction.operands[0].toString()));
                for (int j = 0; j < blocks.size(); j++){
                    if (blocks.get(j).getInstructions().contains(labelInstruction)){
                        children.add(blocks.get(j));
                    }
                }
            } else if (Arrays.asList(branchCodes).contains(lastInstruction.opCode)){
                children.add(blocks.get(i+1));
                IRInstruction labelInstruction = getInstructionByLineNumber(getLabelLineNumber(lastInstruction.operands[0].toString()));
                for (int j = 0; j < blocks.size(); j++){
                    if (blocks.get(j).getInstructions().contains(labelInstruction)){
                        children.add(blocks.get(j));
                    }
                }
            }
            else {
                if (i < blocks.size()-1)
                    children.add(blocks.get(i+1));
            }
            
            familyMap.put(i, children);
        }
        // adding the children to the blocks
        for (int i = 0; i < leaders.size(); i++){
            for (int j = 0; j < familyMap.get(i).size(); j++){
                blocks.get(i).addChild(familyMap.get(i).get(j));
            }
        }
        this.numBlocks = blocks.size();
        this.blocks = blocks;
        return root;
    }
    
    public ArrayList<Integer> computeGenList(int blockID){
        ArrayList<Integer> genList = new ArrayList<Integer>();
        ArrayList<String> defList = new ArrayList<String>();
        for (int i = 0; i < this.numInts; i++){
            genList.add(0);
        }
        ArrayList<Integer> genLines = new ArrayList<Integer>(); 

        for (int i = getMaxIRLineNumber(); i >=this.rootBlock.getStartLineNumber(); i--) {
            IRInstruction currInstruction = getInstructionByLineNumber(i);
            if (getBlock(blockID).getInstructions().contains(currInstruction)) {
                if (Arrays.asList(writeCodes).contains(currInstruction.opCode)) {
                    if (!defList.contains(currInstruction.operands[0].toString()))
                    {
                        defList.add(currInstruction.operands[0].toString());
                        genLines.add(i);
                    }
                        
                }
            }
        }
        for (int i = 0; i < genLines.size(); i++){
            int intIndex = genLines.get(i) / 32;
            int bitIndex = genLines.get(i) % 32;
            int newInt = genList.get(intIndex) | 1<<bitIndex;
            genList.set(intIndex, newInt);
        }
        
        return genList;
    }
    public ArrayList<Integer> computeKillList(int blockID){
        ArrayList<Integer> killList = new ArrayList<Integer>();
        for (int i = 0; i < this.numInts; i++){
            killList.add(0);
        }
        ArrayList<IRInstruction> genInstructions = new ArrayList<IRInstruction>();
        for (int i = this.rootBlock.getStartLineNumber(); i < getMaxIRLineNumber(); i++) {
            IRInstruction currInstruction = getInstructionByLineNumber(i);
            if (currInstruction == null) {
                continue;
            }
            if (isSet(gen.get(blockID), i)){
                genInstructions.add(currInstruction);
            }
        }
        ArrayList<Integer> killLines = new ArrayList<Integer>();
        for (int i = 0; i < genInstructions.size(); i++){
            IRVariableOperand writeVar = (IRVariableOperand) genInstructions.get(i).operands[0];
            for (int j = this.rootBlock.getStartLineNumber(); j < getMaxIRLineNumber(); j++){
                IRInstruction currentInstruction = getInstructionByLineNumber(j);
                if (currentInstruction == null) {
                    continue;
                }
                if (!getBlock(blockID).getInstructions().contains(currentInstruction)){
                //if (currentInstruction.irLineNumber != genInstructions.get(i).irLineNumber) {
                    if (Arrays.asList(this.writeCodes).contains(currentInstruction.opCode)){
                        if (currentInstruction.operands[0].toString().equals(writeVar.toString())){
                            killLines.add(j);                            
                        }                                                
                    }                    
                }               
            }
            
        }
        for (int i = 0; i < killLines.size(); i++){
            int intIndex = killLines.get(i) / 32;
            int bitIndex = killLines.get(i) % 32;
            int newInt = killList.get(intIndex) | 1<<bitIndex;
            killList.set(intIndex, newInt);
        }
        return killList;
    }

    public void computeInAndOutList() {
        //setting up in and out sets
        for (int i = 0; i < this.getNumBlocks(); i++) {
            //cfg.setIn(i, new ArrayList<Integer>(cfg.getNumInts())); 
            this.setOut(i, this.getGen(i));
        }
        //setting up worklist

        /*for (int i = 0; i < cfg.getNumBlocks(); i++) {
            changedList.add(i);
        }*/
        boolean changed = true;
        while (changed) {
            changed = false;
            ArrayList<Integer> changedList = new ArrayList<Integer>();
            ArrayList<Integer> searched = new ArrayList<Integer>();
            changedList.add(this.getRootBlock().getBlockID());
            while (!changedList.isEmpty()) {
                int blockNum = changedList.remove(0);

                if (!searched.contains(blockNum)) {
                    ArrayList<Integer> newIn = new ArrayList<Integer>();
                    ArrayList<Integer> newOut = new ArrayList<Integer>();
                    for (int i = 0; i < this.getNumInts(); i++) {
                        newIn.add(0);
                    }
                    ArrayList<Integer> oldIn = this.getIn(blockNum);
                    ArrayList<Integer> oldOut = this.getOut(blockNum);
                    for (BasicBlock p : this.getPredecessors(blockNum)) {
                        newIn = this.union(newIn, this.getOut(p.getBlockID()));
                    }
                    newOut = this.union(this.getGen(blockNum), this.difference(newIn, this.getKill(blockNum)));
                    this.setIn(blockNum, newIn);
                    this.setOut(blockNum, newOut);
                    if (!this.compareSets(newOut, oldOut) || !this.compareSets(newIn, oldIn)) {
                        changed = true;
                    }
                    for (BasicBlock child : this.getBlock(blockNum).getChildren()) {
                        changedList.add(child.getBlockID());
                    }
                    searched.add(blockNum);
                }

            }
        }
    }

    private void initVarMap() {
        this.varMap = new HashMap<String, Integer>();
        for (int i = 0; i < this.function.variables.size(); i++) {
            this.varMap.put(this.function.variables.get(i).toString(), i);
        }
    }

    private ArrayList<Integer> computeDefList(int blockID) {
        ArrayList<Integer> defList = new ArrayList<Integer>();
        for (int i = 0; i < this.numVarInts; i++) {
            defList.add(0);
        }
        ArrayList<IRVariableOperand> defVars = new ArrayList<IRVariableOperand>();

        for (int i = getBlock(blockID).getStartLineNumber(); i <= getBlock(blockID).getEndLineNumber() ; i++) {
            IRInstruction currInstruction = getInstructionByLineNumber(i);
            if (currInstruction == null) {
                continue;
            }
            if (Arrays.asList(writeCodes).contains(currInstruction.opCode)) {
                if (!defVars.contains(currInstruction.operands[0])
                        && currInstruction.operands[0] instanceof IRVariableOperand) {
                    defVars.add((IRVariableOperand) currInstruction.operands[0]);
                }
            }
        }
        for (int i = 0; i < defVars.size(); i++) {
            String currVar = defVars.get(i).toString();
            int intIndex = this.varMap.get(currVar) / 32;
            int bitIndex = this.varMap.get(currVar) % 32;
            int newInt = defList.get(intIndex) | 1 << bitIndex;
            defList.set(intIndex, newInt);
        }
        return defList;

    }

    private ArrayList<Integer> computeUEVarList(int blockID) {
        ArrayList<Integer> useList = new ArrayList<Integer>();
        for (int i = 0; i < this.numVarInts; i++) {
            useList.add(0);
        }
        ArrayList<IRVariableOperand> usedVars = new ArrayList<IRVariableOperand>();
        ArrayList<String> defVars = new ArrayList<String>();
        for (int i = getBlock(blockID).getStartLineNumber(); i <= getBlock(blockID).getEndLineNumber() ; i++) {
            IRInstruction currInstruction = getInstructionByLineNumber(i);
            if (currInstruction == null) {
                continue;
            }
            IROperand[] rOperands = findReadOperands(currInstruction);
            for (int j = 0; j < rOperands.length; j++) {
                if (rOperands[j] instanceof IRVariableOperand) {
                    if (!usedVars.contains(rOperands[j]) && !defVars.contains(rOperands[j].toString())) {
                        usedVars.add((IRVariableOperand) rOperands[j]);
                    }
                }
            }
            if (Arrays.asList(writeCodes).contains(currInstruction.opCode)) {
                if (!defVars.contains(currInstruction.operands[0].toString())
                        && currInstruction.operands[0] instanceof IRVariableOperand) {
                    defVars.add(currInstruction.operands[0].toString());
                }
            }
        }
        for (int i = 0; i < usedVars.size(); i++) {
            int intIndex = this.varMap.get(usedVars.get(i).toString()) / 32;
            int bitIndex = this.varMap.get(usedVars.get(i).toString()) % 32;
            int newInt = useList.get(intIndex) | 1 << bitIndex;
            useList.set(intIndex, newInt);
        }
        return useList;

    }

    private void computeLiveInAndOutList() {
        ArrayList<Integer> worklist = new ArrayList<Integer>();
        for (int i = this.numBlocks-1; i >=0 ; i--) {
            worklist.add(i);
        }
        while (!worklist.isEmpty()) {
            int blockNum = worklist.remove(0);
            BasicBlock currBlock = this.getBlock(blockNum);
            ArrayList<Integer> newIn = new ArrayList<Integer>();
            ArrayList<Integer> newOut = new ArrayList<Integer>();
            for (int i = 0; i < this.numVarInts; i++) {
                newIn.add(0);
                newOut.add(0);
            }
            ArrayList<Integer> oldIn = this.liveIn.get(blockNum);
            //ArrayList<Integer> oldOut = this.liveOut.get(blockNum);
            for (BasicBlock p : currBlock.getChildren()) {
                newOut = this.union(newOut, this.liveIn.get(p.getBlockID()));
            }
            newIn = this.union(this.use.get(blockNum),this.difference(newOut, this.def.get(blockNum)));
            this.liveIn.set(blockNum, newIn);
            this.liveOut.set(blockNum, newOut);
            if (!this.compareSets(newIn, oldIn)) {
                for (BasicBlock parent : this.getPredecessors(blockNum)) {
                    if (!worklist.contains(parent.getBlockID())) {
                        worklist.add(parent.getBlockID());
                    }
                }
            }
        }
        return;
    }
    /** returns the maximum ir line number in the function
     * @return the maximum ir line number
     */
    private int getMaxIRLineNumber(){
        int max = 0;
        for (int i = 0; i < this.function.instructions.size(); i++){
            if (getInstructionByIndex(i).irLineNumber > max){
                max = getInstructionByIndex(i).irLineNumber;
            }
        }
        return max;
    }
    /** searches the function for the label and returns the line number of the label
     * @param label String value of the label
     * @return the line number of the label
     */
    private int getLabelLineNumber(String label){
        for (int i = 0; i < function.instructions.size(); i++){

            if (getInstructionByIndex(i).opCode == IRInstruction.OpCode.LABEL){
                IRLabelOperand labelOperand = (IRLabelOperand) getInstructionByIndex(i).operands[0];
                if (labelOperand.getName().equals(label)){
                    return getInstructionByIndex(i).irLineNumber;
                }
            }
        }
        return -1;
    }
    /** returns the instruction at the given index of the function instructions list
     * @param lineIndex the instruction list index
     * @return the instruction at the given index
     */
    private IRInstruction getInstructionByIndex(int lineIndex){
        return this.function.instructions.get(lineIndex);
    }
    /** returns the instruction at the given program line number(different from index)
     * @param lineNumber the line number of the instruction
     * @return the instruction at the given line number
     */
    public IRInstruction getInstructionByLineNumber(int lineNumber){
        for (int i = 0; i < function.instructions.size(); i++){
            if (getInstructionByIndex(i).irLineNumber == lineNumber){
                return getInstructionByIndex(i);
            }
        }
        return null;
    }
    /** returns the block that contains the given instruction
     * @param irLineNumber the line number of the instruction
     * @return the blockID that contains the given instruction
     */
    public int getBlockForInstruction(int irLineNumber){
        for (int i = 0; i < this.numBlocks; i++){
            if (getBlock(i).getStartLineNumber() <= irLineNumber && getBlock(i).getEndLineNumber() >= irLineNumber){
                return i;
            }
        }
        return -1;
    }
    /**
     * returns the genrated rootblock of the control flow graph
     * @return the root block of the control flow graph
     */
    public BasicBlock getRootBlock(){
        return this.rootBlock;
    }
    public int getNumBlocks(){
        return this.numBlocks;
    }
    public int getNumInts(){
        return this.numInts;
    }
    public HashMap<String, Integer> getVarMap(){
        return this.varMap;
    }
    public ArrayList<BasicBlock> getBlocks(){
        return this.blocks;
    }
   
    
    // getters and setters
    public ArrayList<Integer> getGen(int blockID){ return this.gen.get(blockID); }
    public ArrayList<Integer> getKill(int blockID){ return this.kill.get(blockID); }
    public ArrayList<Integer> getIn(int blockID){ return this.in.get(blockID); }
    public ArrayList<Integer> getOut(int blockID){ return this.out.get(blockID); }
    public void setGen(int blockID, ArrayList<Integer> gen){ this.gen.set(blockID, gen); }
    public void setKill(int blockID, ArrayList<Integer> kill){ this.kill.set(blockID, kill); }
    public void setIn(int blockID, ArrayList<Integer> in){ this.in.set(blockID, in); }
    public void setOut(int blockID, ArrayList<Integer> out){ this.out.set(blockID, out); }
    public ArrayList<Integer> getLiveIn(int blockID){ return this.liveIn.get(blockID); }
    public ArrayList<Integer> getLiveOut(int blockID){ return this.liveOut.get(blockID); }
    
    /** tool for set math. returns the union of two sets
     * @return the union of sets a and b
     */
    private ArrayList<Integer> union(ArrayList<Integer> a, ArrayList<Integer> b){
        ArrayList<Integer> union = new ArrayList<Integer>();
        for (int i = 0; i < a.size(); i++){
            union.add(a.get(i) | b.get(i));
        }
        return union;
    }
    /** tool for set math. returns the difference of two sets
     * @return the difference of sets a and b
     */
    private ArrayList<Integer> difference(ArrayList<Integer> a, ArrayList<Integer> b){
        ArrayList<Integer> difference = new ArrayList<Integer>();
        for (int i = 0; i < a.size(); i++){
            difference.add(a.get(i) & ~b.get(i));
        }
        return difference;
    }
    /** returns the number of basic blocks in the function
     * @return the number of basic blocks
     */
     

    private BasicBlock getBasicBlockHelper(BasicBlock currBlock, int blockID, ArrayList<Integer> searched){
        if (currBlock.getBlockID() == blockID){
            return currBlock;
        } else if (currBlock.getChildren().size() == 0){
            return null;
        } else {
            for (int i = 0; i < currBlock.getChildren().size(); i++){
                BasicBlock child = currBlock.getChildren().get(i);
                BasicBlock result = null;
                if (!searched.contains(child.getBlockID())) {
                    searched.add(child.getBlockID());
                    result = getBasicBlockHelper(child, blockID, searched);
                }
                if (result != null){
                    return result;
                }
            }
            return null;
        }
    }

    public BasicBlock getBlock(int blockID) {
        ArrayList<Integer> searched = new ArrayList<Integer>();
        BasicBlock currBlock = this.rootBlock;
        return getBasicBlockHelper(currBlock, blockID, searched);

    }
    public IROperand[] findReadOperands(IRInstruction inst) {
        ArrayList<IROperand> readOperands = new ArrayList<IROperand>();
        IRInstruction.OpCode[] oneOperand = {IRInstruction.OpCode.ASSIGN};
        IRInstruction.OpCode[] twoOperand = { IRInstruction.OpCode.ADD, IRInstruction.OpCode.SUB,
                IRInstruction.OpCode.MULT, IRInstruction.OpCode.DIV, IRInstruction.OpCode.BRLT,
                IRInstruction.OpCode.BRGT, IRInstruction.OpCode.BRLEQ, IRInstruction.OpCode.BRGEQ,
                IRInstruction.OpCode.BREQ, IRInstruction.OpCode.BRNEQ, IRInstruction.OpCode.AND,
                IRInstruction.OpCode.OR};
        IRInstruction.OpCode[] oneOperandAtZero = { IRInstruction.OpCode.GOTO, IRInstruction.OpCode.RETURN };
        if (Arrays.asList(oneOperand).contains(inst.opCode)) {
            readOperands.add(inst.operands[1]);
        } else if (Arrays.asList(twoOperand).contains(inst.opCode)) {
            readOperands.add(inst.operands[1]);
            readOperands.add(inst.operands[2]);
        } else if (Arrays.asList(oneOperandAtZero).contains(inst.opCode)) {
            readOperands.add(inst.operands[0]);
        } else if (inst.opCode == IRInstruction.OpCode.ARRAY_STORE) {
            readOperands.add(inst.operands[0]);
            if (inst.operands[2] instanceof IRVariableOperand)
                readOperands.add(inst.operands[2]);
        }else if (inst.opCode == IRInstruction.OpCode.CALL) {
            for (int i = 1; i < inst.operands.length; i++) {
                readOperands.add(inst.operands[i]);
            }
        } else if (inst.opCode == IRInstruction.OpCode.CALLR) {
            for (int i = 2; i < inst.operands.length; i++) {
                readOperands.add(inst.operands[i]);
            }
        } else if (inst.opCode == IRInstruction.OpCode.ARRAY_LOAD){
            readOperands.add(inst.operands[2]);
        }
        return readOperands.toArray(new IROperand[readOperands.size()]);        
    }

    public ArrayList<BasicBlock> hashSetToArrayList(HashSet<BasicBlock> hashSet) {
        ArrayList<BasicBlock> arrayListBlocks = new ArrayList<>();
        for (BasicBlock block: hashSet) {
            arrayListBlocks.add(block);
        }
        return arrayListBlocks;
    }    
    // 0 => predecessors && 1 => searched blockes
    public ArrayList<HashSet<BasicBlock>> DFS(BasicBlock block, int blockID, HashSet<BasicBlock> searched) { // DFS needs to be fixed, blocks are not a tree.`
        // Base Case. Hit leaf code => return.
        final int PRED_IDX = 0;
        final int SEARCHED_IDX = 1;

        searched.add(block);

        ArrayList<HashSet<BasicBlock>> res = new ArrayList<>();
        for (int i = 0; i < 2; i++) {
            res.add(new HashSet<>());
        }

        if (block.getChildren().isEmpty()) {
            res.add(PRED_IDX, new HashSet<BasicBlock>());
            res.add(SEARCHED_IDX, searched);
            return res;
        }

        for (BasicBlock child : block.getChildren()) {
            if (!searched.contains(child)) {
                ArrayList<HashSet<BasicBlock>> child_i_result = DFS(child, blockID, searched);

                // Add work of grandchildren.
                res.get(PRED_IDX).addAll(child_i_result.get(PRED_IDX));
                res.get(SEARCHED_IDX).addAll(child_i_result.get(SEARCHED_IDX));

                // Add work of current block. 
                if (iAmAPredecessor(child, blockID)) {
                    res.get(PRED_IDX).add(block);
                }
            }
        }

        return res;
    }
    
    
    public boolean iAmAPredecessor(BasicBlock child_block, int blockID) {
        return blockID == child_block.getBlockID();
    }
    public ArrayList<BasicBlock> getPredecessors(int blockID) {
        ArrayList<BasicBlock> predecessors = new ArrayList<BasicBlock>();
        for (int i = 0; i < this.getNumBlocks(); i++){
            BasicBlock currBlock = this.getBlock(i);
            List<BasicBlock> children = currBlock.getChildren();
            for (BasicBlock child : children){
                if (child.getBlockID() == blockID){
                    predecessors.add(currBlock);
                }
            }
        }
        return predecessors;
    }
    
    public boolean isSet(ArrayList<Integer> set, int index) {
        int intIndex = index / 32;
        int bitIndex = index % 32;
        int shift = (1 << bitIndex);
        boolean result = (set.get(intIndex) & shift) != 0;
        return result;
    }
    public boolean compareSets(ArrayList<Integer> a, ArrayList<Integer> b){
        if (a.size() != b.size()){
            return false;
        }
        for (int i = 0; i < a.size(); i++) {
            int aval = a.get(i);
            int bval = b.get(i);
            if (aval != bval){
                return false;
            }
        }
        return true;
    }    
}
