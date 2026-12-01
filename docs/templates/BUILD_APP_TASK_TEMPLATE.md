# BUILD_APP_TASK — [TASK-ID] — [SHORT TITLE]

- Status: DRAFT — DISKUSI DECISION REQUIRED
- Owner decision reference: [decision]
- Target workspace: BUILD_APP

## Source selection
- Repository: TenzoNkz/Logos-S10-App
- Code Full implementation task ID and closeout status: [ID / COMPLETED]
- Exact Code Full source commit SHA: [40-character SHA]
- Application framework/version: [exact version]
- Target platform and build profile: [target/profile]
- Code Full implementation acceptance evidence: [exact checks and links]

## Environment and dependencies
[Runner/toolchain, lockfile and required non-secret environment configuration.]

## Authorized build and QC steps
1. [Locked dependency check and exact toolchain versions.]
2. [Formatter/analyzer/test commands.]
3. [Exact Android build/package command.]
4. [Artifact existence, checksum and workflow evidence read-back.]

## Artifact and provenance
- Expected artifact name/type: [name/type]
- Required checksum/provenance: [requirements]
- Storage/release destination: [destination, only if approved]

## Repair-allowed App paths
Default: NONE. List each exact App path that may be edited only to repair a formatter, analyzer, test or build failure. A repair must be minimal, preserve approved behavior and be followed by affected tests plus the complete requested build.
- [Exact App path or NONE]

## Explicit release permission
- Signing: [NOT AUTHORIZED / explicitly authorized scope]
- Publishing/GitHub Release: [NOT AUTHORIZED / explicitly authorized scope]
- Credentials must never be included in the repository or report.

## Exclusions
- No new App feature or product-requirement implementation in Build App.
- App source/build/configuration edits are permitted only for minimum repair within the exact repair-allowed path list above.
- No Firmware source edits or Firmware compilation in Build App.
- No firmware compile, package, flash or device operation.
- [Other exact exclusions.]

## Acceptance criteria
[Exact pass/fail conditions, source SHA and artifact requirements.]

## Dispatch
For new App/Firmware implementation, Code Full issues this dependent task only after its implementation is COMPLETED and exact source SHA/evidence are recorded. Set one task to READY_FOR_BUILD_COMMAND in CHAT_TRANSFER.md and include the source SHA, exact commands, expected artifact, repair-allowed paths and stop conditions. A standalone build rerun may target a previously verified source SHA. Exactly one Build App task may be ready at a time.
