# 16-bit ALU Design and Verification using Verilog

## Overview

This project implements a **16-bit Arithmetic Logic Unit (ALU)** using Verilog HDL. The ALU performs arithmetic, logical, shift, rotate, and comparison operations based on the selected control signal.

The design is verified using a Verilog testbench. Icarus Verilog is used for simulation, GTKWave for waveform analysis, and Yosys for logic synthesis.

## Features

- 16-bit ALU design using Verilog HDL.
- Arithmetic operations.
- Logical operations.
- Shift operations.
- Rotate operations.
- Comparison operations.
- Testbench-based functional verification.
- Simulation waveform analysis.
- Logic synthesis using Yosys.

## Supported Operations

The ALU is intended to support the following operations. Confirm the exact operation list and control codes against `alu.v` before publishing.

| Category | Operations |
|---|---|
| Arithmetic | Addition, Subtraction |
| Logical | AND, OR, XOR, NOR, NAND, XNOR |
| Shift | Left Shift, Right Shift |
| Rotate | Rotate Left, Rotate Right |
| Comparison | Greater Than, Equality |

## Project Structure

```text
16-bit-ALU-Design-and-Verification/
│
├── alu.v
├── alu_tb.v
├── synth.ys
├── run.sh
├── synth_view.sh
│
├── alu_netlist.v
├── alu.dot
├── alu.svg
├── synth.log
├── alu_tb.vcd
│
├── README.md
│
└── images/
    ├── alu.svg
    ├── output.png
    └── waveform.png
```

## Project Files Description

| File | Description |
|---|---|
| `alu.v` | Main 16-bit ALU RTL design |
| `alu_tb.v` | Verilog testbench for functional verification |
| `run.sh` | Compiles and runs the simulation |
| `synth.ys` | Yosys synthesis script |
| `synth_view.sh` | Runs synthesis and generates the logic diagram |
| `alu_netlist.v` | Synthesized Verilog netlist, if generated |
| `alu.dot` | Graphviz DOT representation of the logic |
| `alu.svg` | Generated logic diagram |
| `synth.log` | Synthesis log |
| `alu_tb.vcd` | Simulation waveform data |
| `images/` | Project screenshots and diagrams |

## Tools and Technologies

- **Verilog HDL** – RTL design.
- **Icarus Verilog** – Compilation and simulation.
- **GTKWave** – Simulation waveform analysis.
- **Yosys** – Logic synthesis.
- **Graphviz** – Logic diagram generation.
- **Linux** – Development environment.

## Installation

Install the required tools on Ubuntu or Debian:

```bash
sudo apt update
sudo apt install iverilog gtkwave yosys graphviz
```

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/MatheenShaik269/16-bit-ALU-Design-and-Verification.git
```

```bash
cd 16-bit-ALU-Design-and-Verification
```

### 2. Run Simulation

Give execution permission to the script:

```bash
chmod +x run.sh
```

Run the simulation:

```bash
./run.sh
```

The script compiles the Verilog files, executes the simulation, and opens GTKWave to view the waveform.

### 3. Run Synthesis

Give execution permission:

```bash
chmod +x synth_view.sh
```

Run the synthesis script:

```bash
./synth_view.sh
```

The synthesis flow uses Yosys to process the RTL and Graphviz to generate the logic diagram.

## Project Images

### ALU RTL / Logic Diagram

This diagram represents the synthesized logic structure of the ALU.

![ALU RTL / Logic Diagram](images/alu.svg)

### Simulation Output

This screenshot shows the output produced by the Verilog testbench during simulation.

![ALU Simulation Output](images/output.png)

### Simulation Waveform

This waveform illustrates the changes in input signals, control signals, and ALU outputs during simulation. It can be viewed using GTKWave.

![ALU Simulation Waveform](images/waveform.png)

## Verification

The ALU is tested using a Verilog testbench (`alu_tb.v`) to check the functionality of its supported operations.

The verification process involves:

- Applying different input combinations.
- Selecting operations using control signals.
- Observing the ALU output.
- Comparing simulation results with expected results.
- Inspecting signal transitions using GTKWave.

The testbench results should be checked for every supported operation before claiming complete functional verification.

## Learning Outcomes

Through this project, I gained practical experience in:

- RTL design using Verilog HDL.
- Designing combinational digital circuits.
- Writing Verilog testbenches.
- Functional simulation and debugging.
- Waveform analysis using GTKWave.
- Logic synthesis using Yosys.
- Understanding synthesized digital logic structures.

## Future Improvements

- Add more comprehensive testbench scenarios.
- Improve verification with automated checking.
- Perform FPGA implementation.
- Analyze area, timing, and power consumption.
- Optimize the RTL design for hardware efficiency.

## Author

**Shaik Abdul Matheen**

B.Tech – Electronics and Communication Engineering  
RGUKT RK Valley

GitHub: [MatheenShaik269](https://github.com/MatheenShaik269)

## Acknowledgement

This project was developed as part of my learning in Verilog HDL, digital electronics, RTL design, simulation, and logic synthesis.
