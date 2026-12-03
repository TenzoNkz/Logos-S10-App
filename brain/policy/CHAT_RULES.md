# LOGOS S10 Chat Rules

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

- **Diskusi!** may read/write all repository paths except `app/**` and `firmware/**`. It owns requirements, research, design, safety records, ordinary repository maintenance and preparation of complete implementation packages. It never modifies App/Firmware implementation source or App-owned tests.
- **Eksekusi Code Full!** consumes only one READY `CODE_WORK_PACKAGE`. It owns the approved Flutter App source and App-owned tests, ESP32-S3 Firmware as one `.ino` sketch, and explicitly scoped repository implementation/tooling.
- **Eksekusi Build App!** consumes only one READY Child-local `BUILD_APP_TASK`. It performs Flutter/Android checks, Debug APK/QC and artifact verification. Minimum evidence-led repairs are permitted only under exact task WRITE_OBJECTIVE/WRITE_SCOPE; WRITE_SCOPE=NONE is run-only. A non-empty scope requires a task marker, retry evidence and a 1–3 cycle cap (default 3).

## Task sequence and authorization

- New App/Firmware implementation follows `Diskusi → CODE_WORK_PACKAGE → Code Full exact-SHA source closeout → dependent BUILD_APP_TASK → Child Build App QC/artifact verification`. Parent Eksekusi is global Code Full and never runs App builds.
- Diskusi prepares the complete Code Work Package but does not start an executor. Code Full issues the linked Build App task only after source acceptance and exact-SHA closeout.
- A standalone Parent-authorized Build App rerun is a narrow separate mode and requires distinct owner authorization for the exact task/SHA, a completed Parent package that was READY before closeout, explicit App path/operation allowlist and successful exact-SHA Source Validation. It is not a general shortcut and does not claim Code Full implementation provenance.
- Each task slot is independent and may contain at most one READY task. A READY slot does not authorize another lane. IN_PROGRESS work remains in its original conversation. Historical or superseded task IDs and prompts are not authorization.
- `LOGOS-FLUTTER-001`, `LOGOS-FLUTTER-CODE-002` and `LOGOS-FLUTTER-REBUILD-001` are superseded. The former standalone `LOGOS-APP-DEBUG-BUILD-001` was also superseded on 2026-12-03 by the owner's Code Full-first sequence. Do not revive any of them.
- The retired `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK` aliases are never active authorization slots.

## Product and physical safety boundaries

- The Flutter App is an offline local simulator, not a hardware controller. No BLE, Bluetooth, Wi-Fi, USB, serial, network, GPIO, sensor, Peltier, pump, fan or actuator interface is authorized.
- Preserve exact ESP32-S3 module/PCB identity uncertainty, Peltier identity/datasheet uncertainty, electrical/power/thermal/hydraulic/condensation safeguards and fault-safe requirements.
- The owner manually compiles/flashes Firmware using ArduinoDroid. ChatGPT must not operate ArduinoDroid, flash/upload, access serial/devices, actuate GPIO, energize loads or perform physical testing.

## Prompt counter

Each of the three Child conversations has its own maximum of 10 owner/user messages. Its complete starter is prompt 1/10; assistant replies and tool calls do not count. Append `PROMPT n/10 — STATUS` to every assistant reply. Prompt 8 warns, prompt 9 requires a complete ready-to-paste transfer prompt, and prompt 10 closes only the current bounded request and hands off. See the final section of [MASTER_POLICY.md](MASTER_POLICY.md) for the complete lifecycle.


## DEC-BRAIN-017 — current global execution-lane contract — 2026-12-03

This current Parent-approved contract supersedes older contradictory role, folder-boundary and Build App read-only wording in this file. Parent Brain remains the central authority for global policy and exact cross-repository work orders. A Parent package authorizes its exact enumerated paths and operations; do not demand duplicate Child-local approvals or READY slots for those paths.

- All three Child roles have full-repository read access. A load manifest describes reading, not write permissions.
- Diskusi! is the discussion, decision, task-packet and durable-memory lane. It writes canonical checkpoint, status, handover, memory, decision and approved task-packet records only; it does not implement source or trigger external build effects.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! performs Flutter/Android validation, Debug APK build/QC and artifact verification. It may repair build-blocking App source/tests/Android config/designated workflow only inside the active BUILD_APP_TASK exact `REPAIR_ALLOWLIST` and `MAX_REPAIR_CYCLES` (default 3). Each retry must be based on observed failing-step evidence and pass a complete source-base-to-head allowlist diff check. Stop at the cap or any out-of-scope operation.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.

## DEC-BRAIN-019 — Parent roles and Child Build App scope
Parent Diskusi is global Child-Diskusi equivalent; Parent Eksekusi is global Child Code Full and never performs App builds. Child Build App is Child-local and may write only minimum evidence-led repairs under exact task WRITE_OBJECTIVE/WRITE_SCOPE. WRITE_SCOPE=NONE means run-only with zero repair cycles. Preserve all LOGOS product and physical-safety controls.
