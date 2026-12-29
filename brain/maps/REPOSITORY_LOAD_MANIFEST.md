# Repository Load Manifest — LOGOS S10

This file is the recursive loading map for live `main`. A folder's load scope is not an edit permission.

## Mandatory load

Fetch live `main` and the complete recursive Git tree; require `truncated=false`. Read `brain/operations/MASTER_PROMPT_STANDARD.md` (https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md), then `brain/policy/MASTER_POLICY.md`, `brain/policy/OPERATING_MODEL.md`, `brain/policy/CHAT_RULES.md`, status, active checkpoint, starters, memory index, project state, handover, Parent integration pointer, layout profile and this manifest.

## Diskusi! — non-App code

Load all repository areas recursively, including `brain/**`, `docs/**`, `evidence/**`, `hardware/**`, `.agents/**`, `.github/**`, `scripts/**`, `tests/**`, `app/**` and `firmware/**` for read context. Diskusi may edit non-App code: tooling, scripts, validators, generic/repository tests, non-App automation/CI and Firmware source only when no active Code Full task owns those exact paths and local safety/task rules permit. It must not modify `app/**`, App-owned tests, App build/packaging/release configuration or App validation/build workflows; it never executes Build App. The current READY Firmware task `LOGOS-FW-TFT28-TOUCH-001` remains with its original Code Full owner, so Diskusi must not touch its allowlist.

## Eksekusi Code Full!

Load the full repository tree and every path relevant to the approved `CODE_WORK_PACKAGE`, including App/Firmware, tests, configs, workflows, scripts, docs, hardware/safety requirements and applicable skills. This role has full repository read/write for the approved task; task objective and product/safety/evidence invariants remain binding. Run Flutter/network-dependent commands only on GitHub-hosted Actions.

## Eksekusi Build App!

Load the full repository plus App source, Android runner/Gradle files, Pub files, tests, source validation/build workflows and the exact Child-local BUILD_APP_TASK. Run locked dependencies, formatter check, analyzer, tests, Android Debug APK build/QC and artifact/checksum verification. A task may authorize minimum failure-led repairs only through exact WRITE_OBJECTIVE/WRITE_SCOPE; WRITE_SCOPE=NONE is run-only. Respect the declared 0–3 repair-cycle cap, task marker and complete diff check. Parent Eksekusi never runs App builds.

## Canonical folder ownership

- `brain/**`: governance, operations, memory, Parent integration and maps; Parent owns global registries.
- `docs/**`: canonical product, requirements, architecture, design, interface, safety, validation and research documents.
- `app/**`: complete standalone Flutter project; Flutter unit/widget tests stay in `app/test/`.
- `firmware/**`: owner-operated Firmware source/handoff; any primary sketch is `sketches/<SketchName>/<SketchName>.ino`.
- `hardware/**`: components, datasheets, interfaces, pinout, power, thermal and hydraulic records.
- `evidence/**`: exact-SHA App/Firmware/hardware/repository execution evidence.
- `scripts/**`: repository maintainer tools.
- `tests/**`: repository, firmware-host and integration tests.
- `.agents/skills/**`: canonical skills; `.github/skills/**`: byte-identical mirrors.
- `archive/**`: immutable historical records.

Before every write, fetch current `main` and target blob SHA. After every write, inspect full diff, read back exact content, validate links/inventory and inspect the complete tree.


## DEC-BRAIN-017 — current global execution-lane contract — 2026-12-03

This current Parent-approved contract supersedes older contradictory role, folder-boundary and Build App read-only wording in this file. Parent Brain remains the central authority for global policy and exact cross-repository work orders. A Parent package authorizes its exact enumerated paths and operations; do not demand duplicate Child-local approvals or READY slots for those paths.

- All three Child roles have full-repository read access. A load manifest describes reading, not write permissions.
- Diskusi! may directly maintain non-App code under DEC-BRAIN-043 (tooling, scripts, validators, generic tests, non-App automation/CI and Firmware source only when local task/safety rules permit and no active Code Full task owns the path). It must not modify App source/App-owned tests/App build configuration or App validation/build workflows, and never runs Build App.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! is Child-local. It performs Flutter/Android validation, Debug APK build/QC and artifact verification, and may make minimum evidence-led repairs only under exact task WRITE_OBJECTIVE/WRITE_SCOPE. WRITE_SCOPE=NONE is run-only; non-empty scope requires exact path/operation entries, task marker, retry evidence and a declared 1–3 cycle cap. Parent Eksekusi never runs App builds.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.


## DEC-BRAIN-021 — Child App delivery lifecycle, bounded self-repair and separate Release

- Preserve exactly three independent Child conversations: Diskusi!, Eksekusi Code Full! and Eksekusi Build App!, with the role-specific counters of DEC-BRAIN-032 — `Diskusi!` 10 owner messages, `Eksekusi Code Full!` 5 and `Eksekusi Build App!` 5. Do not create a fourth Release chat.
- Preserve the common sequence: approved Code Full implementation → source-quality CI only → terminal exact-SHA Source Validation SUCCESS → owner-triggered Child Build App → task-scoped self-repair only when explicitly authorized → complete QC and one verified non-publishing APK artifact → a later, separately owner-authorized Release.
- Code Full completion, Source Validation success and ordinary App pushes must never initiate Android packaging. Initial Build App entry remains the exact owner-authored issue or owner-only workflow_dispatch in the Child Build App lane. Ordinary pushes are no-op.
- A repair continuation is accepted only for the same unique active BUILD_APP_TASK in IN_PROGRESS, REPAIR_RETRY_ENABLED=YES, a real failing run/job/step record, a task-specific commit marker, a remaining 1–3 repair-cycle budget, and a complete per-commit diff matching exact MODIFY/ADD/DELETE WRITE_SCOPE paths. No wildcards, implicit directories, unlisted metadata or workflow self-writes. WRITE_SCOPE=NONE requires WRITE_OBJECTIVE=NONE and MAX_REPAIR_CYCLES=0.
- Before packaging a repair commit, Actions API must find a terminal completed-success Source Validation run and job from .github/workflows/app-code-validation.yml on the exact pushed SHA, main branch and push event. The original task's source-validation record proves only the base SHA, not a later repair SHA. Initial owner-triggered Build App must also verify its task's exact source run/job through Actions API.
- Preserve the local-only Flutter simulator, Android application identity, exact source ancestry/tree, owner/branch restrictions, read-only token permissions, pinned actions, dependency/secret/signing protections, APK checks and exactly-one artifact SHA/size/byte-for-byte round trip.
- LOGOS has no approved production Release workflow. Do not invent one, add signing credentials, publish, or automatically release. Any future Release requires separate explicit owner authorization and a separately designed project-local process in the same Child Build App conversation.
- Firmware, hardware, ESP32-S3, Peltier, power/thermal/hydraulic/condensation, GPIO, BLE/Wi-Fi/USB/serial, ArduinoDroid and all physical-safety requirements remain local and binding. No device, flashing, GPIO or physical operation is authorized by this lifecycle adoption.

 
## DEC-BRAIN-031 — local LOGOS S10 Agent loading

Load `brain/operations/AI_AGENT_MASTER_PROMPT.md` and `AI_AGENT_SESSION_STATE.md` for the one repository-bound Agent chat. Diskusi, Code Full, Build App and local Firmware modes are internal to this repository Agent only. Before every action, read live local task slots and the exact Firmware/App packets. Preserve READY `LOGOS-FW-TFT28-TOUCH-001`, completed Build App 004 and all physical/electrical safety gates unless an explicitly authorized local task calls for work. Parent delegation is limited to exact current READY Parent package scope. ChatGPT's three independent Child conversations remain unchanged.

## DEC-BRAIN-032 — mandatory role-budget governance input

Load DEC-BRAIN-032 with the policy set. ChatGPT owner-message budgets are role-specific: `Diskusi!` 10 with the 8/9/10 lifecycle; `Eksekusi Code Full!` and `Eksekusi Build App!` 5 with 4/5 WARNING and 5/5 LIMIT REACHED. The per-repository Agent counter stays uncapped. This load requirement does not change folder scope or task authorization.


## DEC-BRAIN-043 — current ChatGPT Diskusi non-App code authority

Diskusi may edit non-App code such as repository tooling, scripts, validators, generic tests and non-App automation/CI when required by the owner and allowed by the local policy/task. App source, App-owned tests, App build configuration/workflows and every Build App action are excluded. The ChatGPT roles have independent counters 10/5/5. The separate repository Agent modes and counter are unchanged.
