# BUILD_APP_TASK — [TASK-ID] — [SHORT TITLE]

- Status: DRAFT — OWNER AUTHORIZATION / SOURCE-CLOSEOUT REVIEW REQUIRED
- Owner authorization reference: [explicit owner authorization naming this exact LOGOS task ID and its exact 40-character source SHA]
- Target workspace: Eksekusi Build App!

## Authorization mode and source closeout

- Build authorization mode: [DEPENDENT_CODE_FULL_BUILD / STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN]
- Source closeout type: [CODE_FULL_COMPLETED / PARENT_AUTHORIZED_SOURCE_CLOSEOUT]
- Exact source commit SHA: [40-character SHA]
- Exact recursive source tree SHA: [40-character tree SHA]
- Source Validation run/job/result: [run ID / job ID / terminal SUCCESS]
- Source Validation exact SHA: [must equal Exact source commit SHA]
- Source closeout evidence: [exact evidence and limitations]

### Conditional provenance — complete exactly one branch

**DEPENDENT_CODE_FULL_BUILD / CODE_FULL_COMPLETED:**

- Code Full task ID: [LOGOS task ID]
- Code Full closeout status: COMPLETED
- Code Full implementation SHA: [40-character SHA; must equal Exact source commit SHA]
- Code Full recursive source tree SHA: [40-character tree SHA; must equal Exact source tree SHA]
- Parent package ID: NOT APPLICABLE.
- Parent package status: NOT APPLICABLE.
- Parent package READY evidence at authorization: NOT APPLICABLE.
- Parent allowlisted App path(s) and operation(s): NOT APPLICABLE.

**STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN / PARENT_AUTHORIZED_SOURCE_CLOSEOUT:**

- Owner authorization reference: [explicit owner instruction authorizing this exact BUILD_APP_TASK ID and source SHA]
- Parent package ID: [BRAIN package ID]
- Parent package status: COMPLETED
- Parent package READY evidence at authorization: [exact Parent checkpoint and owner approval reference]
- Parent allowlisted App path(s) and operation(s): [exact repository paths and ADD/MODIFY operations from the Parent READY package]
- Code Full task ID: NOT APPLICABLE — no Code Full implementation closeout is claimed.
- Code Full closeout status: NOT APPLICABLE.
- Code Full implementation SHA: NOT APPLICABLE — do not invent or require a Code Full implementation SHA for the Parent source-closeout class.
- Code Full recursive source tree SHA: NOT APPLICABLE.
- Source Validation run/job/result and exact-SHA match remain mandatory.

A READY task must select exactly one mode/type pair. The two valid pairs are DEPENDENT_CODE_FULL_BUILD + CODE_FULL_COMPLETED, or STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN + PARENT_AUTHORIZED_SOURCE_CLOSEOUT. A source SHA by itself, a Parent path allowlist by itself, a conversation transcript or a historical task does not authorize execution. The Parent class is not a grandfathered exception and authorizes only the named read-only standalone build.

## Environment and dependencies

[Hosted runner, Java/Android SDK, pinned Flutter/Dart toolchain, committed Pub lock and required non-secret environment configuration.]

## Exact build scope

[List the exact formatter-check, analyzer, test, debug-build, QC, inventory and artifact commands.]

## Expected artifact and provenance

- Artifact: [exact filename and type]
- Required checksum/provenance: [requirements]
- Storage/retention: [approved private artifact destination and retention]
- Exact source SHA and workflow run/job/step evidence: [required records]

## Strict repository read-only boundary

Build App may execute only the explicitly listed dependency, formatter-check, analyzer, test, build, QC and artifact-verification commands. It MUST NOT create, edit, delete, move, format-in-place, generate, repair or commit any repository file. No repair allowlist exists. If any source, test, workflow, configuration, script or documentation defect is found, stop the affected validation, preserve exact diagnostics and return the defect to Code Full. Retry only after the responsible owner has closed the defect and issued a new READY task with the appropriate exact-SHA provenance class. Build App never receives a file-write permission.

## Exclusions

- No App feature or product-requirement implementation.
- No Firmware source, compilation, flashing, serial/device access, GPIO actuation or physical hardware operation.
- No production signing, release publication, Play Store upload, credentials or secrets unless separately authorized in a distinct task.

## Stop conditions

- The selected authorization mode and source closeout type are missing, inconsistent or both branches are populated.
- A dependent build lacks a completed Code Full task and matching implementation/source/tree SHA.
- A standalone Parent rerun lacks exact owner authorization, a completed Parent package, the exact App-source path/operation allowlist, or matching exact-SHA Source Validation run/job evidence.
- Requested source SHA is not a commit or is not an ancestor of main.
- The workflow checks out a different SHA or any required toolchain/lockfile check fails.
- Any source/configuration/test/workflow/documentation defect, missing evidence or artifact mismatch occurs.
- A requested operation falls outside the strict read-only build/QC scope.

## Acceptance criteria

[Exact terminal workflow result, all required jobs/steps, source SHA, tool versions, tests/build result, artifact size/checksum, byte-for-byte artifact verification and explicit NOT-RUN/BLOCKED outcomes.]

## Dispatch

For new App/Firmware implementation, Code Full issues the linked BUILD_APP_TASK only after successful exact-SHA source closeout. A standalone Parent-authorized rerun may be staged only under the explicit owner authorization and complete Parent provenance contract above; Diskusi must record the owner decision, completed Parent package, exact App-source allowlist, exact source/tree SHA and successful Source Validation run/job. Set exactly one BUILD_APP_TASK to READY_FOR_BUILD_COMMAND in brain/operations/CHAT_TRANSFER.md. The owner starts the separate Eksekusi Build App! conversation; Diskusi does not start an executor.
