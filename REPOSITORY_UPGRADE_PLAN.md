## Parent executor and Flutter standard adoption — 2026-11-30

- Adopted Parent Brain policy revision: `ee115ead17d82d928a803ee32ff543fdce00ab13` (see `BRAIN_MEMORY.md`).
- The three current starter payloads begin with the exact bare command tokens `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!`. No `@Thinking` prefix is part of a current command.
- `CODE_WORK_PACKAGE` is the sole Firmware/repository-Code task lane for Eksekusi Code Full!; `BUILD_APP_TASK` is the sole Flutter App implementation/test/Android build-QC lane for Eksekusi Build App!. The old `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK` names are retired, not aliases.
- `scripts/check_task_slots.py` now validates the first non-empty line inside all three starter payloads and rejects `@Thinking` in the active checkpoint or starter blocks. `scripts/test_check_task_slots.py` adds regression cases for all three prefixed starters and the active checkpoint while preserving existing slot/task-ID/consumer tests.
- First hosted Documentation Validation attempt after the checker update: run `46470900447`, exact SHA `aef1446e4ac15489504286dbe038aedfb5109bd9`, failed at the task-slot guard after all 25 unit tests passed. The cause was a prose note inside the active checkpoint quoting the retired prefix while saying it was forbidden. The active-marker note was corrected without changing historical records; exact-SHA revalidation is required on the next documentation-content commit.
- The active task state is unchanged: `CODE_WORK_PACKAGE = NONE`; `BUILD_APP_TASK = READY_FOR_BUILD_COMMAND — LOGOS-FLUTTER-001`. The existing Flutter task's objective, paths, exclusions, acceptance and safety boundaries are not re-scoped. The legacy Kotlin/Compose app and the ESP32-S3 Firmware remain governed by their existing local authorities.
- Flutter is the default framework for Android/mobile companion Apps. LOGOS keeps its local Flutter/Dart/material_ui pins and its own hardware/electrical/thermal/hydraulic/condensation/GPIO/ArduinoDroid requirements. No JE product-specific skill, code, dependency or plugin was copied or installed.
- This is a governance/checker change only. No tracked-file inventory row was added, deleted, renamed or moved; the inventory body below remains unchanged.

---

# Repository Upgrade Plan and Tracked-File Inventory

Last reconciled: 2026-11-30 (Asia/Jakarta)  
Canonical repository: TenzoNkz/Logos-S10-App  
Canonical branch: main

## Purpose

This document is the live file-level register for Logos S10. It records why each tracked file exists and prevents repository drift. It is an inventory and maintenance control, not an authorization to implement every planned folder.

The inventory is checked against Git's tracked file list by scripts/check_repository_inventory.py in Documentation Validation. A tracked file missing from this table, an obsolete inventory path or a duplicate inventory row fails CI. This path inventory proves repository completeness only; a TRACKED row does not imply the file's content has been reviewed or approved.

## Repository structure

| Area | Responsibility | Current policy |
|---|---|---|
| Root governance | Project identity, memory, status, workspace rules and navigation | Maintain one canonical owner per topic |
| docs/ | Requirements, system architecture, ADRs, research, safety, validation and templates | English technical narrative; link to canonical memory |
| hardware/ | Exact component records, power distribution and GPIO allocation | Never fill unverified ratings or pins |
| firmware/ | Firmware contracts, source, build provenance and owner flash handoff | Framework and source remain unselected until design gates pass |
| app/ | Flutter Android UI simulator, Dart source/tests, generated Android runner and app-specific documentation | Offline simulator only; legacy Kotlin/Compose files are superseded and will be retired after Flutter behavior/tests replace them; embedded TFT drivers and physical control remain Firmware-owned and excluded |
| tests/ | Automated host and integration test plans | Separate source tests from physical evidence |
| scripts/ | Repository consistency checkers and tests | Standard-library-only where practicable |
| .agents/skills/ | Canonical repeatable engineering skills | Edit canonical first |
| .github/skills/ | GitHub compatibility skill mirrors | Must be byte-identical to canonical |
| .github/workflows/ | Documentation validation plus separately scoped Flutter Android analyze/test/debug-APK CI | Build App workflow may build/upload only the authorized debug APK; no production signing, firmware flash or physical operation |
| archive/ | Historical snapshots | Preserve; do not routinely load or rewrite |

## Repository quality gates

1. Every tracked file has a documented purpose in this inventory.
2. Root README and MEMORY_INDEX link to all main entrypoints.
3. Markdown local paths and heading fragments pass the link checker.
4. Canonical and mirror skill files have identical content.
5. Documentation Validation runs on the exact commit and its actual conclusion is inspected.
6. Code, app builds, firmware compilation and physical hardware checks remain separate validation evidence.

## Maintenance rules

- Add a row when a new file is created and remove it only when the file is actually deleted with owner-approved scope.
- Update the description if a file changes role.
- Link every new subject document from the appropriate README or MEMORY_INDEX.
- Do not create placeholder framework files just to make a tree appear complete.
- Do not archive current truth in place of updating it; preserve only useful superseded history.
- Keep the repository inventory checker and its tests in scripts/.

## Primary reference model

| Reference | Verified snapshot | Adopted use | Excluded from transfer |
|---|---|---|---|
| LOGOS S10 — canonical main | Workflow-alignment comparison snapshot (2026-11-29): HEAD ae0a6dcd628fe0898d7dd5a318dad013f9c0c7d2; tree cee8c0d6e914a794dec577116cb784170404b904; 109 entries / 75 blobs / 34 tree nodes; truncated=false | Sole project memory and engineering authority for LOGOS | No external repository may override owner decisions or LOGOS safety contracts |
| JE X FYZ — TenzoNkz/JEXFYZ-App main | Live comparison snapshot (2026-11-29): HEAD c50cf772b2a1d3ad077c849f07bda8dde0e858fc; tree 3023020de7789c712930a1b17a02e819b2fed466; 207 entries / 152 blobs / 55 tree nodes; truncated=false | Primary reusable model for process governance, progressive loading, per-file disposition, bounded handoff, risk-adaptive review, fail-closed gates, anti-slop discipline and exact-SHA evidence | JE product/App source, Flutter, ESP32-C3, BLE/P1, OTA, hardware/electrical/pinout, product UI and release assumptions |

### Reusable process patterns now reflected in LOGOS

- Structured work-status fields with separate session, work-item and external-operation states.
- Repository-first memory with one canonical owner per document/fact and one bounded active checkpoint.
- Copy-ready prompts with permanent workspace roles and no @Thinking prefix in the starter payloads.
- Complete task handoff requirements and fail-closed execution/build gates.
- Risk-adaptive review depth with explicit evidence classes, NOT RUN states and hardware-safety stop conditions.
- Table-first presentation for status, decisions, task scope, traceability, risks and handover.
- Per-file audit states that distinguish path inventory from actual content review, disposition, validation and read-back closure.
- Progressive context loading and efficient tool use without skipping risk-driven inspection or acceptance evidence.
- Minimal-correct / anti-AI-slop review: no invented facts, generic filler, redundant documents, unnecessary dependencies or unsubstantiated findings.

This reference snapshot is dated comparison evidence, not a promise that the external JE main branch will remain unchanged. Re-fetch it before relying on later changes. The LOGOS tracked-file inventory below remains the authoritative list for this repository.
## Per-file disposition and review protocol

The complete path inventory above is mandatory, but it is not a content-audit result. A file may be marked reviewed only after its actual contents and relevant dependencies have been inspected. Use this state model for formal file review:

`INVENTORIED — CONTENT REVIEW PENDING` → `REVIEWED — DECISION RECORDED` → one of:
- `KEEP / VERIFIED`
- `UPGRADE APPROVED`
- `REPLACE APPROVED`
- `PROTECTED — NO CHANGE`
- `RETIRE CANDIDATE — OWNER REVIEW REQUIRED`
- `IMMUTABLE — RETAIN`

For an approved change, track `CHANGE PLANNED` → `IN_PROGRESS` → `CHANGED` → `VALIDATED` → `CLOSED / READ-BACK VERIFIED`. Exceptional states are `BLOCKED`, `RECOVERY_REQUIRED`, `FAILED` and `WAITING_OWNER`. Do not close a file while a required acceptance check or evidence item is missing.

Each formal per-file review record must identify:
1. Exact path, file role, reviewed blob/commit and canonical authority.
2. Relevant callers, imports, references, links, workflow consumers, data owners and protected invariants.
3. Substantiated findings and why KEEP / CHANGE / REPLACE is the best disposition.
4. Explicit included/excluded scope and any owner decision required.
5. Acceptance checks, exact commands/workflows where applicable, and rationale for NOT APPLICABLE checks.
6. Actual observed results and evidence class; test-source existence is not a pass.
7. Complete diff review, committed content read-back and closing main/tree evidence.

Keep the register in this document and concise work-package records in the bounded active checkpoint. Do not create a parallel per-file ledger or duplicate large logs.

## Minimal-correct and anti-AI-slop gate

Apply the anti-slop quality standard in MASTER_PROMPT.md to source, documentation, skills, requirements and task packets. Reject invented facts/results, boilerplate without a concrete purpose, duplicate sources of truth, placeholder decisions presented as complete, unneeded abstractions/dependencies/tools, cosmetic-only diffs and findings that cannot be tied to the exact content and evidence. Prefer evidence-backed, small, maintainable changes. This is a quality control, not a reason to copy JE-specific product tooling or install third-party plugins.

## Tracked-file inventory

| Path | Purpose | Retention |
|---|---|---|
| [.agents/skills/code-review-and-verification/SKILL.md](.agents/skills/code-review-and-verification/SKILL.md) | Canonical engineering skill: code-review-and-verification | TRACKED |
| [.agents/skills/documentation-memory-governance/SKILL.md](.agents/skills/documentation-memory-governance/SKILL.md) | Canonical engineering skill: documentation-memory-governance | TRACKED |
| [.agents/skills/esp32-s3-firmware-engineering/SKILL.md](.agents/skills/esp32-s3-firmware-engineering/SKILL.md) | Canonical engineering skill: esp32-s3-firmware-engineering | TRACKED |
| [.agents/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md](.agents/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md) | Canonical engineering skill: firmware-build-and-arduinoDroid-handoff | TRACKED |
| [.agents/skills/github-actions-triage/SKILL.md](.agents/skills/github-actions-triage/SKILL.md) | Canonical engineering skill: github-actions-triage | TRACKED |
| [.agents/skills/hardware-power-thermal-analysis/SKILL.md](.agents/skills/hardware-power-thermal-analysis/SKILL.md) | Canonical engineering skill: hardware-power-thermal-analysis | TRACKED |
| [.agents/skills/peltier-watercooling-safety/SKILL.md](.agents/skills/peltier-watercooling-safety/SKILL.md) | Canonical engineering skill: peltier-watercooling-safety | TRACKED |
| [.agents/skills/repository-forensics/SKILL.md](.agents/skills/repository-forensics/SKILL.md) | Canonical engineering skill: repository-forensics | TRACKED |
| [.agents/skills/technical-research-and-datasheet-review/SKILL.md](.agents/skills/technical-research-and-datasheet-review/SKILL.md) | Canonical engineering skill: technical-research-and-datasheet-review | TRACKED |
| [.github/skills/code-review-and-verification/SKILL.md](.github/skills/code-review-and-verification/SKILL.md) | Byte-identical GitHub skill mirror: code-review-and-verification | TRACKED |
| [.github/skills/documentation-memory-governance/SKILL.md](.github/skills/documentation-memory-governance/SKILL.md) | Byte-identical GitHub skill mirror: documentation-memory-governance | TRACKED |
| [.github/skills/esp32-s3-firmware-engineering/SKILL.md](.github/skills/esp32-s3-firmware-engineering/SKILL.md) | Byte-identical GitHub skill mirror: esp32-s3-firmware-engineering | TRACKED |
| [.github/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md](.github/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md) | Byte-identical GitHub skill mirror: firmware-build-and-arduinoDroid-handoff | TRACKED |
| [.github/skills/github-actions-triage/SKILL.md](.github/skills/github-actions-triage/SKILL.md) | Byte-identical GitHub skill mirror: github-actions-triage | TRACKED |
| [.github/skills/hardware-power-thermal-analysis/SKILL.md](.github/skills/hardware-power-thermal-analysis/SKILL.md) | Byte-identical GitHub skill mirror: hardware-power-thermal-analysis | TRACKED |
| [.github/skills/peltier-watercooling-safety/SKILL.md](.github/skills/peltier-watercooling-safety/SKILL.md) | Byte-identical GitHub skill mirror: peltier-watercooling-safety | TRACKED |
| [.github/skills/repository-forensics/SKILL.md](.github/skills/repository-forensics/SKILL.md) | Byte-identical GitHub skill mirror: repository-forensics | TRACKED |
| [.github/skills/technical-research-and-datasheet-review/SKILL.md](.github/skills/technical-research-and-datasheet-review/SKILL.md) | Byte-identical GitHub skill mirror: technical-research-and-datasheet-review | TRACKED |
| [.github/workflows/documentation-validation.yml](.github/workflows/documentation-validation.yml) | Read-only documentation and inventory CI | TRACKED |
| [.gitignore](.gitignore) | Local secrets, generated output and build-file ignore policy | TRACKED |
| [00_WORK_STATUS.md](00_WORK_STATUS.md) | Shared current interaction status | TRACKED |
| [AGENTS.md](AGENTS.md) | Agent startup and workspace entrypoint | TRACKED |
| [APP_BUILD_REPORT.md](APP_BUILD_REPORT.md) | Append-only application build evidence ledger | TRACKED |
| [app/build.gradle.kts](app/build.gradle.kts) | Legacy native Kotlin/Compose Android module configuration, superseded by the Flutter project | TRACKED / LEGACY — retire after Flutter migration |
| [app/README.md](app/README.md) | Canonical Flutter Android UI, simulation, language, theme, dependency and SDK specification | TRACKED |
| [app/src/androidTest/java/com/horizon/logoss10ultra/ui/ControlFlowTest.kt](app/src/androidTest/java/com/horizon/logoss10ultra/ui/ControlFlowTest.kt) | Legacy Compose UI-flow test; behavior must be covered by Flutter widget tests before deletion | TRACKED / LEGACY — retire after Flutter replacement |
| [app/src/androidTest/java/com/horizon/logoss10ultra/ui/FixedCanvasTest.kt](app/src/androidTest/java/com/horizon/logoss10ultra/ui/FixedCanvasTest.kt) | Legacy Compose canvas test; geometry/accessibility behavior must be covered by Flutter widget tests before deletion | TRACKED / LEGACY — retire after Flutter replacement |
| [app/src/main/AndroidManifest.xml](app/src/main/AndroidManifest.xml) | Legacy native Android app manifest; replaced by Flutter-generated app/android runner manifest | TRACKED / LEGACY — retire after Flutter runner generated |
| [app/src/main/java/com/horizon/logoss10ultra/MainActivity.kt](app/src/main/java/com/horizon/logoss10ultra/MainActivity.kt) | Legacy native Compose launcher Activity; replace with Flutter-generated Android runner entrypoint | TRACKED / LEGACY — retire after Flutter runner generated |
| [app/src/main/java/com/horizon/logoss10ultra/simulation/SimulatorReducer.kt](app/src/main/java/com/horizon/logoss10ultra/simulation/SimulatorReducer.kt) | Legacy Kotlin simulator reducer; port invariants into pure Dart state transitions and tests | TRACKED / LEGACY — retire after Flutter tests pass |
| [app/src/main/java/com/horizon/logoss10ultra/simulation/SimulatorState.kt](app/src/main/java/com/horizon/logoss10ultra/simulation/SimulatorState.kt) | Legacy Kotlin immutable simulator state; port state ownership/telemetry projections into Dart | TRACKED / LEGACY — retire after Flutter tests pass |
| [app/src/main/java/com/horizon/logoss10ultra/ui/ControlScreen.kt](app/src/main/java/com/horizon/logoss10ultra/ui/ControlScreen.kt) | Legacy Compose Control UI; port all functions/interlocks to Flutter Control destination | TRACKED / LEGACY — retire after Flutter widget tests pass |
| [app/src/main/java/com/horizon/logoss10ultra/ui/FixedCanvas.kt](app/src/main/java/com/horizon/logoss10ultra/ui/FixedCanvas.kt) | Legacy Compose fixed-canvas layout; port responsive scaling/insets/scrolling contract to Flutter | TRACKED / LEGACY — retire after Flutter geometry tests pass |
| [app/src/main/java/com/horizon/logoss10ultra/ui/LightingScreen.kt](app/src/main/java/com/horizon/logoss10ultra/ui/LightingScreen.kt) | Legacy Compose Lighting UI; port RGB/presets/brightness/effects to Flutter Lighting destination | TRACKED / LEGACY — retire after Flutter widget tests pass |
| [app/src/main/java/com/horizon/logoss10ultra/ui/LogosS10App.kt](app/src/main/java/com/horizon/logoss10ultra/ui/LogosS10App.kt) | Legacy Compose application shell/theme/navigation; rebuild shell/theme/navigation in Flutter | TRACKED / LEGACY — retire after Flutter app passes tests |
| [app/src/main/java/com/horizon/logoss10ultra/ui/StatusDisplay.kt](app/src/main/java/com/horizon/logoss10ultra/ui/StatusDisplay.kt) | Legacy Compose read-only telemetry preview; port projection to Flutter | TRACKED / LEGACY — retire after Flutter widget tests pass |
| [app/src/test/java/com/horizon/logoss10ultra/simulation/SimulatorReducerTest.kt](app/src/test/java/com/horizon/logoss10ultra/simulation/SimulatorReducerTest.kt) | Legacy JUnit reducer tests; port all assertions to Flutter unit/widget tests before deletion | TRACKED / LEGACY — retire after Flutter tests pass |
| [archive/README.md](archive/README.md) | Immutable historical snapshot policy | TRACKED |
| [BRAIN_MEMORY.md](BRAIN_MEMORY.md) | Pinned global Shared Brain, bug/tool registries and cross-project rules | NEW / INTEGRATED |
| [BUILD_NOTES.md](BUILD_NOTES.md) | Conditional companion-app build procedure | TRACKED |
| [build.gradle.kts](build.gradle.kts) | Legacy root Android/Compose Gradle plugin configuration; obsolete after Flutter runner generation | TRACKED / LEGACY — delete during Flutter migration |
| [CHANGELOG.md](CHANGELOG.md) | Dated repository history | TRACKED |
| [CHAT_RULES.md](CHAT_RULES.md) | Compatibility pointer to master policy | TRACKED |
| [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md) | Three copy-ready dedicated chat starters | TRACKED |
| [CHAT_TRANSFER.md](CHAT_TRANSFER.md) | Bounded shared checkpoint and task dispatch | TRACKED |
| [docs/decisions/ADR-0001-controller-platform.md](docs/decisions/ADR-0001-controller-platform.md) | Initial controller decision record | TRACKED |
| [docs/decisions/README.md](docs/decisions/README.md) | ADR lifecycle and governance | TRACKED |
| [docs/ENGINEERING_GLOSSARY.md](docs/ENGINEERING_GLOSSARY.md) | Project engineering terminology | TRACKED |
| [docs/FIRMWARE_PLAN.md](docs/FIRMWARE_PLAN.md) | Firmware platform and architecture plan | TRACKED |
| [docs/HARDWARE_BASELINE.md](docs/HARDWARE_BASELINE.md) | Controller identity and hardware evidence | TRACKED |
| [docs/POWER_THERMAL_DESIGN.md](docs/POWER_THERMAL_DESIGN.md) | Electrical budget, Peltier and heat rejection | TRACKED |
| [docs/PROJECT_CHARTER.md](docs/PROJECT_CHARTER.md) | Project purpose, boundaries and success criteria | TRACKED |
| [docs/README.md](docs/README.md) | Engineering document index | TRACKED |
| [docs/records/README.md](docs/records/README.md) | Measurement and validation evidence record policy | TRACKED |
| [docs/REQUIREMENTS_TRACEABILITY.md](docs/REQUIREMENTS_TRACEABILITY.md) | Requirement-to-design-to-test traceability | TRACKED |
| [docs/research/README.md](docs/research/README.md) | Research record policy | TRACKED |
| [docs/SAFETY_AND_RISK_REGISTER.md](docs/SAFETY_AND_RISK_REGISTER.md) | Hazards, mitigations and safety design constraints | TRACKED |
| [docs/SYSTEM_ARCHITECTURE.md](docs/SYSTEM_ARCHITECTURE.md) | System decomposition and interfaces | TRACKED |
| [docs/SYSTEM_REQUIREMENTS.md](docs/SYSTEM_REQUIREMENTS.md) | Traceable system requirements | TRACKED |
| [docs/templates/ADR_TEMPLATE.md](docs/templates/ADR_TEMPLATE.md) | Copy-ready architecture decision record | TRACKED |
| [docs/templates/BUILD_APP_TASK_TEMPLATE.md](docs/templates/BUILD_APP_TASK_TEMPLATE.md) | Copy-ready application build task | TRACKED |
| [docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md](docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md) | Copy-ready source implementation work package | TRACKED |
| [docs/templates/HARDWARE_COMPONENT_TEMPLATE.md](docs/templates/HARDWARE_COMPONENT_TEMPLATE.md) | Copy-ready hardware component record | TRACKED |
| [docs/templates/README.md](docs/templates/README.md) | Reusable document template index | TRACKED |
| [docs/templates/REQUIREMENT_TEMPLATE.md](docs/templates/REQUIREMENT_TEMPLATE.md) | Copy-ready requirement definition | TRACKED |
| [docs/templates/RESEARCH_NOTE_TEMPLATE.md](docs/templates/RESEARCH_NOTE_TEMPLATE.md) | Copy-ready technical research note | TRACKED |
| [docs/templates/TEST_RECORD_TEMPLATE.md](docs/templates/TEST_RECORD_TEMPLATE.md) | Copy-ready verification and bench record | TRACKED |
| [docs/VALIDATION_PLAN.md](docs/VALIDATION_PLAN.md) | Verification stages and acceptance gates | TRACKED |
| [FIRMWARE_NOTES.md](FIRMWARE_NOTES.md) | Root firmware status and navigation | TRACKED |
| [firmware/ARDUINODROID_FLASH_HANDOFF.md](firmware/ARDUINODROID_FLASH_HANDOFF.md) | Owner-operated firmware artifact handoff | TRACKED |
| [firmware/FIRMWARE_TECHNICAL_REFERENCE.md](firmware/FIRMWARE_TECHNICAL_REFERENCE.md) | Canonical firmware architecture and build contract | TRACKED |
| [firmware/README.md](firmware/README.md) | Firmware source workspace entrypoint | TRACKED |
| [firmware/RELEASE_MANIFEST_TEMPLATE.md](firmware/RELEASE_MANIFEST_TEMPLATE.md) | Firmware binary provenance template | TRACKED |
| [gradle.properties](gradle.properties) | Legacy root Android Gradle properties; obsolete after Flutter runner generation | TRACKED / LEGACY — delete during Flutter migration |
| [gradle/libs.versions.toml](gradle/libs.versions.toml) | Legacy Kotlin/Compose dependency version catalog; obsolete after Flutter runner generation | TRACKED / LEGACY — delete during Flutter migration |
| [gradle/wrapper/gradle-wrapper.jar](gradle/wrapper/gradle-wrapper.jar) | Legacy root Android Gradle wrapper JAR; Flutter runner uses its own generated Android wrapper | TRACKED / LEGACY — delete during Flutter migration |
| [gradle/wrapper/gradle-wrapper.properties](gradle/wrapper/gradle-wrapper.properties) | Legacy root Android Gradle wrapper properties; Flutter runner has its own wrapper | TRACKED / LEGACY — delete during Flutter migration |
| [gradlew](gradlew) | Legacy root Android Gradle wrapper launcher; Flutter Android runner owns its wrapper | TRACKED / LEGACY — delete during Flutter migration |
| [gradlew.bat](gradlew.bat) | Legacy root Android Gradle wrapper launcher; Flutter Android runner owns its wrapper | TRACKED / LEGACY — delete during Flutter migration |
| [HANDOVER.md](HANDOVER.md) | Immediate owner action | TRACKED |
| [hardware/COMPONENT_REGISTER.md](hardware/COMPONENT_REGISTER.md) | Exact component, rating and datasheet register | TRACKED |
| [hardware/PINOUT_REGISTER.md](hardware/PINOUT_REGISTER.md) | GPIO and peripheral allocation register | TRACKED |
| [hardware/POWER_TREE.md](hardware/POWER_TREE.md) | Source-to-load distribution design record | TRACKED |
| [hardware/README.md](hardware/README.md) | Hardware evidence workspace index | TRACKED |
| [MASTER_PROMPT.md](MASTER_PROMPT.md) | Sole operating, authorization and safety policy | TRACKED |
| [MEMORY_INDEX.md](MEMORY_INDEX.md) | Canonical document ownership index | TRACKED |
| [PROJECT_STATE.md](PROJECT_STATE.md) | Current-only project truth | TRACKED |
| [README.md](README.md) | Repository landing page and navigation | TRACKED |
| [REPOSITORY_GUIDE.md](REPOSITORY_GUIDE.md) | How to navigate, copy and maintain the repository | TRACKED |
| [REPOSITORY_LOAD_MANIFEST.md](REPOSITORY_LOAD_MANIFEST.md) | Recursive role-based source/document loading map for Diskusi, Code and App subchats | TRACKED |
| [REPOSITORY_UPGRADE_PLAN.md](REPOSITORY_UPGRADE_PLAN.md) | Exact tracked-file inventory and maintenance register | TRACKED |
| [scripts/check_markdown_links.py](scripts/check_markdown_links.py) | Local Markdown link and heading checker | TRACKED |
| [scripts/check_repository_inventory.py](scripts/check_repository_inventory.py) | Tracked-file inventory consistency checker | TRACKED |
| [scripts/check_task_slots.py](scripts/check_task_slots.py) | Fail-closed validator for active Code/App slots, task packets, consumer names and single-message starter detection | TRACKED |
| [scripts/test_check_task_slots.py](scripts/test_check_task_slots.py) | Unit tests for missing/mismatched task headers, states, IDs, aliases and starter prompts | TRACKED |
| [scripts/test_check_markdown_links.py](scripts/test_check_markdown_links.py) | Unit tests for Markdown link checker | TRACKED |
| [scripts/test_check_repository_inventory.py](scripts/test_check_repository_inventory.py) | Unit tests for inventory checker | TRACKED |
| [settings.gradle.kts](settings.gradle.kts) | Legacy root Android project settings; obsolete after Flutter runner generation | TRACKED / LEGACY — delete during Flutter migration |
| [SKILLS_INDEX.md](SKILLS_INDEX.md) | Canonical engineering skill catalogue | TRACKED |
| [tests/README.md](tests/README.md) | Automated test placement and evidence rules | TRACKED |

## Current maturity and upgrade roadmap

| Workstream | Status | Exit condition |
|---|---|---|
| Repository governance and navigation | BASELINE ESTABLISHED / JE REFERENCE-ALIGNED | All entrypoints and task memory remain synchronized with LOGOS authority and the reusable JE process model |
| Copy-ready three-chat workflow | BASELINE ESTABLISHED / PREFIX-FREE STARTERS | Each chat loads live memory, uses a standalone prompt and obeys its permanent role |
| Documentation and inventory automation | BASELINE ESTABLISHED / CI VERIFYING | Link, inventory and skill parity checks pass on exact SHA |
| Controller physical identification | PENDING OWNER HARDWARE | Module shield marking, board model and PCB revision recorded |
| Cooling requirements | OPEN | Cooling target, heat load, temperature and ambient envelope approved |
| Peltier/power/thermal design | OPEN | Exact module and datasheets, power tree, heat rejection and protection reviewed |
| Firmware framework and GPIO | NOT STARTED | Board verified, framework selected, pins and safe states approved |
| Companion application | FLUTTER TASK READY / LEGACY COMPOSE SOURCE SUPERSEDED | Port the existing simulator behaviors to Flutter 3.50.1/Dart 3.14.0; retire legacy Compose/Gradle files; pass format/analyze/tests; build debug APK; upload exact-SHA artifact and record SHA-256 |
| Physical validation | NOT STARTED | Owner-approved safe test procedures and actual measurements recorded |

No future roadmap row is standing authorization. Every implementation and build still requires a task selected in the active checkpoint.


## Shared Brain adoption

- `BRAIN_MEMORY.md` pins the global Brain revision and links global standards, bug and tool/plugin registries.
- `CHAT_TRANSFER_PROMPTS.md` contains three one-message starters for Diskusi!, Eksekusi Code Full! and Eksekusi Build App!; each loads current role-specific files through `REPOSITORY_LOAD_MANIFEST.md`.
- `CHAT_TRANSFER.md` contains independent `CODE_WORK_PACKAGE` and `BUILD_APP_TASK` slots. Code Full consumes only READY_FOR_EXECUTION_COMMAND; Build App consumes only READY_FOR_BUILD_COMMAND. The older Kotlin/Compose source/config files are tracked as superseded until the Flutter migration removes them.
- LOGOS-specific engineering skills and safety contracts remain local. JE generic workflow patterns are mapped in `SKILLS_INDEX.md`.
