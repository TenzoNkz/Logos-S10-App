# Project Charter — Logos S10

## Purpose
Develop a controlled Peltier-based watercooling system with measurable thermal behavior, defined electrical protection and maintainable embedded control. The initial phase is engineering discovery and architecture definition; no completed design or cooling performance is claimed.

## Owner-provided starting point
- Project name: Logos S10.
- Core concept: watercooling using a thermoelectric Peltier element.
- Reported controller: ESP32 DevKitC-1 N16R8.
- Hardware details beyond that starting point are not yet confirmed.

## Scope
Expected engineering scope:
- Cooling-loop and thermal-system requirements.
- Controller, sensors, actuators and interface selection.
- DC power distribution, protection and Peltier switching.
- Pump and fan control where required by the final system.
- Embedded firmware, diagnostics, telemetry and user interaction if selected.
- Mechanical integration, insulation, condensation management and serviceability.
- Verification from software tests through owner-operated hardware validation.

The product target and whether a companion app or network interface is required remain open.

## Out of scope until separately approved
- Unverified mains-side modification.
- Production certification or safety-compliance claims.
- Unattended operation before protections and fault handling are validated.
- Firmware flashing or actuator operation during a documentation/code-only work package.
- Performance claims without documented measurement methods and test conditions.

## Success principles
1. Requirements are measurable and traceable.
2. Components are selected from exact part numbers and manufacturer data.
3. Electrical and thermal margins are explicit.
4. Safety does not depend solely on firmware.
5. Cold surfaces, coolant and electronics are designed with condensation in mind.
6. Firmware behavior is deterministic under reset, invalid sensors, loss of flow and thermal faults.
7. Every test result is reproducible from a recorded configuration and evidence set.

## Open product questions
- What physical object or loop is being cooled?
- What heat load must be removed, continuously and transiently?
- What temperature range is desired and what overshoot is allowed?
- What are the size, noise, cost, input-power and portability constraints?
- Is remote monitoring or a local display required?
