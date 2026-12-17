# Limitations and future work

## Current limitations

- The submitted PDFs provide summary plots but do not include HDL source or complete timing/resource reports.
- Signature comparison can alias faulty responses to the golden signature.
- The original report describes hardware overhead without a post-synthesis area or power comparison.
- The reconstructed implementation uses a small fixed test length.
- It has not been verified on synthesis/fault tools until Vivado and Icarus simulation are run.

## Recommended extensions

- Parameterize the LFSR polynomial and seed.
- Add stuck-at-0 and stuck-at-1 fault injection to individual adder nodes.
- Increase the test interval and calculate fault coverage.
- Add `pass_counter`, cycle counter, and signature capture status.
- Generate HDL and behavioral check files from the same test specification.
- Add post-synthesis timing, LUT, FF, and power reports.
- Replace the small MISR with a configurable-width response analyzer.
- Add a software test for normal adder operation.
- Add continuous integration waveform or log retention.
