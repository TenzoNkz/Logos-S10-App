# Hardware Component Register

This register distinguishes owner-selected DIY build intent from verified identity and design approval. An OWNER-SELECTED item belongs in the intended bill of materials, but its exact manufacturer SKU, variant, ratings and matching datasheet must be verified before electrical/thermal sizing or implementation.

| Component ID | Function | Manufacturer | Exact part number/marking | Key ratings | Datasheet | Qty | Status |
|---|---|---|---|---|---|---:|---|
| CTRL-001 | MCU development board | Espressif / board vendor TBD | ESP32-S3 DevKitC-1 N16R8 — owner-selected; exact module suffix and PCB revision pending | Board identity and applicable memory/pin restrictions pending physical confirmation | [Hardware baseline](../docs/HARDWARE_BASELINE.md) | 1 | OWNER-SELECTED / IDENTITY PROVISIONAL |
| TEC-001 | Thermoelectric Peltier module | TBD — manufacturer/supplier not identified | 12708 [12 V / 8 A] — owner-selected; likely TEC1-12708 family, exact variant not verified | 12 V / 8 A owner-reported only; no rating is datasheet-verified for the physical unit | Comparison only: [Thermonamic TEC1-12708 datasheet](https://www.thermonamic.com.cn/TEC1-12708-English%2020220521.pdf); [HB TEC1-12708 datasheet](https://www.hebeiltd.com.cn/peltier.datasheet/TEC1-12708.pdf) | 1 | OWNER-SELECTED / IDENTITY AND DATASHEET MATCH PENDING |
| IFC-001 | Handset-to-coolant thermal interface | TBD | External phone-contact cold plate / water block — concept only; exact design and part not selected | Contact area, thermal resistance, clamping pressure and material TBD | TBD | 1 | OWNER-DEFINED CONCEPT / NOT SELECTED |
| PSU-001 | Main power source | TBD | USB-C charger; owner proposes 140 W with 28 V / 5 A output | 28 V / 5 A is 140 W only under a supported USB PD EPR contract | Official charger datasheet TBD | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| PD-001 | USB-C PD EPR sink / decoy | TBD | Type-C PD decoy/trigger; owner says it can request 28 V / 5 A | Exact EPR capability, PD controller and current rating NOT VERIFIED | TBD | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| CBL-001 | USB-C supply cable | TBD | USB-C cable between charger and decoy; EPR-capable cable required for 28 V / 5 A | Cable identity, EPR marking and current/voltage ratings TBD | TBD | 1 | REQUIRED BY PROPOSED PATH / NOT IDENTIFIED |
| REG-001 | Main DC/DC conversion | TBD | CC/CV buck converter shown in owner image; seller description: 6–40 V input, 1.2–36 V output, 300 W, 20 A maximum, 15 A normal/recommended; owner proposes 12 V CV | Output is source-limited by proposed 140 W supply; calculated 10.0–11.1 A at 12 V for 86–95% efficiency assumptions; exact continuous rating and thermal derating NOT VERIFIED | No exact manufacturer datasheet matched | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| REG-002 | Auxiliary DC/DC buck modules | Monolithic Power Systems IC family / board vendor TBD | MP2315-based adjustable step-down modules, shown with selectable output markings; exact board revision not verified | MP2315 IC: 4.5–24 V input, 0.8–22.8 V adjustable output, 3 A continuous chip rating; module thermal/current capability depends on PCB, inductor and cooling. Do NOT feed 28 V EPR directly. | [MPS MP2315 product/datasheet](https://www.monolithicpower.com/en/products/power-management/switching-converters-controllers/step-down-buck/converters/mp2315.html) | 3 | OWNER-SELECTED INTENT / MODULE IDENTITY NOT VERIFIED |
| SNS-002 | Inline current sensing module | Allegro IC family / module vendor TBD | ACS712 “20A” board shown with screw terminals and VCC/OUT/GND header; exact IC suffix and PCB revision not inspected | Exact ACS712-20A IC variant is nominally ±20 A, 100 mV/A sensitivity and 5 V supply; module output and terminal ratings remain unverified. Analog output can exceed ESP32-S3 input limits. | [Allegro ACS712 datasheet](https://www.allegromicro.com/-/media/files/datasheets/acs712-datasheet.pdf) | 1 | OWNER-SELECTED INTENT / MODULE AND INTERFACE NOT VERIFIED |
| SW-001 | DC load MOSFET switch modules | TBD | Blue dual-MOSFET module; photo shows two devices marked “D4184”, Q1/Q2, screw terminals and GND/TRIG/PWM area; exact board/schematic and MOSFET suffix not verified | Board continuous current, voltage, heat dissipation, 3.3 V trigger threshold, PWM limits and terminal ratings NOT VERIFIED. Individual MOSFET headline ratings are not board ratings. | Candidate device reference only: [AOS AOD4184A datasheet](https://www.aosmd.com/sites/default/files/res/data_sheets/AOD4184A.pdf); applicability to the pictured parts is NOT VERIFIED | 3 | OWNER-SELECTED INTENT / EXACT BOARD NOT VERIFIED |
| DISP-001 | Main TFT user display / touchscreen | TBD | 2.8-inch SPI TFT; photo marking “2.8 TFT SPI 240xRGBx320 U1.1”, microSD socket and T_* touch signal labels; owner reports ST7789 | 240 × 320 marking is visible; controller IC/variant, touch-controller IC, board logic voltage, backlight current and SD electrical details not independently verified | [Sitronix ST7789V controller reference](https://support.newhavendisplay.com/hc/en-us/articles/4414907838487-ST7789V); exact module datasheet TBD | 1 | OWNER-SELECTED INTENT / CONTROLLER AND TOUCH IC OWNER-REPORTED |
| DISP-002 | Secondary TFT display | TBD | 1.8-inch SPI TFT; photo marking “1.8 TFT SPI 128*160”; owner reports ST7735; microSD socket visible | 128 × 160 marking is visible; exact ST7735 variant, panel offsets, pin order, logic voltage and SD implementation not verified | [Sitronix ST7735S reference](https://orientdisplay.com/controller-datasheets/sitronix/); exact module datasheet TBD | 1 | OWNER-SELECTED INTENT / CONTROLLER OWNER-REPORTED |
| LED-001 | RGB status/indicator lighting | TBD | RGB LED; package, controller/type and topology not selected | LED count, common-anode/cathode or addressable type, current, voltage and resistor/driver needs TBD | TBD | TBD | OWNER-DEFINED CATEGORY / NOT SELECTED |

| DRV-001 | Peltier driver stage | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| PMP-001 | Coolant pump | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| HX-001 | Hot-side heat exchanger | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| FAN-001 | Cooling fan(s) | TBD | 12 V DC fan; owner lists two units; exact size/model/connector unknown | Current, startup current, airflow, static pressure, tach/PWM and thermal derating unknown | Exact fan datasheet TBD | 2 | OWNER-SELECTED INTENT / ELECTRICAL IDENTITY NOT VERIFIED |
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
| MP2315 step-down module | 3 | MP2315-based module; output-select markings visible | Exact board variant, inductor/thermal limits, output assignment and per-module continuous current |
| ACS712 current sensor | 1 | 20 A module | Exact IC suffix, board revision, terminal rating, calibration and safe analog interface |
| MOSFET switch module | 3 | D4184 dual-device board shown | Exact MOSFET suffix, schematic, voltage/current/thermal rating and 3.3 V trigger compatibility |
| TFT SPI 2.8-inch touchscreen | 1 | 240 × 320 board; owner reports ST7789 | Exact driver IC, touch IC, supply/logic level, backlight current and pin map |
| TFT SPI 1.8-inch | 1 | 128 × 160 board; owner reports ST7735 | Exact driver variant, supply/logic level, pin map and SD card behavior |
| RGB LED | TBD | RGB LED category only | LED family/package, quantity, voltage, current, driver and wiring topology |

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
