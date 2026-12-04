# LOGOS S10 Child Operating Model

LOGOS uses three separate conversations with the Parent-approved role boundaries.

| Role | Repository permission | Required sequence |
|---|---|---|
| Diskusi! | Read/write all paths except `app/**` and `firmware/**` | Research, decide and prepare CODE_WORK_PACKAGE |
| Eksekusi Code Full! | Full repository read/write for the approved task | Implement, test and close at exact SHA; then issue BUILD_APP_TASK |
| Eksekusi Build App! | Task-scoped App/build writes | Execute formatter/checks/tests/build/QC/artifact verification; minimum failure-led repairs only within exact task WRITE_OBJECTIVE/WRITE_SCOPE |

Build App may commit only minimum evidence-led repairs required by an observed failing step and the active task's exact WRITE_OBJECTIVE/WRITE_SCOPE. The workflow verifies every changed path and operation, the task-specific commit marker, retry evidence and declared cycle cap. WRITE_SCOPE=NONE is run-only with zero repair cycles; no static folder-level repair allowlist applies.

Task sequence: Diskusi → CODE_WORK_PACKAGE → Code Full exact-SHA closeout → Child-local BUILD_APP_TASK → Build App QC/artifact verification. Build App may make only task-scoped minimum repairs under exact WRITE_OBJECTIVE/WRITE_SCOPE. Parent Eksekusi is global Code Full and never runs App builds.


## DEC-BRAIN-017 — current global execution-lane contract — 2026-12-03

This current Parent-approved contract supersedes older contradictory role, folder-boundary and Build App read-only wording in this file. Parent Brain remains the central authority for global policy and exact cross-repository work orders. A Parent package authorizes its exact enumerated paths and operations; do not demand duplicate Child-local approvals or READY slots for those paths.

- All three Child roles have full-repository read access. A load manifest describes reading, not write permissions.
- Diskusi! is the discussion, decision, task-packet and durable-memory lane. It writes canonical checkpoint, status, handover, memory, decision and approved task-packet records only; it does not implement source or trigger external build effects.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! remains Child-local. It performs Flutter/Android validation, Debug APK build/QC and artifact verification, and may make minimum evidence-led repairs only under exact task WRITE_OBJECTIVE/WRITE_SCOPE. WRITE_SCOPE=NONE is run-only; non-empty scope requires exact path/operation entries, a task marker, IN_PROGRESS/retry-enabled state, actual failing-step evidence, full diff verification and a 1–3 repair-cycle cap (default 3). Parent Eksekusi never runs App builds.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.

## DEC-BRAIN-019 role clarification
Parent Diskusi is global Child-Diskusi equivalent; Parent Eksekusi is global Child Code Full and never runs App builds. Child Build App is Child-local and task-scoped, not universally read-only. Preserve LOGOS local-only simulator and electrical/thermal/hydraulic/firmware safety boundaries.

## DEC-BRAIN-020 — source CI and Build App trigger separation

Code Full pushes trigger only `.github/workflows/app-code-validation.yml` for source-quality checks. A successful Code Full/Source Validation result never starts `.github/workflows/app-validation.yml` and never creates an APK. The Child Build App lane initiates its initial build from the exact READY BUILD_APP_TASK by creating the task's owner-authored issue payload or by owner-only workflow_dispatch. Ordinary pushes to `app/**` are skipped by Build App; the existing workflow permits push continuation only for task-marked repair commits after task IN_PROGRESS/retry/failure/WRITE_SCOPE/cycle gates pass. Parent Eksekusi remains Code Full and never triggers Build App.
