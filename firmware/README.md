# Firmware Workspace

This directory owns the embedded Firmware source workspace and owner-operated ArduinoDroid handoff. No Firmware sketch has been created or approved yet.

## Current status

- Target selection: ESP32-S3 DevKitC-1 N16R8 — OWNER-REPORTED.
- Exact module suffix and PCB revision: NOT PHYSICALLY VERIFIED.
- Framework/toolchain: NOT SELECTED.
- GPIO allocation: NOT APPROVED.
- Firmware source: NOT STARTED.
- Firmware compile evidence: NONE.
- Firmware flash/bench evidence: NONE.

## Canonical references

- [Firmware plan](../docs/architecture/FIRMWARE_PLAN.md)
- [Hardware baseline](../docs/requirements/HARDWARE_BASELINE.md)
- [Component register](../hardware/components/COMPONENT_REGISTER.md)
- [Power tree](../hardware/power/POWER_TREE.md)
- [Pinout register](../hardware/pinout/PINOUT_REGISTER.md)
- [Firmware technical reference](../docs/architecture/FIRMWARE_TECHNICAL_REFERENCE.md)
- [Owner ArduinoDroid handoff](ARDUINODROID_FLASH_HANDOFF.md)
- [Release manifest template](../docs/templates/RELEASE_MANIFEST_TEMPLATE.md)

## Ownership and entry criteria

Eksekusi Code Full! owns Firmware source changes through CODE_WORK_PACKAGE. Firmware must be delivered as one Arduino sketch whose directory and primary .ino basename match. The owner manually compiles/flashes using ArduinoDroid. ChatGPT does not connect to the board, operate ArduinoDroid, upload Firmware, open serial/device connections or run physical tests.

Before source implementation, identify the exact physical board/module, verify pin/memory/strap/USB/JTAG constraints, approve the framework/toolchain, define requirements and safe states, and complete driver/sensor interface review. A compiled binary must be traceable to its exact source SHA, board, framework/toolchain, build configuration and checksum before owner handoff.