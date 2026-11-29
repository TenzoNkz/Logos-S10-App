---
name: peltier-watercooling-safety
description: Use for Peltier hazard analysis, hot-side protection, coolant-flow interlocks, condensation, leaks, fail-safe states and bench readiness.
---
# Peltier Watercooling Safety Review

## Objective
Identify single-fault hazards and define independent protections before high-power operation.

## Required review
1. Hot-side heat rejection under worst-case Peltier input and transferred heat.
2. Loss of coolant circulation, blocked flow, air lock, leak and loss of pump power.
3. Fan stall, blocked radiator, dust and degraded heat transfer.
4. Cold-side temperature below ambient dew point and condensation paths to electronics.
5. Peltier overcurrent, short circuit, connector heating and wiring failure.
6. Detached, shorted, stale or implausible temperature/flow sensor.
7. MCU reset, brownout, firmware hang, watchdog and corrupted configuration.
8. Unintended output during reset/boot and unsafe restart.
9. Enclosure, service isolation, drainage and operator access.

## Fail-safe design
- Hazardous outputs default OFF in hardware.
- Use independent thermal/current protection as required by hazard analysis.
- Peltier enable depends on verified hot-side and circulation conditions.
- Loss of required interlock drives Peltier output to the defined safe state.
- Recovery requires valid measurements and a deliberate state transition.
- Define pump/fan post-fault behavior from thermal analysis.

## Bench-readiness gate
Do not declare a test-ready subsystem until parts, current-limited source, fuse, wiring, instruments, independent cutoff, de-energized setup, emergency isolation and abort criteria are documented.

This is not a certification method; software-only safeguards do not make a high-current thermal system safe.
