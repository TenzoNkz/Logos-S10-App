# LOGOS S10 — Immediate Handover

> Current phase: LOGOS hardware discussion — dual-TFT independent wiring and GPIO budget is being defined; no final pin map exists.
> Task state: CODE_WORK_PACKAGE = NONE; BUILD_APP_TASK = COMPLETED — LOGOS-APP-DEBUG-BUILD-004. App closeout/build evidence is preserved; current work is discussion-only.


## Current hardware discussion — owner-confirmed independent device wiring — 2026-12-10

Canonical design records:
- [hardware/pinout/PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), current dual-display/peripheral GPIO budget.
- [hardware/components/COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md), component evidence for D4184-style modules and WS2812B.

- Displays: shared SPI remains recommended; each TFT retains its own CS, D/C, RESET and backlight control; 2.8-inch touch retains its own CS and optional IRQ. This supports independent screen content, reset and brightness. SD sockets stay unused.
- Owner-confirmed MOSFETs: 3 physical D4184-style modules, each controlled independently. Matching-layout board reference shows two MOSFET devices in parallel as one switching output, with one TRIG/PWM signal and GND. Allocate 3 GPIO, not 6. Rear screw-terminal order and exact module ratings remain unverified.
- Owner-confirmed RGB: two WS2812B data paths, one independent DIN GPIO per chain. Allocate 2 GPIO. Use a 5 V AHCT/HCT buffer unless exact strip-revision VIH confirms direct 3.3 V compatibility; LED power budget requires pixel count.
- GPIO budget: 13 display/touch + 3 MOSFET + 1 conditioned ACS712 ADC + 2 WS2812B data = 19. No spare in the conservative pool. No physical GPIO numbers are assigned.
- Open evidence: exact ESP32 module marking/PCB revision, actual 2.8-inch touch header/IC, MOSFET rear VIN/OUT and J1 pin orientation/current/thermal data, ACS712 measurement branch/conditioning, WS2812B strip revision/pixel count/5 V current.
- No firmware, wiring/energization, device/serial/GPIO testing or physical validation occurred.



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
| Current Build App task | COMPLETED — `LOGOS-APP-DEBUG-BUILD-004`; run `47372455755` / job `145178660420` SUCCESS; APK built and artifact round-trip verified |
| Superseded standalone task | `LOGOS-APP-DEBUG-BUILD-001` — no longer active; do not revive |
| APK/artifact | BUILT — 157,838,350-byte APK; SHA-256 `8a4ab4a7dd243310a5be863150494e61f9e12571e6ee66d7ae2e67d57a461feb`; artifact ID `15860161922` (`logos-s10-ultra-debug-apk`), expires 2026-12-18 |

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

Provide clear photographs of the MOSFET module's underside and the 2.8-inch TFT/touch module's rear/header. These are needed to map the J1 TRIG/PWM and GND pads, VIN/OUT screw terminals, touch IC and display header before assigning GPIO numbers. Also provide the WS2812B pixel count per data path so the 5 V branch can be sized.


## Product, Firmware and physical-operation boundaries

- The Android App is an offline local simulator/reference. No BLE, Wi-Fi, USB, serial, network, GPIO, sensor, actuator or hardware interface is authorized.
- No real measurement, thermal-performance claim or safety approval may be inferred from simulated telemetry.
- No Firmware `.ino` sketch exists in the active repository. Framework and GPIO allocation remain unselected/unapproved.
- ESP32-S3 module suffix/PCB revision and exact Peltier manufacturer/datasheet identity remain unverified.
- No GPIO map, power budget, driver, fuse, wiring, coolant loop or thermal setpoint is approved by product title alone.
- ArduinoDroid compilation/flashing, serial/device access, load energization, physical testing, production signing and publication remain outside this task. No physical operation is claimed.


## Parent DEC-BRAIN-017 handover — 2026-12-03

All Child roles have full-repository read. Parent work orders authorize exact cross-repository paths without duplicate Child approval. Child Build App remains Child-local and may perform evidence-led App/build repairs only within exact task WRITE_OBJECTIVE/WRITE_SCOPE, with task marker, retry evidence and a declared 1–3 cap. WRITE_SCOPE=NONE is run-only with zero cycles. Parent Eksekusi is global Code Full and never runs App builds. Preserve completed regression evidence, Firmware/hardware safety, dependencies/lockfiles, signing/secrets and production release boundaries.


## Parent DEC-BRAIN-021 adoption — exact-SHA repair validation gate

This documentation adoption preserves the current Child task state exactly: CODE_WORK_PACKAGE=NONE; BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004; historical tasks 001/002/003 remain SUPERSEDED. Parent Eksekusi changed no Child task, issue or build authorization and did not trigger Build App. Future Build App repair continuation is limited to the same IN_PROGRESS task with retry YES, an observed failing step, a task-bound marker, exact per-commit path/operation diff and remaining 1–3 cycle budget. Before packaging, the Build App workflow must verify a terminal-success app-code-validation.yml run and successful job on the exact repair commit SHA through Actions API. Initial execution remains owner-triggered; ordinary pushes stay no-op. LOGOS has no production Release workflow; none is added. The local-only simulator and all ESP32-S3/Peltier, electrical, thermal, hydraulic, condensation, firmware and physical-operation safety requirements remain unchanged.
