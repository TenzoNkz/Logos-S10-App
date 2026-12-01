# LOGOS S10 — Immediate Handover

> **Current phase:** Flutter Android App implementation IN_PROGRESS; handset WTC / Firmware requirements remain open.
> **Execution state:** CODE_WORK_PACKAGE = NONE; BUILD_APP_TASK = IN_PROGRESS — LOGOS-FLUTTER-001 is owned by the original Eksekusi Build App! conversation.

## Current status

| Topic | Current record |
|---|---|
| Global Brain | Integrated; pinned policy and updates are recorded in BRAIN_MEMORY.md |
| Permanent subchats | Diskusi!, Eksekusi Code Full! and Eksekusi Build App! — separate conversations |
| Code workflow | CODE_WORK_PACKAGE = NONE — no Firmware/Code task is ready |
| App workflow | BUILD_APP_TASK = IN_PROGRESS — LOGOS-FLUTTER-001; do not dispatch a second Build App executor |
| Retired Android lane | APP_EXECUTION_TASK / LOGOS-APP-001 = SUPERSEDED; do not resume Kotlin/Compose |
| App stack | Flutter stable 3.50.1 / Dart 3.14.0 / official material_ui 1.11.1 |
| App output | Complete local simulator, tests, Android debug APK, SHA-256 and exact-SHA Actions artifact |
| App visual/language | English-only dark Liquid Glass; gray/charcoal/black with restrained gold; full features in app/README.md |
| Firmware | ESP32-S3 code remains separate Code Full work; no Code task is READY now |
| Physical operation | Firmware flashing, ArduinoDroid, serial/device access and hardware testing remain owner-operated |

## Exact task-dispatch commands

Each executor starter is a complete one-message prompt. Use only the matching command and paste the entire matching block from CHAT_TRANSFER_PROMPTS.md as the one and only message in its dedicated conversation.

| Command | Sole task slot | Required initial state |
|---|---|---|
| Diskusi! | No execution slot; discussion/task preparation only | — |
| Eksekusi Code Full! | CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND |
| Eksekusi Build App! | BUILD_APP_TASK | READY_FOR_BUILD_COMMAND |

The exact task header, slot name, status value and executor starter are aligned. The Build App prompt explicitly reads BUILD_APP_TASK, never APP_EXECUTION_TASK. Do not send the App command to the Code Full conversation or vice versa.

## Immediate next owner action

The original Eksekusi Build App! conversation has consumed LOGOS-FLUTTER-001 and is the sole owner of the IN_PROGRESS task. Continue only that conversation; do not open or dispatch a parallel Build App executor.

- Active slot: BUILD_APP_TASK
- Task: LOGOS-FLUTTER-001 — COMPLETE FLUTTER ANDROID APP + DEBUG APK
- Status: IN_PROGRESS
- App spec: app/README.md
- Implementation: Flutter/Dart simulator and App-owned tests are being migrated; the Flutter Android workflow generates its runner and dependency lock from the pinned SDK before exact-SHA build validation.

The executor must continue through formatter, analyzer, unit/widget tests, Android debug APK build, APK SHA-256 and final exact-SHA Actions artifact verification. Close the task only after all required acceptance evidence and repository inventory read-back are recorded.

## Code Full next state

No Firmware/Code Work Package is currently ready. Continue LOGOS-REQ-003 requirements discovery in Diskusi. When a Firmware/repository-Code implementation package is mature, Diskusi must persist it in CODE_WORK_PACKAGE with exact paths, dependencies, safety invariants, acceptance, evidence and stop conditions before dispatching Eksekusi Code Full!.

## Required hardware inputs still open

| Required input | Current state |
|---|---|
| 2.8-inch touchscreen | Inspect full header, touch controller, supply and logic levels after delivery |
| 1.8-inch TFT | Main eight-pin header inspected from owner photos; verify VCC, backlight current and logic levels from module documentation |
| ESP32-S3 board | Confirm exact module marking/suffix and DevKitC-1 PCB revision physically |
| Peltier 12708 | Obtain full physical marking or supplier listing and matching manufacturer datasheet |
| Pumps, fans and converters | Confirm exact model, operating/current data, board variants, startup and actual flow |
| Cooling envelope | Define phone model, workload, heat load, ambient conditions and target performance when ready |

## Safety and implementation boundaries

- Flutter App is a local simulator only. No BLE, Wi-Fi, USB, serial, network, GPIO, sensor or actuator integration.
- Peltier, Pump and Fan controls are demonstration state only. No physical output or safety approval is implied.
- Adaptive temperature target is simulation only; RISK-024 remains OPEN.
- The 2.8-inch primary touchscreen and 1.8-inch telemetry TFT will be separately implemented by ESP32-S3 Firmware in the Code Full lane.
- Never drive Peltier, pump or fan loads directly from ESP32 GPIO.
- Preserve hot-side heat rejection, coolant-flow interlocks, condensation/leak controls, sensor validity, safe output defaults and independent protection.
- Firmware flashing remains owner-operated through ArduinoDroid. No subchat flashes, connects to serial/device, energizes loads or performs physical testing.
- The debug APK is for install/test only. Production signing, Play publication, secrets and release require separate explicit authorization.

## Canonical references

- Active task and slot state: CHAT_TRANSFER.md
- Exact command starters: CHAT_TRANSFER_PROMPTS.md
- Flutter product/technical requirements: app/README.md
- Flutter build/QC procedure: BUILD_NOTES.md
- Build evidence ledger: APP_BUILD_REPORT.md
- Permissions and safety authority: MASTER_PROMPT.md
- Current verified facts and unknowns: PROJECT_STATE.md
