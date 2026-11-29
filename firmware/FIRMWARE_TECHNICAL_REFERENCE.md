# Firmware Technical Reference

This is the canonical record for firmware implementation contracts as they are approved. The current file is a structured baseline, not a claim that firmware exists.

## Current target
- Owner-selected controller: ESP32-S3 DevKitC-1 N16R8.
- Exact module shield marking and PCB revision: pending physical inspection.
- Framework/toolchain: not selected.
- GPIO allocation: not approved.
- Firmware source and compile evidence: none.

## Platform record
When confirmed, record:
- SoC and module full marking/suffix.
- Board vendor, exact model and PCB revision.
- Flash and PSRAM mode/capacity from exact module datasheet.
- USB/JTAG/serial interface and board-connected peripherals.
- Strapping pins, memory-reserved pins and boot-level constraints.
- Board schematic and exact manufacturer documentation.

## Firmware architecture contract
The firmware design should define explicit boundaries for:
1. Board support and hardware configuration.
2. Sensor acquisition, calibration, validity and stale-data detection.
3. Actuator drivers and electrical default-off state.
4. State machine and safety interlocks.
5. Thermal-control policy.
6. Fault manager, watchdog and reset recovery.
7. Diagnostics, telemetry and owner interface if required.
8. Configuration and persistence, if required.

## Required records before implementation
- Approved system requirements and architecture.
- Exact board and module identification.
- Approved GPIO and peripheral ownership map.
- Exact sensor/driver part numbers and electrical interfaces.
- State-transition table and safe-state behavior.
- Framework/toolchain and reproducible build configuration.
- Unit tests for pure control/fault logic.

## Build and release provenance
Every firmware build record must identify source commit SHA, board/module revision, framework/toolchain version, build target, configuration/partition layout, dependencies, exact commands, build output names and checksums. Never guess flash offsets or memory settings.

## Hardware operation boundary
Eksekusi Code may implement firmware and compile it when its approved Code Work Package explicitly includes that work. The owner manually flashes using ArduinoDroid. No workspace may control the device, upload a binary or perform physical operation.
