# BUILD_APP_TASK — [TASK-ID] — [SHORT TITLE]

- Status: DRAFT — DISKUSI DECISION REQUIRED
- Owner decision reference: [decision]
- Target workspace: Eksekusi Build App!

## Source selection
- Repository: TenzoNkz/Logos-S10-App
- Linked Code Full implementation task ID and closeout status: [ID / COMPLETED]
- Exact source commit SHA: [40-character SHA]
- Recursive source tree SHA: [tree SHA]
- Application framework/version: [exact Flutter/Dart/package versions]
- Target platform and build profile: [target/profile]
- Code Full source-level acceptance evidence: [exact checks, run/job IDs and links]

## Environment and dependencies
[Hosted runner, Java/Android SDK, pinned Flutter/Dart toolchain, committed lockfile and required non-secret environment configuration.]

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
Build App may execute only the explicitly listed dependency, formatter-check, analyzer, test, build, QC and artifact-verification commands. It MUST NOT create, edit, delete, move, format-in-place, generate, repair or commit any repository file. No repair allowlist exists. If any source, test, workflow, configuration, script or documentation defect is found, stop the affected validation, preserve exact diagnostics and return the defect to Code Full. Retry only after Code Full provides a corrected exact source SHA and a new READY task.

## Exclusions
- No App feature or product-requirement implementation.
- No repository file changes of any kind, including source, test, workflow, configuration, script, documentation or inventory edits.
- No Firmware source edits or Firmware compilation.
- No ArduinoDroid, flash/upload, serial/device access, GPIO actuation, load energization or physical operation.
- No production signing, GitHub Release, public distribution or Play Store publication unless separately owner-authorized.
- [Other exact exclusions.]

## Stop conditions
- Requested source SHA is not a commit or is not an ancestor of main.
- The workflow checks out a different SHA or any required toolchain/lockfile check fails.
- Any source/configuration/test/workflow/documentation defect, missing evidence or artifact mismatch occurs.
- A requested operation falls outside the strict read-only build/QC scope.

## Acceptance criteria
[Exact terminal workflow result, all required jobs/steps, source SHA, tool versions, tests/build result, artifact size/checksum, byte-for-byte artifact verification and explicit NOT-RUN/BLOCKED outcomes.]

## Dispatch
For new App/Firmware implementation, Code Full issues this linked BUILD_APP_TASK only after successful exact-SHA source closeout. Set exactly one task to READY_FOR_BUILD_COMMAND in `brain/operations/CHAT_TRANSFER.md` and identify the exact source SHA, commands, expected artifact, evidence and stop conditions. A standalone build rerun may target a previously verified source SHA that remains an ancestor of main and is explicitly named in the READY task. The owner starts the separate Eksekusi Build App! conversation; Diskusi does not start an executor.
