# Firmware Workspace

This folder owns embedded firmware implementation contracts, source, build provenance and owner flash handoff.

## Current status
Firmware source has not been created. The exact controller module suffix and PCB revision, firmware framework and GPIO allocation remain unverified or unselected.

## Canonical references
- [Firmware Plan](../docs/FIRMWARE_PLAN.md)
- [Hardware Baseline](../docs/HARDWARE_BASELINE.md)
- [Pinout Register](../hardware/PINOUT_REGISTER.md)
- [Firmware Technical Reference](FIRMWARE_TECHNICAL_REFERENCE.md)
- [ArduinoDroid Owner Flash Handoff](ARDUINODROID_FLASH_HANDOFF.md)
- [Release Manifest Template](RELEASE_MANIFEST_TEMPLATE.md)

## Entry criteria
- Physical board/module identity recorded.
- Pin, strap, USB/JTAG and memory constraints reviewed against exact documentation.
- Firmware framework and toolchain approved and reproducible.
- Requirements and safe-state behavior approved.
- Driver and sensor interfaces defined.
- A bounded firmware Code Work Package is marked READY_FOR_EXECUTION_COMMAND in CHAT_TRANSFER.md.

No placeholder application or actuator code is committed during repository bootstrap. Firmware compilation may be performed only in Eksekusi Code under an approved package. Firmware flashing is performed manually by the owner using ArduinoDroid.
