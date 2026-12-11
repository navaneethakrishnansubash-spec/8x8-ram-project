# 8×8 RAM Design Using Verilog HDL

## Overview

This project implements an **8×8 Random Access Memory (RAM)** using Verilog HDL. The memory consists of 8 locations, with each location storing 8 bits of data.

The design supports both read and write operations using separate read and write addresses. It is designed and simulated using Xilinx Vivado.

## Features

- Memory capacity: 8 words × 8 bits
- Total storage: 64 bits
- 3-bit write address
- 3-bit read address
- 8-bit data input
- 8-bit data output
- Synchronous write operation
- Asynchronous reset
- Write enable control
- Read operation using the specified read address

## Architecture

| Signal   |  Width | Description   |
| -------- | -----: | ------------- |
| clk      |  1 bit | Clock input   |
| rst      |  1 bit | Reset input   |
| wr_enb   |  1 bit | Write enable  |
| wr_addr  | 3 bits | Write address |
| rd_addr  | 3 bits | Read address  |
| data_in  | 8 bits | Input data    |
| data_out | 8 bits | Output data   |

## Working Principle

1. **Reset:** When reset is asserted, all eight memory locations are initialized to zero.
2. **Write Operation:** When `wr_enb` is high, input data is written into the memory location specified by `wr_addr` at the active clock edge.
3. **Read Operation:** The data stored at the location specified by `rd_addr` is available at `data_out`.
4. **Addressing:** A 3-bit address provides access to all eight memory locations.

## Memory Organization

| Address | Storage    |
| ------- | ---------- |
| 000     | 8-bit data |
| 001     | 8-bit data |
| 010     | 8-bit data |
| 011     | 8-bit data |
| 100     | 8-bit data |
| 101     | 8-bit data |
| 110     | 8-bit data |
| 111     | 8-bit data |

## Tools Used

- Verilog HDL
- Xilinx Vivado
- RTL Design
- Behavioral Simulation

## Applications

- Digital system design
- Memory architecture fundamentals
- FPGA-based designs
- Embedded systems
- Learning memory read/write operations

## Learning Outcomes

- Understanding RAM architecture and memory organization.
- Implementing read and write operations using Verilog.
- Understanding address decoding and write enable logic.
- Simulating sequential digital circuits using Vivado.

## Future Improvements

- Implement synchronous read operation.
- Add parameterized memory depth and data width.
- Implement dual-port RAM.
- Explore FPGA Block RAM (BRAM) inference.

---

**Author:** NAVANEETHA KRISHNAN.S 
NIT SILCHAR&#x20;

**Project Domain:** Digital VLSI Design | RTL Design | Verilog HDL
