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
| CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-REBUILD-001; baseline SHA 5ece04b0704725204e85ee96f087ebee3a28fd79; re-fetch main and confirm app/ remains absent before writing |
| BUILD_APP_TASK | NONE — issued by Code Full only after successful exact-SHA source closeout |

## Three dedicated workspaces

- **Diskusi!** — requirements, research, design, decisions and ordinary non-App/non-Firmware repository maintenance. App implementation, App-owned implementation/verification tests and Firmware source are protected.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App source/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository code/tooling.
- **Eksekusi Build App!** — starts only after successful Code Full closeout and consumes only a READY `BUILD_APP_TASK`; owns formatter/analyzer/tests re-check, Android debug build/QC, artifact evidence and minimum App-only repairs expressly allowlisted by that task.

Each workspace is a separate conversation with its own starter and 10-message counter. A task already IN_PROGRESS belongs only to its original executor conversation. Never infer authorization from history or an old prompt.

## Safety and product invariants

Preserve exact hardware-identity uncertainty, manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App is a local-only simulator. Never claim an App build, Firmware compile, flashing, device or physical validation without matching evidence.
