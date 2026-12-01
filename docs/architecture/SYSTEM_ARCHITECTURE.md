# System Architecture — Initial Decomposition

## Current status
Conceptual only. No electrical schematic, GPIO map, fluid-loop topology, handset-contact interface, firmware task model or enclosure layout is approved. Owner-defined cooling target: a handphone, using a WTC (Water Cooling) concept; exact phone and operating profile are not yet known.

## Logical subsystems
1. **Input power and protection** — source interface, fuse/current protection, reverse-polarity and transient strategy, branch distribution.
2. **Logic power** — regulated supply for the controller and low-power sensors/interfaces.
3. **Controller** — exact ESP32-S3 board/module variant, firmware runtime and diagnostics.
4. **Thermal sensing** — cold-side, hot-side, coolant and ambient measurements as required.
5. **Coolant circulation** — pump, reservoir, tubing, heat exchanger and flow proof if required.
6. **Hot-side heat rejection** — heat sink, radiator and airflow sized for transferred thermal load plus Peltier electrical input.
7. **Peltier power stage** — externally powered, appropriately rated switching and protection; implementation unselected.
8. **User interaction and telemetry** — display, buttons, connectivity or companion application only if requirements justify them.

## Conceptual flow
Input power is divided into protected load branches and a regulated logic domain. The controller observes sensors and interlock inputs, then commands external driver stages. The fluid loop transports heat to the selected heat exchanger. The Peltier module couples the cooled load to a hot-side heat-rejection assembly.

This is a functional decomposition, not an electrical wiring diagram.

## Owner-proposed input power path and load branches — provisional, not approved

The owner proposes this source chain:

`USB-C charger (140 W; target 28 V / 5 A) → EPR-capable USB-C cable → PD EPR decoy/sink → 28 V DC output → CC/CV buck converter (300 W / 20 A class) → 13 V main bus`.

The latest 13 V target supersedes the earlier owner-proposed 12 V target as the current proposal. Evidence class: OWNER-PROPOSED; it is not an approved electrical design. Exact charger, decoy/PD controller, cable and main buck identities remain unknown. USB PD 28 V / 5 A requires EPR-mode support and negotiation by the source and sink, plus an EPR-capable cable.

Using the previously documented illustrative 86–95% main-buck efficiency assumptions, 140 W input gives 120.4–133 W output. At 13 V this is approximately 9.26–10.23 A total for all downstream branches combined; it is not a measured or guaranteed continuous rating.

### Latest owner-proposed downstream allocation

- Main 13 V rail → direct Peltier branch via one D4184 module.
- Main 13 V rail → two nominal 12 V fans via one D4184 module.
- Main 13 V rail → MP2315 #1 at 9 V → two 9 V pumps via one D4184 module.
- Main 13 V rail → MP2315 #2 at 5 V → RGB LEDs.
- Main 13 V rail → MP2315 #3 at 5 V → ESP32-S3 and two TFT displays.

This is a functional owner proposal, not a wiring diagram. The 13 V main rail is 8.3% above the stated 12 V nominal values of the Peltier and fans; neither is approved for 13 V without exact datasheet support. The recommended nominal main rail remains 12 V until that evidence exists.

The proposed 9 V pump rail must support both pumps' combined running and startup current within the exact MP2315 module's derated capacity. The MP2315 IC is specified for 4.5–24 V input and up to 3 A continuous output; 13 V input is within the IC range, but this does not verify the small board's continuous thermal performance. Do not feed any MP2315 from the 28 V EPR decoy.

The two 5 V branches remain provisional. Confirm each ESP/display board's supported 5 V power input; do not infer that its SPI/touch/SD signal pins tolerate 5 V. RGB type and current requirements also remain TBD.

### Switching and speed/current control boundary

The owner proposes one D4184 MOSFET board for the pump pair, one for the Peltier and one for the two fans. The pictured boards' exact schematic, fitted MOSFET suffix, gate-driver behavior, 3.3 V trigger compatibility, thermal/current rating and PWM limits are unknown.

A MOSFET power switch can turn a load on/off. PWM changes average power only when the load and driver are designed for it; it is not, by itself, closed-loop current regulation. TEC current control needs an appropriately designed current-controlled power stage and thermal feedback. Fan speed control depends on whether the fan is 2-, 3- or 4-wire and on the exact manufacturer's control specification. Pump power-line PWM also depends on pump topology and manufacturer's instructions.

The two pumps' hydraulic arrangement—series, parallel or separate loops—has not been selected. Flow/head capability, reservoir, radiator, waterblock, tubing, flow proof and loss-of-flow response remain unapproved. Do not energize the Peltier without verified coolant flow, hot-side heat rejection, thermal sensing and independent protection.

The buck remains potentially non-isolated until the exact board is verified. Protection, branch fusing, reverse-polarity strategy, cable/connector ratings, return path and current allocations remain undefined.

## Handset WTC concept — provisional heat path

The owner has defined the target object as a handphone and the cooling method as WTC (Water Cooling). A candidate external heat path for evaluation is:

`phone exterior / case interface → external cold plate or water block → circulating coolant → cold-side heat exchanger coupled to the Peltier stage → hot-side heat-rejection assembly`.

This is a conceptual hypothesis, not an approved topology or a claim about internal phone temperatures. The exact phone model, case/accessory state, contact area, clamping method, thermal interface material, liquid-loop arrangement, reservoir/pump, coolant, cold-side operating point and heat exchanger remain TBD. Coolant must remain contained in an engineered sealed circuit and must not contact the phone. No surface-temperature target is set; condensation, leakage, enclosure ingress and phone-manufacturer thermal limits must be assessed before design approval.


## Interface contracts to define
- Supply voltage/current range and branch protection.
- Common-reference, isolation and grounding architecture.
- Sensor type, interface, calibration and fault detection.
- Pump/fan command and feedback interfaces.
- Peltier driver topology, gate-drive compatibility and current handling.
- Safe state after reset, watchdog, brownout or communications loss.
- Telemetry schema and user-facing fault semantics.

## Architecture decision gates
1. Identify exact controller board/module.
2. Identify cooling target and heat load.
3. Identify Peltier module and source.
4. Calculate thermal and electrical budgets.
5. Select sensors, pump, fan, heat exchanger and driver components.
6. Approve interlocks and system block diagram.
7. Select firmware framework and module boundaries.

No GPIO assignment may precede controller pin/strap/memory review and interface ownership.

## Owner clarification — dual 12 V nominal pumps, 9 V preferred candidate, hydraulic parallel — provisional

The owner reports both coolant pumps are nominal 12 V units, too fast at 12 V, and still running/fast even at 5 V. The owner prefers 9 V from MP2315 #1 to reduce speed and defines the hydraulic connection as parallel.

Evidence: OWNER-REPORTED nominal voltage 12 V; OWNER-REPORTED qualitative low-voltage observation at 5 V (test conditions, current, flow, head and duration not recorded); OWNER-PROPOSED / OWNER-PREFERRED 9 V operating rail; OWNER-DEFINED hydraulic parallel connection. This observation makes 9 V a plausible candidate for these pumps, not a verified final-loop operating point or new rated voltage. Do not relabel them as 5 V or 9 V pumps.

Hydraulic parallel means two pump branches share suction and discharge manifolds. Their flows add at a common head according to the combined pump curve and system curve; total flow is not automatically twice one pump's flow. Evaluate a non-return valve in each discharge branch to prevent backflow through a stopped pump, including valve cracking pressure and pressure loss. Verify both pumps start and operate simultaneously at 9 V under the actual loop restriction, and measure current and total/branch flow before relying on them for Peltier circulation. A 5 V observation without loop-head/flow measurement does not establish adequate cooling flow.

This remains a concept note, not a plumbing diagram. Branch balancing, fittings, check valves, service isolation, reservoir inlet/outlet, radiator/waterblock order, tubing diameter, air bleed and flow-sensor location remain TBD. Keep independent flow proof and automatic Peltier shutdown on loss of coolant flow.

## Owner request — both TFT displays on one ESP32-S3 — preliminary interface plan

The owner wants both screens wired directly to the same ESP32-S3 DevKitC-1 N16R8. DISP-001 is a 2.8-inch SPI TFT (owner-reported ST7789) with visible T_* touch signals and an SD socket. DISP-002 is a 1.8-inch SPI TFT (owner-reported ST7735) with SD markings. Exact breakout headers, touch IC and physical board revision are still unverified.

The two display controllers can share one GP-SPI bus: SCLK/MOSI/MISO are shared, and each active TFT/touch peripheral has its own CS. MicroSD is not used and has no allocated CS. Use each screen's own driver initialization and per-device SPI settings. D/C can potentially be shared if only one TFT CS is active; reset can be shared if both reset inputs are compatible. Backlights may be shared only if identical brightness behavior is acceptable and the module circuitry permits it. The owner confirms neither microSD socket will be used; do not allocate SD CS or data GPIOs. The SD pads/socket remain physically present but unconnected. The touchscreen uses its own touch CS and optional IRQ input, while its SPI data/clock can share the bus.

The earlier 13–15 GPIO estimate included both microSD sockets. The owner now confirms no microSD will be used. With both TFTs and the 2.8-inch touch controller active, the revised shared-bus estimate is approximately 10–13 GPIOs; fully separate SPI buses for the two screens are expected to require approximately 14–15 GPIOs, depending on the 2.8-inch board's exact header, touch signals and backlight/reset implementation. The ESP32-S3 family has enough potential GPIO for this, but the total project budget must also include MOSFET enables/PWM, ACS712 ADC after safe signal conditioning, temperature/flow sensors, fan tach/PWM, RGB and buttons. A final count and allocation remain OPEN.

A conservative pool of approximately 19 GPIO candidates exists if strapping, Octal-memory, native USB, UART0, onboard RGB and JTAG pins are all reserved on the currently assumed board family. The physical revision and exact module suffix must be inspected before a final pin map. See [PINOUT_REGISTER](../../hardware/pinout/PINOUT_REGISTER.md) for the detailed exclusion list and shared-bus estimate.

The shared SPI bus must be serialized through one owner/driver or a bus mutex when used by multiple tasks. If a module has CS tied permanently active, lacks a separate CS, has incompatible logic levels or drives MISO while deselected, it cannot safely share this bus without changing module topology.

No GPIO mapping or firmware display-driver implementation is approved by this discussion record.

## Owner clarification — no microSD and optional independent TFT buses — 2026-11-30

Owner confirms microSD will not be used. The 1.8-inch TFT photos show main header LED, SCK, SDA, A0, RESET, CS, GND and VCC; separate SD pads are intentionally unused. SDA is the SPI data/MOSI input, and A0 is the D/C signal. This gives six signal/control lines if the 1.8-inch display has an entirely dedicated bus and independently controlled backlight; it has no MISO line on the visible main header. Its VCC range and signal voltage compatibility remain unverified.

Two architecture options remain open:
1. Shared SPI host: both TFTs share SCLK/MOSI (and touch MISO where needed), with separate CS per TFT and touch. D/C/RESET can be shared only if compatible; backlight may be shared or separate. Revised estimate with 2.8-inch touch active and no SD: approximately 10–13 GPIO.
2. Separate SPI hosts: put the 1.8-inch TFT on one independent bus and the 2.8-inch TFT/touch on another. ESP32-S3 has independent GP-SPI hosts SPI2 and SPI3; SPI0/SPI1 are tied to internal flash access. Approximate GPIO budget is 14–15, pending the actual 2.8-inch header. Driver/framework support must be checked once the firmware platform is selected.

The owner has not selected either bus topology. Recommendation for the current design phase: preserve the option for two buses, but prefer one shared bus unless a measured electrical or software integration issue justifies spending additional GPIO. The 2.8-inch screen is still in transit; no final pin assignment is approved.

## Owner UI direction — LOGOS S10 ULTRA — 2026-11-30

The owner requests an English-only embedded UI branded “LOGOS S10 ULTRA” with “DEVELOPED BY HORIZON” immediately below, dark Liquid Glass styling using gray/charcoal/black surfaces with restrained gold accents, and fluid animation. The owner-approved Flutter Android simulator is the first interactive design/reference prototype; it remains local-only and is not deployed to the TFTs. ESP32-S3 Firmware will later implement the two display roles independently. The visual hierarchy has two independent display roles:

- **2.8-inch touchscreen — Primary Control:** system overview; Peltier master ON/OFF and output command in 10% steps; pump and fan speed commands in 10% steps with forced ON/no independent OFF whenever the Peltier is active; Manual/Adaptive mode; battery-temperature target; RGB control.
- **1.8-inch TFT — Read-only Telemetry:** watts, Peltier output, pump speed, fan speed and RGB state. It has no control inputs.

The requested Peltier “speed” is represented in the UI as **Peltier Output** (0–100% in 10-point increments) because a thermoelectric module has no RPM/speed. The owner wants its supply voltage fixed at the approved rail; output modulation is a command to a future verified TEC power stage, not an endorsement of a generic MOSFET module as a current regulator. The 13 V main rail remains NOT APPROVED for the nominal 12 V TEC/fans.

Pump and fan speed values may be adjusted while Peltier is active, but there shall be no independent OFF control in that active state. Their actual control interfaces, minimum safe commands and post-run cooldown behavior remain unresolved. Preserve the mandatory flow/hot-side interlocks and fault-safe behavior.

Adaptive mode is intended to target handset battery temperature. The sample UI may use simulated temperature and a demonstration response only. The battery-temperature sensing method, sensor position, calibration, approved target range, control algorithm, hysteresis/rate limit, dew-point protection and behavior on stale/invalid sensing remain OPEN. Do not deploy a closed-loop battery target from sample values.

The telemetry watts figure must ultimately be sourced from a defined, calibrated voltage/current measurement path; the 1.8-inch display must not present a simulated estimate as measured power. RGB controls are included in the visual concept; color presets/brightness/effects are illustrative until exact LED type and driver are selected.

The embedded two-TFT interface remains the Firmware-owned implementation. The Flutter Android App is a separate local-only simulator/reference for the same intended interaction model, with no hardware connection or actuator control. App source, App-owned tests and generated Android runner belong to CODE_WORK_PACKAGE / Eksekusi Code Full!. After successful exact-SHA source closeout, BUILD_APP_TASK / Eksekusi Build App! owns formatter/analyzer/test re-check, Android debug APK build/QC, artifact evidence and only explicitly allowlisted App-only repair. See SYS-012 through SYS-018 in docs/requirements/SYSTEM_REQUIREMENTS.md.
