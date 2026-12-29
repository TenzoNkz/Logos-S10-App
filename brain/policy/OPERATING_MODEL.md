# LOGOS S10 Child Operating Model

## DEC-BRAIN-027 — Parent Master Prompt standard

Canonical source: `brain/operations/MASTER_PROMPT_STANDARD.md` (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md). Before substantive work, each of the three Child roles internally compiles the ordinary owner request plus its active task into a role-aware Master Prompt. Preserve intent and the local SIM-only/product/safety boundary; identify exact paths/operations, acceptance, recovery and evidence. This does not switch the active lane, create READY authorization, expand task slots or infer hardware permission.

LOGOS uses three separate conversations with the Parent-approved role boundaries.

| Role | Repository permission | Required sequence |
|---|---|---|
| Diskusi! | Non-App repository code only; exact paths not owned by active Code Full/Build App; Firmware source only when local task/safety rules permit | Research, decide, maintain non-App tooling/docs and prepare CODE_WORK_PACKAGE |
| Eksekusi Code Full! | Full repository read/write for the approved task | Implement, test and close at exact SHA; then issue BUILD_APP_TASK |
| Eksekusi Build App! | Task-scoped App/build writes | Execute formatter/checks/tests/build/QC/artifact verification; minimum failure-led repairs only within exact task WRITE_OBJECTIVE/WRITE_SCOPE |

Build App may commit only minimum evidence-led repairs required by an observed failing step and the active task's exact WRITE_OBJECTIVE/WRITE_SCOPE. The workflow verifies every changed path and operation, the task-specific commit marker, retry evidence and declared cycle cap. WRITE_SCOPE=NONE is run-only with zero repair cycles; no static folder-level repair allowlist applies.

Task sequence: Diskusi → CODE_WORK_PACKAGE → Code Full exact-SHA closeout → Child-local BUILD_APP_TASK → Build App QC/artifact verification. Build App may make only task-scoped minimum repairs under exact WRITE_OBJECTIVE/WRITE_SCOPE. Parent Code Full and Parent Build App are separate chats for the exact corresponding phases of one Parent package; the active legacy Parent Eksekusi! session retains only its already-consumed task.


## DEC-BRAIN-017 — current global execution-lane contract — 2026-12-03

This current Parent-approved contract supersedes older contradictory role, folder-boundary and Build App read-only wording in this file. Parent Brain remains the central authority for global policy and exact cross-repository work orders. A Parent package authorizes its exact enumerated paths and operations; do not demand duplicate Child-local approvals or READY slots for those paths.

- All three Child roles have full-repository read access. A load manifest describes reading, not write permissions.
- Diskusi! may modify non-App code (tooling, scripts, validators, generic tests, non-App automation/CI and locally permitted Firmware source) when exact paths are not owned by an active Code Full task. It must not modify App source, App-owned tests or App build/validation workflows, and never executes Build App. LOGOS-FW-TFT28-TOUCH-001 remains with its original Code Full writer.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! remains Child-local. It performs Flutter/Android validation, Debug APK build/QC and artifact verification, and may make minimum evidence-led repairs only under exact task WRITE_OBJECTIVE/WRITE_SCOPE. WRITE_SCOPE=NONE is run-only; non-empty scope requires exact path/operation entries, a task marker, IN_PROGRESS/retry-enabled state, actual failing-step evidence, full diff verification and a 1–3 repair-cycle cap (default 3). Parent Code Full does not build Apps. Parent Build App consumes only the exact linked Build App phases in a live Parent package after source gates pass. Legacy Parent Eksekusi! remains only for its already-consumed active task.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.

## DEC-BRAIN-019 role clarification
Parent Diskusi is the global coordination/non-App code lane; Parent Code Full and Parent Build App consume their own named phases from one family-wide Parent package. Child Build App is Child-local and task-scoped, not universally read-only. Preserve LOGOS local-only simulator and electrical/thermal/hydraulic/firmware safety boundaries.

## DEC-BRAIN-020 — source CI and Build App trigger separation

Code Full pushes trigger only `.github/workflows/app-code-validation.yml` for source-quality checks. A successful Code Full/Source Validation result never starts `.github/workflows/app-validation.yml` and never creates an APK. The Child Build App lane initiates its initial build from the exact READY BUILD_APP_TASK by creating the task's owner-authored issue payload or by owner-only workflow_dispatch. Ordinary pushes to `app/**` are skipped by Build App; the existing workflow permits push continuation only for task-marked repair commits after task IN_PROGRESS/retry/failure/WRITE_SCOPE/cycle gates pass. Parent Code Full and Parent Build App are separate chats for the matching phases of one Parent package; legacy Parent Eksekusi! remains only for its already-consumed task.


## DEC-BRAIN-021 — Child App delivery lifecycle, bounded self-repair and separate Release

- Preserve exactly three independent Child conversations: Diskusi!, Eksekusi Code Full! and Eksekusi Build App!, with the role-specific counters of DEC-BRAIN-032 — `Diskusi!` 10 owner messages, `Eksekusi Code Full!` 5 and `Eksekusi Build App!` 5. Do not create a fourth Release chat.
- Preserve the common sequence: approved Code Full implementation → source-quality CI only → terminal exact-SHA Source Validation SUCCESS → owner-triggered Child Build App → task-scoped self-repair only when explicitly authorized → complete QC and one verified non-publishing APK artifact → a later, separately owner-authorized Release.
- Code Full completion, Source Validation success and ordinary App pushes must never initiate Android packaging. Initial Build App entry remains the exact owner-authored issue or owner-only workflow_dispatch in the Child Build App lane. Ordinary pushes are no-op.
- A repair continuation is accepted only for the same unique active BUILD_APP_TASK in IN_PROGRESS, REPAIR_RETRY_ENABLED=YES, a real failing run/job/step record, a task-specific commit marker, a remaining 1–3 repair-cycle budget, and a complete per-commit diff matching exact MODIFY/ADD/DELETE WRITE_SCOPE paths. No wildcards, implicit directories, unlisted metadata or workflow self-writes. WRITE_SCOPE=NONE requires WRITE_OBJECTIVE=NONE and MAX_REPAIR_CYCLES=0.
- Before packaging a repair commit, Actions API must find a terminal completed-success Source Validation run and job from .github/workflows/app-code-validation.yml on the exact pushed SHA, main branch and push event. The original task's source-validation record proves only the base SHA, not a later repair SHA. Initial owner-triggered Build App must also verify its task's exact source run/job through Actions API.
- Preserve the local-only Flutter simulator, Android application identity, exact source ancestry/tree, owner/branch restrictions, read-only token permissions, pinned actions, dependency/secret/signing protections, APK checks and exactly-one artifact SHA/size/byte-for-byte round trip.
- LOGOS has no approved production Release workflow. Do not invent one, add signing credentials, publish, or automatically release. Any future Release requires separate explicit owner authorization and a separately designed project-local process in the same Child Build App conversation.
- Firmware, hardware, ESP32-S3, Peltier, power/thermal/hydraulic/condensation, GPIO, BLE/Wi-Fi/USB/serial, ArduinoDroid and all physical-safety requirements remain local and binding. No device, flashing, GPIO or physical operation is authorized by this lifecycle adoption.

 
## DEC-BRAIN-031 — repository-scoped LOGOS S10 Agent

This repository owns one independent Agent conversation, local prompt/state pair and monotonic counter. Diskusi, Code Full, Build App and Firmware (when applicable) are internal modes in this single Logos-S10-App chat. Do not create role-based Agent subchats, emulate FrostLink or another repository, or assume the Parent Agent identity. Parent delegation is valid only through one exact current READY Parent package naming this repository and the precise task/phase/path/operation/gates.

Preserve this legacy LOGOS source and hardware authority, current task slots, product/firmware identity, GPIO/TFT/touch/power/thermal/hydraulic/condensation controls and all physical-safety gates. In particular, `LOGOS-FW-TFT28-TOUCH-001` remains READY in its original Child Code Full lane; this Agent-governance package does not consume, re-scope or execute it. Completed Build App 004 and artifact history remain terminal and unchanged.

Initial Agent state: CHAT_CREATED=false; SESSION_STATUS=NOT STARTED; PROMPT_COUNTER=0; ACTIVE_MODE=NONE. No Agent chat is created by this adoption. The repository-local counter is monotonic, has no fixed 10-message cap and remains subject to platform limits. ChatGPT retains three separate Parent and three separate Child chats/starters with independent role counters 10/5/5 under DEC-BRAIN-043. DEC-BRAIN-030's global Agent topology is superseded, while its counter and cross-surface continuity semantics remain.

## DEC-BRAIN-032 — role-specific ChatGPT prompt budgets

| ChatGPT conversation role | Maximum | Lifecycle |
|---|---:|---|
| `Diskusi!` | 10 | 1–7 NORMAL; 8 WARNING; 9 TRANSFER REQUIRED; 10 LIMIT REACHED / close |
| `Eksekusi Code Full!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |
| `Eksekusi Build App!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |

Each conversation keeps its own counter; adoption never resets, truncates or borrows one. Execution starters are 1/5 with 4/5 WARNING and 5/5 LIMIT REACHED. The local Agent counter remains monotonic and uncapped.


## DEC-BRAIN-043 — current ChatGPT role routing

LOGOS uses three independent ChatGPT chats with 10/5/5 budgets: Diskusi, Code Full and Build App. Diskusi may directly edit non-App code (scripts, tooling, validators, generic tests, non-App automation/CI and locally permitted Firmware source), but never `app/**`, App-owned tests, App build workflows or Build App actions. It cannot overlap a live Code Full task; in particular `LOGOS-FW-TFT28-TOUCH-001` remains owned by the original Code Full lane. Code Full consumes READY CODE_WORK_PACKAGE and builds/validates exact code scope. Build App consumes linked READY_BUILD_APP_TASK; completed Build App 004 is immutable and no rebuild is implied. The local Agent remains separate and unchanged.
