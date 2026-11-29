---
name: esp32-s3-firmware-engineering
description: Use for ESP32-S3 board/module identification, pin planning, firmware architecture, timing, peripherals, memory and safe actuator control.
---
# ESP32-S3 Firmware Engineering

## Objective
Produce maintainable ESP32-S3 firmware grounded in the exact SoC, module, board revision and framework.

## Required identification
1. Read full module shield marking and board silkscreen.
2. Distinguish WROOM-1, WROOM-1U and WROOM-2, including N16R8 versus N16R8V.
3. Verify board revision, schematic, USB bridge and onboard connections.
4. Review strapping pins, USB/JTAG and flash/PSRAM-reserved pins before GPIO allocation.
5. Verify framework/toolchain support for the actual memory configuration.

## Design method
Separate board support, sensors, actuators, state machine, thermal policy, fault manager and telemetry. Keep control paths deterministic. Validate sensor range, staleness, plausibility and calibration. Define reset, boot, watchdog, brownout, sensor-fault and interlock behavior before actuator code. Ensure external drivers default safe electrically. Use explicit interfaces for unit testing. Exclude generated builds and binaries unless approved.

## Validation
Run formatter, static analysis, unit tests and target compilation where available. Record exact board, framework/toolchain and source SHA. Compilation does not prove board compatibility or hardware safety.

## Guardrails
Never invent pin numbers or memory settings. Do not expose high-current loads to GPIO pins. This skill does not authorize flashing or actuator operation.
