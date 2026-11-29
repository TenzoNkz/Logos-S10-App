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

## Owner-proposed input power path — provisional, not approved

The owner proposes:

`USB-C charger (140 W; target 28 V / 5 A) → EPR-capable USB-C cable → PD EPR decoy/sink → 28 V DC output → CC/CV buck converter (300 W / 20 A class) → 12 V bus`.

Evidence class: OWNER-PROPOSED. This is a candidate source/conversion chain, not an approved electrical design or wiring diagram. Exact charger, decoy/PD controller, cable and buck identities remain unknown. USB PD 28 V / 5 A requires EPR-mode support and negotiation by the source and sink, plus an EPR-capable cable. The proposed 140 W input limits calculated 12 V output to roughly 10.0–11.1 A for illustrative 86–95% conversion-efficiency assumptions; actual output current, thermal derating and transient behavior are NOT VERIFIED.

The buck is expected to be treated as non-isolated until the exact board is verified. Protection, input/output branch fusing, reverse-polarity strategy, cable/connector ratings, return path, and load allocation remain undefined. The 12 V rail must not be treated as an approved supply for the Peltier, pump or fan yet.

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
