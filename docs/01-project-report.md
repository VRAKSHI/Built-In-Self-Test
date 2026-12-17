# Project report

## Abstract

As Very-Large-Scale Integration circuits become larger and more complex, manufacturing test cost and test time become major constraints. Built-In-Self-Test (BIST) places test generation and response analysis circuitry in or near the device. This project proposes an 8-bit ripple-carry adder test architecture combining:

- A Linear Feedback Shift Register (LFSR) for pseudo-random patterns.
- An 8-bit ripple-carry adder as the Circuit Under Test (CUT).
- A Multiple Input Signature Register (MISR) for response compaction.
- A controller and golden-signature comparator for pass/fail decisions.

## Objectives

1. Generate repeatable pseudo-random inputs from an on-chip LFSR.
2. Apply the vectors to an 8-bit ripple-carry adder.
3. Compact the CUT response into a MISR signature.
4. Detect injected bit and carry faults.
5. Demonstrate the architecture with Verilog HDL and simulation.

## Architecture

The top-level module has normal and test modes. In normal mode, external operands and carry-in feed the adder. In test mode, the controller enables two 8-bit LFSRs and routes their values to the adder. The adder sum and carry are folded into the MISR input. At the end of the configured test cycle count, the controller compares the MISR signature with `GOLDEN_SIGNATURE`.

## Verification approach

- Start with a reset to initialize the LFSRs, MISR, and controller.
- Assert `bist_start`.
- Run the configured number of test cycles.
- Observe `done`, `pass`, and `generated_signature`.
- Repeat with `bit_fault` or `carry_fault` asserted.

## Original report artifacts

- `VLSI_Report-ec193,ec237.pdf`
- `VLSI_CTT_MINI_PROJECT.pdf`

The original PDFs are retained as submitted evidence. The Verilog implementation is an executable reference reconstruction and should be regenerated in Vivado for a final waveform snapshot.
