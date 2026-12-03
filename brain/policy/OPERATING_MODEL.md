# LOGOS S10 Child Operating Model

LOGOS uses three separate conversations with the Parent-approved role boundaries.

| Role | Repository permission | Required sequence |
|---|---|---|
| Diskusi! | Read/write all paths except `app/**` and `firmware/**` | Research, decide and prepare CODE_WORK_PACKAGE |
| Eksekusi Code Full! | Full repository read/write for the approved task | Implement, test and close at exact SHA; then issue BUILD_APP_TASK |
| Eksekusi Build App! | Repository read-only; commands/build/QC only | Execute formatter/checks/tests/build and artifact verification |

Build App MUST NOT create, edit, delete, move, format-in-place or commit any repository file. Any defect that needs a file change returns to Code Full; rerun only after a new verified source SHA. No repair allowlist applies.

Task sequence: Diskusi → CODE_WORK_PACKAGE → Code Full exact-SHA closeout → BUILD_APP_TASK → Build App read-only QC. Preserve local product and safety controls.


## DEC-BRAIN-017 — current global execution-lane contract — 2026-12-03

This current Parent-approved contract supersedes older contradictory role, folder-boundary and Build App read-only wording in this file. Parent Brain remains the central authority for global policy and exact cross-repository work orders. A Parent package authorizes its exact enumerated paths and operations; do not demand duplicate Child-local approvals or READY slots for those paths.

- All three Child roles have full-repository read access. A load manifest describes reading, not write permissions.
- Diskusi! is the discussion, decision, task-packet and durable-memory lane. It writes canonical checkpoint, status, handover, memory, decision and approved task-packet records only; it does not implement source or trigger external build effects.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! performs Flutter/Android validation, Debug APK build/QC and artifact verification. It may repair build-blocking App source/tests/Android config/designated workflow only inside the active BUILD_APP_TASK exact `REPAIR_ALLOWLIST` and `MAX_REPAIR_CYCLES` (default 3). Each retry must be based on observed failing-step evidence and pass a complete source-base-to-head allowlist diff check. Stop at the cap or any out-of-scope operation.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.
