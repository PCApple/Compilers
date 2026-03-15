#!/usr/bin/env python3
'''
    Tiger IR Optimizer
        - is a script that can be used to build, test, and run our optimizer
'''

import os
import argparse as ap
import test
from datetime import datetime
from colorama import Fore

SCRIPT_NAME = "tiro"
SRC_PATH = "./materials/src/"
BUILD_DIR_PATH = "./materials/build/"
# MIPS_INTERPRETER_PATH = "mips-interpreter/src/main/java/"
OUT_DIR_PATH_DEFAULT = "./materials/out/"
TIMESTAMP_FRMT = "%m/%d/%Y %-I:%M:%-S %p" # https://www.geeksforgeeks.org/python-strftime-function/#:~:text=Directive,Output%20Format
REG_ALLOC_MODE_NAIVE = "naive"
REG_ALLOC_MODE_GREEDY = "greedy"

PROGRAM_DESCRIPTION = "Tiger IR Optimizer (tigo)."
GENERAL_OPTIONS_DESCRIPTION = "Note, all options rebuild the java files by default." + \
                              "Add the '-nb' option to not build to any of the options (except for build option of course)."
HELP_INPUT_IR_PATH = "Path for the input ir path (name included). e.g. ./materials/example/example.ir (from inside project dir)"
HELP_IR_OUTPUT_PATH = f"Path for the output ir path (name NOT included). By default, it is {OUT_DIR_PATH_DEFAULT} e.g. ./materials/out/"
HELP_MIPS_OUTPUT_PATH = f"Path for the output mips path (name NOT included). By default, it is {OUT_DIR_PATH_DEFAULT} e.g. ./materials/out/"
HELP_INTERPRETER_OUTPUT = f"Path for the standard out of the input IR run-time (name NOT included). By default, it is {OUT_DIR_PATH_DEFAULT} e.g. ./materials/out/"
HELP_BUILD_OPTION = f"Builds all java files located in {SRC_PATH}"
HELP_INTERPRET_OPTION = f"Runs the interpreter given input ir path. Directs standard output to {OUT_DIR_PATH_DEFAULT} and console"
HELP_TEST_OPTION = "Runs all tests given the optimized quicksort and sqrt input ir path (name included)." + \
                    f"Directs standard output to {OUT_DIR_PATH_DEFAULT} and console."
HELP_OPTIMIZER_OPTION = "Runs the optimizer given input ir path. " + \
                        "Optionally, you can specify the output ir directory after the input ir path." + \
                        f"By default, optimizer output is in {OUT_DIR_PATH_DEFAULT}. The name will alwalys be out_b.ir"
HELP_NB_OPTION = "Do not build in this mode."
HELP_MIPS_INTERPRET_OPTION = f"Runs the specified MIPS program given by the argument. (e.g. ./tiro.py -m ./hello.s)"
HELP_INSTRUCTION_SELECTION_OPTION = f"Runs instruction selection and reg allocation on a given ir file" + \
                                      "and outputs a register concise mips file using the naive or greedy approach " + \
                                      "(e.g. ./tiro.py -s ./my_ir_file.ir --greedy). Optionally, the output directory path" + \
                                      "can be specified with `--ir_output_path`. By default, it is {OUT_DIR_PATH_DEFAULT}."
HELP_NAIVE_OPTION = f"Naive spills every register"
HELP_GREEDY_OPTION = f"Greedy performs Chaitin-Briggs's algorithm."                                     

""" ___________________________________________________________________________________________________"""
""" __________________________       IMPLEMENTATION OF OPTIONS     ____________________________________"""
            
def build(verbose: bool = True):
    if (verbose):
        script_print("Building...")
        
    create_dir(BUILD_DIR_PATH, verbose)
    
    
    syscall_ok = True
    syscall_ok = syscall_ok and not os.system(f"find {SRC_PATH} -name '*.java' > {BUILD_DIR_PATH}sources.txt")
    syscall_ok = syscall_ok and not os.system(f"javac -d {BUILD_DIR_PATH} @{BUILD_DIR_PATH}sources.txt")
    
    if (not syscall_ok): 
        script_print(f"Build run fail {redify(':(')}")
        return
    
    if (verbose):
        script_print("Build run success")
    
def interpret(input_ir_path: str, should_build: bool = True, verbose: bool = True):
    if (should_build):
        build()
    
    create_dir(OUT_DIR_PATH_DEFAULT, verbose)
    create_file_enumerate("intepreter_out")
    
    if (verbose):
        script_print("Running the interpreter...")
        script_print("Note, if nothing happens for a while, the TIGER IR program is waiting to recieve geti from std in.")
    
    syscall_ok = not os.system(f"java -cp {BUILD_DIR_PATH} IRInterpreter {input_ir_path}")
    
    if (not syscall_ok):
        # print()
        script_print(f"Interpreter run fail {redify(':(')}")
        return
    
    if (verbose):
        # print()
        script_print("Interpreter run success")
        
def mips_interpret(mips_file_path: str, should_build: bool = True, verbose: bool = True):
    if (should_build):
        build(verbose)
        
    create_dir(OUT_DIR_PATH_DEFAULT, verbose)
    create_file_enumerate("mips_out")
    
    syscall_ok = not os.system(f"spim -f {mips_file_path}")
    
    if (not syscall_ok):
        script_print(f"MIPS Interpreter run fail {redify(':(')}")
        return
    
    if (verbose):
        script_print("Interpreter run success")

def mips_instr_selection(input_ir_path: str, reg_alloc_mode: str, asm_out_dir_path: str = OUT_DIR_PATH_DEFAULT,  should_build: bool = True, verbose: bool = True):
    if (should_build):
        build()
        
    if(verbose):
        script_print("Beginning instruction selection...")
        
    if (asm_out_dir_path == None):
        create_dir(OUT_DIR_PATH_DEFAULT, verbose)
        asm_out_dir_path = OUT_DIR_PATH_DEFAULT
        
    if (len(asm_out_dir_path) == 0):
        script_print("Error... missing the output directory for the assembly file.")
        script_print(f"Instuction Selection run fail {redify(':(')}")
        return
    
    # Ensure that dir ends with forward slash /
    asm_out_dir_path = asm_out_dir_path.strip()
    
    if asm_out_dir_path[len(asm_out_dir_path) - 1] != '/':
        asm_out_dir_path += '/'
    
    # TODO: 
    
    syscall_ok = not os.system(f"java -cp {BUILD_DIR_PATH} ir.IRBackEnd {input_ir_path} {reg_alloc_mode} {asm_out_dir_path}")
    
    if (not syscall_ok):
        script_print(f"Instruction Selection run fail {redify(':(')}")
    else:
        # os.system(f"cp {asm_out_dir_path}out.s")
        if (verbose):
            script_print("Instruction Selection run success")
    
    
    
    
        
def test_option(input_ir_quicksort_file: str, input_ir_sqrt_file: str, should_build: bool = True, verbose: bool = True):
    if (should_build):
        build()
    
    create_file_enumerate("test")
    
    if(verbose):
        script_print("Beginning tests...")
    
    test.run(input_ir_quicksort_file, input_ir_sqrt_file)
    
    if(verbose):
        script_print("Test run success")

def optimize(input_ir_path: str, out_dir_path: str = OUT_DIR_PATH_DEFAULT, should_build: bool = True, verbose: bool = True):
    if (should_build):
        build()
        
    if(verbose):
        script_print("Beginning optimization...")
        
    if (out_dir_path == None):
        create_dir(OUT_DIR_PATH_DEFAULT, verbose)
        out_dir_path = OUT_DIR_PATH_DEFAULT
        
    if (len(out_dir_path) == 0):
        script_print("Error... missing the output directory for IR A and B")
        script_print(f"Optimization run fail {redify(':(')}")
        return
    
    # Ensure that dir ends with forward slash /
    out_dir_path = out_dir_path.strip()
    
    if out_dir_path[len(out_dir_path) - 1] != '/':
        out_dir_path += '/'
    
    syscall_ok = not os.system(f"java -cp {BUILD_DIR_PATH} MainOptimizer {input_ir_path} {out_dir_path}")
    # syscall_ok = not os.system(f"java -cp {BUILD_DIR_PATH} TestOptimizer {input_ir_path} {output_path_for_irA_and_irB} A")
    # syscall_ok = syscall_ok and not os.system(f"java -cp {BUILD_DIR_PATH} TestOptimizer {input_ir_path} {output_path_for_irA_and_irB} B")
    
    if (not syscall_ok):
        script_print(f"Optimization run fail {redify(':(')}")
    else:
        os.system(f"cp {out_dir_path}out_b.ir {out_dir_path}out_a.ir")
        if (verbose):
            script_print("Optimization run success")
        
    

""" ___________________________________________________________________________________________________"""
""" __________________________________       HELPERS         __________________________________________"""

# print wrapper that shows extra metadata such as time and script name.
def script_print(content: str):
    print(f"({datetime.now().strftime(TIMESTAMP_FRMT)}) {redify(SCRIPT_NAME)}: {content}")
    
# Tag on Red meta-data so that it prints red
def redify(content: str) -> str:
    return Fore.RED + content + Fore.BLACK

# e.g. If outname=out and the script sees {out1, out3, out2} in BUILD_DIR_PATH 
#      then out4 will be created in BUILD_DIR_PATH
def create_file_enumerate(out_ir_file_name: str) -> str:
    files = os.listdir(f"{OUT_DIR_PATH_DEFAULT}")
    max = 0
    for file in files:
        if (file[0:len(out_ir_file_name)] == out_ir_file_name and file != out_ir_file_name):
            if int(file[len(out_ir_file_name): len(file) - 4]) > max:
                max = int(file[len(out_ir_file_name): len(file) - 4])
                
    out_ir_file_name = out_ir_file_name + str(max + 1)
    
    os.system(f"touch {OUT_DIR_PATH_DEFAULT}{out_ir_file_name}.txt")
    
    return out_ir_file_name

def create_dir(dir: str, verbose: bool):
    if (not os.path.exists(dir)):
        if (verbose):
            script_print(f"Creating the directory: {dir}")
        os.system(f"mkdir {dir}")
        
def verify_path(path: str):
    if (not os.path.exists(path)):
        script_print(f"{path} is an invalid path")
        exit()
    return path

""" ___________________________________________________________________________________________________"""
""" __________________________________   ARG PARSE HELPERS  ___________________________________________"""


def add_option_parsers(option_parser: ap.ArgumentParser):
    option_parser.add_parser("b", help = HELP_BUILD_OPTION)
    
    interpret_option_parser = option_parser.add_parser("i", help = HELP_INTERPRET_OPTION)
    test_option_parser = option_parser.add_parser("t", help = HELP_TEST_OPTION)
    optimize_option_parser = option_parser.add_parser("o", help = HELP_OPTIMIZER_OPTION)
    mips_interpret_option_parser = option_parser.add_parser("m", help = HELP_MIPS_INTERPRET_OPTION)
    instr_selection_parser = option_parser.add_parser("s", help = HELP_INSTRUCTION_SELECTION_OPTION)
    
    interpret_option_parser = add_intepret_arguments(interpret_option_parser)
    test_option_parser = add_test_arguments(test_option_parser)
    optimize_option_parser = add_optimize_arguments(optimize_option_parser)
    mips_interpret_option_parser = add_mips_interpreter_arguments(mips_interpret_option_parser)
    instr_selection_parser = add_mips_instr_selection_arguments(instr_selection_parser)
    
    return option_parser
    
    
def add_intepret_arguments(interpret_parser: ap.ArgumentParser) -> ap.ArgumentParser:
    interpret_parser.add_argument("input_ir_path", help = HELP_INPUT_IR_PATH)
    interpret_parser.add_argument("--ir_output_path", help = HELP_INTERPRET_OPTION)
    interpret_parser.add_argument("-nb", action = "store_true", help = HELP_NB_OPTION)
    return interpret_parser

def add_test_arguments(test_parser: ap.ArgumentParser) -> ap.ArgumentParser:
    test_parser.add_argument("input_quicksort_ir_path", help = HELP_INPUT_IR_PATH)
    test_parser.add_argument("input_sqrt_ir_path", help = HELP_INPUT_IR_PATH)
    test_parser.add_argument("-nb", action = "store_true", help = HELP_NB_OPTION)
    
    return test_parser

def add_optimize_arguments(optimize_parser: ap.ArgumentParser) -> ap.ArgumentParser:
    optimize_parser.add_argument("input_ir_path", help = HELP_INPUT_IR_PATH)
    optimize_parser.add_argument("--ir_output_path", help = HELP_IR_OUTPUT_PATH)
    optimize_parser.add_argument("-nb", action = "store_true", help = HELP_NB_OPTION)
    
    return optimize_parser

def add_mips_interpreter_arguments(optimize_parser: ap.ArgumentParser) -> ap.ArgumentParser:
    optimize_parser.add_argument("input_mips_path", help = HELP_INPUT_IR_PATH)
    optimize_parser.add_argument("-nb", action = "store_true", help = HELP_NB_OPTION)
    
    return optimize_parser

def add_mips_instr_selection_arguments(instr_selection_parser: ap.ArgumentParser) -> ap.ArgumentParser:
    instr_selection_parser.add_argument("input_ir_path", help = HELP_INPUT_IR_PATH)
    
    reg_alloc_mode_grpup = instr_selection_parser.add_mutually_exclusive_group(required = True)
    reg_alloc_mode_grpup.add_argument("--naive", action = "store_true", help = HELP_NAIVE_OPTION)
    reg_alloc_mode_grpup.add_argument("--greedy", action = "store_true", help = HELP_GREEDY_OPTION)
        
    instr_selection_parser.add_argument("--mips_output_path", help = HELP_MIPS_OUTPUT_PATH)
    instr_selection_parser.add_argument("-nb", action = "store_true", help = HELP_NB_OPTION)
    return instr_selection_parser

def parse_args() -> ap.Namespace:
    program_parser = ap.ArgumentParser(description = PROGRAM_DESCRIPTION)
    program_parser.add_argument("-q", "--quiet", action = "store_true")
    option_parser = program_parser.add_subparsers(dest = "mode", help = GENERAL_OPTIONS_DESCRIPTION)
    option_parser = add_option_parsers(option_parser)
    
    return program_parser.parse_args()

""" ___________________________________________________________________________________________________"""
""" ___________________________________       MAIN       ______________________________________________"""

def main():
    args = parse_args()

    if args.mode == "b":
        if (not args.quiet):
            script_print(f"Mode ← Build | Quiet? ← {args.quiet}")
        build(not args.quiet)
    elif args.mode == "i":
        if (not args.quiet):
            script_print(f"Mode ← Interpreter | Input IR PATH (with IR file name) ← {args.input_ir_path} | Build ← {not args.nb} | Quiet? ← {args.quiet}")
        interpret(verify_path(args.input_ir_path), not args.nb, not args.quiet)
    elif args.mode == "t":
        if (not args.quiet):
            script_print(f"Mode ← Test | Input IR QUICKSORT PATH (with IR file name) ← {args.input_quicksort_ir_path} | Input IR SQRT PATH (with IR file name) ← {args.input_sqrt_ir_path} | Build ← {not args.nb} | Quiet? ← {args.quiet}")
        test_option(verify_path(args.input_quicksort_ir_path), verify_path(args.input_sqrt_ir_path), not args.nb, not args.quiet)
    elif args.mode == "o":
        if (not args.quiet):
            script_print(f"Mode ← Optimizer | Input IR PATH (with IR file name) ← {args.input_ir_path} | Optional Out Dir ← {args.ir_output_path} | Build ← {not args.nb} | Quiet? ← {args.quiet}")
        optimize(verify_path(args.input_ir_path), verify_path(args.ir_output_path), not args.nb, not args.quiet)
    elif args.mode == "m":
        if (not args.quiet):
            script_print(f"Mode ← MIPS Interpreter | MIPS PATH (with .s) ← {args.input_mips_path} | Build ← {not args.nb} | Quiet? ← {args.quiet}")
        mips_interpret(args.input_mips_path, not args.nb, not args.quiet)
    elif args.mode == "s":
        if (not args.quiet):
            script_print(f"Mode ← MIPS Instruction Selection | Input IR PATH (with IR file name) ←  {args.input_ir_path} | Out MIPS directory ← {args.mips_output_path} | Build ← {not args.nb} | Quiet? ← {args.quiet}")
        if (args.naive and args.greedy):
            script_print(f"Cannot have both naive and greedy mode on.")
            f"Instruction selection fail {redify(':(')}"
        mode = ""
        if (args.naive and (not args.greedy)):
            mode = REG_ALLOC_MODE_NAIVE
        elif ((not args.naive) and args.greedy):
            mode = REG_ALLOC_MODE_GREEDY 
        mips_instr_selection(args.input_ir_path, mode, args.mips_output_path, not args.nb, not args.quiet)
        
        

if __name__ == "__main__":
    main()
    


        


    
    
    