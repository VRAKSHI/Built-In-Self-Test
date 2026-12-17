# Built-In-Self-Test

[![Verilog](https://img.shields.io/badge/HDL-Verilog-blue.svg)](src)
[![Vivado](https://img.shields.io/badge/Tool-Xilinx%20Vivado-orange.svg)](docs/03-simulation-and-results.md)
[![License](https://img.shields.io/badge/License-Not%20specified-lightgrey.svg)](#license)

An 8-bit **Built-In-Self-Test (BIST)** architecture for detecting faults in a ripple-carry adder. The design uses Linear Feedback Shift Registers (LFSRs) to generate pseudo-random test patterns, a Multiple Input Signature Register (MISR) to compact the response, and a controller to compare the result with a known-good (golden) signature.

## Project overview

| Item | Description |
| --- | --- |
| Circuit Under Test (CUT) | 8-bit ripple-carry adder |
| Test Pattern Generator | 8-bit LFSR |
| Response Analyzer | 8-bit MISR |
| HDL | Verilog-2001 compatible |
| Verification | Xilinx Vivado simulation and provided testbench |
| Status | Educational research/mini-project implementation |

## Repository structure

```text
.
├── src/
│   ├── bist_top.v                 # Top-level BIST integration
│   ├── bist_controller.v          # Test sequencing and pass/fail decision
│   ├── lfsr.v                     # Pseudo-random pattern generator
│   ├── misr.v                     # Response compaction
│   ├── ripple_carry_adder.v       # 8-bit circuit under test
│   └── full_adder.v               # 1-bit adder primitive
├── tb/
│   └── bist_top_tb.v              # Functional and fault-injection testbench
├── docs/
│   ├── 01-project-report.md
│   ├── 02-architecture.md
│   ├── 03-simulation-and-results.md
│   └── 04-limitations-and-future-work.md
├── scripts/
│   └── verify_model.py            # Independent behavioral model
├── VLSI_Report-ec193,ec237.pdf    # Original report
└── VLSI_CTT_MINI_PROJECT.pdf      # Original presentation
```

## Architecture

```mermaid
flowchart LR
    CLK[Clock] --> C[BIST Controller]
    RST[Reset] --> C
    C -->|enable / test mode| L1[LFSR A]
    C -->|enable / test mode| L2[LFSR B]
    L1 --> RCA[8-bit Ripple Carry Adder]
    L2 --> RCA
    RCA --> M[MISR]
    C --> M
    M --> CMP[Signature Comparator]
    GOLDEN[Golden Signature] --> CMP
    CMP --> PASS[PASS / FAIL]
```

During normal operation, the adder receives external inputs. During test mode, the controller enables the LFSRs and routes their generated vectors to the adder. The adder response is compacted in the MISR and compared against the golden signature.

## Quick start

### Vivado

1. Create or open a Verilog RTL project.
2. Add every file in `src/`.
3. Set `tb/bist_top_tb.v` as the simulation top.
4. Run behavioral simulation.
5. Inspect `pass`, `generated_signature`, and the displayed seed/fault summary.

### Icarus Verilog

```sh
iverilog -g2012 -s bist_top_tb \
  src/full_adder.v src/ripple_carry_adder.v src/lfsr.v src/misr.v \
  src/bist_controller.v src/bist_top.v tb/bist_top_tb.v
vvp a.out
```

### Independent model check

```sh
python scripts/verify_model.py
```

## Test results

The original report documents signature mismatches and matches for selected seeds and injected fault conditions. Repository-supplied simulation artifacts must be backed by HDL simulation for each submitted result. The independent verification script currently reports the expected signatures and pass/fail outcomes produced by the reconstructed model.

See [simulation and results](docs/03-simulation-and-results.md) for the full test methodology and interpretation.

## Authors

- Neha Narasimha - PES1UG23EC193
- Rakshitha V - PES1UG23EC237

Guidance: Dr. Nirmala Devi M, Professor, Department of ECE, PES University.

## License

No open-source license was included in the original project. A license should be chosen before third-party reuse or redistribution.