# CODE_WORK_PACKAGE — [WP-ID] — [SHORT TITLE]

- Status: DRAFT — DISKUSI DECISION REQUIRED
- Owner decision reference: [decision or requirement ID]
- Prepared date: [YYYY-MM-DD]
- Target branch: main

## Objective
[One measurable implementation outcome for approved App and/or Firmware source implementation. Code Full is the primary implementation owner for both lanes.]

## Context and current evidence
[Live source state, exact commit SHA, relevant requirements, hardware/toolchain prerequisites and evidence class.]

## Allowed paths
- [Exact path]
- [Exact path]

## Explicit exclusions
- [Paths, behavior or operations outside this package.]

## Invariants
- [Existing behavior or safety property that must not regress.]
- Firmware deliverable is a single .ino source sketch. Its parent sketch directory and .ino basename must match.
- The owner compiles the .ino manually in ArduinoDroid; that operation is not claimed or authorized by a source package.
- Firmware flashing and physical hardware operation remain owner-operated and are not authorized by this package.

## Dependencies and preconditions
- [Datasheet, decision, prior commit, framework/toolchain or owner input.]

## Implementation outline
1. [Bounded step.]
2. [Bounded step.]

## Acceptance criteria
- [Observable App and/or Firmware source behavior or contract requirement.]
- [For Firmware, confirm the single .ino output and matching sketch directory/file basename.]
- [Observable source behavior or artifact requirement.]
- [Required tests and expected result.]
- [Required formatter/analyzer/build checks.]

## Required evidence
- Exact resulting commit SHA.
- Changed paths and complete diff review.
- Exact test/analysis/build commands and outcomes.
- Unrun checks and residual risks.

## Dispatch and dependent App build handoff
Only after Diskusi review, change status to READY_FOR_EXECUTION_COMMAND and publish the complete package in the bounded active checkpoint of CHAT_TRANSFER.md. Exactly one Code package may be ready at a time. After successful implementation, source-level checks, exact diff review and read-back, Code Full closes the package at an exact SHA and prepares the dependent BUILD_APP_TASK. Do not claim Android App build success from source-level checks alone.
