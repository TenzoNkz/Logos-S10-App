# Hardware Component Register

This register distinguishes owner-selected DIY build intent from verified identity and design approval. The consolidated current wiring reference is [WIRING_FINAL_BASELINE.md](../WIRING_FINAL_BASELINE.md); this component register remains authoritative for part identity, ratings and evidence. An OWNER-SELECTED item belongs in the intended bill of materials, but its exact manufacturer SKU, variant, ratings and matching datasheet must be verified before electrical/thermal sizing or implementation.

| Component ID | Function | Manufacturer | Exact part number/marking | Key ratings | Datasheet | Qty | Status |
|---|---|---|---|---|---|---:|---|
| CTRL-001 | MCU development board | Espressif / board vendor TBD | ESP32-S3 DevKitC-1 N16R8 — owner-selected; exact module suffix and PCB revision pending | Board identity and applicable memory/pin restrictions pending physical confirmation | [Hardware baseline](../../docs/requirements/HARDWARE_BASELINE.md) | 1 | OWNER-SELECTED / IDENTITY PROVISIONAL |
| TEC-001 | Thermoelectric Peltier module | TBD — manufacturer/supplier not identified | 12708 [12 V / 8 A] — owner-selected; 13 V drive proposed by owner but NOT APPROVED; exact variant not verified | 12 V / 8 A owner-reported only; 13 V is an 8.3% overvoltage relative to the stated 12 V value and cannot be assumed safe | Comparison only: [Thermonamic TEC1-12708 datasheet](https://www.thermonamic.com.cn/TEC1-12708-English%2020220521.pdf); [HB TEC1-12708 datasheet](https://www.hebeiltd.com.cn/peltier.datasheet/TEC1-12708.pdf) | 1 | OWNER-SELECTED / IDENTITY AND DATASHEET MATCH PENDING |
| IFC-001 | Handset-to-coolant thermal interface | TBD | External phone-contact cold plate / water block — concept only; exact design and part not selected | Contact area, thermal resistance, clamping pressure and material TBD | TBD | 1 | OWNER-DEFINED CONCEPT / NOT SELECTED |
| PSU-001 | Main power source | TBD | USB-C charger; owner proposes 140 W with 28 V / 5 A output | 28 V / 5 A is 140 W only under a supported USB PD EPR contract | Official charger datasheet TBD | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| PD-001 | USB-C PD EPR sink / decoy | TBD | Type-C PD decoy/trigger; owner says it can request 28 V / 5 A | Exact EPR capability, PD controller and current rating NOT VERIFIED | TBD | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| CBL-001 | USB-C supply cable | TBD | USB-C cable between charger and decoy; EPR-capable cable required for 28 V / 5 A | Cable identity, EPR marking and current/voltage ratings TBD | TBD | 1 | REQUIRED BY PROPOSED PATH / NOT IDENTIFIED |
| REG-001 | Main DC/DC conversion | TBD | CC/CV buck converter shown in owner image; seller description: 6–40 V input, 1.2–36 V output, 300 W, 20 A maximum, 15 A normal/recommended; latest owner setpoint proposal was 13 V, NOT APPROVED; recommended design basis remains 12.0 V pending component data | Output is source-limited by proposed 140 W supply; approximate 10.0–11.1 A at 12 V or 9.3–10.2 A at 13 V using 86–95% efficiency assumptions; exact continuous rating, current limit behavior and thermal derating NOT VERIFIED | No exact manufacturer datasheet matched | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| REG-002 | Auxiliary DC/DC buck modules | Monolithic Power Systems IC family / board vendor TBD | Three MP2315-based adjustable modules; owner proposes one 9 V rail for two pumps, one 5 V rail for RGB, and one 5 V rail for ESP32/display; exact board variants not verified | MP2315 IC: 4.5–24 V input, 0.8–22.8 V output, up to 3 A continuous chip rating; module thermal/current capability depends on PCB, inductor and cooling. Proposed 13 V input is within IC VIN range; never feed 28 V EPR directly. | [MPS MP2315 product/datasheet](https://www.monolithicpower.com/en/products/power-management/switching-converters-controllers/step-down-buck/converters/mp2315.html) | 3 | OWNER-SELECTED INTENT / RAIL ALLOCATION PROPOSED, NOT VERIFIED |
| SNS-002 | Inline current sensing module | Allegro IC family / module vendor TBD | ACS712 “20A” board shown with screw terminals and VCC/OUT/GND header; exact IC suffix and PCB revision not inspected | Exact ACS712-20A IC variant is nominally ±20 A, 100 mV/A sensitivity and 5 V supply; module output and terminal ratings remain unverified. Proposed VCC is +5V_LOGIC (separate logic converter); OUT must pass through verified conditioning before ADC. Analog output can exceed ESP32-S3 input limits. | [Allegro ACS712 datasheet](https://www.allegromicro.com/-/media/files/datasheets/acs712-datasheet.pdf) | 1 | OWNER-SELECTED INTENT / MODULE AND INTERFACE NOT VERIFIED |
| SW-001 | DC load MOSFET switch modules | Board vendor / exact SKU TBD | Three blue D4184-style boards; owner photo shows two D4184-marked devices (Q1/Q2) per board and J1 signal area marked GND and TRIG/PWM; owner confirms each module is controlled independently | Matching-layout reference describes the two MOSFETs as one parallel switching output. Budget one TRIG/PWM input GPIO plus signal GND per module (three independent GPIO total). Exact PCB revision, VIN/OUT terminal order, current/thermal limits, PWM limits, low-side topology and transient protection require exact board/rear-side verification. Not a TEC current regulator. | Layout comparison only: [D4184 / XY-MOS module reference sheet](https://make.epfl.ch/storage/media/1426/Module_D4184.pdf); not matched to exact physical SKU | 3 | OWNER-CONFIRMED QUANTITY / CONTROL INTENT; EXACT BOARD IDENTITY AND RATINGS UNVERIFIED |
| DISP-001 | Main TFT user display / touchscreen | TBD | 2.8-inch SPI TFT; photo marking “2.8 TFT SPI 240xRGBx320 U1.1”, prior product image shows T_* touch signal labels and microSD socket; owner reports ST7789; owner will not use microSD | 240 × 320 marking is visible; exact controller variant, touch-controller IC, header map, module VCC range, 3.3 V logic compatibility and backlight current remain unverified. Proposed VCC from ESP32 3V3 J1 pin 1 is conditional on module specification/current verification; microSD pads are unused | [Sitronix ST7789V controller reference](https://support.newhavendisplay.com/hc/en-us/articles/4414907838487-ST7789V); exact module datasheet TBD | 1 | OWNER-SELECTED INTENT / CONTROLLER AND ELECTRICAL INTERFACE NOT VERIFIED / SD UNUSED |
| DISP-002 | Secondary TFT display | TBD | Actual owner-supplied photo shows 1.8-inch SPI TFT labelled “1.8 TFT SPI 128*160”; owner reports ST7735; main 8-pin header labelled LED, SCK, SDA, A0, RESET, CS, GND, VCC; owner will not use microSD | Photo-inspected header has six signal/control pins and two power pins. SDA is SPI data/MOSI, A0 is D/C, and LED is backlight; exact module VCC range, logic compatibility and backlight current remain unverified. Proposed VCC from ESP32 3V3 J1 pin 2 is conditional on module specification/current verification. Separate SD_CS/SD_MOSI/SD_MISO/SD_SCK pads are unused | [Sitronix ST7735S reference](https://orientdisplay.com/controller-datasheets/sitronix/); exact module datasheet TBD | 1 | OWNER-SELECTED INTENT / HEADER SOURCE-INSPECTED / ELECTRICAL RATINGS NOT VERIFIED / SD UNUSED |
| LED-001 | Addressable RGB lighting | TBD | WS2812B LED chains/zones; owner confirms two independent DATA paths, one DIN per chain; exact strip/revision and pixel count TBD | Two independent ESP32 data GPIOs; LED power must use a separately sized 5 V rail, not GPIO. Pixel count, maximum current, power injection, strip revision and data input VIH remain TBD. Plan a 5 V AHCT/HCT-compatible data buffer unless the exact revision guarantees 3.3 V logic. | [Worldsemi WS2812B V5 datasheet](https://datasheet.lcsc.com/lcsc/2106062036_Worldsemi-WS2812B-B_W_C2761795.pdf); [74AHCT125 level-shifter guidance](https://make.cs.umass.edu/uc/level-shifters.html) | 2 data paths | OWNER-CONFIRMED TYPE / TWO DATA PATHS; PIXEL COUNT AND POWER BUDGET OPEN |

| DRV-001 | Peltier driver stage | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| PMP-001 | Coolant circulation pumps | TBD | Two DC water pumps; owner-reports nominal rating 12 V each; owner reports both remain running and still feel fast even at 5 V; proposed 9 V operating rail via MP2315 #1; hydraulic connection defined as parallel | Qualitative low-voltage operation is OWNER-REPORTED observation, not datasheet/bench evidence; test conditions, separate/both pump status, current, flow, head, duration and restart behavior not recorded. Exact model, startup/running current, brushless/brushed topology, internal driver and flow/head curves TBD. | Exact pump datasheets TBD | 2 | OWNER-SELECTED INTENT / 5 V OPERATION OWNER-OBSERVED-REPORTED; 9 V CANDIDATE NOT QUANTITATIVELY VERIFIED; PARALLEL OWNER-DEFINED |
| HX-001 | Hot-side heat exchanger | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| FAN-001 | Cooling fan(s) | TBD | Two 12 V DC fans; owner proposed direct 13 V main-bus supply through a MOSFET module, but this is not approved; recommended design basis is 12 V fan supply | 13 V is 8.3% above stated 12 V nominal value. Confirm exact 2/3/4-wire fan type, rated/startup current, PWM/tach interface and thermal limits before assigning switch/control topology. | Exact fan datasheets TBD | 2 | OWNER-SELECTED INTENT / 13 V OVERVOLTAGE PROPOSAL NOT APPROVED |
| SNS-001 | Temperature sensor(s) | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| FLW-001 | Flow sensing/interlock | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| PRV-001 | Independent electrical/thermal protection | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |

## Record rules
- Use the full manufacturer marking including suffix and revision.
- Separate continuous, peak and thermally derated ratings.
- Link the exact datasheet revision and relevant page/section.
- Record procurement/inspection status separately from design approval.
- Do not use marketplace copy as a substitute for a manufacturer datasheet.


## Owner-selected DIY hardware

### CTRL-001 — ESP32-S3 DevKitC-1 N16R8
- Owner decision: selected as the project controller.
- Evidence class: OWNER-REPORTED.
- Board family/name is recorded, but the exact module shield suffix, manufacturer SKU, board vendor and PCB revision remain NOT VERIFIED.
- Physical acceptance evidence: legible module shield marking and clear photographs of both PCB sides.
- Do not allocate GPIO until the exact module and PCB revision are confirmed.

### TEC-001 — Peltier 12708 [12 V / 8 A]
- Owner decision: selected as the Peltier module for the DIY build.
- Evidence class: OWNER-REPORTED.
- The designation is recorded exactly as supplied by the owner. `TEC1-12708` is a likely family-level expansion for research only; it is not yet confirmed as the complete physical marking or manufacturer SKU.
- Manufacturer, supplier, ordering suffix, dimensions, wire gauge, quantity, procurement state and matching datasheet remain TBD / NOT VERIFIED.
- The stated 12 V / 8 A is not yet a verified continuous rating, maximum limit or confirmed operating point for the physical module.
- Comparison references show why the generic model label is insufficient: Thermonamic's own TEC1-12708 sheet reports Imax 8.2 A and Umax 16.2 V at Th=27 °C, with Qcmax 81.7 W at ΔT=0 °C and ±10% tolerance; an HB TEC1-12708 sheet reports a different set of values (including Imax 8.5 A and Vmax 15.4 V at Th=25 °C). These figures describe those suppliers' variants and test conditions, not the owner's unit.
- Reference documents: [Thermonamic TEC1-12708 datasheet](https://www.thermonamic.com.cn/TEC1-12708-English%2020220521.pdf) and [HB TEC1-12708 datasheet](https://www.hebeiltd.com.cn/peltier.datasheet/TEC1-12708.pdf). Neither is designated applicable to the owner's part until identity is matched.

## Owner-defined cooling target — handset WTC

- The cooled object is a handphone; the owner specified a WTC (Water Cooling) concept.
- IFC-001 is a placeholder identity for the external handset-to-coolant thermal interface category, not a selected part or approved design.
- Exact handset model, case/accessory state, contact surface, cold plate/water block, coolant loop and thermal-interface details remain TBD.
- Keep coolant contained in a sealed, isolated circuit; do not allow coolant to touch the phone. Condensation and leakage must be assessed against the actual operating envelope.

## DIY BOM approval rule

- OWNER-SELECTED means the owner intends to use the item; it does not mean the item is fully identified, electrically/thermally approved, purchased, inspected or tested.
- DATASHEET-VERIFIED may be applied only after the exact physical/product marking and relevant manufacturer document are matched.
- Do not select the PSU, Peltier switching stage, fuse, wiring, connectors, heat sink/radiator, cold plate or thermal interface from the generic `12708 [12 V / 8 A]` title alone.
- All other component rows remain NOT SELECTED until the owner chooses them and their exact identity is recorded.


## Owner-proposed power input and conversion path — 2026-11-29

- Proposed chain: USB-C charger (140 W, target 28 V / 5 A) → EPR-capable USB-C cable → USB-C PD EPR sink/decoy → 28 V DC output → CC/CV buck converter → 12 V output bus.
- Evidence class: OWNER-PROPOSED. Exact charger make/model, decoy SKU/controller, cable identity/EPR marking and buck manufacturer/part number have not been supplied or verified.
- USB PD 28 V / 5 A is an EPR operating point; it requires an EPR-capable source, sink/decoy and cable with successful negotiation. A generic “140 W” label is not proof of a 28 V / 5 A contract.
- The pictured buck listing claims 300 W / 20 A, with 15 A as normal/recommended and up to 95% efficiency. A similar reference datasheet states 86% nominal efficiency; neither efficiency value has been measured on the owner's exact board.
- The 12 V bus estimate is approximately 10.0–11.1 A from a 140 W input at 86–95% efficiency. This is a calculation only, not a guaranteed continuous output. The buck's own 15 A / 20 A label does not override the 140 W source limit.
- Do not promote these entries to OWNER-SELECTED / DATASHEET-VERIFIED or approve their use until exact part identity, ratings, protection, cable/connector suitability and controlled validation are established.

## Owner-supplied DIY hardware list — 2026-11-30

This is the owner's planned material list and quantity record. It does not establish that parts have been purchased, physically inspected, electrically approved or tested. Quantities below are owner-supplied; exact vendor SKUs, board revisions and many ratings remain open.

| Component | Owner-supplied quantity | Visible / reported identity | Open verification |
|---|---:|---|---|
| Peltier | 1 | 12708 [12 V / 8 A] | Exact manufacturer/part marking, datasheet and operating point |
| 12 V fan | 2 | 12 V DC | Model, dimensions, running/startup current, airflow and pressure curve |
| MP2315 step-down module | 3 | MP2315-based module; owner proposes #1 at 9 V for two 12 V nominal pumps (undervoltage proposal), #2 at 5 V for RGB, #3 at 5 V for ESP32/display | Exact board variant, inductor/thermal limits, combined pump current/startup and per-module continuous current |
| ACS712 current sensor | 1 | 20 A module | Exact IC suffix, board revision, terminal rating, calibration and safe analog interface |
| MOSFET switch module | 3 | D4184-style dual-MOSFET board; each board has one TRIG/PWM control channel; three boards controlled independently | Exact board revision, rear terminal mapping, continuous current, thermal limit, transient protection and 3.3 V trigger compatibility |
| TFT SPI 2.8-inch touchscreen | 1 | 240 × 320 board; owner reports ST7789 | Exact driver IC, touch IC, supply/logic level, backlight current and pin map |
| TFT SPI 1.8-inch | 1 | 128 × 160 board; owner reports ST7735 | Exact driver variant, supply/logic level, pin map and SD card behavior |
| RGB LED | 2 independent data paths | WS2812B addressable LED chains/zones; each has its own DIN data line | Exact pixel count/strip revision, 5 V current budget, power injection, grounding and guaranteed input-high level |

### Datasheet-derived constraints — not module approvals

- MPS specifies MP2315 as a 4.5–24 V input, 0.8–22.8 V output, 3 A continuous step-down IC. The MP2315 product page marks the part “not recommended for new designs” while noting production continues for existing customers. The chip limit is not automatically the board module's continuous thermal rating.
- MP2315 input must stay within 24 V maximum. It must not be connected directly to the proposed 28 V USB-C EPR rail. A 12 V input from the main buck is inside the IC input range; actual use still depends on module layout, selected output and load.
- Allegro's ACS712 20 A device variant is a bidirectional ±20 A sensor with nominal 100 mV/A sensitivity and 5 V supply. For a 5 V-powered sensor, the analog output is centered around half-supply at zero current and can swing above 3.3 V as current rises. Do not wire the module OUT directly to an ESP32-S3 ADC until a safe divider/buffer/level-conditioning design and calibration are documented.
- Espressif specifies digital input HIGH as up to VDD + 0.3 V; at a nominal 3.3 V GPIO supply this is 3.6 V. This is an input limit, not a recommended operating signal level or ADC full-scale target. ADC attenuation/measurable range is a separate constraint. [ESP32-S3 datasheet](https://documentation.espressif.com/esp32_s3_datasheet_en.pdf)
- The two MOSFET packages visibly marked “D4184” appear consistent with a D4184 dual-MOSFET module family. AOD4184A is one candidate 40 V N-channel device with ratings that depend strongly on case temperature and gate voltage; its datasheet is not confirmed to match the installed devices. Do not use its 50 A case-rated headline as the board's current rating.
- ST7789V supports 240 × 320 controller memory and the ST7735S family uses a 132 × 162 source RAM architecture; the physical 128 × 160 panel may use a cropped window. These controller-family documents do not prove the exact LCD module, touch controller or its pinout.
- The 2.8-inch board photo shows separate T_* touch signals and a microSD socket. This suggests touch and SD interfaces are present on the board, but the touch IC and exact board schematic remain unverified.

### Allocation remains open

- Do not allocate each MP2315 module to a particular rail yet.
- Do not assign the three MOSFET modules to the Peltier, fans or pump until load topology and independent protection are designed.
- Do not assume the ACS712 is assigned to the Peltier branch or to the entire 12 V input path; its location and calibration range remain open.
- Do not map either TFT or RGB LED to ESP32 GPIO until exact board variant, logic levels, shared SPI/SD/touch requirements and controller pin constraints are checked.
- FAN-001's two units are included in the owner BOM, but their combined current and startup demand cannot be budgeted until exact fan data is supplied.
- Purchase/procurement status was not stated by the owner.

## Owner-proposed 13 V / 9 V / 5 V rail allocation — 2026-11-30

The owner proposes raising the main CC/CV buck from the prior 12 V idea to 13 V, then distributing:

| Branch | Owner-proposed path | Intended loads | Status / gate |
|---|---|---|---|
| Main rail | Main buck CV = 13 V | Direct feed proposal to Peltier and two 12 V fans; input to all three MP2315 modules | OWNER-PROPOSED / NOT APPROVED. 13 V exceeds the stated 12 V nominal ratings of TEC-001 and FAN-001 by 8.3%; exact datasheets must explicitly permit it. |
| 9 V pump rail | 13 V → MP2315 module #1 set to 9 V → one MOSFET board → two pumps | Two 9 V DC pumps | OWNER-PROPOSED. Combined pump running and startup current must fit the exact MP2315 board's derated capacity; chip limit is 3 A continuous, not proof that the module can sustain 3 A. |
| 5 V lighting rail | 13 V → MP2315 module #2 set to 5 V | RGB LED(s) | OWNER-PROPOSED. LED type/count, per-channel current and driver topology TBD. |
| 5 V logic/display rail | 13 V → MP2315 module #3 set to 5 V | ESP32-S3 DevKitC-1 and two TFT boards | OWNER-PROPOSED. Confirm board 5 V input points, display logic levels, total current, startup transients and module thermal rating. |
| TEC switch/control | 13 V main rail → one D4184 module | Peltier ON/OFF or proposed PWM | NOT APPROVED. The pictured generic MOSFET module is not a verified TEC current regulator. |
| Fan switch/control | 13 V main rail → one D4184 module | Two 12 V fans | NOT APPROVED. 13 V supply overvoltage is unresolved; PWM method depends on fan pin count/model. |

This records the owner's latest allocation only. It is not an electrical schematic or an approval to energize. The two pump hydraulic arrangement (series, parallel or separate loops), individual flow roles, and whether one or both pumps must operate together remain unresolved.

## Pump clarification — 2026-11-30

Owner clarified that both pumps are originally rated 12 V, but at their nominal operating point they run too fast for the intended loop. The owner proposes operating them at 9 V using MP2315 module #1 and connecting the two pumps hydraulically in parallel.

Evidence class:
- 12 V original rating: OWNER-REPORTED; exact pump model/datasheet not supplied.
- Hydraulic parallel connection: OWNER-DEFINED.
- 9 V reduced supply: OWNER-PROPOSED UNDERVOLTAGE CONTROL; not yet supported by the pump's minimum operating/start voltage or manufacturer speed-control specification.

Do not relabel the pumps as 9 V-rated. A 9 V supply is 75% of the stated 12 V nominal value. This does not guarantee 75% speed or predictable flow. Brushless pumps with internal electronics may stop, fail to start, pulse, draw abnormal current or provide inadequate flow below their specified operating range. Obtain exact model and manufacturer operating-voltage range, start voltage, current, pump curve and any dedicated PWM/analog control input before accepting 9 V.

For two pumps in hydraulic parallel, each pump branch operates against the same manifold head and the combined pump curve is built by adding each branch flow at the same head. Actual total flow is set by the intersection of the combined pump curve and the system curve; it is not automatically double the single-pump flow. Manufacturer/engineering references recommend a non-return/check valve on each discharge branch to prevent backflow through a stopped pump; actual valve pressure drop and compatibility must be checked for these small pumps and tubing.


### Additional owner-reported pump operating observation — 2026-11-30

Owner reports the two 12 V nominal pumps can still run and remain fast even when supplied at 5 V. This is recorded as OWNER-REPORTED qualitative operating observation. The owner regards 9 V operation as safe and suitable for reducing speed. The observation changes the engineering hypothesis: 9 V is now a plausible candidate operating point for the owner's pumps rather than being presumed below their start threshold.

No test record was supplied for whether the observation applies to each pump individually or both simultaneously, the power supply/current limit, pump priming, hydraulic head, tubing/waterblock/radiator restrictions, current draw, measured flow, duration, or restart from a stopped/cold condition. Therefore:
- Do not label the pumps 5 V or 9 V rated; their owner-reported nominal rating remains 12 V.
- Retain 9 V as the owner's preferred candidate rail, not a manufacturer-verified rating.
- The 5 V observation does not quantify flow or pressure under the final parallel loop.
- Before relying on the pumps as the TEC circulation safety path, verify both pumps start and run together at 9 V under the actual loop head, and record branch/total flow and current.
- Preserve independent loss-of-flow protection for the Peltier.


### Display-specific owner clarification — 2026-11-30

Owner confirms no microSD card will be used on either display. The 1.8-inch board photo has been inspected: its eight-pin main header exposes LED, SCK, SDA, A0, RESET, CS, GND and VCC; separate SD pads are not part of the project wiring. The 2.8-inch display remains in transit, so its full header mapping and touchscreen controller remain pending.


## Owner confirmation — D4184-style modules and WS2812B — 2026-12-10

### SW-001 — three independently controlled D4184-style modules

The owner supplied a front-side photo of the actual blue module and confirmed a quantity of three, each to be controlled independently. The photo shows two D4184-marked power devices designated Q1/Q2, two 2-position screw terminal blocks, and a J1 control area with the visible labels GND and TRIG/PWM.

A matching-layout XY-MOS/D4184 reference describes the two fitted MOSFET devices as a parallel power stage and documents a single trigger/PWM signal input with signal ground. The present design budget therefore treats each physical board as one control channel, not two. Three boards require three independent ESP32 GPIO outputs (one TRIG/PWM each); the signal GND references are not GPIO signals.

This is a visual/family-level match only. The owner's exact supplier SKU, PCB revision, MOSFET suffix and underside circuit have not been inspected. The front photo does not establish the physical VIN+/VIN− versus OUT+/OUT− screw-terminal order, board current/thermal rating, PWM operating envelope, reverse-polarity protection or transient suppression. Do not wire loads from the front photo alone and do not infer that the module can regulate Peltier current.

Reference: [D4184 / XY-MOS module reference sheet](https://make.epfl.ch/storage/media/1426/Module_D4184.pdf). This is not a manufacturer-matched datasheet for the owner's exact module.

### LED-001 — two WS2812B data paths

The owner confirms WS2812B and two separate data paths. Allocate one independent DIN/data GPIO per LED chain/zone. The two chains may share a designed 5 V LED supply only after the exact pixel count, maximum-current budget, wiring gauge, connector and power-injection plan are known. Never power LED pixels from ESP32 GPIO.

WS2812B revisions have different guaranteed input-high specifications. Use a 5 V 74AHCT125/74HCT-compatible buffer as the conservative data interface unless the exact purchased revision's datasheet proves 3.3 V logic compatibility. Use separate series data resistors and a common signal reference as required by the selected strip and wiring length. The exact strip revision, number of pixels and supply current remain OPEN.


## Owner-requested power-source routing — 2026-12-10

The owner's preferred low-voltage arrangement is recorded as follows, pending physical module verification:

- Both TFT VCC pins are proposed to use the ESP32 DevKitC-1 3V3 output (J1 pin 1 for the 2.8-inch display, J1 pin 2 for the 1.8-inch display) and their GND pins connect to common logic GND. This must not be treated as approved until each exact TFT module's VCC range and combined regulator current are verified. Backlight current is separate and is controlled through external drivers.
- The external regulated +5V_STEPDOWN bus is proposed for WS2812B power, the 74AHCT125 data buffer, and ACS712 module VCC. The exact 5 V current budget is not set until the WS2812B pixel count and module current are verified.
- The three D4184-style boards use one independent TRIG/PWM GPIO and common signal GND each. Their screw-terminal switched-load circuits remain on the correct protected load rail; they are not generic +5V_STEPDOWN logic inputs.
- USB board power and external +5V_STEPDOWN board power are mutually exclusive unless a verified power-ORing/isolation arrangement prevents source contention/backfeed.

See [PINOUT_REGISTER.md](../pinout/PINOUT_REGISTER.md) and [POWER_TREE.md](../power/POWER_TREE.md) for the candidate physical pin map and rail distribution. These are documentation proposals, not permission to energize hardware.


Latest rail split: +5V_LED powers the WS2812B strips and 74AHCT125; +5V_LOGIC powers ESP32 and ACS712 VCC. Share ground by the planned reference strategy, but do not parallel the two positive outputs. This supersedes the earlier general +5V_STEPDOWN wording in the component table.

## Whole-bus sensing, fuses and protective passive parts — 2026-12-10

The owner intends one ACS712 “20A” board after the main CC/CV buck so the sensor measures all downstream branch input current. Proposed positive path is: `MAIN_BUCK_OUT+ → F_MAIN → ACS712 IP+ → ACS712 IP− → MAIN_POSITIVE_DISTRIBUTION`. The buck negative returns to the common power return; it is not routed through the primary sensor conductor.

### Additional protection and passive components to be provisioned

| Item | Candidate quantity | Purpose | Selection status |
|---|---:|---|---|
| Main DC-rated fuse + holder | 1 | Protect buck-output feed, ACS712 module and main distribution wiring | REQUIRED; rating determined from source/current limits, wire, connector and startup demand |
| DC-rated branch fuses + holders | At least 5 branch circuits | Protect TEC stage, fan branch, 9 V pump converter, 5 V RGB converter and 5 V logic converter | REQUIRED; one rating per branch; numeric values TBD |
| Downstream DC fuse(s) | As required by final wiring | Protect load-side wiring after the 9 V / 5 V converters | REQUIRED where output wiring needs separate fault protection; values TBD |
| Main DC disconnect | 1 | Manually isolate the low-voltage system | RECOMMENDED; DC voltage/current and fault rating TBD |
| TVS transient suppressor | 1 main-bus location, additional local parts as needed | Clamp transients created by switching loads and wiring inductance | RECOMMENDED; select after final main voltage, buck transient and protected-load max voltage are confirmed |
| ACS712 ADC divider | 1 set: 10 kΩ + 9.1 kΩ, both 1% | Scale the 5 V-class sensor output for ESP32-S3 GPIO1 | CANDIDATE; inspect exact module OUT circuit first |
| ACS712 ADC filter capacitor | 100 nF | Filter GPIO1 ADC node to common GND | RECOMMENDED by Espressif ESP32-S3 ADC design guidance |
| 74AHCT125 | 1 IC/module | Translate two 3.3 V WS2812B data outputs to 5 V logic | RECOMMENDED; two channels used |
| WS2812B series data resistors | 2 × 330 Ω nominal | One resistor near each first pixel DIN | RECOMMENDED (300–500 Ω guidance) |
| WS2812B bulk capacitor | 500–1000 μF per 5 V strip supply entry | Buffer abrupt current changes at LED power input | RECOMMENDED; voltage rating ≥5 V with suitable margin |
| Local decoupling capacitors | Per buffer/sensor/converter module | Reduce local supply transients/noise | RECOMMENDED; follow exact module datasheets |
| Motor transient suppression | Per switched motor/load as required | Limit pump/fan switching transients | REQUIRED DESIGN REVIEW; diode/TVS topology depends on brushed or brushless motor internals |
| D4184 input pull-downs | Up to 3 × 10 kΩ | Keep TRIG/PWM input OFF during reset if module lacks onboard pull-down | CONDITIONAL; inspect PCB/schematic and active polarity before fitting |

The main bus is recommended to be 12.0 V, not 13 V directly to nominal 12 V Peltier/fans. The Peltier requires a dedicated current-controlled stage and independent thermal/flow shutdown; the D4184 switch board does not regulate TEC current. Keep the 5 V RGB buck separate from the 5 V logic/ESP32 buck to reduce LED-current disturbance on the controller rail.

The ACS712 IC's ±20 A / 100 mV/A specifications do not certify the whole generic breakout board's terminal, copper, solder or continuous-current rating. Exact board construction and temperature rise under the intended bus current must be verified before it is used as the permanent whole-bus current conductor.

See [POWER_TREE.md](../power/POWER_TREE.md) and [PINOUT_REGISTER.md](../pinout/PINOUT_REGISTER.md) for topology and provisional ADC conditioning. No fuse ratings, wire gauges, connector series, TVS part numbers or physical load connections are yet approved.
