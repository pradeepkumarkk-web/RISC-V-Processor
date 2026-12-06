# 32-bit RISC-V Processor Design

## Project Overview

An ongoing personal project focused on designing and functionally verifying a 32-bit RISC-V processor from scratch.

The project explores digital logic design, RTL development, computer architecture and hardware verification using VHDL and Verilog.

## Project Objectives

- Develop reusable RTL modules.
- Understand processor architecture and datapath design.
- Implement an RV32I processor.
- Develop testbenches for functional verification.
- Explore pipelining, hazard detection and data forwarding.

## Tools and Technologies

- VHDL
- Verilog
- GHDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Linux / WSL
- Git and GitHub

## Implementation Progress

### Phase 1 — Combinational Circuits (VHDL)

- [x] AND Gate
- [x] 2:1 Multiplexer
- [x] 4:1 Multiplexer
- [x] Half Adder
- [x] Structural Full Adder
- [x] 4-bit Ripple Carry Adder

### Phase 2 — Sequential Circuits (VHDL)

- [ ] SR Latch
- [ ] D Latch
- [ ] D Flip-Flop
- [ ] 4-bit Register
- [ ] Register with Enable and Reset

### Future Milestones

- [ ] 32-bit Arithmetic Logic Unit (ALU)
- [ ] Register File
- [ ] Program Counter
- [ ] Instruction Decoder
- [ ] Control Unit
- [ ] Instruction and Data Memory
- [ ] Single-cycle RV32I Processor
- [ ] Five-stage Pipelined Processor
- [ ] Hazard Detection and Data Forwarding
- [ ] Synthesis and Performance Analysis

## Verification

The VHDL modules are developed with dedicated testbenches and verified through functional simulation using GHDL and waveform analysis using GTKWave.

## Project Status

Under active development. VHDL is the primary implementation language, with Verilog implementations planned for inclusion after review.

## Author

**Pradeep Kumar**

M.Sc. Embedded Systems

Chemnitz University of Technology, Germany
