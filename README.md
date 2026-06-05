# 32-Bit Pipelined RISC-V Processor

## Overview

This project implements a 32-bit 5-Stage Pipelined RISC-V Processor using Verilog HDL and Xilinx Vivado. The processor is based on the RV32I instruction set architecture and incorporates pipelining techniques to improve instruction throughput and overall processor performance.

The design demonstrates fundamental concepts of modern CPU architecture including instruction pipelining, stage-wise execution, hazard handling, control logic, and memory interfacing.

---

## Key Features

* 32-bit RISC-V (RV32I) Architecture
* 5-Stage Instruction Pipeline
* Modular RTL Design in Verilog HDL
* FPGA-Friendly Implementation
* Functional Verification through Simulation
* Resource Utilization Analysis
* RTL Schematic Generation

---

## Pipeline Stages

### 1. Instruction Fetch (IF)

* Fetches instruction from instruction memory.
* Updates Program Counter (PC).

### 2. Instruction Decode (ID)

* Decodes instruction fields.
* Reads source registers.
* Generates control signals.

### 3. Execute (EX)

* Performs arithmetic and logical operations.
* Computes branch targets and memory addresses.

### 4. Memory Access (MEM)

* Handles load and store operations.
* Interfaces with data memory.

### 5. Write Back (WB)

* Writes computation results back to register file.

---

## Processor Components

### Program Counter (PC)

Maintains the address of the current instruction.

### Instruction Memory

Stores executable machine instructions.

### Register File

Implements 32 general-purpose registers.

### Arithmetic Logic Unit (ALU)

Performs arithmetic and logical computations.

### Control Unit

Generates processor control signals.

### Immediate Generator

Generates sign-extended immediate values.

### Data Memory

Supports load/store instructions.

### Pipeline Registers

* IF/ID Register
* ID/EX Register
* EX/MEM Register
* MEM/WB Register

These registers enable simultaneous execution of multiple instructions.

---

## Supported Instruction Categories

### R-Type

* ADD
* SUB
* AND
* OR
* XOR
* SLT

### I-Type

* ADDI
* ANDI
* ORI
* Load Instructions

### S-Type

* Store Instructions

### B-Type

* BEQ
* BNE
* BLT

### J-Type

* JAL
* JALR

---

## Project Structure

RTL/

* Processor RTL modules
* ALU
* Control Unit
* Register File
* Pipeline Registers
* Memory Modules
* Top Module

testbench/

* Verification testbench files

docs/

* Utilization Report
* Design Documentation

screenshots/

* RTL Schematic
* Simulation Waveforms
* Pipeline Architecture

---

## Hazard Management

The processor design considers common pipelining challenges:

* Data Hazards
* Control Hazards
* Pipeline Dependencies

Appropriate pipeline control mechanisms are implemented to ensure correct instruction execution.

---

## Verification and Testing

The processor was verified using Verilog testbenches and simulation.

Verification includes:

* ALU Functional Testing
* Register File Validation
* Pipeline Operation Verification
* Branch Instruction Testing
* Memory Access Validation
* End-to-End Program Execution

---

## Tools Used

### HDL

* Verilog HDL

### FPGA Toolchain

* Xilinx Vivado

### Verification

* Vivado Simulator

### Version Control

* Git
* GitHub

---

## Results

The processor successfully executes RV32I instructions using a 5-stage pipeline architecture.

Generated design artifacts include:

* RTL Schematic
* Simulation Waveforms
* Resource Utilization Report
* Timing Analysis Results

---

## Applications

* FPGA-Based Processor Design
* Embedded Computing Systems
* Computer Architecture Education
* VLSI Design Projects
* RISC-V Research and Development

---

## Future Enhancements

* Data Forwarding Unit
* Advanced Hazard Detection Unit
* Branch Prediction
* Instruction Cache
* Data Cache
* RV32IM Extension Support
* FPGA Hardware Deployment

---

## Author

Satya Prakash

Electronics and Communication Engineering

RTL Design | FPGA Design | VLSI Design | Computer Architecture
