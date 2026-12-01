# Logos S10 — Canonical Memory Index

This is the ownership map for durable project information. Update it whenever a canonical document is added, removed or changes role.

| File | Authority / role |
|---|---|
| [brain/integration/PARENT_BRAIN.md](brain/integration/PARENT_BRAIN.md) | Pinned global Shared Brain revision, bug/tool registries and cross-project rules |
| [brain/policy/MASTER_POLICY.md](brain/policy/MASTER_POLICY.md) | Sole workspace, permission, safety and status authority |
| [brain/operations/00_WORK_STATUS.md](brain/operations/00_WORK_STATUS.md) | Shared current interaction/workspace snapshot |
| [brain/operations/CHAT_TRANSFER.md](brain/operations/CHAT_TRANSFER.md) | One bounded checkpoint with independent CODE_WORK_PACKAGE and BUILD_APP_TASK slots |
| [brain/operations/CHAT_TRANSFER_PROMPTS.md](brain/operations/CHAT_TRANSFER_PROMPTS.md) | Three stable Diskusi / Code Full / Build App prompts that load current folders through the manifest |
| [brain/maps/REPOSITORY_LOAD_MANIFEST.md](brain/maps/REPOSITORY_LOAD_MANIFEST.md) | Canonical recursive folder/file map for every LOGOS subchat |
| [brain/policy/CHAT_RULES.md](brain/policy/CHAT_RULES.md) | Compatibility pointer to the master policy |
| [AGENTS.md](AGENTS.md) | Lightweight repository/agent startup entrypoint |
| [brain/maps/REPOSITORY_GUIDE.md](brain/maps/REPOSITORY_GUIDE.md) | Navigation, task flow, copy instructions and maintenance rules |
| [brain/maps/REPOSITORY_UPGRADE_PLAN.md](brain/maps/REPOSITORY_UPGRADE_PLAN.md) | Exact tracked-file inventory and repository maturity roadmap |
| [brain/memory/PROJECT_STATE.md](brain/memory/PROJECT_STATE.md) | Current-only verified facts and unresolved questions |
| [brain/memory/HANDOVER.md](brain/memory/HANDOVER.md) | Immediate next owner action |
| [brain/memory/CHANGELOG.md](brain/memory/CHANGELOG.md) | Dated notable history |
| [brain/maps/SKILLS_INDEX.md](brain/maps/SKILLS_INDEX.md) | Canonical repeatable engineering workflows |
| [docs/validation/APP_BUILD_PROCEDURE.md](docs/validation/APP_BUILD_PROCEDURE.md) | Flutter Android source, build/QC and debug APK procedure for the Eksekusi Build App lane |
| [evidence/app/APP_BUILD_REPORT.md](evidence/app/APP_BUILD_REPORT.md) | Append-only Flutter/Dart validation, Android debug APK and authorized release evidence |
| [FIRMWARE_NOTES.md](FIRMWARE_NOTES.md) | Root firmware status and canonical link map |
| [docs/PROJECT_CHARTER.md](docs/PROJECT_CHARTER.md) | Purpose, scope and success principles |
| [docs/SYSTEM_REQUIREMENTS.md](docs/SYSTEM_REQUIREMENTS.md) | Traceable system requirements |
| [docs/REQUIREMENTS_TRACEABILITY.md](docs/REQUIREMENTS_TRACEABILITY.md) | Requirement-to-design-to-test evidence map |
| [docs/SYSTEM_ARCHITECTURE.md](docs/SYSTEM_ARCHITECTURE.md) | System decomposition and interface ownership |
| [docs/HARDWARE_BASELINE.md](docs/HARDWARE_BASELINE.md) | Controller identification and hardware evidence |
| [docs/POWER_THERMAL_DESIGN.md](docs/POWER_THERMAL_DESIGN.md) | Power budget, Peltier and hot-side heat rejection |
| [docs/SAFETY_AND_RISK_REGISTER.md](docs/SAFETY_AND_RISK_REGISTER.md) | Hazard analysis and protective design constraints |
| [docs/FIRMWARE_PLAN.md](docs/FIRMWARE_PLAN.md) | Firmware framework and module architecture |
| [docs/VALIDATION_PLAN.md](docs/VALIDATION_PLAN.md) | Static, target, electrical and thermal verification stages |
| [docs/ENGINEERING_GLOSSARY.md](docs/ENGINEERING_GLOSSARY.md) | Project-specific terminology |
| [docs/decisions/](docs/decisions/README.md) | Architecture decision records |
| [docs/research/](docs/research/README.md) | Source-backed research |
| [docs/records/](docs/records/README.md) | Inspection, validation and bench evidence |
| [docs/templates/](docs/templates/README.md) | Copy-ready project templates |
| [hardware/README.md](hardware/README.md) | Hardware workspace and evidence policy |
| [hardware/COMPONENT_REGISTER.md](hardware/COMPONENT_REGISTER.md) | Exact components, ratings and datasheet evidence |
| [hardware/POWER_TREE.md](hardware/POWER_TREE.md) | Source-to-load power distribution record |
| [hardware/PINOUT_REGISTER.md](hardware/PINOUT_REGISTER.md) | GPIO and peripheral allocation register |
| [firmware/README.md](firmware/README.md) | Firmware source workspace entrypoint |
| [firmware/FIRMWARE_TECHNICAL_REFERENCE.md](firmware/FIRMWARE_TECHNICAL_REFERENCE.md) | Firmware architecture, configuration and build contract |
| [firmware/ARDUINODROID_FLASH_HANDOFF.md](firmware/ARDUINODROID_FLASH_HANDOFF.md) | Owner-operated manual flash handoff |
| [firmware/RELEASE_MANIFEST_TEMPLATE.md](firmware/RELEASE_MANIFEST_TEMPLATE.md) | Firmware artifact provenance template |
| [docs/product/APP_SPECIFICATION.md](docs/product/APP_SPECIFICATION.md) | Canonical Flutter Android UI design, simulation, language, theme, dependency and SDK specification |
| [tests/README.md](tests/README.md) | Test placement and evidence guidance |
| [archive/README.md](archive/README.md) | Historical snapshot retention policy |
| [scripts/check_markdown_links.py](scripts/check_markdown_links.py) | Markdown local link and heading checker |
| [scripts/check_repository_inventory.py](scripts/check_repository_inventory.py) | Git tracked-file inventory checker |
| [scripts/check_task_slots.py](scripts/check_task_slots.py) | Fail-closed checker for active task-slot, packet, status and starter alignment |
| [scripts/test_check_task_slots.py](scripts/test_check_task_slots.py) | Unit tests for task-slot detection and mismatch handling |
| [scripts/test_check_markdown_links.py](scripts/test_check_markdown_links.py) | Markdown link checker unit tests |
| [scripts/test_check_repository_inventory.py](scripts/test_check_repository_inventory.py) | Inventory checker unit tests |
| [.github/workflows/documentation-validation.yml](.github/workflows/documentation-validation.yml) | Read-only documentation validation workflow |

## Engineering skills
Canonical skill files live under .agents/skills/; byte-identical GitHub compatibility mirrors live under .github/skills/. See brain/maps/SKILLS_INDEX.md.

## Workspace and task-dispatch ownership

- `brain/policy/MASTER_POLICY.md` is the sole permission, lifecycle, safety and stop-condition authority.
- `brain/operations/CHAT_TRANSFER_PROMPTS.md` contains three independent copy-ready starters. Use each in its own subchat; every starter must remain aligned with the Master Prompt and cannot override it.
- `brain/operations/CHAT_TRANSFER.md` holds one bounded active checkpoint with two independent dispatch slots: `CODE_WORK_PACKAGE` for ESP32-S3 Firmware/repository Code and `BUILD_APP_TASK` for the complete Flutter Android App/build/QC. Code Full requires READY_FOR_EXECUTION_COMMAND; Build App requires READY_FOR_BUILD_COMMAND. APP_EXECUTION_TASK and CODE_EXECUTION_TASK are retired aliases. Work spanning both lanes must be split into linked packages.
- `brain/operations/00_WORK_STATUS.md` tracks each new interaction separately from the current work item and external CI/build operation.
- `brain/policy/CHAT_RULES.md` and `AGENTS.md` are lightweight compatibility/startup pointers, not alternate permission sources.
- `brain/memory/PROJECT_STATE.md` owns current verified facts and unresolved questions; `brain/memory/HANDOVER.md` owns the exact next owner action; `brain/memory/CHANGELOG.md` owns dated notable history.
