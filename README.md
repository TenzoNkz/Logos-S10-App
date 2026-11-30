# LOGOS S10 — Peltier Watercooling System

[![Documentation Validation](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml/badge.svg?branch=main)](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml)

Canonical engineering repository for the Logos S10 Peltier-based watercooling project.

## Project identity

| Field | Current record |
|---|---|
| Project | Logos S10 |
| System concept | Peltier / thermoelectric watercooling |
| Controller selection | ESP32-S3 DevKitC-1 N16R8 — OWNER-SELECTED |
| Controller physical verification | Exact module suffix and PCB revision pending |
| Peltier selection | 12708 [12 V / 8 A] — OWNER-SELECTED |
| Peltier physical/datasheet verification | Exact manufacturer, full variant and matching datasheet pending |
| Repository | TenzoNkz/Logos-S10-App |
| Integration branch | main |
| Firmware flashing | Owner-operated manually using ArduinoDroid |
| Current work | See `00_WORK_STATUS.md` and the active bounded checkpoint in `CHAT_TRANSFER.md` |

An owner-selected part is not yet a physically verified identity, datasheet rating or approved circuit design. See [Hardware Baseline](docs/HARDWARE_BASELINE.md), [Component Register](hardware/COMPONENT_REGISTER.md) and [Power/Thermal Design](docs/POWER_THERMAL_DESIGN.md).

## Tenzo Shared Brain

This repository is integrated with [Tenzo Brain-Memory](BRAIN_MEMORY.md), the global source for reusable engineering standards, bug intelligence, tools/plugins and cross-project lessons. LOGOS remains authoritative for its own hardware, power, thermal, safety, App and Firmware truth.

LOGOS uses three independent subchats: `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!`. Each has a complete one-message starter in [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md). All starters load live repository files through [REPOSITORY_LOAD_MANIFEST.md](REPOSITORY_LOAD_MANIFEST.md). Brain-Memory's Parent workflow applies only to Brain and is not inherited by LOGOS.

## Start here

1. [Repository Guide](REPOSITORY_GUIDE.md) — navigation, shared-memory rules and task flow.
2. [Current Work Status](00_WORK_STATUS.md) — latest interaction, workspace and external-operation state.
3. [Master Prompt](MASTER_PROMPT.md) — sole operating, permission and safety authority.
4. [Active Checkpoint](CHAT_TRANSFER.md) — one bounded checkpoint with separate CODE_WORK_PACKAGE and BUILD_APP_TASK slots.
5. [Three Subchat Starters](CHAT_TRANSFER_PROMPTS.md) — separate copy-ready prompts for Diskusi!, Eksekusi Code Full! and Eksekusi Build App!.
6. [Repository Load Manifest](REPOSITORY_LOAD_MANIFEST.md) — recursive role-based file/folder map.
7. [Handover](HANDOVER.md) — immediate next owner action.
8. [Memory Index](MEMORY_INDEX.md) — canonical document ownership.
9. [Repository Inventory](REPOSITORY_UPGRADE_PLAN.md) — tracked-file inventory and maturity register.
10. [Engineering Skills](SKILLS_INDEX.md) — repeatable LOGOS workflows.
11. [Project State](PROJECT_STATE.md) — current facts, unknowns and engineering maturity.

## Subchat startup

Use the complete matching starter block from CHAT_TRANSFER_PROMPTS.md in its own dedicated conversation.

| Subchat | Startup rule |
|---|---|
| Diskusi! | Start with its complete starter. Owner may add context, questions and extra instructions. |
| Eksekusi Code Full! | Send only its complete starter block as one message. Reads only CODE_WORK_PACKAGE; initial state must be READY_FOR_EXECUTION_COMMAND. |
| Eksekusi Build App! | Send only its complete starter block as one message. Reads only BUILD_APP_TASK; initial state must be READY_FOR_BUILD_COMMAND. |

The one-message rule does not bypass task authorization. Each executor must stop unless its own exact slot is READY. A continuation is allowed only in the original chat for that task while IN_PROGRESS. Build App must repair fixable in-scope failures iteratively until acceptance or a genuine blocker.

## Three-subchat operation — separate conversations

| Dedicated subchat | Responsibility |
|---|---|
| `Diskusi!` | Requirements, research, datasheets, architecture, safety review, owner decisions and direct maintenance of ordinary files/non-App/non-Firmware code. Prepares both task slots. |
| `Eksekusi Code Full!` | Executes only `CODE_WORK_PACKAGE`: ESP32-S3 Firmware, Firmware tests/contracts and explicitly scoped repository-level Code/tooling. |
| `Eksekusi Build App!` | Executes only `BUILD_APP_TASK`: complete Flutter Android App, tests, Android runner/configuration, App CI, Android debug build/QC and APK artifact. |

These are three distinct conversations: create one new subchat per workspace and paste only its matching starter. Never switch among them inside one conversation. See [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md). A task crossing Code Full and Build App must be split into linked packages with explicit dependencies and disjoint allowlists.

No subchat authorizes ArduinoDroid, firmware flashing, serial/device access, energizing loads, physical hardware operation, signing or publication without separate explicit owner authorization and safety gates.

## Shared Brain, local authority and one-task dispatch

[Brain-Memory](BRAIN_MEMORY.md) is the global source for reusable standards, shared bug intelligence, tool/plugin intelligence and cross-project lessons. This repository remains authoritative for LOGOS requirements, App/Firmware source, hardware, electrical/power/thermal design, safety, tests, builds and physical validation.

Every project interaction reloads live Brain-Memory and LOGOS `main`, then reads `00_WORK_STATUS.md`, `MASTER_PROMPT.md`, the bounded active section in `CHAT_TRANSFER.md`, `MEMORY_INDEX.md`, `PROJECT_STATE.md` and `HANDOVER.md`, plus relevant skills and subject references.

The active checkpoint has two independent slots:
- `CODE_WORK_PACKAGE` — Firmware/repository Code; consumed only by Eksekusi Code Full! with READY_FOR_EXECUTION_COMMAND.
- `BUILD_APP_TASK` — complete Flutter Android App/build/QC; consumed only by Eksekusi Build App! with READY_FOR_BUILD_COMMAND.

Each slot permits at most one READY task. Diskusi publishes a task only after objective, verified base/source rule, exact allowed paths, exclusions, dependencies, owner decisions, invariants, acceptance criteria, required evidence and stop conditions are complete. A READY task in one lane never authorizes the other. APP_EXECUTION_TASK and CODE_EXECUTION_TASK are retired aliases.

A bug or useful tool discovered in one body is recorded in Brain-Memory and evaluated in every potentially affected/compatible body. Global updates do not automatically alter separate repositories; each adoption is explicitly committed and verified.

## Owner-selected DIY hardware and safety boundary

- Controller: ESP32-S3 DevKitC-1 N16R8 — owner-selected; exact module suffix and PCB revision remain to be physically inspected.
- Thermoelectric module: Peltier 12708 [12 V / 8 A] — owner-selected; exact manufacturer, full variant and matching datasheet remain to be verified.
- PSU, TEC driver, wiring, fuse, pump, heat exchanger/radiator, fans, coolant, sensors, protection topology, pinout and thermal operating envelope are not approved merely by those two selections.
- Never drive Peltier, pump or fan loads directly from ESP32 GPIO.
- Hot-side heat rejection, coolant circulation, sensor validity, independent protection, safe output defaults and condensation control must be designed and verified before high-power operation.
- No GPIO allocation or electrical sizing from generic product titles or unverified ratings.
- The owner manually flashes firmware using ArduinoDroid. No ChatGPT workspace flashes, uploads, connects to serial/device or operates hardware.

## Companion App and App execution boundary

LOGOS-FLUTTER-001 is READY_FOR_BUILD_COMMAND in BUILD_APP_TASK for the separate Eksekusi Build App! subchat. The owner-selected stack is Flutter 3.50.1 / Dart 3.14.0 with official material_ui 1.11.1. Required deliverables are a complete English-only dark Liquid Glass simulator, tests, Android debug APK, SHA-256 and exact-SHA Actions artifact. No Flutter source or APK has yet been created. A legacy Kotlin/Compose source candidate is tracked but superseded; it has no accepted Android build/test evidence and will be replaced as part of LOGOS-FLUTTER-001. The Android App has no ESP32-S3 or physical-load connection. See app/README.md and the active packet in CHAT_TRANSFER.md.
## Task dispatch validation

Documentation Validation also runs `scripts/check_task_slots.py` and its unit tests. It verifies that the active `CODE_WORK_PACKAGE` and `BUILD_APP_TASK` headings, slot rows, status values, task IDs, consumer names and one-message executor starters agree. A missing or mismatched field fails the workflow before an executor is dispatched. It does not create authorization; Diskusi must still publish one complete READY task in the matching slot.

## Documentation validation scope

| Check | What it covers | What it does not prove |
|---|---|---|
| Repository checker tests | Markdown-link and tracked-inventory checker behavior | App or Firmware behavior |
| Markdown validation | Local links and heading fragments in tracked Markdown files | Runtime rendering or visual acceptance |
| Inventory validation | Tracked-file set against the canonical repository inventory | Whether every file has received a content review |
| Hosted CI result | Terminal result for the exact commit SHA shown by GitHub Actions | App/Firmware build, release or physical safety |

A status/checkpoint-only change may be excluded by workflow path filters. Such a change is NOT RUN by that workflow, not implicitly passed.

## Repository map

| Path | Purpose |
|---|---|
| docs/ | Requirements, architecture, decisions, risks, templates, research and validation |
| hardware/ | Component register, power tree, pinout register and hardware evidence |
| firmware/ | Firmware contracts, source and owner-flash handoff |
| app/ | Flutter Android UI simulator, tests and Android runner; hardware bridge explicitly deferred |
| tests/ | Host-side and automated test strategy |
| scripts/ | Repository validators and their unit tests |
| .agents/skills/ | Canonical LOGOS engineering skills |
| .github/skills/ | Byte-identical compatibility mirrors |
| .github/workflows/ | Read-only documentation validation automation |
| archive/ | Preserved superseded snapshots when an archival need exists |

## Current maturity

Repository governance, documentation and inventory validation are established. The workflow now distinguishes path-complete inventory from per-file content-review dispositions, uses evidence-backed minimal-correct / anti-slop checks, and loads context progressively without skipping risk-driven validation. The active task, current engineering decisions, evidence and next owner action are always defined by the live checkpoint and current-state documents. The native Kotlin/Compose simulator source is present only as a superseded legacy implementation; no successful Android build/test acceptance is recorded. Flutter App source, tests, Android runner, debug APK and CI artifact are not yet created. The current BUILD_APP_TASK owns the migration and complete Flutter delivery. Embedded firmware framework, physical component identification, electrical design, GPIO assignment and bench validation remain open. See [PROJECT_STATE.md](PROJECT_STATE.md) and [HANDOVER.md](HANDOVER.md).

## Documentation validation and evidence

The GitHub Actions **Documentation Validation** workflow checks repository checker unit tests, local Markdown links/heading fragments and tracked-file inventory. It runs only when its configured path filters match. The current workflow intentionally excludes status/checkpoint-only updates to `00_WORK_STATUS.md`, `CHAT_TRANSFER.md`, `PROJECT_STATE.md`, `HANDOVER.md` and `CHANGELOG.md`; a skipped or absent run is **NOT RUN**, not PASS. For any required validation, verify the terminal run and job results against the exact commit SHA. This workflow does not build the companion application or firmware and does not validate physical hardware. After an Eksekusi task is closed, its exact validation commit SHA, run ID and terminal result are retained in the active checkpoint and changelog; later status-only close-marker commits are not represented as having been tested by that run.

## Primary repository/process reference

TenzoNkz/JEXFYZ-App is the primary reusable reference for repository governance, status lifecycle, document presentation, shared-memory ownership, bounded work-package dispatch, recovery, risk-adaptive review, validation and inventory discipline. Reuse existing LOGOS structures and adapt them to this project.

The LOGOS S10 repository, owner-approved decisions and LOGOS-specific subject documents remain authoritative. Reuse JE's process discipline only; JE-specific App/source code, Flutter, ESP32-C3, BLE/P1, OTA, electrical design, GPIO maps, hardware selections, plugins and release workflows do not transfer automatically.


## Conversation prompt budget

Each of the three project subchats is limited operationally to 10 user messages. The first message pasting its starter is 1/10; assistant replies display the counter. At 8/10 the assistant warns, at 9/10 it prepares a Transfer Prompt, and at 10/10 it closes and hands off. The three lane counters are independent; see MASTER_PROMPT.md for the full protocol.
