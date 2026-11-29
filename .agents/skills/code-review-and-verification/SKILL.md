---
name: code-review-and-verification
description: Use for app/firmware code review, work-package scope, regression analysis, test strategy, static analysis and exact-SHA evidence.
---

# Code Review and Verification

## Objective
Review implementation against the accepted Code Work Package, approved requirements, safety invariants and regression surface.

## Procedure
1. Confirm exact base SHA, current main HEAD and active Code Work Package.
2. Verify exactly one package is marked READY_FOR_EXECUTION_COMMAND.
3. Read allowed paths, exclusions, dependencies, invariants, acceptance criteria and stop conditions.
4. Inspect changed files plus callers, state ownership, interfaces, configuration, tests and workflow consumers.
5. Review normal paths, invalid inputs, reset/fault behavior, resource limits, timing and concurrency.
6. Add focused tests for expected behavior and fault cases when included in scope.
7. Run formatting, analyzer, unit tests and target compile only when the package requires them and the environment supports them.
8. Review the complete diff, generated files and repository state.
9. Verify the resulting commit and exact validation evidence.
10. Update checkpoint/report and stop after the one authorized package.

## Embedded review focus
- GPIO boot levels and external driver default state.
- Sensor calibration, conversion, stale-data and plausibility.
- Watchdog, timing, task priority, blocking operations and memory.
- State-machine transitions, interlocks and restart behavior.
- Build target, partition/Flash/PSRAM configuration and dependencies.

## App review focus
- State ownership, navigation, persistence and lifecycle.
- Permissions, secrets, network/data handling and accessibility.
- Error/loading/empty states, localization and responsive layouts.
- Platform integration and release provenance.

## Evidence rules
A test file is not a pass. A source-contract test is not runtime behavior proof. Host tests do not prove GPIO behavior. A successful compile does not prove thermal performance. Keep CI, build, owner-reported and bench evidence distinct.

## Stop conditions
Stop for absent/ambiguous task, scope expansion, unknown protected invariant, unverified required component, unavailable toolchain or failed acceptance gate without an in-scope repair.
