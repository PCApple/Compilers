import java.io.FileNotFoundException;
import java.io.PrintStream;

import ir.IRException;
import ir.IROptimizer;
import ir.IRPrinter;
import ir.IRProgram;

public class MainOptimizer {
    public static void main(String[] args){
        String testIR = args[0];
        String outIR = args[1] + "out_b.ir";
        
        IRPrinter irPrinter = new IRPrinter(null);
        IROptimizer optimizer = null;
        try {
            irPrinter = new IRPrinter(new PrintStream(outIR));
        } catch (FileNotFoundException e) {
            System.out.println("ir is not found");
        }
        
        try {
            optimizer = new IROptimizer(testIR);
        } catch(IRException e){
            System.out.println("ir excpetion");
        }

        IRProgram optimizedProgram = optimizer.getProgram();
        irPrinter.printProgram(optimizedProgram);

    }
}