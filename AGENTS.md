# LOGOS S10 — Agent Entry

Before every task, fetch live `main` and the complete recursive tree; require `truncated=false`. Read `brain/maps/REPOSITORY_LOAD_MANIFEST.md` and follow the selected role's recursive scopes.

## Required authority and current state

Read:
- `brain/integration/PARENT_BRAIN.md`
- `brain/policy/MASTER_POLICY.md` and `brain/policy/CHAT_RULES.md`
- `brain/operations/00_WORK_STATUS.md`, the active `brain/operations/CHAT_TRANSFER.md` section and both task slots
- `brain/operations/CHAT_TRANSFER_PROMPTS.md`
- `brain/memory/MEMORY_INDEX.md`, `brain/memory/PROJECT_STATE.md` and `brain/memory/HANDOVER.md`
- `README.md`, `brain/maps/REPOSITORY_GUIDE.md` and `brain/maps/SKILLS_INDEX.md`

| Task slot | Current state |
|---|---|
| CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND — LOGOS-APP-REGRESSION-001; base `97972a93bd8cc5ce09867465e4b768394846da6e` |
| BUILD_APP_TASK | NONE — Code Full issues the dependent read-only build/QC task only after exact-SHA source closeout and Source Validation |

## Current verified application state

- The existing Android-only Flutter project is present under `app/**`; do not bootstrap, delete, recreate or replace it.
- Source Validation passed on exact source SHA `8971e6c0da2e45de11ea2b11769c8547a776c83e`: run `46879212450`, job `143453503063`; Flutter 3.50.1, Dart 3.14.0, locked dependencies, formatter, analyzer, Flutter tests and inventory passed.
- `LOGOS-APP-DEBUG-BUILD-001` was superseded by the owner's 2026-12-03 Code Full-first instruction. A new Build App task is not READY and must be issued by Code Full after its successful closeout. No APK, checksum or Actions artifact is claimed.
- Firmware has no active `.ino` sketch. Hardware identity, framework, GPIO allocation and physical validation remain open.

## Three dedicated workspaces

- **Diskusi!** — research, requirements, design, planning and ordinary repository maintenance. It may edit repository paths except `app/**` and `firmware/**`; App-owned implementation/verification tests remain Code Full work.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App implementation/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository implementation/tooling.
- **Eksekusi Build App!** — consumes only a READY `BUILD_APP_TASK` after its required source closeout. It is strictly repository read-only: dependency resolution, formatter check, analyzer, tests, Android debug build/QC and artifact verification only. It must not create, edit, delete, move, format-in-place or commit any repository file. Every file defect returns to Code Full.

Each workspace is a separate conversation with its own starter and 10-message counter. A task already IN_PROGRESS belongs only to its original executor conversation. Never infer authorization from history or an old prompt.

## Safety and product invariants

Preserve exact hardware-identity uncertainty, manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App is a local-only simulator. Never claim an App build, Firmware compile, flashing, device or physical validation without matching evidence.
