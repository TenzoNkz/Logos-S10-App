# LOGOS S10 — Engineering Repository

[![Documentation Validation](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml/badge.svg?branch=main)](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml)

Canonical engineering repository for the LOGOS S10 Peltier watercooling project. LOGOS owns its product requirements, hardware evidence, safety decisions, App specification, Firmware and execution evidence. JE X FYZ is a process reference only.

## Current execution state — 2026-12-02

| Work item | State |
|---|---|
| Repository structure | Canonical governance, docs, hardware, tests and evidence paths committed; exact-SHA Documentation Validation passed |
| Active Flutter source | PRESENT — existing Android-only Flutter project preserved; exact-SHA formatter, analyzer, tests and source inventory all passed |
| CODE_WORK_PACKAGE | NONE — the superseded app-absent bootstrap package is retired; no Child Code Full implementation task is open |
| BUILD_APP_TASK | READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-001; exact source SHA 8971e6c0da2e45de11ea2b11769c8547a776c83e; Build App remains read-only and has not been run |
| Former App tasks | LOGOS-FLUTTER-001 and LOGOS-FLUTTER-CODE-002 superseded as active dispatches; history preserved |
| Android debug APK | NOT RUN — source validation passed; debug APK and artifact round-trip remain pending the separate Build App executor |

## Start here

1. [Agent entry](AGENTS.md)
2. [Repository load manifest](brain/maps/REPOSITORY_LOAD_MANIFEST.md)
3. [Master policy](brain/policy/MASTER_POLICY.md)
4. [Current work status](brain/operations/00_WORK_STATUS.md)
5. [Active checkpoint and task slots](brain/operations/CHAT_TRANSFER.md)
6. [Three dedicated subchat starters](brain/operations/CHAT_TRANSFER_PROMPTS.md)
7. [Handover](brain/memory/HANDOVER.md)
8. [Project state](brain/memory/PROJECT_STATE.md)
9. [Memory index](brain/memory/MEMORY_INDEX.md)
10. [Tracked-file inventory](brain/maps/REPOSITORY_UPGRADE_PLAN.md)
11. [Engineering skills](brain/maps/SKILLS_INDEX.md)

## Operating lanes

| Workspace | Sole task slot | Responsibility |
|---|---|---|
| Diskusi! | Planning / ordinary-file maintenance | Requirements, research, design and non-App/non-Firmware repository records |
| Eksekusi Code Full! | CODE_WORK_PACKAGE | Approved Flutter App source/App-owned tests, ESP32-S3 Firmware .ino source and explicitly scoped repository code |
| Eksekusi Build App! | BUILD_APP_TASK | Read-only formatter/analyzer/tests re-check, Android debug APK build/QC, checksum and artifact round-trip evidence; all file defects return to Code Full |

Each workspace is a separate conversation with an independent 10-message counter. A command does not override its matching task slot. New App work follows Diskusi → READY CODE_WORK_PACKAGE → Code Full source closeout → READY BUILD_APP_TASK → read-only Build App.

## Product and hardware boundaries

- [The Flutter Android App specification](docs/product/APP_SPECIFICATION.md) is canonical. The existing App is present under app/ and must not be bootstrapped, deleted or recreated. Source Validation passed exact App source SHA `8971e6c0da2e45de11ea2b11769c8547a776c83e` (run `46879212450`).
- The App is an offline, local-only simulator. No BLE, Wi-Fi, USB, serial, network, GPIO, sensor or actuator integration is authorized.
- The ESP32-S3 module suffix and DevKitC-1 PCB revision remain physically unverified.
- The Peltier 12708 [12 V / 8 A] is owner-selected only; exact manufacturer identity and matching datasheet remain unverified.
- No GPIO map, PSU, driver, fuse, thermal limit, coolant flow or operating point is approved by a product title alone.
- Firmware remains a single Arduino sketch. The owner compiles/flashes manually with ArduinoDroid. No ChatGPT device, serial, flash or physical operation is claimed.

## Repository map

| Path | Purpose |
|---|---|
| brain/ | Local policy, checkpoint, durable memory, integrations and repository maps |
| docs/ | Product, requirements, architecture, decisions, research, safety, validation and templates |
| app/ | Existing standalone Flutter Android project; preserve the current source, Pub lock and Android runner |
| firmware/ | Firmware source workspace and owner-operated ArduinoDroid handoff |
| hardware/ | Component, power and pinout records |
| scripts/ | Repository validation and maintainer tools |
| tests/ | Repository, Firmware-host and integration tests; Flutter tests stay under app/test |
| evidence/ | Source-linked App, Firmware, hardware and repository evidence |
| .agents/skills/ | Canonical LOGOS engineering skills |
| .github/skills/ | Byte-identical compatibility mirrors |
| .github/workflows/ | Documentation validation and manually dispatched Build App validation |
| archive/ | Preserved historical records |


## Owner-approved repository roles and structure

Canonical shared layout: `docs/architecture/REPOSITORY_ARCHITECTURE_STANDARD.md`. Recursive load map: `brain/maps/REPOSITORY_LOAD_MANIFEST.md`. Status and task slots: `brain/operations/00_WORK_STATUS.md` and `brain/operations/CHAT_TRANSFER.md`.

- Diskusi! may edit all repository paths except `app/**` and `firmware/**`.
- Eksekusi Code Full! has full repository read/write for its approved task.
- Eksekusi Build App! is strictly repository read-only for commands/build/QC; all file repairs return to Code Full.
- LOGOS Flutter source already lives under `app/`. The older app-absent bootstrap packet is superseded and must not be run.
