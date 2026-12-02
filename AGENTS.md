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
| CODE_WORK_PACKAGE | NONE — LOGOS-FLUTTER-REBUILD-001 is superseded; the existing app/ must be preserved |
| BUILD_APP_TASK | READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-001; exact verified source SHA 8971e6c0da2e45de11ea2b11769c8547a776c83e; Build App has not run |

## Three dedicated workspaces

- **Diskusi!** — requirements, research, design, decisions and ordinary non-App/non-Firmware repository maintenance. App implementation, App-owned implementation/verification tests and Firmware source are protected.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App source/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository code/tooling.
- **Eksekusi Build App!** — starts only after successful Code Full closeout and consumes only a READY `BUILD_APP_TASK`; strictly repository read-only for dependency resolution, formatter check, analyzer, tests, Android debug build/QC and artifact/checksum verification. All file defects return to Code Full.

Each workspace is a separate conversation with its own starter and 10-message counter. A task already IN_PROGRESS belongs only to its original executor conversation. Never infer authorization from history or an old prompt.

## Safety and product invariants

Preserve exact hardware-identity uncertainty, manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App is a local-only simulator. Never claim an App build, Firmware compile, flashing, device or physical validation without matching evidence.
