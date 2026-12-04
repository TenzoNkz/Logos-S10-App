# LOGOS S10 — Immediate Handover

> Current phase: Parent global reset and DEC-BRAIN-020 adoption are COMPLETED. The linked Code Full source closeout is verified; a new Child-local Build App task is READY and waits for the dedicated Build App lane.
> Task state: CODE_WORK_PACKAGE = NONE; BUILD_APP_TASK = READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-004. LOGOS-APP-REGRESSION-001 is the linked completed Code Full closeout; tasks 002/003 remain superseded. No APK or artifact is claimed. Hardware/product design remains open.

## Verified App baseline

| Topic | Verified state |
|---|---|
| Repository | TenzoNkz/Logos-S10-App / main |
| Current Code Full base | `97972a93bd8cc5ce09867465e4b768394846da6e`; recursive root tree `ee26b78525b570c88e4b2a43ab27f2762563bca9`; 279 entries, `truncated=false` |
| Existing App | Preserved under `app/`; no bootstrap, deletion, replacement or runner regeneration |
| App source baseline | `8971e6c0da2e45de11ea2b11769c8547a776c83e`; recursive App tree `a785d88b5e5aba6052a3d22b0ee7642de9f081ff` |
| Source Validation baseline | SUCCESS — run `46879212450`, job `143453503063`; locked Pub, formatter, analyzer, Flutter tests and inventory passed |
| Toolchain | Java 17; Flutter 3.50.1 stable; bundled Dart 3.14.0; standalone material_ui 1.11.1 |
| Current Code Full closeout | COMPLETED — `LOGOS-APP-REGRESSION-001`, exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca` |
| Current Build App task | READY_FOR_BUILD_COMMAND — `LOGOS-APP-DEBUG-BUILD-004`; dependent on completed `LOGOS-APP-REGRESSION-001` and exact-SHA Source Validation |
| Superseded standalone task | `LOGOS-APP-DEBUG-BUILD-001` — no longer active; do not revive |
| APK/artifact | NOT BUILT — no APK, checksum or Actions artifact is claimed |

## Code Full task scope

The approved source contract remains `docs/product/APP_SPECIFICATION.md`. The READY package is in the active section of `brain/operations/CHAT_TRANSFER.md`.

- Add reducer/widget regression tests for Adaptive target updates and bounds, Peltier interlocks, Pump/Fan independent controls and retained state, RGB preset/brightness/effect controls, telemetry mirroring, and simulated/read-only labels.
- Change only `app/test/widget_test.dart` or test-proven mismatches in the exact Control, Lighting and simulator-state files named by the package.
- Preserve Flutter 3.50.1 / Dart 3.14.0 / material_ui 1.11.1, package identity, Android runner, Pub lock, English-only App text, local-only simulation and existing safety boundaries.
- Run the App source-validation workflow on GitHub-hosted Actions. The existing baseline Source Validation is not a substitute for a new exact-SHA run after this task.

## Workflow and permission alignment

- `.github/workflows/app-code-validation.yml` performs locked Pub resolution, formatter check, analyzer, Flutter tests, inventory and final fail-closed enforcement on App source/test changes.
- Code Full must inspect the exact resulting source SHA, complete recursive tree, workflow run/job/step logs, full diff and every changed file read-back.
- Only after successful Code Full closeout and exact-SHA Source Validation may Code Full issue the linked `BUILD_APP_TASK` using `DEPENDENT_CODE_FULL_BUILD` / `CODE_FULL_COMPLETED`.
- Child Build App is not universally read-only. It may repair only minimum evidence-led failures defined by exact task WRITE_OBJECTIVE/WRITE_SCOPE; WRITE_SCOPE=NONE means run-only. Parent Eksekusi never runs App builds.
- The subsequent debug APK is a private test/install artifact, not a production release. Signing, Play publication, hardware integration and physical operation remain separately unauthorized.

## Immediate next owner action

Start the dedicated Child Eksekusi Build App! conversation and consume READY task `LOGOS-APP-DEBUG-BUILD-004`. Verify exact source/tree and Source Validation, then create the exact owner-authored issue or use the owner-only workflow_dispatch fallback. Parent Diskusi and Parent Eksekusi do not dispatch or build. Code Full success and ordinary App pushes remain source-quality CI only.

## Product, Firmware and physical-operation boundaries

- The Android App is an offline local simulator/reference. No BLE, Wi-Fi, USB, serial, network, GPIO, sensor, actuator or hardware interface is authorized.
- No real measurement, thermal-performance claim or safety approval may be inferred from simulated telemetry.
- No Firmware `.ino` sketch exists in the active repository. Framework and GPIO allocation remain unselected/unapproved.
- ESP32-S3 module suffix/PCB revision and exact Peltier manufacturer/datasheet identity remain unverified.
- No GPIO map, power budget, driver, fuse, wiring, coolant loop or thermal setpoint is approved by product title alone.
- ArduinoDroid compilation/flashing, serial/device access, load energization, physical testing, production signing and publication remain outside this task. No physical operation is claimed.


## Parent DEC-BRAIN-017 handover — 2026-12-03

All Child roles have full-repository read. Parent work orders authorize exact cross-repository paths without duplicate Child approval. Child Build App remains Child-local and may perform evidence-led App/build repairs only within exact task WRITE_OBJECTIVE/WRITE_SCOPE, with task marker, retry evidence and a declared 1–3 cap. WRITE_SCOPE=NONE is run-only with zero cycles. Parent Eksekusi is global Code Full and never runs App builds. Preserve completed regression evidence, Firmware/hardware safety, dependencies/lockfiles, signing/secrets and production release boundaries.
