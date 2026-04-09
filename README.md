# RISC-V Pipelined Processor

5-stage pipelined RISC-V processor in Verilog · 40% performance improvement over single-cycle

---

## Overview

A fully functional 5-stage pipelined RISC-V processor implemented in Verilog, featuring hazard detection, data forwarding, and branch/jump handling. The pipeline achieves a verified 40% performance improvement over a single-cycle architecture.

Built as part of a Computer Architecture course at The American University in Cairo.

---

## Results

| Metric | Value |
|--------|-------|
| Pipeline Stages | 5 |
| Performance Improvement | 40% over single-cycle |
| Hazard Detection | Full data & control hazard handling |
| Forwarding | Full forwarding unit implemented |

---

## Pipeline Stages

| Stage | Description |
|-------|-------------|
| IF | Instruction Fetch |
| ID | Instruction Decode & Register Read |
| EX | Execute (ALU operations) |
| MEM | Memory Access |
| WB | Write Back |

---

## Tech Stack

| Component | Technology |
|-----------|------------|
| Language | Verilog |
| Target | FPGA (Seven-segment display driver included) |
| Simulation | Testbench included (`CPU_tb.v`) |

---

## Repository Structure
```
├── RISC_V.v                        # Top-level processor module
├── top.v                           # Top-level FPGA wrapper
├── CPU_tb.v                        # Testbench
├── ALU.v                           # Arithmetic Logic Unit
├── ALU_CU.v                        # ALU Control Unit
├── ControlUnit.v                   # Main control unit
├── hazardDetUnit.v                 # Hazard detection unit
├── forwardingUnit.v                # Data forwarding unit
├── BranchingUnit.v                 # Branch handling
├── JumpUnit.v                      # Jump handling
├── ImmGen.v                        # Immediate generator
├── InstMem.v                       # Instruction memory
├── DataMem.v                       # Data memory
├── RegFile.v                       # Register file
├── N_REG.v                         # Pipeline registers
├── N_2x1_mux.v                     # N-bit 2x1 multiplexer
├── mux_2to1.v                      # 2-to-1 multiplexer
├── DFlipFlop.v                     # D Flip-Flop
├── ShiftLeft1.v                    # Shift left unit
├── full_adder_1.v                  # 1-bit full adder
├── rca_8.v                         # 8-bit ripple carry adder
├── BCD.v                           # BCD converter
├── Four_Digit_Seven_Segment_Driver.v  # 7-segment display driver
└── README.md
```

---

## Features

- Full 5-stage pipeline: IF, ID, EX, MEM, WB
- Hazard detection unit for data and control hazards
- Data forwarding unit to minimize pipeline stalls
- Branch and jump handling
- FPGA-ready with seven-segment display driver
- Testbench included for simulation

---

## Running Simulation

Open the project in any Verilog simulator (ModelSim, Vivado, Icarus Verilog) and run:
```bash
# Using Icarus Verilog
iverilog -o cpu_sim CPU_tb.v RISC_V.v ALU.v ControlUnit.v hazardDetUnit.v forwardingUnit.v ...
vvp cpu_sim
```

---

## Authors

- **Omar Abdelhady** — [@3-bhd](https://github.com/3-bhd)
- **Muhammad Yasser Elghazaly** — [@my612](https://github.com/my612)

The American University in Cairo — Computer Architecture Course

The American University in Cairo — Computer Architecture Course
