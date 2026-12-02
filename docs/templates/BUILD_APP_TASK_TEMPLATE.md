# BUILD_APP_TASK — [TASK-ID] — [SHORT TITLE]

- Status: DRAFT — DISKUSI / CODE FULL DECISION REQUIRED
- Owner decision reference: [decision]
- Target workspace: Eksekusi Build App!

## Source closeout selection
- Source closeout type: [CODE_FULL_COMPLETED / PARENT_AUTHORIZED_SOURCE_CLOSEOUT / STANDALONE_BUILD_RERUN]
- Linked Code Full task ID and COMPLETED status: [ID / NOT APPLICABLE only for an explicitly documented standalone rerun]
- Parent package ID and exact App-source allowlist reference: [ID / NOT APPLICABLE]
- Prior source-validation run/job and terminal outcome: [exact IDs and SUCCESS]
- Exact source commit SHA: [40-character SHA]
- Exact recursive source tree SHA: [tree SHA]
- Application framework/version and committed lock: [Flutter/Dart/package versions]
- Target platform and build profile: [target/profile]
- Source-closeout limitations and unrun checks: [evidence]

New App/Firmware implementation requires a COMPLETED Code Full source closeout. A standalone build rerun requires previously source-validated exact-SHA evidence. A Parent-authorized closeout is acceptable only when the Parent READY package explicitly authorized the exact App source paths and the local packet records the exact source SHA and successful source-validation evidence.

## Environment and dependencies
[Hosted runner, Java/Android SDK, pinned Flutter/Dart toolchain, committed Pub lock and required non-secret environment configuration.]

## Authorized read-only build and QC steps
1. [Locked dependency check and exact toolchain versions.]
2. [Formatter check, analyzer and unit/widget test commands.]
3. [Exact Android debug build/package command.]
4. [Repository inventory, APK existence/size/SHA-256 and artifact round-trip verification.]

## Artifact and provenance
- Expected artifact name/type: [name/type]
- Required checksum/provenance: [requirements]
- Storage/retention: [approved private artifact destination and retention]
- Exact source SHA and workflow run/job/step evidence: [required records]

## Strict repository read-only boundary
Build App may execute only the explicitly listed dependency, formatter-check, analyzer, test, build, QC and artifact-verification commands. It MUST NOT create, edit, delete, move, format-in-place, generate, repair or commit any repository file. No repair allowlist exists. If any source, test, workflow, configuration, script or documentation defect is found, stop the affected validation, preserve exact diagnostics and return the defect to Code Full. Retry only after a corrected exact source SHA, a completed source closeout and a new READY task.

## Exclusions
- No App feature or product-requirement implementation.
- No repository file changes of any kind, including source, test, workflow, configuration, script, documentation or inventory edits.
- No Firmware source edits or Firmware compilation.
- No ArduinoDroid, flash/upload, serial/device access, GPIO actuation, load energization or physical operation.
- No production signing, GitHub Release, public distribution or Play Store publication unless separately owner-authorized.
- [Other exact exclusions.]

## Stop conditions
- Requested source SHA is not a commit or is not an ancestor of main.
- The source closeout type/evidence, source tree SHA or locked dependency state is missing or inconsistent.
- The workflow checks out a different SHA or any required toolchain/lockfile check fails.
- Any source/configuration/test/workflow/documentation defect, missing evidence or artifact mismatch occurs.
- A requested operation falls outside the strict read-only build/QC scope.

## Acceptance criteria
[Exact terminal workflow result, all required jobs/steps, source SHA, tool versions, tests/build result, artifact size/checksum, byte-for-byte artifact verification and explicit NOT-RUN/BLOCKED outcomes.]

## Dispatch
For new App/Firmware implementation, Code Full issues this linked BUILD_APP_TASK only after successful exact-SHA source closeout. A standalone build rerun may target a previously verified source SHA that remains an ancestor of main and is explicitly named in the READY task. A Parent-authorized source closeout is accepted only when its exact App-source paths are in the Parent READY allowlist and successful source-validation evidence is recorded. Set exactly one task to READY_FOR_BUILD_COMMAND in brain/operations/CHAT_TRANSFER.md; include the source-closeout type, exact SHA/tree, commands, expected artifact, evidence and stop conditions. The owner starts the separate Eksekusi Build App! conversation; Diskusi does not start an executor.
