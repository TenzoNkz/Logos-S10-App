# BUILD_APP_TASK — [TASK-ID] — [SHORT TITLE]

- Status: DRAFT — DISKUSI DECISION REQUIRED
- Owner decision reference: [decision]
- Target workspace: BUILD_APP

## Source selection
- Repository: TenzoNkz/Logos-S10-App
- Source commit SHA or deterministic selection rule: [exact SHA/rule]
- Application framework/version: [exact version]
- Target platform and build profile: [target/profile]

## Environment and dependencies
[Runner/toolchain, lockfile and required non-secret environment configuration.]

## Authorized build and QC steps
1. [Dependency check.]
2. [Formatter/analyzer/test.]
3. [Exact build/package command.]

## Artifact and provenance
- Expected artifact name/type: [name/type]
- Required checksum/provenance: [requirements]
- Storage/release destination: [destination, only if approved]

## Explicit release permission
- Signing: [NOT AUTHORIZED / explicitly authorized scope]
- Publishing/GitHub Release: [NOT AUTHORIZED / explicitly authorized scope]
- Credentials must never be included in the repository or report.

## Exclusions
- No application/firmware source edits in Build App.
- No firmware compile, package, flash or device operation.
- [Other exact exclusions.]

## Acceptance criteria
[Exact pass/fail conditions, source SHA and artifact requirements.]

## Dispatch
Only after Diskusi review, change status to READY_FOR_BUILD_COMMAND in CHAT_TRANSFER.md. Exactly one Build App task may be ready at a time.
