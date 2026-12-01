# LOGOS S10 — Agent Entry

Always load live main and the complete recursive tree (require `truncated=false`). Read `REPOSITORY_LOAD_MANIFEST.md` and follow its role-specific recursive scopes.

## Required authority and current state

Read `BRAIN_MEMORY.md`, `MASTER_PROMPT.md`, `00_WORK_STATUS.md`, the active `CHAT_TRANSFER.md` checkpoint and both task slots, `MEMORY_INDEX.md`, `PROJECT_STATE.md`, `HANDOVER.md`, `README.md`, `REPOSITORY_GUIDE.md` and `SKILLS_INDEX.md`.

| Task slot | Current state |
|---|---|
| CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-CODE-002 |
| BUILD_APP_TASK | NONE — dependent task is issued only after successful Code Full closeout |

The former LOGOS-FLUTTER-001 Build App dispatch is superseded. It is historical evidence only; there is no grandfathered IN_PROGRESS exception.

## Three dedicated workspaces

- **Diskusi!** — requirements, research, design, decisions and maintenance of ordinary repository files/non-App/non-Firmware implementation code. App/Firmware implementation source and App-owned verification code are protected.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App implementation/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository code/tooling.
- **Eksekusi Build App!** — consumes only a READY `BUILD_APP_TASK` after successful Code Full exact-SHA closeout; owns App formatter/analyzer/tests re-check, Android debug build/QC, artifact evidence and explicitly allowlisted App-only repairs.

The workspaces are three separate conversations. Each receives only its matching complete starter once. A different conversation must not take over an IN_PROGRESS task.

## Safety and product invariants

Preserve hardware identity uncertainty, exact manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App remains local-only simulation. Never claim build, firmware compile, flashing, device or physical validation without matching evidence.
