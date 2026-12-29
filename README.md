# LOGOS S10 — Engineering Repository

[![Documentation Validation](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml/badge.svg?branch=main)](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml)

Canonical engineering repository for the LOGOS S10 Peltier watercooling project. LOGOS owns its product requirements, hardware evidence, safety decisions, App specification, Firmware and execution evidence. JE X FYZ is a process reference only.

## Current execution state — 2026-12-03

| Work item | State |
|---|---|
| Repository structure | Canonical governance, docs, hardware, tests and evidence paths committed; exact-SHA Documentation Validation passed |
| Active Flutter source | PRESENT — existing Android-only Flutter project under `app/`; exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca` passed Source Validation |
| CODE_WORK_PACKAGE | NONE — Child-local slot cleared by Parent-owned global reset |
| BUILD_APP_TASK | NONE — no Child-local App build task is dispatchable |
| Superseded App tasks | LOGOS-FLUTTER-001, LOGOS-FLUTTER-CODE-002, LOGOS-FLUTTER-REBUILD-001 and standalone LOGOS-APP-DEBUG-BUILD-001; history preserved |
| Android debug APK | NOT BUILT — Build App has not run; no APK, checksum or Actions artifact is claimed |

## Historical Parent Brain adoption — DEC-BRAIN-026 / DEC-BRAIN-027 — 2026-12-11

Every ordinary owner request is compiled internally into a role-aware Master Prompt under Parent `brain/operations/MASTER_PROMPT_STANDARD.md` (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md). LOGOS retains three separate Child workspaces — Diskusi!, Eksekusi Code Full!, Eksekusi Build App! — with independent counters and exact task slots. The compiler does not authorize hardware integration or widen any task.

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
| Eksekusi Build App! | BUILD_APP_TASK | Child-local Flutter/Android checks, Debug APK/QC and artifact verification; minimum failure-driven repairs only within exact task WRITE_OBJECTIVE/WRITE_SCOPE |

Each workspace is a separate conversation with an independent role-specific counter under DEC-BRAIN-032: `Diskusi!` 10 owner messages, `Eksekusi Code Full!` and `Eksekusi Build App!` 5. A command does not override its matching task slot. New App work follows Diskusi → READY CODE_WORK_PACKAGE → Code Full source closeout → READY BUILD_APP_TASK → Build App.

## Product and hardware boundaries

- [The Flutter Android App specification](docs/product/APP_SPECIFICATION.md) is preserved. `LOGOS-APP-REGRESSION-001` remains historical COMPLETED evidence at exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; Source Validation run `47058826393` / job `144088908336` passed 15/15 tests. Its former dependent Build App tasks 002/003 are SUPERSEDED by the Parent-owned global reset. Current Child-local slots are NONE/NONE. Any future Build App task remains Child-local and must define exact WRITE_OBJECTIVE/WRITE_SCOPE.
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
| app/ | Existing standalone Flutter Android project; source validated, Android debug build pending |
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

- Diskusi! may modify requested non-App code, including repository tooling, scripts, validators, generic tests, non-App CI/automation and Firmware source only where no active Code Full task owns those paths and local safety rules permit. It excludes App source, App-owned tests, App build/packaging configuration and App validation/build workflows.
- Eksekusi Code Full! has full repository read/write for its approved task.
- Eksekusi Build App! may run only a READY task's authorized build/QC/artifact path; evidence-led repairs are permitted only within that task's exact WRITE_OBJECTIVE/WRITE_SCOPE, marker and retry/cycle budget. WRITE_SCOPE=NONE is run-only.
- LOGOS Flutter source already lives under `app/`. The older app-absent bootstrap packet is superseded and must not be run.

## Shared execution lanes
All Child roles have full-repository read access. Diskusi owns discussion, decisions, approved task packets and durable memory; Code Full performs exact task-scoped implementation; Child Build App performs Flutter/Android QC and minimum evidence-led repairs only within task WRITE_OBJECTIVE/WRITE_SCOPE. A Parent package is the single authorization for exact cross-repository paths. Parent Eksekusi! handles App implementation/source validation and linked Build App/QC/artifact phases in the same conversation after source gates pass. Production Release, signing, secrets, Firmware and physical operations remain protected boundaries.
