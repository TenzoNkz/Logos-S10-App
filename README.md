# LOGOS S10 — Engineering Repository

[![Documentation Validation](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml/badge.svg?branch=main)](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml)

Canonical engineering repository for the LOGOS S10 Peltier watercooling project. LOGOS-specific requirements, hardware evidence, safety decisions, Flutter App and Firmware source remain authoritative here. JE X FYZ is a process reference only.

## Current execution state — 2026-12-01

| Work item | State | Owner / next action |
|---|---|---|
| CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-CODE-002 | Eksekusi Code Full! owns the one-file App test lint repair |
| BUILD_APP_TASK | NONE | Wait for successful Code Full exact-SHA closeout |
| LOGOS-FLUTTER-001 | SUPERSEDED as a dispatch | Historical source/CI evidence only; no grandfathered Build App exception |
| Flutter Android artifact | NOT VERIFIED | No successful APK build, checksum or Actions artifact is recorded |

Latest confirmed Flutter Android QC failure: run 46604196289 on source SHA `f17194d9a73535214a55c2e6d775ea9ac06ec3ae`. It repeated the two `prefer_const_declarations` findings in `app/test/simulation/simulator_reducer_test.dart`; test, APK, checksum and artifact steps did not run. Documentation Validation run 46604682125 succeeded on `2b3f8c9ea0bb763e03874bf72836a78f4ad119a8`, but that is documentation evidence, not an App build.

## Start here

1. [Agent entry](AGENTS.md)
2. [Repository load manifest](REPOSITORY_LOAD_MANIFEST.md)
3. [Master policy](MASTER_PROMPT.md)
4. [Current work status](00_WORK_STATUS.md)
5. [Active checkpoint and task slots](CHAT_TRANSFER.md)
6. [Three dedicated subchat starters](CHAT_TRANSFER_PROMPTS.md)
7. [Handover](HANDOVER.md)
8. [Project state](PROJECT_STATE.md)
9. [Memory index](MEMORY_INDEX.md)
10. [Tracked-file inventory](REPOSITORY_UPGRADE_PLAN.md)
11. [Engineering skills](SKILLS_INDEX.md)

## Operating lanes

| Workspace | Sole task slot | Responsibility |
|---|---|---|
| Diskusi! | Planning / ordinary-file maintenance | Requirements, research, design and non-App/non-Firmware repository records |
| Eksekusi Code Full! | CODE_WORK_PACKAGE | Approved Flutter App source/App-owned tests, Firmware .ino source and explicitly scoped repository code |
| Eksekusi Build App! | BUILD_APP_TASK | Formatter/analyzer/tests re-check, Android debug APK build/QC, checksum and artifact evidence; only repairs explicitly allowlisted by the task |

The three workspaces are separate conversations with independent 10-message counters. Each starter is sent once as a complete single message. A command does not override the matching task slot.

For new App/Firmware work, the sequence is Diskusi → READY CODE_WORK_PACKAGE → Eksekusi Code Full! → exact-SHA source closeout → READY BUILD_APP_TASK → Eksekusi Build App!. There is no active grandfathered exception for LOGOS-FLUTTER-001.

## Product and hardware boundaries

- The Flutter App is a local-only Android simulator. No BLE, Wi-Fi, USB, serial, network, GPIO, sensor or actuator integration is authorized.
- The ESP32-S3 module suffix and DevKitC-1 PCB revision remain physically unverified.
- The Peltier 12708 [12 V / 8 A] is owner-selected only; exact manufacturer identity and matching datasheet remain unverified.
- No GPIO map, PSU, driver, fuse, thermal limit, coolant flow or operating point is approved by a product title alone.
- Firmware remains a single Arduino sketch. The owner compiles and flashes it manually with ArduinoDroid. No ChatGPT device/serial/flash or physical operation is claimed.

## Repository map

| Path | Purpose |
|---|---|
| docs/ | Requirements, architecture, design, decisions, research, safety and validation |
| app/ | Complete Flutter Android project, including source, tests and generated Android runner |
| firmware/ | Firmware contracts, future sketch and owner-operated ArduinoDroid handoff |
| hardware/ | Component, power and pinout records |
| scripts/ | Repository validation tools and their unit tests |
| tests/ | Repository/integration test placement and plans |
| .agents/skills/ | Canonical LOGOS engineering skills |
| .github/skills/ | Byte-identical compatibility mirrors |
| .github/workflows/ | Documentation validation and Flutter Android QC |
| archive/ | Preserved historical records |
