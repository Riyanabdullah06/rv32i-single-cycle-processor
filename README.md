# RV32I Single-Cycle RISC-V Processor

A single-cycle implementation of the **RV32I** base integer instruction set of the
RISC-V architecture, written in **Verilog HDL** and verified with **Xilinx Vivado
(XSim)** behavioral simulation.

Every instruction is fetched, decoded, executed, accesses memory, and writes back
within a **single clock cycle**.

---

## Features

Supported instruction categories:

| Category | Format | Instructions |
|---|---|---|
| Register–register | R-type | `ADD` `SUB` `AND` `OR` `XOR` `SLL` `SRL` `SRA` `SLT` `SLTU` |
| Immediate arithmetic | I-type | `ADDI` |
| Load | I-type | `LW` |
| Store | S-type | `SW` |
| Branch | B-type | `BEQ` |
| Jump | J / I-type | `JAL` `JALR` |
| Upper immediate | U-type | `LUI` `AUIPC` |

Not implemented (out of scope): atomic (A), system (`ECALL`/`EBREAK`), and CSR instructions.

---

## Architecture

The datapath is composed of the following cooperating modules:

| Module | File | Role |
|---|---|---|
| Program Counter | `ProgramCounter.v` | Holds/updates the instruction address |
| Instruction Memory | `RamSp.v` | Read-only program memory (loaded via `$readmemh`) |
| Register File | `RegisterFile.v` | 32 registers, 2 read ports + 1 write port, `x0` hard-wired to 0 |
| Immediate Generator | `ImmediateGenerator.v` | Sign-extends I/S/B/U/J immediates |
| ALU | `ALU.v` | Arithmetic, logic, shift, and comparison operations |
| Control Unit | `controlunit.v` | Decodes opcode/funct3/funct7 into control signals |
| Data Memory | `datamemory.v` | Load/store storage (word addressed) |
| Top Processor | `processor.v` | Wires all modules + operand/write-back/next-PC muxes |
| Testbench | `Processor_tb.v` | Clock + reset stimulus, self-running program |

**Execution flow:** Fetch → Decode → Execute → Memory → Write Back (all in one cycle).

---

## Repository Structure

```
RV32I/
├── RV32I.srcs/
│   ├── sources_1/new/      # Verilog design sources
│   │   ├── processor.v
│   │   ├── ProgramCounter.v
│   │   ├── RamSp.v
│   │   ├── RegisterFile.v
│   │   ├── ImmediateGenerator.v
│   │   ├── ALU.v
│   │   ├── controlunit.v
│   │   └── datamemory.v
│   └── sim_1/new/
│       └── Processor_tb.v  # Testbench
├── Program.hex             # Test program (machine code image)
├── Processor_tb_behav.wcfg # Waveform configuration
├── Waveform.png            # Simulation capture
├── RV32I_Single_Cycle_Processor_Report.pdf  # Full project report
├── RV32I.xpr               # Vivado project file
└── README.md
```

---

## Test Program

`Program.hex` runs a short verification sequence:

```
00500093   // ADDI x1, x0, 5     -> x1 = 5
00A00113   // ADDI x2, x0, 10    -> x2 = 10
002081B3   // ADD  x3, x1, x2    -> x3 = 15
40110233   // SUB  x4, x2, x1    -> x4 = 5
00000013   // ADDI x0, x0, 0     -> NOP
00000013   // ADDI x0, x0, 0     -> NOP
```

The simulation confirms the program counter advancing by 4 each cycle, correct
instruction fetch, expected ALU results (5, 10, 15, 5), and write-back on the
correct clock edges. See `Waveform.png` and the PDF report for a cycle-by-cycle
analysis.

---

## How to Run

1. Open `RV32I.xpr` in **Xilinx Vivado**.
2. Ensure `Program.hex` is on the simulation path (the instruction memory loads it
   via `$readmemh`).
3. Run **Behavioral Simulation** with `Processor_tb` as the top module.
4. Inspect the waveform (`Processor_tb_behav.wcfg`).

---

## Documentation

A full report — architecture, per-module documentation, control-signal summary,
and waveform verification — is included:
**`RV32I_Single_Cycle_Processor_Report.pdf`**.

---

## Author

**Riyan Abdullah**
