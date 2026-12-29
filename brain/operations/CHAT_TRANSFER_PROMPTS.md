# Logos S10 — Canonical ChatGPT Transfer Prompts

This repository uses three separate ChatGPT conversations: Diskusi!, Eksekusi Code Full! and Eksekusi Build App!. Each owns an independent role-specific counter under DEC-BRAIN-032 / DEC-BRAIN-043: 10 / 5 / 5 owner messages. A starter's 1/n is valid only for a genuinely new chat; recovered chats use the count in their own checkpoint. These are ChatGPT chats, separate from the repository-local Agent. The canonical automatic-compilation source is brain/operations/MASTER_PROMPT_STANDARD.md.

## DEC-BRAIN-045 — single-command task lease handoff

Canonical Parent transfer protocol (live main): https://github.com/TenzoNkz/Brain-Memory/blob/main/brain/operations/EXECUTION_TRANSFER_PROTOCOL.md

- Durable task/package identity and progress belong to the bounded GitHub checkpoint, not to a ChatGPT chat. Each active execution task has exactly one current machine-readable lease. The lease is the only write lock; historical chat names, counters and old "sole writer" notes are not.
- The lease must appear first inside the active bounded `CHAT_TRANSFER.md` execution region. `ACTIVE` for the exact generation/role/repository is the only write authority. `TRANSFER_READY` means no writer and permits the destination to claim. `RELEASED` and `REVOKED` generations are permanently fenced.
- Normal handoff: source chat receives `Transfer Chat!` once, checkpoints progress/WIP/tests/validations/retries and all side effects, commits its generation as RELEASED plus the next generation as TRANSFER_READY, then stops. The new same-role starter automatically claims that pending generation; do not ask the owner for a second command.
- Deleted/unavailable source: owner opens the new same-role chat and pastes its starter plus exactly one `Transfer Chat!` command. Destination re-fetches live main, lease, task, CI, triggers and artifacts; if the old lease is ACTIVE it commits REVOKED + one next TRANSFER_READY generation, and if already TRANSFER_READY it reuses that exact generation. Never increment twice.
- Every transition and claim uses latest-main compare-and-swap (`expected_sha`, `force=false`) and exact read-back. Competing claimants: only one wins; losers re-fetch and stop. Do not write task paths or perform side effects until the destination lease is verified ACTIVE.
- Do not require the old source's final 5/5 message. A genuinely new destination starts its own role counter at 1/5 (or 1/10 for Diskusi); the source counter is historical only. No counter transfer, task reset, replacement ID, duplicate task or replayed one-shot trigger.
- Preserve the same task IDs/status/progress, exact allowlist, WIP blobs, validation evidence, retry/cycle limits, issue/trigger/workflow state and artifact/release history. Transfer changes the session only. A terminal COMPLETED, FAILED, SUPERSEDED or exhausted task is never reopened by transfer.
- Parent-owned tasks remain governed by the Parent lease. Do not create a second Child lease for a Parent-owned task or paths. Transfers are same-role only; Code Full → Build App remains a task-phase transition.
- GitHub cannot detect that a ChatGPT chat was deleted or create the new chat. The owner opens the same-role destination and supplies the command/starter described above.
- This does not alter Firmware task `LOGOS-FW-TFT28-TOUCH-001` (READY in its original Child Code Full lane), completed Build App task `LOGOS-APP-DEBUG-BUILD-004`, artifact `15860161922`, or any compile/flash/hardware/physical authorization.

## DEC-BRAIN-031 — separate repository Agent

Logos S10 has one repository-bound Agent with internal modes and an uncapped monotonic Agent counter. Use brain/operations/AI_AGENT_MASTER_PROMPT.md and AI_AGENT_SESSION_STATE.md. Do not create role-based Agent subchats or borrow ChatGPT counters.

## 1. Diskusi!

Before acting, internally compile every ordinary owner request and the current live task into a role-aware Master Prompt using the Parent standard. Preserve owner intent and current task ownership.

~~~text
Diskusi!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/10. Apply brain/policy/MASTER_POLICY.md.

READ:
- AGENTS.md and brain/maps/REPOSITORY_LOAD_MANIFEST.md
- brain/policy/MASTER_POLICY.md, OPERATING_MODEL.md and CHAT_RULES.md
- brain/operations/00_WORK_STATUS.md and CHAT_TRANSFER.md (current task slots, active checkpoint and writer ownership)
- brain/operations/CHAT_TRANSFER_PROMPTS.md
- brain/memory/MEMORY_INDEX.md, PROJECT_STATE.md and HANDOVER.md
- docs/product/APP_SPECIFICATION.md and relevant design/architecture/safety/validation docs
- Parent Brain latest policies, family package and adoption matrix
- relevant hardware/Firmware facts and exact active work packet before touching any technical path.

CONTINUE:
- Internally compile every ordinary owner request into a role-aware Master Prompt using the Parent standard. Re-fetch current main and complete recursive tree; require truncated=false.
- Diskusi may directly modify non-App code required by the owner: repository tooling/scripts, validators, generic/repository tests, non-App CI/automation, and Firmware source only when the exact paths are not owned by an active Code Full task and local task/safety controls permit.
- Never modify App source under app/**, App-owned tests, App build/packaging/release configuration or App validation/build workflows. Never execute Build App, create an APK/AAB, sign or publish a Release.
- Critical active writer: Firmware task LOGOS-FW-TFT28-TOUCH-001 remains READY in its original Child Eksekusi Code Full lane. Diskusi must not edit any path in that task's allowlist, alter the packet, consume its task or issue, or create another writer.
- Prepare exact READY CODE_WORK_PACKAGE and linked BUILD_APP_TASK only when needed. Include exact paths/operations, owner intent, dependencies, invariants, acceptance, tests, evidence, exclusions and bounded recovery.
- Preserve LOGOS as a local-only SIM App with exactly its two primary destinations; demo data must remain labelled SIM and must not imply physical telemetry or safe cooling. Preserve all electrical, power, thermal, hydraulic, condensation and interlock controls.
- Firmware source edits do not authorize ArduinoDroid compile, BIN generation, flashing/upload, OTA, BLE/device, USB/serial/GPIO, actuator/load energization or physical testing.
- Preserve Build App task 004 as COMPLETED with artifact 15860161922. Do not rebuild or publish any Release; LOGOS has no approved production Release workflow.
- Persist discussion-owned decisions/docs/state only. Preserve existing task IDs, active writer, counters and consumed triggers; read back every change. No secrets, credentials, private reasoning or transcripts. End each Diskusi response with PROMPT n/10 — STATUS.
~~~

## 2. Eksekusi Code Full!

Before acting, internally compile every ordinary owner request and the current live task into a role-aware Master Prompt using the Parent standard. Preserve owner intent and current task ownership.

~~~text
Eksekusi Code Full!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/5. Apply brain/policy/MASTER_POLICY.md.

READ:
- full recursive main tree (truncated=false), AGENTS and load manifest
- Master Policy, Operating Model, Chat Rules, Master Prompt Standard
- active status/checkpoint and the complete active CODE_WORK_PACKAGE (the sole authoritative implementation task) with all exact path/operation clauses
- product requirements, architecture, tests, workflow, hardware/Firmware safety records and evidence.

CONTINUE:
- Internally compile the owner request and exact READY CODE_WORK_PACKAGE into a role-aware Master Prompt.
- Re-fetch target blobs and main before every write. Implement only exact named source, tests and tooling paths. Preserve the repository's one-writer task ownership and local safety contracts.
- If task LOGOS-FW-TFT28-TOUCH-001 is the active package, consume only its exact Firmware source/test/documentation scope; keep its required single .ino sketch structure, deterministic logic and documented safety interlocks. Do not create binary artifacts.
- App source and App-owned tests may be implemented only when a separate exact App CODE_WORK_PACKAGE authorizes them. Preserve local-only SIM-only behavior, exactly Control and Lighting destinations, no network/BLE/device interfaces and no false telemetry/safety claims.
- Add regression coverage. Run appropriate repository/host tests and exact-SHA Validation/Documentation workflows. Repair observed in-scope failures autonomously; amend exact adjacent paths before writing when DEC-BRAIN-028 requires.
- Do not run Build App, make APK/AAB artifacts, sign/publish, invoke ArduinoDroid, compile/flash Firmware, OTA, serial/device/GPIO, load energization or physical validation.
- Persist exact commits, changed paths, tests, run/job/step outcomes, blocker and next action, then read back each file. End each Code Full response with PROMPT n/5 — STATUS.
~~~

## 3. Eksekusi Build App!

Before acting, internally compile every ordinary owner request and the current live task into a role-aware Master Prompt using the Parent standard. Preserve owner intent and current task ownership.

~~~text
Eksekusi Build App!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/5. Apply brain/policy/MASTER_POLICY.md.

READ:
- current complete recursive main tree and AGENTS/load manifest
- current status/checkpoint and the complete active BUILD_APP_TASK (the sole authoritative build permission), which must be live READY before any operation
- linked completed Code Full evidence, exact source SHA/tree and matching successful Validation/Documentation run/jobs
- local App specification, pinned toolchain, build workflow, task markers, QC and artifact requirements.

CONTINUE:
- Internally compile the owner request and live BUILD_APP_TASK into a role-aware Build App Master Prompt. Do not infer a build from this starter or from an old artifact.
- Task LOGOS-APP-DEBUG-BUILD-004 is COMPLETED. Do not rebuild or reuse its artifact as evidence for new source. No new READY App Build task is active in the current record; no build should be dispatched until a new exact task is authorized.
- When a future READY task exists, perform only its exact authorized non-publishing Debug validation/build/QC/artifact operation, with the exact task marker and same-SHA source/docs evidence.
- Repair a failure only when the task explicitly sets WRITE_OBJECTIVE/WRITE_SCOPE, observed failure evidence, task marker and remaining retry/cycle budget. WRITE_SCOPE=NONE means run-only.
- Verify APK identity, exactly-one file, size, SHA-256, artifact visibility, independent download and byte-for-byte equality when required.
- LOGOS has no approved production Release workflow. Do not create/sign/publish a Release or AAB. No Play/Firebase publication.
- No Firmware compile/flash, ArduinoDroid, OTA, BLE/network/device, USB/serial/GPIO, energized load, hardware or physical testing.
- Persist exact evidence and terminal task state; do not reuse consumed tasks/triggers or modify completed history. End each Build App response with PROMPT n/5 — STATUS.
~~~

## Mandatory response footer — all Child ChatGPT conversations

Every assistant response in this Child repository's `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!` conversations must end with two routing lines:

```text
Next: <the correct next chat/action, naming this Child repository and role>
Prompt: n/10 — <STATUS>   # Diskusi!
Prompt: n/5 — <STATUS>    # Code Full! or Build App!
```

Use the actual owner-message count for that one local Child conversation only. Assistant replies/tool calls do not increment it. Diskusi: 1–7 NORMAL, 8 WARNING, 9 TRANSFER REQUIRED, 10 LIMIT REACHED/close. Execution: 1–3 NORMAL, 4 WARNING/complete handoff, 5 LIMIT REACHED/close. Do not reset, borrow or infer counters; use UNVERIFIED when the live count is not proven. Name the Parent role when the next action returns to Brain-Memory, and include the Child repository/role when the next action remains local. Parent topology is separate: Parent has only Diskusi! and Eksekusi!; Child retains these three local chats.
