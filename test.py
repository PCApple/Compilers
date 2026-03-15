#!/usr/bin/env python3

import unittest
import os
import re
import argparse as ap
import sys
from colorama import Fore

QUICKSORT_DIR = "./materials/public_test_cases/quicksort/"
SQRT_DIR = "./materials/public_test_cases/sqrt/"

def get_file_type(file_list: list, file_type: str) -> list:
    result = []
    for file in file_list:
        if file_type in file:
             result.append(file)
    return result

def rm_empty_string_in_list(x: list):
    result = []
    for s in x:
        if s != "" and len(s) > 0:
            result.append(s)
            
    return result

# given csv file path and i, returns [unoptimized IC, optimizerA IC, optB IC]
def get_expected_ic_from_csv(golden_IC_csv_path: str, i: int) -> list:
    result = []
    with open(golden_IC_csv_path) as f:
            expected_puti_out_unfiltered_i = ((rm_empty_string_in_list(f.read().split("\n")))[i + 1]).split(",")[1:4]
    
            for ic in expected_puti_out_unfiltered_i:
                result.append(int(ic))
                
    return result

def greenify(content: str):
    return Fore.GREEN + content + Fore.BLACK

# Tag on Red meta-data so that it prints red
def redify(content: str) -> str:
    return Fore.RED + content + Fore.BLACK

def assertEqual(listA, listB):
    return listA == listB

def assertLessEqual(a, b):
    return a <= b
# class QuickSortTests(unittest.TestCase):
#     def setUp(self):
#         self.file_list = []
#         self.in_list = []
#         self.out_list = []
#         self.golden_IC_csv = ""
        
#         file_list = os.listdir(QUICKSORT_DIR)
#         self.in_list = get_file_type(file_list, ".in")
#         self.out_list = get_file_type(file_list, ".out")
#         self.golden_IC_csv = get_file_type(file_list, ".csv")[0]
        
#         self.in_list.sort()
#         self.out_list.sort()
        
#     # def test_test(self):
#     #     # # Expected 
#     #     # with open(f"{QUICKSORT_DIR}{self.golden_IC_csv}") as f:
#     #     #     i = 0
#     #     #     expected_puti_out_unfiltered_i = (rm_empty_string_in_list(f.read().split("\n"))[i + 1]).split(",")[1:4]
#     #     #     print(expected_puti_out_unfiltered_i)
        
        
#     def test_in_i(self):
#         for i in range(len(self.in_list)):
#             sys.stdout.flush()
            
#             # Unfortunate hard code. This can be fixed later.
#             os.system(f"./tiro.py -q i -nb {input_ir_path_quicksort}" + \
#                         f" < {QUICKSORT_DIR}{self.in_list[i]}" + \
#                         f" > {QUICKSORT_DIR}test_quicksort_putiout_{i}.txt" + \
#                         f" 2> {QUICKSORT_DIR}test_quicksort_icout_{i}.txt")

#             #Return a list containing every occurrence of "ai":
            
#             actual_puti_out_unfiltered_i = ""
#             actual_ic_out_unfiltered_i = ""
#             expected_puti_out_unfiltered_i = [] # [unoptimized, optimizer A, optimizer B]
#             expected_ic_out_unfiltered_i = ""
            
#             actual_puti_out_list = []
#             actual_ic_out = 0
#             expected_puti_out_list = []
#             expected_ic_out_list = []
            
            

#             # Actual
#             with open(f"{QUICKSORT_DIR}test_quicksort_putiout_{i}.txt") as f:
#                 actual_puti_out_unfiltered_i = f.read()
                
#             with open(f"{QUICKSORT_DIR}test_quicksort_icout_{i}.txt") as f:
#                 actual_ic_out_unfiltered_i = f.read()
                
#             # Expected 
#             expected_ic_out_list = get_expected_ic_from_csv(f"{QUICKSORT_DIR}{self.golden_IC_csv}", i)
                
#             with open(f"{QUICKSORT_DIR}{self.out_list[i]}") as f:
#                 expected_puti_out_unfiltered_i = f.read()

#             print(actual_ic_out_unfiltered_i)
#             # parse from string file reads
#             expected_puti_out_list = re.findall("-\d+|\d+", expected_puti_out_unfiltered_i)
            
#             actual_puti_out_list = re.findall("-\d+|\d+", actual_puti_out_unfiltered_i)
#             actual_ic_out = int(re.findall("\d+", actual_ic_out_unfiltered_i)[0])
            
#             # Correctness puti test
#             self.assertEqual(actual_puti_out_list, expected_puti_out_list)
#             try: self.assertLessEqual(actual_ic_out, expected_ic_out_list[0])
#             except: 
#                 print(fr"{redify('FAIL')} | quicksort | {self.in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ unoptimized '{redify(str(expected_ic_out_list[0]))}'")
#                 continue
            
#             try: self.assertLessEqual(actual_ic_out, expected_ic_out_list[1])
#             except: 
#                 print(fr"{redify('FAIL')} | quicksort | {self.in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ A's '{redify(str(expected_ic_out_list[1]))}'")
#                 continue
            
#             try: self.assertLessEqual(actual_ic_out, expected_ic_out_list[2])
#             except: 
#                 print(fr"{redify('FAIL')} | quicksort | {self.in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ B's '{redify(str(expected_ic_out_list[2]))}'")
#                 continue
            
#             print(f"{greenify('PASS')} | quicksort | {self.in_list[i]} | DYN IC: {greenify(str(actual_ic_out))}")
            
#             # Performance dyn IC count tests
#             # self.assertEqual()

def quicksort_tests(input_ir_path_quicksort):
    # SET UP
    file_list = []
    in_list = []
    out_list = []
    golden_IC_csv = ""
    
    file_list = os.listdir(SQRT_DIR)
    in_list = get_file_type(file_list, ".in")
    out_list = get_file_type(file_list, ".out")
    golden_IC_csv = get_file_type(file_list, ".csv")[0]
    
    in_list.sort()
    out_list.sort()
    
    for i in range(len(in_list)):
            # Unfortunate hard code. This can be fixed later.
            os.system(f"./tiro.py -q i {input_ir_path_quicksort}" + \
                        " -nb" + \
                        f" < {QUICKSORT_DIR}{in_list[i]}" + \
                        f" > {QUICKSORT_DIR}test_quicksort_putiout_{i}.txt" + \
                        f" 2> {QUICKSORT_DIR}test_quicksort_icout_{i}.txt")

            #Return a list containing every occurrence of "ai":
            
            actual_puti_out_unfiltered_i = ""
            actual_ic_out_unfiltered_i = ""
            expected_puti_out_unfiltered_i = [] # [unoptimized, optimizer A, optimizer B]
            
            actual_puti_out_list = []
            actual_ic_out = 0
            expected_puti_out_list = []
            expected_ic_out_list = []
            
            
            

            # Actual
            with open(f"{QUICKSORT_DIR}test_quicksort_putiout_{i}.txt") as f:
                actual_puti_out_unfiltered_i = f.read()
                
            with open(f"{QUICKSORT_DIR}test_quicksort_icout_{i}.txt") as f:
                actual_ic_out_unfiltered_i = f.read()
                
            # Expected 
            expected_ic_out_list = get_expected_ic_from_csv(f"{QUICKSORT_DIR}{golden_IC_csv}", i)
                
            with open(f"{QUICKSORT_DIR}{out_list[i]}") as f:
                expected_puti_out_unfiltered_i = f.read()

            # parse from string file reads
            
            expected_puti_out_list = re.findall("-\d+|\d+", expected_puti_out_unfiltered_i)
            
            actual_puti_out_list = re.findall("-\d+|\d+", actual_puti_out_unfiltered_i)
            actual_ic_out = int(re.findall("\d+", actual_ic_out_unfiltered_i)[0])
            
            # Correctness puti test
            if (not assertEqual(actual_puti_out_list, expected_puti_out_list)):
                print("error: ",actual_puti_out_list, expected_puti_out_list)
                continue

            if (assertLessEqual(actual_ic_out, expected_ic_out_list[0])):
                pass
            else: 
                print(fr"{redify('FAIL')} | quicksort | {in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ unoptimized '{redify(str(expected_ic_out_list[0]))}'")
                continue
            
            if (assertLessEqual(actual_ic_out, expected_ic_out_list[1])):
                pass
            else: 
                print(fr"{redify('FAIL')} | quicksort | {in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ A's '{redify(str(expected_ic_out_list[1]))}'")
                continue
            
            if(assertLessEqual(actual_ic_out, expected_ic_out_list[2])):
                pass
            else: 
                print(fr"{redify('FAIL')} | quicksort | {in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ B's '{redify(str(expected_ic_out_list[2]))}'")
                continue
            
            print(f"{greenify('PASS')} | quicksort | {in_list[i]} | DYN IC: {greenify(str(actual_ic_out))}")

def sqrt_tests(input_ir_path_sqrt):
    # SET UP
    file_list = []
    in_list = []
    out_list = []
    golden_IC_csv = ""
    
    file_list = os.listdir(SQRT_DIR)
    in_list = get_file_type(file_list, ".in")
    out_list = get_file_type(file_list, ".out")
    golden_IC_csv = get_file_type(file_list, ".csv")[0]
    
    in_list.sort()
    out_list.sort()
    
    for i in range(len(in_list)):
            # Unfortunate hard code. This can be fixed later.
            sys_ok = os.system(f"./tiro.py -q i {input_ir_path_sqrt}" + \
                        " -nb" + \
                        f" < {SQRT_DIR}{in_list[i]}" + \
                        f" > {SQRT_DIR}test_sqrt_putiout_{i}.txt" + \
                        f" 2> {SQRT_DIR}test_sqrt_icout_{i}.txt")
            
            
            
            

            #Return a list containing every occurrence of "ai":
            
            actual_puti_out_unfiltered_i = ""
            actual_ic_out_unfiltered_i = ""
            expected_puti_out_unfiltered_i = [] # [unoptimized, optimizer A, optimizer B]
            
            actual_puti_out_list = []
            actual_ic_out = 0
            expected_puti_out_list = []
            expected_ic_out_list = []
            
            # print("Begin")
            

            # Actual
            with open(f"{SQRT_DIR}test_sqrt_putiout_{i}.txt") as f:
                actual_puti_out_unfiltered_i = f.read()
                
            with open(f"{SQRT_DIR}test_sqrt_icout_{i}.txt") as f:
                actual_ic_out_unfiltered_i = f.read()
                
            # Expected 
            expected_ic_out_list = get_expected_ic_from_csv(f"{SQRT_DIR}{golden_IC_csv}", i)
                
            with open(f"{SQRT_DIR}{out_list[i]}") as f:
                expected_puti_out_unfiltered_i = f.read()

            # parse from string file reads
            
            # print(expected_puti_out_unfiltered_i, actual_puti_out_unfiltered_i, actual_ic_out_unfiltered_i)
            
            
            expected_puti_out_list = (re.findall("[+-]?([0-9]*[.])?[0-9]+", expected_puti_out_unfiltered_i))
            
            actual_puti_out_list = (re.findall("[+-]?([0-9]*[.])?[0-9]+", actual_puti_out_unfiltered_i))
            actual_ic_out = int(re.findall("\d+", actual_ic_out_unfiltered_i)[0])

            
            # Correctness puti test
            if (not assertEqual(actual_puti_out_list, expected_puti_out_list)):
                print(fr"{redify('FAIL')} | sqrt | {in_list[i]} | Yours '{redify(str(actual_puti_out_list))} vs Golden {redify(str(expected_puti_out_list))}'")
                continue 

            if (assertLessEqual(actual_ic_out, expected_ic_out_list[0])):
                pass
            else: 
                print(fr"{redify('FAIL')} | sqrt | {in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ unoptimized '{redify(str(expected_ic_out_list[0]))}'")
                continue
            
            if (assertLessEqual(actual_ic_out, expected_ic_out_list[1])):
                pass
            else: 
                print(fr"{redify('FAIL')} | sqrt | {in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ A's '{redify(str(expected_ic_out_list[1]))}'")
                continue
            
            if(assertLessEqual(actual_ic_out, expected_ic_out_list[2])):
                pass
            else: 
                print(fr"{redify('FAIL')} | sqrt | {in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ B's '{redify(str(expected_ic_out_list[2]))}'")
                continue
            
            print(f"{greenify('PASS')} | sqrt | {in_list[i]} | DYN IC: {greenify(str(actual_ic_out))}")
        
# class SqrtTests(unittest.TestCase):
#     def setUp(self):
#         self.file_list = []
#         self.in_list = []
#         self.out_list = []
#         self.golden_IC_csv = ""
        
#         file_list = os.listdir(SQRT_DIR)
#         self.in_list = get_file_type(file_list, ".in")
#         self.out_list = get_file_type(file_list, ".out")
#         self.golden_IC_csv = get_file_type(file_list, ".csv")[0]
        
#         self.in_list.sort()
#         self.out_list.sort()
        
#     def test_in_i(self):
#         for i in range(len(self.in_list)):
#             # Unfortunate hard code. This can be fixed later.
#             os.system(f"./tiro.py -q i {input_ir_path_sqrt}" + \
#                         " -nb" + \
#                         f" < {SQRT_DIR}{self.in_list[i]}" + \
#                         f" > {SQRT_DIR}test_sqrt_putiout_{i}.txt" + \
#                         f" 2> {SQRT_DIR}test_sqrt_icout_{i}.txt")

#             #Return a list containing every occurrence of "ai":
            
#             actual_puti_out_unfiltered_i = ""
#             actual_ic_out_unfiltered_i = ""
#             expected_puti_out_unfiltered_i = [] # [unoptimized, optimizer A, optimizer B]
            
#             actual_puti_out_list = []
#             actual_ic_out = 0
#             expected_puti_out_list = []
#             expected_ic_out_list = []
            
            
            

#             # Actual
#             with open(f"{SQRT_DIR}test_sqrt_putiout_{i}.txt") as f:
#                 actual_puti_out_unfiltered_i = f.read()
                
#             with open(f"{SQRT_DIR}test_sqrt_icout_{i}.txt") as f:
#                 actual_ic_out_unfiltered_i = f.read()
                
#             # Expected 
#             expected_ic_out_list = get_expected_ic_from_csv(f"{SQRT_DIR}{self.golden_IC_csv}", i)
                
#             with open(f"{SQRT_DIR}{self.out_list[i]}") as f:
#                 expected_puti_out_unfiltered_i = f.read()

#             # parse from string file reads
#             print()
#             print(f"Expected puti out list: {expected_puti_out_unfiltered_i}  Len =  {len(expected_puti_out_unfiltered_i)}")
#             print()
            
#             expected_puti_out_list = re.findall("-\d+|\d+", expected_puti_out_unfiltered_i)
            
#             actual_puti_out_list = re.findall("-\d+|\d+", actual_puti_out_unfiltered_i)
#             actual_ic_out = int(re.findall("\d+", actual_ic_out_unfiltered_i)[0])
            
#             print(i, expected_puti_out_list, actual_ic_out)
#             # Correctness puti test
#             self.assertEqual(actual_puti_out_list, expected_puti_out_list)
#             try: self.assertLessEqual(actual_ic_out, expected_ic_out_list[0])
#             except: 
#                 print(fr"{redify('FAIL')} | sqrt | {self.in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ unoptimized '{redify(str(expected_ic_out_list[0]))}'")
#                 continue
            
#             try: self.assertLessEqual(actual_ic_out, expected_ic_out_list[1])
#             except: 
#                 print(fr"{redify('FAIL')} | sqrt | {self.in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ A's '{redify(str(expected_ic_out_list[1]))}'")
#                 continue
            
#             try: self.assertLessEqual(actual_ic_out, expected_ic_out_list[2])
#             except: 
#                 print(fr"{redify('FAIL')} | sqrt | {self.in_list[i]} | Your IC of '{redify(str(actual_ic_out))}' is NOT ≤ B's '{redify(str(expected_ic_out_list[2]))}'")
#                 continue
            
#             print(f"{greenify('PASS')} | sqrt | {self.in_list[i]} | DYN IC: {greenify(str(actual_ic_out))}")
            
#             # Performance dyn IC count tests
#             # self.assertEqual()

# def quicksort_suite():
#     suite = unittest.TestSuite()
#     suite.addTest(QuickSortTests('test_in_i'))
#     return suite
    
# def sqrt_suite():
#     suite = unittest.TestSuite()
#     suite.addTest(SqrtTests('test_in_i'))
#     return suite


def check_ir_path(irpath: str):
    if (".ir" not in irpath):
        print("Error. test.py must recieve accept a file ending with '.ir'")
        exit()
        
    if (not os.path.exists(irpath)):
        print(f"'{irpath}' is an invalid file. Make sure it's in the form: path/to/ir/file.ir")
        exit()

def run(irpath_quicksort: str, irpath_sqrt: str):
    check_ir_path(irpath_quicksort)
    check_ir_path(irpath_sqrt)
    
    print(f"Running '{irpath_quicksort}'")
    quicksort_tests(irpath_quicksort)
        
    print(f"Running '{irpath_sqrt}'")
    sqrt_tests(irpath_sqrt)
    
    

    # runner = unittest.TextTestRunner()
    # runner.run(quicksort_suite())
    # runner.run(sqrt_suite())

    
    
    
        