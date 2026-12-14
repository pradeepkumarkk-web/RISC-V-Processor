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

### Phase 3 — Processor Building Blocks (In Progress)

#### Arithmetic Logic Unit (Completed)

- [x] Parameterized Binary Adder
- [x] Parameterized Binary Subtractor
- [x] Logical Operations Unit
- [x] RV32I Shift Operations Unit
- [x] Signed and Unsigned Comparison Unit
- [x] Integrated 32-bit Arithmetic Logic Unit

#### Remaining Processor Components

- [ ] Register File
- [ ] Program Counter
- [ ] Instruction Decoder
- [ ] Immediate Generator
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

## Arithmetic Logic Unit

The integrated 32-bit ALU follows a hierarchical RTL architecture, combining independently developed arithmetic, logical, shift and comparison units.

A 4-bit internal ALU control signal selects the required operation through multiplexer-based result selection.

### Supported ALU Operations

| ALU Control | Operation | Description |
|---|---|---|
| 0000 | ADD | Addition |
| 0001 | SUB | Subtraction |
| 0010 | AND | Bitwise AND |
| 0011 | OR | Bitwise OR |
| 0100 | XOR | Bitwise XOR |
| 0101 | SLL | Logical Left Shift |
| 0110 | SRL | Logical Right Shift |
| 0111 | SRA | Arithmetic Right Shift |
| 1000 | SLT | Signed Set Less Than |
| 1001 | SLTU | Unsigned Set Less Than |

The ALU also implements:

- 32-bit operand and result interfaces.
- Modular arithmetic with carry and borrow handling in the arithmetic submodules.
- RV32I-compatible 5-bit shift amount selection.
- Signed and unsigned operand interpretation.
- Internal zero flag generation for future branch control.
- Deterministic zero output for reserved ALU control values.

The ALU control encoding is an internal design choice and is not the official RISC-V instruction encoding.

## Technical Highlights

- Structural, behavioral and dataflow modeling in VHDL.
- Hierarchical RTL design and component reuse.
- Parameterized hardware design using VHDL generics.
- Clock-driven sequential logic.
- Register enable and synchronous reset implementation.
- Combinational arithmetic and logical datapath design.
- Multiplexer-based ALU operation selection.
- Signed and unsigned arithmetic using IEEE numeric_std.
- Assertion-based functional verification.
- Functional simulation and waveform-based verification.
- Feature-wise version control using Git.

## Verification

Each completed VHDL module includes a dedicated testbench.

Functional simulation is performed using GHDL, with waveform analysis using GTKWave.

### Parameterized Control Register Verification

The parameterized control register has been verified in its 32-bit configuration for:

- Rising-edge triggered data storage.
- Enable-controlled data retention.
- Synchronous reset operation.
- Reset priority over enable.
- Most significant and least significant bit storage.
- Complementary output generation.

### ALU Functional Verification

The integrated 32-bit ALU has successfully passed 30 directed assertion-based test cases.

| Verification Category | Test Cases | Result |
|---|---:|---|
| Arithmetic Operations | 8 | Passed |
| Logical Operations | 6 | Passed |
| Shift Operations | 8 | Passed |
| Comparison Operations | 6 | Passed |
| Reserved Control Values | 2 | Passed |
| **Total** | **30** | **Passed** |

The verification includes:

- Normal arithmetic operations.
- Arithmetic overflow and wraparound behavior.
- Negative subtraction results.
- Complementary and identical logical operands.
- Maximum shift amounts.
- Arithmetic right shift sign extension.
- RV32I shift amount masking.
- Signed and unsigned comparison behavior.
- Zero flag validation.
- Selected reserved ALU control values.

All 30 integrated ALU test cases passed without assertion failures.

Verification currently focuses on directed functional testing of the 32-bit configuration. Exhaustive verification, randomized testing and processor-level verification are planned for later stages.

## Project Status

| Milestone | Completed RTL Modules | Status |
|---|---:|---|
| Combinational Circuits | 6 | Completed |
| Sequential Circuits | 7 | Completed |
| Arithmetic Logic Unit | 6 | Completed |
| **Total** | **19** | |

**Milestone 01: Digital Logic Fundamentals — Completed**

**Milestone 02: 32-bit Arithmetic Logic Unit — Completed**

**Next Milestone: 32 x 32-bit RISC-V Register File**

The project is under active development. VHDL is the primary implementation language, with Verilog implementations planned for inclusion after review.

## Author

**Pradeep Kumar**

M.Sc. Embedded Systems

Chemnitz University of Technology, Germany
