# 4-Bit ALU Design Using Verilog

## Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic and bitwise logical operations based on a 3-bit opcode.

The design was functionally verified using Icarus Verilog, its simulation waveforms were inspected using GTKWave, and the design was synthesised using Yosys.

## Features

- 4-bit input operands
- 3-bit operation selector (opcode)
- Arithmetic operations: Addition and Subtraction
- Logical operations: AND, OR and XOR
- Carry flag for arithmetic operations
- Zero flag to indicate a zero-valued result
- Automated testbench with 12 verification cases
- Generic logic synthesis using Yosys

## Opcode Mapping

| Opcode | Operation | Description |
|:---:|---|---|
| 000 | ADD | Adds A and B |
| 001 | SUB | Subtracts B from A |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | Reserved | Returns zero |
| 110 | Reserved | Returns zero |
| 111 | Reserved | Returns zero |

## Inputs and Outputs

### Inputs

| Signal | Width | Description |
|---|---:|---|
| A | 4 bits | First operand |
| B | 4 bits | Second operand |
| opcode | 3 bits | Selects the ALU operation |

### Outputs

| Signal | Width | Description |
|---|---:|---|
| result | 4 bits | Operation result |
| carry | 1 bit | Carry / no-borrow indicator |
| zero | 1 bit | Set when the result is zero |

**Flag behaviour:**
- For addition, `carry = 1` indicates an overflow beyond 4 bits.
- For subtraction, `carry = 1` indicates no borrow, while `carry = 0` indicates a borrow.
- The zero flag is set whenever the 4-bit result is `0000`.

## Project Structure

```text
4-bit-alu-verilog/
├── src/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── simulation/
│   └── alu.vcd
├── reports/
│   └── synthesis_report.txt
├── .gitignore
└── README.md
```

## Simulation and Verification

The design was simulated using Icarus Verilog.

The testbench contains 12 test cases covering:
- Normal addition
- Addition with carry
- Addition resulting in zero
- Subtraction with and without borrow
- Subtraction resulting in zero
- Bitwise AND, OR and XOR
- All three reserved opcodes

The testbench includes automatic result checking and PASS/FAIL reporting.

### Run the simulation

From the project root directory:

```bash
iverilog -o simulation/alu_tb.out src/alu.v testbench/alu_tb.v
vvp simulation/alu_tb.out
```

The simulation generates a waveform file at:

```text
simulation/alu.vcd
```

### View the waveform

Open the generated VCD file using GTKWave:

```bash
gtkwave simulation/alu.vcd
```

## Synthesis

The design was synthesised using Yosys.

The synthesis flow included:
1. Reading the Verilog source.
2. Setting the top module as `alu`.
3. Running generic synthesis.
4. Generating a synthesis statistics report.

The synthesis report is available at:

```text
reports/synthesis_report.txt
```

The generic synthesis result contains 81 logic cells. This is a generic synthesis statistic, not a physical gate count or a technology-mapped implementation.

## Project Screenshots

### 1. Simulation Results
All 12 test cases passed the automated verification checks.

<img width="602" height="474" alt="simulation-results" src="https://github.com/user-attachments/assets/fd9cab65-88b1-464b-b093-e8fbaa36d537" />


### 2. GTKWave Simulation Waveform
Waveform showing the ALU inputs, opcode, result and status flags.

<img width="996" height="627" alt="waveform" src="https://github.com/user-attachments/assets/ab6d73d7-d9a9-4674-97c4-5f3f21f0dd55" />


### 3. Yosys Synthesis Report
Generic synthesis statistics generated using Yosys.

<img width="443" height="346" alt="synthesis-report" src="https://github.com/user-attachments/assets/44c22b78-7471-4cfe-beb8-7e087be3a473" />


## Tools Used

- **Verilog HDL:** Hardware description
- **Icarus Verilog:** Compilation and simulation
- **GTKWave:** Waveform analysis
- **Yosys:** Logic synthesis
- **Visual Studio Code:** Development environment

## Learning Outcomes

Through this project, I explored:
- Combinational logic design using Verilog.
- Arithmetic and bitwise operations in RTL.
- Carry and zero flag generation.
- Testbench development and automated verification.
- Simulation waveform analysis.
- The basics of RTL synthesis using Yosys.
