# Logos S10 — Active Chat Transfer Checkpoint

Shared checkpoint for three LOGOS Child work specializations: Diskusi!, Eksekusi Code Full! and Eksekusi Build App!. All roles have full-repository read access; writes remain task-scoped. Parent is the central authority for exact global work orders. Child Build App performs Flutter/Android QC and may make minimum evidence-led repairs only under exact task WRITE_OBJECTIVE/WRITE_SCOPE; WRITE_SCOPE=NONE is run-only. Parent Eksekusi is global Code Full and never runs App builds. Only the section between the active markers authorizes current work; superseded records below are historical context.

<!-- ACTIVE_CHECKPOINT_START -->


## DEC-BRAIN-031 — repository-scoped Agent preface

The single Logos-S10-App Agent chat uses local `brain/operations/AI_AGENT_MASTER_PROMPT.md` and `AI_AGENT_SESSION_STATE.md` and contains internal Diskusi, Code Full, Build App and local Firmware modes as applicable. State: CHAT_CREATED=false; SESSION_STATUS=NOT STARTED; PROMPT_COUNTER=0; ACTIVE_MODE=NONE. No Agent chat is created. The independent READY Firmware task `LOGOS-FW-TFT28-TOUCH-001`, completed Build App 004, three existing ChatGPT chats and all safety/physical records remain unchanged. Parent execution may act here only through exact READY Parent package scope.

## Parent Master Prompt adoption — DEC-BRAIN-026 / DEC-BRAIN-027 — 2026-12-11

- Canonical standard: `brain/operations/MASTER_PROMPT_STANDARD.md` — https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md.
- Every ordinary owner message is internally compiled into a role-aware Master Prompt before substantive action. No special prefix is required. This does not create a task or expand scope.
- Preserve three separate LOGOS Child workspaces and counters. Diskusi plans; Code Full consumes READY CODE_WORK_PACKAGE; Build App consumes READY BUILD_APP_TASK.
- Product guard: LOGOS companion App remains local SIM-only. No hardware/network/USB/serial/GPIO/sensor/actuator integration is authorized by this adoption.
- Active Firmware task `LOGOS-FW-TFT28-TOUCH-001` remains independently READY below; this Parent governance package does not alter, consume, execute or re-scope it.

## Parent package BRAIN-JE-LOGOS-UNIFIED-MIGRATION-001 — execution evidence — 2026-12-11

- Parent Master Prompt adoption and three-role governance are present in the authorized governance paths. New contract test `tests/repository/test_brain_master_prompt_adoption.py` passes.
- Legacy LOGOS main SHA: `a0234880aaa96e929623d5740821f6f5b1a0b116`; complete recursive tree 283 entries, `truncated=false`.
- Documentation Validation run `48804883620`, job `150052429175`, exact SHA `a0234880aaa96e929623d5740821f6f5b1a0b116`: repository unit tests 68/68 PASS; task-slot validation PASS; Markdown validation PASS (129 files); tracked inventory FAILED because it lacks the row `tests/repository/test_brain_master_prompt_adoption.py`.
- The only file that owns the tracked-file inventory is `brain/maps/REPOSITORY_UPGRADE_PLAN.md`, which is outside this package's exact legacy-LOGOS write allowlist. It was not edited. No App/Firmware source, App-owned tests, inventory file, Gradle/build workflows, Build App task, issue, APK, firmware, device or physical operation was changed or triggered.
- `LOGOS-FW-TFT28-TOUCH-001` remains READY and untouched. Build App 004 remains completed; superseded Build App tasks are not revived.
- Disposition: PARTIAL / BLOCKED BY WRITE SCOPE. A separate explicit allowlist amendment is needed to add the new test's inventory row. Do not modify the inventory or alter the live Firmware task under this package.


## LOGOS TFT 2.8-inch display, touch and open local OTA review — 2026-12-10

- Owner explicitly requested that all selected wiring results be preserved. Canonical consolidated record: [WIRING_FINAL_BASELINE.md](../../hardware/WIRING_FINAL_BASELINE.md). It is the first-stop logical design baseline; detailed pin, component and power calculations remain in the linked specialist records. The selected map is Dual-SPI + hybrid SD, 20 GPIO assignments, fixed-brightness TFT backlights (conditional), three D4184 control inputs, whole-bus ACS712, two WS2812B data paths and split +5V_LED / +5V_LOGIC rails.
- Important unresolved electrical gates are deliberately retained: exact N16R8/N16R8V module suffix and board revision; display VCC/backlight ratings and combined 3V3 current; MISO tri-state for touch/SD; D4184 underside terminal mapping/current limits; ACS712 breakout OUT circuit and main current-path thermal rating; pump/fan/TEC specs; exact fuse/wire/connector/TVS choices. The 13 V main-bus idea is not approved for nominal 12 V TEC/fans; 12.0 V remains the recommended design basis, with final source/load ratings still pending.


- Session: IN_PROGRESS in Diskusi. Source inspection and design documentation only; no Firmware source edits, compile, flashing, serial/device access, GPIO activity, load energization or physical test.
- The inspected local temporary sketch `LOGOS_S10_TFT28_LOCAL_WIFI_TEST.ino` is not committed under `firmware/`. It already starts an open SoftAP with a null passphrase and exposes the local OTA POST route without authentication. These settings are preserved as an isolated-bench request; nearby clients can join and replace the firmware, so this is not a deployment-safe configuration.
- Touch was not implemented in that sketch: `SPI.begin(TFT_SCK, -1, TFT_MOSI, TFT_CS)` leaves MISO disconnected; `TOUCH_CS` is only held HIGH; T_IRQ is unused; no touch transactions, filtering or calibration exist. The chip marking in the supplied close-up appears to read XPT2046.
- The next Code Full implementation should route SPI2 MISO to GPIO13, use touch CS GPIO8 and IRQ GPIO39 with TFT CS GPIO10, keep SD_CS GPIO2 inactive, and serialize all chip-selects. Confirm deselected XPT2046/SD MISO high-impedance behavior before enabling SD.
- Implement XPT2046 raw X/Y acquisition, IRQ/press detection, filtering, four-corner coordinate calibration and debounced press/release gestures. Do not copy JE X FYZ's TTP223 one-pin GPIO routine; only reuse its cooperative millis()-based scheduler and edge/debounce state-machine patterns.
- Retain 4 MHz as the initial TFT SPI baseline; compare a lower clock if data artifacts occur. Use dirty-region updates and a cooperative `millis()` scheduler. No fixed delay in the main loop; asynchronous startup is preferred, but the chosen display driver's own initialization may still contain internal waits.
- A steady brightness pulse with stable image content points first to the LED/VCC rail, USB source/cable, regulator margin or ground path. Pixel/line/frame corruption points instead to SPI wiring/clock/mode/CS/DC/RESET and shared-MISO contention. Source inspection shows the static dashboard is not continuously repainted.
- Canonical review: [TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md](../../docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md).
- Documentation Validation: SUCCESS — run `48511050157`, job `149029100623`, exact commit `e0e97552eb2d43e29d3c77cdab278c85f7090e08`; 64/64 repository tests, task slots, Markdown links and tracked-file inventory passed. The preceding run `48510802807` failed only because the pre-existing dual-SPI wiring document was missing from the inventory; the inventory row is now present and the follow-up passed.
- Owner has now authorized a distinct Firmware implementation task. `LOGOS-FW-TFT28-TOUCH-001` is READY_FOR_EXECUTION_COMMAND on base `901ff72c146887a36e4ea385b1640b51720af2ea` / tree `5c129ea6bab314114304f24b742c912594ff6f4d`. It is limited to one 2.8-inch TFT/touch/open-OTA bench sketch and exact documentation paths; no power loads or physical operations. Board suffix/revision and XPT2046 identification remain unverified and are explicit stop/owner-bench gates.
- PROMPT 9/10 — TRANSFER REQUIRED. Wiring baseline saved and indexed; next chat must reload live task slots and the complete active checkpoint. Existing READY Code Full task remains LOGOS-FW-TFT28-TOUCH-001; no source implementation or physical test occurred.

## LOGOS whole-bus power, ACS712 and protection review — 2026-12-10

- Session: IN_PROGRESS in Diskusi. This is design/documentation only; no physical wiring, device/serial access, GPIO test, load energization or firmware operation.
- Owner's proposed main path is 28 V / 5 A EPR decoy → CC/CV buck at 13 V → ACS712 20 A → every downstream branch. The sensor location is appropriate to measure aggregate main-bus current when all downstream positives come from the distribution bus after the sensor. It is not a fuse, current limiter or disconnect.
- Recommended main design basis remains 12.0 V, not 13 V directly to owner-reported 12 V Peltier/fans. If 13 V remains, add individually verified 12 V conversion/control stages for nominal 12 V loads; Peltier still requires a dedicated current-controlled stage. Generic D4184 is a switch, not a TEC current regulator.
- Proposed positive path: `main buck OUT+ → F_MAIN close to buck → ACS712 IP+ → IP− → MAIN_POSITIVE_DISTRIBUTION`. Buck negative returns to the common power return/star point. Each branch has its own DC-rated fuse at the bus take-off.
- Branch concept:
  - TEC: F_TEC → dedicated current-controlled TEC stage with hardware enable/interlocks → Peltier; independent hot-side over-temperature and verified coolant-flow shutdown.
  - Fans: F_FAN → suitable nominal 12 V supply/control; D4184 only if exact fan type/topology is compatible. 4-wire fans need dedicated PWM input and constant rated supply.
  - Pumps: F_PUMP_IN → MP2315 9 V → F_PUMP_OUT → D4184 → two pumps; verify combined startup current, converter thermal capability and measured flow.
  - RGB: F_RGB_IN → separate 5 V LED buck → F_RGB_OUT → WS2812B A/B; buffer with 74AHCT125, one 330 Ω candidate resistor per DIN, 500–1000 µF bulk capacitor at LED supply entry.
  - RGB: +5V_LED powers both WS2812B chains and the 74AHCT125 data buffer (with local decoupling); +5V_LOGIC remains separate.
  - Logic: F_LOGIC_IN → separate 5 V logic buck (+5V_LOGIC) → ESP32 (single-source 5V pin in standalone mode) and ACS712 VCC. Keep +5V_LED and +5V_LOGIC positive outputs separate; share only the planned ground reference.
  - TFTs: continue conditional VCC from ESP32 3V3 and common GND only after exact module VCC/current verification.
- ACS712 signal path candidate: module VCC from +5V_LOGIC; signal GND common; OUT → 10 kΩ (1%) top resistor → ADC_NODE; ADC_NODE → 9.1 kΩ (1%) to GND and 100 nF to GND; ADC_NODE → GPIO1 / ADC1_CH0. This scales typical 0.5–4.5 V output to about 0.24–2.14 V, with zero-current near 1.19 V and effective sensitivity ~47.6 mV/A. It is a candidate only until exact breakout circuit/output range is inspected and calibrated. Espressif requires ADC GPIO startup voltage ≤1.4 V or ≥2.0 V for the first 5 ms; verify actual power-up waveforms.
- Additional protection classes: F_MAIN, F_TEC/F_FAN/F_PUMP/F_RGB/F_LOGIC and converter-output fuses as required; DC-rated master disconnect; main-bus TVS chosen against final voltage/overshoot; appropriate pump/fan transient suppression; D4184 trigger pull-down only if absent onboard and active polarity confirmed. Fuse values/wires/connectors/TVS are NOT SELECTED.
- Exact component/source evidence and candidate resistor/cap values are in [POWER_TREE.md](../../hardware/power/POWER_TREE.md), [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), and [COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md).
- Documentation Validation PASS on the checkpoint commit `1a48192113c4d6224fc8fd0904467e21ba1d888c`: [run 48368284586](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/48368284586), job `148533157922`; 64 repository tests, task-slot checks, Markdown links and inventory passed. The subsequent memory-only closeout commits do not change the validated hardware document content. No electrical/physical validation is claimed.
- Required next evidence: exact ACS712 module front/back and chip marking/OUT circuit; exact buck and main fuse/wire/connector data; Peltier/fan specifications; pump current/start/flow; WS2812B pixel counts; 2.8-inch/1.8-inch display supply current.
- LOGOS Diskusi counter: PROMPT 6/10 — NORMAL. Code Full/Build App counters remain independent.

## LOGOS physical GPIO and low-voltage wiring map — 2026-12-10

- Session: IN_PROGRESS in Diskusi, design/documentation only. No Firmware, hardware energization, physical wiring, serial/device access or GPIO test was performed.
- Candidate physical pin map is recorded in [hardware/pinout/PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), with the rail plan in [hardware/power/POWER_TREE.md](../../hardware/power/POWER_TREE.md) and component details in [hardware/components/COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md).
- Proposed mapping, based on Espressif's DevKitC-1 v1.1 J1/J3 header table:
  - SPI: GPIO12 SCLK, GPIO11 MOSI, GPIO13 touch MISO (conditional on SPI touch).
  - TFT 2.8: GPIO10 CS, GPIO7 D/C, GPIO5 RESET, GPIO21 external backlight-driver control.
  - TFT 1.8: GPIO9 CS, GPIO6 D/C, GPIO4 RESET, GPIO47 external backlight-driver control.
  - Touch: GPIO8 CS, GPIO2 IRQ (conditional on actual touch controller/header).
  - D4184 modules 1/2/3: GPIO14/GPIO15/GPIO16, one TRIG/PWM each, signal GND common.
  - WS2812B chains A/B: GPIO17/GPIO18 through two 5 V AHCT/HCT buffer channels.
  - ACS712: GPIO1 / ADC1_CH0 via a reviewed voltage-conditioning circuit only.
- The map uses the 19 conservative candidate GPIOs and preserves GPIO0/3/45/46, 35–37, native USB GPIO19/20, UART0 GPIO43/44, board RGB candidates GPIO38/48, and pad-JTAG GPIO39–42. It leaves no spare GPIO. Exact module suffix/PCB revision and header orientation must be physically checked before wiring.
- Owner's screen-power preference is recorded conditionally: TFT-001 VCC from DevKitC-1 3V3 J1 pin 1, TFT-002 VCC from 3V3 J1 pin 2, screen grounds at common ESP32 GND. Do not connect until exact module VCC range and combined 3V3 regulator-current margin are verified. Logic-level compatibility does not prove VCC/current suitability.
- External +5V_STEPDOWN powers WS2812B VDD, 74AHCT125 VCC and ACS712 VCC after current sizing. It may power the ESP32 5V J1 pin 21 in standalone mode only. During USB-powered programming, keep +5V_STEPDOWN positive isolated from ESP32 5V/USB VBUS unless a verified power-ORing scheme is present; common GND may remain connected.
- D4184 J1 TRIG/PWM/GND is a logic/control interface. Do not wire the screw terminals based on the front photo; identify rear-side VIN/OUT labels, polarity, actual load rail, current rating and protection first. They are not generic 5 V logic supply terminals and are not a Peltier current regulator.
- Documentation Validation PASS — [run 48365346378](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/48365346378), job `148522756638`, exact pin/power design SHA `4aed4eea1dda81cbd55bbc80c02c0142129cd7cf`; 64 repository tests, task-slot validation, Markdown links and tracked-file inventory passed. Final current main includes subsequent state/memory-only updates.
- Next owner evidence: clear front/back photos of the ESP32 board/module, 2.8-inch TFT/touch module, and rear of one D4184 board; WS2812B pixel count on each chain. No physical wiring approval yet.
- LOGOS Diskusi counter: PROMPT 5/10 — NORMAL. Other Child counters remain independent.

## LOGOS hardware — owner confirms D4184 modules and WS2812B — 2026-12-10

- Session: IN_PROGRESS in Diskusi. This is requirements/design and documentation only; no Firmware source, physical wiring, GPIO implementation, flashing, device connection, load energization or physical operation is authorized or claimed.
- Base of the current hardware discussion: `main` HEAD `1d4d9f1769b7b57fdd288b9642ea7b1c53fc5146`.
- Canonical records:
  - [hardware/pinout/PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md) — owner-confirmed GPIO and display/ peripheral architecture, commit `e760faf57e83e45a151f2f6eb5f0a71be21c9adb`.
  - [hardware/components/COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md) — three D4184-style modules and two WS2812B data paths, commit `3fa67e263a921156d88fd4290b8af62745bc864b`.
- Owner confirms three identical blue D4184-style modules and independent control. Supplied front photo shows two D4184-marked devices (Q1/Q2) on each board and J1 markings GND / TRIG/PWM. A matching-layout XY-MOS/D4184 reference describes the two MOSFETs as a parallel switching stage with ONE trigger/PWM input per board. Therefore: 3 boards = 3 independent GPIO outputs, not 6 channels. Signal GND is a reference connection, not a GPIO.
- Owner confirms two WS2812B data paths: one independent DIN GPIO per chain/zone. LED strip pixel count, revision, 5 V current budget and power-injection plan remain open. Plan a 5 V 74AHCT125/74HCT-compatible data buffer (two channels used) unless the exact strip revision explicitly guarantees 3.3 V VIH.
- Conditional owner-confirmed signal budget: 13 display/touch (shared SPI, separate CS/DC/RESET/backlight) + 3 MOSFET control + 1 conditioned ACS712 ADC + 2 WS2812B data = 19 GPIO. This fills the conservative candidate pool; no spare pin. No physical GPIO numbers are assigned.
- Important remaining blockers: exact ESP32-S3 module shield marking and DevKitC-1 PCB revision; exact 2.8-inch display/touch IC/header; MOSFET module rear-side VIN/OUT screw-terminal order and J1 pad mapping; proof of each MOSFET module's current/thermal rating and transient protection; ACS712 signal conditioning/measurement branch; WS2812B exact version, pixel count and 5 V current; final sensor/tach/flow/touch GPIO requirements.
- Matching-layout module reference: [D4184 / XY-MOS reference sheet](https://make.epfl.ch/storage/media/1426/Module_D4184.pdf). It is a visual/family reference, not a manufacturer-matched datasheet for the owner's exact boards.
- WS2812B interface evidence: [Worldsemi WS2812B V5 datasheet](https://datasheet.lcsc.com/lcsc/2106062036_Worldsemi-WS2812B-B_W_C2761795.pdf); conservative 3.3 V-to-5 V buffer guidance: [74AHCT125](https://make.cs.umass.edu/uc/level-shifters.html).
- Documentation validation after the current component/pinout/checkpoint updates is pending; verify exact-SHA Actions result before closing this session.
- LOGOS Diskusi counter: PROMPT 4/10 — NORMAL. Code Full and Build App counters remain independent.


## LOGOS hardware wiring and dual-TFT GPIO budget — 2026-12-10

- Session: IN_PROGRESS in Diskusi only. This is a requirements/design discussion; no Firmware source, GPIO implementation, flashing, device connection, load energization or physical operation is authorized or claimed.
- Repository base before this record: `main` at `6a5b3ccfb859beae54aa236e69b3435ffcc8285c`; final hardware register change commit: `cf0b2c9c752ad43501d4afbcc9769d8e00b31fe3`; recursive tree after change: 279 entries, `truncated=false`.
- Canonical record: [hardware/pinout/PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), section “Owner request — independent dual-TFT controls and peripheral GPIO budget — 2026-12-10”.
- Proposed dual-display architecture: one shared SPI bus for 2.8-inch TFT, 1.8-inch TFT and compatible SPI touch controller; keep each TFT's CS, D/C, RESET and backlight control independent. Touch retains its own CS and optional IRQ; MISO is budgeted for touch if required. The 1.8-inch display is write-only based on its inspected main header; both SD sockets remain unused.
- Conditional GPIO budget: 13 display/touch + 3 MOSFET control + 1 ACS712 ADC + 2 addressable RGB data = 19 GPIO, exactly the previously recorded conservative candidate pool when GPIO39–GPIO42 remain reserved for pad-JTAG; zero spare. Separate SPI buses for the TFTs raise the estimate to 21.
- Assumptions requiring owner/module verification: one control input per MOSFET module; two RGB lines mean two addressable data inputs; 2.8-inch touch shares compatible SPI; backlights have safe external drivers. If MOSFET boards require TRIG plus PWM separately, budget 6 rather than 3. If two RGB groups are analog/common-anode/cathode, budget up to 6 PWM outputs rather than 2.
- No physical GPIO number is assigned. Exact ESP32-S3 module marking and DevKitC-1 PCB revision, 2.8-inch TFT/touch header/IC, MOSFET input terminal topology, RGB type/voltage, ACS712 measurement branch and safe ADC conditioning remain open.
- Documentation Validation: SUCCESS — [run 48361244728](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/48361244728), job `148508066931`, exact commit `cf0b2c9c752ad43501d4afbcc9769d8e00b31fe3`; repository tests, task-slot checks, Markdown links and inventory passed.
- Next owner input: confirm whether the two RGB outputs are addressable one-wire data channels or two analog RGB groups; then inspect exact module labels/photos before final GPIO allocation.
- LOGOS Diskusi counter: PROMPT 3/10 — NORMAL. Code Full and Build App counters remain separate.

## Parent DEC-BRAIN-023 audit — LOGOS-APP-DEBUG-BUILD-004 preserved — 2026-12-07

- Audit disposition: COMPLETED / NO REBUILD. Existing Child task `LOGOS-APP-DEBUG-BUILD-004` remains COMPLETED; tasks 001/002/003 remain SUPERSEDED. The Parent audit did not create a new task, issue, dispatch or Android build.
- Live repository: `TenzoNkz/Logos-S10-App`, branch `main`, HEAD `fe108cd35003c4ce2c38977884bdbca43a57ad20`; recursive tree 279 entries, `truncated=false`.
- Exact Build App execution: run [`47372455755`](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/47372455755), job `145178660420`, terminal SUCCESS, execution SHA `b6b89cde2aa8219c07720c0a0232da0843f30e07`. All 19 substantive Flutter/Android, APK metadata, inventory, upload/download and round-trip steps were SUCCESS.
- App source/build-input parity: compare from the Build App execution SHA `b6b89cde2aa8219c07720c0a0232da0843f30e07` to current main has 8 later commits and no changes under `app/**`, Pub lock/dependency or Android build configuration paths. Later changes are workflows, policy/task documentation, evidence, status and repository contract tests. Compare from validation baseline `585e38054d376a041055c3c308b493e260e2d6e3` to current main is limited to `brain/operations/00_WORK_STATUS.md`, `brain/operations/CHAT_TRANSFER.md` and `tests/repository/test_app_workflows.py`; no App implementation or build-input drift.
- Built APK: `app/build/app/outputs/flutter-apk/app-debug.apk`; 157,838,350 bytes; SHA-256 `8a4ab4a7dd243310a5be863150494e61f9e12571e6ee66d7ae2e67d57a461feb`.
- Verified artifact: `logos-s10-ultra-debug-apk`, artifact ID `15860161922`; archive size 79,119,420 bytes; digest `sha256:f091f24d979f160ee30bd69540b5dd3cbb936ecb776dae1bc1d1196bc491bb49`; not expired on 2026-12-07; retention expires 2026-12-18T16:12:02Z. The job uploaded exactly one APK, downloaded it, confirmed size/hash and `cmp` byte-for-byte equality.
- Decision: do not rebuild. Task 004, the APK and its existing artifact evidence are preserved. The artifact is time-limited and should be retained before its expiration if the owner needs a local copy.
- Separate unresolved scope: no `.ino` firmware sketch exists; board/module identity, verified wiring/GPIO allocation, supply and protection details, thermal/hydraulic design, condensation/drainage controls, independent safety interlocks and measured physical validation remain WAITING_OWNER / BLOCKED. No firmware compile, ArduinoDroid flash, USB/serial/GPIO/device connection, BLE/Wi-Fi/OTA enablement, actuator energization or physical operation was performed.


## Parent global child execution reset — BRAIN-GLOBAL-CHILD-EXECUTION-RESET-001 — 2026-12-04

- Status: COMPLETED — Parent global reset and DEC-BRAIN-020 adoption are closed. The active Child-local Build App task below is a new dependent task based on the completed Code Full source closeout.
- Parent authority: DEC-BRAIN-019. Parent Diskusi is the global Child-Diskusi equivalent. Parent Eksekusi is global Child Code Full for exact READY Parent paths and source-level checks; it MUST NOT trigger/run Child Build App workflows, Flutter/Gradle/Android App builds or APK/AAB artifact operations.
- LOGOS-APP-REGRESSION-001 remains immutable COMPLETED Code Full evidence at exact source SHA ab8001c671ded5eca19cdf696878d79b0cd891ca. Build App tasks 001/002/003 remain SUPERSEDED. Child task LOGOS-APP-DEBUG-BUILD-004 is COMPLETED: owner issue #8 initiated the lane, its parser failure was repaired under exact scope, and Build App run 47372455755 / job 145178660420 produced and round-trip verified one Android Debug APK artifact.
- Current Child-local task slots: CODE_WORK_PACKAGE=NONE; BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004. Historical tasks 001/002/003 remain SUPERSEDED. All build/QC/artifact acceptance gates passed.

## DEC-BRAIN-021 — Parent-authorized Child App delivery adoption

- Preserve the historical LOGOS-APP-DEBUG-BUILD-004 COMPLETED record and all superseded task history; no new Build App task is created and no issue, dispatch or Build App execution is initiated by Parent Eksekusi.
- The non-publishing app-validation workflow remains owner-gated for initial Build App; ordinary pushes remain no-op. A repair push is eligible only for the same task in IN_PROGRESS, retry YES, real failure evidence, task-bound marker, exact per-commit WRITE_SCOPE diff and remaining cycle budget. The workflow queries Actions and waits for terminal Source Validation SUCCESS for the exact pushed repair SHA and successful validation job before Android packaging.
- Source Validation remains read-only and is triggered by App source and the Build App workflow path. Build App remains read-only, non-publishing, and must not create a Release path. Preserve the Android-only local simulator and all Firmware/hardware/electrical/thermal/physical-safety boundaries.
- Preserve the existing Android-only Flutter simulator and local-only behavior. ESP32-S3/Peltier identity, power/thermal/hydraulic design, Firmware architecture, GPIO allocation and physical procedures remain open and governed by local requirements/safety records. No BLE, Wi-Fi, USB, serial, GPIO, sensors, actuators, hardware, signing, release, flashing or physical operation is authorized.
- Implementation commit: `585e38054d376a041055c3c308b493e260e2d6e3` (16 allowlisted paths). Exact-SHA Flutter Source Validation: [run 47576846232](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/47576846232), job `145852010789`, terminal `SUCCESS` on `main`.
- Documentation Validation on implementation commit initially failed only because the new contract test expected `$target_sha` while the helper uses `$sha`. The assertion-only correction is commit `9480b9c756f109a7a4e084cce717bf14ca5b0baf`; [Documentation Validation run 47576952877](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/47576952877), job `145852352810`, terminal `SUCCESS`; all 64 repository tests, Markdown-link checks and the 174-file inventory passed.
- The automatic Android workflow on the implementation push was [run 47576846205](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/47576846205), job `145852010406`, terminal `SUCCESS` only because the ordinary-push no-op step ran. Every checkout, Flutter, APK-build, upload/download and artifact-verification step was `SKIPPED`; the run has zero artifacts.
- No Child task slot, issue, Build App dispatch, APK artifact, signing, Release or physical operation was changed or initiated by this Parent adoption. Task 004 remains COMPLETED; tasks 001/002/003 remain SUPERSEDED.

| Slot | Current state | Exact consumer |
|---|---|---|
| CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND — LOGOS-FW-TFT28-TOUCH-001. | Eksekusi Code Full! |
| BUILD_APP_TASK | COMPLETED — LOGOS-APP-DEBUG-BUILD-004; APK build, artifact upload/download and byte-for-byte verification passed. | Eksekusi Build App! |

### CODE_WORK_PACKAGE — LOGOS-FW-TFT28-TOUCH-001 — ST7789 / XPT2046 Open AP and Local OTA Bench Firmware

- Status: `READY_FOR_EXECUTION_COMMAND`
- Owner decision reference: Owner instruction in this conversation on 2026-12-10: create the LOGOS S10 firmware with open Wi-Fi, unauthenticated local OTA, corrected TFT SPI/data handling, enabled touchscreen and a cooperative no-fixed-delay runtime.
- Prepared date: 2026-12-10
- Target branch: main

## Objective

Create the first canonical LOGOS S10 ESP32-S3 bench firmware as exactly one Arduino `.ino` sketch. It must initialize the 2.8-inch ST7789 display, implement the photographed XPT2046 SPI touchscreen path with raw diagnostics and four-corner calibration, provide an open local Wi-Fi AP and unauthenticated local OTA, correct SPI MISO/CS ownership, and use a cooperative `millis()` scheduler with no fixed `delay()` in the main loop. The scope is a low-voltage display/touch/network test only; no power loads or other peripherals may be controlled.

## Base source

- Base SHA: `901ff72c146887a36e4ea385b1640b51720af2ea`
- Base recursive tree SHA: `5c129ea6bab314114304f24b742c912594ff6f4d`
- Recursive tree at the recorded base: 281 entries, `truncated=false`. Diskusi later added the consolidated wiring baseline and related records outside the Firmware source path; Code Full must re-fetch current `main` and the complete live tree before implementation, reconcile only compatible documentation/memory drift, and stop for any material Firmware-source or task-scope conflict.
- Current Firmware baseline: no tracked `.ino` exists under `firmware/sketches/`. The prior `LOGOS_S10_TFT28_LOCAL_WIFI_TEST.ino` is a temporary, uncommitted workspace file, not a repository source of truth. Recreate the canonical source from the requirements below; it may be inspected as a non-canonical reference only if available in the executor workspace.
- Existing App closeout/build artifacts are unrelated and must remain untouched.

## Allowed paths

Implementation source:
- ADD `firmware/sketches/LOGOS_S10_TFT28_TOUCH_TEST/LOGOS_S10_TFT28_TOUCH_TEST.ino`

Required source/navigation and durable records:
- MODIFY `firmware/README.md`
- MODIFY `firmware/sketches/README.md`
- MODIFY `docs/architecture/FIRMWARE_PLAN.md`
- MODIFY `docs/architecture/FIRMWARE_TECHNICAL_REFERENCE.md`
- MODIFY `brain/operations/CHAT_TRANSFER.md`
- MODIFY `brain/operations/00_WORK_STATUS.md`
- MODIFY `brain/memory/PROJECT_STATE.md`
- MODIFY `brain/memory/HANDOVER.md`
- MODIFY `brain/memory/CHANGELOG.md`
- MODIFY `brain/maps/REPOSITORY_UPGRADE_PLAN.md`

Only the single `.ino` is a Firmware source file. Do not add `.cpp`, `.h`, extra sketches, binary output, libraries, generated files or additional code paths.

## Explicit exclusions

- No changes under `app/**`, Pub files, Android/Gradle or Flutter code.
- No edits to hardware pin assignments, power tree, component identities or safety limits.
- No initialization or actuation of D4184 GPIO14/15/16; no Peltier, fan, pump, ACS712 or WS2812B work.
- No 1.8-inch ST7735 initialization.
- No microSD or FFat asset implementation in this first test; keep the 2.8-inch module's SD_CS inactive HIGH.
- No GitHub Online OTA, router STA connection, credentials, cloud service or release manifest.
- No new third-party library/dependency or workflow change.
- No ArduinoDroid GUI operation, flashing/upload, serial/device access, GPIO measurement, load energization or physical test by ChatGPT.
- No Firmware binary or Release publication.

## Invariants

- Preserve LOGOS S10 identity and all project-local electrical, thermal, hydraulic, condensation and physical-operation constraints.
- Target is owner-selected ESP32-S3 DevKitC-1 N16R8; exact module shield suffix (including N16R8 vs N16R8V) and physical PCB revision remain unverified.
- First compile target: Arduino-ESP32 core 3.3.5 / `ESP32S3 Dev Module`, 16 MB Flash, OPI PSRAM, 240 MHz, existing `fatflash` / 16 MB 2 MB APP + 12.5 MB FFat partition choice. This is OWNER-REPORTED from the owner's prior build log and temporary sketch README, not a physically verified board/toolchain record. Do not silently upgrade the core or partition.
- Use only the current provisional upper-bus mapping: TFT SCK GPIO12, MOSI GPIO11, MISO GPIO13, TFT CS GPIO10, TFT DC GPIO7, TFT RESET GPIO5, touch CS GPIO8, touch IRQ GPIO39 and SD_CS GPIO2. This is a source-level target; physical continuity and actual header orientation remain owner verification.
- The rear IC marking appears to read XPT2046, but controller identification is PHOTO-BASED / NOT DATASHEET-VERIFIED. Implement a clearly isolated XPT2046 path and expose raw diagnostics; do not represent touch as physically verified. If the exact controller marking/transaction behavior conflicts, stop and report rather than guessing another controller.
- SPI transactions must be serialized. Never assert TFT_CS and TOUCH_CS together. Keep SD_CS HIGH for the entire test. The shared MISO line is GPIO13; verify deselected-device behavior before any future SD activation.
- Display clock baseline is 4 MHz, SPI mode 0, MSB first. Include a bounded lower-clock comparison/fallback (2 MHz) for data-integrity diagnosis; do not claim that clock changes fix power/backlight sag.
- Open AP and unauthenticated local OTA are deliberate bench-only settings. SSID `LOGOS-S10-TEST`, no passphrase, AP IP `192.168.4.1`, local update page `/update`. The page must visibly warn that any nearby connected client may replace Firmware. Never bridge this AP to a trusted LAN or describe it as deployment-safe.
- The main `loop()` must have no fixed `delay()`; scheduled work uses wrap-safe `millis()`, bounded state steps, event/edge processing and dirty-region display updates. A display library may perform internal waits during `tft.init()`; document those rather than claiming the entire library stack is fully asynchronous.
- Owner performs any ArduinoDroid compile/flash and all physical tests manually. A source compile does not prove wiring, voltage/current compatibility, flicker resolution or touch function.

## Dependencies and preconditions

- Existing Arduino-ESP32 core APIs: `WiFi`, `WebServer`, `Update`, `SPI`, `Preferences`.
- Existing display libraries: Adafruit GFX and Adafruit ST7735/ST7789. Implement XPT2046 transactions directly with `SPI.h` unless the installed toolchain already provides a verified compatible driver; do not add a package.
- The test needs the 2.8-inch TFT's SPI SCK/MOSI/MISO/T_CS/T_IRQ pads connected according to the provisional map. The touch path will not work if T_DO/MISO is not wired to GPIO13.
- Read-only wiring authority: [hardware/WIRING_FINAL_BASELINE.md](../../hardware/WIRING_FINAL_BASELINE.md). Follow its current 20-GPIO allocation and electrical boundaries. This baseline is not in the firmware task's write scope and must remain unchanged by the implementation. The first bench sketch remains limited to the 2.8-inch TFT/touch/open AP/local OTA and keeps SD_CS inactive; no load/actuator GPIO may be initialized.
- Confirm VCC/backlight ratings and 3V3 regulator current margin before the owner energizes the display. Those ratings remain unverified; source changes cannot correct an inadequate or fluctuating supply.
- Exact ESP32-S3 module suffix/PCB revision and exact touchscreen IC remain owner verification gates before any flashing/physical test. Their uncertainty does not prevent source drafting or generic ESP32-S3 target compilation.
- Use the local temporary sketch only as a non-canonical reference; it already contains open AP and local OTA but has no touch reader, MISO routing or calibration.

## Implementation outline

1. Create the one canonical sketch at the exact path above. Configure the board, pins and display in one small, explicit configuration section. Keep every non-test device pin untouched.
2. Initialize SPI with SCK=12, MISO=13 and MOSI=11. Initialize the ST7789 at 240x320, rotation consistent with the existing TFT orientation, SPI mode 0 and 4 MHz. Add a visible color-bar / border / corner-pixel diagnostic page to expose image-data corruption.
3. Implement XPT2046 acquisition on T_CS=8 and T_IRQ=39 using a separate conservative `SPISettings`, explicit begin/end transaction and CS cleanup on every path. Sample bounded X/Y values, reject invalid/outlier samples, provide raw coordinates/status and avoid simultaneous TFT/touch/SD selection.
4. Implement a four-corner calibration flow with raw min/max or a four-point affine mapping appropriate to the selected rotation. Persist validated calibration through `Preferences`; if no calibration exists, expose raw touch diagnostics and a clear calibration path instead of inventing calibrated coordinates. Add debounce and press/release edge handling so one physical tap produces one event.
5. Add an on-screen touch-test view showing touch-down state and coordinates. Expose the same raw/calibrated status, calibration command and display test controls from the browser dashboard.
6. Start AP-only mode with no password. Serve the local dashboard and local OTA page at `/update` without user/password authentication. Preserve upload progress/error handling, `Update.begin/write/end` checks, abort/error handling and safe restart; show the explicit open-OTA warning. Do not start STA or GitHub Online OTA.
7. Use a cooperative scheduler: service HTTP/OTA, touch sampling, gesture events, animation/telemetry and dirty-region drawing through independent `millis()` deadlines. Do not redraw the full display on every loop pass. Do not use fixed `delay()` in `loop()`.
8. Update only the exact documentation/navigation/memory paths above. Keep one current Firmware sketch and leave all actuator control and full-system hardware functionality outside this test.

## Acceptance criteria

- The active CODE_WORK_PACKAGE is the sole authorization; the linked build task remains unchanged.
- Exactly one canonical `.ino` exists under `firmware/sketches/LOGOS_S10_TFT28_TOUCH_TEST/`, and its basename matches the directory name. No additional Firmware source file or binary is committed.
- Source visibly configures open AP-only Wi-Fi, no AP password, no OTA username/password, SSID `LOGOS-S10-TEST`, dashboard URL and `/update` route. UI includes the open-OTA bench-only warning.
- SPI initialization routes MISO to GPIO13. TFT_CS, TOUCH_CS and SD_CS initialize inactive HIGH; no two chip selects are ever active together. No SD transaction or non-test peripheral initialization occurs.
- Touch code includes XPT2046 command transactions, bounded sample/filter logic, raw X/Y diagnostics, PENIRQ/press-release handling, four-corner calibration and validated persistence. When physical hardware is available, corner taps must produce changing raw readings and correctly mapped calibrated coordinates; this is OWNER-BENCH-VERIFIED only after the owner supplies results.
- Display color bars/border/corner markers render without software-driven periodic full-screen flashing. 4 MHz baseline and 2 MHz fallback are source-configurable and reported in diagnostics.
- Main `loop()` contains no `delay()`; timed work uses `millis()` state machines/deadlines and dirty-region rendering. Document any initialization waits internal to the Adafruit driver.
- No GPIO14/15/16/17/18, GPIO1, GPIO4/6/9/40/41 or other non-test output is initialized or toggled.
- Run a compile for the stated Arduino-ESP32 3.3.5 / ESP32-S3 / OPI / 16 MB / fatflash target only if a matching compiler/toolchain is actually available. Record the exact command, board/partition settings, output binary size and whether it fits the 2 MB OTA app slot. If the environment lacks that toolchain, record COMPILE NOT RUN with the exact blocker; do not substitute a different core or claim success.
- Run repository Documentation Validation and task-slot validation on the final commit if the workflow path filter applies. Record exact final SHA/tree, workflow run/job/step result, full diff, changed-file read-back and compile evidence.
- Keep all unperformed touch, flicker, voltage, wiring and physical acceptance explicitly NOT RUN / WAITING_OWNER. Do not claim that software alone fixed a power/backlight fault.

## Required evidence

- Exact final commit SHA and recursive tree SHA (`truncated=false`).
- Exact changed paths and complete base-to-final diff, with one `.ino` source only.
- Exact `.ino` blob read-back and all required docs/index/memory read-backs.
- Compiler/toolchain version, board/FQBN, PSRAM/Flash/partition settings, command, output size and 2 MB slot fit result; or COMPILE NOT RUN with blocker.
- Static evidence for no fixed delay in `loop()`, no forbidden actuator/peripheral initialization, correct MISO/CS and no overlapping SPI selects.
- Exact repository validation/Actions run and successful job/step IDs where applicable.
- Known limitations: unverified board suffix/revision, visual-only XPT2046 identification, physical continuity, TFT VCC/backlight ratings, 3V3 current margin, MISO high-impedance behavior and all physical tests.

## Stop conditions

- Live main or relevant source/base tree differs materially from the recorded base; re-fetch and reconcile only compatible metadata drift, otherwise stop.
- Implementation requires any path outside the exact allowlist, a new dependency, a second sketch/source file, altered pin map, new peripheral or a broader product feature.
- Exact board/module evidence or pinout conflicts with the selected test target; do not invent a pin or voltage.
- The touch IC marking or protocol conflicts with XPT2046; do not label another controller as XPT2046 or claim touch support.
- The actual TFT VCC/backlight input rating or available 3V3 supply is unsafe/unknown at the point of owner physical operation; stop physical use and request verification.
- The installed Arduino-ESP32 package/compiler does not match the owner-reported 3.3.5 target; do not silently upgrade, downgrade or change partition settings.
- A compile failure is not repaired by weakening safety, deleting diagnostics, expanding scope or switching unapproved toolchains.
- Any request for ChatGPT to connect a device, open serial, operate ArduinoDroid, flash/upload, toggle loads, energize the system or perform a physical test.
- Any request to make the unauthenticated AP/OTA deployment-safe without a separate security decision.

## Rollback / containment

Revert only this task's exact implementation/documentation commits if a source regression is found. Preserve the previous tracked Firmware state (no sketch) and all historical review records. Do not erase Flash, NVS, FFat or OTA data. The owner must de-energize/disconnect the test hardware if physical symptoms worsen; no remote GPIO or actuator rollback is provided by this sketch.

## Dispatch and dependent task

This package is READY for the dedicated `Eksekusi Code Full!` conversation only. Send its complete canonical starter from `brain/operations/CHAT_TRANSFER_PROMPTS.md` as one message; that executor must re-fetch the live base and all scoped blobs before writing. No BUILD_APP_TASK follows a Firmware-only task.

### BUILD_APP_TASK — LOGOS-APP-DEBUG-BUILD-004 — Non-publishing Android Debug APK

- Status: `COMPLETED`
- Objective: Run the guarded non-publishing Android Debug APK build and the complete Flutter/Android QC gates against the exact completed Code Full source revision; upload one APK artifact and verify its SHA-256 and byte-for-byte round trip.
- Build authorization mode: DEPENDENT_CODE_FULL_BUILD
- Source closeout type: CODE_FULL_COMPLETED
- Owner authorization reference: Owner instruction on 2026-12-04 to restore the Child Build App lane, followed by the explicit owner instruction to repair all blockers through APK completion after run 47368635958 failed. The linked source authority remains completed Code Full task LOGOS-APP-REGRESSION-001 at exact source SHA ab8001c671ded5eca19cdf696878d79b0cd891ca.
- Parent package ID: NOT APPLICABLE — dependent Code Full build.
- Parent package status: NOT APPLICABLE — dependent Code Full build.
- Parent package READY evidence at authorization: NOT APPLICABLE — dependent Code Full build.
- Parent allowlisted App path(s) and operation(s): NOT APPLICABLE — dependent Code Full build; source authority is the completed linked Code Full task.
- Code Full task ID: LOGOS-APP-REGRESSION-001
- Code Full closeout status: COMPLETED
- Code Full implementation SHA: ab8001c671ded5eca19cdf696878d79b0cd891ca
- Code Full recursive source tree SHA: 9297f4b9fa82ad1d6c239c50c7a0406f791c10f3
- Exact source SHA: ab8001c671ded5eca19cdf696878d79b0cd891ca
- Exact recursive source tree SHA: 9297f4b9fa82ad1d6c239c50c7a0406f791c10f3
- Source Validation run/job/result: 47058826393 / 144088908336 / SUCCESS
- Source Validation exact SHA: ab8001c671ded5eca19cdf696878d79b0cd891ca
- Source closeout evidence: Completed Code Full task LOGOS-APP-REGRESSION-001 changed only app/test/widget_test.dart (+382 / -42); exact source commit/tree and full repository tree were read back; Source Validation run 47058826393 / job 144088908336 completed SUCCESS on the exact source SHA with Flutter 3.50.1, Dart 3.14.0, locked Pub, formatter, analyzer, inventory and 15/15 Flutter tests. Compare from this source commit to current main contains 27 later commits and no app/** changes; the Build App workflow independently verifies source ancestry and exact tree SHA.
- Environment: GitHub-hosted ubuntu-24.04; Java 17; Flutter stable 3.50.1; Dart 3.14.0; standalone material_ui 1.11.1; enforce the committed Pub lockfile.
- Trigger: Initial owner-authored issue #8 was created by `TenzoNkz` with the exact required title/body and its `opened` event was consumed by run `47368635958` (failed before Flutter setup). Continue only through the task-marked repair push with the exact marker below; do not create a duplicate issue. The original trigger format was:
  ```text
  LOGOS_BUILD_APP_TRIGGER_V1
  TASK_ID=LOGOS-APP-DEBUG-BUILD-004
  EXPECTED_SOURCE_SHA=ab8001c671ded5eca19cdf696878d79b0cd891ca
  ```
  If an identical open trigger issue already exists and its opened/reopened event has been consumed, do not create a duplicate; use owner-only `workflow_dispatch` on `main` with `task_id=LOGOS-APP-DEBUG-BUILD-004` and `expected_source_sha=ab8001c671ded5eca19cdf696878d79b0cd891ca`. If the connector cannot create an issue as the repository owner, use the same owner-only dispatch fallback. Code Full pushes and ordinary App pushes never initiate the initial build.
- Exact build scope: COMPLETED — exact task/source/tree/provenance verified; locked Pub, formatter, fatal analyzer, Flutter tests, inventory, Android Debug APK build, upload, download and file-count/size/SHA-256/byte-for-byte comparison all passed.
- Acceptance: The exact source/tree and linked Source Validation run/job pass preflight; all locked dependency, formatter, analyzer, Flutter test, inventory and Android Debug APK steps reach terminal SUCCESS; exactly one non-empty artifact is uploaded and downloaded; its size, SHA-256 and complete bytes match the built APK; no release, signing, device or physical operation is performed.
- Expected artifact: `logos-s10-ultra-debug-apk`; `app/build/app/outputs/flutter-apk/app-debug.apk`; exactly one non-empty file; 14-day retention; record artifact size and SHA-256 and require byte-for-byte round-trip equality.
- WRITE_OBJECTIVE: Repair the Build App preflight parser so slash-containing task field names are extracted safely, correct repair-base ancestry validation for a task authorized after source-closeout metadata drift, and add a regression test for the parser. Do not alter App product behavior or dependencies.
- WRITE_SCOPE: MODIFY .github/workflows/app-validation.yml; MODIFY tests/repository/test_app_workflows.py
- REPAIR_BASE_SHA: 0537ce185a2ec176d27bbe92881a424c8bc81c90
- MAX_REPAIR_CYCLES: 3
- REPAIR_RETRY_ENABLED: NO
- REPAIR_COMMIT_MARKER: LOGOS-BUILD-APP-REPAIR-004
- Failing step record: NONE
- Historical failing step: run 47368635958 / job 145165208736; preflight field parser failed on `Source Validation run/job/result` with `sed: -e expression #1, char 32: unknown option to 's'`; fixed by the task-marked repair commit and regression coverage before successful run 47372455755.
- Exclusions: No changes outside WRITE_SCOPE; no App feature or product-behavior changes; no dependency/lockfile changes; no Firmware, hardware, BLE, Wi-Fi, USB, serial, GPIO, sensor, actuator, emulator/device or physical operation; no secrets, signing credentials, production release, AAB, store upload or publication.
- Stop conditions: Any task/checker mismatch; exact source/tree or ancestry mismatch; missing or non-success Source Validation run/job; failed dependency/formatter/analyzer/tests/inventory; failed Android Debug APK build; missing/extra/empty artifact; APK identity or artifact SHA/byte mismatch; request for any unlisted write or excluded operation.
- Required evidence: Exact source SHA/tree; linked Code Full task closeout; Source Validation run/job/steps; Build App workflow run/job/step terminal states; Java/Flutter/Dart versions; dependency, formatter, analyzer, test and inventory results; APK path, size and SHA-256; artifact name, count, retention and byte-for-byte round-trip verification.
- Build App workflow run/job/result: 47372455755 / 145178660420 / SUCCESS — https://github.com/TenzoNkz/Logos-S10-App/actions/runs/47372455755.
- Build App execution SHA: `b6b89cde2aa8219c07720c0a0232da0843f30e07`; exact App source commit remained `ab8001c671ded5eca19cdf696878d79b0cd891ca` with recursive source tree `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`.
- Toolchain: GitHub-hosted Ubuntu 24.04; OpenJDK 17.0.21.1; Flutter 3.50.1 stable; Dart 3.14.0.
- QC results: locked Pub PASS; Dart formatter PASS; `flutter analyze --fatal-infos` PASS; Flutter unit/widget tests PASS; repository inventory PASS; Android Debug APK build PASS.
- APK: `app/build/app/outputs/flutter-apk/app-debug.apk`; 157838350 bytes; SHA-256 `8a4ab4a7dd243310a5be863150494e61f9e12571e6ee66d7ae2e67d57a461feb`.
- Artifact: `logos-s10-ultra-debug-apk`, ID `15860161922`, archive size 79119420 bytes, digest `sha256:f091f24d979f160ee30bd69540b5dd3cbb936ecb776dae1bc1d1196bc491bb49`, expires 2026-12-18; exactly one APK was re-downloaded; size/SHA-256 matched and byte-for-byte comparison PASS.
- Emulator/device interaction, production signing, release publication and physical validation: NOT RUN / NOT AUTHORIZED.


### Parent reset evidence
- All three numbered Child starters are pointer-only and begin with exact bare command tokens.
- The task-slot checker validates exact task paths/operations, WRITE_OBJECTIVE/WRITE_SCOPE, run-only NONE tasks, repair base, marker, retry evidence and cycle cap.
- The Child Build App workflow remains owner-gated and non-publishing; it performs no repository writes itself. Ordinary pushes do not run App-build gates unless a task-marked repair commit is in progress.
- DEC-BRAIN-020 adoption: Code Full App pushes run `.github/workflows/app-code-validation.yml` as source-quality CI only. Initial APK creation used owner-authored issue #8 in the Child Build App lane; the preflight fix then used only the exact task-marked repair push, and the final Build App workflow passed on run 47372455755. Ordinary pushes remain no-op for APK creation; task 004 is COMPLETED; tasks 001/002/003 remain superseded.
- Previous checkpoint contents and all old task packets below are retained as historical evidence only; they do not authorize current work.

## Owner-directed Build App end-to-end self-repair model — 2026-12-04

- Status: OWNER-DIRECTED DESIGN INTENT — captured for policy/workflow formalization; NOT YET IMPLEMENTED. No new task is authorized by this discussion.
- Owner clarification: Diskusi remains the discussion/requirements/decision lane. Eksekusi Code Full remains the dedicated general implementation lane. Eksekusi Build App must be an autonomous App implementation-repair + build + QC + artifact lane within one BUILD_APP_TASK, not merely a compiler or read-only checker.
- Required behavior: consume one exact READY BUILD_APP_TASK; run dependency/format/analyzer/test/source gates; diagnose a failing App gate; when the root cause is a task-relevant App source, App test or explicitly permitted App build-configuration defect, repair the root cause itself, preserve/add regression coverage, commit the repair with task provenance, rerun source validation and Android build/QC, and continue until all acceptance gates and artifact integrity checks pass or a genuine out-of-scope/owner-only blocker is reached. Do not return an ordinary fixable App code/build defect to Code Full solely because the defect is in source code.
- Code Full remains the route for separately requested App features, planned refactors, broader implementation work, Firmware, and repository implementation tasks outside the active Build App repair objective. Build App repair must not become permission to add features or reinterpret product requirements.
- One-command target: one owner Build App dispatch starts the task; all in-scope diagnosis, repair, validation, retries and APK/artifact verification occur within that task lifecycle, without asking the owner to manually shuttle each ordinary App build defect to another chat.
- Required governance work before operational adoption: reconcile MASTER_POLICY, OPERATING_MODEL, CHAT_RULES, README/AGENTS, Build App starter, BUILD_APP_TASK template, task-slot checker, GitHub Actions workflow and verification tests. Define a repair envelope broad enough for relevant App source/tests/configuration while retaining exact auditable path/operation scope; define a retry policy that does not stop at the first fixable error; preserve commit markers, source SHA/tree provenance, regression protection, and full diff/read-back.
- Current-policy gap: the existing task-scoped WRITE_OBJECTIVE/WRITE_SCOPE mechanism can support bounded repair in principle, but the current narrow packet scope and 1–3 repair-cycle cap do not yet guarantee the owner's intended end-to-end self-repair behavior. The exact permitted path classes, cycle policy and stop conditions require formal reconciliation before a future task is marked READY.
- Non-negotiable exclusions remain: no unapproved dependency/lockfile change, secrets or permission escalation, production signing/release/publication, Firmware, BLE/network/hardware/GPIO, ArduinoDroid, device/serial access, load energization or physical operation. A dependency, design, owner-decision or external-environment blocker must be reported honestly rather than bypassed.
- Existing task state is unchanged: CODE_WORK_PACKAGE=NONE; BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004. Do not revive tasks 001/002/003 or reuse task 004. No workflow/build was dispatched by this discussion.

### Transfer starter alignment — 2026-12-07

- The three canonical Child starters in `brain/operations/CHAT_TRANSFER_PROMPTS.md` were normalized to the shared Parent/JE/LOGOS structure: exact bare command first, repository/branch, fresh-chat counter, canonical READ pointers, role-specific CONTINUE rules, cold-start recovery from live `main` and task slots, and independent counter thresholds.
- No LOGOS task, issue, workflow, build, artifact or Release state changed. `CODE_WORK_PACKAGE=NONE`; `BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004`; tasks 001/002/003 remain SUPERSEDED. Preserve the existing verified APK/artifact and do not rebuild or dispatch from a starter.
- LOGOS has no approved production Release workflow. The local-only simulator and all Firmware, hardware, BLE/Wi-Fi/OTA, electrical, thermal, hydraulic, GPIO and physical-safety boundaries remain unchanged.

### Transfer starter validation closeout — 2026-12-07

- The first two Documentation Validation runs (`47693635535` / job `146221537316`, and `47693698514` / job `146221740703`) failed only at `Validate task slots, packet IDs and executor starters`: the checker requires the literal `WRITE_OBJECTIVE/WRITE_SCOPE` phrase in the Build App starter. Repository unit tests passed on both commits; later link/inventory steps were skipped due to the task-slot gate.
- Corrected the starter with the exact canonical `WRITE_OBJECTIVE/WRITE_SCOPE` contract token in commit `cf2c657f13bfc659a2b6442ad0c4de443c638584`.
- Final exact-HEAD Documentation Validation run `47693784010` / job `146222010181` reached terminal SUCCESS. Repository checker tests, task-slot validation, Markdown links and tracked-file inventory all passed.
- LOGOS task state is unchanged: `CODE_WORK_PACKAGE=NONE`; `BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004`; tasks 001/002/003 remain SUPERSEDED. No build or Release was triggered.

## DEC-BRAIN-032 — role-specific ChatGPT prompt budget

| ChatGPT conversation role | Maximum | Lifecycle |
|---|---:|---|
| `Diskusi!` | 10 | 1–7 NORMAL; 8 WARNING; 9 TRANSFER REQUIRED; 10 LIMIT REACHED / close |
| `Eksekusi Code Full!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |
| `Eksekusi Build App!` | 5 | 1–3 NORMAL; 4 WARNING / complete handoff; 5 LIMIT REACHED / close |

`Diskusi!` starters remain `COUNTER: 1/10`; `Eksekusi Code Full!` and `Eksekusi Build App!` starters are `COUNTER: 1/5`. Counters are independent per conversation and never reset, truncated or borrowed on adoption. The local Logos-S10-App Agent counter stays monotonic and uncapped. Task slots, `LOGOS-FW-TFT28-TOUCH-001` READY packet, Build App 004 COMPLETED evidence, artifact `15860161922`, ESP32-S3 Firmware, electrical/thermal/hydraulic and physical-safety controls are unchanged.

<!-- ACTIVE_CHECKPOINT_END -->

## Historical checkpoint archive — non-authorizing

## Parent global execution-lanes adoption — BRAIN-GLOBAL-EXECUTION-LANES-001 — 2026-12-03

- Status: IN_PROGRESS — DEC-BRAIN-017 is being adopted in LOGOS under the Parent global work order; no duplicate Child approval or local READY slot is required for its exact 27 MODIFY paths.
- All Child roles have full-repository read access. Diskusi owns decisions, approved task packets and durable memory; Code Full owns task-scoped implementation; Build App performs Flutter/Android QC and bounded build-blocking repairs within the task's exact REPAIR_ALLOWLIST and MAX_REPAIR_CYCLES (default 3).
- Source Validation remains SUCCESS — run 47058826393 / job 144088908336 on source ab8001c671ded5eca19cdf696878d79b0cd891ca; Documentation Validation remains SUCCESS — run 47080385701 / job 144162471238 on the original main SHA 7268d6cdb1658d599996066acc3718edb47655b1. The stale PENDING status is being reconciled.
- LOGOS-APP-REGRESSION-001 remains COMPLETED. LOGOS-APP-DEBUG-BUILD-001 and LOGOS-FLUTTER-REBUILD-001 remain SUPERSEDED. LOGOS-APP-DEBUG-BUILD-002 is being superseded by LOGOS-APP-DEBUG-BUILD-003 with the same non-publishing Debug APK/QC/checksum/artifact round-trip objective plus bounded App/build repairs.
- Task 003 is initially DRAFT. It remains untriggered until checker/workflow/documentation contract validations on exact SHA pass; any later Build App execution still needs the owner-authored task-003 trigger. No APK or build artifact is claimed.
- Historical old Build App trigger issues and run outcomes remain evidence; no issue has been created, closed, or triggered by this migration.

## Parent GitHub Actions parity closeout — 2026-12-02

- Parent package: `BRAIN-LOGOS-GITHUB-ACTIONS-PARITY-001`; implementation completed within its exact allowlist.
- Existing Flutter project preserved under `app/**`; no bootstrap, project recreation, dependency upgrade, package identity change, Android runner regeneration, Firmware, hardware, production signing or release operation occurred.
- Source repair: only `app/lib/screens/control_screen.dart` was changed for the two formatting adjustments reported by pinned Dart formatter 3.14.0. No source behavior or UI feature was changed.
- Source Validation: SUCCESS — run `46879212450`, job `143453503063`, exact App source SHA `8971e6c0da2e45de11ea2b11769c8547a776c83e`; dependency lock, formatter, analyzer, Flutter tests, inventory and the final enforcement gate all succeeded. Flutter analyzer reported no issues; all Flutter tests passed. Toolchain: Java 17, Flutter 3.50.1, Dart 3.14.0.
- Workflow contract regression suite added at `tests/repository/test_app_workflows.py`; its 7 tests run within the repository checker suite. Documentation Validation run `46879344783`, job `143453908473`, exact SHA `2b10db4f72f41123766ace1721a88631691fded4`: all 32 repository checker tests, task-slot validation, Markdown links (126 files), and tracked inventory (174 files) passed.
- Source Validation now runs its quality gates independently and publishes a summary; Build App workflow checks out the exact requested source SHA only after proving it is an ancestor of main, then performs debug-APK-only build and artifact round-trip verification. Build App itself has NOT RUN; no APK/artifact is claimed.
- Download artifact action pin `actions/download-artifact@9000827ccba6bdab643e8b6fd33ac0654aef8333` is the verified immutable v8.0.2 release commit.
- Build App remains strictly read-only: any source/configuration/test/workflow/documentation defect returns to Code Full. The obsolete app-absent bootstrap package remains superseded.

## Owner alignment execution addendum — 2026-12-02

- Repository common-path skeleton adopted from Parent Brain. LOGOS App remains under `app/**`; no bootstrap or replacement project is permitted.
- `LOGOS-FLUTTER-REBUILD-001` is SUPERSEDED: its required `app/`-absent precondition is false because Flutter source already exists. It must not be dispatched or bootstrapped again.
- Previous Source Validation run #46728627595 failed only because `app/lib/screens/control_screen.dart` needed formatter output. The current App source repair and exact-SHA Source Validation closeout are recorded immediately above.
- At that checkpoint stage, `CODE_WORK_PACKAGE = NONE` after the completed Parent-authorized source-validation package; this did not represent a Code Full implementation closeout. The standalone Build App task below was owner-authorized at that time for its named task ID and source SHA, but it was superseded by the owner's 2026-12-03 Code Full-first instruction and is no longer current authorization.
- Child Diskusi excludes only `app/**` and `firmware/**`; Code Full has task-scoped full-repository writes; Build App is repository read-only with no repair exception.
- No firmware sketch is created; unresolved hardware, thermal, electrical and physical safety items remain open.
## Workflow alignment addendum — 2026-11-30

- **Prefix-free command adoption — 2026-11-30:** active dispatch values are now the bare exact tokens `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!`. No command prefix is used in any active command or starter. Historical checkpoint records below the active markers remain unchanged.

- Parent Brain architecture/transfer policy adopted: ecc80aa5c8d7c18644fb61c485de17e180ba7b86 (DEC-BRAIN-013/014).
- Child Diskusi may directly change ordinary repository files and non-App/non-Firmware code, but must not modify App or Firmware implementation source.
- New-work sequence: Diskusi prepares CODE_WORK_PACKAGE; Code Full implements approved Flutter App and Firmware .ino source and closes at an exact SHA; Code Full then issues BUILD_APP_TASK for the App build/QC and read-only build/QC. Build App is read-only and may not repair any repository file.
- The three transfer starters now use REPOSITORY_LOAD_MANIFEST.md to recursively load live role folders. Mutable project facts and hardware specifications remain in canonical LOGOS records rather than prompts.
- Firmware deliverable is one .ino sketch whose folder and file basename match; the owner compiles it manually in ArduinoDroid. No ChatGPT compile, flash or physical test is claimed.
- Superseded Build App dispatch: the owner explicitly requested a Code Full-first sequence on 2026-12-01 after a fresh Build App starter could not consume the already-IN_PROGRESS task. LOGOS-FLUTTER-001 is no longer an active dispatch; its source baseline and failed CI evidence are retained in APP_BUILD_REPORT.md and Git history. It is replaced by the bounded CODE_WORK_PACKAGE below.
- SUPERSEDED: the previous CODE_EXECUTION_TASK / APP_EXECUTION_TASK aliases and Eksekusi Code! / Eksekusi App! topology are no longer active. Current task-slot authority is CODE_WORK_PACKAGE and BUILD_APP_TASK.

## Workflow validation closeout — 2026-11-30

- Governance/transfer implementation commit: 03ffd1a355c3b68ca140d0aadd61d67449587197.
- Inventory repair commit: a882eeea4dd39ce6db6961d712b86acba0b97300; added the new REPOSITORY_LOAD_MANIFEST.md path to REPOSITORY_UPGRADE_PLAN.md and reconciled the current App task and transfer description.
- First Documentation Validation run 46430851357 failed only because the new manifest lacked an inventory row. The 12/12 checker tests and Markdown validation for 71 files had passed in that run.
- Final Documentation Validation: SUCCESS — run 46431439220, job 141891975587, exact head SHA a882eeea4dd39ce6db6961d712b86acba0b97300; Python 3.12.3; 12/12 checker tests; Markdown validation passed for 71 files; tracked-file inventory passed for 77 files.
- This is repository documentation/inventory evidence only; it is not an Android App build, Firmware compilation or physical validation.
- Historical workflow closeout only. Current task-slot values are recorded in the latest active checkpoint below; do not use archived task values for dispatch.


## Active checkpoint — LOGOS-REQ-003 — HANDSET WTC + POWER PATH + OWNER BOM — REQUIREMENTS OPEN

| Field | Current value |
|---|---|
| Checkpoint ID | LOGOS-REQ-003 |
| Current workspace | DISKUSI — owner requirement recorded; requirements discovery remains open |
| Project phase | SYSTEM REQUIREMENTS — handset cooling target and WTC concept are OWNER-DEFINED; thermal design basis remains incomplete |
| Owner input | Handphone WTC target; two TFTs on ESP32-S3. Owner confirms NO microSD use. Actual 1.8-inch SPI TFT photos show main 8-pin header LED/SCK/SDA/A0/RESET/CS/GND/VCC; owner is considering fully separate SPI/pins per screen. 2.8-inch ST7789 touchscreen still in transit; exact header pending. Existing proposed supply: 140 W USB-C EPR → 13 V buck (NOT APPROVED for nominal 12 V TEC/fans), MP2315 9 V pump / 5 V RGB / 5 V logic-display; two nominal 12 V pumps owner-reported fast at 5 V and hydraulically parallel; D4184 switch/PWM is proposed only |
| Evidence class | Owner-defined no microSD decision. 1.8-inch main header labels: SOURCE-INSPECTED owner photos; ST7735 is OWNER-REPORTED; SDA=MOSI and A0=D/C are interface interpretation from SPI module labels; supply range/backlight current/logic tolerance not verified. Separate SPI buses: OWNER-ASKED OPTION, not selected. 2.8-inch header/touch IC: NOT VERIFIED pending delivery. Power chain/13 V/9 V/5 V remain OWNER-PROPOSED; 12 V pump label and 5 V operation OWNER-REPORTED; hydraulic parallel OWNER-DEFINED |
| Candidate external heat path | Phone exterior/case interface → external cold plate or water block → sealed circulating coolant → Peltier cold-side heat exchanger → hot-side heat-rejection assembly. HYPOTHESIS ONLY; not an approved topology. |
| Relevant requirement | `SYS-011` added as OWNER-DEFINED — external WTC cooling for a handphone; design and verification remain open |
| Component record | `IFC-001` added as a category placeholder for a handset-to-coolant thermal interface; NOT SELECTED |
| Safety impact | Handset leakage/condensation `RISK-011`, pump/parallel-flow risks `RISK-021/022`, and boot/peripheral GPIO conflict `RISK-023` are OPEN. Coolant remains sealed and isolated. |
| Remaining owner inputs | ESP32 module shield marking and DevKitC-1 PCB revision; 2.8-inch display front/back and full header labels once delivered, touch controller identity and logic/power levels; verify 1.8-inch VCC and LED current/logic levels against module documentation; Peltier physical marking/datasheet; 12 V fan model/pin count/current/PWM; both pump models and final-loop flow/current; MP2315/D4184 board variants; charger/decoy/EPR cable/main-buck identity; RGB type/count; pump manifold/check-valve pressure loss. Phone model remains deferred until handset thermal design. |
| Other unresolved evidence | 2.8-inch TFT/touch header map and logic/power levels; final decision shared SPI versus independent SPI2/SPI3 buses; ESP32 module suffix/PCB revision; boot strap, Octal-memory, USB/UART/JTAG and onboard LED reservations; complete GPIO count for MOSFET, ADC, temperature/flow sensing, fan tach/PWM and RGB; remaining power/fluid-loop and protection identities. microSD is not used. |
| Power-path estimate | 28 V × 5 A = 140 W maximum input. At 86–95% assumed main-buck efficiency, calculated output is 120.4–133 W; at 13 V this is 9.26–10.23 A TOTAL shared by all branches. A fixed-resistance illustration from 12 V / 8 A would estimate 13 V / 8.67 A / 112.7 W for the TEC, leaving only 7.7–20.3 W for all other loads and losses; this is NOT a TEC operating-point prediction. 13 V is 8.3% above nominal 12 V for TEC/fans and is NOT APPROVED. Recommended design basis remains 12 V until exact datasheets justify otherwise. |
| Component-level constraints | 1.8-inch 8-pin header has 6 signals (LED/SCK/SDA-MOSI/A0-D-C/RESET/CS) plus VCC/GND; no MISO on visible header. Its SD pads are unused. Shared bus plus touch/no SD: estimate 10–13 GPIO; separate SPI2/SPI3 per display: estimate 14–15 GPIO after 2.8-inch touch header arrives. ESP32-S3 has independent GP-SPI hosts SPI2 and SPI3; SPI0/1 are internal flash. Keep GPIO0/3/45/46 (straps), 33–37 (Octal memory), 19/20 USB, 43/44 UART0, onboard LED pin (GPIO48 initial / GPIO38 v1.1) reserved; 39–42 for JTAG as required. No GPIO map approved. |
| Execution state | Structural validation SUCCESS at 5ece04b0704725204e85ee96f087ebee3a28fd79; CODE_WORK_PACKAGE = SUPERSEDED — LOGOS-FLUTTER-REBUILD-001; BUILD_APP_TASK = NONE |
| Power-path / BOM documentation commits | Earlier power path: `d0de3661` POWER_TREE; `7666b431` COMPONENT_REGISTER; `5ef8e7a3` POWER_THERMAL_DESIGN; `fd58238d` architecture; `93096c81` safety. Owner BOM: `1f87d058` COMPONENT_REGISTER; `b2fadde5` POWER_TREE; `346b4592` POWER_THERMAL_DESIGN; `4f74c18c` safety; `fc5bef40` PROJECT_STATE; `bb0d50c9` HANDOVER; `b5c8d4d7` / `8eaa265e` ESP32-S3 input wording. Latest 13 V/pump/PWM review: `5683ded8` COMPONENT_REGISTER; `6effcd01` POWER_TREE; `06b3db0d` POWER_THERMAL_DESIGN; `c011b1b8` SYSTEM_ARCHITECTURE; `9aae9a46` safety; `ad8a1740` PROJECT_STATE; `d587f15d` HANDOVER; `4decd3c4` checkpoint; `3ad4995b` TEC/fan PWM references; `ef7e7ba1` PROJECT_STATE pump/13 V reconciliation; `939e5fbf` COMPONENT_REGISTER pump clarification; `43084d67` POWER_TREE parallel pump/9 V clarification; `d3bd75b6` POWER_THERMAL_DESIGN pump analysis; `0b27f134` architecture; `b970a91c` RISK-021/022; `08f47d0f` PROJECT_STATE; `0af64339` HANDOVER; pump-voltage/hydraulic-parallel clarification: `939e5fbf` COMPONENT_REGISTER; `43084d67` POWER_TREE; `d3bd75b6` POWER_THERMAL_DESIGN; `0b27f134` SYSTEM_ARCHITECTURE; `b970a91c` RISK-021/022 and exact CI evidence; `08f47d0f` PROJECT_STATE; `0af64339` prior HANDOVER; `e017e451` checkpoint; `eb6034af` CHANGELOG; `3a3fec5f` COMPONENT_REGISTER owner 5 V observation; `3d55eb28` POWER_TREE; `293465e8` POWER_THERMAL_DESIGN; `aa29958e` SYSTEM_ARCHITECTURE; `81171b60` RISK-021 refinement; `4c6ea270` PROJECT_STATE; `5758b853` HANDOVER. |
| Documentation Validation | SUCCESS — run `46299189350`, job `141459947145`, exact SHA `3630d1858e2a08c529f1391af1a45a948b45657e`; logs confirm checkout of the exact revision, Python 3.12.3, 12/12 checker unit tests, Markdown validation for 69 files and tracked inventory validation for 75 files. This revision includes the 1.8-inch photo-inspected header, no microSD decision, revised 10–13 GPIO shared-bus / 14–15 GPIO separate-SPI estimate, and the final cleanup marking SD inactive. Later PROJECT_STATE/HANDOVER/checkpoint/CHANGELOG/00_WORK_STATUS-only updates are excluded by workflow path filters. |
| External operation | COMPLETED — Documentation Validation terminal SUCCESS; no build/release/device operation was started |

### Canonical updates for LOGOS-REQ-003

- `docs/SYSTEM_REQUIREMENTS.md`: added `SYS-011` for handphone WTC target; numerical/performance requirements remain TBD.
- `docs/REQUIREMENTS_TRACEABILITY.md`: mapped SYS-011 to architecture, thermal design, safety and future handset thermal/condensation/leak validation.
- `docs/SYSTEM_ARCHITECTURE.md`: recorded the owner-defined target, candidate external heat path as a hypothesis, and a shared SPI bus concept for the ST7789/ST7735 displays; no GPIO map approved.
- `docs/POWER_THERMAL_DESIGN.md`: added handset load/interface requirements and dew-point constraints without selecting a component or temperature setpoint.
- `docs/SAFETY_AND_RISK_REGISTER.md`: added RISK-011 for handset leakage/condensation and RISK-021/022 for 9 V pump undervoltage/start failure and hydraulic parallel branch backflow/flow imbalance.
- `hardware/COMPONENT_REGISTER.md`: records PMP-001 as two owner-reported nominal 12 V pumps; owner reports they still run/feel fast even at 5 V and prefers 9 V. The 5 V statement is qualitative owner observation, not flow/current/bench data. The hydraulic connection is owner-defined as parallel.
- `hardware/POWER_TREE.md`: latest proposal is 28 V EPR → 13 V main bus; calculated 9.26–10.23 A total at 13 V; records two nominal 12 V pumps proposed at 9 V and hydraulically parallel. Owner reports continued/fast running even at 5 V; 9 V remains preferred candidate. Verify combined current and total/branch flow under the real loop head; evaluate branch check valves and pressure drop.
- `docs/POWER_THERMAL_DESIGN.md` and `docs/SYSTEM_ARCHITECTURE.md`: record 13 V overvoltage risks, 9 V dual-pump and 5 V auxiliary branches, TEC current-control, PWM/fan/pump control constraints and unresolved protection.
- `docs/SAFETY_AND_RISK_REGISTER.md`: records RISK-012–023; RISK-023 covers boot-mode/memory/USB/UART/programming conflicts caused by using excluded GPIOs.
- `PROJECT_STATE.md` and `HANDOVER.md`: updated the current owner input and immediate next action.
- `hardware/PINOUT_REGISTER.md`: records the photo-inspected 1.8-inch TFT 8-pin header, no microSD use, two topology options (shared bus 10–13 GPIO vs separate SPI2/SPI3 14–15 GPIO including 2.8-inch touch), and ESP32-S3 boot/memory/USB/UART/JTAG/LED exclusions; no GPIO assignment.
- `docs/HARDWARE_BASELINE.md`: records DevKitC-1 board revision dependence and provisional GPIO availability; N16R8 module suffix and PCB remain physically unverified.
- `hardware/COMPONENT_REGISTER.md` and `docs/HARDWARE_BASELINE.md`: record owner no-SD decision and source-inspected 1.8-inch TFT header; voltage/logic/backlight details remain unverified.

#### Historical superseded package — LOGOS-FLUTTER-REBUILD-001 — GitHub-hosted Flutter Android App rebuild

- Status: SUPERSEDED — stale bootstrap package; the Flutter App already exists under app/ and the absent-app precondition is false.
- Owner authorization: explicit owner instruction dated 2026-12-01 to rebuild the failed Flutter App and move network-dependent Flutter/Android commands to GitHub-hosted Actions.
- Target branch: main.
- Validated structural baseline SHA: 5ece04b0704725204e85ee96f087ebee3a28fd79.
- Current infrastructure-ready baseline: executor must re-fetch live main and the complete recursive tree after the Parent GitHub Actions repair commit.
- Initial structural condition: `app/` must be absent before the guarded bootstrap issue is opened. The bootstrap workflow may then create it once and only once.
- Product authority: `docs/product/APP_SPECIFICATION.md`.
- App project/package name: `logos_s10_ultra`.
- Android application ID and namespace: `com.horizon.logoss10ultra`.
- Flutter/Dart: stable Flutter 3.50.1 / bundled Dart 3.14.0.
- Direct App package: standalone `material_ui` exactly 1.11.1.
- Build/QC authority: dependent `BUILD_APP_TASK`, issued only after Code Full source-level closeout.

#### Objective

Use the owner-guarded Code Full Bootstrap GitHub Action to create the Android-only Flutter runner and Pub lock on an internet-enabled hosted runner. Then implement the approved local-only LOGOS S10 ULTRA simulator, App-owned tests and source acceptance. No Flutter SDK installation, `flutter create`, Pub resolution, formatter, analyzer or Flutter tests may be run inside the Work container.

#### Exact writable paths

- ADD/MODIFY: `app/**`.
- MODIFY: `brain/maps/REPOSITORY_UPGRADE_PLAN.md` only to add, update or remove exact inventory rows for the tracked `app/**` paths created by this task.
- No other path is writable by the Code Full executor. GitHub Actions workflow definitions are Parent-authorized infrastructure and are not Code Full-editable paths.

#### Dependencies and preconditions

- `docs/product/APP_SPECIFICATION.md` is the canonical UI, behavior and dependency authority.
- Before dispatch, fetch latest `main`, full recursive tree and compare with the validated structural baseline. Require `app/` absent and no App/Firmware implementation drift.
- Create an owner-authored GitHub issue titled exactly `LOGOS S10 — CODE FULL BOOTSTRAP` with this body:
  ```text
  LOGOS_CODE_FULL_BOOTSTRAP_V1
  MODE=bootstrap
  EXPECTED_MAIN_SHA=<exact live main SHA>
  ```
- The workflow checks owner, issue title, fixed body token, main branch, exact SHA and absence of `app/`. It installs Flutter 3.50.1 / Dart 3.14.0, checks Android SDK and Pub reachability, creates the Android-only runner, pins `material_ui: 1.11.1`, enforces the Pub lock and commits only `app/**` plus the tracked-file inventory to main.
- If bootstrap fails, inspect exact workflow job/logs. Do not install Flutter inside Work as a workaround.
- After bootstrap SUCCESS, fetch new main, complete tree, every App blob and updated inventory. Continue from the generated runner; never run flutter create a second time.

#### Required implementation

1. Preserve one Flutter root under `app/`, including Pub files, analyzer config, `lib/`, `test/`, `.metadata` and complete Android runner/wrapper.
2. Keep Flutter 3.50.1 / Dart 3.14.0 and standalone `material_ui` 1.11.1 exactly. No unapproved direct dependencies and no `package:flutter/material.dart`.
3. Set Android application ID and namespace to `com.horizon.logoss10ultra`. Do not generate iOS, web or desktop targets.
4. Implement Control and Lighting; Peltier master interlock with Pump/Fan behavior; 0–100% controls in 10% increments; retained independent Pump/Fan states after Peltier is switched off; read-only SIM °C / SIM W telemetry; RGB presets, brightness and effects.
5. Use one explicit simulator state owner/reducer and typed events, clamped/quantized values and deterministic simulation only. Keep all App visible, semantic, validation and status text in English.
6. Preserve the dark Liquid Glass charcoal/near-black visual system with restrained gold accents and LOGOS S10 ULTRA / DEVELOPED BY HORIZON identity.
7. Add focused unit/widget tests for state transitions, interlock, range quantization, retained states, read-only telemetry and both primary destinations.
8. Update `brain/maps/REPOSITORY_UPGRADE_PLAN.md` so its exact tracked-file inventory matches the final `app/**` tree. No wildcard or omitted App paths.
9. Every source write must be a normal GitHub commit based on freshly re-fetched main. Hosted Actions validate the exact resulting commit.

#### Invariants and exclusions

- App remains a local visual simulator only. No BLE, Bluetooth, Wi-Fi, network, USB, serial, GPIO, sensor, actuator, hardware or external-service interfaces.
- No fake physical measurement, telemetry assertion, cooling-performance statement or safety approval.
- No Firmware source, hardware, requirements, safety or product documentation change.
- No workflow definition, repository script, test outside `app/**`, secret, signing, production release, emulator/device or physical operation.
- No APK/build artifact is a Code Full deliverable. Build App handles debug APK, checksum and Actions artifact after Code Full closes.

#### Required source checks and evidence

- `app-code-validation.yml` must run on the exact source commit and report locked Pub resolution, formatter, fatal analyzer, Flutter tests and inventory.
- Verify terminal SUCCESS and every step/job against the exact source SHA. Documentation CI is not App acceptance.
- Record exact hosted Flutter/Dart output, Pub lock read-back, source commit/tree, run/job/steps, complete changed paths, blob read-back and final inventory.
- Do not claim any command passed unless it ran on the exact source SHA.

#### Acceptance and stop conditions

- One complete Android Flutter project exists under `app/` with exact project name, Android application ID/namespace, pinned dependency state and generated runner.
- Approved simulator behavior is implemented and covered by passing unit/widget tests.
- Exact-SHA App Source Validation is terminal SUCCESS; formatter, analyzer, tests and inventory are verified.
- Changes are wholly inside `app/**` plus exact tracked-file inventory; product specification, Firmware/hardware/safety records remain unchanged.
- After successful closeout, Code Full publishes linked `BUILD_APP_TASK = READY_FOR_BUILD_COMMAND` with exact source SHA, Android debug APK/QC/artifact acceptance and an explicit App-only repair allowlist. Until then `BUILD_APP_TASK = NONE`.
- Stop if `app/` exists before bootstrap, owner/SHA guard fails, a non-fast-forward push occurs, pinned versions cannot be honored, an out-of-scope product/safety decision is needed, a new dependency is needed without approval, hardware interface is proposed, or a failure cannot be repaired within the authorized paths.



### CODE_WORK_PACKAGE — LOGOS-APP-REGRESSION-001 — Simulator acceptance regression coverage

- Status: `COMPLETED` — exact-SHA Source Validation and the bounded regression-test closeout are verified.
- Owner decision reference: Owner instruction dated 2026-12-03 — complete Code Full first, then issue the dependent Build App task. This package covers existing approved Flutter simulator behavior only; it does not authorize new product features.
- Prepared date: 2026-12-03.
- Target branch: `main`.
## Objective

Expand automated reducer and widget regression coverage for the approved Control and Lighting simulator contract, then correct only source defects proven by those tests. The measurable outcome is a passing regression suite that asserts Peltier/Pump/Fan interlocks, state retention, Manual/Adaptive behavior, RGB controls and read-only telemetry mirroring.

## Base source

- Base SHA: `97972a93bd8cc5ce09867465e4b768394846da6e`.
- Base recursive tree SHA: `ee26b78525b570c88e4b2a43ab27f2762563bca9` — complete live main tree, 279 entries, `truncated=false`.
- Current App source SHA: `8971e6c0da2e45de11ea2b11769c8547a776c83e`.
- Current recursive App source tree SHA: `a785d88b5e5aba6052a3d22b0ee7642de9f081ff` — 278 entries / 173 blobs at the validated source snapshot, `truncated=false`.
- Current App-source evidence: Source Validation run `46879212450`, job `143453503063`, terminal `SUCCESS` on the exact App source SHA above. Flutter 3.50.1 / Dart 3.14.0, locked Pub resolution, formatter, `flutter analyze --fatal-infos`, Flutter tests and repository inventory passed.
- The current main commit is 67 commits ahead of the App source commit. The verified compare contains no `app/**` path changes; the App source subtree remains the validated subtree. Re-fetch the live base and all target blobs before writing.

## Allowed paths

- `app/test/widget_test.dart` — `MODIFY`; extend the existing App-owned reducer and widget regression suite.
- `app/lib/screens/control_screen.dart` — `MODIFY` only when an acceptance test proves a direct mismatch with the approved Control contract.
- `app/lib/screens/lighting_screen.dart` — `MODIFY` only when an acceptance test proves a direct mismatch with the approved Lighting contract.
- `app/lib/simulator/simulator_state.dart` — `MODIFY` only when an acceptance test proves a direct mismatch with the approved simulator state contract.

No new file is expected. Do not modify an allowed implementation file merely for style, refactoring or testability preference.

## Explicit exclusions

- Every repository path not enumerated in Allowed paths, including all of `firmware/**`.
- All other `app/**` paths, including `main.dart`, theme/widgets outside the listed files, Android manifests, Kotlin runner, Gradle wrapper/configuration, `pubspec.yaml`, `pubspec.lock`, assets and generated outputs.
- All `.github/workflows/**`, scripts, repository-level tests, documentation, inventory, policy, checkpoint, memory and task-packet paths.
- No new dependencies, platform targets, screens, navigation destinations, persistence, backend, network/API, BLE, Bluetooth, Wi-Fi, USB, serial, GPIO, sensor or actuator integration.
- No Firmware framework selection, GPIO map, .ino creation, hardware design, build/release, signing, ArduinoDroid, flashing or physical operation.

## Invariants

- Preserve the two-screen Android-only Flutter application and current package/application identity.
- Preserve Flutter stable `3.50.1`, bundled Dart `3.14.0` and standalone `material_ui 1.11.1`; do not change the committed Pub lock or add dependencies.
- Preserve the single simulator-state owner, typed events and pure reducer; do not add a second state owner or persistence.
- Peltier OFF means output 0%. Output and speed values remain clamped and quantized to 10-point increments.
- Peltier ON forces Pump and Fan ON, disables their individual OFF controls, and leaves their speed controls usable. Peltier OFF unlocks independent controls while preserving Pump/Fan state and speed values.
- Adaptive mode is a bounded demonstration only. No real sensor, approved temperature limit, control algorithm, dew-point guard or physical safety claim may be implied.
- SIM temperature and power remain unmistakably simulated. The telemetry preview remains read-only and derives from the same simulator state.
- RGB controls remain local presentation state and are mirrored to the telemetry preview.
- All App-visible strings, validation, status and accessibility/semantics text remain English only.
- Preserve the existing dark Liquid Glass design, restrained gold accent and approved two-destination navigation. No product-design refresh is included.
- Preserve all hardware identity uncertainty and electrical, thermal, hydraulic, condensation and fault-protection restrictions. No hardware operation is authorized.

## Dependencies and preconditions

- Canonical behavior authority: `docs/product/APP_SPECIFICATION.md`.
- Current source and project identity: existing App under `app/**`; do not bootstrap, regenerate, delete, replace or recreate it.
- Before implementation, re-fetch live `main`, its complete recursive tree, the four allowed-path blob SHAs and the current App subtree. Require `truncated=false` and reconcile any drift from base SHA `97972a93bd8cc5ce09867465e4b768394846da6e`.
- Existing successful Source Validation is baseline evidence only. Because this task changes App-owned tests and may change App source, Code Full must obtain a new Source Validation terminal SUCCESS on its exact resulting SHA before issuing Build App.
- Flutter/Android commands must run on the approved GitHub-hosted workflow/toolchain. Do not install or run Flutter, Dart, Pub, Gradle or Android SDK tooling in the Work container.
- No additional owner hardware input or datasheet is required because this package is strictly local App simulator behavior.

## Implementation outline

1. Inspect the complete existing simulator reducer, Control and Lighting widgets, current test file, App specification, Pub lock and `.github/workflows/app-code-validation.yml`. Identify only unasserted acceptance behavior; do not assume a source defect.
2. Extend `app/test/widget_test.dart` with deterministic reducer and widget coverage for:
   - Adaptive target updates while Adaptive mode is active, bounded/quantized demo output, invalid target rejection and disabled manual Peltier slider in Adaptive mode.
   - Manual/Adaptive mode transitions and manual Peltier output availability only while Peltier is enabled.
   - Peltier ON forcing Pump/Fan ON, disabled individual OFF controls, and still-adjustable Pump/Fan speeds.
   - Peltier OFF forcing output to zero, unlocking Pump/Fan controls and retaining their current enabled states and speed values.
   - Independent Pump/Fan ON/OFF behavior while Peltier is OFF.
   - RGB ON/OFF, preset, brightness quantization/clamping and lighting-effect state transitions.
   - Lighting changes remaining local and their RGB state appearing in the Control telemetry preview.
   - SIM temperature/power and telemetry values remaining visibly labelled as simulated and read-only.
3. Run the existing App source-validation workflow on GitHub Actions. Repair only test-proven mismatches in the other explicitly allowed files. If no source mismatch is found, keep the change test-only.
4. Inspect the complete diff and read back every changed App path. Close this package only at the resulting exact commit and recursive tree SHA after terminal Source Validation success.

## Acceptance criteria

- The existing and expanded reducer/widget regression tests pass; the test suite explicitly covers every behavior listed in Implementation outline.
- Tests demonstrate that Pump/Fan state and values survive Peltier shutdown and become independently controllable again.
- Tests demonstrate RGB controls update the shared simulator state and are reflected in the Control telemetry preview.
- Adaptive behavior remains a bounded simulator demonstration and rejects invalid inputs; no new physical/safety claim is introduced.
- Peltier, pump/fan, telemetry, lighting, language and local-only invariants above remain unchanged.
- No unlisted path, dependency, platform, asset or generated repository file changes.
- On the exact resulting source SHA, the pinned Source Validation workflow succeeds: locked Pub resolution, Dart formatter check, `flutter analyze --fatal-infos`, `flutter test --reporter expanded`, repository inventory and final gate enforcement.
- The workflow run, job, all step outcomes/logs, Flutter/Dart versions and exact source SHA are inspected and recorded. No acceptance may be inferred from a test file or documentation-only workflow.
- A successful Android debug APK is not an acceptance criterion for Code Full. It belongs to the subsequent dependent Build App task and remains NOT BUILT until that task succeeds.

## Required evidence

- Exact base and resulting commit SHA; exact base and resulting recursive tree SHA; complete live-tree truncation state.
- Exact changed paths and blob SHAs; full diff review and GitHub read-back of every changed path.
- Test names and results, source-validation run/job IDs, terminal conclusion, all required step logs, exact Flutter/Dart versions, and repository inventory outcome.
- Explicit record of whether any implementation source changed or the task remained test-only.
- All failed, blocked, skipped or unrun checks and residual limitations.
- If accepted, the exact resulting source SHA/tree and Source Validation evidence to be used by the subsequent dependent `BUILD_APP_TASK`. Code Full must create that linked task only after successful closeout; Build App remains strictly read-only.

## Stop conditions

1. Live main or any allowed target differs from the package base and the intervening change cannot be safely reconciled without expanding the package.
2. The specification is ambiguous or a proposed fix would change an owner-approved product behavior.
3. A test exposes a defect whose safe repair requires a path outside the allowlist, a dependency/version change, an unapproved UI feature or an architecture change.
4. A test would require physical behavior, real sensor data, hardware access or assumptions about unverified components.
5. Source Validation fails and the root cause is not safely repairable within the exact allowlist.
6. Any unlisted file, generated artifact, dependency, platform, Firmware, workflow, documentation or external operation is required.

## Rollback / containment

- This package is limited to App test/source files and has no external side effects. Roll back by reverting only the package commit if its changes are not accepted.
- Do not revert unrelated commits or modify the Android runner/Pub lock.
- No Firmware, device, serial, power, load or physical operation is part of this task.

## Execution closeout — LOGOS-APP-REGRESSION-001 — 2026-12-03

- Status: COMPLETED.
- Exact Code Full implementation/source commit SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`.
- Exact recursive source tree SHA: `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`; 279 entries; `truncated=false`.
- Source Validation: SUCCESS — run `47058826393`, job `144088908336`, on the exact source SHA above. Flutter 3.50.1 / Dart 3.14.0; locked Pub, formatter, analyzer, Flutter tests, inventory and final enforcement all succeeded. Logs confirm 15/15 tests passed and every workflow step succeeded.
- Code Full delta from pre-execution SHA `644364e618efcb8f80bf3c823f09a310c6f38aca`: exactly one path, `app/test/widget_test.dart` (+382 / -42); final blob `efb1f1ad7cb7921adc31eaf263a5ffe791898bf0`. No App implementation source, dependency, workflow, Firmware or configuration file changed.
- Original Code Full base, four-path allowlist, exclusions, invariants and acceptance scope are unchanged. Only the test file was modified.
- Dependent task `LOGOS-APP-DEBUG-BUILD-002` is now published below as the sole READY Build App task. It is repository read-only and awaits the owner's separate issue trigger.
- Android debug APK: NOT BUILT. No checksum, Actions artifact, emulator/device test, Firmware compile, flash or physical outcome is claimed.

## Dispatch

The Code Full task is COMPLETED at the exact source SHA and has successful Source Validation. One linked dependent `BUILD_APP_TASK` is READY_FOR_BUILD_COMMAND. The owner starts the separate `Eksekusi Build App!` conversation with its existing starter and creates the exact owner-authored issue trigger recorded below. This checkpoint update does not create an issue or dispatch a workflow.

### SUPERSEDED TASK — LOGOS-APP-DEBUG-BUILD-002 — Dependent Android debug build and artifact verification

- Status: `SUPERSEDED` — replaced by LOGOS-APP-DEBUG-BUILD-003 under Parent DEC-BRAIN-017; original objective and acceptance evidence are preserved below.
- Objective: Revalidate the exact Code Full source, build the Android debug APK on the pinned GitHub-hosted runner, and verify the uploaded artifact by checksum and byte-for-byte round trip.
- Owner authorization reference: Owner direction dated 2026-12-03 requires Code Full first and a dependent Build App task after successful exact-SHA source closeout; this packet is issued under that direction and the completed Code Full closeout recorded immediately above.
- Target workspace: `Eksekusi Build App!`
- Build authorization mode: `DEPENDENT_CODE_FULL_BUILD`
- Source closeout type: `CODE_FULL_COMPLETED`
- Exact source SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`
- Exact recursive source tree SHA: `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`
- Source Validation run/job/result: `47058826393 / 144088908336 / SUCCESS`
- Source Validation exact SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`
- Source closeout evidence: The Code Full delta from `644364e618efcb8f80bf3c823f09a310c6f38aca` changes only `app/test/widget_test.dart` (+382 / -42), blob `efb1f1ad7cb7921adc31eaf263a5ffe791898bf0`. All Source Validation gates passed on the exact source SHA; logs report Flutter 3.50.1, Dart 3.14.0 and 15/15 tests.
- Code Full task ID: `LOGOS-APP-REGRESSION-001`
- Code Full closeout status: `COMPLETED`
- Code Full implementation SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`
- Code Full recursive source tree SHA: `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`
- Parent package ID: NOT APPLICABLE.
- Parent package status: NOT APPLICABLE.
- Parent package READY evidence at authorization: NOT APPLICABLE.
- Parent allowlisted App path(s) and operation(s): NOT APPLICABLE.
- Environment: Ubuntu 24.04; Java 17; Flutter stable 3.50.1; Dart 3.14.0; committed Pub lock; standalone `material_ui 1.11.1`.
- Trigger: The owner must create an issue authored by the repository owner with title `LOGOS S10 — EKSEKUSI BUILD APP TRIGGER`. Its body must contain the exact marker line `LOGOS_BUILD_APP_TRIGGER_V1` and exactly one source line `EXPECTED_SOURCE_SHA=ab8001c671ded5eca19cdf696878d79b0cd891ca`. Parent does not create the issue or dispatch the workflow.
- Exact build scope: On `.github/workflows/app-validation.yml`, verify source SHA ancestry and exact checkout; run `flutter pub get --enforce-lockfile`, `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze --fatal-infos`, `flutter test --reporter expanded`, `flutter build apk --debug` and `python3 scripts/check_repository_inventory.py`; verify one non-empty `app-debug.apk`, upload/download it, and compare file count, byte size, SHA-256 and bytes.
- Expected artifact: private Actions artifact `logos-s10-ultra-debug-apk`, containing exactly `app-debug.apk`; retention 14 days.
- Acceptance: Every required workflow step succeeds on the exact source SHA; pinned toolchain and locked dependencies are verified; tests, inventory and Android debug build pass; the artifact contains exactly one non-empty APK; original/downloaded size and SHA-256 match; byte-for-byte comparison passes; exact run/job/step and artifact evidence is recorded.
- Strict read-only boundary: Build App may run only the listed dependency, formatter-check, analyzer, test, build, inventory, QC and artifact-verification commands. It MUST NOT create, edit, delete, move, format-in-place, generate, repair or commit any repository file. Any file defect returns to Code Full under a new task.
- Exclusions: No App source/test/config/workflow repair; no Firmware or hardware change; no signing, release publication, Play Store, secrets, device/emulator installation, flashing, serial, GPIO, actuation or physical test.
- Stop conditions: Source SHA is not an ancestor of main or checkout differs; any required gate fails; toolchain/lockfile mismatch occurs; a file defect is detected; APK is absent/empty/multiple; artifact checksum/size/bytes differ; or an operation falls outside this read-only scope.

### BUILD_APP_TASK — LOGOS-APP-DEBUG-BUILD-003 — Dependent Android Debug APK, QC and bounded repair

- Status: `DRAFT` — replacement task packet; checker/workflow contract validation pending; do not trigger yet.
- Objective: Preserve the same objective as superseded task 002: revalidate the exact Code Full source, build one Android Debug APK on the pinned GitHub-hosted runner, and verify the uploaded artifact by checksum and byte-for-byte round trip. Add only a bounded repair path for build-blocking App/build defects proven by exact failing-step logs.
- Owner authorization reference: Parent mandate `BRAIN-GLOBAL-EXECUTION-LANES-001` / `DEC-BRAIN-017`, including the owner's explicit instruction to replace LOGOS-APP-DEBUG-BUILD-002 with LOGOS-APP-DEBUG-BUILD-003 while preserving objective and acceptance. This packet is only a task definition; no build/issue dispatch is performed here.
- Target workspace: `Eksekusi Build App!`
- Build authorization mode: `DEPENDENT_CODE_FULL_BUILD`
- Source closeout type: `CODE_FULL_COMPLETED`
- Parent package ID: NOT APPLICABLE — dependent Code Full closeout.
- Parent package status: NOT APPLICABLE.
- Parent package READY evidence at authorization: NOT APPLICABLE.
- Parent allowlisted App path(s) and operation(s): NOT APPLICABLE.
- Code Full task ID: `LOGOS-APP-REGRESSION-001`
- Code Full closeout status: `COMPLETED`
- Code Full implementation SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`
- Code Full recursive source tree SHA: `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`
- Exact source SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`
- Exact recursive source tree SHA: `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`
- Source Validation run/job/result: `47058826393 / 144088908336 / SUCCESS`
- Source Validation exact SHA: `ab8001c671ded5eca19cdf696878d79b0cd891ca`
- Source closeout evidence: Code Full delta from pre-execution SHA `644364e618efcb8f80bf3c823f09a310c6f38aca` changed only `app/test/widget_test.dart` (+382 / -42), blob `efb1f1ad7cb7921adc31eaf263a5ffe791898bf0`. Source Validation logs show Flutter 3.50.1 / Dart 3.14.0 and 15/15 tests; all required steps passed.
- Environment: Ubuntu 24.04; Java 17; Flutter stable 3.50.1; Dart 3.14.0; committed Pub lock; standalone `material_ui 1.11.1`.
- Trigger: After the task is READY, owner-authored issue title `LOGOS S10 — EKSEKUSI BUILD APP TRIGGER`; body must contain exact lines `LOGOS_BUILD_APP_TRIGGER_V1`, `TASK_ID=LOGOS-APP-DEBUG-BUILD-003`, and `EXPECTED_SOURCE_SHA=ab8001c671ded5eca19cdf696878d79b0cd891ca`. Manual workflow_dispatch must be repository-owner initiated and carry the same task ID/source SHA.
- Exact build scope: locked Pub resolution, Dart formatter check, `flutter analyze --fatal-infos`, `flutter test --reporter expanded`, `flutter build apk --debug`, repository inventory, one non-empty APK, upload/download, exact artifact count/size/SHA-256 and byte-for-byte round trip.
- Expected artifact: private Actions artifact `logos-s10-ultra-debug-apk`, containing exactly `app-debug.apk`; retention 14 days.
- Acceptance: Every required workflow step succeeds on the exact current source SHA; pinned toolchain/locked dependencies pass; analyzer/tests/inventory/build pass; artifact contains exactly one non-empty APK; original/downloaded size and SHA-256 match; byte-for-byte comparison passes; exact run/job/step/artifact evidence recorded.
- Task-scoped repair boundary: Build App may repair only a build-blocking defect demonstrated by exact workflow logs, using the minimum justified change, and only these exact MODIFY paths: `app/lib/screens/control_screen.dart`; `app/lib/screens/lighting_screen.dart`; `app/lib/simulator/simulator_state.dart`; `app/test/widget_test.dart`; `app/android/app/build.gradle`; `.github/workflows/app-validation.yml`. Each repair commit message must include `LOGOS-BUILD-APP-REPAIR:LOGOS-APP-DEBUG-BUILD-003`. The workflow verifies every repair commit's complete diff against this exact list before a retry; no other file/path/operation is allowed.
- REPAIR_ALLOWLIST: MODIFY app/lib/screens/control_screen.dart; MODIFY app/lib/screens/lighting_screen.dart; MODIFY app/lib/simulator/simulator_state.dart; MODIFY app/test/widget_test.dart; MODIFY app/android/app/build.gradle; MODIFY .github/workflows/app-validation.yml
- MAX_REPAIR_CYCLES: 3
- REPAIR_RETRY_ENABLED: NO
- Repair retry protocol: retries are accepted only after the task state is IN_PROGRESS and REPAIR_RETRY_ENABLED is YES; push event must contain at least one commit with the exact task repair marker, every marked commit diff must be fully within REPAIR_ALLOWLIST, and total marked commits after the source base must be 1..MAX_REPAIR_CYCLES. After each repair, re-run every source/build/QC/artifact gate against the new exact pushed SHA. Do not auto-modify or auto-push files from the workflow.
- Exclusions: no Pub manifests/lockfiles, dependency updates/new packages, generated code/assets, Firmware, signing/secrets/credentials, permission escalation, production release/publication/Play Store, device/emulator install, serial/GPIO, flashing, actuation or physical operation.
- Stop conditions: source SHA/tree or Source Validation mismatch; task status/trigger mismatch; out-of-allowlist diff; missing repair marker; repair count exceeds 3; a defect needs an excluded path/dependency or changes product behavior; a required gate fails without a safe allowlisted repair; artifact is absent/empty/multiple or fails checksum/round trip; any signing/release/physical request.

### Independent local execution task slots

| Slot | Current state | Exact consumer |
|---|---|---|
| CODE_WORK_PACKAGE | COMPLETED — LOGOS-APP-REGRESSION-001 at exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`. | Eksekusi Code Full! |
| BUILD_APP_TASK | DRAFT — LOGOS-APP-DEBUG-BUILD-003; exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; not dispatchable until contract validation closes. | Eksekusi Build App! |
| APP_EXECUTION_TASK | RETIRED / SUPERSEDED — old Android/Kotlin alias; not an active authorization slot. | NONE |

READY_FOR_EXECUTION_COMMAND count: 0
READY_FOR_BUILD_COMMAND count: 0

Each active slot may hold at most one READY task. New App/Firmware work follows CODE_WORK_PACKAGE → Code Full exact-SHA closeout → dependent BUILD_APP_TASK. Parent global work orders authorize their exact cross-repository paths without duplicate Child approvals. Build App may perform bounded repairs only when the active task has an exact REPAIR_ALLOWLIST and MAX_REPAIR_CYCLES; every retry verifies the complete marked repair commit diff before rerunning checks. No retired task is grandfathered. Existing IN_PROGRESS tasks remain in their original chats.

### Mandatory automatic Diskusi handoff persistence

At the end of every Diskusi work thread for new App/Firmware implementation, save the approved source implementation package in CODE_WORK_PACKAGE. Diskusi does not issue BUILD_APP_TASK for new implementation. After Code Full completes that package and source-level acceptance at an exact SHA, it issues the dependent BUILD_APP_TASK for read-only checks/build/QC and artifact verification. Build App has no write permission outside the active task's exact REPAIR_ALLOWLIST and bounded retry protocol. For a standalone Parent-source rerun, a previously verified source SHA is not sufficient by itself: require separate owner authorization for the exact task/SHA, a completed Parent package whose READY allowlist explicitly covered the App source path(s), exact source/tree identity and successful Source Validation run/job evidence. Code Full provenance fields must be recorded as NOT APPLICABLE for this closeout class. Synchronize this checkpoint, 00_WORK_STATUS.md, HANDOVER.md and CHANGELOG.md. Never infer a task from another chat's history or verbal dispatch.

Current state: CODE_WORK_PACKAGE = COMPLETED — LOGOS-APP-REGRESSION-001; BUILD_APP_TASK = DRAFT — LOGOS-APP-DEBUG-BUILD-003. LOGOS-APP-DEBUG-BUILD-002 is SUPERSEDED by task 003 with the same objective/acceptance plus bounded repair. LOGOS-APP-DEBUG-BUILD-001, the app-absent bootstrap and LOGOS-FLUTTER-REBUILD-001 remain SUPERSEDED. No owner issue trigger or build run is active.


### Single-message execution dispatch

For a new Eksekusi Code Full! or Eksekusi Build App! task, send the entire corresponding starter block from CHAT_TRANSFER_PROMPTS.md exactly once as a single message. Do not resend a starter for an already IN_PROGRESS task. Only Diskusi! accepts additional owner context/instructions. Each executor reads only its own exact READY slot; a missing/wrong slot must SAFE STOP with the missing field rather than infer a task.

### Next exact owner action

After task 003's checker/workflow contracts pass exact-SHA Validation and Documentation Validation, update its status to READY_FOR_BUILD_COMMAND. Only then may the owner start the separate Eksekusi Build App! conversation and create the task-003 issue trigger. No issue, Build App run or APK is active now.


## Historical checkpoint — LOGOS-FLOW-002 — COMPLETED

## Active checkpoint — LOGOS-FLOW-002 — COMPLETED — 2026-11-29

| Field | Current value |
|---|---|
| Checkpoint ID | LOGOS-FLOW-002 |
| Current workspace | DISKUSI — workflow/process alignment completed; no implementation task dispatched |
| Project phase | WORKFLOW HARDENING — reusable JE X FYZ process patterns adapted; LOGOS requirements discovery remains open |
| Owner request | Align LOGOS operating workflow with the live JE X FYZ process model, excluding project-specific App/Firmware source and contracts; remove literal `@Thinking` text from the three transfer starter payloads |
| LOGOS comparison baseline | `main` HEAD `ae0a6dcd628fe0898d7dd5a318dad013f9c0c7d2`; tree `cee8c0d6e914a794dec577116cb784170404b904`; 109 entries / 75 blobs / 34 tree nodes; `truncated=false` |
| JE reference snapshot | `TenzoNkz/JEXFYZ-App` `main` HEAD `c50cf772b2a1d3ad077c849f07bda8dde0e858fc`; tree `3023020de7789c712930a1b17a02e819b2fed466`; 207 entries / 152 blobs / 55 tree nodes; `truncated=false` |
| Reusable patterns adopted | Progressive context loading; explicit per-file review/disposition/closure; risk-adaptive inspection; evidence-class separation; exact-SHA validation/read-back; minimal-correct/YAGNI and anti-AI-slop review; no invented facts/results; one canonical owner per document |
| Transfer-prompt change | All literal `@Thinking` tokens removed from `CHAT_TRANSFER_PROMPTS.md`. The file contains role-specific starter payloads only; exact dispatch and recovery command strings remain in `MASTER_PROMPT.md`. |
| Exclusions preserved | No JE App/Firmware source, Flutter/Android assumptions, BLE/P1, OTA, product UI, hardware/electrical/pinout, plugin/dependency installation, release workflow, credentials or third-party tooling copied. No LOGOS app/firmware source, tests, executable configuration or workflows changed. |
| Repository impact | Documentation/governance only; no tracked-file additions/deletions; the 75-path inventory remains unchanged. |
| External operation | NONE started by Diskusi. A push-triggered Documentation Validation run, if created by the final documentation commit, must be inspected against that exact commit SHA; no CI result is pre-claimed here. |

### LOGOS-FLOW-002 — deliverables

- Strengthened `MASTER_PROMPT.md` with progressive context loading, minimal-correct/YAGNI, anti-fabrication, anti-AI-slop, substantiated review findings and evidence-bound completion.
- Added a per-file review-state and closure protocol to the existing `REPOSITORY_UPGRADE_PLAN.md`; clarified that the 75-path inventory is not proof that every file has been content-audited.
- Extended the canonical documentation/memory-governance and code-review skills and their byte-identical GitHub mirrors.
- Updated `CHAT_TRANSFER_PROMPTS.md` to remove every literal `@Thinking` token while keeping workspace identity and master-policy routing intact.
- Reconciled `README.md`, `REPOSITORY_GUIDE.md`, `PROJECT_STATE.md`, `HANDOVER.md` and `CHANGELOG.md`.

### Acceptance and verification

| Check | Required evidence | State |
|---|---|---|
| No `@Thinking` in transfer starter file | Full content read-back / string search | Pending final write verification |
| JE and LOGOS repository snapshots | Live metadata + recursive tree | PASS — both complete and untruncated |
| Canonical/mirror skill parity | Exact content/blob equality after write | Pending final write verification |
| Documentation Validation | Exact resulting main SHA; terminal run/job/step result | Pending post-commit observation; no manual trigger |
| Source/test/workflow exclusion | Changed-path diff | No such paths are planned; final diff/read-back pending |

### Dispatch slots

| Slot | State |
|---|---|
| CODE_WORK_PACKAGE | NONE READY — next candidate DRAFT / DISKUSI DECISION REQUIRED |
| BUILD_APP_TASK | NONE |
| READY_FOR_EXECUTION_COMMAND count | 0 |
| READY_FOR_BUILD_COMMAND count | 0 |

### Next owner action

Resume LOGOS requirements discovery: identify the object to be cooled, target range, expected heat load and ambient/operating envelope; in parallel provide the exact Peltier physical marking or supplier listing so its matching manufacturer datasheet can be verified. Do not select power hardware or allocate GPIO until the required evidence is available.



## Historical checkpoint — LOGOS-GOVERNANCE-PROMPT-001 — COMPLETED

## Active checkpoint — LOGOS-GOVERNANCE-PROMPT-001 — COMPLETED

| Field | Current value |
|---|---|
| Checkpoint ID | LOGOS-GOVERNANCE-PROMPT-001 |
| Last updated | 2026-11-29T21:53:00+07:00 (Asia/Jakarta) |
| Project | Logos S10 — Peltier Watercooling System |
| Canonical repository / branch | TenzoNkz/Logos-S10-App / main |
| Current workspace | CODE_FULL — completed; next action returns to DISKUSI |
| Project phase | GOVERNANCE/PROMPT ALIGNMENT — LOGOS-GOV-001 COMPLETED; REQUIREMENTS DISCOVERY RESUMES IN DISKUSI |
| Checkpoint status | COMPLETED |
| Owner request / authorization | Owner requested that the JE X FYZ-aligned full prompt/governance pack be applied directly to the Logos S10 Code task so it can be dispatched immediately. This checkpoint publishes exactly one bounded Code WP for that purpose. |

### Owner-approved project inputs and evidence

| Area | Current record | Evidence / qualification |
|---|---|---|
| Project concept | Peltier-based watercooling | OWNER-REPORTED |
| Controller selection | ESP32-S3 DevKitC-1 N16R8 | OWNER-SELECTED; exact module suffix, ordering code and physical PCB revision not yet inspected |
| Peltier selection | 12708 [12 V / 8 A] | OWNER-SELECTED; exact manufacturer, full variant/marking and matching datasheet not yet verified |
| Firmware flashing | Owner manually flashes with ArduinoDroid | OWNER-REPORTED; owner-operated boundary |
| ChatGPT physical operation | No workspace may flash, upload firmware or operate hardware | MASTER_PROMPT invariant |
| Companion App | No framework/implementation approved | BUILD_APP_TASK remains NONE |
| Other components | PSU, TEC driver, wiring, fuse, pump, heat exchanger, fans, coolant, sensors, protection topology and GPIO map | NOT SELECTED / NOT VERIFIED |

Owner-selected names are not datasheet verification or engineering approval. No GPIO map, electrical sizing, control threshold or actuator authorization is implied.

### Repository base and preparation history

- Diskusi preparation began from verified `main` HEAD `ab481508cc3544cb7f5829308357c898cecd16a6`, recursive tree 109 entries / 69 Markdown files, `truncated=false`.
- Interaction marker commit: `1d8333b0fc83725f5e5c5221378c742f4cfde122`.
- Governance/prompt documentation has been staged through the following direct-main commits: Master Prompt `617b8e2`, Markdown corrections `2bb8867` and `f737558`; agent entrypoint `fb516f8`; Chat Rules pointer `771b8ba`; three prompts `7747fda`; README `70ec5dd`; Repository Guide `b8a829b`; Project State `ec6f49d`; Handover `1833cdd`; Memory Index `d646b51`; Changelog `3fd334d`.
- The active checkpoint commit itself will establish the final Diskusi handoff head. Eksekusi Code must re-fetch live `main` and use the current exact SHA as its working baseline; do not hardcode an earlier preparation SHA.
- These are Diskusi documentation-preparation commits, not Code implementation acceptance or final CI evidence.

### Reusable JE X FYZ alignment — transfer boundary

Adopt process patterns only: per-interaction status lifecycle; separation of session/work/external-operation state; canonical memory ownership; bounded one-WP dispatch; exact main/blob-SHA write discipline; full diff/read-back; workflow/path-filter and exact-SHA CI evidence; same-workspace Chat Stuck recovery; fail-closed G0–G8 gates; risk-adaptive review and durable closeout.

Do not transfer JE product requirements, source code, Flutter, ESP32-C3, BLE/P1, OTA, electrical/power design, board/pin assumptions, hardware choices, credentials, build tooling or release assumptions. LOGOS MASTER_PROMPT and LOGOS subject docs remain authoritative.

### CODE_WORK_PACKAGE — LOGOS-GOV-001 — Governance & Prompt System Alignment

| Field | Value |
|---|---|
| Status | COMPLETED |
| Target workspace | CODE_FULL |
| Owner command | `@Thinking Eksekusi Code!` |
| Objective | Finalize and independently verify the LOGOS governance/prompt upgrade staged by Diskusi. Ensure the master policy and all three permanent workspace prompts are internally consistent, apply any necessary in-scope corrections, synchronize canonical entry/navigation/state/handover records and prove repository documentation validation on the exact final Code commit. |
| Base selection | Code startup `main` HEAD: `8ddfbc389257d814db332acdc73ceef9c6a81c2f`; live tree was 109 entries, 75 blobs, 34 trees, `truncated=false`. The work-status start marker and README implementation commits followed this baseline. |
| Implementation class | Tier 3 — repository policy, documentation and prompt governance only. No application/firmware code or Tier 1/2 engineering behavior. |

#### Exact allowed paths

Only these existing files may be changed:
1. `MASTER_PROMPT.md`
2. `CHAT_TRANSFER_PROMPTS.md`
3. `AGENTS.md`
4. `CHAT_RULES.md`
5. `README.md`
6. `REPOSITORY_GUIDE.md`
7. `PROJECT_STATE.md`
8. `HANDOVER.md`
9. `MEMORY_INDEX.md`
10. `CHANGELOG.md`
11. `00_WORK_STATUS.md`
12. `CHAT_TRANSFER.md`

No new tracked paths are authorized. Keep the tracked-file inventory unchanged.

#### Explicit exclusions

- All application source and assets under `app/**`.
- All firmware source, board configuration, build scripts and firmware artifacts under `firmware/**`.
- All hardware/component/electrical/power/thermal/pinout records under `hardware/**` and `docs/**`.
- All tests, scripts and executable configuration under `tests/**`, `scripts/**`, package manifests, dependency/lock files and root executable configuration.
- All GitHub workflow files under `.github/workflows/**`.
- All canonical and mirrored skills under `.agents/skills/**` and `.github/skills/**`.
- `REPOSITORY_UPGRADE_PLAN.md`, build/release notes, APP_BUILD_REPORT, archived snapshots and every path not in the allowlist.
- Any framework adoption, plugin/tool installation, firmware compile/artifact, app build, signing, publication, release, Firebase/service setup, flashing, ArduinoDroid, serial/device/GPIO, Peltier/pump/fan actuation or physical test.
- No new Code WP or Build App task may be created by this execution.

#### Required implementation/review steps

1. Read the live master policy fully, current active checkpoint, workspace starters and only the relevant repository/project records; verify main/tree and all target blob SHAs.
2. Review the Diskusi-staged changes as implementation candidates, not as self-validating truth. Fix inconsistencies and stale wording within the allowlist only.
3. Ensure MASTER_PROMPT is the sole authority and covers: three permanent workspaces; command-only exact-one-task dispatch; session/work/external-operation separation; start/milestone/close lifecycle; direct-main SHA/blob discipline; exact-SHA CI validation; same-workspace Chat Stuck recovery; no task revival; evidence classes; G0–G8 fail-closed gates; Tier 1/2/3 review depth; done/ready criteria.
4. Ensure the three prompts in CHAT_TRANSFER_PROMPTS contain complete, matching starters for Diskusi, Eksekusi Code and Build App, use the exact commands `@Thinking Diskusi!`, `@Thinking Eksekusi Code!`, `@Thinking Build App!`, and cannot override MASTER_PROMPT.
5. Keep LOGOS facts unchanged: controller and TEC remain OWNER-SELECTED with exact identity/datasheet pending; manual ArduinoDroid flashing is owner-operated; no GPIO map, PSU, TEC driver, pump/radiator/fan/coolant/sensors or thermal limits are invented; no app framework is assumed; BUILD_APP_TASK stays NONE.
6. Align AGENTS, CHAT_RULES, README, REPOSITORY_GUIDE, PROJECT_STATE, HANDOVER, MEMORY_INDEX, CHANGELOG, 00_WORK_STATUS and the active checkpoint with the final policy and task state.
7. Execute the existing repository validators where available: `python3 -m unittest discover -s scripts -p 'test_*.py' -v`; `python3 scripts/check_markdown_links.py`; `python3 scripts/check_repository_inventory.py`. Do not modify validator source or tests.
8. Inspect `.github/workflows/documentation-validation.yml`, including path filters, and verify the actual Documentation Validation run/job/steps/logs on the exact final Code commit. If it does not trigger, or if environment/tool availability blocks a required check, record BLOCKED / NOT RUN; do not substitute another workflow or claim PASS.
9. Review full diff and prove every changed path is in the 12-file allowlist. Read back every changed file/blob SHA and verify final main HEAD plus recursive tree (`truncated=false`).

#### Acceptance criteria

- Master policy and all three starter prompts are internally consistent, complete, copy-ready and use the exact permanent workspace command strings.
- One-task dispatch is fail-closed: exactly one ready Code WP or Build App task per matching slot; zero/multiple/incomplete/stale tasks stop. Completed tasks cannot be revived by command.
- Interaction status, work-item status and external-operation status are distinct and persisted per the lifecycle.
- Chat Stuck recovery stays within the same permanent chat, checks live operation state and never repeats side effects blindly.
- Main/blob SHA write discipline, full diff review, path allowlist, exact-SHA CI inspection, evidence classes, G0–G8 and risk tiers are unambiguous.
- All LOGOS hardware/firmware/physical-operation safety constraints and the two OWNER-SELECTED facts remain intact with their current verification limits.
- Build App remains separate and `BUILD_APP_TASK: NONE`; no Flutter/Android or other app stack is invented.
- Unit tests, Markdown-link/heading audit and tracked-file inventory checks pass; Documentation Validation is terminal SUCCESS for the exact final Code SHA, or explicitly recorded as BLOCKED / NOT RUN with the exact cause.
- Only allowlisted files changed; recursive tree is complete/untruncated; all file writes are read back; residual risks and unrun evidence are recorded.
- Code marks only LOGOS-GOV-001 complete, sets next Code WP to NONE / DRAFT — DISKUSI DECISION REQUIRED, leaves Build App NONE and stops.

#### Dependencies and owner decisions

- No additional technical/hardware decision is required for this documentation-only WP.
- The existing owner-selected controller and Peltier records must retain their evidence class and unresolved verification gates.
- JE X FYZ remains a process/documentation reference only.
- No plugin/tool installation or other external dependency is required.

#### Stop conditions

Stop and return to Diskusi if:
- Live main/tree cannot be verified or a concurrent update invalidates the reviewed baseline.
- A required fix needs a path outside the allowlist.
- The master policy conflicts with a LOGOS safety/owner decision and cannot be reconciled within scope.
- Documentation validation fails for a substantive reason; diagnose and correct only in-scope, without weakening tests/checkers.
- An external operation, source modification, tool install, build, release or physical operation would be required.
- Multiple ready tasks are discovered or checkpoint integrity is ambiguous.


#### Execution result — LOGOS-GOV-001

| Item | Result |
|---|---|
| Final Code validation commit | [fe33ed21a50f42ffa091e9062abaeb5904f8b013](https://github.com/TenzoNkz/Logos-S10-App/commit/fe33ed21a50f42ffa091e9062abaeb5904f8b013) — `docs: clarify exact Code validation commit record` |
| Changed path in final validation commit | `README.md` only; cumulative Code-interaction changes are limited to six existing paths within the 12-file allowlist |
| Documentation Validation | SUCCESS — run [46275543302](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/46275543302), job `141385857277`, exact head SHA `fe33ed21a50f42ffa091e9062abaeb5904f8b013` |
| Unit tests | 12/12 PASS |
| Markdown validation | PASS — 69 Markdown files; no broken local links/fragments |
| Tracked-file inventory | PASS — 75 tracked files matched the inventory |
| Workflow path-filter check | PASS — README change matched the push filter; status/checkpoint-only paths are excluded |
| Local execution environment | NOT RUN — container could not resolve `github.com`; prescribed commands were executed by the hosted workflow on the exact SHA |
| App/Firmware build, firmware compile, hardware/physical checks | NOT APPLICABLE / NOT RUN; excluded by this WP |

The three permanent starters were reviewed for exact command strings, startup sequence, role separation and safety boundaries. `MASTER_PROMPT.md` remains the sole authority. Controller and Peltier evidence classes remain OWNER-SELECTED with exact physical identity/datasheet checks pending. `BUILD_APP_TASK` remains NONE.

| Closeout field | Value |
|---|---|
| Code WP state | COMPLETED |
| READY_FOR_EXECUTION_COMMAND count | 0 |
| Next Code candidate | DRAFT — DISKUSI DECISION REQUIRED |
| Build App task | NONE |
| Physical operations | NONE — no flashing, ArduinoDroid, serial/device, GPIO or load actuation |


### BUILD_APP_TASK

| Field | Value |
|---|---|
| Status | NONE |
| READY_FOR_BUILD_COMMAND count | 0 |
| Source SHA / framework / target / profile | NONE |
| Build/QC/release scope | NONE |
| Reason | No companion-app framework or implementation has been approved. |

### Hardware and product disposition

The repository-quality and documentation baseline remains complete. Hardware-dependent engineering and physical validation remain open. No change to the previous hardware gate is authorized by LOGOS-GOV-001.

| Priority | Required owner input / evidence | Current state |
|---|---|---|
| 1 | Cooling target, required temperature range, heat load and operating environment | OWNER INPUT REQUIRED |
| 2 | Exact physical marking/photo or supplier listing for Peltier 12708 and matching datasheet | OWNER INPUT REQUIRED |
| 3 | Exact ESP32-S3 module shield suffix and DevKitC-1 PCB revision | Pending physical inspection |
| 4 | Supply, TEC driver, wiring, fuse, conductors, protection, pump, heat exchanger, fan, coolant and sensors | NOT SELECTED |
| 5 | Condensation plan and independent electrical/thermal protections | Design not approved |

### Cross-chat dispatch and stop rule

LOGOS-GOV-001 is COMPLETED and no Code WP is currently READY. Return to Diskusi for the next owner requirements decision. No second WP is authorized and Build App remains NONE.



## History policy

This file is a bounded checkpoint, not a transcript. Preserve useful superseded history outside the active markers; the active section alone controls present task authorization.


## Conversation prompt-counter handoff rule — Parent policy 2026-12-01

Each Child subchat (Diskusi!, Eksekusi Code Full!, Eksekusi Build App!) has its own 10-user-message counter. Count one per separately submitted owner message; assistant/tool messages are excluded. The starter-paste message is 1/10. Every assistant response must end with `PROMPT n/10 — STATUS`. Warn at 8, prepare a complete transfer at 9 and close/handoff at 10. Transfer records the source count and current task/evidence state; the new subchat starts at 1/10. If the count is not verifiable, mark UNVERIFIED; do not guess. This is a workflow guard, not a platform-enforced guarantee against lag or force-close.
