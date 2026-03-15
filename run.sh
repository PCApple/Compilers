#!/bin/bash

# Write a script to run your optimizer in this file 
# This script should take one command line argument: an path to 
# an input ir file as 
# This script should output an optimized ir file named "out.ir"


python3 tiro.py -q s $2 -nb --mips_output_path ./ $1