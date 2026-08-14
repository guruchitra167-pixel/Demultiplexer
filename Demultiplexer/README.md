# 1:4 Demultiplexer Using Verilog HDL

## 1. Project Title

1:4 Demultiplexer Design and Simulation Using Verilog HDL

## 2. Introduction

A Demultiplexer (DEMUX) is a combinational digital circuit that
takes one input and routes it to one of multiple outputs.

A 1:4 Demultiplexer has:

- 1 data input
- 2 select inputs
- 4 outputs

The select lines determine which output receives the input data.

## 3. Objective

The objectives of this project are:

- To design a 1:4 Demultiplexer using Verilog HDL.
- To understand the working of selection lines.
- To route one input to one of four outputs.
- To create a Verilog testbench.
- To test all possible select combinations.
- To simulate and verify the output waveform.

## 4. Inputs and Outputs

### Input

- D – Data input

### Select Inputs

- S1
- S0

### Outputs

- Y0
- Y1
- Y2
- Y3

## 5. Truth Table

| S1 | S0 | Selected Output | Y0 | Y1 | Y2 | Y3 |
|----|----|-----------------|----|----|----|----|
| 0  | 0  | Y0              | D  | 0  | 0  | 0  |
| 0  | 1  | Y1              | 0  | D  | 0  | 0  |
| 1  | 0  | Y2              | 0  | 0  | D  | 0  |
| 1  | 1  | Y3              | 0  | 0  | 0  | D  |

## 6. Logic Equations

The outputs can be represented as:

Y0 = D & ~S1 & ~S0

Y1 = D & ~S1 & S0

Y2 = D & S1 & ~S0

Y3 = D & S1 & S0

## 7. Block Diagram

                  +----------------+
                  |                |
        D ------->|                |----> Y0
                  |     1:4        |----> Y1
        S1 ------>|    DEMUX       |----> Y2
        S0 ------>|                |----> Y3
                  +----------------+

## 8. Working Principle

The demultiplexer routes the input data to one of the four outputs
according to the select lines.

### S1 S0 = 00

The input is routed to Y0.

    Y0 = D
    Y1 = 0
    Y2 = 0
    Y3 = 0

### S1 S0 = 01

The input is routed to Y1.

    Y0 = 0
    Y1 = D
    Y2 = 0
    Y3 = 0

### S1 S0 = 10

The input is routed to Y2.

    Y0 = 0
    Y1 = 0
    Y2 = D
    Y3 = 0

### S1 S0 = 11

The input is routed to Y3.

    Y0 = 0
    Y1 = 0
    Y2 = 0
    Y3 = D

## 9. Project Structure

demultiplexer-verilog/
│
├── README.md
│
├── src/
│   └── demux_1to4.v
│
└── testbench/
    └── tb_demux_1to4.v

## 10. Tools Required

The project can be simulated using:

- Icarus Verilog
- GTKWave
- ModelSim
- Vivado

## 11. Simulation

### Compile

    iverilog -o demux_sim src/demux_1to4.v testbench/tb_demux_1to4.v

### Run

    vvp demux_sim

### Open waveform

    gtkwave demux.vcd

## 12. Test Cases

The testbench checks all four select combinations.

### Test Case 1

S1 S0 = 00

Expected:

    Y0 = D

### Test Case 2

S1 S0 = 01

Expected:

    Y1 = D

### Test Case 3

S1 S0 = 10

Expected:

    Y2 = D

### Test Case 4

S1 S0 = 11

Expected:

    Y3 = D

## 13. Applications

Demultiplexers are used in:

- Data routing
- Communication systems
- Digital systems
- Memory addressing
- Processor systems
- Control systems
- FPGA designs
- Digital signal processing

## 14. Advantages

- Simple combinational circuit.
- Efficient data routing.
- Easy to implement using Verilog HDL.
- Reduces the number of required communication lines.
- Can be extended to larger demultiplexers.

## 15. Future Improvements

The project can be extended to:

- 1:8 Demultiplexer
- 1:16 Demultiplexer
- Multi-bit Demultiplexer
- Hierarchical Demultiplexer

## 16. Conclusion

A 1:4 Demultiplexer was successfully designed using Verilog HDL.

The circuit routes a single input to one of four outputs based on
the two select lines.

The testbench verifies all possible select combinations, and
simulation confirms the correct operation of the Demultiplexer.

## 17. Author

Project: 1:4 Demultiplexer Using Verilog HDL

Language: Verilog HDL

Design Type: Combinational Logic

Simulation: Icarus Verilog and GTKWave