# CODE_WORK_PACKAGE — [WP-ID] — [SHORT TITLE]

- Status: DRAFT — DISKUSI DECISION REQUIRED
- Owner decision reference: [decision or requirement ID]
- Prepared date: [YYYY-MM-DD]
- Target branch: main

## Objective
[One measurable implementation outcome for approved App, Firmware or repository-Code work. Do not combine unrelated objectives.]

## Base source
- Base SHA: [40-character commit SHA]
- Base recursive tree SHA: [tree SHA]
- Current source/evidence state: [exact paths, CI/build/test provenance and evidence class]

## Allowed paths
- [Exact path or bounded glob]

## Explicit exclusions
- [Exact paths, behaviors, generated artifacts, external effects or operations outside this package.]

## Invariants
- [Existing App/source/API/behavior or safety property that must not regress.]
- Firmware deliverable is exactly one .ino source sketch at firmware/sketches/<SketchName>/<SketchName>.ino; the directory and filename basename must match.
- The owner compiles/flashes Firmware manually in ArduinoDroid. This package does not authorize ChatGPT to operate ArduinoDroid, upload, flash, access serial/devices, actuate GPIO, energize loads or perform physical testing.
- Preserve exact hardware identity uncertainty and approved electrical, power, thermal, hydraulic, condensation and fault-protection constraints.

## Dependencies and preconditions
- [Owner decision, requirement ID, datasheet/board identity, prior commit, framework/toolchain, dependency or external input.]
- [State what is verified, owner-reported, not verified or blocked.]

## Implementation outline
1. [Bounded implementation step.]
2. [Bounded implementation step.]

## Acceptance criteria
- [Observable source behavior or contract requirement and expected result.]
- [Required regression/unit/widget/host tests and expected pass result.]
- [Required formatter/analyzer/source validation checks and exact workflow.]
- [For Firmware, confirm the single .ino output and matching sketch directory/file basename.]
- [Explicitly identify checks that remain NOT RUN / NOT APPLICABLE and why.]

## Required evidence
- Exact resulting commit SHA and recursive tree SHA.
- Exact changed paths and complete diff/read-back.
- Exact test/analysis/build commands, tool versions, run/job/step IDs and outcomes.
- All failed, blocked or unrun checks and residual risks.
- Exact dependent Build App source SHA and source-closeout reference, when an App source change is included.

## Stop conditions
- Base SHA or relevant source paths do not match the inspected live repository.
- A required owner decision, exact part identity, datasheet, interface or safety invariant is missing.
- Implementation requires an unlisted path, dependency, behavior, electrical assumption or external operation.
- Any acceptance gate fails and cannot be repaired within the exact package scope.
- A physical operation, flash/upload, serial/device access, load energization, signing or release is requested without separate authorization and gate.

## Rollback / containment
[Describe reversible source rollback or safe containment. For documentation-only code, identify the last known-good commit. No Firmware physical operation is authorized by this package.]

## Dispatch and dependent App build handoff
Diskusi may mark this package READY_FOR_EXECUTION_COMMAND only after every section is complete, the base SHA is current, paths are exact, dependencies and invariants are verified, and acceptance/evidence/stop conditions are objectively testable. Publish the complete packet in the bounded active checkpoint and keep exactly one Code Full task READY. Code Full implements only this packet and closes it at an exact SHA after source-level validation, full diff review and read-back. Only then does Code Full issue the linked BUILD_APP_TASK for App build/QC. Child Build App remains Child-local and is task-scoped through WRITE_OBJECTIVE/WRITE_SCOPE. Parent Eksekusi performs source-level Code Full-equivalent work and does not run Flutter/Gradle/Android App builds or generate/verify App artifacts.


## Parent shared execution lane

All Child roles have full-repository read access. Parent authorization is sufficient for the exact enumerated cross-repository paths; no duplicate Child approval is required. Implementation writes remain limited to the current task's exact path/operation allowlist.

## Parent global App-build boundary
A Parent READY package may assign source-level App code/tests/workflows to Parent Eksekusi when exact paths are allowlisted. It never authorizes running the Child Build App workflow or producing an APK/AAB. Those checks/artifacts remain Child-local.
