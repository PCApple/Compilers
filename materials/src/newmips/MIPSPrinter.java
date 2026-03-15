package newmips;

import java.io.PrintStream;

public class MIPSPrinter {
    private PrintStream ps;

    public MIPSPrinter(PrintStream ps) {
        this.ps = ps;
    }

    public void printProgram(MIPSProgram program) {
        for (MIPSLine line : program.lines) {
            ps.println(line);
        }
    }
}
