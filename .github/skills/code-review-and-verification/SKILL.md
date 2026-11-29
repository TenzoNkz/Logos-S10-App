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

## Finding quality and anti-slop review

- Review the actual diff and its surrounding behavior, not the author's intent or the commit message. Verify every finding against exact changed lines and current callers/invariants.
- Report only actionable, substantiated defects. Do not invent findings to fill a quota; explicitly report no findings when none are proven. Separate correctness/safety defects from style preferences and optional refactors.
- Rank findings consistently: P0 critical safety/security/data-loss exposure; P1 high-impact functional failure or protected-invariant violation; P2 meaningful normal defect or missing essential regression coverage; P3 low-risk maintainability issue only when concrete and worth fixing.
- Prefer the smallest correct fix. Reject speculative abstractions, duplicate state, unnecessary dependencies, generic boilerplate, unused options and mechanical comments. Keep comments only where they protect non-obvious intent, units, sequencing, state ownership, safety invariants or side effects.
- Do not treat AI-generated code or prose as verified by virtue of polish. Re-check assumptions, API/source evidence, tests and exact results independently.

## Stop conditions
Stop for absent/ambiguous task, scope expansion, unknown protected invariant, unverified required component, unavailable toolchain or failed acceptance gate without an in-scope repair.
