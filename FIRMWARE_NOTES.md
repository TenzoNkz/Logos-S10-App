# Logos S10 — Firmware Notes

This file is the root-level entrypoint for embedded firmware contracts. Detailed implementation and evidence belong under firmware/ and docs/.

## Current status

- Target selection: ESP32-S3 DevKitC-1 N16R8 — OWNER-REPORTED.
- Exact module suffix and PCB revision: NOT PHYSICALLY VERIFIED.
- Framework/toolchain: NOT SELECTED.
- GPIO allocation: NOT APPROVED.
- Firmware source: NOT STARTED.
- Firmware compile evidence: NONE.
- Firmware flash/bench evidence: NONE.

## Canonical references

- [Firmware plan](docs/FIRMWARE_PLAN.md) — platform selection and software architecture gates.
- [Hardware baseline](docs/HARDWARE_BASELINE.md) — controller identification and pin restrictions.
- [Firmware technical reference](firmware/FIRMWARE_TECHNICAL_REFERENCE.md) — firmware contract and implementation record.
- [Owner ArduinoDroid handoff](firmware/ARDUINODROID_FLASH_HANDOFF.md) — manual artifact verification and flash record.
- [Firmware workspace](firmware/README.md) — source placement and entry criteria.

## Ownership

Eksekusi Code owns all firmware source changes and approved firmware compilation. The owner manually performs firmware flashing using ArduinoDroid. ChatGPT does not connect to the board, operate ArduinoDroid, upload firmware or run physical tests.

A compiled binary must be traceable to its exact source commit, target, framework/toolchain, build configuration and artifact checksum before it is handed to the owner.
