package ir;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;

import ir.datatype.IRArrayType;
import ir.datatype.IRIntType;
import ir.operand.IRConstantOperand;
import ir.operand.IRFunctionOperand;
import ir.operand.IRLabelOperand;
import ir.operand.IROperand;
import ir.operand.IRVariableOperand;
import newmips.MIPSLine;
import newmips.MIPSProgram;
import newmips.MIPSOp;
import newmips.operand.Addr;


public class IRInstructionSelection {
    private HashMap<Integer, HashMap<String, Boolean>> virtualMap;

    /* Integer => Function Id to get Hashmap of variable name to stack offset. */
    /* sp := Stack pointer */
    private IRProgram ir_program;
    private HashMap<Integer, HashMap<String, Integer>> spOffsetMap;
    private HashMap<Integer, Integer> vRegSize; // the size needed to allocate for virtual registers for each function
    //public HashMap<Integer, HashMap<String, String>> varToRegMapping;
    private int spVRegOffset; /* positive value */

    private class OpNamesAndMipsLines {
        public String[] op_names;
        public String[] original_op_names;
        public List<MIPSLine> prelim_mips_lines;
        public List<MIPSLine> successory_mips_lines;
        int arr_size; /* For the arr size instr since all constants transform into registers */

        public OpNamesAndMipsLines() {
            op_names = new String[6]; /* e.g.  callr, out, func, in1, in2, in3, in4 */
            for (int i = 0; i < op_names.length; i++) {
                op_names[i] = "";
            }
            original_op_names = new String[6];
            for (int i = 0; i < original_op_names.length; i++) {
                original_op_names[i] = "";
            }
            prelim_mips_lines = new ArrayList<>();
            successory_mips_lines = new ArrayList<>();
            arr_size = 0;
        }

        public int countInitializedOpNames() {
            int count = 0;

            for (int i = 0; i < op_names.length; i++) {
                if (!op_names[i].equals(""))
                    count++;
            }

            return count;
        }
    }

    /*public void mapVarToReg() {
        this.varToRegMapping = new HashMap<Integer, HashMap<String, String>>();
        for (int i = 0; i < ir_program.functions.size(); i++) {
            HashMap<String, String> varToReg = new HashMap<String, String>();
            HashMap<String, Boolean> varToSpill = virtualMap.get(i);

            
            if (varToSpill == null) continue;

            int count = 0;
            for (String var : varToSpill.keySet()) {
                if (!varToSpill.get(var)) {
                    varToReg.put(var, "$t" + count);
                    count++;
                }
            }
            for (String var : varToSpill.keySet()) {
                if (varToSpill.get(var)) {
                    varToReg.put(var, "$t" + count);
                    count++;
                }
            }
            this.varToRegMapping.put(i, varToReg);


        }
    }*/

    public IRInstructionSelection(IRProgram ir_program, HashMap<Integer, HashMap<String, Boolean>> virtualMap)
    {
        this.ir_program = ir_program;
        this.virtualMap = virtualMap;
        spVRegOffset = 0;
    }

    public MIPSProgram select_instructions()
    {
        /* We won't be using `data` and `labels` fields in the MIPSProgram */
        MIPSProgram mips_program = new MIPSProgram(new ArrayList<>(), null, null);
        //mapVarToReg();
        /* Preprocess 1: Find spilled stack pointr offsets for the virtual registers. */
        spOffsetMap = allocateVirtualRegsInStack();

        /* Step 1: Add Data Segment MIPS lines. */
        mips_program.lines.addAll(dataSeg());

        /* Step 2: Add the Text Segment lines */
        mips_program.lines.addAll(textSeg());

        return mips_program;
    }

    List<MIPSLine> dataSeg()
    {
        /* For every local variable array, generate the `.space` MIPSLine to allocate space for the array. */
        List<MIPSLine> data_seg_lines = new ArrayList<>();

        /* Add the .data segment header. */
        MIPSLine dotData = new MIPSLine(MIPSOp.ASM_DIR, ".data");
        data_seg_lines.add(dotData);

        /* For each function... */
        for (int functionId = 0; functionId < ir_program.functions.size(); functionId++) {
            IRFunction function = ir_program.functions.get(functionId);

            /* And for each local variable in this function... */
            for (IRVariableOperand local_var : function.variables) {

                if ((local_var.type) instanceof IRArrayType) {
                    /* Map local var IR array |-> mips data segment array.
                     * 
                     * It could be the case that the array parameter name 
                     * could be the same in N functions. If we did not take into
                     * account of uniqueness, we would have to do "same_arr: .space ..."
                     * under the .data segment header which would result in incorrect MIPS
                     * behavior since the array local variable is supposed to be LOCAL. 
                     * 
                     * e.g. a[3] in IR function main |-> `main_a: .space 12`  
                     */
                    String ir_arr_name = local_var.getName();
                    String unique_arr_name = function.name + "_"
                            + ir_arr_name; /* toString returns the syntatical name (e.g. `a` in `a[100]`) */
                    int num_alloc_bytes = ((IRArrayType) local_var.type).getSize() * 4;
                    String label_i = unique_arr_name + ": .space " + Integer.toString(num_alloc_bytes);

                    Addr addrOp = new Addr(label_i);
                    data_seg_lines.add(new MIPSLine(MIPSOp.ASM_DIR, label_i, addrOp));
                }
            }
        }

        return data_seg_lines;
    }

    private List<MIPSLine> saveCalleeSavedRegisters() {
        List<MIPSLine> lines = new ArrayList<>();
        lines.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -28"));
        for (int i = 0; i < 7; i++) {
            lines.add(new MIPSLine(MIPSOp.SW, "sw $s" + i + ", " + (i * 4) + "($sp)"));
        }
        spVRegOffset += 28;
        return lines;

    }

    private List<MIPSLine> restoreCalleeSavedRegistersAndStackPointer(int func_id) {
        List<MIPSLine> lines = new ArrayList<>();
        lines.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, " + (-this.vRegSize.get(func_id))));
        int fpOffset = - 28;
        for (int i = 0; i < 7; i++) {
            lines.add(new MIPSLine(MIPSOp.LW, "lw $s" + i + ", " + (i * 4 + fpOffset) + "($fp)"));
        }
        lines.add(new MIPSLine(MIPSOp.MOVE, "move $sp, $fp"));
        return lines;
        
    }

    private List<MIPSLine> textSeg()
    {
        List<MIPSLine> text_seg_lines = new ArrayList<>();
        
        /* First, add the `.text` assembler directive */
        text_seg_lines.add(new MIPSLine(MIPSOp.ASM_DIR, ".text"));
        
        /* Second, specify that `main` should be the first label of execution. */
        text_seg_lines.add(new MIPSLine(MIPSOp.ASM_DIR, ".globl main"));

        /* Finally, we get to the meat & potatoes. Map each IR instr to the corresponding
         * set of MIPS instructions.
         */
        for (int i = 0; i < this.ir_program.functions.size(); i++)
        {
            IRFunction ir_func_i = this.ir_program.functions.get(i);
            if (ir_func_i.name.equals("main")) {
                /* Add the function label (e.g. `main:`) */
                text_seg_lines.add(new MIPSLine(MIPSOp.ASM_DIR, ir_func_i.name + ":"));
                List<MIPSLine> textBody = new ArrayList<MIPSLine>();
                textBody.addAll(saveCalleeSavedRegisters());
                textBody.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, " + vRegSize.get(i)));

                for (IRInstruction ir_instr : ir_func_i.instructions) {
                    List<MIPSLine> newLines = map(i, ir_instr);
                    textBody.addAll(newLines);
                }
                //textBody.addAll(restoreCalleeSavedRegistersAndStackPointer());
                textBody.add(new MIPSLine(MIPSOp.LI, "li, $v0, 10"));
                textBody.add(new MIPSLine(MIPSOp.SYSCALL, "syscall")); //exiting main
                for (MIPSLine line : textBody) {
                    line.label = "\t" + line.label; //indenting instructions for readability
                }
                
                text_seg_lines.addAll(textBody);
            }

        }
        for (int i = 0; i < this.ir_program.functions.size(); i++)
        {
            IRFunction ir_func_i = this.ir_program.functions.get(i);
            if (!ir_func_i.name.equals("main")) {
                /* Add the function label (e.g. `main:`) */
                text_seg_lines.add(new MIPSLine(MIPSOp.ASM_DIR, ir_func_i.name + ":"));
                List<MIPSLine> textBody = new ArrayList<MIPSLine>();
                textBody.addAll(saveCalleeSavedRegisters());
                textBody.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, " + vRegSize.get(i)));

                for (IRInstruction ir_instr : ir_func_i.instructions) {
                    List<MIPSLine> newLines = map(i, ir_instr);
                    textBody.addAll(newLines);
                }
                textBody.addAll(restoreCalleeSavedRegistersAndStackPointer(i));
                textBody.add(new MIPSLine(MIPSOp.JR, "jr $ra"));
                for (MIPSLine line : textBody) {
                    line.label = "\t" + line.label; //indenting instructions for readability
                }
                
                text_seg_lines.addAll(textBody);
            }
            
        }

        return text_seg_lines;
    }

    /*
     * 1. In the entrance of a function, save the $si regs. 
     * 2. The caller function moves the $ti regs into the $si regs.
     */



    private HashMap<Integer, HashMap<String, Integer>> allocateVirtualRegsInStack() {
        /* Per function, the stack pointer offset is found for every virtual register. 
           Everytime a virtual register v is found no matter the function, 
           the stack pointer offset is decremented by 4 and name(v) |-> spOffset */

        
        HashMap<Integer, HashMap<String, Integer>> newStackOffset = new HashMap<Integer, HashMap<String, Integer>>();
        this.vRegSize = new HashMap<Integer, Integer>();
        //finding stack;
        for (int i = 0; i < this.ir_program.functions.size(); i++) {
            int currStackOffset = 0;
            int currStackSize = 0;
            HashMap<String, Boolean> currFunctionIsVirtual = virtualMap.get(i);
            HashMap<String, Integer> functionOffset = new HashMap<String, Integer>();

            if (currFunctionIsVirtual == null) continue;

            /* For each local register name (e.g. r0, r1) in function_i */
            for (String var : currFunctionIsVirtual.keySet()) {
                if (!currFunctionIsVirtual.get(var)) {
                    continue; // is a physical register
                }
                currStackSize -= 4;
                functionOffset.put(var, currStackOffset);
                currStackOffset += 4;
            }
            newStackOffset.put(i, functionOffset);
            this.vRegSize.put(i, currStackSize);
        }
        return newStackOffset;
    }

    private List<MIPSLine> map(int func_id, IRInstruction ir_instr)
    {
        List<MIPSLine> res = new ArrayList<>();

        /* No need to initialize the operands since the next step after this is the MIPS Printer which
         * will simply print the label, which is instanstified to be `mips_line`.
        */
        String main_mips_line = "";
        String mips_opcode_str = "";
        // List<MIPSOperand> immediates = getImmidiates(func_id, ir_instr);

        MIPSOp mipOp = MIPSOp.ADD; /* Primarily for debugging purposes. Not super important to distinguish between
                                         ADD vs ADDI since the label/name will be printed. */

        OpNamesAndMipsLines onaml = operandNameMap(func_id, ir_instr);
        res.addAll(onaml.prelim_mips_lines);
        switch (ir_instr.opCode)
        {
            case ASSIGN:
                /* For arrays, assign will just be size(arr) store words.
                 * The single variable assign will just be a variable move.
                 */
                IRVariableOperand var_operand = (IRVariableOperand) ir_instr.operands[0];

                if (var_operand.type instanceof IRArrayType)
                {
                    mipOp = MIPSOp.SW;
                    mips_opcode_str = "sw";
                }
                else if(var_operand.type instanceof IRIntType)
                {
                    mipOp = MIPSOp.ADD;
                    mips_opcode_str = "add";
                }
                else { map_error(";10; Detected assign to have a type other than IRArrayType or IRType." + 
                            " This should not be the case.", ir_instr);
                }
                break;
            case ADD:
                mipOp = MIPSOp.ADD;
                mips_opcode_str = "add";
                break;
            case MULT:
                mipOp = MIPSOp.MUL;
                mips_opcode_str = "mul";
                break;
            case AND: 
                mipOp = MIPSOp.AND;
                mips_opcode_str = "and";
                break;
            case OR:
                mipOp = MIPSOp.OR;
                mips_opcode_str = "or"; 
                break;
            case SUB: 
                mipOp = MIPSOp.SUB;
                mips_opcode_str = "sub";
                break;
            case DIV: 
                /* MIPS does not have a div out, in1, in2, just div in1, in2 and the result 
                 * is stored in assembler registers $hi and $lo. The answer is stored in $lo 
                 * while the remainder is stored in $hi. 
                 * 
                 * A move from $hi to the IR destination would work. 
                 */
                mipOp = MIPSOp.DIV;
                mips_opcode_str = "div";
                break;
            case GOTO:
                mipOp = MIPSOp.J;
                mips_opcode_str = "j";
                break;
            case BREQ:
                mips_opcode_str = "beq";
                mipOp = MIPSOp.BEQ;
                break;
            case BRNEQ:
                mips_opcode_str = "bne";
                mipOp = MIPSOp.BNE;
                break;
            case BRLT:
                mips_opcode_str = "blt";
                mipOp = MIPSOp.BLT;
                break;
            case BRGT:
                mips_opcode_str = "bgt";
                mipOp = MIPSOp.BGT;
                break;
            case BRGEQ:
                mips_opcode_str = "bge";
                mipOp = MIPSOp.BGE;
                break;
            case BRLEQ:
                mips_opcode_str = "ble";
                mipOp = MIPSOp.BLE;
                break;
            case RETURN:
                mips_opcode_str = "jr";
                mipOp = MIPSOp.JR;
                break;
            case CALL:
            case CALLR:
                /* There's a lot going on with CALL and CALLR. It must take account of 
                 * file IO (in MIPS, requires syscall) and calling internal functions (in MIPS, jal).
                 * We will correctly map calls to the next switch case block.
                */
                mips_opcode_str = "jal";
                mipOp = MIPSOp.JAL;
                break;
            case ARRAY_LOAD:
                mips_opcode_str = "lw";
                mipOp = MIPSOp.LW;
                break;
            case ARRAY_STORE:
                mips_opcode_str = "sw";
                mipOp = MIPSOp.SW;
                break;
            case LABEL:
                /* Label has no opcode. Just the operand that denotes the actual label name. */
                mips_opcode_str = "";
                mipOp = MIPSOp.ASM_DIR;
                break;
            default:
                map_error(";7; The map function does not support this opcode. ", ir_instr);
        } 
        
        
        /* 2. Assign the actual mips instruction that does the work of the ir instruction. */
        int num_init_ops = onaml.countInitializedOpNames();

        switch(ir_instr.opCode)
        {
            /* The syntatical structure is preserved when mapping from IR to MIPS. */
            case ADD:
            case SUB:
            case MULT:
            case AND:
            case OR:
                main_mips_line = mips_opcode_str;

                for (int i = 0; i < num_init_ops; i++)
                {
                    if (i == 0)
                        main_mips_line += " " + onaml.op_names[i];
                    else
                        main_mips_line += ", " + onaml.op_names[i];
                }
                res.add(new MIPSLine(mipOp, main_mips_line));
                break;
            case GOTO:
                /* e.g. ir add, out, y, 2 would be in mips:

                        add $t4
                        add $t4, $t2
                        add $t4, $t2, $s0           (note, val($s0) = 2)
                 */

                main_mips_line = mips_opcode_str;

                for (int i = 0; i < num_init_ops; i++)
                {
                    if (i == 0) main_mips_line += " " + this.ir_program.functions.get(func_id).name + "_" +onaml.op_names[i];
                    else main_mips_line += ", " + this.ir_program.functions.get(func_id).name + "_" +onaml.op_names[i];
                }

                res.add(new MIPSLine(mipOp, main_mips_line));
                break;
            case BREQ:
            case BRNEQ:
            case BRLT:
            case BRGT:
            case BRGEQ:
            case BRLEQ:
                main_mips_line = mips_opcode_str + 
                                    " "  + onaml.op_names[1] +
                                    ", " + onaml.op_names[2] +
                                    ", " +this.ir_program.functions.get(func_id).name + "_"+ onaml.op_names[0];

                res.add(new MIPSLine(mipOp, main_mips_line));
                break;
            case LABEL:
                main_mips_line = this.ir_program.functions.get(func_id).name + "_" +onaml.op_names[0] + ":";
                res.add(new MIPSLine(mipOp, main_mips_line));
                break;
            case DIV:
                main_mips_line = mips_opcode_str + 
                                " " + onaml.op_names[1] +
                                ", " + onaml.op_names[2];
                res.add(new MIPSLine(mipOp, main_mips_line));

                /* Result is stored in $low. Move the content of $low to the corresponding IR destination reg. */
                main_mips_line = "mflo " + onaml.op_names[0];
                res.add(new MIPSLine(MIPSOp.ADD, main_mips_line));
                break;
            case ASSIGN:
            case ARRAY_LOAD:
            case ARRAY_STORE:
                if (num_init_ops == 2) /* => single variable case */
                {
                    main_mips_line = mips_opcode_str + /* mips_opcode_str = add */
                                    " " + onaml.op_names[0] +
                                    ", " + "$zero" + 
                                    ", " + onaml.op_names[1];
                    res.add(new MIPSLine(mipOp, main_mips_line));
                } 
                else if (num_init_ops == 3) /* => array assignment case */
                {
                    String reg_to_load_from_or_store_into = "";
                    int num_ele = 0;
                    String arr_name = "";
                    
                    if (ir_instr.opCode == IRInstruction.OpCode.ASSIGN)
                    {
                        reg_to_load_from_or_store_into = onaml.op_names[2];
                        num_ele = onaml.arr_size;
                        arr_name = onaml.op_names[0];
                        Boolean arr_from_param = arr_name.contains("$a");

                        /* array name is of form like main_arr
                        *   
                        * Cannot add the immediate with the array since the address of the
                        * label array cannot be known in instruction selection. So just put
                        * the array into a register $t9 via the `la` instruction. Register $t9
                        * is certainly safe since array assignment and array_store/load
                        * have a maximum of 2 registers ($t7 .. $t8)
                        */
                        
                        if (!arr_from_param)
                        {
                            main_mips_line = "la " + "$t9, " + arr_name;
                            res.add(new MIPSLine(MIPSOp.LA, main_mips_line));

                            arr_name = "$t9";
                        } 
                        

                        for (int i = 0; i < num_ele; i++)
                        {
                            String mips_offset_str = Integer.toString(i * 4);
                            
                            main_mips_line = mips_opcode_str + 
                                        " " + reg_to_load_from_or_store_into +       
                                        ", " + mips_offset_str +                 /* index */
                                        "(" + arr_name + ")";                    /* arr */ 
                            res.add(new MIPSLine(mipOp, main_mips_line));
                        }
                    }
                    else
                    {
                        reg_to_load_from_or_store_into = onaml.op_names[0];
                        num_ele = 1;
                        arr_name = onaml.op_names[1];
                        Boolean arr_from_param = arr_name.contains("$a");

                        /* array name is of form like main_arr
                        *   
                        * Cannot add the immediate with the array since the address of the
                        * label array cannot be known in instruction selection. So just put
                        * the array into a register $t9 via the `la` instruction. Register $t9
                        * is certainly safe since array assignment and array_store/load
                        * have a maximum of 2 registers ($t7 .. $t8)
                        */
                        
                        if (!arr_from_param)
                        {
                            main_mips_line = "la " + "$t9, " + arr_name;
                            res.add(new MIPSLine(MIPSOp.LA, main_mips_line));

                            arr_name = "$t9";
                        } 
                        

                            res.add(new MIPSLine(MIPSOp.ADD,
                                "add $t9," + arr_name + ", " + onaml.op_names[2]));
                            res.add(new MIPSLine(MIPSOp.ADD,
                                    "add $t9, $t9, " + onaml.op_names[2]));
                            res.add(new MIPSLine(MIPSOp.ADD,
                                    "add $t9, $t9, " + onaml.op_names[2]));
                            res.add(new MIPSLine(MIPSOp.ADD,
                                    "add $t9, $t9, " + onaml.op_names[2])); //jank way to make it word                            
                            main_mips_line = mips_opcode_str + 
                                        " " + reg_to_load_from_or_store_into +       
                                        ", " + 0 +                 /* index */
                                        "($t9)";                    /* arr */ 
                            res.add(new MIPSLine(mipOp, main_mips_line));
                    } 

                    /* There's a problem. The array can be a register (if it comes from a parameter)
                     * or it can be a label (if it comes from the local variable). The main mips
                     * line will change depending on which is which.
                     */
                    
                    
                }
                else
                { 
                    map_error("Expected ASSIGN to have 2 or 3 operands" + 
                                "but detected that this is not the case. ", ir_instr); 
                }
                break;
            case RETURN:
                /* The IR RETURN opcode assumes that a value will be returned. In MIPS, 
                 * save the specified IR return register (constants are registers now, remember)
                 * to $v0 (a register that no other instruction will touch.)
                 */
                main_mips_line = "add $v0, $zero, " + onaml.op_names[0];
                res.add(new MIPSLine(MIPSOp.ADD, main_mips_line));
                res.addAll(restoreCalleeSavedRegistersAndStackPointer(func_id));
                main_mips_line = mips_opcode_str + " $ra";
                res.add(new MIPSLine(mipOp, main_mips_line));
                break;
            case CALL:
            {
                /* Assign the $a0..$a3 registers the arguments of this instruction so that
                 * the callee can access them. Also jump to the function label. However, we need
                 * to special case the puti and putc. And we also need to save the caller's
                 * $a0..$a3 registers in case the the caller overrides them and restore them
                 * after the caller's call. We need to push the caller's return address ($ra)
                 * into the stack. 
                 */
                String call_func_name = onaml.op_names[0];
                String spAddi = "addi $sp, $sp, -8";
                res.add(new MIPSLine(MIPSOp.ADDI, spAddi));
                spVRegOffset += 8;
                String fpSave = "sw $fp, 0($sp)";
                res.add(new MIPSLine(MIPSOp.SW, fpSave));
                String raSave = "sw $ra, 4($sp)";
                res.add(new MIPSLine(MIPSOp.SW, raSave));
                //saving sp in fp
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -16"));
                spVRegOffset += 16;
                for (int i = 0; i < 4; i++) {
                    int sp_offset = 4 * i;
                    main_mips_line = "sw $a" + i + ", " + sp_offset + "($sp)";
                    res.add(new MIPSLine(MIPSOp.SW, main_mips_line));
                }
                String moveSp = "move $fp, $sp";
                res.add(new MIPSLine(MIPSOp.MOVE, moveSp));
                //saving temp vals
                for (int i = 0; i < 7; i++) {
                    res.add(new MIPSLine(MIPSOp.MOVE, "move $s" + i + ", $t" + i));
                }
                // do params
                /* 1. Save $a0..$a3 */
                
                // putting params in $a0..$a3
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 24"));
                for (int i = 1; i < onaml.countInitializedOpNames(); i++) {
                    String param = onaml.op_names[i];
                    String[] badParams = { "$t7", "$t8", "$t9" }; //TODO: we need to ignore these since they wont be in the virtual map, might need to what happens if ir var are greater than 7
                    if (virtualMap.get(func_id).get(param) != null && virtualMap.get(func_id).get(param)) {
                        int offset = getStackPointerOffset(func_id, onaml.original_op_names[i]);
                        res.add(new MIPSLine(MIPSOp.LW, "lw $a" + (i - 1) + ", " + offset + "($sp)"));
                    } else if (!param.contains("$")) { // might be an array
                        res.add(new MIPSLine(MIPSOp.LA, "la $a" + (i - 1) + ", " + onaml.op_names[i]));
                    } else {
                        res.add(new MIPSLine(MIPSOp.MOVE, "move $a" + (i - 1) + ", " + onaml.op_names[i]));
                    }
                }
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -24"));
                switch (call_func_name) {
                    // putting ra and fp on the stack
                    case "puti":
                        /* Perform syscall. OS expects the arg to be in $a0. Must save and restore $a0. */
                        //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -4"));
                        //res.add(new MIPSLine(MIPSOp.SW, "sw $a0, 0($sp)"));
                        //spVRegOffset += 4;

                        res.add(new MIPSLine(MIPSOp.ADD, "move $a0, " + onaml.op_names[1]));
                        res.add(new MIPSLine(MIPSOp.ADDI, "addi $v0, $zero, 1"));
                        res.add(new MIPSLine(MIPSOp.SYSCALL, "syscall"));

                        //res.add(new MIPSLine(MIPSOp.ADDI, "lw $a0, 0($sp)"));
                        //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 4"));
                        //spVRegOffset -= 4;

                        break;
                    case "putc":
                        /* Perform syscall */
                        //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -4"));
                        //res.add(new MIPSLine(MIPSOp.SW, "sw $a0, 0($sp)"));
                        //spVRegOffset += 4;

                        res.add(new MIPSLine(MIPSOp.ADD, "move $a0, " + onaml.op_names[1]));
                        res.add(new MIPSLine(MIPSOp.ADDI, "addi $v0, $zero, 11"));
                        res.add(new MIPSLine(MIPSOp.SYSCALL, "syscall"));

                        //res.add(new MIPSLine(MIPSOp.ADDI, "lw $a0, 0($sp)"));
                        //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 4"));
                        //spVRegOffset -= 4;
                        break;
                    default:
                        main_mips_line = mips_opcode_str + " " + call_func_name;
                        res.add(new MIPSLine(MIPSOp.JAL, main_mips_line));
                        break;
                }
                //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 24"));    
                for (int i = 0; i < 4; i++) {
                    int sp_offset = 4 * i;
                    main_mips_line = "lw $a" + i + ", " + sp_offset + "($sp)";
                    res.add(new MIPSLine(MIPSOp.LW, main_mips_line));
                }
                //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -24"));
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 16"));
                spVRegOffset += -16;
                //saving temp vals
                for (int i = 0; i < 7; i++) {
                    res.add(new MIPSLine(MIPSOp.MOVE, "move $t" + i + ", $s" + i));
                }
                
                // restoring fp and ra
                String restoreFp = "lw $fp, 0($sp)";
                res.add(new MIPSLine(MIPSOp.LW, restoreFp));
                String restoreRa = "lw $ra, 4($sp)";
                res.add(new MIPSLine(MIPSOp.LW, restoreRa));
                String spRestore = "addi $sp, $sp, 8";
                res.add(new MIPSLine(MIPSOp.ADDI, spRestore));
                spVRegOffset += -8;
                break;
            }
            case CALLR:
            {
                /* Same as CALL except after the call, put the content from $v0 into the IR
                 * specified register.
                 */
                String callr_func_name = onaml.op_names[1];
                // putting ra and fp on the stack
                String spAddi = "addi $sp, $sp, -8";
                res.add(new MIPSLine(MIPSOp.ADDI, spAddi));
                spVRegOffset += 8;
                String fpSave = "sw $fp, 0($sp)";
                res.add(new MIPSLine(MIPSOp.SW, fpSave));
                String raSave = "sw $ra, 4($sp)";
                res.add(new MIPSLine(MIPSOp.SW, raSave));
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -16"));
                spVRegOffset += 16;
                for (int i = 0; i < 4; i++) {
                    int sp_offset = 4 * i;
                    main_mips_line = "sw $a" + i + ", " + sp_offset + "($sp)";
                    res.add(new MIPSLine(MIPSOp.SW, main_mips_line));
                }
                //saving sp in fp
                String moveSp = "move $fp, $sp";
                res.add(new MIPSLine(MIPSOp.MOVE, moveSp));
                //saving temp vals
                for (int i = 0; i < 7; i++) {
                    res.add(new MIPSLine(MIPSOp.MOVE, "move $s" + i + ", $t" + i));
                }
                // do params
                /* 1. Save $a0..$a3 */
                
                // putting params in $a0..$a3
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 24"));
                for (int i = 2; i < onaml.countInitializedOpNames(); i++) {
                    String param = onaml.op_names[i];
                    String[] badParams = { "$t7", "$t8", "$t9" }; //TODO: we need to ignore these since they wont be in the virtual map, might need to what happens if ir var are greater than 7
                    if (virtualMap.get(func_id).get(param) != null && virtualMap.get(func_id).get(param)) {
                        int offset = getStackPointerOffset(func_id, onaml.original_op_names[i]);
                        res.add(new MIPSLine(MIPSOp.LW, "lw $a" + (i - 2) + ", " + offset + "($sp)"));
                    } else if (!param.contains("$")) { // might be an array
                        res.add(new MIPSLine(MIPSOp.LA, "la $a" + (i - 2) + ", " + onaml.op_names[i]));
                    } else {
                        res.add(new MIPSLine(MIPSOp.MOVE, "move $a" + (i - 2) + ", " + onaml.op_names[i]));
                    }
                }
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -24"));
                switch (callr_func_name) {
                    case "geti":
                        res.add(new MIPSLine(MIPSOp.ADDI, "addi $v0, $zero, 5"));
                        res.add(new MIPSLine(MIPSOp.SYSCALL, "syscall"));
                        break;
                    case "getc":
                        res.add(new MIPSLine(MIPSOp.ADDI, "addi $v0, $zero, 12"));
                        res.add(new MIPSLine(MIPSOp.SYSCALL, "syscall"));
                        break;
                    default:
                        // do jal
                        res.add(new MIPSLine(MIPSOp.JAL, "jal " + callr_func_name));
                        break;
                }
                //clean params
                //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 24"));
                for (int i = 0; i < 4; i++) {
                    int sp_offset = 4 * i;
                    main_mips_line = "lw $a" + i + ", " + sp_offset + "($sp)";
                    res.add(new MIPSLine(MIPSOp.LW, main_mips_line));
                }
                //res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, -24"));
                res.add(new MIPSLine(MIPSOp.ADDI, "addi $sp, $sp, 16"));
                //saving temp vals
                for (int i = 0; i < 7; i++) {
                    res.add(new MIPSLine(MIPSOp.MOVE, "move $t" + i + ", $s" + i));
                }
                spVRegOffset += -16;
                // restoring fp and ra
                String restoreFp = "lw $fp, 0($sp)";
                res.add(new MIPSLine(MIPSOp.LW, restoreFp));
                String restoreRa = "lw $ra, 4($sp)";
                res.add(new MIPSLine(MIPSOp.LW, restoreRa));
                String spRestore = "addi $sp, $sp, 8";
                res.add(new MIPSLine(MIPSOp.ADDI, spRestore));
                spVRegOffset += -8;
                // putting return val into register
                String restoreV0 = "move " + onaml.op_names[0] + ", $v0";
                res.add(new MIPSLine(MIPSOp.MOVE, restoreV0));
                break;
            }              
                
            default: /* do nothing */
                break;
        }

        res.addAll(onaml.successory_mips_lines);

        return res;
    }


    


    /* Returns the MIPS left, middle, and right slot names. This function is for 
     * instructions that must have a constant that must be assigned to a variable because of 
     *      1) The mips instruction only takes registers
     *      2) The immidiate is too big.
     *       
     * If its possible for a tiger IR instruction to have an immidiate then this function is called
     * except for:
     *   - single variable assign
     *  - goto (doesn't even make sense to find an operand for goto)
     *  - return
     *  - call
     *  - callr 
     *  - array_store
     *  - array_load
     * 
     * Returns [mips_left_slot_name, mips_middle_slot_name, mips_right_slot_name]     
     * and the new MIPS supplement mips instructions before the actual branch, mul,      
     * or div instruction.     
     *     
     */
    private OpNamesAndMipsLines operandNameMap(int func_id, IRInstruction ir_instr)
    {
        OpNamesAndMipsLines res = new OpNamesAndMipsLines();
        

        /* Convenience Variables */
        IRFunction func = ir_program.functions.get(func_id);
        IROperand[] operands = ir_instr.operands;



        /* Based on the type of operand, add the corresponding 
           operand names and preliminary & 
           successory Mips lines to `res` */
        int scratchPadRegCount = 0;
        for (int i = 0; i < operands.length; i++)
        {
            if (operands[i] instanceof IRVariableOperand)
            {
                // String var_name = varToRegMapping.get(func_id).get(var_operand.getName());
                // if (var_name == null) {
                //     var_name = var_operand.getName();
                // }

                IRVariableOperand var_operand = (IRVariableOperand) operands[i];
                res.original_op_names[i] = var_operand.getName();
                String var_name = var_operand.getName();

                if (var_operand.type instanceof IRIntType)
                {
                    Boolean var_is_virtual = virtualMap.get(func_id).get(var_name);

                    if (var_is_virtual == null) 
                    {
                        /* => no mapping exists for this variable 
                           => this variable is a parameter of the funciton  
                        */
                        /* Get the index j of $aj */
                        int j = getArrParamIndex(func_id, ir_instr, var_name);

                        res.op_names[i] = "$a" + j;
                    }
                    else if (var_is_virtual)
                    {
                        /* Int register => worry about overflowed virtual registers */

                        /* 1. Assign the name. */
                        res.op_names[i] = scratchPadCountToRegName(scratchPadRegCount);

                        /* 2. Add the necessary preliminary and concluding instructions. */
                        
                        int spOffset = getStackPointerOffset(func_id, var_name);
                        String spOffset_str = Integer.toString(spOffset);
                        String mips_line_str = "";
                        
                        if (i == 0 && Arrays.asList(ir_instr.getDefNames()).contains(var_name)) {
                            /* e.g. sw $t7, -24($sp) */
                            mips_line_str = "sw " + scratchPadCountToRegName(scratchPadRegCount) + ", " + spOffset_str + "($sp)";
                            scratchPadRegCount++;
                            res.successory_mips_lines.add(new MIPSLine(MIPSOp.SW, mips_line_str));
                        } else if (Arrays.asList(ir_instr.getUseNames()).contains(var_name)) {
                            /* e.g. lw $t7, -24($sp) */
                            mips_line_str = "lw " + scratchPadCountToRegName(scratchPadRegCount) + ", " + spOffset_str + "($sp)";
                            scratchPadRegCount++;
                            res.prelim_mips_lines.add(new MIPSLine(MIPSOp.LW, mips_line_str));
                        }
                    } 
                    else /* Variable has a physical register */
                    {   
                        res.op_names[i] = var_name;
                    }
                }
                else if (var_operand.type instanceof IRArrayType)
                {
                    String arr_name = (var_operand).getName();
                    Boolean var_operand_is_param = arrOperandIsInFuncParam(func_id, ir_instr, arr_name);
                    
                    if (var_operand_is_param)
                    {
                        /* Get the index j of $aj */
                        int j = getArrParamIndex(func_id, ir_instr, arr_name);

                        /* Assign the name to be e.g. $a2 if arr in param list is the 3rd parameter. */
                        res.op_names[i] = "$a" + j;
                    }
                    else /* Array operand is a local variable. */
                    {
                        /* Assign the name to be e.g. main_arr1 */
                        String func_name = func.name;
                        res.op_names[i] = func_name + "_" + var_name;
                    }
                }
                else 
                {
                    map_error("Floating point detected when mapping the ir operands to the mips operands. There should be no fp.", ir_instr);
                }
            }
            else if (operands[i] instanceof IRConstantOperand)
            {
                /* A constant is assigned a variable to make implementation simpler (i.e. accounts for immidiates > 16 bits). */
                
                /* 1. Assign the name */
                res.op_names[i] = scratchPadCountToRegName(scratchPadRegCount);
                res.original_op_names[i] = res.op_names[i];
                
                /* 2. Add the constant to reg move instruction. */
                String const_val_str = ((IRConstantOperand)operands[i]).getValueString();
                String move_line = "addi " + scratchPadCountToRegName(scratchPadRegCount) + ", $zero, " + const_val_str; 
                res.prelim_mips_lines.add(new MIPSLine(MIPSOp.ADD, move_line));  

                scratchPadRegCount++;

                /* Special Case. Add the array size for the array assignment ir instr. */
                if (ir_instr.opCode == IRInstruction.OpCode.ASSIGN &&
                    (((IRVariableOperand)operands[0]).type) instanceof IRArrayType &&
                    i == 1) /* we want the 2nd operand, which is the size of assign, arr, SIZE, val*/
                {
                    res.arr_size = Integer.parseInt(const_val_str);
                }   
            }
            else if (operands[i] instanceof IRLabelOperand)
            {
                /* Labels are easy. Just assign the operand_name_i to be the label name. */
                String label_name = ((IRLabelOperand) operands[i]).getName();
                res.op_names[i] = label_name;
                res.original_op_names[i] = label_name;

                /* We are screwed if the label is more than 16 bits since MIPS does not 
                   support a goto imm higher than this. . */
            }
            else if (operands[i] instanceof IRFunctionOperand)
            {
                /* Functions are also easy. Just assign the function name to operand_name_i */
                IRFunctionOperand funcOperand = (IRFunctionOperand) operands[i];
                res.op_names[i] = funcOperand.getName();
                res.original_op_names[i] = funcOperand.getName();
            }
        }

        return res;
    }

    private Boolean arrOperandIsInFuncParam(int func_id, IRInstruction ir_instr, String arr_name)
    {
        IRFunction func = ir_program.functions.get(func_id);
        
        for (IRVariableOperand param: func.parameters)
        {
            String param_arr_name = param.getName();
            if (param_arr_name.equals(arr_name)) return true;
        }

        return false;
    }

    private int getArrParamIndex(int func_id, IRInstruction ir_instr, String arr_name)
    {
        IRFunction func = ir_program.functions.get(func_id);

        for (int i = 0; i < func.parameters.size(); i++)
        {
            IRVariableOperand param = func.parameters.get(i);
            String param_arr_name = param.getName();

            if (param_arr_name.equals(arr_name)) return i;
        }

        map_error("getArrParamIndex assumes the `arr_name` exists in the function's parameters. This is not the case.", ir_instr);

        return -1;
    }

    /* Takes account of the saved arguments on the stack @TODO: */
    int getStackPointerOffset(int func_id, String var_name)
    {
        Boolean var_name_is_mips_reg = var_name.contains("$");
        if (!var_name_is_mips_reg) map_error(var_name + " is not a MIPS register.", null);

        return spOffsetMap.get(func_id).get(var_name);
    }

    String scratchPadCountToRegName(int scratch_pad_count)
    {
        switch (scratch_pad_count)
        {
            case 0:
                return "$t7";
            case 1:
                return "$t8";
            case 2: 
                return "$t9";
            case 3:
                return "$v0";
            case 4:
                return "$v1";
            default:
                map_error("Invalid scratch pad count.", null);
                return "";
        }
    }


    private void map_error(String err_msg, IRInstruction ir_instr)
    {
        System.out.println("Error in the map function: " + err_msg + ir_instr);
        System.exit(1);
    }
    /*private String regBackToVar(int func_id, String reg) {
        List<String> keylist = new ArrayList<String>();
        for (String key : varToRegMapping.get(func_id).keySet()) {
            if (varToRegMapping.get(func_id).get(key).equals(reg)) {
                keylist.add(key);
            }
        }
        if (keylist.size() == 0) {
            System.out.println("Error: no variable mapped to register " + reg);
            return null;
        } else if(keylist.size() > 1) {
            System.out.println("Error: multiple variables mapped to register " + reg);
            return null;
        } else {
            return keylist.get(0);
        }
    }*/
}
