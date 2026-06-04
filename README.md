# RISC-V 3-Stage Pipelined Processor

## Project Overview
This repository contains a basic 3-stage pipelined RISC-V processor implementing the RV32I base integer instruction set. The design is implemented in Verilog and is synthesizable for FPGA deployment.

---

## Key Features
- **RV32I CPU Core:** A 3-stage pipeline (Instruction Fetch/Decode, Execute, Writeback/Memory).
- **Harvard Architecture:** Separate Instruction Memory (`instr_mem`) and Data Memory (`data_mem`).
- **Synthesizable RTL:** The design is implemented in Verilog and written to be synthesizable for future FPGA deployment.
- **Embedded C Benchmarking:** Includes C programs compiled for bare-metal RISC-V execution to benchmark and verify the core functionality.

---

## Repository Structure

```text
RISC-V-Core
 |- rtl/             # Verilog RTL source files
 |  |- core/         # Pipeline stages and Memory modules (memory.v)
 |  |- top/          # Top-level integration (CPU + Memory)
 |- sw/              # Software stack and bare-metal C programs
 |  |- c/            # C benchmarks (speedup_bench.c, simple_math.c, etc.)
 |  |- asm/          # Assembly tests
 |  |- crt0.s        # C runtime initialization code
 |  |- linker.ld     # Linker script for instruction and data memory mapping
 |- Makefile         # Build system for compiling C code to RISC-V hex files
 |- tb_bench.v       # Top-level Verilog testbench for simulation
 |- elf2hex.py       # Utility to convert ELF binaries to hex files
```

---

## How It Works

1. **Memory Initialization:** The `Makefile` compiles bare-metal C programs (e.g., `simple_math.c` or `speedup_bench.c`) into `.hex` files. These files are loaded into the Instruction and Data memory modules during simulation initialization.
2. **Instruction Fetch & Decode (Stage 1):** The processor fetches instructions from the Instruction Memory based on the Program Counter (PC). The instruction is decoded to generate control signals and register addresses.
3. **Execution (Stage 2):** The ALU performs arithmetic, logical, and memory address calculations using values read from the register file. Branch conditions are also evaluated.
4. **Memory & Writeback (Stage 3):** For load/store instructions, the processor reads from or writes to the Data Memory. Finally, the computed ALU result or memory data is written back to the destination register.
5. **Verification:** The top-level testbench (`tb_bench.v`) supplies the clock and reset. Execution of the C program is verified by observing the waveform and checking memory states.

---

## Getting Started

### Prerequisites
To build the software and run the simulation, the following tools are required:
- RISC-V GNU Compiler Toolchain (`riscv-none-elf-gcc`)
- Python 3.x
- A Verilog Simulator (e.g., Xilinx Vivado, Verilator, or Icarus Verilog)

### Step 1: Compile the Software
The RISC-V instruction and data memory initialization files (`imem.hex` and `dmem.hex`) must be generated from the C source code. Run the following command in the root directory:
```bash
make sw WORKLOAD=simple_math
```
This command invokes the RISC-V compiler, links the `crt0.s` runtime, extracts the `.bin` segments, and uses `elf2hex.py` to generate the `.hex` memory files.

### Step 2: Run the Simulation
Compile the RTL and testbench files using your Verilog simulator.
If using Vivado, add `tb_bench.v` as the top-level simulation source in the GUI, along with the RTL files.

### Step 3: Analyze the Results
Run the testbench to simulate the execution of the RISC-V processor. Observe the waveform to verify correct execution of instructions, pipeline stages, and memory interactions.
