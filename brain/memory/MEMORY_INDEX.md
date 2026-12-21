# LOGOS S10 — Canonical Memory Index

This is the ownership map for durable project information. Ordinary owner requests use Parent `brain/operations/MASTER_PROMPT_STANDARD.md` (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md) and are internally compiled against the active role; this does not create task authorization. Each fact has one canonical source; update this index when a source is added, moved or changes role.

| Canonical file | Authority / role |
|---|---|
| [Parent Master Prompt Standard](https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md) | Canonical role-aware request compilation standard |
| [Parent Brain integration](../integration/PARENT_BRAIN.md) | Pinned global Shared Brain revision, registries and cross-project rules |
| [Master Policy](../policy/MASTER_POLICY.md) | Sole local operating, permission, safety and lifecycle authority |
| [Chat Rules](../policy/CHAT_RULES.md) | Child compatibility pointer to Master Policy |
| [Current Work Status](../operations/00_WORK_STATUS.md) | Current interaction/workspace and CI snapshot |
| [Active Checkpoint](../operations/CHAT_TRANSFER.md) | Active checkpoint and independent Code Full / Build App task slots |
| [Transfer Prompts](../operations/CHAT_TRANSFER_PROMPTS.md) | Three copy-ready dedicated subchat starters |
| [Load Manifest](../maps/REPOSITORY_LOAD_MANIFEST.md) | Recursive role-based load scopes |
| [Repository Guide](../maps/REPOSITORY_GUIDE.md) | Repository navigation, workflow and maintenance |
| [Repository Inventory](../maps/REPOSITORY_UPGRADE_PLAN.md) | Exact tracked-file inventory and maturity roadmap |
| [Skills Index](../maps/SKILLS_INDEX.md) | Canonical engineering skill catalogue |
| [Project State](PROJECT_STATE.md) | Current verified project facts and unresolved questions |
| [Handover](HANDOVER.md) | Immediate next owner action and execution handoff |
| [Changelog](CHANGELOG.md) | Dated notable history |
| [Engineering Documentation](../../docs/README.md) | Product and engineering document navigator |
| [App Specification](../../docs/product/APP_SPECIFICATION.md) | Canonical Flutter Android UI, simulator, language, theme and dependency specification |
| [Project Charter](../../docs/product/PROJECT_CHARTER.md) | Project purpose, scope and success principles |
| [System Requirements](../../docs/requirements/SYSTEM_REQUIREMENTS.md) | Traceable system requirements |
| [Requirements Traceability](../../docs/requirements/REQUIREMENTS_TRACEABILITY.md) | Requirement-to-design-to-test evidence map |
| [Hardware Baseline](../../docs/requirements/HARDWARE_BASELINE.md) | Controller identity and hardware evidence |
| [Final Wiring Baseline](../../hardware/WIRING_FINAL_BASELINE.md) | First-stop consolidated source of truth for current owner-selected GPIO, dual-SPI, hybrid-SD, signal and power routing |
| [System Architecture](../../docs/architecture/SYSTEM_ARCHITECTURE.md) | System decomposition and interface ownership |
| [Firmware Plan](../../docs/architecture/FIRMWARE_PLAN.md) | Firmware framework and module architecture |
| [Firmware Technical Reference](../../docs/architecture/FIRMWARE_TECHNICAL_REFERENCE.md) | Firmware architecture and implementation contract |
| [Power and Thermal Design](../../docs/architecture/POWER_THERMAL_DESIGN.md) | Power budget, Peltier and hot-side heat rejection |
| [Safety Register](../../docs/safety/SAFETY_AND_RISK_REGISTER.md) | Hazards, controls and protective design constraints |
| [Validation Plan](../../docs/validation/VALIDATION_PLAN.md) | Verification stages and acceptance gates |
| [App Build Procedure](../../docs/validation/APP_BUILD_PROCEDURE.md) | Flutter source and authorized debug APK build procedure |
| [Engineering Glossary](../../docs/glossary/ENGINEERING_GLOSSARY.md) | Project-specific engineering terminology |
| [Decision Records](../../docs/decisions/README.md) | Architecture decision record index |
| [Research Records](../../docs/research/README.md) | Source-backed research record policy |
| [TFT 2.8-inch / XPT2046 Firmware Review](../../docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md) | Source-level diagnosis and implementation acceptance criteria for the 2.8-inch display, touch and open local OTA |
| [Evidence Records](../../docs/records/README.md) | Measurement and validation evidence record policy |
| [Templates](../../docs/templates/README.md) | Reusable copy-ready project templates |
| [Hardware Workspace](../../hardware/README.md) | Hardware workspace and evidence policy |
| [Component Register](../../hardware/components/COMPONENT_REGISTER.md) | Exact components, ratings and datasheet evidence |
| [Power Tree](../../hardware/power/POWER_TREE.md) | Source-to-load power distribution record |
| [Pinout Register](../../hardware/pinout/PINOUT_REGISTER.md) | GPIO and peripheral allocation register |
| [Firmware Workspace](../../firmware/README.md) | Firmware source workspace entrypoint |
| [ArduinoDroid Flash Handoff](../../firmware/ARDUINODROID_FLASH_HANDOFF.md) | Owner-operated manual flash handoff |
| [Evidence Policy](../../evidence/README.md) | Evidence classification and retention rules |
| [App Build Report](../../evidence/app/APP_BUILD_REPORT.md) | Append-only Flutter source/build/artifact evidence ledger |
| [Script Index](../../scripts/README.md) | Repository maintainer script index |
| [Markdown Link Checker](../../scripts/check_markdown_links.py) | Markdown link/heading validation |
| [Inventory Checker](../../scripts/check_repository_inventory.py) | Tracked-file inventory validation |
| [Task Slot Checker](../../scripts/check_task_slots.py) | Active task packet, status and starter validation |
| [Repository Tests](../../tests/README.md) | Repository/Firmware/integration test placement |
| [Repository Test Guide](../../tests/repository/README.md) | Repository checker unit-test execution |
| [Archive Policy](../../archive/README.md) | Historical snapshot retention policy |
| [Agent Entrypoint](../../AGENTS.md) | Lightweight agent startup entrypoint |
| [Repository Entrypoint](../../README.md) | Human repository entrypoint |

## Engineering skills

Nine canonical skill files live under .agents/skills/; the nine files under .github/skills/ are byte-identical compatibility mirrors. See [Skills Index](../maps/SKILLS_INDEX.md).


## DEC-BRAIN-017 — shared execution lanes — 2026-12-03

Parent Brain is the central cross-repository policy and exact-work-order authority. Every Child role has full-repository read access. Diskusi writes only canonical decisions, task packets and durable memory; Code Full performs task-scoped implementation; Build App performs Flutter/Android QC and may repair only exact active task REPAIR_ALLOWLIST paths with MAX_REPAIR_CYCLES (default 3). Retrying requires IN_PROGRESS + REPAIR_RETRY_ENABLED=YES, task-marked repair commits and per-commit complete diff verification. No dependency/lockfile, Firmware, signing/secrets, release/publication, device/serial/GPIO, flashing or physical operations are implied.

Task lifecycle: LOGOS-APP-REGRESSION-001 remains COMPLETED; LOGOS-APP-DEBUG-BUILD-002 is SUPERSEDED and replaced by LOGOS-APP-DEBUG-BUILD-003 with the same Debug APK/QC/checksum/round-trip objective plus bounded repair. Task 003 begins DRAFT until exact-SHA checker/workflow contract and Documentation Validation pass. Previous Source Validation 47058826393 / 144088908336 remains SUCCESS on ab8001c671ded5eca19cdf696878d79b0cd891ca (15/15 tests). No APK or new Build App run is claimed.

## DEC-BRAIN-019 — Parent-led global reset and Child Build App task scope
Parent Diskusi is global Child-Diskusi equivalent; Parent Eksekusi is global Child Code Full for exact Parent paths and never runs App builds. Child Build App remains Child-local and may make only minimum evidence-led repairs under exact BUILD_APP_TASK WRITE_OBJECTIVE/WRITE_SCOPE. WRITE_SCOPE=NONE is run-only with zero repair cycles. The old Child mirror package and tasks 002/003 are superseded; completed LOGOS-APP-REGRESSION-001 evidence remains historical.

## Role-specific ChatGPT prompt budgets — DEC-BRAIN-032

- `Diskusi!` 10 owner messages; `Eksekusi Code Full!` and `Eksekusi Build App!` 5 with 4/5 WARNING and 5/5 LIMIT REACHED. Authoritative lifecycle: [MASTER_POLICY.md](../policy/MASTER_POLICY.md), [OPERATING_MODEL.md](../policy/OPERATING_MODEL.md) and [CHAT_RULES.md](../policy/CHAT_RULES.md). The local Agent counter stays uncapped.
