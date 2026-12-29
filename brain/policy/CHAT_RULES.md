# LOGOS S10 Chat Rules

## DEC-BRAIN-027 — automatic Master Prompt

Use Parent `brain/operations/MASTER_PROMPT_STANDARD.md` (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md). Every ordinary owner message is compiled internally into a role-aware Master Prompt before substantive work. Preserve the active one of the three Child lanes, exact task authorization, project facts, SIM-only simulator boundary and physical-safety gates. No special prefix is required; the compiler never expands permission.

Canonical authority and current state:

- Operating, authorization, safety and lifecycle authority: [MASTER_POLICY.md](MASTER_POLICY.md).
- Recursive role-loading map: [REPOSITORY_LOAD_MANIFEST.md](../maps/REPOSITORY_LOAD_MANIFEST.md).
- Current session/work state: [00_WORK_STATUS.md](../operations/00_WORK_STATUS.md).
- Active task authorization: the bounded active section of [CHAT_TRANSFER.md](../operations/CHAT_TRANSFER.md).
- Canonical durable facts and handover: [MEMORY_INDEX.md](../memory/MEMORY_INDEX.md), [PROJECT_STATE.md](../memory/PROJECT_STATE.md) and [HANDOVER.md](../memory/HANDOVER.md).

## Language contract

- Every owner-facing ChatGPT response is in clear standard Bahasa Indonesia.
- All committed repository text, including Markdown, requirements, records, prompts, task packets, workflow comments and commit messages, is concise technical English.
- All Flutter App-visible text, semantics/accessibility labels, validation messages and status strings are English only. Do not add Bahasa Indonesia, another locale or runtime language switching.

## Three independent Child workspaces

- **Diskusi!** may read/write non-App repository code: tooling, scripts, validators, generic tests, non-App automation/CI and Firmware source only where local safety/task rules permit and no active Code Full task owns the exact path. It must not modify `app/**`, App-owned tests, App build/packaging/release configuration or App validation/build workflows; it never executes Build App.
- **Eksekusi Code Full!** consumes only one READY `CODE_WORK_PACKAGE`. It owns the approved Flutter App source and App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository implementation/tooling.
- **Eksekusi Build App!** consumes only one READY Child-local `BUILD_APP_TASK`. It performs Flutter/Android checks, Debug APK/QC and artifact verification. Minimum evidence-led repairs are permitted only under exact task WRITE_OBJECTIVE/WRITE_SCOPE; WRITE_SCOPE=NONE is run-only. A non-empty scope requires a task marker, retry evidence and a 1–3 cycle cap (default 3).

## Task sequence and authorization

- New App/Firmware implementation follows the local Child sequence `Diskusi → CODE_WORK_PACKAGE → Child Code Full exact-SHA source closeout → dependent BUILD_APP_TASK → Child Build App QC/artifact verification`. Parent packages use a separate coordinated lane: one Parent Eksekusi! conversation performs App implementation/source validation and linked Build App phases in sequence under the exact package.
- Diskusi prepares the complete Code Work Package but does not start an executor. Code Full issues the linked Build App task only after source acceptance and exact-SHA closeout.
- A standalone Parent-authorized Build App rerun is a narrow separate mode and requires distinct owner authorization for the exact task/SHA, a completed Parent package that was READY before closeout, explicit App path/operation allowlist and successful exact-SHA Source Validation. It is not a general shortcut and does not claim Code Full implementation provenance.
- Each task slot is independent and may contain at most one READY task. A READY slot does not authorize another lane. IN_PROGRESS work remains the same task, but its writer is the current ACTIVE lease generation, not the original conversation. Transfer Chat! can release/revoke the old generation and let a new same-role chat claim the same task at its own 1/5. Historical or superseded task IDs and prompts are not authorization.
- `LOGOS-FLUTTER-001`, `LOGOS-FLUTTER-CODE-002` and `LOGOS-FLUTTER-REBUILD-001` are superseded. The former standalone `LOGOS-APP-DEBUG-BUILD-001` was also superseded on 2026-12-03 by the owner's Code Full-first sequence. Do not revive any of them.
- The retired `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK` aliases are never active authorization slots.

## Product and physical safety boundaries

- The Flutter App is an offline local simulator, not a hardware controller. No BLE, Bluetooth, Wi-Fi, USB, serial, network, GPIO, sensor, Peltier, pump, fan or actuator interface is authorized.
- Preserve exact ESP32-S3 module/PCB identity uncertainty, Peltier identity/datasheet uncertainty, electrical/power/thermal/hydraulic/condensation safeguards and fault-safe requirements.
- The owner manually compiles/flashes Firmware using ArduinoDroid. ChatGPT must not operate ArduinoDroid, flash/upload, access serial/devices, actuate GPIO, energize loads or perform physical testing.

## Prompt counter

Each of the three Child conversations has its own role-specific maximum under DEC-BRAIN-032: `Diskusi!` 10 owner messages, `Eksekusi Code Full!` 5 and `Eksekusi Build App!` 5. A complete Diskusi starter is prompt 1/10; an execution starter is prompt 1/5. Assistant replies and tool calls do not count. Append `PROMPT n/10 — STATUS` to every Diskusi reply and `PROMPT n/5 — STATUS` to every execution reply. For `Diskusi!`, prompt 8 warns, prompt 9 requires a complete ready-to-paste transfer prompt and prompt 10 closes only the current bounded request and hands off. For an execution role, prompt 4 warns with complete handoff preparation and prompt 5 closes only the current bounded request and hands off. See the final section of [MASTER_POLICY.md](MASTER_POLICY.md) for the complete lifecycle.


## Historical DEC-BRAIN-017 — superseded by DEC-BRAIN-019

Historical record: DEC-BRAIN-017 established the first Parent-led execution lanes. Its static Build App repair-allowlist wording is superseded by DEC-BRAIN-019 below. Parent Brain remains the central authority for global policy and exact cross-repository work orders; exact Parent paths do not require duplicate Child-local approvals.

- All three Child roles have full-repository read access. A load manifest describes reading, not write permissions.
- Diskusi! may modify non-App code when requested (tooling/scripts/validators/generic tests/non-App automation and locally permitted Firmware source), but may not modify App source/App-owned tests/App build workflows or paths owned by an active Code Full task. It never executes Build App.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! performs Child-local Flutter/Android validation, Debug APK build/QC and artifact verification. Minimum evidence-led repairs are permitted only under the active task's exact WRITE_OBJECTIVE/WRITE_SCOPE, task-specific marker, failing-step evidence and declared 1–3 cycle cap. WRITE_SCOPE=NONE is run-only.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.

## DEC-BRAIN-019 — Parent roles and Child Build App scope
Parent Diskusi is the global coordination and non-App code lane across Parent and assigned Child repositories. Parent Eksekusi! is the single Parent App implementation/source-validation plus linked Build App executor within one exact Parent package. Child Code Full and Child Build App remain local separate chats. Child Build App may write only minimum evidence-led repairs under exact task WRITE_OBJECTIVE/WRITE_SCOPE; WRITE_SCOPE=NONE means run-only with zero repair cycles. Preserve all LOGOS product and physical-safety controls.


## DEC-BRAIN-021 — Child App delivery lifecycle, bounded self-repair and separate Release

- Preserve exactly three independent Child conversations: Diskusi!, Eksekusi Code Full! and Eksekusi Build App!, with the role-specific counters of DEC-BRAIN-032 — `Diskusi!` 10 owner messages, `Eksekusi Code Full!` 5 and `Eksekusi Build App!` 5. Do not create a fourth Release chat.
- Preserve the common sequence: approved Code Full implementation → source-quality CI only → terminal exact-SHA Source Validation SUCCESS → owner-triggered Child Build App → task-scoped self-repair only when explicitly authorized → complete QC and one verified non-publishing APK artifact → a later, separately owner-authorized Release.
- Code Full completion, Source Validation success and ordinary App pushes must never initiate Android packaging. Initial Build App entry remains the exact owner-authored issue or owner-only workflow_dispatch in the Child Build App lane. Ordinary pushes are no-op.
- A repair continuation is accepted only for the same unique active BUILD_APP_TASK in IN_PROGRESS, REPAIR_RETRY_ENABLED=YES, a real failing run/job/step record, a task-specific commit marker, a remaining 1–3 repair-cycle budget, and a complete per-commit diff matching exact MODIFY/ADD/DELETE WRITE_SCOPE paths. No wildcards, implicit directories, unlisted metadata or workflow self-writes. WRITE_SCOPE=NONE requires WRITE_OBJECTIVE=NONE and MAX_REPAIR_CYCLES=0.
- Before packaging a repair commit, Actions API must find a terminal completed-success Source Validation run and job from .github/workflows/app-code-validation.yml on the exact pushed SHA, main branch and push event. The original task's source-validation record proves only the base SHA, not a later repair SHA. Initial owner-triggered Build App must also verify its task's exact source run/job through Actions API.
- Preserve the local-only Flutter simulator, Android application identity, exact source ancestry/tree, owner/branch restrictions, read-only token permissions, pinned actions, dependency/secret/signing protections, APK checks and exactly-one artifact SHA/size/byte-for-byte round trip.
- LOGOS has no approved production Release workflow. Do not invent one, add signing credentials, publish, or automatically release. Any future Release requires separate explicit owner authorization and a separately designed project-local process in the same Child Build App conversation.
- Firmware, hardware, ESP32-S3, Peltier, power/thermal/hydraulic/condensation, GPIO, BLE/Wi-Fi/USB/serial, ArduinoDroid and all physical-safety requirements remain local and binding. No device, flashing, GPIO or physical operation is authorized by this lifecycle adoption.


## DEC-BRAIN-031 — one local LOGOS Agent; ChatGPT remains three chats

Use one Agent conversation bound only to Logos-S10-App. Diskusi, Code Full, Build App and local Firmware (where applicable) are internal modes, never separate Agent subchats. Load the local Agent prompt/state. Preserve independent repository task slots and in particular READY Firmware `LOGOS-FW-TFT28-TOUCH-001`, Build App 004 COMPLETED and all electrical, hardware, thermal and physical-safety gates. Parent delegation requires one exact READY Parent package.

The Agent counter is repository-local, monotonic, counts each owner message once, has no fixed 10-message cap and is subject to platform limits. State starts CHAT_CREATED=false / NOT STARTED / 0 / NONE; no Agent chat is created. Brain-Memory Parent has exactly two ChatGPT conversations under DEC-BRAIN-044 (`Diskusi!` 10 / `Eksekusi!` 5). Each registered Child repository, including this repo, retains three separate local conversations under DEC-BRAIN-043 (`Diskusi!` 10 / `Eksekusi Code Full!` 5 / `Eksekusi Build App!` 5).

## DEC-BRAIN-032 — role-specific ChatGPT prompt budgets

| ChatGPT conversation role | Maximum | Lifecycle |
|---|---:|---|
| `Diskusi!` | 10 | 1–7 NORMAL; 8 WARNING; 9 TRANSFER REQUIRED; 10 LIMIT REACHED / close |
| `Eksekusi Code Full!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |
| `Eksekusi Build App!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |

Execution conversations use `PROMPT n/5 — STATUS`; `Diskusi!` continues `PROMPT n/10 — STATUS`. An execution conversation verified below 5 keeps that count under the `n/5` denominator; one at or above 5 closes at the next safe response with a complete handoff. The local Agent counter stays monotonic and uncapped.


## DEC-BRAIN-043 — current Diskusi/code/build boundaries

Diskusi may modify non-App code when the owner requests it: repository tooling, scripts, validators, generic tests, non-App workflows/automation and Firmware source only when the exact paths are not owned by a live Code Full task and the local safety rules permit. It must not modify `app/**`, App-owned tests, App build/packaging/release configuration or App validation/build workflows, and never runs Build App. The READY Firmware task `LOGOS-FW-TFT28-TOUCH-001` remains in its original Code Full lane and must not be taken by Diskusi.

Code Full consumes the exact READY `CODE_WORK_PACKAGE`, implements its authorized App/Firmware/non-App source and test paths, and runs source validation. Build App consumes only a linked READY `BUILD_APP_TASK`; `LOGOS-APP-DEBUG-BUILD-004` is COMPLETED and must not be repeated. No LOGOS production Release workflow or authority exists. Preserve the local SIM-only App, all electrical/thermal/hydraulic/condensation controls, owner-operated flashing and physical safety. The three ChatGPT counters are independent (10/5/5); Agent topology remains unchanged.

## DEC-BRAIN-045 — Transfer Chat! (normal handoff and deleted-chat recovery)

Canonical Parent protocol: https://github.com/TenzoNkz/Brain-Memory/blob/c6103ef88656b7cfc2bae4b11c4384dbb4d0e8d9/brain/operations/EXECUTION_TRANSFER_PROTOCOL.md

- Durable work belongs to task/checkpoint state, not to the old ChatGPT conversation. The same Child task ID, progress, WIP, validation results, retry limits and consumed triggers continue.
- When the source exists, owner sends `Transfer Chat!`; source checkpoints and releases its lease generation, then a new same-role chat claims the next generation.
- When source was deleted/unavailable, owner sends the normal same-role starter plus `Transfer Chat!` in the new chat. Destination re-fetches live GitHub/task/CI/side-effect state, revokes unavailable old generation, increments and claims the same task.
- Do not require old source 5/5 closeout. A genuinely new chat starts its own 1/n counter; old counter is audit history only.
- New chat must read back its lease as ACTIVE before writing. Old/revoked generations cannot write. Never duplicate tasks, reset IN_PROGRESS or replay consumed triggers.
- This transfer rule does not alter LOGOS Firmware READY task `LOGOS-FW-TFT28-TOUCH-001`, Build App 004 completion/artifact, or owner-only compile/flash/physical gates.


## Mandatory response footer — all Child ChatGPT conversations

Every assistant response in this Child repository's `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!` conversations must end with two routing lines:

```text
Next: <the correct next chat/action, naming this Child repository and role>
Prompt: n/10 — <STATUS>   # Diskusi!
Prompt: n/5 — <STATUS>    # Code Full! or Build App!
```

Use the actual owner-message count for that one local Child conversation only. Assistant replies/tool calls do not increment it. Diskusi: 1–7 NORMAL, 8 WARNING, 9 TRANSFER REQUIRED, 10 LIMIT REACHED/close. Execution: 1–3 NORMAL, 4 WARNING/complete handoff, 5 LIMIT REACHED/close. Do not reset, borrow or infer counters; use UNVERIFIED when the live count is not proven. Name the Parent role when the next action returns to Brain-Memory, and include the Child repository/role when the next action remains local. Parent topology is separate: Parent has only Diskusi! and Eksekusi!; Child retains these three local chats.
