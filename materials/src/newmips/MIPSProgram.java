package newmips;

import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;

import newmips.operand.Addr;
import newmips.operand.Imm;
import newmips.operand.MIPSOperand;
import newmips.operand.Register;

public class MIPSProgram {
    //following format from old MIPSProgram
    public ArrayList<MIPSLine> lines;
    public Map<Integer,Integer> data;
    public Map<String, Integer> labels;

    public MIPSProgram(ArrayList<MIPSLine> lines, Map<Integer, Integer> data,
        Map<String, Integer> labels) {
            this.lines = lines;
            this.data = data;
            this.labels = labels;
        }

        public void printLabels() {
            for (String label : labels.keySet()) {
                System.out.println(label + " -> " + Integer.toHexString(labels.get(label)));
            }
        }

}
