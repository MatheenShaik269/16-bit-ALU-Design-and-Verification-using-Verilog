#!/bin/bash

echo "Compiling Verilog files..."

iverilog -g2012 -o simulation alu.v alu_tb.v

if [ $? -eq 0 ]; then
    echo "Compilation successful!"
    echo "Running simulation..."

    vvp simulation

    echo "Opening GTKWave..."
    gtkwave alu_tb.vcd
else
    echo "Compilation failed!"
    exit 1
fi

