# Logos S10 — Immediate Handover

## Current disposition

| Workstream | State | Boundary |
|---|---|---|
| Repository quality | BASELINE COMPLETE | Existing LOGOS repository/inventory/Documentation Validation structure remains the quality baseline |
| Governance and prompt alignment | COMPLETED — LOGOS-GOV-001 | Documentation-only Code WP completed; exact-SHA Documentation Validation passed |
| Workflow quality and anti-slop alignment | COMPLETED — LOGOS-FLOW-002 | Per-file disposition model, minimal-correct quality gate and clean transfer starters; no App/Firmware implementation |
| Diskusi | ACTIVE REQUIREMENTS WORKSPACE | Handphone WTC target defined; owner-proposed 140 W USB-C EPR → 28 V / 5 A decoy → 12 V CC/CV buck path recorded as provisional, not approved |
| Eksekusi Code | IDLE — NO READY WP | Next Code candidate is DRAFT — DISKUSI DECISION REQUIRED |
| Build App | IDLE — TASK NONE | Wait for source implementation and a separate exact-SHA build task; no APK exists yet |
| Firmware flashing | OWNER-OPERATED | Owner manually uses ArduinoDroid; ChatGPT never flashes or operates devices |

## Completed Code WP evidence

| Item | Result |
|---|---|
| WP | LOGOS-GOV-001 — Governance & Prompt System Alignment |
| Code validation commit | [fe33ed21a50f42ffa091e9062abaeb5904f8b013](https://github.com/TenzoNkz/Logos-S10-App/commit/fe33ed21a50f42ffa091e9062abaeb5904f8b013) |
| Documentation Validation | SUCCESS — [run 46275543302](https://github.com/TenzoNkz/Logos-S10-App/actions/runs/46275543302), job 141385857277 |
| Evidence | 12/12 unit tests; 69 Markdown files; 75 tracked-file inventory rows |
| Changed implementation path | README.md; session/checkpoint closeout remains confined to the WP allowlist |
| Local validator environment | NOT RUN locally because the execution container could not resolve github.com; required commands ran successfully in hosted Actions on the exact commit |
| App/Firmware builds and hardware operations | NOT RUN / NOT AUTHORIZED by this WP |

## Immediate next owner action — LOGOS-APP-001

Open the permanent **Logos S10 — Eksekusi Code** conversation and send exactly:

```text
@Thinking Eksekusi Code!
```

The active checkpoint contains exactly one `CODE_WORK_PACKAGE` marked `READY_FOR_EXECUTION_COMMAND`: `LOGOS-APP-001 — Android UI Simulator Foundation`. That command authorizes only that source task. It does not authorize an APK build, release, firmware change, device connection, GPIO operation, or physical test.

After Code closes the source task and records its exact commit SHA, return to Diskusi to define a separate `BUILD_APP_TASK`. Build App remains `NONE` until then.

## Hardware inputs for the later WTC integration phase

Open the permanent **Logos S10 — Diskusi** conversation and send exactly:

```text
@Thinking Diskusi!
```

The owner reports both pumps are nominal 12 V units, remain running and still feel fast even at 5 V, and considers 9 V safe and suitable to reduce speed. Record the 5 V behavior as OWNER-REPORTED qualitative operating observation; 9 V is now the preferred candidate rail, not a new pump rating. The owner defines the pumps as hydraulically parallel. Exact pump model/current/flow curve and final-loop performance are still unknown. The next validation target is both pumps running together at 9 V in the completed loop, recording combined current and total/branch flow, and restart behavior. Assess a non-return valve on each discharge branch and include its pressure drop in the small-loop flow budget. Check total combined current against the derated MP2315 module, not just the 3 A IC headline. The 13 V main bus remains NOT APPROVED for nominal 12 V TEC/fans; use 12 V nominal until exact datasheets justify higher operation. Also obtain exact Peltier/fan, charger/decoy/EPR cable/main-buck, MP2315 and D4184 identities. Do not dispatch a Code WP or energize hardware.

## Workflow alignment completion

LOGOS-FLOW-002 adapted JE X FYZ process patterns for progressive loading, file-by-file review dispositions, evidence-bound closeout and minimal-correct anti-slop quality. Exact dispatch/recovery commands remain centralized in MASTER_PROMPT.md; starter payloads contain only workspace role and instructions. No JE App/Firmware source, Flutter/Android skills, plugins, dependencies, product assumptions or release workflows were imported. The next immediate engineering input is the MP2315 input-source confirmation and exact component/module identities from the owner's latest BOM; handset thermal requirements and Peltier datasheet remain open for the later WTC-design phase.

## Owner-selected DIY hardware baseline

| ID | Hardware | Owner-reported selection | Remaining gate |
|---|---|---|---|
| CTRL-001 | ESP32-S3 DevKitC-1 N16R8 | Selected | Inspect exact module shield suffix, ordering code and PCB revision |
| TEC-001 | Peltier 12708 [12 V / 8 A] | Selected | Confirm full physical marking, manufacturer/supplier and matching datasheet |

Owner selection is not equivalent to datasheet verification or design approval. No PSU, TEC driver, wiring, fuse, conductor, connector, pump, radiator/heat exchanger, fan, coolant, sensor topology, power topology, GPIO map, thermal threshold or complete electrical/thermal design is approved.

## Engineering inputs required in Diskusi

| Priority | Required input | Why it is needed |
|---|---|---|
| 1 | Exact USB-C charger model and official 28 V / 5 A EPR output PDO; exact PD decoy/controller; exact EPR cable | Confirms the negotiated 140 W source contract and safe 28 V USB-C path |
| 2 | Exact buck converter board model/markings and matching manufacturer documentation | Confirms continuous current, thermal derating, isolation, polarity and protection behavior |
| 3 | Exact Peltier physical marking/supplier listing and matching manufacturer datasheet | Required before allocating the 12 V rail or sizing its switching stage and heat rejection |
| 4 | Exact controller module shield marking and DevKitC-1 PCB revision | Confirms module suffix and board revision before GPIO/interface planning |
| 5 | Exact phone brand/model and intended workload/case state — deliberately deferred | Establishes handset thermal limits, contact geometry and test conditions when WTC interface design resumes |
| 6 | Ambient temperature/humidity, thermal outcome, pump/fan/sensor identities and independent protection strategy | Establishes thermal duty, condensation controls and complete system verification |

Do not request or propose a GPIO map yet. It depends on exact module identity, PCB revision, peripheral interfaces and the approved architecture. Build App remains idle until a companion application exists and Diskusi selects a separate bounded build task.


## Owner-proposed power chain — provisional

- USB-C charger: owner proposes 140 W and a 28 V / 5 A output contract. Exact charger model and official PDO table are pending.
- Type-C decoy: owner reports it can trigger 28 V / 5 A. Exact PD controller/SKU and USB PD EPR support are pending.
- Cable: the proposed 28 V / 5 A point requires an EPR-capable USB-C cable; exact cable is not identified.
- Buck: the supplied screenshot shows a 300 W / 20 A CC/CV buck class. Seller claims 15 A normal/recommended and 20 A maximum; exact board is not verified.
- Calculation: 140 W input gives approximately 10.0–11.1 A at 12 V for illustrative 86–95% efficiency. This is not measured or guaranteed.
- No fuse, wire, connector, isolation, branch protection, current limit, thermal margin or complete power tree is approved.
- The phone model may remain deferred during this source-chain review, but is still needed before the handset-contact plate and thermal limits can be designed.

## Owner-supplied DIY hardware list — 2026-11-30

The owner supplied a planned list of physical components and quantities; procurement status was not stated. Canonical detailed entries and identity limits are in [hardware/COMPONENT_REGISTER.md](hardware/COMPONENT_REGISTER.md).

| Planned component | Qty | Immediate unresolved evidence |
|---|---:|---|
| Peltier 12708 [12 V / 8 A] | 1 | Exact physical marking and matching manufacturer datasheet |
| 12 V fan | 2 | Exact model, running/startup current and airflow/static-pressure curve |
| 12 V nominal pump; 9 V proposed reduced supply | 2 | Exact model, rated voltage, current/startup current, brushless/brushed type, flow/head curve, minimum start voltage; owner says hydraulic parallel; verify manifold and branch check valves |
| MP2315 step-down module | 3 | Exact board variant, output assignments and thermal capability; input must never be 28 V EPR |
| ACS712 20 A current-sensor module | 1 | Exact IC/module variant, calibration and analog conditioning before ESP32-S3 ADC |
| D4184 MOSFET switch module | 3 | Exact fitted MOSFET/board, trigger compatibility, board current and thermal rating |
| 2.8-inch SPI TFT touchscreen, owner-reported ST7789 | 1 | Exact LCD/touch controller, logic voltage and header map |
| 1.8-inch SPI TFT, owner-reported ST7735 | 1 | Exact controller variant, logic voltage and header map |
| RGB LED | TBD | LED family/type, count, current and driver |

### Immediate electrical constraints

- MP2315 IC input range is 4.5–24 V. The latest owner-proposed 13 V main bus is inside this IC input range, but the module board's own thermal/current capability is not verified. It must never receive 28 V directly from the USB-C EPR decoy. The 3 A chip rating does not prove the small module's continuous thermal rating.
- ACS712 20 A is a bidirectional ±20 A sensor with 100 mV/A nominal sensitivity at 5 V. Its output is not directly approved for ESP32-S3 ADC connection; condition and calibrate the signal first.
- The D4184 marking does not establish module-level “50 A” capacity or 3.3 V trigger compatibility.
- Two fan currents, two pump currents/startup surge, display/backlight/SD/touch currents and RGB LED current are still unknown. They must be included in the total 13 V main-bus power budget, including Peltier input and MP2315 conversion losses.
- Two pumps are owner-reported as 12 V nominal and remain running/fast even at 5 V by owner observation; 9 V is the preferred reduced-supply candidate. The two pumps are owner-defined as hydraulically parallel. Test conditions, current, actual flow/head, duration and restart behavior for the 5 V observation are not recorded. Exact pump models, combined current and final-loop flow/head remain unverified. Assess per-branch non-return valves and pressure-loss impact. Cold plate/water block, reservoir, radiator/heat exchanger, tubing, coolant, temperature sensors, flow proof, fuses, wiring and independent protection remain unresolved.

The exact phone model may remain deferred for the source-power discussion, but handset-specific thermal/contact design remains blocked until it is provided.

## ESP32-S3 and dual TFT pin planning — 2026-11-30

The two SPI TFTs can likely share one ESP32 GP-SPI bus despite different controller drivers. Preliminary estimate: approximately 13–15 GPIOs when touch and both microSD sockets are enabled, with separate CS per device. Sharing D/C/reset/backlight or omitting SD use lowers the requirement. The full system GPIO budget must also include 3 external switch controls, current/temperature/flow sensing, fan tach/PWM, RGB and buttons; an I2C GPIO expander may be needed for slow digital signals.

The canonical preliminary no-use/reserve list and SPI architecture are in [hardware/PINOUT_REGISTER.md](hardware/PINOUT_REGISTER.md). Critical exclusions: strap GPIO0/3/45/46; Octal memory GPIO33–37 (DevKitC-1 guide explicitly marks GPIO35–37); USB GPIO19/20; UART0 GPIO43/44; onboard RGB pin GPIO48 (initial board) or GPIO38 (v1.1); preserve JTAG GPIO39–42 if debug is required.

Before a final pin allocation, obtain clear photos of both sides of the ESP32 board showing full module shield marking and PCB revision, plus the full header labels of both TFT boards. This confirms whether each screen exposes TFT CS, D/C, RESET, backlight, touch CS/IRQ and SD CS, and whether all logic signals are 3.3 V compatible. No GPIO map is approved yet.

## TFT header / no microSD clarification — 2026-11-30

Owner confirms neither display's microSD socket will be used. The 1.8-inch board photos show the main 8-pin header: LED, SCK, SDA, A0, RESET, CS, GND, VCC. Its separate SD_CS/SD_MOSI/SD_MISO/SD_SCK pads are intentionally unused. SDA is SPI MOSI/data-in, A0 is D/C, and LED is the backlight connection. Six signal/control pins are available for a fully independent 1.8-inch display bus (five if backlight is handled safely without GPIO).

The owner is considering separate SPI buses per screen. ESP32-S3 hardware supports independent SPI2 and SPI3 GP-SPI hosts; shared bus remains the lower-pin default. Preliminary totals with 2.8-inch touch and no SD: shared bus approximately 10–13 GPIO; separate buses approximately 14–15 GPIO. These are estimates pending the 2.8-inch board's actual header and the exact ESP32 PCB/module marking.

Next required evidence remains clear photos of both sides of the ESP32 board (full shield marking and PCB revision) and the 2.8-inch TFT when delivered (both sides, full header labels). Then finalize the topology and calculate complete project GPIO budget. No GPIO map is approved yet.
