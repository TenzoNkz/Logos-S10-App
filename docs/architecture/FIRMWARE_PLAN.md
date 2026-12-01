# Firmware Plan — Initial Baseline

## Status
No firmware framework, version, project structure, task model or source code is selected. Arduino-ESP32, ESP-IDF and PlatformIO are not presumed.

## Platform confirmation gates
1. Verify exact SoC and module marking.
2. Verify board revision and memory topology.
3. Confirm GPIO restrictions, strapping pins, USB/JTAG and peripheral multiplexing.
4. Select a framework based on driver support, diagnostics, maintenance and memory configuration.
5. Pin toolchain/framework version and record reproducible build instructions.

## Proposed logical layers
- Board support and pin definitions.
- Sensor acquisition, filtering, plausibility and calibration.
- Actuator drivers behind explicit interfaces.
- System state machine and safety interlocks.
- Thermal control policy.
- Fault manager, watchdog and event log.
- Telemetry and user-interface adapter, if required.
- Configuration and persistence with validated defaults.

These are responsibilities, not an approved file layout.

## Control and safety requirements
- Keep safety-critical control paths deterministic and bounded.
- Avoid long blocking operations in timing-sensitive paths.
- Separate measurement from control decisions and actuator writes.
- Reject stale, out-of-range and implausible sensor samples.
- Define startup, normal operation, derating, fault, shutdown and recovery states.
- Ensure reset/boot hardware states cannot momentarily enable a high-power output.
- Use hysteresis, rate limits and anti-chatter behavior after the plant is characterized.
- Independent hardware protection is required; firmware is not the sole safety barrier.

## Test strategy
Prioritize pure logic and state-machine tests before device-dependent code. Simulate invalid sensors, missing flow, hot-side over-temperature, reset, brownout and communications loss. Hardware-in-loop tests follow only after electrical design review and an owner-approved bench procedure.
