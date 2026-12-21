## Parent executor and Flutter standard adoption — 2026-11-30

- Adopted Parent Brain policy revision: `ee115ead17d82d928a803ee32ff543fdce00ab13` (see `BRAIN_MEMORY.md`).
- The three current starter payloads begin with the exact bare command tokens `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!`. No `@Thinking` prefix is part of a current command.
- `CODE_WORK_PACKAGE` is the sole Firmware/repository-Code task lane for Eksekusi Code Full!; `BUILD_APP_TASK` is the sole Flutter App implementation/test/Android build-QC lane for Eksekusi Build App!. The old `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK` names are retired, not aliases.
- `scripts/check_task_slots.py` now validates the first non-empty line inside all three starter payloads and rejects `@Thinking` in the active checkpoint or starter blocks. `scripts/test_check_task_slots.py` adds regression cases for all three prefixed starters and the active checkpoint while preserving existing slot/task-ID/consumer tests.
- First hosted Documentation Validation attempt after the checker update: run `46470900447`, exact SHA `aef1446e4ac15489504286dbe038aedfb5109bd9`, failed at the task-slot guard after all 25 unit tests passed. The cause was a prose note inside the active checkpoint quoting the retired prefix while saying it was forbidden. The active-marker note was corrected without changing historical records; exact-SHA revalidation is required on the next documentation-content commit.
- Historical execution snapshot (superseded on 2026-12-01): `LOGOS-FLUTTER-001` and `LOGOS-FLUTTER-CODE-002` are no longer active dispatches. The current task is `CODE_WORK_PACKAGE = READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-REBUILD-001`; `BUILD_APP_TASK = NONE`. The current packet and exact execution baseline are in the active Child checkpoint.
- Flutter is the default framework for Android/mobile companion Apps. LOGOS keeps its local Flutter/Dart/material_ui pins and its own hardware/electrical/thermal/hydraulic/condensation/GPIO/ArduinoDroid requirements. No JE product-specific skill, code, dependency or plugin was copied or installed.
- The 2026-12-01 Flutter migration supersedes the preceding governance-only snapshots. The Kotlin/Compose source and root native Gradle project are retired; the tracked-file inventory below is updated for the Dart App, tests and pinned Android workflow. Flutter-generated Android runner paths and the lockfile are added by the first CI bootstrap commit.

---

# Repository Upgrade Plan and Tracked-File Inventory

Last reconciled: 2026-12-03 (Asia/Jakarta)  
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
| app/ | Existing standalone Android-only Flutter simulator project; source baseline passed exact-SHA Source Validation; current Code Full task hardens simulator regression coverage | Preserve the existing project, Android runner and dependency lock; keep it local-only with no network or hardware bridge |
| tests/ | Automated host and integration test plans | Separate source tests from physical evidence |
| scripts/ | Repository consistency checkers and tests | Standard-library-only where practicable |
| .agents/skills/ | Canonical repeatable engineering skills | Edit canonical first |
| .github/skills/ | GitHub compatibility skill mirrors | Must be byte-identical to canonical |
| .github/workflows/ | Documentation validation plus pinned Flutter Android analyze/test/debug-APK CI | Build App workflow may build/upload only the authorized debug APK; no production signing, firmware flash or physical operation |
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
- Keep repository checker scripts in scripts/; their unit tests belong in tests/repository/.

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

Apply the anti-slop quality standard in brain/policy/MASTER_POLICY.md to source, documentation, skills, requirements and task packets. Reject invented facts/results, boilerplate without a concrete purpose, duplicate sources of truth, placeholder decisions presented as complete, unneeded abstractions/dependencies/tools, cosmetic-only diffs and findings that cannot be tied to the exact content and evidence. Prefer evidence-backed, small, maintainable changes. This is a quality control, not a reason to copy JE-specific product tooling or install third-party plugins.

## Tracked-file inventory

| Repository path | Purpose / disposition | State |
|---|---|---|
| [.agents/README.md](../../.agents/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.agents/skills/README.md](../../.agents/skills/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.agents/skills/code-review-and-verification/SKILL.md](../../.agents/skills/code-review-and-verification/SKILL.md) | Canonical engineering skill: code-review-and-verification | TRACKED |
| [.agents/skills/documentation-memory-governance/SKILL.md](../../.agents/skills/documentation-memory-governance/SKILL.md) | Canonical engineering skill: documentation-memory-governance | TRACKED |
| [.agents/skills/esp32-s3-firmware-engineering/SKILL.md](../../.agents/skills/esp32-s3-firmware-engineering/SKILL.md) | Canonical engineering skill: esp32-s3-firmware-engineering | TRACKED |
| [.agents/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md](../../.agents/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md) | Canonical engineering skill: firmware-build-and-arduinoDroid-handoff | TRACKED |
| [.agents/skills/github-actions-triage/SKILL.md](../../.agents/skills/github-actions-triage/SKILL.md) | Canonical engineering skill: github-actions-triage | TRACKED |
| [.agents/skills/hardware-power-thermal-analysis/SKILL.md](../../.agents/skills/hardware-power-thermal-analysis/SKILL.md) | Canonical engineering skill: hardware-power-thermal-analysis | TRACKED |
| [.agents/skills/peltier-watercooling-safety/SKILL.md](../../.agents/skills/peltier-watercooling-safety/SKILL.md) | Canonical engineering skill: peltier-watercooling-safety | TRACKED |
| [.agents/skills/repository-forensics/SKILL.md](../../.agents/skills/repository-forensics/SKILL.md) | Canonical engineering skill: repository-forensics | TRACKED |
| [.agents/skills/repository-hygiene/README.md](../../.agents/skills/repository-hygiene/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.agents/skills/repository-hygiene/SKILL.md](../../.agents/skills/repository-hygiene/SKILL.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.agents/skills/technical-research-and-datasheet-review/SKILL.md](../../.agents/skills/technical-research-and-datasheet-review/SKILL.md) | Canonical engineering skill: technical-research-and-datasheet-review | TRACKED |
| [.github/README.md](../../.github/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.github/skills/README.md](../../.github/skills/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.github/skills/code-review-and-verification/SKILL.md](../../.github/skills/code-review-and-verification/SKILL.md) | Byte-identical GitHub skill mirror: code-review-and-verification | TRACKED |
| [.github/skills/documentation-memory-governance/SKILL.md](../../.github/skills/documentation-memory-governance/SKILL.md) | Byte-identical GitHub skill mirror: documentation-memory-governance | TRACKED |
| [.github/skills/esp32-s3-firmware-engineering/SKILL.md](../../.github/skills/esp32-s3-firmware-engineering/SKILL.md) | Byte-identical GitHub skill mirror: esp32-s3-firmware-engineering | TRACKED |
| [.github/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md](../../.github/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md) | Byte-identical GitHub skill mirror: firmware-build-and-arduinoDroid-handoff | TRACKED |
| [.github/skills/github-actions-triage/SKILL.md](../../.github/skills/github-actions-triage/SKILL.md) | Byte-identical GitHub skill mirror: github-actions-triage | TRACKED |
| [.github/skills/hardware-power-thermal-analysis/SKILL.md](../../.github/skills/hardware-power-thermal-analysis/SKILL.md) | Byte-identical GitHub skill mirror: hardware-power-thermal-analysis | TRACKED |
| [.github/skills/peltier-watercooling-safety/SKILL.md](../../.github/skills/peltier-watercooling-safety/SKILL.md) | Byte-identical GitHub skill mirror: peltier-watercooling-safety | TRACKED |
| [.github/skills/repository-forensics/SKILL.md](../../.github/skills/repository-forensics/SKILL.md) | Byte-identical GitHub skill mirror: repository-forensics | TRACKED |
| [.github/skills/repository-hygiene/README.md](../../.github/skills/repository-hygiene/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.github/skills/repository-hygiene/SKILL.md](../../.github/skills/repository-hygiene/SKILL.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.github/skills/technical-research-and-datasheet-review/SKILL.md](../../.github/skills/technical-research-and-datasheet-review/SKILL.md) | Byte-identical GitHub skill mirror: technical-research-and-datasheet-review | TRACKED |
| [.github/workflows/README.md](../../.github/workflows/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [.github/workflows/app-code-validation.yml](../../.github/workflows/app-code-validation.yml) | Read-only hosted Flutter source validation for App pushes and pull requests | TRACKED |
| [.github/workflows/app-validation.yml](../../.github/workflows/app-validation.yml) | Pinned Flutter 3.50.1 Android analyze, test, debug APK, checksum and artifact workflow | TRACKED |
| [.github/workflows/code-full-bootstrap.yml](../../.github/workflows/code-full-bootstrap.yml) | Owner- and exact-SHA-guarded hosted Flutter SDK, Android runner and Pub bootstrap | TRACKED |
| [.github/workflows/documentation-validation.yml](../../.github/workflows/documentation-validation.yml) | Read-only documentation and inventory CI | TRACKED |
| [.gitignore](../../.gitignore) | Local secrets, generated output and build-file ignore policy | TRACKED |
| [AGENTS.md](../../AGENTS.md) | Agent startup and workspace entrypoint | TRACKED |
| [README.md](../../README.md) | Repository landing page and navigation | TRACKED |
| [app/.gitignore](../../app/.gitignore) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/.metadata](../../app/.metadata) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/README.md](../../app/README.md) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/analysis_options.yaml](../../app/analysis_options.yaml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/.gitignore](../../app/android/.gitignore) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/build.gradle.kts](../../app/android/app/build.gradle.kts) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/debug/AndroidManifest.xml](../../app/android/app/src/debug/AndroidManifest.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/AndroidManifest.xml](../../app/android/app/src/main/AndroidManifest.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/kotlin/com/horizon/logoss10ultra/MainActivity.kt](../../app/android/app/src/main/kotlin/com/horizon/logoss10ultra/MainActivity.kt) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/drawable-v21/launch_background.xml](../../app/android/app/src/main/res/drawable-v21/launch_background.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/drawable/launch_background.xml](../../app/android/app/src/main/res/drawable/launch_background.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/mipmap-hdpi/ic_launcher.png](../../app/android/app/src/main/res/mipmap-hdpi/ic_launcher.png) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/mipmap-mdpi/ic_launcher.png](../../app/android/app/src/main/res/mipmap-mdpi/ic_launcher.png) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/mipmap-xhdpi/ic_launcher.png](../../app/android/app/src/main/res/mipmap-xhdpi/ic_launcher.png) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png](../../app/android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png](../../app/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/values-night/styles.xml](../../app/android/app/src/main/res/values-night/styles.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/main/res/values/styles.xml](../../app/android/app/src/main/res/values/styles.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/app/src/profile/AndroidManifest.xml](../../app/android/app/src/profile/AndroidManifest.xml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/build.gradle.kts](../../app/android/build.gradle.kts) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/gradle.properties](../../app/android/gradle.properties) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/gradle/wrapper/gradle-wrapper.jar](../../app/android/gradle/wrapper/gradle-wrapper.jar) | Official Gradle 9.5.0 Wrapper bootstrap JAR | TRACKED |
| [app/android/gradle/wrapper/gradle-wrapper.properties](../../app/android/gradle/wrapper/gradle-wrapper.properties) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/android/gradlew](../../app/android/gradlew) | Official Gradle 9.5.0 POSIX Wrapper launch script | TRACKED |
| [app/android/gradlew.bat](../../app/android/gradlew.bat) | Official Gradle 9.5.0 Windows Wrapper launch script | TRACKED |
| [app/android/settings.gradle.kts](../../app/android/settings.gradle.kts) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/lib/main.dart](../../app/lib/main.dart) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/lib/screens/control_screen.dart](../../app/lib/screens/control_screen.dart) | Control dashboard, interlocks and simulated telemetry preview | TRACKED |
| [app/lib/screens/lighting_screen.dart](../../app/lib/screens/lighting_screen.dart) | Local RGB preset, brightness and effect controls | TRACKED |
| [app/lib/simulator/simulator_state.dart](../../app/lib/simulator/simulator_state.dart) | Immutable simulator state, typed events and pure reducer | TRACKED |
| [app/lib/theme/app_colors.dart](../../app/lib/theme/app_colors.dart) | Dark visual-system color tokens and restrained gold accent | TRACKED |
| [app/lib/widgets/glass_panel.dart](../../app/lib/widgets/glass_panel.dart) | Reusable translucent App panel component | TRACKED |
| [app/pubspec.lock](../../app/pubspec.lock) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/pubspec.yaml](../../app/pubspec.yaml) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [app/test/widget_test.dart](../../app/test/widget_test.dart) | Flutter Android project file generated by the pinned Code Full bootstrap | TRACKED |
| [archive/README.md](../../archive/README.md) | Immutable historical snapshot policy | TRACKED |
| [brain/README.md](../../brain/README.md) | LOGOS-local governance and brain navigation index | TRACKED |
| [brain/integration/PARENT_BRAIN.md](../../brain/integration/PARENT_BRAIN.md) | Pinned global Shared Brain, bug/tool registries and cross-project rules | TRACKED |
| [brain/integration/README.md](../../brain/integration/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/maps/README.md](../../brain/maps/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/maps/REPOSITORY_GUIDE.md](../../brain/maps/REPOSITORY_GUIDE.md) | How to navigate, copy and maintain the repository | TRACKED |
| [brain/maps/REPOSITORY_LAYOUT_PROFILE.md](../../brain/maps/REPOSITORY_LAYOUT_PROFILE.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/maps/REPOSITORY_LOAD_MANIFEST.md](../../brain/maps/REPOSITORY_LOAD_MANIFEST.md) | Recursive role-based source/document loading map for Diskusi, Code and App subchats | TRACKED |
| [brain/maps/REPOSITORY_UPGRADE_PLAN.md](../../brain/maps/REPOSITORY_UPGRADE_PLAN.md) | Exact tracked-file inventory and maintenance register | TRACKED |
| [brain/maps/SKILLS_INDEX.md](../../brain/maps/SKILLS_INDEX.md) | Canonical engineering skill catalogue | TRACKED |
| [brain/memory/CHANGELOG.md](../../brain/memory/CHANGELOG.md) | Dated repository history | TRACKED |
| [brain/memory/HANDOVER.md](../../brain/memory/HANDOVER.md) | Immediate owner action | TRACKED |
| [brain/memory/MEMORY_INDEX.md](../../brain/memory/MEMORY_INDEX.md) | Canonical document ownership index | TRACKED |
| [brain/memory/PROJECT_STATE.md](../../brain/memory/PROJECT_STATE.md) | Current-only project truth | TRACKED |
| [brain/memory/README.md](../../brain/memory/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/operations/00_WORK_STATUS.md](../../brain/operations/00_WORK_STATUS.md) | Shared current interaction status | TRACKED |
| [brain/operations/CHAT_TRANSFER.md](../../brain/operations/CHAT_TRANSFER.md) | Bounded shared checkpoint and task dispatch | TRACKED |
| [brain/operations/CHAT_TRANSFER_PROMPTS.md](../../brain/operations/CHAT_TRANSFER_PROMPTS.md) | Three copy-ready dedicated chat starters | TRACKED |
| [brain/operations/README.md](../../brain/operations/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/operations/SYNC_PROTOCOL.md](../../brain/operations/SYNC_PROTOCOL.md) | Canonical shared-path index and validation provenance guidance. | TRACKED |
| [brain/policy/CHAT_RULES.md](../../brain/policy/CHAT_RULES.md) | Compatibility pointer to master policy | TRACKED |
| [brain/policy/MASTER_POLICY.md](../../brain/policy/MASTER_POLICY.md) | Sole operating, authorization and safety policy | TRACKED |
| [brain/policy/OPERATING_MODEL.md](../../brain/policy/OPERATING_MODEL.md) | Child role permission and sequential task execution contract. | TRACKED |
| [brain/policy/README.md](../../brain/policy/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/README.md](../../brain/registries/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/bugs/README.md](../../brain/registries/bugs/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/decisions/README.md](../../brain/registries/decisions/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/discoveries/README.md](../../brain/registries/discoveries/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/projects/README.md](../../brain/registries/projects/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/standards/README.md](../../brain/registries/standards/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/templates/README.md](../../brain/registries/templates/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [brain/registries/tools/README.md](../../brain/registries/tools/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/README.md](../../docs/README.md) | Engineering document index | TRACKED |
| [docs/architecture/FIRMWARE_PLAN.md](../../docs/architecture/FIRMWARE_PLAN.md) | Firmware platform and architecture plan | TRACKED |
| [docs/architecture/FIRMWARE_TECHNICAL_REFERENCE.md](../../docs/architecture/FIRMWARE_TECHNICAL_REFERENCE.md) | Canonical firmware architecture and build contract | TRACKED |
| [docs/architecture/POWER_THERMAL_DESIGN.md](../../docs/architecture/POWER_THERMAL_DESIGN.md) | Electrical budget, Peltier and heat rejection | TRACKED |
| [docs/architecture/README.md](../../docs/architecture/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/architecture/REPOSITORY_ARCHITECTURE_STANDARD.md](../../docs/architecture/REPOSITORY_ARCHITECTURE_STANDARD.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/architecture/SYSTEM_ARCHITECTURE.md](../../docs/architecture/SYSTEM_ARCHITECTURE.md) | System decomposition and interfaces | TRACKED |
| [docs/decisions/ADR-0001-controller-platform.md](../../docs/decisions/ADR-0001-controller-platform.md) | Initial controller decision record | TRACKED |
| [docs/decisions/README.md](../../docs/decisions/README.md) | ADR lifecycle and governance | TRACKED |
| [docs/design/README.md](../../docs/design/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/engineering/README.md](../../docs/engineering/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/glossary/ENGINEERING_GLOSSARY.md](../../docs/glossary/ENGINEERING_GLOSSARY.md) | Project engineering terminology | TRACKED |
| [docs/glossary/README.md](../../docs/glossary/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/interfaces/README.md](../../docs/interfaces/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/legal/README.md](../../docs/legal/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/product/APP_SPECIFICATION.md](../../docs/product/APP_SPECIFICATION.md) | Canonical Flutter Android UI, simulation, language, theme, dependency and SDK specification | TRACKED |
| [docs/product/PROJECT_CHARTER.md](../../docs/product/PROJECT_CHARTER.md) | Project purpose, boundaries and success criteria | TRACKED |
| [docs/product/README.md](../../docs/product/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/records/README.md](../../docs/records/README.md) | Measurement and validation evidence record policy | TRACKED |
| [docs/requirements/HARDWARE_BASELINE.md](../../docs/requirements/HARDWARE_BASELINE.md) | Controller identity and hardware evidence | TRACKED |
| [docs/requirements/README.md](../../docs/requirements/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/requirements/REQUIREMENTS_TRACEABILITY.md](../../docs/requirements/REQUIREMENTS_TRACEABILITY.md) | Requirement-to-design-to-test traceability | TRACKED |
| [docs/requirements/SYSTEM_REQUIREMENTS.md](../../docs/requirements/SYSTEM_REQUIREMENTS.md) | Traceable system requirements | TRACKED |
| [docs/research/README.md](../../docs/research/README.md) | Research record policy | TRACKED |
| [docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md](../../docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md) | Source-inspected TFT touch, open AP/OTA and cooperative firmware review | TRACKED |
| [docs/safety/README.md](../../docs/safety/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/safety/SAFETY_AND_RISK_REGISTER.md](../../docs/safety/SAFETY_AND_RISK_REGISTER.md) | Hazards, mitigations and safety design constraints | TRACKED |
| [docs/templates/ADR_TEMPLATE.md](../../docs/templates/ADR_TEMPLATE.md) | Copy-ready architecture decision record | TRACKED |
| [docs/templates/BUILD_APP_TASK_TEMPLATE.md](../../docs/templates/BUILD_APP_TASK_TEMPLATE.md) | Copy-ready application build task | TRACKED |
| [docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md](../../docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md) | Copy-ready source implementation work package | TRACKED |
| [docs/templates/HARDWARE_COMPONENT_TEMPLATE.md](../../docs/templates/HARDWARE_COMPONENT_TEMPLATE.md) | Copy-ready hardware component record | TRACKED |
| [docs/templates/README.md](../../docs/templates/README.md) | Reusable document template index | TRACKED |
| [docs/templates/RELEASE_MANIFEST_TEMPLATE.md](../../docs/templates/RELEASE_MANIFEST_TEMPLATE.md) | Firmware binary provenance template | TRACKED |
| [docs/templates/REQUIREMENT_TEMPLATE.md](../../docs/templates/REQUIREMENT_TEMPLATE.md) | Copy-ready requirement definition | TRACKED |
| [docs/templates/RESEARCH_NOTE_TEMPLATE.md](../../docs/templates/RESEARCH_NOTE_TEMPLATE.md) | Copy-ready technical research note | TRACKED |
| [docs/templates/TEST_RECORD_TEMPLATE.md](../../docs/templates/TEST_RECORD_TEMPLATE.md) | Copy-ready verification and bench record | TRACKED |
| [docs/validation/APP_BUILD_PROCEDURE.md](../../docs/validation/APP_BUILD_PROCEDURE.md) | Conditional companion-app build procedure | TRACKED |
| [docs/validation/README.md](../../docs/validation/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [docs/validation/VALIDATION_PLAN.md](../../docs/validation/VALIDATION_PLAN.md) | Verification stages and acceptance gates | TRACKED |
| [evidence/README.md](../../evidence/README.md) | Evidence classification, retention and domain navigation | TRACKED |
| [evidence/app/APP_BUILD_REPORT.md](../../evidence/app/APP_BUILD_REPORT.md) | Append-only application build evidence ledger | TRACKED |
| [evidence/app/README.md](../../evidence/app/README.md) | Canonical shared-path index and validation provenance guidance. | TRACKED |
| [evidence/firmware/README.md](../../evidence/firmware/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [evidence/hardware/README.md](../../evidence/hardware/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [evidence/repository/README.md](../../evidence/repository/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [firmware/ARDUINODROID_FLASH_HANDOFF.md](../../firmware/ARDUINODROID_FLASH_HANDOFF.md) | Owner-operated firmware artifact handoff | TRACKED |
| [firmware/README.md](../../firmware/README.md) | Firmware source workspace entrypoint | TRACKED |
| [firmware/sketches/README.md](../../firmware/sketches/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/README.md](../../hardware/README.md) | Hardware evidence workspace index | TRACKED |
| [hardware/WIRING_FINAL_BASELINE.md](../../hardware/WIRING_FINAL_BASELINE.md) | Consolidated owner-selected final logical wiring baseline and physical-verification gates | TRACKED |
| [hardware/components/COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md) | Exact component, rating and datasheet register | TRACKED |
| [hardware/components/README.md](../../hardware/components/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/datasheets/README.md](../../hardware/datasheets/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/hydraulic/README.md](../../hardware/hydraulic/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/interfaces/README.md](../../hardware/interfaces/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/pinout/PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md) | GPIO and peripheral allocation register | TRACKED |
| [hardware/pinout/DUAL_SPI_HYBRID_WIRING.md](../../hardware/pinout/DUAL_SPI_HYBRID_WIRING.md) | Provisional owner-selected dual-SPI TFT, touch and built-in SD wiring design | TRACKED |
| [hardware/pinout/README.md](../../hardware/pinout/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/power/POWER_TREE.md](../../hardware/power/POWER_TREE.md) | Source-to-load distribution design record | TRACKED |
| [hardware/power/README.md](../../hardware/power/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [hardware/thermal/README.md](../../hardware/thermal/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [scripts/README.md](../../scripts/README.md) | Maintainer script index and test invocation | TRACKED |
| [scripts/check_markdown_links.py](../../scripts/check_markdown_links.py) | Local Markdown link and heading checker | TRACKED |
| [scripts/check_repository_inventory.py](../../scripts/check_repository_inventory.py) | Tracked-file inventory consistency checker | TRACKED |
| [scripts/check_repository_layout.py](../../scripts/check_repository_layout.py) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [scripts/check_task_slots.py](../../scripts/check_task_slots.py) | Fail-closed validator for active Code/App slots, task packets, consumer names and single-message starter detection | TRACKED |
| [tests/README.md](../../tests/README.md) | Automated test placement and evidence rules | TRACKED |
| [tests/app/README.md](../../tests/app/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [tests/firmware/README.md](../../tests/firmware/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [tests/integration/README.md](../../tests/integration/README.md) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [tests/repository/README.md](../../tests/repository/README.md) | Repository checker unit-test placement and execution rules | TRACKED |
| [tests/repository/test_app_workflows.py](../../tests/repository/test_app_workflows.py) | Regression tests for Flutter source and debug-build workflow safety contracts | TRACKED |
| [tests/repository/test_brain_master_prompt_adoption.py](../../tests/repository/test_brain_master_prompt_adoption.py) | Regression tests for Parent Brain Master Prompt Standard adoption and the three role-specific conversation starters | TRACKED |
| [tests/repository/test_check_markdown_links.py](../../tests/repository/test_check_markdown_links.py) | Unit tests for Markdown link checker | TRACKED |
| [tests/repository/test_check_repository_inventory.py](../../tests/repository/test_check_repository_inventory.py) | Unit tests for inventory checker | TRACKED |
| [tests/repository/test_check_repository_layout.py](../../tests/repository/test_check_repository_layout.py) | Shared layout index or validation support added for the three-repository alignment; project source retained in its owner. | TRACKED |
| [tests/repository/test_check_task_slots.py](../../tests/repository/test_check_task_slots.py) | Unit tests for missing/mismatched task headers, states, IDs, aliases and starter prompts | TRACKED |
| [AI_AGENT_MASTER_PROMPT.md](../operations/AI_AGENT_MASTER_PROMPT.md) | Repository-scoped Logos S10 Agent prompt with internal local modes and protected hardware/Firmware scope. | TRACKED |
| [AI_AGENT_SESSION_STATE.md](../operations/AI_AGENT_SESSION_STATE.md) | Independent Logos S10 Agent session state and owner-message counter. | TRACKED |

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
| Companion application | FLUTTER SOURCE PRESENT / SOURCE BASELINE VALIDATED; REGRESSION COVERAGE PACKAGE READY FOR CODE FULL; APK NOT BUILT | Code Full completes LOGOS-APP-REGRESSION-001, closes at an exact source SHA and passes Source Validation; Code Full then issues the dependent read-only Build App task |
| Physical validation | NOT STARTED | Owner-approved safe test procedures and actual measurements recorded |

No future roadmap row is standing authorization. Every implementation and build still requires a task selected in the active checkpoint.


## Shared Brain adoption

- `brain/integration/PARENT_BRAIN.md` pins the adopted global Brain revision and links global standards, bug and tool/plugin registries.
- `brain/operations/CHAT_TRANSFER_PROMPTS.md` contains three one-message starters for Diskusi!, Eksekusi Code Full! and Eksekusi Build App!; each loads current role-specific files through `brain/maps/REPOSITORY_LOAD_MANIFEST.md`.
- `brain/operations/CHAT_TRANSFER.md` contains independent `CODE_WORK_PACKAGE` and `BUILD_APP_TASK` slots. Code Full consumes only READY_FOR_EXECUTION_COMMAND; Build App consumes only READY_FOR_BUILD_COMMAND for a new dispatch and continues only its original IN_PROGRESS conversation. Legacy Kotlin/Compose source and root Gradle files are retired by the Flutter migration.
- LOGOS-specific engineering skills and safety contracts remain local. JE generic workflow patterns are mapped in `SKILLS_INDEX.md`.
