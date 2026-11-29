# System Architecture — Initial Decomposition

## Current status
Conceptual only. No electrical schematic, GPIO map, fluid-loop topology, firmware task model or enclosure layout is approved.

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
