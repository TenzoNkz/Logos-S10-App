# Power and Thermal Design — Engineering Constraints

## Status
The owner has selected CTRL-001 (ESP32-S3 DevKitC-1 N16R8) and TEC-001 (Peltier 12708 [12 V / 8 A]) for the intended DIY build. Their exact physical identities are not fully verified. The intended cooling target is now an owner-defined handphone using a WTC concept. No exact phone model, thermal workload, handset-contact plate/water block, coolant loop, PSU, Peltier driver/switch, fuse, wiring, connector, pump, heat exchanger, sensor, power topology, approved operating limit or numerical temperature target has been selected. The Peltier's stated 12 V / 8 A remains OWNER-REPORTED and must not be used for electrical sizing until its exact variant and manufacturer datasheet are matched.

## Handset cooling load and external interface

The owner-defined cooled object is a handphone. Its actual heat load and thermal limits depend on the exact phone model and operating workload; they are not inferred from the WTC label. Before sizing, establish the device model, case/accessory state, workload duration, ambient temperature/humidity, contact area, thermal interface and a safe measurable phone-temperature acceptance method.

The WTC concept is external cooling. A phone-contact cold plate/water block and sealed coolant loop are candidates for investigation only. Contact resistance, clamping pressure, surface flatness, case material and sensor placement can dominate the measured result. Coolant must not be allowed to contact the phone. Any cold surface below ambient dew point creates a condensation hazard; the operating envelope and mitigation must be established before choosing a setpoint.

## Peltier heat balance
The hot side must reject the heat pumped from the cold side plus the electrical input power dissipated by the module and associated losses.

Determine:
- Required cooling load and transient peak.
- Peltier electrical input at the operating point.
- Hot-side heat-rejection load.
- Heat-sink/radiator thermal resistance and airflow or coolant conditions.
- Thermal-interface material, contact area and clamping pressure.
- Cold-side insulation and condensation management.
- Sensor locations and thermal lag.

A module's maximum delta-T or maximum-current marketing figure is not a system-level cooling-capacity guarantee.

## Electrical power path
Document the complete path from source to each load:
1. Source and operating envelope.
2. Input connector, cable and polarity protection.
3. Fuse/current protection and branch distribution.
4. DC conversion if required.
5. Peltier switching stage and gate drive.
6. Pump and fan driver branches.
7. Logic regulator and controller supply.
8. Return-current paths, common reference and any isolation boundary.

For every stage, record continuous rating, transient rating, temperature derating, protection behavior and measurement evidence. Marketplace current ratings are not proof of continuous capability.

## Required calculations
For each branch:
- Pout = Vout × Iout.
- Pin ≈ Pout / efficiency, with efficiency assumption stated.
- Input current ≈ total input power / source voltage.
- Check conductor, connector, PCB copper, fuse, MOSFET, inductor and thermal margins against exact datasheets and use conditions.

Check ripple, switching losses, transient response, thermal dissipation, wiring drop and fault current. Do not choose PWM frequency or switching topology before the load and driver constraints are known.

## Owner-proposed USB-C EPR input and 12 V bus — NOT APPROVED

The owner proposes this input path:

`140 W USB-C charger (target 28 V / 5 A) → EPR-capable Type-C cable → PD EPR decoy/sink → 28 V DC → 300 W / 20 A CC/CV buck → 12 V bus`.

This is OWNER-PROPOSED only. Exact charger model, decoy/trigger SKU and EPR controller, cable identity, and buck board model are not yet known. The label “140 W” alone does not establish the 28 V / 5 A profile. USB PD 28 V / 5 A belongs to EPR and requires the correct EPR source/sink negotiation and EPR-capable cable.

### Source-limited current estimate

Using the owner's stated maximum input point:

- (P_{in}=28\,V\times5\,A=140\,W).
- At 86% efficiency, (P_{out}=120.4\,W), so (I_{out}=120.4\,W/12\,V=10.03\,A).
- At 95% efficiency, (P_{out}=133\,W), so (I_{out}=133\,W/12\,V=11.08\,A).

The 86% value is nominal efficiency in a reference sheet for a similar converter family; the 95% value is a seller's “up to” claim for the pictured module class. Exact-module efficiency and thermal behavior are NOT VERIFIED. A prudent preliminary budget is therefore about 10 A at 12 V, with 11.1 A only as an optimistic calculated ceiling under the stated assumptions. This is not a bench-verified continuous rating.

The converter class may be advertised as 15 A recommended / 20 A maximum / 300 W. That does not mean the proposed supply can provide those values: 15 A at 12 V is 180 W and 20 A at 12 V is 240 W, both above the 140 W source before conversion losses.

### Electrical and interface limits

- CV controls the 12 V voltage target; CC sets an output-current limit. It does not force an 8 A or 10 A load to draw that current.
- Similar module-family documentation describes the converter as non-isolated and states that a 3 V minimum input/output differential is needed. The proposed 28 V to 12 V conversion provides 16 V difference, but exact-board specifications remain pending. Treat the output return as potentially common with the input return.
- A similar reference sheet states that reverse-polarity protection is absent. Do not assume the owner's board has reverse-polarity, over-voltage or safe continuous short-circuit protection until verified.
- Cable, decoy contacts, screw terminals, PCB copper, input/output conductors and fuses must be sized from exact continuous and temperature-derated ratings.
- Total 12 V load current must include the Peltier, pump, fans and any other rail loads. Do not allocate the full calculated 10 A to the Peltier alone.
- The Peltier's owner-reported 12 V / 8 A label is not yet confirmed against the exact module datasheet. If it did draw 8 A at 12 V, that would consume 96 W and leave only about 24–37 W of calculated converter output for all other loads before further margin; this scenario is not a verified operating point.

References: [TI USB Type-C / USB PD EPR guide](https://www.ti.com/lit/eb/slyy228/slyy228.pdf); [pictured module class listing](https://store.easyware.id/produk/modul-step-down-dc-dc-300w-20a-buck-converter/); [similar converter reference sheet](https://www.mpja.com/download/36625ps.pdf).

## Thermal and fluid constraints
- Size hot-side heat rejection for the combined heat load, not just the cooled object.
- Validate flow rate, pressure drop, pump capability and heat-exchanger performance from actual curves.
- Consider startup, blocked flow, air pockets, leakage and loss of prime.
- Consider fan stall, radiator obstruction, dust and degraded airflow.
- Assess dew point and condensation at cold surfaces, tubing, fittings and nearby electronics.
- Define shutdown/recovery behavior for loss of flow and over-temperature.

## Design approval gate
No actuator driver or supply selection is approved until exact load part numbers, operating points, worst-case thermal conditions and independent protection are documented.

## Owner-supplied component list — electrical and instrumentation constraints

The owner lists one Peltier 12708 [12 V / 8 A], two 12 V fans (current unknown), three MP2315 buck modules, one ACS712 “20A” current sensor, three D4184 dual-MOSFET switch modules, one 2.8-inch SPI touchscreen (owner-reported ST7789), one 1.8-inch SPI TFT (owner-reported ST7735), and RGB LEDs with quantity/type TBD. This is a planned BOM record; purchase state and exact board SKUs were not stated.

### MP2315 auxiliary buck modules

- The MP2315 IC datasheet specifies 4.5–24 V input, 0.8–22.8 V adjustable output and up to 3 A continuous chip output. It includes overcurrent and thermal-shutdown protections.
- The proposed USB-C EPR decoy output is 28 V. Do not feed 28 V into any MP2315 module: it is above the IC's 24 V maximum input.
- A 12 V input from the proposed main buck is inside the MP2315 IC input range. This does not certify the module board's thermal capability or continuous 3 A performance; PCB copper, inductor, capacitors, layout and airflow determine module derating.
- Do not parallel the three modules or sum their chip headline current ratings as a single 9 A rail without an intentionally designed current-sharing scheme.
- MPS currently marks MP2315 “not recommended for new designs” while saying production continues for existing customers. Confirm authenticity, availability and exact IC marking before procurement.

### ACS712 20 A sensor and ESP32-S3 interface

- The ACS712 20 A IC variant is a bidirectional ±20 A Hall sensor; the nominal sensitivity is 100 mV/A with a 5 V supply.
- The output is an analog signal around half the sensor supply at zero current. Under the nominal 5 V / 100 mV/A assumption, positive current can push the output above 3.3 V; near the +20 A end, the idealized output approaches 4.5 V.
- Espressif specifies digital input HIGH up to VDD + 0.3 V; at a nominal 3.3 V GPIO supply this is 3.6 V. This is not the ADC's full-scale measurement range. Do not connect a 5 V-powered ACS712 output directly to the MCU; design and validate signal conditioning for the full current range. [ESP32-S3 datasheet](https://documentation.espressif.com/esp32_s3_datasheet_en.pdf).
- An appropriately designed signal-conditioning stage (attenuation/level shift or buffer as the final measured range requires), common-reference review, offset calibration and polarity/direction validation are required before a sensor interface or GPIO is approved.
- A 20 A sensor range does not establish the screw terminal or PCB current rating of the generic sensor module. Verify the exact module, copper path, terminals and conductor before assigning it to a power branch.

### D4184 MOSFET modules

The supplied photo shows a blue board with two devices marked “D4184” and a GND/TRIG/PWM label area. This supports a visual family-level identification only. AOD4184A is a possible device family reference, not a verified match to the fitted parts. A MOSFET datasheet current figure is conditional on gate voltage, case temperature, PCB/copper, heatsinking and safe operating area; it is not the complete module rating. Verify the exact device suffix, board schematic, trigger threshold at 3.3 V, maximum gate input, continuous current, PWM constraints and thermal behavior before assigning these three modules to any load.

### Fan and display load unknowns

Two 12 V fans are in the planned BOM, but their running and startup currents, airflow and static-pressure curves are unknown. The 2.8-inch TFT photo shows 240 × 320 marking, microSD socket and T_* touch signal labels; its ST7789 controller is owner-reported and the touch-controller IC is not verified. The 1.8-inch display photo shows 128 × 160 marking; ST7735 is owner-reported. Logic voltage, backlight current and exact header pinout remain unverified for both modules. RGB LED count, type, forward current and driver are still unspecified.

The total 12 V load must include the Peltier, both fans, all MP2315 input power, display/backlight/SD, RGB LEDs and any pump or other loads. If the Peltier draws 8 A at 12 V, its 96 W conditional load would leave only about 2.0–3.1 A of the previous calculated 10.0–11.1 A bus-current estimate for all remaining loads before margin. This is not a closed or approved budget.

## Owner-proposed 13 V / 9 V / 5 V power and PWM allocation — 2026-11-30

The owner has now proposed changing the main CC/CV buck from the previous 12 V setpoint to 13 V, then using three MP2315 modules:

1. Main buck 13 V → MP2315 #1 at 9 V → one D4184 MOSFET module → two 9 V pumps.
2. Main buck 13 V → MP2315 #2 at 5 V → RGB LED lighting.
3. Main buck 13 V → MP2315 #3 at 5 V → ESP32-S3 and two TFT modules.
4. Main buck 13 V → one D4184 MOSFET module → Peltier 12708.
5. Main buck 13 V → one D4184 MOSFET module → two nominal 12 V fans.

Evidence class: OWNER-PROPOSED allocation only. Exact part identities, wiring, pump topology, MOSFET board current/gate ratings, current setpoints and safety protections remain unverified. This is not an approved schematic or energizing instruction.

### Recalculated main-rail power budget

The stated source is 28 V × 5 A = 140 W. Using the earlier illustrative 86–95% main-buck efficiency assumptions gives 120.4–133 W output. At 13 V, the theoretical total rail-current range becomes approximately 9.26–10.23 A for the Peltier, fans, all three auxiliary MP2315 input loads, pumps, displays and RGB combined. This estimate is not bench-verified and the exact main buck is unidentified.

A purely resistive illustration based on the owner's “12 V / 8 A” Peltier label gives R ≈ 1.5 Ω; at 13 V that simple model would yield approximately 8.67 A and 112.7 W. It would leave only 7.7–20.3 W for every remaining load and conversion loss. A TEC is not a fixed resistor across all operating conditions: its electrical impedance and cooling performance vary with module temperature and thermal load. This simple model is only a warning about the tight budget, not a predicted current or valid design point.

### 13 V is not automatically safe

The proposed 13 V rail is 8.3% above the owner's stated 12 V nominal value for both the Peltier and the fans. The fact that the difference is “only 1 V” does not establish that either device is rated for it. Do not apply 13 V to TEC-001 or FAN-001 until the exact manufacturer datasheet explicitly permits the intended operating point and continuous thermal conditions.

For a TEC, higher applied voltage/current does not guarantee greater useful cooling. Joule heating increases hot-side heat rejection and the optimum current depends on the module's thermal operating point. Texas Instruments' TEC study notes that module impedance varies with temperature and compares constant-current drive with PWM-current drive; a generic MOSFET switch board is not equivalent to a designed current-regulated TEC stage. Prefer a properly current-controlled design with measured current and controlled ripple. Any PWM method must define peak current, switching frequency, ripple, thermal feedback and protection from the exact TEC/controller data.

### Fan speed control

The two fans are described only as 12 V DC; connector type and exact models remain unknown.

- A typical 4-wire PWM fan keeps its rated supply voltage and accepts a separate PWM control signal. Noctua's microcontroller guide, for example, specifies a 25 kHz target (21–28 kHz supported) and explicitly warns against PWM on the supply line for its fans. This is a model-family example, not a universal pin/frequency specification for the owner's fans.
- A 3-wire fan generally exposes supply, ground and tachometer; speed control is typically by supply-voltage regulation if the model permits it.
- A 2-wire fan may support supply-line PWM only when its manufacturer specifies it.

Therefore, do not treat the D4184 board's PWM label as proof that either 12 V fan can be driven by chopping its supply. Confirm pin count, manufacturer control method, voltage tolerance, startup current and tachometer interface first.

### Pump rail and MP2315 capacity

The owner now proposes two 9 V pumps on a single MP2315 module set to 9 V. The MP2315 IC is rated for up to 3 A continuous output, with 4.5–24 V input. The proposed 13 V input is within the IC input range, but the two pumps' combined running current and startup surge must fit both the IC and the actual small module's thermal/inductor/PCB limits. The module board may be derated below 3 A.

The exact pump technology is unknown. A brushless pump may contain internal commutation electronics; supply-line PWM cannot be presumed compatible. Use the pump's designated speed-control input if provided, otherwise keep its specified rated supply and use simple ON/OFF control where permitted. Switching inductive/motor loads also requires appropriate transient-current paths and protection based on the actual pump and driver topology.

The pumps' hydraulic arrangement remains undefined: series, parallel, or separate loops. Their flow/head curves, combined flow at system pressure drop, priming, dry-run limits and independent flow-fault response are required before either pump can be assigned a safety role.

### 5 V logic, display and RGB rails

The owner proposes one MP2315 module for 5 V RGB and one for the ESP32-S3 plus both TFT modules. Confirm that each specific board has a documented 5 V power-input pin. A 5 V module power input does not imply that SPI, touch, SD or other signal pins tolerate 5 V; the controller and display signal domains must be treated as 3.3 V unless exact level-shifting documentation proves otherwise. Sum ESP32, display backlight, touch, SD-card and startup currents against the real MP2315 module's derated output rating. Identify RGB technology before selecting a driver: addressable RGB, common-anode and common-cathode LEDs have different supply/data/current requirements.

### MOSFET control semantics

A MOSFET used as a low-side or high-side switch can enable/disable a load, and a suitable switching stage can implement PWM when the load permits it. PWM duty cycle changes average applied power; it does not inherently regulate current. A desired current setting requires current sensing and a closed-loop current-control stage (or a suitable dedicated driver), not merely a potentiometer or PWM label on a switch module.

The three pictured D4184 modules have no verified schematic, continuous current, thermal/terminal rating, gate-driver design or guaranteed 3.3 V trigger/PWM compatibility. Proposed use—one for the pump pair, one for the TEC and one for the two fans—remains unapproved. Do not assign a MOSFET to a TEC as its current regulator or to fans/pumps for supply PWM until the exact load and board documentation are available.

### Design disposition

- Recommended nominal main rail remains 12 V, matching the stated nominal TEC/fan values, until exact datasheets justify any higher voltage.
- Keep 9 V and 5 V auxiliary rails as owner-proposed requirements only; verify MP2315 board capability and every downstream load.
- Do not use 13 V as a blanket “overclock” rail for the TEC and 12 V fans.
- Do not claim adjustable current from a generic MOSFET PWM module.
- The 12 V load budget and 13 V proposal remain OPEN / NOT APPROVED. No branch fuse, wire gauge, connector, current limit, PWM frequency, GPIO, hydraulic topology, or safe operating threshold is selected.

### Manufacturer and application references used for the latest rail/PWM review

- [MPS MP2315 datasheet](https://www.monolithicpower.com/en/documentview/productdocument/index/version/2/document_type/Datasheet/lang/EN/sku/MP2315): 4.5–24 V input, 0.8–22.8 V adjustable output and 3 A continuous chip capability; the exact module board remains unverified.
- [Texas Instruments — Driving a Peltier Element (TEC): Efficiency and Aging](https://www.ti.com/lit/an/slua979a/slua979a.pdf): compares constant-current and PWM-current drive; discusses why TEC impedance variation with temperature matters.
- [Ferrotec — FTC1200 TEC Controller Manual](https://thermal.ferrotec.com/wp-content/uploads/sites/4/FTC1200-00-TEC-Controller-Manual-2021XXMAN-Rev-C-Dec-2023-min.pdf): describes TEC supply requirements and current/duty-cycle control under thermal feedback.
- [Thermonamic TEC1-12708 datasheet](https://www.thermonamic.com/TEC1-12708-English%2020220521.pdf) and [HB TEC1-12708 datasheet](https://www.hebeiltd.com.cn/peltier.datasheet/TEC1-12708.pdf): comparison references only; neither is matched to the owner's exact Peltier.
- [Noctua — Microcontroller guide to PWM setup and RPM monitoring](https://www.noctua.at/en/support/faqs/microcontroller-guide-pwm-setup-and-rpm-monitoring): brand-specific example of 4-wire PWM fan control; its 25 kHz target and warning not to PWM the supply line must not be generalized to the owner's unidentified fans.
- [Texas Instruments — Inductive loads and motor-driver switching](https://www.ti.com/document-viewer/lit/html/SSZTDF0/GUID-BA9D350B-9FDB-4FF7-BC2E-1517F8673F5E): describes current continuity and switching transients in inductive motor loads.

## Owner clarification — 12 V nominal pumps, 9 V preferred operating candidate, parallel loop

The owner clarifies that both pumps are originally specified as 12 V units and run too fast at nominal voltage. The owner prefers 9 V using MP2315 #1 and defines the hydraulic connection as parallel.

### Low-voltage operating observation

The owner further reports that the pumps remain running and still feel fast even at 5 V. Evidence class: OWNER-REPORTED qualitative operating observation on the intended physical pumps; the owner considers 9 V safe and suitable. The 5 V observation makes 9 V a plausible and more conservative speed-reduction candidate than the initial assumption that 9 V may be below startup voltage.

The observation has no accompanying record of whether each pump was tested separately or both together, pump-terminal voltage under load, supply current limit, priming, hydraulic head, current, measured flow, duration, temperature, or restart after a stop. It therefore supports that the pumps can rotate at low voltage under the owner's observed conditions, but it does not quantify flow or prove adequate circulation through the completed waterblock/radiator loop. Keep the pump's nominal rating recorded as 12 V; do not relabel the units as 5 V or 9 V pumps. 9 V remains the owner's preferred candidate supply for the final loop.

### Hydraulic parallel operation

For two pumps connected hydraulically in parallel:
- Each pump branch sees the common differential head; branch flow rates add at the same head to form the composite pump curve.
- The actual operating flow is set by the intersection of this composite curve with the complete loop system curve. Total flow is not automatically twice the single-pump flow.
- Pumps with similar performance curves and shutoff heads are generally easier to operate in parallel; mismatched pumps need their curves combined carefully.
- Assess a non-return/check valve in each pump discharge to prevent reverse flow through a stopped pump. Check cracking pressure and pressure drop because these can materially reduce flow in a small loop.
- Define common suction and discharge manifolds, air removal/priming, individual service isolation, and a way to detect one branch failing or becoming blocked. Do not assume one running pump guarantees adequate flow through all cooling components.

Sources: [Grundfos Pump Handbook — pumps in series and parallel](https://f.hubspotusercontent00.net/hubfs/4260356/WEB%20PUMP%20HANDBOOKS/Grundfos/engineering-manual-pump-handbook-2016-master-en.pdf); [ASHRAE Handbook — centrifugal pumps, parallel pump curves and discharge check valves](https://handbook.ashrae.org/Handbooks/S24/IP/s24_ch44/s24_ch44_ip.aspx); [KSB — parallel operation](https://www.ksb.com/en-global/centrifugal-pump-lexicon/p).

### Electrical disposition

- Treat 9 V as the owner's preferred reduced operating candidate, supported by the owner's qualitative observation at 5 V; do not treat it as a manufacturer-verified rating or a measured final-loop performance result.
- The two pumps' combined running and startup current at 9 V must fit the exact MP2315 module's thermal-derated capability. The MP2315 IC's 3 A chip rating is not a guarantee that the small board can deliver 3 A continuously.
- Record current and flow for both pumps operating simultaneously at 9 V under the final loop restriction. Confirm reliable restart after power cycling and priming.
- The D4184 board remains a proposed switch, not a verified speed controller, soft starter, current regulator, or flow controller. Do not add arbitrary supply PWM until the pump's internal driver and allowed control method are known.
- Retain independent proof of coolant flow and automatic Peltier shutdown on loss of flow.

## LOGOS S10 ULTRA UI control boundary — 2026-11-30

Owner requests a fixed approved Peltier supply rail with a 0–100% UI output command in 10-point increments and a master ON/OFF control. The percentage is a Peltier power-stage command, not motor speed or a guaranteed linear heat-pumping percentage. The actual driver must implement safe current/thermal behavior; generic D4184 MOSFET switch boards are not approved as TEC current regulators. Keep 13 V NOT APPROVED for the nominal 12 V TEC/fans.

Owner also requests 10-point pump and fan speed commands with mandatory ON state and no individual OFF command whenever Peltier is active. The physical control method depends on the exact pump/fan electronics and is not determined by the UI. Minimum safe flow and airflow, output floor, interlock implementation, and post-run cooldown sequence remain OPEN.

Adaptive mode's target is intended to represent battery temperature. Do not treat sample target values as permissible battery temperatures. The sensor source/position, accuracy, handset and cell limits, approved setpoint envelope, control law, hysteresis, ramp rate, dew-point guard and invalid/stale sensor behavior must be defined before enabling closed-loop operation. Condensation protection and independent thermal/flow shutdown remain higher priority than the user's setpoint.

The 1.8-inch display is owner-defined as read-only telemetry for watts, Peltier output, pump speed, fan speed and RGB state. The watt value must come from a specified, calibrated voltage/current sensing path and must not be inferred from a UI percentage or sample formula.

These are interface requirements, not component approvals, GPIO assignments, PWM frequency, current limit, thermal setpoint or implementation authorization.
