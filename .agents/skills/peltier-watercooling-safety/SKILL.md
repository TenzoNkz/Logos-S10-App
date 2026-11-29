---
name: peltier-watercooling-safety
description: Use for Peltier hazard analysis, hot-side protection, flow/airflow interlocks, condensation, coolant leaks, fail-safe states and bench-test readiness.
---

# Peltier Watercooling Safety Review

## Objective
Identify single-fault hazards and define independent protections before high-power operation.

## Required hazard review
1. Hot-side heat rejection insufficient for pumped heat plus electrical input.
2. Coolant circulation loss, blocked flow, air lock, leakage or loss of pump power.
3. Fan stall, radiator obstruction, dust and degraded airflow.
4. Condensation below ambient dew point at cold plates, tubing, fittings and electronics.
5. Peltier overcurrent, short circuit, connector heating and undersized wiring.
6. Detached, shorted, stale, implausible or miscalibrated sensors.
7. MCU reset, brownout, firmware hang, watchdog or corrupted configuration.
8. Unintended driver state during reset/boot and unsafe automatic restart.
9. Coolant leak paths, enclosure ingress, service isolation and operator access.
10. Protection-device failure or common-cause dependency between control and protection.

## Fail-safe design principles
- Hazardous outputs default OFF in hardware.
- Peltier enable depends on valid sensors and verified hot-side/circulation preconditions.
- Independent over-temperature and overcurrent protection is used where required by hazard analysis.
- Loss of required interlock drives the Peltier stage to its defined safe state.
- Pump/fan post-fault behavior is designed from thermal analysis; do not assume all outputs must turn off together.
- Recovery requires valid conditions and a deliberate state transition.
- Service isolation and de-energized inspection are documented.

## Bench-readiness gate
Do not declare a subsystem test-ready until exact components, current-limited source, fuse, wiring, instruments, independent cutoff, emergency isolation, de-energized setup and abort criteria are documented.

## Guardrails
This is not a certification method. Software-only safeguards do not make a high-current thermal system safe. No assistant workspace is permitted to energize or operate physical hardware.
