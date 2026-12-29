# LOGOS S10 — Agent Entry

Before every task, fetch live `main` and the complete recursive tree; require `truncated=false`. Read `brain/maps/REPOSITORY_LOAD_MANIFEST.md` and follow the selected role's recursive scopes.

## Required authority and current state

Read:
- `brain/integration/PARENT_BRAIN.md`
- `brain/operations/MASTER_PROMPT_STANDARD.md` — canonical Parent compiler standard (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md)
- `brain/policy/MASTER_POLICY.md` and `brain/policy/CHAT_RULES.md`
- `brain/operations/00_WORK_STATUS.md`, the active `brain/operations/CHAT_TRANSFER.md` section and both task slots
- `brain/operations/CHAT_TRANSFER_PROMPTS.md`
- `brain/memory/MEMORY_INDEX.md`, `brain/memory/PROJECT_STATE.md` and `brain/memory/HANDOVER.md`
- `README.md`, `brain/maps/REPOSITORY_GUIDE.md` and `brain/maps/SKILLS_INDEX.md`

| Task slot | Current state |
|---|---|
| CODE_WORK_PACKAGE | READY — `LOGOS-FW-TFT28-TOUCH-001` — owner-approved local Firmware package; use its exact packet and gates |
| BUILD_APP_TASK | COMPLETED — `LOGOS-APP-DEBUG-BUILD-004`; preserve artifact evidence; no rebuild implied |

## Current verified application state

- The existing Android-only Flutter project is present under `app/**`; do not bootstrap, delete, recreate or replace it.
- Source Validation passed on exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`: run `47058826393`, job `144088908336`; Flutter 3.50.1, Dart 3.14.0, locked dependencies, formatter, analyzer, 15/15 Flutter tests and inventory passed.
- `LOGOS-APP-REGRESSION-001` is historical COMPLETED evidence at exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; its only Code Full change was `app/test/widget_test.dart`. Build App tasks `LOGOS-APP-DEBUG-BUILD-002` and `LOGOS-APP-DEBUG-BUILD-003` are SUPERSEDED by the 2026-12-04 Parent reset. No Child-local Build App task is active; no APK, checksum or Actions artifact is claimed.
- Firmware has no active `.ino` sketch. Hardware identity, framework, GPIO allocation and physical validation remain open.

## DEC-BRAIN-027 — automatic Master Prompt

Before substantive work, each role internally compiles ordinary owner language into a role-aware Master Prompt using Parent standard https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md. Preserve intent; derive scope, invariants, acceptance and recovery from live context. This does not switch roles, create task readiness, expand paths or bypass SIM-only/physical-safety boundaries. No special prefix is required.

## Three dedicated workspaces

- **Diskusi!** — research, requirements, design, planning and ordinary repository maintenance. It may edit repository paths except `app/**` and `firmware/**`; App-owned implementation/verification tests remain Code Full work.
- **Eksekusi Code Full!** — consumes only a READY `CODE_WORK_PACKAGE`; owns approved Flutter App implementation/App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository implementation/tooling.
- **Eksekusi Build App!** — Child-local Flutter/Android build, QC and artifact executor. It consumes only one READY `BUILD_APP_TASK` and may make minimum evidence-led repairs only under exact task `WRITE_OBJECTIVE`/`WRITE_SCOPE`. `WRITE_SCOPE=NONE` is run-only. A non-empty scope requires exact path/operation entries, a task-specific commit marker, retry evidence and a declared 1–3 repair-cycle cap (default 3). Initial App build is initiated only by this Build App lane through the exact owner-authored issue payload or owner-only workflow_dispatch declared in its READY task; Code Full completion and ordinary Code Full pushes trigger source-quality CI only and never start APK creation. A follow-up push may run Build App only for explicitly authorized task-marked repair commits when all IN_PROGRESS/retry/failure/scope/cycle gates pass.

Each workspace is a separate conversation with its own starter and role-specific counter. A task already IN_PROGRESS belongs to its current ACTIVE lease generation, not its original chat. The owner may transfer it with Transfer Chat!; a new same-role chat claims the next generation via compare-and-swap and exact read-back. A released/revoked chat is fenced out; never infer authorization from history or an old prompt.

## Safety and product invariants

Preserve exact hardware-identity uncertainty, manufacturer evidence, ESP32-S3 memory/strap/USB/UART/JTAG constraints, Peltier/power/thermal/hydraulic/condensation protections and owner-operated ArduinoDroid flashing. The Flutter App is a local-only simulator. Never claim an App build, Firmware compile, flashing, device or physical validation without matching evidence.

## Current global work-order role contract
All roles read the full repository. Child task slots remain distinct. Child Build App may modify only minimum failure-driven paths explicitly listed in WRITE_SCOPE; it has no write scope when the field is NONE. Brain-Memory Parent has exactly two chats under DEC-BRAIN-044: Parent Diskusi! owns all requested non-App files/code, and the single Parent Eksekusi! owns App implementation/source validation plus linked Build App phases in the same conversation and Parent package. This Child retains three local chats under DEC-BRAIN-043.

## DEC-BRAIN-019 — Parent-led execution; historical split-chat interpretation superseded by DEC-BRAIN-044
Parent now has exactly one Eksekusi! chat for App implementation, source validation and linked Build App phases in one Parent package. The earlier Parent Code Full / Parent Build App separate-chat interpretation is historical and not current. Child Code Full and Child Build App remain separate local chats with task-scoped WRITE_OBJECTIVE/WRITE_SCOPE. Both active Child task slots are NONE; completed tasks remain historical. Product, firmware, thermal/electrical, security, release and physical-safety gates remain binding.

## DEC-BRAIN-021 — Child App delivery lifecycle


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

Initial Agent state: CHAT_CREATED=false; SESSION_STATUS=NOT STARTED; PROMPT_COUNTER=0; ACTIVE_MODE=NONE. No Agent chat is created by this adoption. The repository-local counter is monotonic, has no fixed 10-message cap and remains subject to platform limits. ChatGPT uses two Parent chats under DEC-BRAIN-044 (`Diskusi!` 10 / `Eksekusi!` 5) and three Child chats under DEC-BRAIN-043 (`Diskusi!` 10 / `Eksekusi Code Full!` 5 / `Eksekusi Build App!` 5). DEC-BRAIN-030's global Agent topology is superseded, while its counter and cross-surface continuity semantics remain.

## DEC-BRAIN-032 — role-specific ChatGPT prompt budgets

| ChatGPT conversation role | Maximum | Lifecycle |
|---|---:|---|
| `Diskusi!` | 10 | 1–7 NORMAL; 8 WARNING; 9 TRANSFER REQUIRED; 10 LIMIT REACHED / close |
| `Eksekusi Code Full!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |
| `Eksekusi Build App!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |

Counters are independent per conversation and never reset, truncated or borrowed on adoption. The local Agent counter stays monotonic and uncapped. Only the ChatGPT prompt budget changes; ESP32-S3 Firmware, electrical/thermal/hydraulic and physical-safety controls are unchanged.


## DEC-BRAIN-043 — current ChatGPT three-lane roles

Use three separate chats with canonical starters: `Diskusi!` (10), `Eksekusi Code Full!` (5), `Eksekusi Build App!` (5). Diskusi may modify non-App code only; it cannot overlap the active Firmware Code Full task `LOGOS-FW-TFT28-TOUCH-001`, and it cannot edit App source/tests/build workflows or perform Build App. Code Full consumes the exact READY CODE_WORK_PACKAGE; Build App consumes linked READY_BUILD_APP_TASK and does not rebuild completed task 004 without a new owner-authorized task. Preserve local SIM-only App boundary, Firmware safety and owner-operated flashing.
