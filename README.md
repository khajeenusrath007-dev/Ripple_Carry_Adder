# 4-bit Ripple Carry Adder (Verilog)

A structural Verilog implementation of a 4-bit Ripple Carry Adder, built by instantiating four 1-bit Full Adders and chaining their carry signals.

## Overview

A Ripple Carry Adder adds two n-bit binary numbers by connecting n full adders in series - the carry-out of each stage becomes the carry-in of the next, allowing the carry to "ripple" through the circuit.

## Files

- full_adder.v - 1-bit full adder module (building block)
- ripple_carry_adder.v - top-level 4-bit ripple carry adder, instantiates full_adder 4 times
- ripple_carry_adder_tb.v - testbench with 5 test cases covering edge cases and carry propagation

## Test Cases

| A | B | Cin | Sum | Cout |
|---|---|-----|-----|------|
| 0000 | 0000 | 0 | 0000 | 0 |
| 0011 | 0001 | 0 | 0100 | 0 |
| 1111 | 0001 | 0 | 0000 | 1 |
| 1111 | 1111 | 1 | 1111 | 1 |
| 1010 | 0101 | 0 | 1111 | 0 |

## Waveform

![Waveform](waveform.png)

## Tools Used

- Icarus Verilog (simulation)
- GTKWave (waveform viewing)
- VS Code with TerosHDL

## How to Run

    iverilog -o rca_tb.out full_adder.v ripple_carry_adder.v ripple_carry_adder_tb.v
    vvp rca_tb.out
    gtkwave ripple_carry_adder_tb.vcd
