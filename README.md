# Simple 32-bit RISC CPU Design in Verilog

## 📝 Overview
This repository contains the RTL (Register-Transfer Level) implementation of a custom 32-bit RISC (Reduced Instruction Set Computer) processor, written entirely in Verilog HDL. The processor is designed with a hierarchical architecture, featuring a custom finite state machine (FSM) control unit and a bidirectional memory interface. 

Developed as part of the Computer Engineering curriculum (Talent Program), this project aims to solidify foundational concepts in digital logic design, microarchitecture, and RTL coding practices.

## ⚙️ Key Architectural Features
*   **Instruction Set Architecture (ISA):** Custom ISA featuring a 3-bit opcode (supporting 8 fundamental instructions) and a 5-bit operand (addressing a 32-depth memory space)[cite: 1].
*   **Datapath Width:** 32-bit internal routing, registers, and ALU operations[cite: 1].
*   **Memory Interface:** Implemented a single bidirectional data port (`inout`), ensuring mutually exclusive read and write operations to prevent bus contention[cite: 1].
*   **Control Unit:** Driven by an 8-state FSM (`INST_ADDR`, `INST_FETCH`, `INST_LOAD`, `IDLE`, `OP_ADDR`, `OP_FETCH`, `ALU_OP`, `STORE`) to orchestrate seamless instruction fetching, decoding, and execution[cite: 1].
*   **Core Modules:** Program Counter (PC) with load/increment capabilities, Address Multiplexer, Instruction Register (IR), Accumulator, and an asynchronous zero-flagged ALU[cite: 1].

## 🛠️ Supported Instructions
The CPU successfully decodes and executes the following 8 instructions[cite: 1]:

| Opcode | Mnemonic | Operation Description |
| :---: | :---: | :--- |
| `000` | **HLT** | Halts the program execution. |
| `001` | **SKZ** | Skips the next instruction if the ALU output is zero (asynchronous check). |
| `010` | **ADD** | Adds memory data to the Accumulator. |
| `011` | **AND** | Bitwise AND between memory data and the Accumulator. |
| `100` | **XOR** | Bitwise XOR between memory data and the Accumulator. |
| `101` | **LDA** | Loads data from memory directly into the Accumulator. |
| `110` | **STO** | Stores Accumulator data into the specified memory address. |
| `111` | **JMP** | Unconditional jump to a specified address (loads target into PC). |

## 💻 Tools & Technologies
*   **Hardware Description Language:** Verilog HDL[cite: 1]
*   **Design & Simulation Environment:** Xilinx Vivado[cite: 1]

## 🚀 Future Improvements
*   Implement a pipelined architecture to reduce Cycles Per Instruction (CPI).
*   Expand the ALU to support hardware multipliers/dividers or floating-point operations[cite: 1].
*   Design a more robust memory hierarchy (e.g., adding a cache level).

---
*This project highlights hands-on experience with datapath routing, FSM synchronization, and RTL verification techniques.*
