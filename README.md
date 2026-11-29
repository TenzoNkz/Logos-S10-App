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

The project now uses one continuing conversation with exactly two modes: `Diskusi!` and `Eksekusi!`. See [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md) for the single starter.

## Start here

1. [Repository Guide](REPOSITORY_GUIDE.md) — navigation, shared-memory rules and task flow.
2. [Current Work Status](00_WORK_STATUS.md) — latest interaction, workspace and external-operation state.
3. [Master Prompt](MASTER_PROMPT.md) — sole operating, permission and safety authority.
4. [Active Checkpoint](CHAT_TRANSFER.md) — current one-WP / one-Build-task authorization gate.
5. [Three Complete Workspace Prompts](CHAT_TRANSFER_PROMPTS.md) — copy-ready Diskusi, Eksekusi Code and Build App starters.
6. [Handover](HANDOVER.md) — immediate next owner action.
7. [Memory Index](MEMORY_INDEX.md) — canonical document ownership.
8. [Repository Inventory](REPOSITORY_UPGRADE_PLAN.md) — tracked-file inventory and maturity register.
9. [Engineering Skills](SKILLS_INDEX.md) — repeatable LOGOS workflows.
10. [Project State](PROJECT_STATE.md) — current facts, unknowns and engineering maturity.

## Three permanent ChatGPT conversations

The project uses exactly three separately maintained conversations. Their private transcripts are not shared; GitHub `main` is the common durable memory.

| Permanent chat | Responsibility | Exact owner command |
|---|---|---|
| Diskusi | Requirements, research, architecture, safety and task decisions | `Diskusi!` |
| Eksekusi Code | All approved application and firmware source changes within one Code WP | `Eksekusi Code!` |
| Build App | Companion-application build/QC/package and explicitly authorized app release | `Build App!` |

Create/select each permanent chat separately. Copy exactly one matching starter from [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md). A command received in the wrong permanent chat does not switch workspace. `Chat Stuck!` is recovery only within the current workspace.

## Shared project memory and one-task dispatch

All three chats reload live main and share `00_WORK_STATUS.md`, `MASTER_PROMPT.md`, the bounded active section of `CHAT_TRANSFER.md`, `MEMORY_INDEX.md`, `PROJECT_STATE.md` and `HANDOVER.md`.

The active checkpoint has two independent slots:
- `CODE_WORK_PACKAGE` — one complete application/firmware source implementation task.
- `BUILD_APP_TASK` — one complete companion-application build/QC/package/release task.

Diskusi publishes a task only after objective, verified base/source rule, exact allowed paths, exclusions, dependencies, owner decisions, invariants, acceptance criteria, required evidence and stop conditions are complete. Only exactly one matching READY task may be dispatched. A short command never invents or widens a task. After completion the execution workspace closes only its own task and stops.

## Owner-selected DIY hardware and safety boundary

- Controller: ESP32-S3 DevKitC-1 N16R8 — owner-selected; exact module suffix and PCB revision remain to be physically inspected.
- Thermoelectric module: Peltier 12708 [12 V / 8 A] — owner-selected; exact manufacturer, full variant and matching datasheet remain to be verified.
- PSU, TEC driver, wiring, fuse, pump, heat exchanger/radiator, fans, coolant, sensors, protection topology, pinout and thermal operating envelope are not approved merely by those two selections.
- Never drive Peltier, pump or fan loads directly from ESP32 GPIO.
- Hot-side heat rejection, coolant circulation, sensor validity, independent protection, safe output defaults and condensation control must be designed and verified before high-power operation.
- No GPIO allocation or electrical sizing from generic product titles or unverified ratings.
- The owner manually flashes firmware using ArduinoDroid. No ChatGPT workspace flashes, uploads, connects to serial/device or operates hardware.

## Companion App and Build App boundary

`LOGOS-APP-001` selects a standalone native Android UI simulator using Kotlin and Jetpack Compose. It is a local-only preview of the embedded 2.8-inch control surface and 1.8-inch read-only status display; it is not firmware and does not connect to the ESP32-S3 or physical loads. The first phase has no Bluetooth, Wi-Fi, serial, GPIO, sensor, or hardware-command integration. The fixed-layout contract and exact source scope are in the active checkpoint. `BUILD_APP_TASK` remains `NONE` until the source implementation has a verified commit SHA and Diskusi publishes a separate complete build task. Build App never edits source or builds/flashes firmware.

## Repository map

| Path | Purpose |
|---|---|
| docs/ | Requirements, architecture, decisions, risks, templates, research and validation |
| hardware/ | Component register, power tree, pinout register and hardware evidence |
| firmware/ | Firmware contracts, source and owner-flash handoff |
| app/ | Native Android UI simulator; hardware bridge explicitly deferred |
| tests/ | Host-side and automated test strategy |
| scripts/ | Repository validators and their unit tests |
| .agents/skills/ | Canonical LOGOS engineering skills |
| .github/skills/ | Byte-identical compatibility mirrors |
| .github/workflows/ | Read-only documentation validation automation |
| archive/ | Preserved superseded snapshots when an archival need exists |

## Current maturity

Repository governance, documentation and inventory validation are established. The workflow now distinguishes path-complete inventory from per-file content-review dispositions, uses evidence-backed minimal-correct / anti-slop checks, and loads context progressively without skipping risk-driven validation. The active task, current engineering decisions, evidence and next owner action are always defined by the live checkpoint and current-state documents. Embedded firmware framework, physical component identification, electrical design, GPIO assignment and bench validation remain open. The Android UI simulator stack is selected, but source and build evidence are still pending as detailed in [PROJECT_STATE.md](PROJECT_STATE.md) and [HANDOVER.md](HANDOVER.md).

## Documentation validation and evidence

The GitHub Actions **Documentation Validation** workflow checks repository checker unit tests, local Markdown links/heading fragments and tracked-file inventory. It runs only when its configured path filters match. The current workflow intentionally excludes status/checkpoint-only updates to `00_WORK_STATUS.md`, `CHAT_TRANSFER.md`, `PROJECT_STATE.md`, `HANDOVER.md` and `CHANGELOG.md`; a skipped or absent run is **NOT RUN**, not PASS. For any required validation, verify the terminal run and job results against the exact commit SHA. This workflow does not build the companion application or firmware and does not validate physical hardware. After a Code WP is closed, its exact validation commit SHA, run ID and terminal result are retained in the active checkpoint and changelog; later status-only close-marker commits are not represented as having been tested by that run.

## Primary repository/process reference

TenzoNkz/JEXFYZ-App is the primary reusable reference for repository governance, status lifecycle, document presentation, shared-memory ownership, bounded work-package dispatch, recovery, risk-adaptive review, validation and inventory discipline. Reuse existing LOGOS structures and adapt them to this project.

The LOGOS S10 repository, owner-approved decisions and LOGOS-specific subject documents remain authoritative. Reuse JE's process discipline only; JE-specific App/source code, Flutter, ESP32-C3, BLE/P1, OTA, electrical design, GPIO maps, hardware selections, plugins and release workflows do not transfer automatically.
