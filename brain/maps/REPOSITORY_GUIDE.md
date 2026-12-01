# Logos S10 — Repository Guide

This guide explains where project information belongs and how LOGOS consumes the Tenzo Shared Brain. `brain/integration/PARENT_BRAIN.md` pins the global Brain; `brain/policy/MASTER_POLICY.md` remains the local permission and safety authority.

## 1. Quick navigation

| Need | Open |
|---|---|
| Current interaction and workspace | `brain/operations/00_WORK_STATUS.md` |
| Current verified project facts and unknowns | `brain/memory/PROJECT_STATE.md` |
| Continue in the correct permanent subchat | `brain/operations/CHAT_TRANSFER_PROMPTS.md` |
| Current bounded checkpoint and separate task slots | Active section in `brain/operations/CHAT_TRANSFER.md` |
| Permission, safety and operating rules | `brain/policy/MASTER_POLICY.md` |
| Global reusable rules, bug/tool registry | `brain/integration/PARENT_BRAIN.md` |
| Immediate next owner action | `brain/memory/HANDOVER.md` |
| Canonical memory ownership | `brain/memory/MEMORY_INDEX.md` |
| Repository inventory and maturity | `brain/maps/REPOSITORY_UPGRADE_PLAN.md` |
| Repeatable engineering workflows | `brain/maps/SKILLS_INDEX.md` and `.agents/skills/` |
| Owner-approved engineering decision | `docs/decisions/` |
| Source-backed research | `docs/research/` |
| Measurements and validation evidence | `docs/records/` |
| Component identity and datasheets | `hardware/COMPONENT_REGISTER.md` |
| Power distribution | `hardware/POWER_TREE.md` |
| GPIO/peripheral decisions | `hardware/PINOUT_REGISTER.md` |
| Firmware source and manual flash handoff | `firmware/` |

## 2. Three independent subchats

LOGOS uses three distinct conversations. Create one subchat per workspace and paste only its complete matching starter from `brain/operations/CHAT_TRANSFER_PROMPTS.md`. Eksekusi Code Full! and Eksekusi Build App! require one complete message with no extra command/task message. Diskusi! alone accepts additional owner context/instructions. Do not switch workspaces inside one conversation.

| Subchat | Sole task authority | Responsibility and boundary |
|---|---|---|
| `Diskusi!` | Prepares/reviews both local lanes | Requirements, research, architecture, electrical/power/thermal/hydraulic analysis, safety, decisions and task preparation. May directly maintain documentation, memory, indexes, prompts, scripts, non-App/non-Firmware tooling, configuration and CI workflows. Must not edit Flutter App or ESP32-S3 Firmware implementation source. |
| `Eksekusi Code Full!` | `CODE_WORK_PACKAGE` | Full ESP32-S3 Firmware, Firmware tests/contracts and explicitly allowlisted repository Code, scripts and engineering tooling. Must not modify Flutter App source/tests/build/QC. |
| `Eksekusi Build App!` | `BUILD_APP_TASK` | Complete Flutter Android App source/tests, Android runner/configuration, Flutter dependencies, App CI, debug APK build/QC and artifact/report. Must not modify Firmware source/contracts. |

Each active slot may contain at most one READY task. Code Full requires READY_FOR_EXECUTION_COMMAND in CODE_WORK_PACKAGE; Build App requires READY_FOR_BUILD_COMMAND in BUILD_APP_TASK. IN_PROGRESS belongs only to its original executor chat. Cross-lane work must be split into linked packages with disjoint paths/dependencies. Legacy APP_EXECUTION_TASK and CODE_EXECUTION_TASK are retired.

Brain-Memory is the Parent Repository and uses its own one-chat/two-mode model (`Diskusi!` and `Eksekusi!`). That Parent-only topology does not apply to LOGOS. A Parent checkpoint may authorize exact enumerated cross-repository paths, but does not absorb LOGOS-local App/Firmware implementation into the Parent chat or replace local product/safety evidence.

## 3. Copy-ready documents and templates

| Template / starter | Use |
|---|---|
| `brain/operations/CHAT_TRANSFER_PROMPTS.md` | Three complete starters. Paste each matching block into its own dedicated LOGOS subchat. |
| `docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md` | Scope one Flutter App, Firmware or repository-Code implementation task for `CODE_WORK_PACKAGE` (READY_FOR_EXECUTION_COMMAND). |
| `docs/templates/BUILD_APP_TASK_TEMPLATE.md` | Template for the active Flutter Android implementation/build/QC package in BUILD_APP_TASK. |
| `docs/templates/ADR_TEMPLATE.md` | Preserve an owner-approved architecture decision and its rationale. |
| `docs/templates/HARDWARE_COMPONENT_TEMPLATE.md` | Record exact part identity, ratings and datasheet evidence. |
| `docs/templates/REQUIREMENT_TEMPLATE.md` | Define a testable system requirement. |
| `docs/templates/RESEARCH_NOTE_TEMPLATE.md` | Record source-backed technical research. |
| `docs/templates/TEST_RECORD_TEMPLATE.md` | Record reproducible static, electrical or thermal validation. |

Copy the full applicable template and replace every placeholder. A template never grants authorization. The active checkpoint in `brain/operations/CHAT_TRANSFER.md` is the sole local task authority; DRAFT/WAITING_OWNER is not execution permission.

## 4. Document ownership and source of truth

| Document | Owns |
|---|---|
| `brain/policy/MASTER_POLICY.md` | Workspace permissions, lane boundaries, safety invariants and interaction lifecycle |
| `brain/operations/00_WORK_STATUS.md` | Latest event-driven session/workspace/external-operation snapshot |
| `brain/operations/CHAT_TRANSFER.md` | One bounded active checkpoint with independent CODE_WORK_PACKAGE and BUILD_APP_TASK slots |
| `brain/operations/CHAT_TRANSFER_PROMPTS.md` | Three role-specific starters for the three separate LOGOS subchats |
| `brain/memory/PROJECT_STATE.md` | Concise current verified LOGOS truth and unresolved questions |
| `brain/memory/HANDOVER.md` | Immediate next owner action |
| `brain/memory/MEMORY_INDEX.md` | Canonical document ownership and navigation |
| Subject documents | Detailed requirements, decisions, architecture, hardware, firmware, risks and validation contracts |
| `brain/memory/CHANGELOG.md` | Dated notable changes and project chronology |
| `evidence/app/APP_BUILD_REPORT.md` | Append-only evidence of Flutter formatting/analyze/tests, Android debug APK builds, artifacts and authorized releases |
| `brain/maps/REPOSITORY_UPGRADE_PLAN.md` | Exact tracked-file inventory, retention and repository maturity |

Save a fact in its canonical owner document, then update only affected summaries/checkpoints. Do not create competing sources of truth or paste raw chat transcripts into project memory.

## 5. JE X FYZ — primary reusable process reference

| Reference area | LOGOS adaptation | Exclusion |
|---|---|---|
| Work-status lifecycle | Separate session, work-item, workspace and external-operation states | Do not copy JE project-specific status values without need |
| Repository-first shared memory | Keep one canonical owner per fact and a compact active checkpoint | Private transcripts are not shared memory |
| Bounded task handoff | Complete Code/App packages with exact paths, invariants, acceptance and evidence | A reference pattern never authorizes LOGOS execution |
| Risk-adaptive review | Apply deeper analysis to power, thermal, hardware, firmware, sensors and physical-safety risks | Do not import JE App/BLE/OTA contracts |
| Fail-closed quality gates | Block dependent work when identity, authorization or evidence is missing | No guessed controller pins, power ratings or Peltier specifications |
| File inventory and maturity | Keep the complete LOGOS tracked inventory and explicit phase exit criteria | Do not clone unrelated JE source files |
| Per-file review and disposition | Record actual content review, keep/change/protect decision, acceptance and read-back in the existing upgrade register | Path inventory alone is not a content audit |
| Minimal-correct / anti-slop | Apply evidence-first, YAGNI and no-fabrication checks | Do not import JE product-specific tools, dependencies or design rules |

Owner-approved LOGOS decisions and this repository's `brain/policy/MASTER_POLICY.md` and subject requirements remain authoritative for product facts and safety. JE X FYZ is a process-quality reference, not a LOGOS engineering specification.

## 6. Evidence language

| Label | Meaning |
|---|---|
| OWNER-REPORTED | Stated by the owner; not independently inspected |
| OWNER-SELECTED | Owner selected the item; exact identity or suitability may remain unverified |
| DATASHEET-VERIFIED | Supported by the exact manufacturer document for the exact part/revision |
| SOURCE-INSPECTED | Observed in the current live source; runtime behavior is not implied |
| STATIC-CHECKED | A named static check actually ran |
| TEST-VERIFIED | A named test actually ran against an identified source revision |
| BUILD-VERIFIED | An exact build completed for a stated source/toolchain |
| CI-VERIFIED | A named CI workflow passed on the exact commit SHA |
| BENCH-VERIFIED | Physical measurements were recorded under stated test conditions |
| HYPOTHESIS | Engineering proposal or inference not yet verified |
| NOT-VERIFIED / NOT-RUN | Evidence is absent or the check was not performed |

A proposal is not an approval. A build is not a flash. Source-level tests are not hardware tests. A successful documentation workflow does not establish App/Firmware compilation or physical safety.

## 7. Repository change and maintenance

1. Identify the canonical document owner before creating or changing a file.
2. Prefer adapting an existing LOGOS file over adding a duplicate.
3. Inspect live JE X FYZ files when an established reusable process pattern is needed; do not rely on recollection.
4. Never bulk-copy JE source, product contracts, frameworks, workflows, dependencies, board definitions or hardware assumptions into LOGOS.
5. When adding/removing a tracked file, update `brain/maps/REPOSITORY_UPGRADE_PLAN.md` and the relevant README/`brain/memory/MEMORY_INDEX.md`.
6. Re-fetch live `main` and target blob SHAs immediately before each write; reconcile concurrent commits and serialize writes.
7. Inspect the complete diff, run required exact-scope checks, read back changed files and verify the resulting commit.
8. Keep `.agents/skills` and `.github/skills` copies byte-identical.
9. Run only checks permitted by the active workspace; do not label an unrun check as passed.
10. For a repository-wide content audit, track each file's actual disposition and closure evidence in `brain/maps/REPOSITORY_UPGRADE_PLAN.md`; do not infer review status from inventory presence.

Before relying on CI, inspect the workflow's actual triggers, path filters, permissions and steps. Verify the terminal result against the exact commit SHA. Record absent triggers, unavailable tools or unrun checks as `NOT RUN` or `BLOCKED`; never claim PASS without evidence. Documentation validation does not establish App build, Firmware compilation or physical safety.

## 8. Engineering conventions and safety boundaries

- Use uppercase underscore names for established root operational records and descriptive uppercase file names for technical contracts/templates.
- Use ADR-NNNN-title.md for numbered architecture decision records and stable IDs such as SYS-001 and RISK-001.
- Use SI units; state measurement conditions and distinguish nominal, continuous, peak, derated and measured ratings.
- Keep current-state documents concise; append durable evidence to the correct ledger instead of rewriting history.
- Treat every hardware part as unidentified until exact marking, part number and applicable datasheet are verified.
- No subchat may flash or upload firmware, operate ArduinoDroid, access serial/devices, actuate GPIO, energize Peltier/pump/fan loads or perform physical testing without separate explicit owner authorization and safety gates.
- Signing, release publication, production changes and hardware integration require their own explicit task authorization.
