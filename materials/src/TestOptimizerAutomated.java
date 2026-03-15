import java.io.FileNotFoundException;
import java.io.PrintStream;
import java.io.File;

import ir.IRException;
import ir.IROptimizer;
import ir.IRPrinter;
import ir.IRProgram;

public class TestOptimizerAutomated {
    public static void main(String[] args){
        String testIRFolder = args[0];
        String outIRFolder = args[1];
        File testFolder = new File(args[0]);
        File outFolder = new File(args[1]);
        File fileList[] = testFolder.listFiles();

        for (int i = 0; i < fileList.length; i++){
            IRPrinter irPrinter = new IRPrinter(null);
            IROptimizer optimizer = null;
            
            
            try {
                optimizer = new IROptimizer(fileList[i].getPath());
            } catch(IRException e){
                System.out.println("ir excpetion");
            }
            try {
                irPrinter = new IRPrinter(new PrintStream(args[1] + "/" + fileList[i].getName().replace(".ir", "") + "_out.ir"));
            } catch (FileNotFoundException e) {
                System.out.println("ir is not found");
            }
            IRProgram optimizedProgram = optimizer.getProgram();
            irPrinter.printProgram(optimizedProgram);
        }
        
        
        

        

    }
}