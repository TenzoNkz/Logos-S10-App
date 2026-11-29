# Logos S10 — Repository Guide

This guide explains where project information belongs and how LOGOS consumes the Tenzo Shared Brain. BRAIN_MEMORY.md pins the global Brain; MASTER_PROMPT.md remains the local permission and safety authority.

## 1. Quick navigation

| Need | Open |
|---|---|
| Current interaction and workspace | 00_WORK_STATUS.md |
| Current verified project facts and unknowns | PROJECT_STATE.md |
| Continue in the correct permanent role | CHAT_TRANSFER_PROMPTS.md |
| Current bounded task/checkpoint | Active section in CHAT_TRANSFER.md |
| Permission, safety and operating rules | [MASTER_PROMPT.md](MASTER_PROMPT.md) |
| Global reusable rules, bug/tool registry | [BRAIN_MEMORY.md](BRAIN_MEMORY.md) |
| Immediate next owner action | HANDOVER.md |
| Canonical memory ownership | MEMORY_INDEX.md |
| Repository inventory and maturity | REPOSITORY_UPGRADE_PLAN.md |
| Repeatable engineering workflows | SKILLS_INDEX.md and .agents/skills/ |
| Owner-approved engineering decision | docs/decisions/ |
| Source-backed research | docs/research/ |
| Measurements and validation evidence | docs/records/ |
| Component identity and datasheets | hardware/COMPONENT_REGISTER.md |
| Power distribution | hardware/POWER_TREE.md |
| GPIO/peripheral decisions | hardware/PINOUT_REGISTER.md |
| Firmware source and manual flash handoff | firmware/ |

## 2. Two-mode operating sequence — one conversation

| Step | Mode / owner | Responsibility |
|---|---|---|
| 1 | Diskusi! | Research, requirements, architecture, hardware/safety review, bug/tool evaluation and owner decisions. |
| 2 | Diskusi! | Maintain all files outside App source and Firmware source; prepare one complete bounded execution task. |
| 3 | Owner | Send `Eksekusi!` in this same conversation only after the active checkpoint contains one unique `READY_FOR_EXECUTION` task. |
| 4 | Eksekusi! | Implement exactly the authorized task, including source, build, QC or tooling only when the allowlist includes it. |
| 5 | Eksekusi! | Record exact evidence, update local/global memory, close the task and stop. |

There is one continuing conversation with two modes. Private transcripts are not shared; Brain-Memory and the local LOGOS repository are the durable memory. Always reload live main and the pinned Brain revision. A prompt or prior answer never overrides the current checkpoint or project safety authority.

## 3. Copy-ready documents

| Template | Use |
|---|---|
| [Code Work Package](docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md) | Bound one source implementation task |
| [Execution Build/Release Scope](docs/templates/BUILD_APP_TASK_TEMPLATE.md) | Legacy template retained for historical reference; use it as a task section within the unified Eksekusi work package |
| [Architecture Decision Record](docs/templates/ADR_TEMPLATE.md) | Preserve an approved technical decision and its rationale |
| [Hardware Component Record](docs/templates/HARDWARE_COMPONENT_TEMPLATE.md) | Record exact part identity, ratings and datasheet evidence |
| [Requirement](docs/templates/REQUIREMENT_TEMPLATE.md) | Define a testable requirement |
| [Research Note](docs/templates/RESEARCH_NOTE_TEMPLATE.md) | Record source-backed technical research |
| [Test Record](docs/templates/TEST_RECORD_TEMPLATE.md) | Record reproducible static, electrical or thermal validation |

Copy the full template and replace every placeholder. A template never grants authorization. Use the single starter in CHAT_TRANSFER_PROMPTS.md to initialize the continuing LOGOS conversation. Switch modes later with Diskusi! or Eksekusi!; Eksekusi consumes only one READY_FOR_EXECUTION task.

## 4. Document ownership and source of truth

| Document | Owns |
|---|---|
| MASTER_PROMPT.md | Workspace permissions, safety invariants and operating policy |
| 00_WORK_STATUS.md | Latest session/workspace/external-operation marker |
| CHAT_TRANSFER.md | One bounded active checkpoint with a single unified EXECUTION_TASK slot |
| PROJECT_STATE.md | Concise current verified LOGOS truth and unresolved questions |
| HANDOVER.md | Immediate next owner action |
| MEMORY_INDEX.md | Canonical document ownership and navigation |
| Subject documents | Detailed requirements, decisions, architecture, hardware, firmware, risks and validation contracts |
| CHANGELOG.md | Dated notable changes and project chronology |
| APP_BUILD_REPORT.md | Append-only evidence of actual companion-app build attempts/releases |
| REPOSITORY_UPGRADE_PLAN.md | Exact tracked-file inventory, retention and repository maturity |

Save a fact in its canonical owner document, then update only affected summaries/checkpoints. Do not create competing sources of truth or paste raw chat transcripts into project memory.

## 5. JE X FYZ — primary reusable reference

| Reference area | LOGOS adaptation | Exclusion |
|---|---|---|
| Work-status table and lifecycle | Use structured fields and separate session, work and external-operation states | Do not copy JE's project-specific status values without need |
| Repository-first shared memory | Keep one canonical owner per fact and a compact active checkpoint | No private transcript is treated as shared memory |
| Bounded task handoff | Use complete WP/task packets with paths, invariants, acceptance and evidence | A reference pattern never authorizes LOGOS execution |
| Risk-adaptive review | Apply deeper analysis to power, thermal, hardware, firmware, sensor and physical-safety risks | Do not import JE App/BLE/OTA contracts |
| Fail-closed quality gates | Block dependent work when identity, authorization or evidence is missing | No guessed controller pins, power ratings or Peltier specs |
| File inventory and maturity | Keep the complete LOGOS tracked inventory and explicit phase exit criteria | Do not clone JE's unrelated app/source files |
| Per-file review and disposition | Record actual content review, keep/change/protect decision, acceptance evidence and read-back in the existing upgrade register | A path inventory alone is not a content audit |
| Minimal-correct / anti-slop | Apply evidence-first, YAGNI and no-fabrication checks to every deliverable | Do not import JE product-specific tools, dependencies or design rules |

Reference precedence: owner-approved LOGOS decisions and this repository's MASTER_PROMPT and subject requirements remain authoritative. JE X FYZ is the primary example for reusable repository and process quality, not a LOGOS engineering specification.

## 6. Evidence language

| Label | Meaning |
|---|---|
| OWNER-REPORTED | Stated by the owner; not independently inspected |
| DATASHEET-VERIFIED | Supported by the exact manufacturer document for the exact part/revision |
| SOURCE-INSPECTED | Observed in the current live source; runtime behavior is not implied |
| STATIC-CHECKED | A named static check actually ran |
| BUILD-VERIFIED | An exact build completed for a stated source identity |
| CI-VERIFIED | A named CI workflow passed on the exact commit |
| BENCH-VERIFIED | Physical measurements were recorded under stated test conditions |
| HYPOTHESIS | Engineering proposal or inference not yet verified |
| NOT-VERIFIED / NOT-RUN | Evidence is absent or the check was not performed |

A proposal is not an approval. A build is not a flash. Source-level tests are not hardware tests. A successful compile does not prove electrical or thermal safety.

## 7. Repository change and maintenance

1. Identify the canonical document owner before creating or changing a file.
2. Prefer adapting an existing LOGOS file over adding a duplicate.
3. Use the live JE X FYZ repository as the primary reusable process reference when an established pattern is needed; inspect current files rather than relying on recollection.
4. Never bulk-copy JE source, product contracts, workflows, dependencies, board definitions or hardware assumptions into LOGOS.
5. When adding/removing a tracked file, update REPOSITORY_UPGRADE_PLAN.md and the relevant README/MEMORY_INDEX.
6. Re-fetch main and target blob SHAs before every write; serialize shared writes and preserve history.
7. Re-read changed files and verify commit SHA, branch HEAD and full recursive tree before claiming persistence.
8. Keep .agents/skills and .github/skills copies byte-identical.
9. Run only checks permitted by the active workspace; do not label an unrun check as passed.
10. For a repository-wide content audit, track each file's actual disposition and closure evidence in REPOSITORY_UPGRADE_PLAN.md; do not infer review status from inventory presence.

## 8. Documentation presentation standard

| Content type | Preferred format |
|---|---|
| Work/session status | Compact field/value table with a clear terminal state |
| Checkpoint and task dispatch | One bounded active section and one unified EXECUTION_TASK slot |
| Decisions and alternatives | Decision summary table plus concise rationale and consequences |
| Requirements and acceptance | Stable IDs and requirement-to-verification matrix |
| Risks and safety | Risk table with hazard, cause, effect, mitigation, evidence and residual state |
| Copy-ready prompts/commands | One complete starter block for the single continuing conversation |
| Handover | One immediate next action followed by only the inputs that unblock it |

Use clear headings, concise technical English and consistent identifiers. Prefer tables for structured facts, and blockquotes sparingly for important blockers or owner decisions. Avoid decorative formatting that obscures status or evidence.

## 9. Engineering conventions

- Use uppercase underscore names for established root operational records and descriptive uppercase file names for technical contracts/templates.
- Use ADR-NNNN-title.md for numbered architecture decisions and stable IDs such as SYS-001 and RISK-001.
- Use SI units, state measurement conditions and distinguish nominal, continuous, peak and derated ratings.
- Keep current-state documents concise; append durable evidence to the correct ledger instead of rewriting history.
- Treat every hardware part as unidentified until exact marking, part number and applicable datasheet are verified.

## 6. Interaction lifecycle and one-task execution

Every project message is a new interaction in the same continuing conversation. Only two modes exist:
- `Diskusi!` — research, decisions, memory and permitted non-App/non-Firmware repository changes.
- `Eksekusi!` — execute exactly one complete task marked `READY_FOR_EXECUTION` in the active checkpoint.

At the start of every project interaction, read `00_WORK_STATUS.md`, the active checkpoint, `BRAIN_MEMORY.md`, the pinned Brain policy and the local `MASTER_PROMPT.md`. Then read `MEMORY_INDEX.md`, `PROJECT_STATE.md`, `HANDOVER.md` and the smallest relevant skills/subject references. Verify live LOGOS main HEAD and the Brain main revision before making decisions dependent on repository state.

The active section in `CHAT_TRANSFER.md` is the sole task authority. It has one unified `EXECUTION_TASK` slot for App source, Firmware source, tests, build/QC, documentation, tooling or configuration. A task must include exact target repository, base/source SHA rule, allowlisted paths, exclusions, owner decisions, dependencies, safety invariants, acceptance criteria, required evidence and stop conditions. If there is no unique complete `READY_FOR_EXECUTION` task, Eksekusi! must stop before implementation or side effects.

Build, packaging, QC and release are task phases within the same execution task, not separate workspaces. Firmware flashing, serial/device access, physical hardware operation, energizing loads, production changes, signing and publishing require separate explicit authorization and safety gates. A generic Eksekusi! command does not imply permission for those operations.

Keep session state, work-item state and external-operation state separate. Refresh `00_WORK_STATUS.md` after meaningful milestones, writes, validation outcomes, failures, blockers and external-operation transitions. Before final response, update the local/global canonical memory, read back changed files and close the interaction truthfully.

## 7. Change, recovery and evidence closeout

Before each repository write, re-fetch live `main` HEAD and exact target blob SHA; reconcile concurrent commits and serialize writes. Inspect the complete diff, preserve history and read back changed files, final commit and recursive tree.

Before relying on CI, inspect the workflow's actual triggers, path filters and steps. Verify terminal run/job results on the exact resulting commit SHA. Record absent triggers, unavailable tools or unrun checks as `NOT RUN` or `BLOCKED`; never claim PASS without evidence. Documentation validation does not establish App build, Firmware compilation or physical safety.

Recovery occurs inside the currently selected Diskusi! or Eksekusi! mode. It may resume only an already authorized operation verified as unfinished; it cannot create a new task, revive a completed task or widen scope.

The owner performs firmware flashing manually using ArduinoDroid. No workspace flashes, controls a device, writes GPIO, energizes Peltier/pump/fan or performs physical testing.



For every repository write, re-fetch current `main` HEAD and the exact target blob SHA, reconcile concurrent commits, serialize writes and inspect the full diff. Normal Code WP changes are made directly to `main`; never force-push or rewrite history. Read back changed files, commit SHA and recursive tree.

Before relying on CI, inspect its workflow triggers/path filters and steps. Verify the terminal run/job result against the exact resulting commit SHA. Record missing triggers, unavailable tools or unrun checks as `NOT RUN` / `BLOCKED`, never as PASS. Documentation CI does not establish app/firmware build or physical safety.

`Chat Stuck!` is a same-workspace recovery command, not a fourth workspace or new authorization. Inspect existing run/build/job/log state first and never repeat commits or other side effects blindly. If the last task is already complete or authorization cannot be recovered, stop safely.

The owner performs firmware flashing manually using ArduinoDroid. No workspace flashes, controls a device, writes GPIO, energizes Peltier/pump/fan or performs physical testing.
