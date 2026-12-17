# Contributing

1. Create a focused branch for your change.
2. Keep module interfaces and parameter names backward compatible.
3. Add or update a testbench case for functional or fault-injection changes.
4. Document measured simulation results rather than predicted results.
5. Run the behavioral and script checks before opening a pull request.

## Style

- Use active-low reset unless explicitly stated otherwise.
- Use non-blocking assignments in clocked processes.
- Use `begin`/`end` for multi-statement procedural blocks.
- Keep all Verilog identifiers lowercase with underscores.
