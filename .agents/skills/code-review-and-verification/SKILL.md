---
name: code-review-and-verification
description: Use for firmware/source review, test strategy, static analysis, regression checks and evidence classification.
---
# Code Review and Verification

## Objective
Review implementation against accepted work package, requirements, safety invariants and regression surface.

## Procedure
1. Confirm exact base and final commit SHAs.
2. Read active checkpoint and package scope, exclusions, invariants and acceptance criteria.
3. Inspect changed files and adjacent callers, state ownership, configuration and tests.
4. Review boot/reset/fault behavior, invalid inputs, resource limits and concurrency.
5. Add focused normal-path and fault-path tests before broad refactoring.
6. Run format, static analysis, unit tests and target build where available.
7. Inspect full diff and repository state after tests.
8. Record exact commands, outputs and checks not run.

## Embedded review focus
GPIO boot levels and driver default state; sensor calibration and staleness; timing, watchdog and blocking calls; state-machine transitions; build target and memory configuration.

A test file is not a pass. Host tests do not prove GPIO behavior. A successful compile does not prove thermal performance. Keep CI, bench and owner-reported evidence distinct.
