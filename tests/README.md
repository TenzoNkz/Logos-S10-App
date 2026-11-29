# Automated Tests

This directory is reserved for host-side and cross-layer tests as the project structure is established.

## Placement guidance
- Keep pure logic/state-machine tests close to a clearly documented test target.
- Keep hardware-dependent tests separate from host tests.
- Name test files after the behavior or contract they verify.
- Every test must state whether it exercises pure logic, source structure, simulation, target compilation or physical hardware.

A test file existing in the repository is not evidence that it has run. Record exact commands and outcomes in the relevant work package or validation report.
