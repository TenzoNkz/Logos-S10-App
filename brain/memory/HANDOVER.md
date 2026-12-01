# LOGOS S10 — Immediate Handover

> **Current phase:** Repository structure reset and fresh Flutter App rebuild.
> **Task state:** CODE_WORK_PACKAGE = DRAFT — LOGOS-FLUTTER-REBUILD-001. BUILD_APP_TASK = NONE.


## Current execution state

| Topic | Current record |
|---|---|
| Repository | TenzoNkz/Logos-S10-App / main |
| Code Full | READY — LOGOS-FLUTTER-REBUILD-001 |
| Build App | NONE — wait for successful Code Full exact-SHA closeout |
| Previous App task | LOGOS-FLUTTER-001 (SUPERSEDED) is SUPERSEDED as a dispatch by the owner's 2026-12-01 Code Full-first instruction; historical evidence is preserved |
| Flutter stack | Flutter stable 3.50.1 / Dart 3.14.0 / official material_ui 1.11.1 |
| App output | Complete local simulator, formatter/analyzer/tests, Android debug APK, SHA-256 and exact-SHA Actions artifact |
| App visual/language | English-only dark Liquid Glass; gray/charcoal/black with restrained gold; complete UI contract remains in docs/product/APP_SPECIFICATION.md |
| Firmware | No firmware task is READY; all ESP32-S3 source remains Code Full-owned under a future explicit package |
| Physical operation | Firmware flashing, ArduinoDroid, serial/device access and hardware testing remain owner-operated |

## Why the previous Build App starter was rejected

The live checkpoint previously had BUILD_APP_TASK = IN_PROGRESS — LOGOS-FLUTTER-001 (SUPERSEDED). A new Build App conversation is not allowed to take over that task; its starter correctly requires a new READY_FOR_BUILD_COMMAND task or continuation in the original conversation. The owner has now directed that the remaining App source repair first pass through Code Full, so the old dispatch has been superseded and a new bounded Code Full package is READY.

## Immediate next owner action

Send the complete Eksekusi Code Full! starter from brain/operations/CHAT_TRANSFER_PROMPTS.md exactly once as the only message in the dedicated Code Full conversation.

- Task: LOGOS-FLUTTER-REBUILD-001.
- App source baseline SHA: e39fe7655743f699782c6d55d93549fce02e25eb.
- Exact writable path: app/test/simulation/simulator_reducer_test.dart.
- Objective: replace the two analyzer-flagged final declarations initialized from constant SimulatorState values with const declarations, preserve all test assertions, and close source-level analysis/tests at an exact SHA.
- Known diagnostics: prefer_const_declarations at lines 22:7 and 36:7 from runs 46570492802 and 46570665191.
- No Android APK build is part of Code Full acceptance.

Do not send the Build App starter yet. After Code Full completes and verifies the exact source SHA, it must issue the dependent BUILD_APP_TASK with the final source SHA, exact commands, APK/artifact requirements, any justified App-only repair allowlist and stop conditions. The owner then starts a new Build App conversation using that complete starter.

## Build App acceptance after Code Full

The dependent Build App task must rerun dependency resolution, Dart formatting, Flutter analysis, unit/widget tests, build app-debug.apk, verify its size and SHA-256, inspect the exact-SHA GitHub Actions run and upload the APK artifact. No successful APK or artifact is currently verified.

## Hardware and requirements still open

| Required input | Current state |
|---|---|
| 2.8-inch touchscreen | Inspect full header, touch controller, supply and logic levels after delivery |
| 1.8-inch TFT | Main eight-pin header inspected from owner photos; verify VCC, backlight current and logic levels from module documentation |
| ESP32-S3 board | Confirm exact module marking/suffix and DevKitC-1 PCB revision physically |
| Peltier 12708 | Obtain full physical marking or supplier listing and matching manufacturer datasheet |
| Pumps, fans and converters | Confirm exact model, operating/current data, board variants, startup and actual flow |
| Cooling envelope | Define phone model, workload, heat load, ambient conditions and target performance when ready |

## Safety and implementation boundaries

- Flutter App is a local simulator only. No BLE, Wi-Fi, USB, serial, network, GPIO, sensor or physical actuator integration.
- Peltier, Pump and Fan controls are demonstration state only. No physical output or safety approval is implied.
- Adaptive temperature target is simulation only; RISK-024 remains OPEN.
- The 2.8-inch primary touchscreen and 1.8-inch telemetry TFT will be separately implemented by ESP32-S3 Firmware in the Code Full lane.
- Never drive Peltier, pump or fan loads directly from ESP32 GPIO.
- Preserve hot-side heat rejection, coolant-flow interlocks, condensation/leak controls, sensor validity, safe output defaults and independent protection.
- Firmware flashing remains owner-operated through ArduinoDroid. No subchat flashes, connects to serial/device, energizes loads or performs physical testing.
- The debug APK is for install/test only. Production signing, Play publication, secrets and release require separate explicit authorization.

## Canonical references

- Active task and slot state: brain/operations/CHAT_TRANSFER.md
- Exact command starters: brain/operations/CHAT_TRANSFER_PROMPTS.md
- Flutter product/technical requirements: docs/product/APP_SPECIFICATION.md
- Flutter build/QC procedure: docs/validation/APP_BUILD_PROCEDURE.md
- Build evidence ledger: evidence/app/APP_BUILD_REPORT.md
- Permissions and safety authority: brain/policy/MASTER_POLICY.md
- Current verified facts and unknowns: brain/memory/PROJECT_STATE.md


## Current owner action

The old Flutter implementation and Android runner are being removed from the active tree. Verify the reset commit, then promote LOGOS-FLUTTER-REBUILD-001 from DRAFT to READY with the exact base SHA. Only then send the Code Full starter. Build App remains NONE until successful Code Full closeout.
