# Firmware Workspace

This directory owns the future embedded Firmware source, build provenance and owner-operated ArduinoDroid handoff.

## Current state

- ESP32-S3 DevKitC-1 N16R8 — OWNER-SELECTED; exact module suffix and PCB revision NOT PHYSICALLY VERIFIED.
- Firmware framework/toolchain — NOT SELECTED.
- GPIO allocation — NOT APPROVED.
- Firmware source — NOT STARTED.
- Firmware compile, flash and bench evidence — NONE.

## Canonical references

- [Firmware plan](../docs/architecture/FIRMWARE_PLAN.md)
- [Hardware baseline](../docs/requirements/HARDWARE_BASELINE.md)
- [Component register](../hardware/components/COMPONENT_REGISTER.md)
- [Power tree](../hardware/power/POWER_TREE.md)
- [Pinout register](../hardware/pinout/PINOUT_REGISTER.md)
- [Firmware technical reference](../docs/architecture/FIRMWARE_TECHNICAL_REFERENCE.md)
- [ArduinoDroid owner handoff](ARDUINODROID_FLASH_HANDOFF.md)
- [Release manifest template](../docs/templates/RELEASE_MANIFEST_TEMPLATE.md)

## Ownership and entry criteria

Eksekusi Code Full! owns Firmware source through CODE_WORK_PACKAGE. Deliver one Arduino sketch with a primary `.ino` file whose name matches its sketch directory. Physical board/module identity, memory/strap/USB/JTAG restrictions, firmware platform, safe-state requirements and driver/sensor interfaces must be reviewed before implementation.

The owner compiles and flashes manually in ArduinoDroid. ChatGPT must not connect to a device, open serial, upload Firmware, actuate GPIO, energize loads or perform physical tests.