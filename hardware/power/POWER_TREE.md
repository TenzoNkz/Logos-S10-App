# Power Distribution Tree — Design Record

## Status

See the consolidated [WIRING_FINAL_BASELINE.md](../WIRING_FINAL_BASELINE.md) for the current selected source-to-load and signal wiring. This file retains the detailed power analysis and unresolved protection calculations.


OWNER-SELECTED ROUTING ARCHITECTURE RECORDED — NOT APPROVED FOR ENERGIZATION. The current logical routing uses a main-bus positive path through F_MAIN and the whole-bus ACS712 before protected branch distribution; separate +5V_LED and +5V_LOGIC converters; conditional TFT supply from the ESP32 3V3 rail; and a planned common low-voltage reference with separate high-current returns. A 12.0 V nominal main bus remains the recommended design basis for the owner-reported 12 V Peltier/fans. The owner's 13 V setpoint proposal is retained as NOT APPROVED for direct connection to those loads. Exact source/converter/load identities, numeric fuse values, wires, connectors, TVS and branch ratings remain unverified/unselected.

## Owner-proposed path

`USB-C PD EPR charger (140 W claim; target 28 V / 5 A)`
→ `EPR-capable USB-C cable`
→ `USB-C PD EPR sink / decoy requesting 28 V / 5 A`
→ `28 V DC decoy output`
→ `CC/CV buck converter (photo/listing class: 300 W / 20 A)`
→ `12.0 V nominal main-bus design basis (recommended; final setpoint not approved)`
→ `F_MAIN → ACS712 IP+ / IP− → MAIN_POSITIVE_DISTRIBUTION → individually fused branches`

This is a proposal record, not a wiring instruction or an approval to energize. A 28 V / 5 A USB-C contract is a USB PD 3.1 Extended Power Range (EPR) operating point. The source, sink/decoy and cable must support EPR and complete the required negotiation. An ordinary USB-C cable or a generic trigger board must not be assumed compatible.

## Provisional power budget

Input ceiling, based only on the owner's stated charger output:

- (P_{in}=28\,V\times5\,A=140\,W).
- At an illustrative 86% conversion efficiency: (P_{out}=120.4\,W).
- At the seller's “up to 95%” efficiency claim: (P_{out}=133\,W).
- At the latest proposed 13 V output, the corresponding total output-current estimate is **9.26–10.23 A** for all downstream branches combined.

The 86% figure is a nominal efficiency stated in a reference datasheet for a similar 300 W buck module family; the 95% figure is the marketplace/product-page maximum claim for the pictured class. Neither is verified for the exact physical board. The range is a calculation, not a guaranteed continuous rating or a measured result. Real cable/connector losses, charger derating, converter temperature derating and measurement uncertainty reduce the usable budget.

A 15 A output at 13 V is 195 W, and 20 A at 13 V is 260 W. Both exceed the proposed 140 W input even before conversion loss. The buck's “15 A normal / 20 A maximum / 300 W” labels therefore do not define the output capability of this complete supply chain.

A similar module-family reference document states a minimum 3 V input/output differential. The proposed 28 V to 13 V conversion has a 15 V difference, but the exact board's own datasheet must be obtained before approval.

### Conditional 13 V TEC estimate — not a design rating

If the owner-reported “12 V / 8 A” were represented by a fixed 1.5 Ω resistance, a purely arithmetic estimate at 13 V would be about 8.67 A and 112.7 W. Against 120.4–133 W output, that leaves only about 7.7–20.3 W for both fans, both pumps through their buck, RGB, ESP32/displays and every conversion loss. This is not a valid TEC operating-point model: TEC impedance and cooling performance vary with module temperature and thermal conditions, and the exact TEC variant remains unidentified. Do not use 8.67 A as a predicted current or a protective setting.

The earlier 12 V output estimate of 10.0–11.1 A belongs only to the previous 12 V setpoint proposal; it is not the current estimate for a 13 V bus.

## Provisional node table

| Node | Source | Proposed nominal value | Current / power envelope | Protection / conversion | Evidence / status |
|---|---|---|---|---|---|
| PWR-IN | USB-C charger | 28 V / 5 A EPR; 140 W claim | Up to 140 W only if the charger advertises and accepts this EPR contract | EPR source and correctly rated cable required | OWNER-PROPOSED; exact charger and cable NOT VERIFIED |
| PWR-DEC | USB-C PD decoy output | 28 V DC target | Must not exceed the negotiated source contract | EPR-capable sink/decoy must request and maintain the EPR contract | OWNER-PROPOSED; exact decoy NOT VERIFIED |
| PWR-BUCK | Decoy DC output | 28 V input → 13 V output (latest proposal) | Calculated 9.26–10.23 A at 13 V for 86–95% assumed efficiency; not measured | CC/CV buck; exact current/thermal derating and protection unknown | OWNER-PROPOSED; exact board identity NOT VERIFIED |
| PWR-13V | Main buck output | 13 V CV target | 9.26–10.23 A total theoretical estimate shared by all downstream branches | Branch fuses, distribution and return wiring TBD | OWNER-PROPOSED / 13 V NOT APPROVED for nominal 12 V TEC/fans |
| PWR-TEC | PWR-13V / TBD | Owner proposes direct 13 V via one D4184 module | TEC current at 13 V is unknown; 12 V / 8 A label does not establish a 13 V operating limit | Dedicated current-controlled TEC stage and independent protection TBD; generic MOSFET board not confirmed as a current regulator | OWNER-PROPOSED / NOT APPROVED |
| PWR-FAN | PWR-13V / TBD | Owner proposes 13 V to two nominal 12 V fans via one D4184 module | Running/startup current unknown; 13 V is 8.3% above stated 12 V nominal | Fan-specific PWM/control interface and branch protection TBD | OWNER-PROPOSED / 13 V NOT APPROVED |
| PWR-9V | MP2315 module #1 from PWR-13V (or recommended 12 V main rail after design review) | 9 V reduced-voltage proposal for two pumps originally rated 12 V | Combined current and startup surge at 9 V unknown; MP2315 chip limit is 3 A continuous, with actual module thermal derating unverified | One proposed MOSFET board for pump pair; 9 V minimum/start voltage and supply-PWM compatibility unknown | OWNER-PROPOSED UNDERVOLTAGE / NOT VERIFIED |
| PWR-5V-LED | MP2315 module #2 from PWR-13V | 5 V for RGB LEDs | LED count/type/current unknown | Current limiting/driver depends on RGB technology | OWNER-PROPOSED / NOT VERIFIED |
| PWR-5V-LOGIC | MP2315 module #3 from PWR-13V | 5 V for ESP32-S3 and both TFT modules | Combined logic/display/touch/SD/backlight startup load unknown | Confirm board 5 V input points and 3.3 V signal levels; branch protection TBD | OWNER-PROPOSED / NOT VERIFIED |
| PWR-SENSORS | PWR-5V-LOGIC / further regulation TBD | TBD | TBD | ACS712 analog conditioning and sensor power domain TBD | NOT DESIGNED |

## Material design caveats

- The pictured converter is described as CC/CV. CV sets output voltage; CC limits available output current. It does not force the load to draw the CC setting.
- Similar module-family documentation describes a non-isolated buck. Treat the input and output return as potentially common; do not assume galvanic isolation until the exact board is verified.
- A similar module datasheet states it is not reverse-polarity protected. The exact board's protection must be verified; external polarity protection and coordinated fusing remain unselected.
- The seller's short-circuit-protection claim is not proof of safe continuous short-circuit operation, over-voltage protection, thermal shutdown or reverse-polarity protection.
- No pump, fan, Peltier driver, controller regulator, branch fuse, conductor, connector, switch or enclosure rating is allocated.
- Do not connect the phone, Peltier or other load while the decoy and buck output contracts remain unverified.

## Required evidence before approval

1. Exact charger manufacturer/model and official output PDO table proving 28 V / 5 A EPR support.
2. Exact decoy/PD sink model, controller/firmware and documented 28 V / 5 A EPR support.
3. Exact USB-C cable identity and EPR capability.
4. Exact buck board manufacturer/part number or clear front/back markings plus matching technical documentation.
5. Verified DC polarity, input/output voltage range, continuous current and thermal derating for every stage.
6. Protection design: input and branch fuses, reverse polarity, overcurrent, output overvoltage, emergency isolation, wiring and connector ratings.
7. Controlled bench test evidence using suitable current-limited equipment and calibrated voltage/current/temperature measurements.

## References

- [Texas Instruments — An Engineer's Guide to USB Type-C, EPR section](https://www.ti.com/lit/eb/slyy228/slyy228.pdf): describes 28 V / 5 A EPR, EPR cable requirements and EPR contract negotiation.
- [EasyWare — 300 W / 20 A CC/CV buck listing](https://store.easyware.id/produk/modul-step-down-dc-dc-300w-20a-buck-converter/): marketplace/vendor listing for a similar pictured module class; states 6–40 V input, 1.2–36 V output, 20 A maximum, 15 A recommended and efficiency up to 95%.
- [MPJA — 36625-PS 300 W buck reference sheet](https://www.mpja.com/download/36625ps.pdf): similar 6–40 V to 1.2–36 V module family; states 15 A rated / 20 A maximum, 300 W maximum, 96% maximum and 86% nominal efficiency. It is not verified as the exact owner's board.

## Analysis requirements

- Draw the complete positive and return paths.
- Record connector, cable, fuse, PCB copper and converter ratings.
- Calculate worst-case source current and voltage drop.
- Distinguish logic and high-current load domains.
- Document common-reference, isolation, transient and EMI strategy.
- Check protection coordination and failure modes.

No current or voltage value may be promoted from this provisional estimate to an approved rating without exact component identity and measured evidence.

## Owner-supplied downstream modules and latest rail allocation — 2026-11-30

The owner has listed one Peltier 12708 [12 V / 8 A], two 12 V fans, three MP2315 buck modules, one ACS712 20 A module, three D4184 MOSFET switch modules, two TFT displays and RGB LEDs (count/type TBD), and has now clarified that the two pumps are originally rated 12 V but are proposed to run at 9 V because they are too fast. The owner states the pumps are hydraulically connected in parallel. These are owner-reported planned quantities and operating intent, not a verified load schedule.

| Planned item | Qty | Latest owner-proposed supply / role | Current or power budget | Evidence / constraint |
|---|---:|---|---|---|
| TEC-001 Peltier 12708 | 1 | 13 V main bus via one D4184 board | Current at 13 V unknown; 12 V × 8 A = 96 W is only owner-label arithmetic | 13 V is 8.3% above the stated 12 V value; not safe by assumption; no exact datasheet or approved current-control driver |
| FAN-001 12 V fan | 2 | 13 V main bus via one D4184 board | Running/startup current unknown | 13 V is 8.3% above nominal 12 V; no fan datasheet; PWM method depends on 2/3/4-wire fan type |
| PMP-001 12 V nominal pumps | 2 | Owner reports both still run and remain fast even at 5 V; 9 V via MP2315 #1 is preferred candidate; one D4184 board proposed; hydraulically parallel | Combined running/startup current at 9 V unknown; MP2315 chip ceiling 3 A continuous before module derating | Owner's qualitative 5 V observation has no recorded test conditions/current/flow/head/duration; 9 V remains not quantitatively characterized under final loop load |
| REG-002 MP2315 modules | 3 | #1: proposed 9 V reduced supply for two 12 V nominal pumps; #2: 5 V RGB; #3: 5 V ESP32-S3 + displays | Total main-rail input power is the sum of converted rail output power divided by each module's efficiency; each MP2315 IC is rated up to 3 A continuous at its output | Proposed 13 V input is within 4.5–24 V IC input range; exact module-board thermal capability unknown |
| SNS-002 ACS712 “20A” | 1 | Measurement only; branch location unassigned | Does not define or limit load current | Sensor is not a power switch or branch protection; safe analog interface/calibration remains TBD |
| SW-001 D4184 MOSFET module | 3 | One proposed for pump pair, one TEC, one two-fan branch | Board-level current and thermal limits unknown | Verify exact device, gate drive, heat dissipation, screw terminals and trigger logic |
| DISP-001 2.8-inch TFT | 1 | MP2315 #3 5 V rail proposed | Display/backlight/touch current unknown | Board voltage and touch controller unverified; 5 V module input does not imply 5 V logic |
| DISP-002 1.8-inch TFT | 1 | MP2315 #3 5 V rail proposed | Display/backlight/SD current unknown | Board voltage and exact driver variant unverified |
| LED-001 RGB LED | TBD | MP2315 #2 5 V rail proposed | Count, type and current unknown | No LED part or driver selected |

### 13 V main-bus budget (conditional calculation only)

The input source remains 28 V × 5 A = 140 W. Using the previously stated illustrative 86–95% main-buck efficiency range gives 120.4–133 W at the output. At 13 V this corresponds to approximately **9.26–10.23 A total** for every load and every auxiliary converter input. This is not a guaranteed continuous rating.

A simple fixed-resistance illustration from the owner label (12 V / 8 A → 1.5 Ω) would predict 13 V / 8.67 A / 112.7 W. It would leave only about 7.7–20.3 W for both fans, the two pumps through MP2315, RGB, ESP32/display and all conversion losses. This is arithmetic only, not a valid TEC operating-point prediction: TEC current and cooling performance depend on module temperature and thermal conditions, and the exact unit has no matched datasheet.

The 13 V proposal therefore cannot be accepted as “safe because it is only +1 V”. It is an 8.3% overvoltage relative to the stated 12 V nominal value for both TEC-001 and FAN-001, while leaving a very narrow and unknown system power margin. Recommended design basis remains a **12 V nominal main rail** until exact component datasheets justify another operating point. If a higher voltage is required for a particular TEC variant, treat it as a separate, datasheet-backed current-controlled design, not as a blanket 13 V rail for the fans.

### MP2315 and branch-control rules

- The proposed 13 V main rail is inside the MP2315 IC's 4.5–24 V input range; the original 28 V EPR rail is not.
- The two pumps are 12 V nominal by owner clarification; 9 V is a proposed undervoltage to slow them down, not their rated voltage. Obtain each exact pump's minimum operating/start voltage and controller specification. The 9 V pair must fit the actual MP2315 module's continuous and startup-current capacity; the 3 A IC rating does not prove the small board can sustain 3 A at its operating temperature.
- The three MP2315 modules must not be paralleled or summed as a single 9 A output without a designed current-sharing topology.
- Five-volt supply to ESP32/display modules is not proof that their signal pins tolerate 5 V. Verify board 5 V input points and 3.3 V logic requirements.
- A MOSFET module used as a switch does not regulate current. PWM duty changes average delivered power only when the load and driver are designed for that control method.
- A 4-wire PWM fan normally keeps its rated supply voltage and receives a separate PWM control signal; a 2/3-wire fan may require voltage control or another model-specific method. Do not PWM the supply line of a fan that expects its dedicated PWM input.
- Do not use the generic D4184 board as a TEC current controller without a complete, verified current-control design. For a TEC, use a proper current-controlled/power stage and controlled ripple. A simple slow ON/OFF pulse or an unverified PWM gate board is not an approved TEC driver.
- Do not use supply undervoltage or arbitrary supply PWM as a universal speed-control method for brushless pumps with internal drivers. Prefer the manufacturer's dedicated speed-control input when provided; otherwise verify the permitted voltage and start behavior from the exact pump datasheet. Motor transient and protection design must match its electrical topology.

### Power-budget closure still blocked

No branch current, fuse, wire gauge, connector, current limit, MOSFET assignment, sensor location, pump head/flow allocation, return path, output setpoint or total system load is approved. The two pumps' hydraulic arrangement is OWNER-DEFINED as parallel. Each discharge branch should be assessed for a non-return valve to prevent backflow through a stopped pump; verify valve pressure drop and compatibility with the pump curves. Actual total flow is set by the combined pump curve and system curve and is not automatically twice one pump's flow. Flow proof, radiator and waterblock plumbing remain undefined. Do not energize or connect the cooling loop until these are designed and independently protected.

### Owner clarification — 12 V nominal pumps, 9 V preferred candidate, hydraulically parallel

Both pumps are OWNER-REPORTED as 12 V nominal units. The owner says 12 V operation is too fast and proposes 9 V from MP2315 #1. The owner also defines their hydraulic connection as parallel.

### Additional low-voltage observation

The owner now reports that the pumps still run and remain fast even at 5 V. Evidence class: OWNER-REPORTED qualitative operating observation; the owner considers 9 V safe and suitable for the speed reduction. This means 9 V should be treated as a plausible preferred candidate for these particular pumps, rather than presumed below their start threshold.

No test details were provided: whether both pumps were tested together, supply current limit, whether each was primed, hydraulic head/restriction, actual voltage at pump terminals, current, measured flow, test duration, or restart after a stop. Thus the 5 V observation supports that the pumps can rotate at low voltage under the owner's observed conditions, but does not prove useful flow through the final waterblock/radiator loop or dependable restart. Keep the pump's rated voltage recorded as 12 V; do not relabel it as a 5 V or 9 V pump. The 9 V rail remains owner-selected operating intent pending flow/current verification under actual system head.

For hydraulically parallel pumps, both branches share suction and discharge manifolds; both pumps operate at the same head and the branch flows add at that head. The total flow is determined by the combined pump curve and the loop's system curve, not automatically twice the flow of one pump. Assess a non-return/check valve in each pump discharge to prevent backflow through a stopped pump; actual valve pressure loss must be included because it can materially reduce flow in a small loop.

Before relying on these pumps as the Peltier circulation safety path, verify that both start and run simultaneously at the selected 9 V under the actual loop restriction, and measure total/branch flow and current. Maintain independent Peltier shutdown on loss of verified coolant flow.


## Owner-requested logic and peripheral power distribution — provisional — 2026-12-10

Status: OWNER-REQUESTED POWER-ROUTING PREFERENCE, NOT A POWER-APPROVED SCHEMATIC. This section records the intended separation of low-voltage logic power and switched load power. Exact module ratings, current budget, fusing and connector/wire choices remain open.

### Low-voltage rails

| Rail / node | Proposed source and destinations | Gate |
|---|---|---|
| ESP32 3V3 | DevKitC-1 3V3 output rail (J1 pin 1 and pin 2 are the same rail; proposed routing is pin 1 to TFT-001 VCC and pin 2 to TFT-002 VCC) | Conditional: exact display VCC range must explicitly accept 3.3 V and combined panel/touch/backlight supply demand must remain within available board regulator current with margin. The two header pins do not provide separate regulators or double the current budget. Do not infer supply voltage/current from SPI logic level. |
| +5V_STEPDOWN (earlier shared-rail proposal) | Initial proposal combined WS2812B, 74AHCT125 and ACS712 supply on one 5 V output | SUPERSEDED by the later whole-bus branch design below, which splits +5V_LED from +5V_LOGIC. |
| ESP32 board supply | +5V_STEPDOWN may feed DevKitC-1 J1 pin 21 (5V) for standalone operation | Use as the single selected board supply source. Do not tie this external +5 V to the board 5V pin while USB is simultaneously powering the board unless a verified power-ORing/isolation design is present. |
| Common low-voltage GND | ESP32 GND, both TFT GNDs, +5V_STEPDOWN negative, WS2812B grounds, 74AHCT125 GND, ACS712 GND and D4184 J1 signal GNDs | Shared signal reference required. Route high-current load returns separately to the power distribution return/star point; do not conduct actuator current through the ESP32 ground lead. |

+5V_STEPDOWN is a project rail label and must not be confused with USB VBUS. The TFT's 3.3 V power and common ground are owner-preferred; final connection is conditional on the actual display modules' VCC specification and current budget. Each screen's backlight remains a separately controlled branch via an appropriately rated transistor/driver; do not feed backlight current through an ESP32 GPIO.

### D4184 control and power boundary

The D4184-style board J1 signal interface is provisionally treated as TRIG/PWM plus GND only: one ESP32 GPIO per board and a common logic-ground reference. Its screw-terminal power/load connections are a separate switched-load circuit. Do not feed those screw terminals from +5V_STEPDOWN simply because the control logic shares ground. Connect the correct independently protected rail only after the exact underside terminal labels, polarity and load voltage/current have been inspected. The module is not a verified Peltier current regulator.

### USB and standalone supply modes

- **USB-powered development/programming:** USB supplies the ESP32 board; +5V_STEPDOWN powers external 5 V peripherals; join GND references; keep external +5 V isolated from the ESP32 5V pin to avoid paralleling two 5 V sources.
- **Standalone operation:** the regulated +5V_STEPDOWN may feed the DevKitC-1 5V header and 5 V peripheral branches, subject to converter capacity and board input specification; no second USB VBUS source may be connected without validated power isolation/ORing.
- Do not use the DevKitC-1 3V3 pin as a general actuator/LED power rail. It is reserved here for logic/display module supply only after current compatibility is verified.

### Current budget remains open

The WS2812B pixel count and current per pixel at the intended brightness are unknown. The current capacity of the screen backlights, touch controller, ACS712 board and 74AHCT125 must also be verified. No +5 V output-current rating, fuse, connector or conductor size is approved by this distribution sketch.


## Owner whole-bus ACS712 measurement and protected branch architecture — 2026-12-10

Status: OWNER-PROPOSED DISTRIBUTION ARCHITECTURE WITH SAFETY CORRECTIONS — NOT APPROVED FOR ENERGIZATION. The owner proposes placing one ACS712 20 A module immediately after the main buck output so it measures the entire downstream system. This location is appropriate for whole-bus current monitoring, provided the exact breakout board's continuous current/thermal capability is confirmed. It is a sensor only; it does not interrupt or limit current.

### Main bus and current measurement

Recommended design basis remains a **12.0 V nominal main bus**, rather than applying 13 V directly to the owner-reported 12 V Peltier and 12 V fans. The 13 V proposal is not approved. If 13 V is retained for another reason, derive separate verified 12 V rails for those nominal 12 V loads and keep the Peltier on a dedicated controlled power stage. A generic D4184 module is a switch, not a Peltier current regulator.

Proposed positive-current path:

`28 V PD EPR decoy → CC/CV main buck (12.0 V design basis) → F_MAIN → ACS712 IP+ → ACS712 IP− → MAIN_POSITIVE_DISTRIBUTION`

- Install F_MAIN close to the main buck output, before the ACS712 and downstream distribution wiring, so the sensor module and downstream harness are protected.
- The ACS712 primary conductor is in series with the positive bus. The buck negative goes to the planned main return/star point; it does not pass through the ACS712 primary current path.
- Every downstream branch positive is taken from MAIN_POSITIVE_DISTRIBUTION after the sensor. Thus the sensor sees the combined input current drawn by the Peltier stage, fans, pump converter, RGB converter and logic converter.
- The ACS712 signal-side VCC/OUT/GND header is separate from the primary current screw terminals. Power the sensor IC from the clean 5 V logic rail, connect signal GND to ESP32 common GND and condition OUT before GPIO1 ADC.
- The sensor's ±20 A figure and 100 mV/A typical sensitivity apply to the ACS712-20A IC variant at 5 V. They do NOT certify an unidentified breakout PCB, screw terminal, solder joint or wire for 20 A continuous current. Verify exact board construction and temperature rise at the intended bus current before using it as a permanent whole-bus conductor.
- The sensor gives total bus current, not per-branch current. It does not provide overcurrent shutdown, branch isolation or fuse protection.

### Main-bus branch allocation

`MAIN_POSITIVE_DISTRIBUTION` branches, each protected at its source:

| Branch | Protected power path | Design boundary |
|---|---|---|
| PWR-TEC | F_TEC → dedicated TEC current-controlled power stage with hardware enable/interlock → Peltier | Do not drive the Peltier directly from the 13 V bus through a generic D4184 switch. Exact TEC variant/current and driver remain unverified. Require independent over-temperature and verified-flow shutdown. |
| PWR-FAN | F_FAN → nominal 12 V fan supply → fan-specific switch/control → fans | With a 12 V main bus, no 13 V overvoltage is imposed. Confirm fan wire count: two-wire supply switching differs from 3-/4-wire brushless fan PWM/tach. Do not low-side PWM a dedicated 4-wire PWM fan supply. |
| PWR-PUMP | F_PUMP_IN → MP2315 9 V converter → F_PUMP_OUT → D4184 switch → pump pair | 9 V remains an owner-selected reduced-voltage candidate. Verify both pumps' startup/running current, minimum start voltage, module thermal capability and measured flow under final loop head. |
| PWR-RGB | F_RGB_IN → separate 5 V LED buck (+5V_LED) → F_RGB_OUT → WS2812B A/B power branches; 74AHCT125 VCC is also supplied from +5V_LED | Keep LED converter separate from ESP32 logic supply to reduce LED-current disturbance on the controller rail. Size for actual pixel count, brightness and power-injection layout. Fit local 100 nF buffer decoupling and strip bulk capacitors. |
| PWR-LOGIC | F_LOGIC_IN → separate 5 V logic buck (+5V_LOGIC) → ESP32 5V input (single-source mode) and ACS712 signal VCC | Do not power the ESP32 5V header from this external converter while USB VBUS is also powering the board unless validated power-ORing/isolation is fitted. Screens use the board 3V3 output only after exact display voltage/current verification. Keep +5V_LOGIC separate from +5V_LED; do not parallel converter outputs. |

If the owner keeps a 13 V main bus, the fan branch and Peltier input must not be treated as automatically 12 V-compatible. A protected 12 V conversion/control stage is required for the fan; the Peltier requires its own rated current-controlled stage. The 13 V rail must not be connected directly to either nominal 12 V load without matching manufacturer data.

### Required fuse and disconnect layers

- F_MAIN: DC-rated fuse and holder immediately at the main-buck positive output. It protects the main feed and sensor/distribution wiring, not the ACS712 measurement function.
- F_TEC, F_FAN, F_PUMP_IN, F_RGB_IN and F_LOGIC_IN: independent DC-rated branch fuses located close to the bus/distribution take-off.
- Add downstream output fusing where a step-down converter and its load-side wiring require separate protection (for example PWR-PUMP output and PWR-RGB output).
- Choose every fuse from the branch's measured/credible continuous current, startup/inrush behavior, converter limit, wire ampacity, connector rating and fault-interruption requirement. Do not select a 20 A fuse merely because the sensor is called 20 A. No numeric fuse value is approved yet.
- Use a suitably DC-rated master disconnect/isolation switch for the low-voltage power system. It is not a substitute for branch fuses or independent thermal/flow interlocks.
- Use a protected distribution block or busbar with adequate current/temperature ratings. Do not distribute the 10 A-class main bus through a solderless breadboard, small Dupont leads or ESP32 ground pins.

The final 5 V arrangement is split: +5V_LED powers the WS2812B chains and their 74AHCT125 buffer; +5V_LOGIC powers the ESP32 board and ACS712 VCC. Both share the planned common ground but their positive outputs are not tied together. This supersedes the earlier single +5V_STEPDOWN row above.

### ACS712-to-ESP32-S3 ADC conditioning candidate

The ACS712-20A IC requires a 5 V-class supply (datasheet operating range 4.5–5.5 V), has a nominal zero-current output near VCC/2 and 100 mV/A typical sensitivity. The raw signal can exceed the ESP32-S3 ADC input range and must not connect directly to GPIO1.

Candidate conditioning network, subject to confirmation that the actual breakout exposes a plain ACS712 OUT signal and does not already contain an amplifier/divider:

- ACS712 OUT → 10 kΩ, 1% series resistor → ADC_NODE.
- ADC_NODE → 9.1 kΩ, 1% resistor → common GND.
- ADC_NODE → 100 nF ceramic capacitor → common GND.
- ADC_NODE → ESP32-S3 GPIO1 / ADC1_CH0.
- ACS712 VCC → +5V_LOGIC; ACS712 signal GND → ESP32 common GND.
- Configure ADC1 attenuation from the measured/scaled range, use calibrated conversion and determine the zero-current offset after warm-up.

With a 10 kΩ / 9.1 kΩ divider, the ratio is about 0.476. A nominal 2.5 V zero-current output becomes about 1.19 V at GPIO1; a nominal 0.5–4.5 V sensor output becomes about 0.24–2.14 V. This scaling is an engineering candidate, not a verified breakout schematic or calibrated sensor result. At a 5.5 V sensor supply, the nominal half-supply zero level still scales to about 1.31 V.

The divider intentionally also considers Espressif's ESP32-S3 ADC startup constraint: external ADC GPIO voltage should be ≤1.4 V or ≥2.0 V for the first 5 ms after CHIP_PU reaches the specified threshold. With all power-load switches held OFF during boot and a zero-current ACS output near VCC/2, the proposed divider keeps GPIO1 below 1.4 V. Verify the actual output behavior during power sequencing; if it enters the forbidden interval, add a sensor-output power-enable/analog isolation stage that only connects after chip startup.

The ESP32-S3 schematic checklist recommends a 0.1 μF capacitor between the ADC pin and ground, recommends ADC1 and documents ADC accuracy/range limits. The capacitor shown above follows that filter recommendation. It does not replace calibration or input-range verification.

### Additional protection components and passive network

| Item | Proposed role | Status / sizing gate |
|---|---|---|
| DC-rated main fuse + holder | Protect main buck output feed and bus harness | REQUIRED; current value TBD from measured/credible load, source limit and conductor/connector ratings |
| DC-rated branch fuses + holders | Isolate faults in TEC, fan, pump, RGB and logic branches | REQUIRED; separate value per branch TBD |
| Main DC disconnect | Manual removal of energy from the assembly | RECOMMENDED; contact rating must match DC bus current/voltage and fault duty |
| TVS transient suppressor on main bus | Clamp load-switching transients | RECOMMENDED after choosing 12/13 V bus and verifying buck setpoint/overshoot; standoff/clamp values TBD |
| Reverse-polarity protection / keyed power connectors | Prevent incorrect external rail connection | RECOMMENDED; choose MOSFET/diode topology based on branch current and voltage drop |
| 10 kΩ + 9.1 kΩ divider, both 1% | Scale ACS712 output for ADC | CANDIDATE; confirm module OUT topology and startup waveform |
| 100 nF ADC capacitor | Low-pass/filter at GPIO1 ADC node | RECOMMENDED by Espressif ADC guidance |
| 74AHCT125 (two channels used) | Translate GPIO17/18 3.3 V DATA to 5 V WS2812B logic | RECOMMENDED unless exact strip version proves 3.3 V VIH compatibility |
| 330 Ω series resistor per WS2812B DATA line | Dampen data-line transients near each first pixel DIN | RECOMMENDED; Adafruit guidance is 300–500 Ω |
| 500–1000 μF bulk capacitor per LED supply entry | Buffer rapid WS2812B current changes | RECOMMENDED; choose voltage rating ≥ actual 5 V rail with margin and observe polarity |
| 100 nF local decoupling at buffer/sensor | Local supply noise bypass | RECOMMENDED; place close to IC/module supply pins |
| Motor transient clamp (flyback diode or TVS as appropriate) | Limit switching transients from pump/fan loads | REQUIRED DESIGN REVIEW; topology depends on brushed/brushless motor and internal electronics—do not add an arbitrary diode without the motor/module schematic |
| 10 kΩ default-OFF pull-down at each D4184 trigger | Keep switch inputs OFF during ESP32 reset/high-impedance startup | Fit only if the exact board has no suitable onboard pull-down and its trigger is active-high; inspect before duplicating |
| 330 Ω–1 kΩ series resistor on each D4184 trigger | Limit GPIO/input transient current | OPTIONAL after confirming input circuit/threshold; not a substitute for default-OFF hardware |

### Protection and operation invariants

- A sensor measurement is never a substitute for a fuse, current limiter, thermal cutoff, flow switch or physical disconnect.
- Peltier enable must default OFF at boot/reset/brownout and require validated temperature/sensor state and coolant flow. The hot side must have adequate heat rejection before any TEC enable.
- Every load branch must default OFF or de-energized during controller startup where appropriate. Any independent thermal cutoff and power-stage interlock must work without ESP32 firmware.
- Route high-current supply and return conductors separately from SPI, ADC and LED data wiring. Use a planned common low-voltage reference/star return; keep actuator current out of ESP32 GND traces.
- Keep the 5 V LED converter's pulsed current away from the 5 V logic converter output. Join their grounds at the planned reference point; do not connect the two converter outputs in parallel.
- The total source remains limited by the proposed 28 V × 5 A = 140 W input and conversion loss. Output current across all main-bus branches is a shared system budget, not 20 A merely because the ACS712 variant is ±20 A.
- Do not energize the assembly until exact module identities, fuse/wire/connectors, driver ratings, display supply current, ACS712 board current-path capability, sensor scaling, motor suppression and independent safety cutoffs are verified.

### References

- [Allegro ACS712 datasheet](https://www.allegromicro.com/-/media/files/datasheets/acs712-datasheet.pdf) — 20 A variant accuracy range, typical 100 mV/A sensitivity, 5 V supply, VCC/2 zero-current output and primary conductor.
- [Espressif ESP32-S3 schematic checklist — ADC](https://docs.espressif.com/projects/esp-hardware-design-guidelines/en/latest/esp32s3/schematic-checklist.html) — GPIO1 ADC1_CH0, 100 nF ADC filter, ADC1 recommendation and first-5-ms external-input constraint.
- [Adafruit NeoPixel best practices](https://learn.adafruit.com/adafruit-neopixel-uberguide/best-practices) — 500–1000 μF LED supply capacitor, 300–500 Ω series data resistor and 5 V logic level shifting.
- [Espressif ESP32-S3-DevKitC-1 v1.1 user guide](https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide_v1.1.html) — mutually exclusive USB / 5 V / 3.3 V board power options.
