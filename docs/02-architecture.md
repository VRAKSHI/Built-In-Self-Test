# Architecture

## Normal operation

The ripple-carry adder receives `normal_a`, `normal_b`, and `normal_cin`. Test-mode fault ports do not affect normal operation unless explicitly enabled.

## Test mode

1. `bist_controller` asserts `test_enable`.
2. Two LFSRs produce 8-bit input operands each cycle.
3. The ripple-carry adder calculates sum and carry.
4. The MISR consumes `sum XOR carry`.
5. After `TEST_CYCLES`, the controller releases test mode and compares the signature.

## LFSR

The reconstructed LFSR uses seed parameters and taps at bits 8, 6, 5, and 4:

```text
feedback = q[7] XOR q[5] XOR q[4] XOR q[3]
q_next = {q[6:0], feedback}
```

Both seed and polynomial should be documented and kept consistent with the final synthesized Vivado model.

## MISR

The MISR compresses the adder response on every test clock. Signature compaction is lossy: distinct fault-free and faulty responses can theoretically alias. The golden signature therefore does not prove exhaustively that a circuit is defect-free.
