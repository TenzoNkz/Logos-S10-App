---
name: esp32-s3-firmware-engineering
description: Use for ESP32-S3 board/module verification, N16R8 memory configuration, pin planning, peripheral mapping, firmware architecture, timing and fail-safe actuator control.
---

# ESP32-S3 Firmware Engineering

## Objective
Produce maintainable ESP32-S3 firmware grounded in the exact SoC, module marking, board revision and selected framework.

## Platform identification gate
1. Read the full module shield marking, including every suffix.
2. Distinguish WROOM-1, WROOM-1U and WROOM-2 and memory designations such as N16R8 versus N16R8V.
3. Verify board manufacturer, DevKitC-1 revision, schematic and onboard USB/LED/peripheral connections.
4. Confirm Flash and PSRAM mode/capacity against the exact module datasheet.
5. Review strapping pins, memory-reserved GPIO, USB/JTAG and boot/reset levels before allocating pins.
6. Verify the selected framework and toolchain support the actual memory configuration.

## Architecture
Separate responsibilities for:
- Board support and pin ownership.
- Sensor acquisition, filtering, calibration and validity.
- Actuator drivers and explicit hardware safe states.
- System state machine and interlocks.
- Thermal control policy and derating.
- Fault manager, watchdog and event log.
- Telemetry and user interface adapter if required.
- Configuration and persistence if required.

Keep control logic independent of pin-level implementation so it can be host-tested.

## Real-time and fault handling
- Keep safety-critical paths deterministic and bounded.
- Avoid long blocking calls and uncontrolled dynamic allocation in critical loops.
- Detect stale, detached, shorted, out-of-range and implausible sensor samples.
- Define boot, startup, normal operation, derating, fault, shutdown and recovery states.
- Ensure external power-stage drivers default OFF electrically through reset and boot.
- Define watchdog, brownout and controller-loss behavior.
- Use independent hardware cutoff where hazards cannot safely depend on firmware.

## Validation
Record exact board/module, framework, compiler, dependencies, partition/memory configuration, source SHA and build command. Run formatter, static checks, unit tests and target compilation when available. Keep host simulation, target compile and physical bench results as separate evidence classes.

## Guardrails
Never invent GPIO numbers or memory settings. Never drive Peltier/pump/fan loads directly from GPIO. A successful build does not authorize flashing or prove board-level safety. Firmware flashing is owner-operated with ArduinoDroid.
