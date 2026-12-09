# 32-bit RISC-V Processor Design

## Project Overview

An ongoing personal project focused on designing and functionally verifying a 32-bit RISC-V processor from scratch.

The project follows a bottom-up approach, starting with fundamental digital logic circuits and progressing towards a single-cycle RV32I processor and a five-stage pipelined architecture.

## Project Objectives

- Develop modular, reusable and parameterized RTL designs.
- Understand processor architecture and datapath design.
- Implement a 32-bit RV32I processor.
- Develop dedicated testbenches for functional verification.
- Explore pipelining, hazard detection and data forwarding.
- Perform synthesis and performance analysis.

## Tools and Technologies

| Category | Tools |
|---|---|
| Hardware Description Languages | VHDL, Verilog |
| Simulation | GHDL, Icarus Verilog |
| Waveform Analysis | GTKWave |
| Development Environment | Visual Studio Code |
| Operating System | Linux / WSL |
| Version Control | Git and GitHub |

## Implementation Progress

### Phase 1 — Combinational Circuits (Completed)

- [x] AND Gate
- [x] 2:1 Multiplexer
- [x] 4:1 Multiplexer
- [x] Half Adder
- [x] Structural Full Adder
- [x] 4-bit Ripple Carry Adder

### Phase 2 — Sequential Circuits (Completed)

- [x] SR Latch
- [x] Structural D Latch
- [x] Structural D Flip-Flop (Master-Slave)
- [x] Behavioral D Flip-Flop
- [x] 4-bit Register
- [x] 4-bit Register with Enable and Synchronous Reset
- [x] Parameterized Control Register (32-bit configuration verified)

### Phase 3 — Processor Building Blocks (Upcoming)

- [ ] 32-bit Arithmetic Logic Unit (ALU)
- [ ] Register File
- [ ] Program Counter
- [ ] Instruction Decoder
- [ ] Control Unit
- [ ] Instruction and Data Memory

### Phase 4 — Processor Integration (Planned)

- [ ] Single-cycle RV32I Processor
- [ ] Five-stage Pipelined Processor
- [ ] Hazard Detection Unit
- [ ] Data Forwarding Unit
- [ ] Processor-level Functional Verification

### Phase 5 — Synthesis and Performance Analysis (Planned)

- [ ] RTL Synthesis
- [ ] Timing Analysis
- [ ] Resource Utilization Analysis
- [ ] Performance Evaluation

## Technical Highlights

- Structural, behavioral and dataflow modeling in VHDL.
- Hierarchical RTL design and component reuse.
- Parameterized hardware design using VHDL generics.
- Clock-driven sequential logic.
- Register enable and synchronous reset implementation.
- Functional simulation and waveform-based verification.
- Feature-wise version control using Git.

## Verification

Each completed VHDL module includes a dedicated testbench.

Functional simulation is performed using GHDL, with waveform analysis using GTKWave.

The parameterized control register has been verified in its 32-bit configuration for:

- Rising-edge triggered data storage.
- Enable-controlled data retention.
- Synchronous reset operation.
- Reset priority over enable.
- Most significant and least significant bit storage.
- Complementary output generation.

## Project Status

**Milestone 01: Digital Logic Fundamentals — Completed**

- Combinational circuits: 6/6 completed.
- Sequential circuits: 7/7 completed.
- Total completed RTL modules: 13.

**Next Milestone:** 32-bit Arithmetic Logic Unit (ALU).

The project is under active development. VHDL is the primary implementation language, with Verilog implementations planned for inclusion after review.

## Author

**Pradeep Kumar**

M.Sc. Embedded Systems

Chemnitz University of Technology, Germany
