# LOGOS S10 — Peltier Watercooling System

[![Documentation Validation](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml/badge.svg?branch=main)](https://github.com/TenzoNkz/Logos-S10-App/actions/workflows/documentation-validation.yml)

Canonical engineering repository for the Logos S10 Peltier-based watercooling project.

## Project identity

| Field | Current record |
|---|---|
| Project | Logos S10 |
| System concept | Peltier / thermoelectric watercooling |
| Controller selection | ESP32-S3 DevKitC-1 N16R8 — owner-reported |
| Physical board verification | Pending module marking and PCB revision inspection |
| Repository | TenzoNkz/Logos-S10-App |
| Integration branch | main |
| Project phase | Repository quality and JE reference alignment complete / requirements discovery |
| Firmware flashing | Owner-operated manually using ArduinoDroid |

The controller name above records the owner's selected product, not independent physical inspection. See the [Hardware Baseline](docs/HARDWARE_BASELINE.md) and [ADR-0001](docs/decisions/ADR-0001-controller-platform.md).

## Start here

1. [Repository Guide](REPOSITORY_GUIDE.md) — how this repository is organized and used.
2. [Current Work Status](00_WORK_STATUS.md) — current interaction and active workspace.
3. [Master Prompt](MASTER_PROMPT.md) — sole operating, authorization and safety authority.
4. [Active Checkpoint](CHAT_TRANSFER.md) — current shared cross-chat memory.
5. [Three Copy-Ready Chat Prompts](CHAT_TRANSFER_PROMPTS.md) — create the three dedicated conversations.
6. [Handover](HANDOVER.md) — immediate next action.
7. [Memory Index](MEMORY_INDEX.md) — canonical document ownership.
8. [Repository Inventory](REPOSITORY_UPGRADE_PLAN.md) — tracked-file inventory and maintenance register.
9. [Engineering Skills](SKILLS_INDEX.md) — repeatable technical workflows.
10. [Project State](PROJECT_STATE.md) — current facts, unknowns and maturity.

## Three dedicated ChatGPT conversations

The project uses exactly three separate chats. Their transcripts are not shared; the live repository is their common durable memory.

| Chat | Permanent responsibility | Short command |
|---|---|---|
| Diskusi | Requirements, research, architecture, safety and work-package decisions | @Thinking Diskusi! |
| Eksekusi Code | All application and firmware source changes, tests and code-related configuration | @Thinking Eksekusi Code! |
| Build App | Application build, QC, packaging and explicitly authorized app release | @Thinking Build App! |

Open [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md) and copy exactly one complete matching fenced prompt into each separate conversation. The payloads are standalone and do not use an @Thinking prefix. Never switch a chat's permanent role by changing only its command.

## Shared project memory

All three chats use the same GitHub files: 00_WORK_STATUS.md, MASTER_PROMPT.md, the bounded active section of CHAT_TRANSFER.md, MEMORY_INDEX.md, PROJECT_STATE.md and HANDOVER.md. Durable decisions and results must be saved to their canonical subject documents before handoff.

The active checkpoint contains two independent task slots:
- CODE_WORK_PACKAGE — for application and/or firmware source implementation.
- BUILD_APP_TASK — for application build/QC/packaging/release only.

Diskusi selects and records one bounded task. The owner then sends the matching short command in the matching execution chat. No unique ready task means no execution.

## Hardware and safety boundary

- Owner-selected controller: ESP32-S3 DevKitC-1 N16R8.
- Exact module suffix and physical PCB revision are not yet verified.
- No GPIO map, firmware framework, Peltier part, power supply or actuator driver is approved yet.
- Peltier, pump and fan loads require separate, appropriately rated power stages and protection; never drive them from ESP32 GPIO.
- Hot-side heat rejection, coolant circulation, sensor validity, independent protection and condensation control must be designed before high-power operation.
- The owner performs firmware flashing manually with ArduinoDroid. No ChatGPT workspace flashes, uploads, connects to the device or operates hardware.

## Repository map

| Path | Purpose |
|---|---|
| docs/ | Requirements, architecture, engineering decisions, risks, templates, research and validation |
| hardware/ | Component register, power tree, pinout register and hardware evidence |
| firmware/ | Firmware contracts, implementation and owner-flash handoff |
| app/ | Reserved companion-application workspace; framework not selected |
| tests/ | Host-side and automated test strategy |
| scripts/ | Repository validators and their unit tests |
| .agents/skills/ | Canonical engineering skills |
| .github/skills/ | Byte-identical compatibility mirrors |
| .github/workflows/ | Read-only documentation validation automation |
| archive/ | Preserved superseded snapshots when a real archival need exists |

## Current maturity

Repository governance and documentation automation are established. Application framework, firmware framework, hardware component selection, pin assignment, electrical design and physical validation remain open. See [PROJECT_STATE.md](PROJECT_STATE.md) and [HANDOVER.md](HANDOVER.md).

## Primary repository/process reference

TenzoNkz/JEXFYZ-App is the primary reusable reference for LOGOS S10 repository governance, documentation presentation, shared-memory lifecycle, work-package handoff, risk-adaptive review, inventory discipline and validation organization. Reuse established patterns by adapting existing LOGOS files rather than rebuilding from zero.

The LOGOS S10 repository, owner-approved decisions and LOGOS-specific subject documents remain authoritative for this project. JE-specific App/source code, Flutter, ESP32-C3, BLE/P1, OTA, electrical design, pin maps, hardware selections and release workflows do not transfer automatically.
