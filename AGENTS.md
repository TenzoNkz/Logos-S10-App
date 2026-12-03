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
| CODE_WORK_PACKAGE | COMPLETED — LOGOS-APP-REGRESSION-001; exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca` |
| BUILD_APP_TASK | READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-002; dependent exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; owner trigger pending |

## Current verified application state

- The existing Android-only Flutter project is present under `app/**`; do not bootstrap, delete, recreate or replace it.
- Source Validation passed on exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`: run `47058826393`, job `144088908336`; Flutter 3.50.1, Dart 3.14.0, locked dependencies, formatter, analyzer, 15/15 Flutter tests and inventory passed.
- `LOGOS-APP-REGRESSION-001` is COMPLETED at exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; the only Code Full change was `app/test/widget_test.dart`. `LOGOS-APP-DEBUG-BUILD-002` is now READY in dependent mode, but its owner-authored trigger has not been opened. No APK, checksum or Actions artifact is claimed.
- Firmware has no active `.ino` sketch. Hardware identity, framework, GPIO allocation and physical validation remain open.

## Three dedicated workspaces

- **Diskusi!** — research, requirements, design, planning and ordinary repository maintenance. It may edit repository paths except `app/**` and `firmware/**`; App-owned implementation/verification tests remain Code Full work.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App implementation/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository implementation/tooling.
- **Eksekusi Build App!** — consumes only a READY `BUILD_APP_TASK` after its required source closeout. It is strictly repository read-only: dependency resolution, formatter check, analyzer, tests, Android debug build/QC and artifact verification only. It must not create, edit, delete, move, format-in-place or commit any repository file. Every file defect returns to Code Full.

Each workspace is a separate conversation with its own starter and 10-message counter. A task already IN_PROGRESS belongs only to its original executor conversation. Never infer authorization from history or an old prompt.

## Safety and product invariants

Preserve exact hardware-identity uncertainty, manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App is a local-only simulator. Never claim an App build, Firmware compile, flashing, device or physical validation without matching evidence.

## Current global work-order role contract
All roles read the full repository. Diskusi writes only canonical decision/task/checkpoint/status/memory records; Code Full implements task-scoped work; Build App validates/builds and repairs only exact task REPAIR_ALLOWLIST paths up to MAX_REPAIR_CYCLES=3. Parent authorization is sufficient for its exact enumerated cross-repository paths. See DEC-BRAIN-017 in brain/policy/MASTER_POLICY.md.
