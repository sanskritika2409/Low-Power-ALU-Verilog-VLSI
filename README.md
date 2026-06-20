# Low-Power ALU Design using Verilog

## Project

Design and verification of parameterized low power ALU.

## Features

- Arithmetic operations
- Logic operations
- Shift operations
- Compare operation
- Enable based low power control
- Flag generation


## Operations

0000 ADD

0001 SUB

0010 AND

0011 OR

0100 XOR

0101 NOT

0110 SHIFT LEFT

0111 SHIFT RIGHT

1000 INC

1001 DEC

1010 COMPARE


## Tools

- Verilog
- Icarus Verilog
- GTKWave
- Vivado


## Simulation

Run:

iverilog -g2012 -o alu_sim rtl/alu.v tb/alu_tb.v

vvp alu_sim

gtkwave waves.vcd


## Output Flags

Zero

Carry

Overflow

Negative


## Low Power Concept

Enable based clock gating style design.

Operand activity is reduced when ALU is disabled.


## Future Work

- FPGA implementation
- Power analysis
- CLA adder
- SystemVerilog assertions