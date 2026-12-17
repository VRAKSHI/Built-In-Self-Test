# Simulation and results

## Reconstructed test configuration

| Parameter | Value |
| --- | --- |
| LFSR A seed | `8'h09` |
| LFSR B seed | `8'h0A` |
| Test cycles | 32 |
| Golden signature | `8'h37` |
| Clock period | 10 ns |

## Original presentation observations

The submitted presentation reports:

| Seed | Fault condition | Generated signature | Golden signature | PASS |
| --- | --- | --- | --- | --- |
| `1001` | No fault | `3D` | `3D` | 1 |
| `1010` | No fault | `2A` | `2A` | 1 |
| `1100` | Carry fault injected | `5C` | `6D` | 0 |
| `1111` | Bit flip fault | `1C` | `3D` | 0 |

These values come from the original PDFs and should not be presented as values from the reconstructed source unless a Vivado regression reproduces them exactly.

## Independent model output

Running `python scripts/verify_model.py` with the reconstructed polynomial reports:

```text
fault-free  signature=37
bit-fault   signature=37
carry-fault signature=37
```

The identical reconstructed signatures illustrate the MISR aliasing limitation. The final implementation should improve diagnostic coverage by using more distinguishable response encoding or a longer test sequence.

## Recommended Vivado verification

1. Run the fault-free testbench.
2. Save the signature and PASS waveform.
3. Inject a stuck-at or bit fault.
4. Save a mismatched-signature waveform.
5. Repeat for at least one carry fault and one sum-bit fault.
6. Export timing or resource reports when available.
