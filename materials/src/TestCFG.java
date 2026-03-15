
import ir.IRException;
import ir.IRPrinter;
import ir.IRProgram;
import ir.IRReader;
import cfg.BasicBlock;
import cfg.CFG;

import java.io.FileNotFoundException;
import java.io.PrintStream;


public class TestCFG {
    public static void main(String [] args){
        String testIR = "src/example.ir";
        String outIR = "src/example.out.ir";
        IRReader irReader = new IRReader();
        IRProgram program = new IRProgram();
        IRPrinter irPrinter = new IRPrinter(null);
        try {
            program = irReader.parseIRFile(testIR);
            irPrinter = new IRPrinter(new PrintStream(outIR));
        } catch (FileNotFoundException e) {
            System.out.println("ir is not found");
        } catch (IRException p) {
            System.out.println("ir excpetion");
        }
        System.out.println("Original IR:");
        irPrinter.printProgram(program);
        CFG cfg = new CFG(program.functions.get(0));
        BasicBlock root = cfg.getRootBlock();
        System.out.println("Root block: " + root.getBlockID());
        //cfg.printCFG();
        


    }
    
}
