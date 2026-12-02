# Repository Load Manifest — LOGOS S10

This file is the recursive loading map for live `main`. A folder's load scope is not an edit permission.

## Mandatory load

Fetch live `main` and the complete recursive Git tree; require `truncated=false`. Read `brain/policy/MASTER_POLICY.md`, `brain/policy/OPERATING_MODEL.md`, `brain/policy/CHAT_RULES.md`, status, active checkpoint, starters, memory index, project state, handover, Parent integration pointer, layout profile and this manifest.

## Diskusi!

Load all repository areas recursively, including `brain/**`, `docs/**`, `evidence/**`, `hardware/**`, `.agents/**`, `.github/**`, `scripts/**` and `tests/**`. Diskusi may edit all paths EXCEPT `app/**` and `firmware/**`.

## Eksekusi Code Full!

Load the full repository tree and every path relevant to the approved `CODE_WORK_PACKAGE`, including App/Firmware, tests, configs, workflows, scripts, docs, hardware/safety requirements and applicable skills. This role has full repository read/write for the approved task; task objective and product/safety/evidence invariants remain binding. Run Flutter/network-dependent commands only on GitHub-hosted Actions.

## Eksekusi Build App!

Load `app/**`, Android runner/Gradle files, Pub files, test sources, source validation workflow, build workflow and the exact `BUILD_APP_TASK`. Repository access is strictly read-only. Run dependency resolution, formatter in check mode, analyzer, tests, Android build/QC and artifact/checksum verification only. Never fix/format/commit a file. Return any repair need to Code Full.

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
