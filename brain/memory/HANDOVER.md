## 2026-12-11 — Parent Master Prompt adoption and protected task state

- Adopted Parent standard `brain/operations/MASTER_PROMPT_STANDARD.md` revision `b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b`.
- Preserve three independent Child conversations: Diskusi!, Eksekusi Code Full!, Eksekusi Build App!; counters are not inferred from one another.
- Every ordinary owner request is compiled internally into a role-aware Master Prompt. The compiler adds no permission, does not switch lanes and does not weaken the SIM-only App or physical-safety boundary.
- Existing App Build task 004 remains COMPLETED; its artifact is preserved, and superseded tasks are not reused.
- Firmware task `LOGOS-FW-TFT28-TOUCH-001` remains READY under its original active checkpoint packet; no Firmware source or physical operation is part of this adoption.

# LOGOS S10 — Immediate Handover

> Current phase: LOGOS TFT 2.8-inch ST7789 / likely XPT2046 bench firmware — scoped Code Full package is READY; source implementation and physical verification remain pending.
> Task state: CODE_WORK_PACKAGE = READY_FOR_EXECUTION_COMMAND — LOGOS-FW-TFT28-TOUCH-001; BUILD_APP_TASK = COMPLETED — LOGOS-APP-DEBUG-BUILD-004. App closeout/build evidence is preserved; current work is discussion/documentation only.


## Current wiring decision record — consolidated owner-selected baseline — 2026-12-10

- Canonical first-stop record: [WIRING_FINAL_BASELINE.md](../../hardware/WIRING_FINAL_BASELINE.md).
- Pin-level details: [DUAL_SPI_HYBRID_WIRING.md](../../hardware/pinout/DUAL_SPI_HYBRID_WIRING.md) and [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md).
- Power routing / whole-bus ACS712 / branch fuses and protection: [POWER_TREE.md](../../hardware/power/POWER_TREE.md).
- Component identities, ratings and evidence: [COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md).
- Current selected logical topology: 2.8-inch TFT/touch/built-in SD on SPI2/FSPI; 1.8-inch TFT on SPI3/HSPI; 20-GPIO map; three independent D4184 control signals; ACS712 whole-bus measurement candidate; two WS2812B data lines through 74AHCT125; separate +5V_LED and +5V_LOGIC; 3V3 TFT supply/fixed backlight conditional on verified module ratings; hybrid SD/internal-Flash fallback.
- The baseline records the selected logical routing, not physical completion. Do not treat any pin assignment as proof of soldering/continuity or a permission to energize. Exact module suffix/PCB revision, display supply and backlight current, MISO tri-state, D4184 terminals/ratings, ACS712 breakout and current path, fuse/wire/connector/TVS values, load ratings and motor transient suppression remain open. Main 13 V proposal is not approved for nominal 12 V Peltier/fans; 12.0 V remains the recommended design basis.
- Diskusi prompt counter is 9/10; prepare a transfer to a fresh conversation before further work. Firmware Code Work Package LOGOS-FW-TFT28-TOUCH-001 remains READY for the separate Code Full chat.
- Final wiring baseline read-back/validation: blob `c2a47f1f066e68fda16135694267d79e445daf3f`; latest Documentation Validation run `48516854473` / job `149049082031` SUCCESS on commit `27d22c0aa0df5e0035311779c1cb33a8269f4270`, 64/64 tests, 129 Markdown links and 177 tracked files. Full tree: `c29a687bd50d2fdbf0e662f83986121d40dfecc0` (282 entries, complete).

## Current firmware discussion — TFT, touch and open local OTA — 2026-12-10

- Research record: [TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md](../../docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md).
- The temporary local test sketch already has open SoftAP and unauthenticated local OTA. It has no touch implementation: MISO is `-1`, touch CS remains inactive, IRQ is unused and there is no XPT2046 sampling/calibration.
- Touch IC marking appears to read XPT2046 in the supplied zoom image, but remains image-based identification. Use SPI2 SCK12/MOSI11/MISO13, touch CS8, IRQ39, TFT CS10 and keep SD_CS2 inactive; serialize access and prove MISO tri-state before enabling the shared SD device.
- Port JE X FYZ's generic cooperative `millis()` scheduler and input debounce/edge handling, not its TTP223 GPIO1 touch hardware routine. The LOGOS panel requires SPI touch transactions and coordinate calibration.
- Open OTA is intentionally insecure; use only on a controlled isolated bench. Static-screen brightness modulation is more likely power/backlight/GND than repeated rendering; pixel corruption instead points to the SPI path.
- Owner authorization is now captured in `CODE_WORK_PACKAGE = READY_FOR_EXECUTION_COMMAND` — LOGOS-FW-TFT28-TOUCH-001, based on source `901ff72c146887a36e4ea385b1640b51720af2ea` / tree `5c129ea6bab314114304f24b742c912594ff6f4d`. It authorizes exactly one 2.8-inch ST7789/XPT2046 bench sketch plus enumerated docs/memory paths. No source has been implemented, compiled, flashed or physically tested.

## Current hardware discussion — whole-bus power and protection — 2026-12-10

Canonical design records:
- [POWER_TREE.md](../../hardware/power/POWER_TREE.md) — main-bus sensor placement, protected branch topology, fuses, transient protection and candidate ADC divider.
- [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md) — GPIO1 / ADC1_CH0 ACS712 conditioning and WS2812B passive components.
- [COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md) — additional fuse/protection/passive component needs.

Owner's proposed topology: 28 V / 5 A EPR decoy → CC/CV buck → ACS712 20 A → downstream bus. The ACS712 location after F_MAIN and before distribution can measure all branches if every branch + is taken from after its IP+ / IP− series path. It is measurement only, not a fuse or disconnect.

Recommend 12.0 V nominal main rail rather than direct 13 V to the nominal 12 V Peltier/fans. The Peltier needs its own current-controlled power stage and independent hot-side/flow shutdown. Branches: TEC current stage; 12 V fan branch with exact fan-type control; 9 V pump buck + switch; separate 5 V RGB buck; separate 5 V logic buck. Keep LED and logic converter outputs separate. Screen VCC from ESP32 3V3 remains conditional on actual module voltage/current.

Candidate ACS signal network: +5V_LOGIC to sensor VCC; sensor GND common; OUT → 10 kΩ (1%) → ADC node; ADC node → 9.1 kΩ (1%) and 100 nF to GND; ADC node to GPIO1 / ADC1_CH0. Approx scale 0.476 and effective 47.6 mV/A. Inspect exact board and calibrate before use; respect ESP32-S3 ADC start-up voltage constraint.

Protection requirements: DC-rated F_MAIN; separate branch fuses (TEC/fan/pump/RGB/logic), output fuses where downstream wiring needs them; DC master disconnect; main-bus TVS selected after voltage/overshoot is known; motor transient suppression specific to brushed/brushless topology; 10 kΩ D4184 trigger pull-down only if absent onboard; WS2812B data buffer, 330 Ω series resistors and 500–1000 μF LED rail capacitors. Do not choose numeric fuse/TVS/wire values without actual branch current, connector and conductor data.

No wiring, energization or physical tests occurred. Exact current module board rating, buck ratings, fan/TEC details, pump startup flow/current, LED pixel count and display current remain open.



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
