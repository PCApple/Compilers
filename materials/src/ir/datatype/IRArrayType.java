package ir.datatype;

import java.util.Map;
import java.util.HashMap;

public class IRArrayType extends IRType {

    private static Map<IRType, Map<Integer, IRArrayType>> instances = new HashMap<>();

    private IRType elementType;
    private String name;
    private int size;

    private IRArrayType(IRType elementType, String name, int size) {
        this.elementType = elementType;
        this.size = size;
        this.name = name;
    }

    public static IRArrayType get(IRType elementType, int size) {
        return instances
                .computeIfAbsent(elementType, k -> new HashMap<>())
                .computeIfAbsent(size, k -> new IRArrayType(elementType,"", size));
    }

    public IRType getElementType() {
        return elementType;
    }

    public int getSize() {
        return size;
    }

    public String getName() { return this.name; }

    @Override
    public String toString() {
        return String.format("%s[%d]", name, size);
    }

    public void setName(String name)
    {
        this.name = name;
    }


}
