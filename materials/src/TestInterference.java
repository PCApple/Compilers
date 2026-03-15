import java.io.FileNotFoundException;
import java.io.PrintStream;

import interference.InterferenceGraph;
import ir.IRException;
import ir.IRPrinter;
import ir.IRProgram;
import ir.IRReader;

public class TestInterference {
    public static void main(String[] args) {
        String testIR = args[0];
        
        IRProgram program = null;
        IRReader irReader = new IRReader();
        InterferenceGraph ig = null;
        
        try {
            program = irReader.parseIRFile(testIR);
        } catch (FileNotFoundException e) {
            System.out.println("ir is not found");
            throw new RuntimeException();
        } catch (IRException p) {
            System.out.println("ir excpetion");
            throw new RuntimeException();
        }
        ig = new InterferenceGraph(program.functions.get(0));

    }
}