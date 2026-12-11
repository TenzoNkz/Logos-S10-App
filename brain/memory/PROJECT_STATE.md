## Consolidated owner-selected wiring baseline — 2026-12-10

- All current logical wiring decisions are consolidated in [WIRING_FINAL_BASELINE.md](../../hardware/WIRING_FINAL_BASELINE.md). The detailed pin map, power tree and component evidence remain in the specialist records linked there.
- Selected design: dual SPI (SPI2/FSPI for 2.8-inch ST7789 + likely XPT2046 touch + built-in SD; SPI3/HSPI for 1.8-inch ST7735), hybrid SD/internal-Flash fallback, 20 unique GPIO assignments, 3 D4184 control inputs, ACS712 whole-bus measurement candidate, 2 WS2812B data outputs through 74AHCT125 and separated +5V_LED / +5V_LOGIC.
- TFT VCC and fixed-brightness backlight LED inputs are intended for the ESP32 3V3 junction only after actual module ratings and combined regulator current are verified. J1-1/J1-2 are the same 3V3 rail.
- Main positive path records F_MAIN then ACS712 IP+/IP− then downstream distribution. A 12.0 V nominal main rail remains the recommended design basis; the owner's 13 V proposal is not approved for direct use with nominal 12 V Peltier/fans. +5V_LED and +5V_LOGIC positive outputs remain separate; common ground/return routing must keep high-current returns out of ESP32 logic traces.
- This is a final logical design baseline, not verified physical wiring or energization approval. Exact module suffix/revision, display VCC/backlight current, MISO tri-state, D4184 terminals/ratings, ACS712 breakout/current-path rating, load datasheets, pump/fan start behavior, fuses, wires, connectors, TVS and transient protection remain open.
- No soldering, continuity check, power-on, measurement, flashing, firmware compile or physical test is claimed by this documentation persistence.

## Owner-authorized TFT 2.8-inch touch bench firmware package — 2026-12-10

- Owner explicitly requested creation of firmware with open Wi-Fi, unauthenticated local OTA, TFT signal correction, active touch and a cooperative no-fixed-delay main loop.
- A scoped task is prepared: `LOGOS-FW-TFT28-TOUCH-001`, status READY_FOR_EXECUTION_COMMAND, base commit `901ff72c146887a36e4ea385b1640b51720af2ea`, recursive tree `5c129ea6bab314114304f24b742c912594ff6f4d` (281 entries, complete).
- Intended source: exactly one sketch at `firmware/sketches/LOGOS_S10_TFT28_TOUCH_TEST/LOGOS_S10_TFT28_TOUCH_TEST.ino`. Scope is limited to the 2.8-inch ST7789, likely XPT2046 SPI touch, open AP and local unauthenticated OTA. No actuators, ACS712, RGB, SD, 1.8-inch TFT, STA or online OTA.
- Task-specific platform baseline: Arduino-ESP32 3.3.5, ESP32S3 Dev Module, 16 MB Flash, OPI PSRAM, existing fatflash partition, based on owner-reported previous build logs. Exact module suffix and DevKit PCB revision remain physically unverified.
- XPT2046 is a likely photo-based controller identification, not verified by a matching BOM/datasheet. Physical touch calibration, board pin continuity, TFT supply/backlight ratings and 3V3 regulator margin remain owner-bench gates.
- Main loop must avoid fixed `delay()`; use `millis()` scheduling, serialized SPI chip selects, MISO GPIO13, touch CS GPIO8 / IRQ GPIO39, TFT CS GPIO10 and inactive SD_CS GPIO2. Keep all load GPIOs untouched.
- Firmware source has not yet been written, compiled, flashed or physically tested. Implementation belongs only to the separate Eksekusi Code Full conversation and only under the exact READY packet. Owner performs ArduinoDroid flashing and all bench tests.

## TFT 2.8-inch, touch and open local OTA source review — 2026-12-10

- A temporary standalone 2.8-inch ST7789 test sketch exists in the current working container only; it is not committed under `firmware/`, and no target compile/flash/physical validation is claimed.
- Source inspection confirms the temporary sketch already opens a passwordless SoftAP and accepts local OTA uploads without username/password. This is requested for a controlled isolated bench only; any nearby AP client can upload firmware.
- The sketch has no working touch path: SPI MISO is configured as `-1`, touch CS is never asserted, T_IRQ is unused and there is no XPT2046 reader or coordinate calibration. The supplied IC close-up appears to show XPT2046; exact module/controller documentation remains pending.
- Proposed touch mapping follows the provisional dual-SPI wiring: SCK GPIO12, MOSI GPIO11, MISO GPIO13, touch CS GPIO8, T_IRQ GPIO39 and display CS GPIO10; SD_CS GPIO2 stays inactive. Shared-MISO tri-state behavior must be verified before SD is enabled.
- JE X FYZ's reusable pattern is cooperative `millis()` scheduling, input edge detection and debounce. Its one-wire TTP223 GPIO driver is not compatible with this SPI XPT2046 interface.
- The static dashboard is drawn only when dirty; a whole-panel brightness pulse should be isolated as a power/backlight/ground issue before changing rendering. Data artifacts require SPI/CS/DC/RESET and clock/mode diagnostics.
- Canonical details and acceptance checks: [TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md](../../docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md).
- Firmware framework/toolchain and exact ESP32-S3 module suffix/PCB revision remain unselected/unverified in the canonical firmware records. No CODE_WORK_PACKAGE is active.

## Whole-bus current sensing and protection architecture — 2026-12-10

The owner proposes a main buck output followed by one ACS712 20 A module and then a shared downstream distribution bus. This is a suitable location for aggregate current monitoring if every downstream branch positive leaves the bus after the sensor. Proposed path: `MAIN_BUCK_OUT+ → F_MAIN → ACS712 IP+ → IP− → MAIN_POSITIVE_DISTRIBUTION`. The buck negative does not pass through the sensor. The sensor only measures; fuse, branch protection and independent cutoffs remain mandatory.

The recommended main-bus design basis remains 12.0 V, not 13 V applied directly to the owner-reported nominal 12 V Peltier/fans. The Peltier needs a dedicated current-controlled power stage with independent hot-side thermal and coolant-flow interlocks. D4184 boards are switches, not current regulators. Use separate DC-rated branch fuses at the take-off for TEC, fans, pumps/9 V converter, RGB/5 V LED converter and ESP32/5 V logic converter. Keep LED 5 V separate from logic 5 V.

ACS712 ADC conditioning candidate: module VCC from +5V_LOGIC; OUT through 10 kΩ top / 9.1 kΩ bottom (1% candidate) to GPIO1 ADC1_CH0, with 100 nF from ADC node to common GND. Approximate scale 0.476; 0 A output ≈1.19 V, ±20 A output ≈0.24–2.14 V, and sensitivity ≈47.6 mV/A. Inspect the exact breakout and recalibrate before adoption. Account for Espressif's ADC first-5-ms startup voltage restriction.

WS2812B protection parts: two 74AHCT125 channels, 330 Ω candidate series resistor per DIN, 500–1000 μF bulk capacitor at each LED rail entry; use separate +5V_LED and +5V_LOGIC outputs. Other protection candidates include DC-rated main/branch fuses, DC disconnect, appropriately selected bus TVS, motor transient suppression and input pull-downs if D4184 boards lack onboard default-OFF bias.

Canonical design: [POWER_TREE.md](../../hardware/power/POWER_TREE.md), [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), [COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md). All fuse values, wires, TVS selection and exact breakout ratings remain NOT VERIFIED. No physical wiring or energization is claimed.

---

## Provisional physical GPIO map and low-voltage wiring — 2026-12-10

A candidate ESP32-S3 DevKitC-1 J1/J3 pin map has been recorded in [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md). It assigns:
- GPIO12 SCLK, GPIO11 MOSI, GPIO13 touch MISO (if SPI touch).
- TFT 2.8: GPIO10 CS, GPIO7 D/C, GPIO5 RESET, GPIO21 backlight-driver control.
- TFT 1.8: GPIO9 CS, GPIO6 D/C, GPIO4 RESET, GPIO47 backlight-driver control.
- Touch: GPIO8 CS and GPIO2 IRQ (if exposed/required).
- Three D4184 modules: GPIO14/15/16 TRIG/PWM, one each.
- Two WS2812B data paths: GPIO17/18 through 5 V AHCT/HCT buffer.
- ACS712: GPIO1 / ADC1_CH0 via voltage conditioning, not directly from module OUT.

This consumes all 19 conservative candidate GPIOs, with no spare. The choice follows Espressif's DevKitC-1 v1.1 J1/J3 header tables but remains a proposed map until exact ESP32 module marking, PCB revision and header orientation are inspected. No pin was bench-tested.

Owner's preferred screen power route: display VCC from ESP32 3V3 J1 pin 1/2 and display GND to common ESP32 GND. This is conditional on each exact module accepting 3.3 V and the combined TFT/touch load fitting the board 3V3 regulator current with margin. The earlier single +5V_STEPDOWN proposal is superseded: use separate +5V_LED for WS2812B and 74AHCT125, and +5V_LOGIC for ESP32 and ACS712 VCC. Keep both converter outputs separate and isolate external +5 V from ESP32 5V/USB VBUS while USB powers the board. D4184 control GND is common, but screw-terminal load rails remain separate and unassigned pending rear-side labels/current ratings.

Documentation Validation passed on hardware design SHA `4aed4eea1dda81cbd55bbc80c02c0142129cd7cf`: [run 48365346378](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/48365346378), job `148522756638`; 64 tests, task-slot checks, Markdown links and inventory passed. The validation checks documentation/repository integrity only, not electrical or physical safety.

Canonical power record: [POWER_TREE.md](../../hardware/power/POWER_TREE.md). Canonical BOM: [COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md). All are provisional design records; no physical wiring or energization is approved.

---

## Owner-confirmed D4184 MOSFET module and WS2812B data topology — 2026-12-10

The owner has supplied a front-side photo of the blue D4184-style module and confirmed three modules, each independently controlled. The visible two D4184-marked devices (Q1/Q2) are interpreted against a matching XY-MOS/D4184 reference as a parallel switching stage with one TRIG/PWM input and GND reference per board. Therefore three physical modules use three independent GPIO control outputs, not six. Exact board SKU/revision, underside terminal mapping, continuous current/thermal rating and protection remain unverified.

The owner also confirms two independent WS2812B data paths, one DIN output GPIO per chain/zone. The LED pixel count, strip revision and total 5 V current budget remain open. A 5 V AHCT/HCT data buffer is the conservative interface unless the exact WS2812B revision guarantees 3.3 V logic.

The conditional GPIO budget is now owner-confirmed for signal counts: 13 shared-SPI TFT/touch and independent screen controls + 3 MOSFET TRIG/PWM + 1 conditioned ACS712 ADC + 2 WS2812B data = 19. This consumes the conservative candidate pool with no spare. No physical GPIO numbers are allocated.

Canonical details: [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), [COMPONENT_REGISTER.md](../../hardware/components/COMPONENT_REGISTER.md). Pinout commit `e760faf57e83e45a151f2f6eb5f0a71be21c9adb`; component commit `3fa67e263a921156d88fd4290b8af62745bc864b`. Matching module reference [D4184 / XY-MOS sheet](https://make.epfl.ch/storage/media/1426/Module_D4184.pdf) is a family/layout comparison, not an exact manufacturer datasheet for the owner's board.

---
## Dual-TFT wiring and GPIO budget — provisional owner discussion — 2026-12-10

The owner requests two independently controlled TFT displays (2.8-inch with touchscreen and 1.8-inch), three MOSFET modules, one ACS712 module and two RGB data paths. The provisional design uses a shared SPI bus but keeps each TFT's CS, D/C, RESET and backlight control independent; sharing SPI does not force identical screen content or simultaneous updates.

The documented baseline is 13 GPIO for both displays/touch, plus 3 MOSFET controls, 1 conditioned ACS712 ADC input and 2 addressable RGB data lines: 19 GPIO total, with no spare in the conservative candidate pool while pad-JTAG remains reserved. Separate SPI buses are estimated at 21 GPIO. These totals assume one logic input per MOSFET module and addressable RGB. Separate TRIG/PWM inputs or analog RGB change the count. No physical GPIO numbers are allocated.

Canonical details and constraints: [PINOUT_REGISTER.md](../../hardware/pinout/PINOUT_REGISTER.md), commit `cf0b2c9c752ad43501d4afbcc9769d8e00b31fe3`. Documentation Validation passed on exact SHA (run `48361244728`, job `148508066931`). Physical board/module identification, the 2.8-inch touch interface, MOSFET input topology, RGB type, ACS712 branch and analog conditioning remain unverified. No firmware, electrical implementation or physical operation is claimed.

---

## DEC-BRAIN-020 adoption — Build App trigger ownership — 2026-12-04

- Adopted Parent owner decision DEC-BRAIN-020: Code Full App pushes trigger source-quality CI only; they must not automatically start Android Build App or create an APK.
- LOGOS is already aligned at inspected source HEAD `5d4e21dc7c5b8bd5b09b42c2dc434b7d435ff586`: `.github/workflows/app-code-validation.yml` performs Source Validation on App changes; separate `.github/workflows/app-validation.yml` starts initial Build App only from owner issue/workflow_dispatch and explicitly skips ordinary pushes.
- The Build App workflow permits follow-up push execution only for a task-marked repair commit when BUILD_APP_TASK is IN_PROGRESS, retry is enabled after a recorded failing step, exact REPAIR_COMMIT_MARKER and WRITE_SCOPE checks pass, and the repair-cycle cap is respected.
- The Build App task template already requires an exact issue title, marker, TASK_ID and EXPECTED_SOURCE_SHA payload. The Build App starter now instructs the executor to create that owner-authored issue from the Child Build App conversation after source/task preflight.
- Current Child task slots: CODE_WORK_PACKAGE=NONE; BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004. Owner-authored issue #8 was consumed; Build App workflow run 47372455755 / job 145178660420 succeeded. One Debug APK and artifact were built and round-trip verified; no Firmware/hardware/physical action occurred.
- Canonical Parent decision: [DEC-BRAIN-020](https://github.com/TenzoNkz/Brain-Memory/blob/f74373d8e8a2c7ae35ebbfeac49b818a8c2411ea/brain/registries/decisions/DECISION_LOG.md#dec-brain-020).

## Parent-owned global reset — DEC-BRAIN-019 — 2026-12-04

Parent task: `BRAIN-GLOBAL-CHILD-EXECUTION-RESET-001` — COMPLETED. Parent Eksekusi is global Child Code Full and does not run App builds; Parent Diskusi is global Child-Diskusi equivalent. LOGOS CODE_WORK_PACKAGE is NONE; BUILD_APP_TASK LOGOS-APP-DEBUG-BUILD-004 is COMPLETED. The linked LOGOS-APP-REGRESSION-001 source closeout remains COMPLETED; tasks 001/002/003 remain SUPERSEDED. Android Debug APK build/QC/artifact round-trip succeeded in run 47372455755 / job 145178660420. No production release is claimed.

Child Build App remains a separate local execution lane. Future BUILD_APP_TASK packets must define WRITE_OBJECTIVE, exact WRITE_SCOPE, REPAIR_BASE_SHA, MAX_REPAIR_CYCLES, REPAIR_RETRY_ENABLED, REPAIR_COMMIT_MARKER and Failing step record. WRITE_SCOPE=NONE is run-only with zero repair cycles; non-empty scope allows only minimum evidence-led repairs on exact listed paths/operations. Parent Eksekusi never invokes that lane.

The existing Flutter App remains present and unchanged. The LOGOS simulator remains local-only. ESP32-S3/Peltier identity, power/thermal/hydraulic design, Firmware architecture, GPIO allocation and physical procedures remain open and governed by their own local requirements/safety records. No BLE, Wi-Fi, USB, serial, GPIO, sensor, actuator, hardware, signing, release, flashing or physical operation is performed by this reset.

## Historical Parent global execution-lane adoption — 2026-12-03 (superseded)

`BRAIN-GLOBAL-EXECUTION-LANES-001` / DEC-BRAIN-017 is retained below as historical evidence. Its old Child Build App task mirror and REPAIR_ALLOWLIST contract are not current authority. The completed regression/source validation remains valid evidence but does not authorize any current Build App task.
## Historical Parent global execution-lane adoption — 2026-12-03

Parent BRAIN-GLOBAL-EXECUTION-LANES-001 is adopting DEC-BRAIN-017 in LOGOS. All Child roles read the full repository; write authority is task scoped. Parent global work orders authorize their exact enumerated paths without duplicate Child approvals. LOGOS-APP-REGRESSION-001 remains COMPLETED. LOGOS-APP-DEBUG-BUILD-002 is superseded by LOGOS-APP-DEBUG-BUILD-003, which retains the same non-publishing Debug APK/QC/checksum/artifact-round-trip objective and adds a bounded App/build repair contract. Task 003 is DRAFT pending checker/workflow contract validation and exact-SHA Documentation Validation. Source Validation 47058826393 / 144088908336 remains SUCCESS on ab8001c671ded5eca19cdf696878d79b0cd891ca (15/15 tests). No issue trigger, Build App run or APK is active.

# Logos S10 — Project State

Last reconciled: 2026-12-04 (Asia/Jakarta) — LOGOS-APP-REGRESSION-001 and dependent Build App task LOGOS-APP-DEBUG-BUILD-004 are COMPLETED; Android Debug APK built and artifact round-trip verified; hardware design remains open

## Current phase

**FLUTTER ANDROID CODE FULL SOURCE CLOSEOUT AND CHILD BUILD APP ACCEPTANCE COMPLETED — HANDSET WTC REQUIREMENTS OPEN**

The repository structure follows the shared Brain/JE governance layout. The existing Android-only Flutter App remains present under app/. Code Full task LOGOS-APP-REGRESSION-001 completed at source SHA  ab8001c671ded5eca19cdf696878d79b0cd891ca and tree SHA 9297f4b9fa82ad1d6c239c50c7a0406f791c10f3. Source Validation run 47058826393 / job 144088908336 succeeded on that exact SHA with Flutter 3.50.1, Dart 3.14.0 and 15/15 tests. Only app/test/widget_test.dart changed in the Code Full delta. Dependent Child Build App task LOGOS-APP-DEBUG-BUILD-004 completed successfully in run 47372455755 / job 145178660420 on execution SHA b6b89cde2aa8219c07720c0a0232da0843f30e07. The APK is 157838350 bytes with SHA-256 8a4ab4a7dd243310a5be863150494e61f9e12571e6ee66d7ae2e67d57a461feb; artifact logos-s10-ultra-debug-apk ID 15860161922 passed one-file, size, SHA-256 and byte-for-byte round-trip verification. Product requirements, electrical/thermal design, Firmware architecture and physical test procedures remain open.

## Owner-provided inputs

| Item | Current record | Evidence / limitation |
|---|---|---|
| Project | Logos S10, Peltier-based watercooling system | OWNER-REPORTED |
| Selected controller | ESP32-S3 DevKitC-1 N16R8 | OWNER-REPORTED from supplied product image/title and explicit confirmation |
| Selected Peltier | 12708 [12 V / 8 A] | OWNER-REPORTED selection; exact manufacturer, full marking/variant and matching datasheet not verified |
| Firmware flashing | Owner manually uses ArduinoDroid | OWNER-REPORTED; all flashing remains owner-operated |
| Cooling target and method | Handphone using a WTC (Water Cooling) concept | OWNER-DEFINED — exact phone/model, operating profile, interface and performance targets are not yet defined |

The controller and Peltier selections establish the intended DIY BOM, not complete physical identification or design approval. The controller's exact module shield suffix, manufacturer SKU and PCB revision remain uninspected. The Peltier's '12708 [12 V / 8 A]' designation is owner-reported; manufacturer/supplier, complete model/ordering suffix and matching datasheet remain unverified. The rating must not be used for electrical or thermal sizing until the physical part is matched to its manufacturer document.

## Repository reference policy

| Source | Status | Use |
|---|---|---|
| LOGOS S10 canonical repository | AUTHORITATIVE | Owns all LOGOS requirements, hardware facts, safety constraints, approvals and execution checkpoint |
| JE X FYZ repository | PRIMARY REUSABLE REFERENCE | Provides proven patterns for repository governance, documentation layout, status lifecycle, handoffs, risk-adaptive review and quality gates |

Live comparison snapshot verified 2026-11-29: JE X FYZ main HEAD c50cf772b2a1d3ad077c849f07bda8dde0e858fc; tree 3023020de7789c712930a1b17a02e819b2fed466; 207 recursive entries, 152 file blobs, 55 tree nodes, truncated=false. LOGOS comparison baseline for the same review: main HEAD ae0a6dcd628fe0898d7dd5a318dad013f9c0c7d2; tree cee8c0d6e914a794dec577116cb784170404b904; 109 entries / 75 blobs / 34 tree nodes, truncated=false. These are dated comparison snapshots, not permanent pins to future main branches.

JE-specific product, application, Flutter, ESP32-C3, BLE/P1, OTA, electrical, GPIO, build and release assumptions are explicitly excluded unless independently required and approved for LOGOS.

## Verified repository and process state

| Area | Verified state |
|---|---|
| Canonical repository | TenzoNkz/Logos-S10-App, branch main |
| Workspace topology | Three independent subchats: Diskusi!, Eksekusi Code Full! and Eksekusi Build App! |
| Code ownership | Eksekusi Code Full! owns ESP32-S3 Firmware and repository-Code work through CODE_WORK_PACKAGE |
| App source ownership | Eksekusi Code Full! owns approved Flutter App source and App-owned tests through CODE_WORK_PACKAGE |
| Build/QC ownership | Eksekusi Build App! owns Flutter/Android checks, Debug APK build/QC and artifact evidence through BUILD_APP_TASK. Minimum build-blocking repairs are allowed only under exact task WRITE_OBJECTIVE/WRITE_SCOPE and retry/cycle gates; WRITE_SCOPE=NONE is run-only |
| Physical operations | Firmware flashing and hardware operation remain owner-operated |
| Skills | Nine canonical engineering skills and nine byte-identical compatibility mirrors |
| Reusable templates | Three subchat starters; CODE_WORK_PACKAGE and BUILD_APP_TASK slots; ADR, requirement, component, research and test templates |
| Inventory | Live main tree SHA `a696bdcb5bba83123bce4e4c62f3e59d79248221`: 279 entries / 174 blobs, `truncated=false`. Latest exact inventory validation: Documentation Validation run `46880773858`, exact SHA `2f015b956f0f09e18ab383824e8ee2f6cc389729`, 174 tracked files; current tree was independently reloaded after the final status commit. |
| Documentation CI | Latest governance/content validation: run 46310288786, job 141494908126, exact commit a6067125a9495eef0bf5e426d8bb19146bfecd5a; 12/12 checker tests, 70 Markdown files and 76 tracked-file inventory entries passed |

The historical documentation CI result records 12/12 unit tests, 69 Markdown files scanned, 75/75 inventory entries and nine identical skill mirror pairs. It does not compile App/Firmware or validate physical hardware.

## Verified manufacturer findings

- ESP32-S3-DevKitC-1 is a board family using ESP32-S3-WROOM-1, WROOM-1U or WROOM-2.
- Espressif's official DevKitC-1 ordering table includes N16R8V / WROOM-2-N16R8V; the WROOM-1 datasheet separately lists WROOM-1-N16R8.
- If WROOM-1-N16R8 is the exact module, its published variant is 16 MB Quad SPI Flash, 8 MB Octal SPI PSRAM and a -40 to +65 °C module ambient range.
- Applicable octal-memory configurations reserve GPIO35, GPIO36 and GPIO37 for internal memory communication.

## Not established

| Domain | Unknown / unverified facts |
|---|---|
| Controller | Exact physical module suffix, manufacturer SKU and PCB revision |
| Cooling requirement | Exact handphone make/model, case/accessory state, required temperature outcome, heat load, ambient envelope and operating duty |
| Thermoelectric stage | Owner-selected 12708 [12 V / 8 A]; exact manufacturer/variant, matching datasheet, drive conditions and thermal interface |
| Power | Supply, current capacity, driver, wiring, fuse and protection |
| Watercooling | External handset contact interface/cold plate, pump, reservoir, radiator/heat exchanger, fans, coolant, flow sensing and plumbing |
| Instrumentation | Sensor models, placement, calibration and independent cut-outs |
| Control/software | GPIO map, embedded firmware framework, hardware control algorithm and sensor/actuator interfaces remain open; the approved English-only dark Liquid Glass Flutter App specification remains at docs/product/APP_SPECIFICATION.md; the existing Android-only Flutter simulator is present under app/ and passed exact-SHA Source Validation run 46879212450 on source SHA 8971e6c0da2e45de11ea2b11769c8547a776c83e; BUILD_APP_TASK LOGOS-APP-DEBUG-BUILD-001 is READY and read-only; embedded TFT implementation remains separate Firmware work |
| Validation | Physical thermal performance, electrical safety, condensation performance and any certification |

## Next requirements inputs

The owner has defined a handphone as the cooled object and WTC as the intended cooling concept. The exact thermal/performance design basis remains open.

| Input | Required evidence / action | Current state |
|---|---|---|
| Phone operating envelope | Phone model, case/accessory state, ambient range, workload and duty cycle | Phone model intentionally deferred until the thermal interface/design basis is ready |
| Cooling target | Required temperature outcome, heat load and acceptable operating conditions | OWNER-DEFINED target category; numeric requirements OPEN |
| 2.8-inch TFT/touch | Full board photos, header map, touch controller and electrical/logic levels | Awaiting delivery and inspection |
| 1.8-inch TFT | Verify module VCC, backlight current and logic levels from its exact documentation | Main header SOURCE-INSPECTED from owner photos; electrical limits NOT VERIFIED |
| ESP32-S3 | Exact module shield marking/suffix and DevKitC-1 PCB revision | Physical verification pending |
| Peltier 12708 | Full marking or exact supplier listing plus matching manufacturer datasheet | OWNER-SELECTED; identity/datasheet NOT VERIFIED |
| Pumps, fans, converters | Exact model/board identities, current/start behavior, flow and control interfaces | OWNER-REPORTED / OWNER-PROPOSED; verification incomplete |

The active checkpoint also records the owner decision that microSD is not used and keeps shared-SPI versus separate-SPI display wiring as an unresolved design choice. Do not allocate GPIO, select power hardware, assign fuses/wires or energize loads until the required identities, electrical limits and safety design are verified.

## Governance and workspace prompt alignment — LOGOS-GOV-001 COMPLETED

- `brain/policy/MASTER_POLICY.md` remains the sole operating, permission, safety and lifecycle authority. The repository maintains three copy-ready starters for Diskusi!, Eksekusi Code Full! and Eksekusi Build App!, each in its own permanent conversation.
- LOGOS engineering and owner decisions remain authoritative. No JE application framework, ESP32-C3 assumptions, BLE/P1 protocol, OTA behavior, electrical design, GPIO map, hardware choice or release process was imported.
- `LOGOS-GOV-001 — Governance & Prompt System Alignment` completed as a Tier 3 documentation/governance task. Its scope was documentation/governance; App/Firmware source, physical hardware and release operations were excluded.
- The later shared-Brain adoption validation supersedes the earlier governance-only baseline: run `46310288786`, job `141494908126`, exact validated content commit `a6067125a9495eef0bf5e426d8bb19146bfecd5a`; 12/12 checker tests, 70 Markdown files and 76 tracked-file inventory entries passed.
- Hosted Documentation Validation is the recorded execution evidence. Do not treat it as App/Firmware compilation or physical validation.
- The current owner-approved App stack is Flutter stable 3.50.1 / Dart 3.14.0, with official material_ui 1.11.1. The Android App is a local UI simulator/reference for the later ESP32-S3 two-TFT interface, not firmware or a hardware-connected controller. Owner-confirmed baseline: English-only dark Liquid Glass in gray/charcoal/black with restrained gold accents. Flutter source is PRESENT under app/ and passed Source Validation run 46879212450 at exact source SHA 8971e6c0da2e45de11ea2b11769c8547a776c83e. The canonical UI specification is preserved at docs/product/APP_SPECIFICATION.md. LOGOS-FLUTTER-001, LOGOS-FLUTTER-CODE-002 and LOGOS-FLUTTER-REBUILD-001 are superseded as active dispatches.

## Owner-defined cooling target — handset WTC

The owner has defined the cooled object as a handphone and the intended cooling method as WTC (Water Cooling). Evidence class: OWNER-DEFINED. This fixes the target category and cooling concept only. Exact handset model, operating workload, case/accessory state, surface/cold-plate interface, temperature target, heat load, ambient envelope, coolant loop and all component selections remain open. Coolant is not to contact the phone; condensation and leakage protections must be designed against the actual operating conditions.

## Workflow quality alignment — LOGOS-FLOW-002 COMPLETED

- Reconciled LOGOS workflow governance against the live JE X FYZ process reference without transferring JE application/firmware source, product requirements, frameworks, dependencies, plugins, hardware assumptions or release behavior.
- Added a formal per-file review/disposition/closure model to the existing repository upgrade register; the 75-path inventory remains path-completeness evidence and does not falsely imply all content has been individually audited.
- Added minimal-correct / anti-AI-slop controls: evidence traceability, YAGNI, no fabricated claims/results, no generic filler or duplicate authority, and findings only when substantiated.
- Historical prompt review removed dispatch tokens from three starters at that time. The owner has since restored three explicit, role-specific starters with exact commands; brain/policy/MASTER_POLICY.md remains the sole authority for their workspace permissions.
- No application/firmware source, tests, executable configuration, workflow, dependency, release, build or physical operation was changed or run.

## Current owner-selected hardware — evidence unchanged

| ID | Selection | Evidence / outstanding verification |
|---|---|---|
| CTRL-001 | ESP32-S3 DevKitC-1 N16R8 | OWNER-SELECTED; exact physical module suffix and board revision pending |
| TEC-001 | Peltier 12708 [12 V / 8 A] | OWNER-SELECTED; manufacturer, complete variant and matching datasheet pending |

Neither selection authorizes electrical sizing, GPIO allocation, Peltier energization or physical testing. Owner manual flashing via ArduinoDroid remains the only flashing path; ChatGPT never flashes or operates hardware.


## Owner-proposed USB-C input and 12 V conversion path — 2026-11-29

The owner has proposed this power chain: 140 W USB-C charger targeting 28 V / 5 A → Type-C PD EPR decoy via cable → 28 V DC → 300 W / 20 A CC/CV buck → 12 V output bus. Evidence class: OWNER-PROPOSED, NOT APPROVED.

A power calculation gives (28\,V\times5\,A=140\,W) maximum input. Using 86% nominal efficiency from a reference sheet for a similar converter family gives about 120.4 W / 10.0 A at 12 V. Using the seller's “up to 95%” claim for the pictured converter class gives about 133 W / 11.1 A. Exact converter identity, efficiency, continuous output and thermal derating are not verified. The 15 A / 20 A converter label cannot overcome the 140 W source limit.

A 28 V / 5 A USB-C point requires USB PD EPR negotiation and an EPR-capable cable. The exact charger PDO table, decoy model/controller and cable identity remain pending. The pictured buck's exact manufacturer/model, non-isolated behavior and protection details also need verification. No protection devices, wiring, connector, branch allocation or 12 V load budget is approved.

The phone's exact model is deliberately deferred for this source-power-path discussion; it remains required later for handset thermal-interface and condensation design.

## Owner-supplied DIY hardware list — 2026-11-30

The owner has provided a planned component list and quantities. Evidence class: OWNER-REPORTED / OWNER-SELECTED INTENT; procurement status was not stated and exact board variants are not all verified.

| Component | Qty | Current record | Open verification |
|---|---:|---|---|
| Peltier 12708 [12 V / 8 A] | 1 | Previously owner-selected | Exact manufacturer/physical variant and matching datasheet |
| 12 V DC fan | 2 | Owner-selected intent; owner now proposes a 13 V main-bus feed, not approved | Fan model, current/startup current, airflow/static-pressure curves and explicit permission for 13 V if retained |
| Coolant pump | 2 | Owner clarifies both are nominal 12 V pumps; proposes MP2315 #1 at 9 V to slow them because 12 V is too fast; owner defines hydraulic parallel connection | Exact model, minimum start/operate voltage, current/startup current, brushless/brushed topology, flow/head curves, PWM support and parallel-branch check-valve requirements |
| MP2315 buck modules | 3 | Owner proposes 9 V for two pumps, 5 V for RGB and 5 V for ESP32/display from the latest 13 V main bus | Exact module PCB variant and thermal derating; 13 V is inside MP2315 IC input range (4.5–24 V), but never feed directly from 28 V EPR |
| ACS712 20 A current sensor module | 1 | Photo shows terminal block and VCC/OUT/GND | Exact IC suffix, module variant, terminal rating, calibration and safe ESP32-S3 analog conditioning |
| D4184 MOSFET switch module | 3 | Photo shows two devices marked D4184 and GND/TRIG/PWM area | Exact fitted MOSFET suffix, board schematic, trigger compatibility, current/voltage and thermal ratings |
| TFT SPI 2.8-inch touchscreen | 1 | Photo marking 240 × 320, microSD socket, T_* signal labels; owner reports ST7789 | Exact controller IC, touch IC, logic/supply voltage, backlight current and pinout |
| TFT SPI 1.8-inch | 1 | Photo marking 128 × 160; owner reports ST7735 | Exact controller variant, voltage, pinout and SD behavior |
| RGB LED | TBD | Owner proposes 5 V auxiliary rail | LED type, quantity, current, driver and topology |

MPS specifies the MP2315 IC for 4.5–24 V input and up to 3 A continuous output, with the module board's thermal limit still dependent on its physical implementation. The latest proposed 13 V main bus is inside the IC input range; the 28 V EPR bus is not. The MP2315 product page is currently marked not recommended for new designs, although production continues for existing customers.

Allegro specifies the ACS712 20 A IC variant as a ±20 A bidirectional sensor with 100 mV/A nominal sensitivity and 5 V supply. Its analog output can exceed the ESP32-S3's 3.6 V absolute input maximum near the positive full-scale current. No direct connection to an ESP32-S3 ADC is approved; signal conditioning and calibration remain required.

The D4184 MOSFET modules, touch/display controllers and module-level current ratings remain SOURCE-INSPECTED only at visual/family level. Device datasheets do not approve a complete module board. No GPIO, driver/load assignment, power branch, fuse or thermal setpoint is approved.

The earlier 12 V load estimate is superseded by the latest 13 V proposal. At 13 V, the total output-current estimate is 9.26–10.23 A across all branches. The two 9 V pumps, two fans, three MP2315 inputs, displays/backlight/SD/touch and RGB loads remain unquantified. A fixed-resistance illustration for the TEC gives 8.67 A / 112.7 W at 13 V but is not an operating-point prediction; margin for all other loads could be very small.


## Latest owner-proposed 13 V / 9 V / 5 V power and pump allocation — 2026-11-30

The owner has superseded the earlier 12 V main-buck setpoint proposal with a new 13 V proposal, with this downstream allocation:

- Main buck output: 13 V (OWNER-PROPOSED / NOT APPROVED).
- MP2315 #1: proposed 9 V reduced supply for two pumps originally rated 12 V, because the owner says they run too fast at 12 V; owner states the pump branches are hydraulically parallel. The 9 V minimum operating/start voltage remains unverified.
- MP2315 #2: 5 V for RGB lighting.
- MP2315 #3: 5 V for the ESP32-S3 and both TFT displays.
- One D4184 module proposed for the Peltier; one for the two 12 V fans.

This is an owner-proposed topology only. The 13 V rail is 8.3% above the stated 12 V nominal values for both the Peltier and fans; no exact manufacturer data currently permits that overvoltage. The recommended nominal main rail remains 12 V until exact device datasheets establish a permitted higher operating point. A Peltier should not be “overclocked” by blanket voltage increase; its current and cooling performance depend on temperature and thermal operating point, and higher current increases hot-side rejection demand.

Using the previously documented illustrative main-buck efficiency assumptions (86–95%), 140 W input gives 120.4–133 W output. At 13 V this is 9.26–10.23 A for all downstream branches combined, not for the Peltier alone. A simple fixed-resistance illustration from 12 V / 8 A gives about 8.67 A / 112.7 W at 13 V and only 7.7–20.3 W remaining for all other loads and conversion losses; this is not a valid TEC current prediction and must not be used as a design rating.

The owner clarifies that both pumps are nominal 12 V units, run too fast at 12 V, and remain running/fast even at 5 V under the owner's reported observation. The owner prefers 9 V as a reduced operating supply, not as the pumps' rated voltage, and defines the hydraulic connection as parallel. This is positive qualitative owner-reported evidence that these particular pumps tolerate low-voltage operation under the observed condition; test conditions, simultaneous operation, pump-terminal voltage, current, measured flow/head, duration and restart behavior were not supplied. Exact pump models, brushless/brushed topology, internal driver and flow/head curves remain unknown. One MP2315 module is proposed for both pumps. MP2315 IC input range is 4.5–24 V and its chip-level continuous output rating is 3 A; the exact module board may be thermally derated below that value. Combined pump current must fit the exact module's derated capacity. Parallel operation requires a combined pump/system curve assessment and evaluation of a non-return valve on each discharge branch to prevent backflow through a stopped pump; valve pressure loss must be included.

The MOSFET function is owner-proposed for ON/OFF and PWM. This does not establish current regulation: PWM duty changes average power only when the load and driver support it. A generic D4184 board is not verified as a Peltier current regulator. Fan control also depends on whether the fan is 2-, 3- or 4-wire; many 4-wire fans use a dedicated PWM signal while keeping their rated supply voltage constant. Do not PWM a fan or pump power line without its own datasheet/control specification.

Five new open safety items are recorded: RISK-018 (13 V overvoltage on nominal 12 V TEC/fans), RISK-019 (MOSFET PWM/current-control assumptions), RISK-020 (two nominal 12 V pumps proposed at 9 V on one MP2315 and loss-of-flow risk), RISK-021 (qualitative 5 V operation does not yet prove adequate combined flow/restart under the final loop head), and RISK-022 (parallel-branch backflow/flow imbalance). No GPIO, current limit, fuse, wire, connector, branch protection, PWM frequency, pump hydraulic topology, TEC driver, temperature setpoint or physical operation is approved.

## Owner-reported pump operation at 5 V — 2026-11-30

Owner says both nominal 12 V pumps remain running and still feel fast even at 5 V. The owner therefore considers 9 V safe and appropriate to reduce speed. Evidence class is OWNER-REPORTED qualitative operation, not a documented bench-validation record: no measured pump-terminal voltage, current, flow, head, test duration, individual/both-pump status, or restart conditions were supplied. This supports 9 V as a plausible preferred operating point for the owner's actual pumps; it does not prove the final parallel loop will meet the required flow/pressure. The pump voltage rating remains 12 V owner-reported; do not reclassify them as 5 V or 9 V rated.

## Owner request — dual SPI TFT displays and ESP32-S3 pin planning — 2026-11-30

The owner wants both displays attached directly to the same ESP32-S3 DevKitC-1. DISP-001 is a 2.8-inch SPI TFT with owner-reported ST7789, visible T_* touch signals and a microSD socket. DISP-002 is a 1.8-inch SPI TFT with owner-reported ST7735 and microSD markings. Exact touch-controller IC, header pin order and display-board voltage/logic details remain unverified.

The two display controllers can share one general-purpose SPI bus if each peripheral has an individually controlled CS and compatible SPI/logic behavior. Shared SCLK/MOSI/MISO lines plus per-device CS are the normal multi-device topology. The touch peripheral and each SD socket can also be bus devices, with their own CS and touch IRQ if used. A preliminary budget is approximately 13–15 GPIOs if both displays, touch and both SD sockets are all enabled with mostly separate control signals; sharing D/C/reset/backlight or leaving SD unused reduces the count.

Official ESP32-S3-DevKitC-1 family references identify GPIO0, GPIO3, GPIO45 and GPIO46 as strapping pins; GPIO33–37 are reserved for Octal flash/PSRAM in the general ESP32-S3 hardware guideline (the DevKitC-1 header guide specifically marks GPIO35–37); GPIO19/20 are native USB D−/D+; GPIO43/44 are UART0 TX/RX connected to the USB-to-UART bridge. The onboard addressable RGB LED uses GPIO48 on initial DevKitC-1 and GPIO38 on v1.1. Reserve those pins as appropriate. GPIO39–42 are pad-JTAG signals and should remain available if JTAG debugging is intended.

A provisional pool of about 19 GPIO candidates exists if the above pins and pad-JTAG are reserved. This suggests two displays are feasible but leaves a tight budget for independent MOSFET controls, current/temperature/flow sensing, fan tach/PWM, RGB and buttons. An I2C GPIO expander can add low-speed digital I/O if needed; do not use it for timing-critical PWM/tach without validating the interface.

No GPIO is allocated or approved. The selected N16R8 board's exact module marking, N16R8/N16R8V suffix, vendor and PCB revision remain to be physically confirmed; the initial/v1.1 LED pin difference makes this mandatory. See hardware/PINOUT_REGISTER.md for the complete pin exclusions and preliminary SPI topology.

## Owner clarification — 1.8-inch TFT header, no SD and independent SPI option — 2026-11-30

Owner confirms microSD will not be used on either display. Owner-supplied photos of the actual 1.8-inch SPI TFT show an eight-pin main header labelled LED, SCK, SDA, A0, RESET, CS, GND and VCC. There are six signal/control pins and two power pins. The separate SD_CS/SD_MOSI/SD_MISO/SD_SCK pads are unused. On this SPI-marked module, SDA is serial data/MOSI, A0 is D/C (not analog input), and LED is the backlight signal. The photo does not verify exact ST7735 IC variant, module VCC range, logic tolerance or backlight current.

The owner asks about assigning fully separate GPIO/SPI pins to each display. Both architectures remain valid:
- Shared bus: common SCLK/MOSI and MISO for the 2.8-inch touch controller if required; separate CS for each TFT and touch. D/C/RESET may be shared if supported; backlights can remain separate. Revised screen+touch budget with SD unused is approximately 10–13 GPIO.
- Independent buses: ESP32-S3 has user GP-SPI hosts SPI2 and SPI3 with independent signals. The 1.8-inch display uses up to six GPIOs (LED, SCK, SDA/MOSI, A0/D-C, RESET, CS); 2.8-inch display and touch use the second bus. Total preliminary estimate is approximately 14–15 GPIO and depends on the not-yet-arrived 2.8-inch board.

The owner has not yet selected a final bus topology. No GPIO numbers are assigned. Recommended default is the shared bus for lower GPIO consumption unless the physical modules or later software integration justify separate buses. See hardware/PINOUT_REGISTER.md for the inspected header and detailed pin budget.

## Owner feature direction — LOGOS S10 ULTRA embedded UI — 2026-11-30

Owner initially requested an English-first embedded interface branded “LOGOS S10 ULTRA” with “DEVELOPED BY HORIZON” below, white liquid-glass styling and fluid animation. **Superseded by the latest owner direction (2026-11-30): English-only copy, dark Liquid Glass, gray/charcoal/black surfaces and restrained gold accents.**

Two-screen role split:
- 2.8-inch touchscreen: primary control for Peltier master ON/OFF and 10%-step output command; pump/fan 10%-step speed commands, forced ON with no individual OFF while Peltier is active; Manual/Adaptive mode; battery-temperature target; RGB control.
- 1.8-inch TFT: read-only telemetry for watts, Peltier output, pump speed, fan speed and RGB state.

UI semantic constraints: label the Peltier percentage “Output”, not “Speed”; it is a command percentage, not RPM or proven linear cooling capacity. The supply rail remains a fixed approved voltage, but no voltage is approved here. Generic D4184 modules remain unverified and are not accepted as TEC current regulators.

Adaptive mode is a feature intent only. Battery sensor source/position/accuracy, handset/cell limits, approved target range, control law, dew-point guard and fault override remain unresolved. Fan/pump minimum safe output, interlock details and post-run cooldown sequence remain unresolved. The 1.8-inch watts display requires a defined calibrated measurement path.

An earlier interactive white liquid-glass UI simulation was presented in chat; that visual treatment is historical and is superseded by the latest dark gray/black/gold direction. Its temperature, watts, power outputs and adaptive response are demo data; no app/firmware source or hardware connection was created. Requirements SYS-012–SYS-018 remain the embedded two-display feature basis; SYS-018 now records English-only dark Liquid Glass styling. RISK-024 covers unvalidated adaptive battery-temperature measurement/limits.


## HISTORICAL / SUPERSEDED — Standalone Android UI simulator — LOGOS-APP-001 — 2026-11-30

The owner originally requested a native Android/Kotlin UI simulator. A source candidate was committed at `7c2b0502314666354af15459085916096c5506b5`. The owner then explicitly superseded this framework and restored the separate Build App workflow on 2026-11-30. The old packet/source is historical only; it is not active authorization. The Build App task must port behavior and tests to Flutter before removing the legacy source.

- **Architecture:** standalone native Android, Kotlin + Jetpack Compose; application ID `com.horizon.logoss10ultra`; built first as the interactive design/reference prototype for the later embedded TFT interface, while remaining independent from ESP32-S3 Firmware and not directly deployable to the TFTs.
- **Template:** portrait UI, 360 dp fixed master canvas, one width-derived uniform scale, no breakpoint reflow, vertical scroll for height overflow; Control and Lighting destinations; compact Peltier/Pump/Fan controls; read-only 1.8-inch telemetry preview.
- **Visual baseline:** English-only dark Frosted Liquid Glass; deep gray/charcoal/black surfaces, restrained gold accents, light readable text, compact LOGOS S10 ULTRA / DEVELOPED BY HORIZON branding and approximately 200 ms motion respecting Android reduced-motion settings. No Indonesian copy or second-language option. Minimum 50 dp logical hit area to retain at least 48 dp effective touch area at a 350 dp viewport.
- **Simulation-only:** local in-memory state and pure reducer; generated temperature and power data labelled SIM °C / SIM W; no sensor, network, BLE, Wi-Fi, serial, GPIO or actuator interface. Adaptive mode is an illustrative simulation, not a real control law or approved battery-temperature range. RISK-024 remains OPEN.
- **Toolchain:** AGP 9.6.0, Gradle Wrapper 9.8.2, JDK 17, AGP built-in Kotlin / default KGP 2.4.20, Compose Compiler Gradle plugin 2.4.20, stable Compose BOM 2026.09.00, Build Tools 37.0.0, compileSdk 37 / targetSdk 36 / minSdk 26. The earlier AGP 9.5.0 + KGP 2.4.21 draft combination was replaced with the official AGP 9.6 baseline.
- **Dispatch:** `LOGOS-APP-001` / `APP_EXECUTION_TASK` is SUPERSEDED and retired. The legacy Kotlin/Compose source candidate was committed at `7c2b0502314666354af15459085916096c5506b5` but has no successful Android build/test acceptance evidence. Active Flutter authorization resides only in `BUILD_APP_TASK — LOGOS-FLUTTER-001`, READY_FOR_BUILD_COMMAND; `CODE_WORK_PACKAGE` remains NONE.
- **Implementation evidence:** a native Kotlin/Jetpack Compose simulator source candidate was committed at `7c2b0502314666354af15459085916096c5506b5`, including UI/reducer source, tests, manifest and Gradle configuration. No successful Android build/test acceptance evidence is recorded. This implementation is superseded and must not be resumed. `LOGOS-FLUTTER-001` will port the required behavior and retire the old Compose/native project files as part of the Flutter migration.
- **Physical system:** this App decision does not close handset WTC requirements, identify hardware, approve a GPIO map/power rail/thermal target, or change any electrical/hydraulic safety risk.


## Global Shared Brain integration — 2026-11-30

- Global repository: `TenzoNkz/Brain-Memory`.
- Pinned revision: `a4c17ab523cb3b15b7bc85a6d0c4612a1e795479` (see `BRAIN_MEMORY.md`).
- Operating model at adoption time: three independent subchats — `Diskusi!`, `Eksekusi Code!` and `Eksekusi App!`. **Superseded on 2026-11-30** by the owner's restoration of `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!`.
- Global shared intelligence includes engineering standards, anti-AI-slop/minimal-correct rules, bug impact assessment and tool/plugin compatibility/adoption.
- Mature JE X FYZ process references are mapped to LOGOS local skills in `SKILLS_INDEX.md`.
- Flutter/Dart tooling was previously classified NOT_APPLICABLE while Kotlin/Compose was the selected stack. The owner has now explicitly changed the LOGOS App to Flutter; Flutter tools are in-scope for BUILD_APP_TASK. Do not import unrelated JE app source or dependencies.
- LOGOS hardware, power, thermal, coolant, GPIO, condensation, safety and ArduinoDroid contracts remain project-local and authoritative.
- Shared Brain migration changed documentation/governance only. App/Firmware source, App Template, builds, flashing and physical operation were not changed or run.


## Shared Brain governance update — 2026-11-30

**HISTORICAL / SUPERSEDED — owner correction 2026-11-30:** the prior note incorrectly retired the three-workspace model and consolidated LOGOS into one two-mode conversation. The owner has corrected this: current LOGOS operation uses three independent subchats — `Diskusi!`, `Eksekusi Code!` and `Eksekusi App!` — with `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK` as separate local slots. Brain-Memory's one-chat/two-mode topology applies only to the Parent repository.

The global Brain owns reusable bugs, tools/plugins and common engineering rules. LOGOS remains the authority for all LOGOS-specific requirements and hardware/safety evidence. Older Code/Build records remain historical. Current child-local authorization is split into the two task slots above.


## Tenzo Shared Brain adoption — verified 2026-11-30

| Field | Current record |
|---|---|
| Global Brain | `TenzoNkz/Brain-Memory` |
| Pinned global policy revision | `a4c17ab523cb3b15b7bc85a6d0c4612a1e795479` via `BRAIN_MEMORY.md` |
| Validated governance/content commit | `a6067125a9495eef0bf5e426d8bb19146bfecd5a` |
| Documentation Validation | SUCCESS — run `46310288786`, job `141494908126`; 12/12 checker tests, 70 Markdown files and 76 tracked-file inventory entries passed |
| Operating model | Historical at adoption time: Diskusi!, Eksekusi Code! and Eksekusi App!; superseded by Diskusi!, Eksekusi Code Full! and Eksekusi Build App! |
| Active execution checkpoint | `CODE_WORK_PACKAGE: NONE`; `BUILD_APP_TASK: READY_FOR_BUILD_COMMAND` — `LOGOS-FLUTTER-001` is the sole READY task |
| Physical / production operations | NONE — no App/Firmware source, build, firmware compilation, flashing or physical operation was performed by the migration |

LOGOS adopts common repository-forensics, code-review, documentation/memory-governance, technical-research, Actions-triage, evidence, anti-slop and checkpoint discipline from JE X FYZ while retaining its nine LOGOS-specific skills and local hardware/safety constraints. Flutter implementation follows the owner-approved local Flutter 3.50.1 task; no plugin or additional tool installation is claimed.

Fetch live `main` before every new task. The validated content commit above is validation provenance, not a permanent write target.


## App visual refinement — dark Frosted Liquid Glass — 2026-11-30

The owner refined the LOGOS-APP-001 Android simulator direction on 2026-11-30. This is the current App visual baseline and supersedes the earlier white/off-white App mock direction; it does not change the physical embedded-screen requirement record or approve any hardware behavior.

- Theme: dark Frosted Liquid Glass with deep charcoal / near-black canvas, translucent gray/charcoal surfaces, controlled frosted separation, fine borders and soft inner highlights; English-only UI.
- Accent: restrained gold for active selections and key values only; primary text remains white/cool light-gray with readable contrast.
- Content: functional labels only (Peltier, Pump, Fan, Output, Mode, Manual, Adaptive, Lighting, RGB, Brightness, Temperature, Power). No marketing copy, generic slogans, fake claims, ornamental copy, redundant helper text or explanatory paragraphs.
- Branding: retain LOGOS S10 ULTRA and the previously requested DEVELOPED BY HORIZON line in a compact lockup.
- Simulation clarity: keep compact SIM / SIM °C / SIM W markers on generated data; do not add a long disclaimer block or imply measured/connected hardware.
- Frosted effects must remain restrained and lightweight; never blur text or controls, and do not rely on color alone to communicate state.
- This visual direction remains current and is carried forward to Flutter. The App is the first interactive design reference; the 2.8-inch touchscreen and 1.8-inch telemetry TFT will be implemented separately in Firmware. Historical task state (superseded on 2026-12-01): BUILD_APP_TASK — LOGOS-FLUTTER-001, READY_FOR_BUILD_COMMAND. Current state is LOGOS-FLUTTER-REBUILD-001 READY_FOR_EXECUTION_COMMAND in CODE_WORK_PACKAGE; BUILD_APP_TASK is NONE.


## Owner framework and workflow decision — Flutter Build App — 2026-11-30

The owner explicitly changed the LOGOS S10 Android App framework to Flutter and restored two independent execution workflows:

- Diskusi! — plans, researches and maintains ordinary repository records/task packets.
- Eksekusi Code Full! — ESP32-S3 Firmware and explicitly assigned repository Code through CODE_WORK_PACKAGE.
- Eksekusi Build App! — complete Flutter Android App implementation, tests, Android runner/configuration, App CI, debug APK build/QC and artifact through BUILD_APP_TASK.

Exact command tokens are @Thinking Diskusi!, @Thinking Eksekusi Code Full! and @Thinking Eksekusi Build App!. Each executor receives only its complete matching one-message starter. The task header, task slot, READY status and prompt slot must match exactly.

The previous Android/Kotlin LOGOS-APP-001 / APP_EXECUTION_TASK was SUPERSEDED by the owner's framework change after a native source candidate had been committed. It is not an active task; the legacy source is explicitly retired through the Flutter migration. At the time of this historical snapshot, LOGOS-FLUTTER-001 was the READY Build App task. The 2026-12-01 owner-directed re-sequencing superseded that dispatch and created LOGOS-FLUTTER-CODE-002 in CODE_WORK_PACKAGE.

Flutter baseline: stable 3.50.1, bundled Dart 3.14.0, official material_ui 1.11.1. The complete product/UI behavior is preserved from the previous approved specification: English-only labels/accessibility copy; dark Liquid Glass using gray/charcoal/black with restrained gold accents; Control and Lighting destinations; Manual/Adaptive simulation; Peltier Output; Pump/Fan interlock; read-only 1.8-inch telemetry preview; RGB presets/brightness/effects. The App remains a local-only simulator with no hardware/network integration.

Acceptance requires complete Flutter source and tests, formatting/analyzer/test PASS, Android debug APK build PASS, APK size/SHA-256, an exact-SHA GitHub Actions build/QC workflow PASS and an uploaded APK artifact. Production signing and physical validation remain separately authorized work.


## Flutter App implementation execution — 2026-12-01

- Historical execution snapshot: BUILD_APP_TASK was consumed in the original Eksekusi Build App! conversation before the 2026-12-01 owner-directed re-sequencing. That dispatch was subsequently superseded; it is not a current IN_PROGRESS task.
- Main source base: 27d15c6734b6b626babd4281ba870fce769df756; recursive tree contained 100 tracked files and was not truncated.
- The migration replaces the superseded Kotlin/Compose simulator and root native Gradle project with a Flutter 3.50.1 / Dart 3.14.0 project using only material_ui 1.11.1 and Flutter SDK test dependencies.
- Flutter source now contains a pure typed simulator reducer, one immutable state owner, responsive dark Liquid Glass Control/Lighting UI, English-only accessibility/status text, read-only telemetry preview and unit/widget coverage. No hardware, network, Bluetooth, Wi-Fi, USB, serial or GPIO dependency is included.
- The Flutter Android CI is pinned to immutable GitHub Action revisions and JDK 17. It generates the Android runner with Flutter 3.50.1, commits the generated runner and Pub lock, updates the tracked inventory and dispatches an exact-SHA verification run that performs format, analyze, tests, debug APK build and artifact upload.
- Local Flutter/Dart/Android SDK and adb are unavailable in the execution environment. Local formatting, analysis, tests, Android build and device launch are therefore not claimed; hosted CI is the required verification path.
- Physical controller/module identity, handset WTC, thermal envelope, cooling and condensation safety remain independently open. The Flutter App is a local simulator only.


## Owner-directed Flutter App task re-sequencing — 2026-12-01

- The owner directed that the remaining Flutter App source repair must be handled by Eksekusi Code Full! before a new Eksekusi Build App! task is issued.
- The former LOGOS-FLUTTER-001 Build App dispatch is SUPERSEDED. Its source tree remains the implementation baseline; supersession does not claim that tests, Android build or artifact acceptance passed.
- Former one-file source package LOGOS-FLUTTER-CODE-002 was superseded by the full App reset. The new package LOGOS-FLUTTER-REBUILD-001 is DRAFT with exact future allowlist app/** only.
- Two hosted Flutter Android runs (46570492802, 46570665191) failed at flutter analyze --fatal-infos with prefer_const_declarations at lines 22:7 and 36:7. Tests, APK build and artifact upload were skipped; no artifact was returned.
- BUILD_APP_TASK remains NONE until Code Full closes the package with passing source-level acceptance and issues a linked task at the exact resulting SHA.
- Product/UI requirements and hardware/safety boundaries are unchanged. No source file, Firmware file, workflow, dependency, hardware or physical operation was changed by this Diskusi update.

## Owner-directed Flutter App reset and fresh rebuild — 2026-12-01

- Owner explicitly directed deletion of the failed active Flutter App project and a full rebuild from a clean Flutter Android project.
- Structural reset base: UNRESOLVED; verify the live recursive tree remains complete and that no old app/** source, Pub files, Android runner or legacy flutter-android workflow remains.
- Preserved the authoritative product/UI specification at docs/product/APP_SPECIFICATION.md and preserved historical failed CI/bootstrap provenance at evidence/app/APP_BUILD_REPORT.md. Hardware, requirements, safety and Firmware facts were not deleted.
- Superseded dispatches: LOGOS-FLUTTER-001 and LOGOS-FLUTTER-CODE-002. Do not resume either.
- Historical note: LOGOS-FLUTTER-REBUILD-001 was superseded after discovery that app/ already existed; it must not be dispatched. The current source closeout and dependent read-only Build App task are recorded in the active checkpoint and current Handover.
- Flutter baseline remains 3.50.1 stable / Dart 3.14.0 / official material_ui 1.11.1. The App is Android-only, English-only, dark Liquid Glass, local simulation; no BLE/network/USB/serial/GPIO/sensor/actuator integration.
- No successful Android debug APK, checksum, artifact or physical/device validation is claimed. Those gates remain open for the new project.



## Current App source and executor reconciliation — 2026-12-02

- Existing Flutter project `app/**` is present and preserved. Source Validation passed on exact SHA `8971e6c0da2e45de11ea2b11769c8547a776c83e` (run `46879212450`, job `143453503063`); this does not establish an Android APK build.
- Current local task slots: `CODE_WORK_PACKAGE = NONE`; `BUILD_APP_TASK = READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-001`, a strict read-only Android debug build/QC and artifact-verification task targeting the verified source SHA. The task has not been dispatched or run; no APK, checksum or artifact exists.
- The former app-absence bootstrap/rebuild workflow and `LOGOS-FLUTTER-REBUILD-001` packet are superseded. Do not dispatch `.github/workflows/code-full-bootstrap.yml` or run `flutter create` against the existing App.
- Current lane ownership is: Diskusi maintains ordinary files except `app/**` and `firmware/**`; Code Full owns approved App/Firmware implementation; Build App is repository read-only and returns every file defect to Code Full.
- Historical sections above retain their original dated task states and evidence; they are not current dispatch authorization.
- No Firmware `.ino`, ArduinoDroid compilation, flashing, device/serial access, load energization or physical validation is claimed.


## Owner-directed Code Full-first App regression coverage — 2026-12-03

- Current main base: `97972a93bd8cc5ce09867465e4b768394846da6e`; recursive root tree: `ee26b78525b570c88e4b2a43ab27f2762563bca9`, complete with 279 entries and `truncated=false`.
- The existing Android-only Flutter source remains present and its prior exact source baseline `8971e6c0da2e45de11ea2b11769c8547a776c83e` passed Source Validation (run `46879212450`, job `143453503063`). This baseline pass does not establish an APK build or replace the new package's required exact-SHA validation.
- Owner instruction 2026-12-03 changes the execution order: Code Full first, Build App second. The former standalone `LOGOS-APP-DEBUG-BUILD-001` is SUPERSEDED and must not be dispatched.
- `CODE_WORK_PACKAGE = READY_FOR_EXECUTION_COMMAND — LOGOS-APP-REGRESSION-001`. Its objective is to expand reducer/widget tests for Adaptive behavior, Peltier/Pump/Fan interlocks and state retention, RGB controls, telemetry mirroring and simulated/read-only labels. Source changes are permitted only for test-proven mismatches in the exact allowed files.
- `BUILD_APP_TASK = NONE` until Code Full completes the package, reads back the exact commit/tree, and obtains Source Validation terminal SUCCESS on the same exact source SHA. Code Full then issues a new dependent Build App task; Build App remains strictly read-only.
- The App remains English-only, offline, local-only and simulation-only. No BLE/network/USB/serial/GPIO/sensor/actuator/hardware integration is authorized.
- No Firmware sketch, ArduinoDroid compilation, flashing, device/serial access, load energization or physical validation is claimed.


## Parent DEC-BRAIN-021 adoption — exact-SHA repair validation gate

This documentation adoption preserves the current Child task state exactly: CODE_WORK_PACKAGE=NONE; BUILD_APP_TASK=COMPLETED — LOGOS-APP-DEBUG-BUILD-004; historical tasks 001/002/003 remain SUPERSEDED. Parent Eksekusi changed no Child task, issue or build authorization and did not trigger Build App. Future Build App repair continuation is limited to the same IN_PROGRESS task with retry YES, an observed failing step, a task-bound marker, exact per-commit path/operation diff and remaining 1–3 cycle budget. Before packaging, the Build App workflow must verify a terminal-success app-code-validation.yml run and successful job on the exact repair commit SHA through Actions API. Initial execution remains owner-triggered; ordinary pushes stay no-op. LOGOS has no production Release workflow; none is added. The local-only simulator and all ESP32-S3/Peltier, electrical, thermal, hydraulic, condensation, firmware and physical-operation safety requirements remain unchanged.


## Owner-selected Dual-SPI hybrid wiring and first local TFT test — 2026-12-10

- Current wiring reference: `hardware/pinout/DUAL_SPI_HYBRID_WIRING.md`; current GPIO register points to this file.
- Owner-selected architecture: ESP32-S3 SPI2/FSPI for 2.8-inch ST7789 + touch + the built-in microSD socket on the 2.8-inch TFT PCB; SPI3/HSPI for the separate 1.8-inch ST7735.
- The 2.8-inch TFT's four SD breakout pads are wired with separate physical wires: SD_SCK→GPIO12, SD_MOSI→GPIO11, SD_MISO→GPIO13, SD_CS→GPIO2. SCK/MOSI/MISO share GPIO nets with the upper TFT/touch bus; SD_CS is dedicated.
- Lower ST7735: GPIO40 SCK, GPIO41 MOSI, GPIO6 A0, GPIO4 RESET, GPIO9 CS.
- Upper ST7789: GPIO12 SCK, GPIO11 MOSI, GPIO10 CS, GPIO7 DC, GPIO5 RESET; touch T_CS GPIO8, T_IRQ GPIO39, T_DO on shared MISO GPIO13.
- Three D4184 control GPIOs: 14/15/16; ACS712 conditioned ADC: GPIO1; two RGB data outputs: GPIO17/18 through 5 V AHCT/HCT buffer.
- 20 unique GPIOs are allocated; GPIO21/42/47 are candidate spare pins pending exact board revision checks. No external JTAG is used.
- Storage mode is hybrid: if a valid card is present in the built-in 2.8-inch slot, load media from SD; if absent or unreadable, continue with internal Flash fallback assets. The 1.8-inch board's SD slot remains unused.
- Backlight decision: both TFT LED pins are intended for fixed 3.3 V, no PWM. This remains conditional on confirming the exact modules' LED input and current draw; J1-1/J1-2 are the same 3V3 rail.
- First discussion-phase test firmware draft is a local standalone .ino file for only the 2.8-inch ST7789, with no SD, touch, lower TFT, MOSFET, ACS712 or RGB initialization. It provides a persistent open local Wi-Fi SoftAP, browser UI controls and unauthenticated local OTA upload. The sketch does not initialize XPT2046 touch; SPI MISO is left disconnected and touch CS/IRQ/read/calibration handling are absent. GitHub Online OTA remains a required later path and is not enabled pending a verified Release asset/manifest and station credentials. See the latest TFT touch firmware review for the corrected source inspection.
- The first test draft is not committed under firmware/, has not been compiled in ArduinoDroid, and has not been flashed or hardware-tested. No GPIO, power, continuity or electrical safety verification is claimed.
- The selected Arduino-ESP32 3.3.5 16 MB FFat partition table (fatflash) was source-inspected: app0/ota_0 and app1/ota_1 are 2 MB each, with a separate FFat partition. Keep Erase All Flash disabled for routine uploads/OTA; use it only for an intentional complete reset.
- Remaining verification gates: exact ESP32 module suffix and board revision; TFT logic/backlight supply and current; touch-controller MISO high-impedance behavior; exact D4184 module terminal/input circuit; ACS712 breakout signal conditioning; all load ratings and power protection.



## Parent Master Prompt adoption — DEC-BRAIN-026 / DEC-BRAIN-027 — 2026-12-11

- Adopted Parent `brain/operations/MASTER_PROMPT_STANDARD.md` revision `b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b`.
- Ordinary owner requests are compiled internally into role-aware Master Prompts while preserving the active three-workspace topology and exact task authority.
- The current LOGOS Flutter application remains an offline, local-only simulator. No BLE, network, USB, serial, GPIO, sensors, actuators, hardware control or telemetry uplink is enabled.
- Existing App Build task 004 remains COMPLETED; artifact 15860161922 is preserved. Superseded 001/002/003 are not reused.
- `LOGOS-FW-TFT28-TOUCH-001` remains READY in the separate Firmware task packet and was not altered by this adoption. Board, electrical and physical safety gaps remain unverified until their own evidence gates pass.
