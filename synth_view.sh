#!/bin/bash

echo "Starting Yosys synthesis..."

yosys -s synth.ys

if [ $? -eq 0 ]; then
    echo "Synthesis completed successfully!"

    echo "Converting DOT to SVG..."
    dot -Tsvg alu.dot -o alu.svg

    if [ $? -eq 0 ]; then
        echo "Opening SVG in Firefox..."
        firefox "$(realpath alu.svg)" &
    fi
else
    echo "Synthesis failed!"
    exit 1
fi
