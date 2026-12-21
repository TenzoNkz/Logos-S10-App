# LOGOS S10 — Canonical Transfer Prompts

All starters below are complete, role-specific entrypoints. Each must be pasted into its own dedicated conversation. Each role has an independent role-specific counter under DEC-BRAIN-032: `Diskusi!` 10 owner messages, `Eksekusi Code Full!` and `Eksekusi Build App!` 5. The first non-empty line inside each block is the exact bare command; do not add `@Thinking`, a title, prefix or second command.

Canonical compiler standard: `brain/operations/MASTER_PROMPT_STANDARD.md` (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md). Before substantive work, every role internally compiles ordinary owner language into a role-aware Master Prompt, preserving intent, exact task scope and safety. No prefix is required.


## DEC-BRAIN-031 — separate repository Agent

The three role starters below remain unchanged for separate ChatGPT conversations. Logos-S10-App also has one independent local Agent conversation with internal Diskusi, Code Full, Build App and Firmware modes as applicable. Use `brain/operations/AI_AGENT_MASTER_PROMPT.md` and `AI_AGENT_SESSION_STATE.md`; do not create role-based Agent chats or treat this as a global family Agent.

## 1. Diskusi!

~~~text
Diskusi!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/10. Apply `brain/policy/MASTER_POLICY.md`.

READ:
- `AGENTS.md`
- `brain/maps/REPOSITORY_LOAD_MANIFEST.md`
- `brain/operations/MASTER_PROMPT_STANDARD.md` — Parent compiler standard
- `brain/policy/MASTER_POLICY.md`
- `brain/policy/OPERATING_MODEL.md`
- `brain/policy/CHAT_RULES.md`
- `brain/operations/00_WORK_STATUS.md`
- `brain/operations/CHAT_TRANSFER.md` — active checkpoint and task slots
- `brain/operations/CHAT_TRANSFER_PROMPTS.md` — all canonical role starters
- `brain/memory/MEMORY_INDEX.md`
- `brain/memory/PROJECT_STATE.md`
- `brain/memory/HANDOVER.md`
- `docs/product/APP_SPECIFICATION.md`
- Relevant hardware, power, thermal, hydraulic, Firmware, condensation and physical-safety requirements.

CONTINUE:
- Before substantive work, internally compile the owner's ordinary message into a role-aware Master Prompt using `brain/operations/MASTER_PROMPT_STANDARD.md`; preserve intent and exact role/scope. No special prefix is required.
- Re-fetch live `main` and the complete recursive tree; require `truncated=false`. Follow the manifest into all relevant source, tests, configs, workflows, skills, docs, requirements, evidence and safety files.
- Recover only from the last read-back-verified checkpoint. The active task slot and matching packet in the active checkpoint are the execution authority; `00_WORK_STATUS.md` is its current projection. Historical packets and prior chat messages are not current authorization.
- Match the request to existing unresolved problem records where the repository has a problem registry; do not ask the owner to repeat information already preserved.
- Keep this Diskusi counter independent from Code Full, Build App and Parent counters. This starter is 1/10 only in a genuinely new conversation. Owner messages count; assistant/tool activity does not. 8/10 = WARNING, 9/10 = TRANSFER REQUIRED, 10/10 = LIMIT REACHED and close the bounded request. Do not infer another chat's counter.
- Before each response, persist a concise decision/checkpoint/status/handover or memory update in the canonical discussion-owned paths, commit and verify exact read-back. Never store private reasoning or verbatim transcripts.
- Do not implement App/Firmware source, trigger Build App, or perform Release/physical operations from Diskusi. For work assigned to the live Parent DEC-BRAIN-023 package, Parent Eksekusi is the sole executor; do not create a parallel Child task or trigger.
- Preserve the local-only Flutter simulator and all ESP32-S3/Peltier, power, thermal, hydraulic, condensation, BLE/OTA, wiring and physical-safety constraints.
- End every response with `PROMPT n/10 — STATUS`.
~~~

## 2. Eksekusi Code Full!

~~~text
Eksekusi Code Full!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/5. Apply `brain/policy/MASTER_POLICY.md`.

READ:
- `AGENTS.md`
- `brain/maps/REPOSITORY_LOAD_MANIFEST.md`
- `brain/operations/MASTER_PROMPT_STANDARD.md` — Parent compiler standard
- `brain/policy/MASTER_POLICY.md`
- `brain/policy/OPERATING_MODEL.md`
- `brain/policy/CHAT_RULES.md`
- `brain/operations/00_WORK_STATUS.md`
- `brain/operations/CHAT_TRANSFER.md` — complete active CODE_WORK_PACKAGE and current task slots
- `brain/operations/CHAT_TRANSFER_PROMPTS.md` — canonical role starters
- `brain/memory/MEMORY_INDEX.md`
- `brain/memory/PROJECT_STATE.md`
- `brain/memory/HANDOVER.md`
- All source folders, callers, tests, configs, scripts, workflows, skills, requirements and safety files named by the live task/manifest.
- `docs/product/APP_SPECIFICATION.md`
- Relevant Firmware/hardware interface and safety records named by the package.

CONTINUE:
- Before substantive work, internally compile the owner's ordinary message into a role-aware Master Prompt using `brain/operations/MASTER_PROMPT_STANDARD.md`; preserve intent and exact role/scope. No special prefix is required.
- Re-fetch live `main` and its complete tree; require `truncated=false`. Consume only one live READY `CODE_WORK_PACKAGE` or an exact Parent global work order. A task packet is not made READY by a starter.
- Resolve the current base and target blobs from live GitHub state. Do not ask Diskusi or the owner to republish historical SHA/tree values after unrelated metadata changes; reconcile live in-scope content and stop only for material source, scope, authorization or safety conflicts.
- Write only exact authorized paths and operations. Inspect callers, data flow, dependencies, tests, configuration, workflows, product requirements and safety constraints. Preserve existing behavior and add focused regression tests.
- Run required source-level validation on the exact final SHA; report each run/job/step and skipped gate accurately. Never initiate a Build App issue/dispatch or package an APK from Code Full.
- Re-fetch live Brain-Memory status and its active Parent package before writing. If a READY or IN_PROGRESS Parent package explicitly overlaps the same repository paths/operations, its named Parent executor is the sole writer; do not run overlapping Child work. A consumed PARTIAL/BLOCKED or historical Parent package does not authorize widening that package or create a perpetual Child write lock. Follow the current Child READY task and latest owner authorization, while preserving any live conflicting Parent scope.
- Keep this Code Full counter independent from Diskusi, Build App and Parent counters. This starter is 1/5 only in a genuinely new conversation. Owner messages count; assistant/tool activity does not. 1–3/5 = NORMAL, 4/5 = WARNING with complete handoff preparation, 5/5 = LIMIT REACHED and close the bounded request.
- Persist execution state to the authorized checkpoint/status/task evidence paths, commit and verify exact read-back. Never store private reasoning or verbatim transcripts.
- End every response with `PROMPT n/5 — STATUS`.
~~~

## 3. Eksekusi Build App!

~~~text
Eksekusi Build App!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/5. Apply `brain/policy/MASTER_POLICY.md`.

READ:
- `AGENTS.md`
- `brain/maps/REPOSITORY_LOAD_MANIFEST.md`
- `brain/operations/MASTER_PROMPT_STANDARD.md` — Parent compiler standard
- `brain/policy/MASTER_POLICY.md`
- `brain/policy/OPERATING_MODEL.md`
- `brain/policy/CHAT_RULES.md`
- `brain/operations/00_WORK_STATUS.md`
- `brain/operations/CHAT_TRANSFER.md` — complete active BUILD_APP_TASK and current task slots
- `brain/operations/CHAT_TRANSFER_PROMPTS.md` — canonical role starters
- `brain/memory/MEMORY_INDEX.md`
- `brain/memory/PROJECT_STATE.md`
- `brain/memory/HANDOVER.md`
- Canonical App specification and build/validation procedure
- App source, App-owned tests, Android/Gradle config, validation/build workflows, scripts and skills named by the live task/manifest
- `docs/product/APP_SPECIFICATION.md`
- `docs/validation/APP_BUILD_PROCEDURE.md`
- Resolve the active task, source SHA, validation provenance, issue/dispatch route, retry flag and cycle cap from the live checkpoint/status and current Actions state. Never hardcode or revive historical task IDs. Preserve completed build/artifact evidence and do not rebuild completed work.

CONTINUE:
- Before substantive work, internally compile the owner's ordinary message into a role-aware Master Prompt using `brain/operations/MASTER_PROMPT_STANDARD.md`; preserve intent and exact role/scope. No special prefix is required.
- Re-fetch live `main`, full recursive tree, current status and active checkpoint. Require `truncated=false`; consume only one live Child-local `BUILD_APP_TASK` in an authorized READY state. If the slot is NONE, COMPLETED, SUPERSEDED or BLOCKED with exhausted retries, do not dispatch or repeat a consumed trigger.
- Treat the exact active task packet—not historical tasks or this starter—as the authority for task ID, source SHA/tree, Source Validation run/job, trigger schema, `WRITE_OBJECTIVE`, `WRITE_SCOPE`, retry flag, failure record, repair marker and cycle cap.
- Task-scoped repair is governed by the exact `WRITE_OBJECTIVE/WRITE_SCOPE` contract; `WRITE_SCOPE=NONE` is run-only with zero repair cycles.
- Before triggering, inspect open issues and Actions state for the exact task ID, title, marker and source SHA. Never reopen/reuse a consumed issue or create a duplicate after an event has been consumed. Use only the owner-authored issue or owner-only `workflow_dispatch` fallback explicitly permitted by the active task and available integration.
- Initial Build App requires terminal SUCCESS Source Validation provenance for the exact source SHA and its successful job. For a repair commit, require the same active task to be IN_PROGRESS, retry YES, an observed failing run/job/step, exact task marker, full commit-by-commit diff within exact `WRITE_SCOPE`, remaining declared cycle budget, and terminal Source Validation SUCCESS run/job on the exact repair SHA before packaging.
- Run the task's locked dependency, formatter, analyzer, test, Android Debug build, APK identity/QC, inventory and one-artifact upload/download/SHA/size/byte-for-byte round-trip gates. Keep Debug separate from Release.
- Release is permitted only when the same conversation has separate explicit owner authorization bound to the accepted task/source/artifact and the project has an existing approved Release path. Do not create a Release workflow or signing secret. LOGOS has no approved production Release workflow. Never create or publish one; a future Release requires a separate owner decision and a separately designed process.
- The current DEC-BRAIN-023 Parent takeover assigns its named JE/LOGOS stages to the existing Parent Eksekusi. Do not duplicate or trigger any task delegated to that Parent package from a Child Build App chat.
- Keep this Build App counter independent from Diskusi, Code Full and Parent counters. This starter is 1/5 only in a genuinely new conversation. Owner messages count; assistant/tool activity does not. 1–3/5 = NORMAL, 4/5 = WARNING with complete handoff preparation, 5/5 = LIMIT REACHED and close the bounded request.
- Persist task state, exact run/job/step evidence, artifacts/checksums, blocker and next action in authorized canonical records; commit and verify read-back. Never store private reasoning or verbatim transcripts.
- End every response with `PROMPT n/5 — STATUS`.
~~~
