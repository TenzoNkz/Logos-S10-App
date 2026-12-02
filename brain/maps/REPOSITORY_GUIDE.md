# LOGOS S10 — Repository Guide

This guide explains where project information belongs and how LOGOS consumes the Tenzo Shared Brain. `brain/integration/PARENT_BRAIN.md` pins the global Brain; `brain/policy/MASTER_POLICY.md` is the local permission, safety and lifecycle authority.

## 1. Quick navigation

| Need | Canonical source |
|---|---|
| Current interaction and workspace | `brain/operations/00_WORK_STATUS.md` |
| Current verified project facts and unknowns | `brain/memory/PROJECT_STATE.md` |
| Immediate next owner action | `brain/memory/HANDOVER.md` |
| Continue in the correct permanent subchat | `brain/operations/CHAT_TRANSFER_PROMPTS.md` |
| Current checkpoint and task slots | Active section in `brain/operations/CHAT_TRANSFER.md` |
| Permission and safety rules | `brain/policy/MASTER_POLICY.md` |
| Global reusable rules and Parent pin | `brain/integration/PARENT_BRAIN.md` |
| Canonical memory ownership | `brain/memory/MEMORY_INDEX.md` |
| Repository inventory and file dispositions | `brain/maps/REPOSITORY_UPGRADE_PLAN.md` |
| Engineering skills | `brain/maps/SKILLS_INDEX.md` and `.agents/skills/` |
| Product and engineering documentation | `docs/README.md` |
| App specification | `docs/product/APP_SPECIFICATION.md` |
| Component identity and datasheets | `hardware/components/COMPONENT_REGISTER.md` |
| Power distribution | `hardware/power/POWER_TREE.md` |
| GPIO and peripheral decisions | `hardware/pinout/PINOUT_REGISTER.md` |
| Firmware source and owner flash handoff | `firmware/README.md` and `firmware/ARDUINODROID_FLASH_HANDOFF.md` |
| App build evidence | `evidence/app/APP_BUILD_REPORT.md` |
| Historical Flutter bootstrap | `.github/workflows/code-full-bootstrap.yml` | SUPERSEDED for the current repository: its app-absent guard fails because `app/**` exists. Do not dispatch it or recreate the App. |
| App source validation | `.github/workflows/app-code-validation.yml` |
| Build App debug APK and artifact | `.github/workflows/app-validation.yml` |

## 2. Three independent subchats

LOGOS uses three separate conversations. Paste only the matching complete starter from `brain/operations/CHAT_TRANSFER_PROMPTS.md`; do not switch workspaces inside one conversation.

| Subchat | Sole task authority | Responsibility and boundary |
|---|---|---|
| `Diskusi!` | Prepares and reviews future packages | Requirements, research, architecture, safety and ordinary non-App/non-Firmware files. It must not modify App implementation source, App-owned implementation/verification tests or Firmware source. |
| `Eksekusi Code Full!` | `CODE_WORK_PACKAGE` | Approved Flutter App implementation and App-owned tests, ESP32-S3 Firmware source as one `.ino` sketch, and explicitly allowlisted repository Code/tooling. |
| `Eksekusi Build App!` | `BUILD_APP_TASK` | Strictly repository read-only dependency/formatter/analyzer/test checks, Android debug APK build/QC and artifact evidence after source closeout. All file defects return to Code Full; no repairs are allowed. |

Each slot may contain at most one READY task. Code Full requires `READY_FOR_EXECUTION_COMMAND`; Build App requires `READY_FOR_BUILD_COMMAND`. An IN_PROGRESS task belongs only to its original conversation. Legacy `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK` are retired.

Brain-Memory is the Parent Repository and has its own one-chat/two-mode model (`Diskusi!` and `Eksekusi!`). That Parent-only topology does not replace LOGOS's three conversations or its local product/safety authority.

## 3. Copy-ready documents and templates

| Template / starter | Use |
|---|---|
| `brain/operations/CHAT_TRANSFER_PROMPTS.md` | Three complete role-specific starters for the dedicated LOGOS conversations |
| `docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md` | Scope an App, Firmware or repository-Code implementation package |
| `docs/templates/BUILD_APP_TASK_TEMPLATE.md` | Scope the dependent repository-read-only App build/QC and artifact-verification task |
| `docs/templates/ADR_TEMPLATE.md` | Preserve an owner-approved architecture decision |
| `docs/templates/HARDWARE_COMPONENT_TEMPLATE.md` | Record exact part identity, ratings and datasheet evidence |
| `docs/templates/REQUIREMENT_TEMPLATE.md` | Define a testable system requirement |
| `docs/templates/RESEARCH_NOTE_TEMPLATE.md` | Record source-backed technical research |
| `docs/templates/TEST_RECORD_TEMPLATE.md` | Record reproducible verification and bench evidence |

Templates never grant authorization. The active checkpoint in `brain/operations/CHAT_TRANSFER.md` is the sole local task authority.

## 4. Document ownership

| Document | Canonical responsibility |
|---|---|
| `brain/policy/MASTER_POLICY.md` | Workspace permissions, lane boundaries, safety invariants and lifecycle |
| `brain/operations/00_WORK_STATUS.md` | Latest event-driven interaction/workspace/external-operation snapshot |
| `brain/operations/CHAT_TRANSFER.md` | Active checkpoint and separate Code Full / Build App task slots |
| `brain/operations/CHAT_TRANSFER_PROMPTS.md` | Three role-specific starters |
| `brain/memory/PROJECT_STATE.md` | Concise current project truth and unresolved questions |
| `brain/memory/HANDOVER.md` | Immediate next owner action |
| `brain/memory/MEMORY_INDEX.md` | Canonical file ownership and navigation |
| Subject documents | Detailed requirements, design, hardware, firmware, safety and validation contracts |
| `brain/memory/CHANGELOG.md` | Dated notable history |
| `evidence/app/APP_BUILD_REPORT.md` | Append-only Flutter source/build/artifact evidence |
| `brain/maps/REPOSITORY_UPGRADE_PLAN.md` | Tracked-file inventory and maintenance dispositions |

## 5. Evidence language

Use the local evidence classes consistently: OWNER-REPORTED, OWNER-SELECTED, DATASHEET-VERIFIED, SOURCE-INSPECTED, STATIC-CHECKED, TEST-VERIFIED, BUILD-VERIFIED, CI-VERIFIED, BENCH-VERIFIED, HYPOTHESIS and NOT-VERIFIED / NOT-RUN.

A proposal is not an approval. A build is not a flash. A source test is not a physical test. Documentation Validation proves only the commands and paths it actually checks.

## 6. Repository change and safety

- Re-fetch live `main` and target blob SHAs immediately before every write; serialize changes.
- Inspect complete diffs, validate the relevant scope, read back every changed path and confirm the resulting tree.
- Keep `.agents/skills/` canonical and `.github/skills/` mirrors byte-identical.
- When adding/removing tracked files, update `brain/maps/REPOSITORY_UPGRADE_PLAN.md` and the relevant navigator/index.
- Hardware parts remain unidentified until exact marking and matching manufacturer documentation are verified.
- No workspace may flash or upload firmware, operate ArduinoDroid, access serial/devices, actuate GPIO, energize Peltier/pump/fan loads or perform physical testing without separate explicit owner authorization and safety gates.
- Production signing, publication, hardware integration and release require separate explicit task authorization.


## 7. GitHub-hosted Flutter execution

LOGOS does not require Flutter, Dart, Android SDK or Pub network access in the Work container. The hosted-runner chain is:
1. `code-full-bootstrap.yml` — historical app-absence-only bootstrap. The current Flutter project already exists under `app/**`; this workflow is superseded for the current repository state and must not be dispatched.
2. `app-code-validation.yml` — read-only locked Pub, formatter, fatal analyzer, unit/widget tests and inventory on App pushes/PRs.
3. `app-validation.yml` — owner-issue or controlled manual-dispatch Build App; exact-SHA checks, Android Debug APK, SHA-256 and Actions artifact. The Build App lane is repository read-only and does not repair files.

The App remains a local simulator. This pipeline does not authorize production signing/release, hardware connectivity, Firmware compile or physical operations.
