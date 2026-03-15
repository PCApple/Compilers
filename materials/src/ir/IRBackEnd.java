package ir;

import java.io.FileNotFoundException;
import java.io.PrintStream;

import ir.IRInstruction;
import newmips.MIPSPrinter;
import newmips.MIPSProgram;
import newmips.MIPSReader;


public class IRBackEnd 
{
    public static void main (String[] args) throws IllegalArgumentException, IRException, FileNotFoundException
    {
        String input_ir_file = args[0];
        String reg_alloc_mode = args[1];    
        String output_dir = args[2] + "out.s";        /* Java program expects args[2] to include the directory without the mips file appended */
        MIPSProgram mips_program;
        
        /* Perfrom register allocation. */
        IRRegisterAllocation virtual_map = new IRRegisterAllocation(input_ir_file, 7, reg_alloc_mode);

        // System.out.println("args[0] " + args[0] + " args[1] " + args[1] + " args[2] " + args[2]);

        /* Perform instruction selection. */
        IRInstructionSelection mipsSelector 
            = new IRInstructionSelection(virtual_map.getProgram(), virtual_map.getIsVirtual());
        mips_program = mipsSelector.select_instructions();

        /* Print the mips program into a file specified by output_dir */
        MIPSPrinter mips_printer = new MIPSPrinter(new PrintStream(output_dir));
        mips_printer.printProgram(mips_program);

    }
}
