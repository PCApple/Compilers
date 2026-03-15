import java.io.FileNotFoundException;
import java.io.PrintStream;
import java.util.HashMap;

import ir.IRException;
import ir.IRPrinter;
import ir.IRRegisterAllocation;
import ir.IRProgram;

public class TestRegAllocation {
    public static void main(String[] args){
        String testIR = args[0];
        String outIR = args[1] + "out_rg.ir";
        String type = args[2];
        
        IRPrinter irPrinter = new IRPrinter(null);
        IRRegisterAllocation regAlloc = null;
        try {
            irPrinter = new IRPrinter(new PrintStream(outIR));
        } catch (FileNotFoundException e) {
            System.out.println("ir is not found");
        }
        
        try {
            regAlloc = new IRRegisterAllocation(testIR, 7, type);
        } catch(IRException e){
            System.out.println(e.getMessage());
        }
        IRProgram program = regAlloc.getProgram();
        irPrinter.printProgram(program);
        HashMap<Integer, HashMap<String, Boolean>> virtualMap = regAlloc.getIsVirtual();
        return;
    }
    
}
