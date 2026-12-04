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
| CODE_WORK_PACKAGE | NONE — Child-local task slot cleared by Parent-owned global reset |
| BUILD_APP_TASK | NONE — no Child-local App build task is dispatchable |

## Current verified application state

- The existing Android-only Flutter project is present under `app/**`; do not bootstrap, delete, recreate or replace it.
- Source Validation passed on exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`: run `47058826393`, job `144088908336`; Flutter 3.50.1, Dart 3.14.0, locked dependencies, formatter, analyzer, 15/15 Flutter tests and inventory passed.
- `LOGOS-APP-REGRESSION-001` is historical COMPLETED evidence at exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; its only Code Full change was `app/test/widget_test.dart`. Build App tasks `LOGOS-APP-DEBUG-BUILD-002` and `LOGOS-APP-DEBUG-BUILD-003` are SUPERSEDED by the 2026-12-04 Parent reset. No Child-local Build App task is active; no APK, checksum or Actions artifact is claimed.
- Firmware has no active `.ino` sketch. Hardware identity, framework, GPIO allocation and physical validation remain open.

## Three dedicated workspaces

- **Diskusi!** — research, requirements, design, planning and ordinary repository maintenance. It may edit repository paths except `app/**` and `firmware/**`; App-owned implementation/verification tests remain Code Full work.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App implementation/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository implementation/tooling.
- **Eksekusi Build App!** — Child-local Flutter/Android build, QC and artifact executor. It consumes only one READY `BUILD_APP_TASK` and may make minimum evidence-led repairs only under exact task `WRITE_OBJECTIVE`/`WRITE_SCOPE`. `WRITE_SCOPE=NONE` is run-only. A non-empty scope requires exact path/operation entries, a task-specific commit marker, retry evidence and a declared 1–3 repair-cycle cap (default 3). Initial App build is initiated only by this Build App lane through the exact owner-authored issue payload or owner-only workflow_dispatch declared in its READY task; Code Full completion and ordinary Code Full pushes trigger source-quality CI only and never start APK creation. A follow-up push may run Build App only for explicitly authorized task-marked repair commits when all IN_PROGRESS/retry/failure/scope/cycle gates pass.

Each workspace is a separate conversation with its own starter and 10-message counter. A task already IN_PROGRESS belongs only to its original executor conversation. Never infer authorization from history or an old prompt.

## Safety and product invariants

Preserve exact hardware-identity uncertainty, manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App is a local-only simulator. Never claim an App build, Firmware compile, flashing, device or physical validation without matching evidence.

## Current global work-order role contract
All roles read the full repository. Child task slots remain distinct. Child Build App may modify only minimum failure-driven paths explicitly listed in WRITE_SCOPE; it has no write scope when the field is NONE. Parent Eksekusi is global Code Full for exact Parent package paths and never runs App builds. See DEC-BRAIN-019 in brain/policy/MASTER_POLICY.md.

## DEC-BRAIN-019 — Parent-led execution reset
Parent Eksekusi is global Child Code Full and never runs or triggers Child App builds. Child Build App remains Child-local and task-scoped through WRITE_OBJECTIVE/WRITE_SCOPE. Both active Child task slots are NONE; completed tasks remain historical. Product, firmware, thermal/electrical, security, release and physical-safety gates remain binding.
