# 32-bit Single-Cycle RISC-V Processor (RV32I)

A 32-bit Single-Cycle RISC-V Processor designed and implemented in **Verilog HDL** based on the **RV32I Instruction Set Architecture (ISA)**. The processor executes each instruction in a single clock cycle and implements the complete datapath and control logic required for instruction execution.

## Features

- 32-bit RISC-V processor compliant with the RV32I base ISA
- Single-cycle processor architecture
- Modular Verilog implementation
- Complete datapath design
- RTL simulation and verification using Xilinx Vivado

## Supported Instructions

The processor currently supports:

### R-Type
- ADD
- SUB
- AND
- OR
- XOR
- SLT
- SLL
- SRL
- SRA

### I-Type
- ADDI
- ANDI
- ORI
- XORI
- SLTI
- SLLI
- SRLI
- SRAI

### Load Instructions
- LW

### Store Instructions
- SW

### Branch Instructions
- BEQ
- BNE

---

## Processor Architecture

The processor consists of the following modules:

- Program Counter (PC)
- Instruction Memory
- Register File
- Immediate Generator
- ALU
- ALU Control Unit
- Main Control Unit
- Data Memory
- Multiplexers
- Adders
- Branch Logic

### Datapath Overview

<img width="1256" height="233" alt="image" src="https://github.com/user-attachments/assets/3d1a3e4c-d251-4fa3-b591-0a1b9dbe599a" />


```
           +----------------+
           | Program Counter|
           +--------+-------+
                    |
                    v
          +-------------------+
          | Instruction Memory|
          +--------+----------+
                   |
                   v
        +-----------------------+
        | Instruction Decoder   |
        +-----------+-----------+
                    |
      +-------------+-------------+
      |                           |
      v                           v
Register File             Immediate Generator
      |                           |
      +------------+--------------+
                   |
                   v
               ALU Control
                   |
                   v
                 ALU
                   |
        +----------+-----------+
        |                      |
        v                      v
   Data Memory           Branch Logic
        |                      |
        +----------+-----------+
                   |
                   v
              Write Back
```

---

## Control Unit

The Control Unit decodes the instruction opcode and generates the following control signals:

- RegWrite
- MemRead
- MemWrite
- MemtoReg
- ALUSrc
- Branch
- ALUOp

---

## ALU Control

The ALU Control module determines the required ALU operation using:

- ALUOp
- funct3
- funct7

Supported ALU operations include:

- Addition
- Subtraction
- AND
- OR
- XOR
- Shift Left Logical
- Shift Right Logical
- Shift Right Arithmetic
- Set Less Than

---

## Instruction Execution

Each instruction completes within a **single clock cycle** through the following stages:

1. Instruction Fetch (IF)
2. Instruction Decode (ID)
3. Execute (EX)
4. Memory Access (MEM)
5. Write Back (WB)

---

## Project Structure

```
├── rtl/
│   ├── alu.v
│   ├── alu_control.v
│   ├── control_unit.v
│   ├── data_memory.v
│   ├── immediate_generator.v
│   ├── instruction_memory.v
│   ├── pc.v
│   ├── register_file.v
│   ├── processor.v
│
└── README.md
```

---

## Simulation

<img width="1920" height="1080" alt="Screenshot 2026-07-15 211554" src="https://github.com/user-attachments/assets/98dabb96-954c-4e4a-a2ca-5c05de875ab4" />

The processor was verified using **Xilinx Vivado** through RTL simulation.

Verification includes:

- Register-to-register operations
- Immediate arithmetic
- Load and store operations
- Branch instructions
- Memory read/write functionality
- Control signal verification
- Waveform analysis

---

## Tools Used

- Verilog HDL
- Xilinx Vivado
- RV32I ISA Specification

---



## Future Improvements

- Support for remaining RV32I instructions
- Pipeline architecture
- Hazard detection
- Forwarding unit
- Branch prediction
- Instruction and Data Cache

---

## Author

**Shantinikethan Sidharth**

Bachelor of Technology in VLSI Design and Technology
