# Repository Load Manifest — LOGOS S10

This file is the recursive loading map for live `main`. A folder's load scope is not an edit permission.

## Mandatory load

Fetch live `main` and the complete recursive Git tree; require `truncated=false`. Read `brain/policy/MASTER_POLICY.md`, `brain/policy/OPERATING_MODEL.md`, `brain/policy/CHAT_RULES.md`, status, active checkpoint, starters, memory index, project state, handover, Parent integration pointer, layout profile and this manifest.

## Diskusi!

Load all repository areas recursively, including `brain/**`, `docs/**`, `evidence/**`, `hardware/**`, `.agents/**`, `.github/**`, `scripts/**` and `tests/**`. Diskusi may edit all paths EXCEPT `app/**` and `firmware/**`.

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
- Diskusi! is the discussion, decision, task-packet and durable-memory lane. It writes canonical checkpoint, status, handover, memory, decision and approved task-packet records only; it does not implement source or trigger external build effects.
- Eksekusi Code Full! is the task-scoped implementation lane. It may write only exact paths and operations in its active CODE_WORK_PACKAGE or Parent global work order.
- Eksekusi Build App! performs Flutter/Android validation, Debug APK build/QC and artifact verification. It may repair build-blocking App source/tests/Android config/designated workflow only inside the active BUILD_APP_TASK exact `REPAIR_ALLOWLIST` and `MAX_REPAIR_CYCLES` (default 3). Each retry must be based on observed failing-step evidence and pass a complete source-base-to-head allowlist diff check. Stop at the cap or any out-of-scope operation.
- Preserve completed task records, failure evidence, production signing/release controls, Firmware, BLE/P1, OTA, dependency/lockfile, secret and physical-safety boundaries. No debug task authorizes publication, signing, device, serial, GPIO, flashing or physical work.
- Shared findings must be reported to Parent with source provenance and assessed for every registered Child; each Child records FIXED, NOT_APPLICABLE with evidence, or UNVERIFIED/blocker.
