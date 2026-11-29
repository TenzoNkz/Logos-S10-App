---
name: firmware-build-and-arduinoDroid-handoff
description: Use for reproducible firmware compile configuration, build artifact provenance, checksum manifests and owner-operated ArduinoDroid handoff preparation.
---

# Firmware Build and ArduinoDroid Handoff

## Objective
Produce a reproducible firmware build and a clear, verifiable package for the owner to flash manually.

## Authorization
Firmware source changes and approved firmware compilation belong to Eksekusi Code and require one ready Code Work Package. This skill does not authorize flashing, ArduinoDroid operation, serial access or physical testing.

## Build preparation
1. Confirm exact board/module marking and PCB revision.
2. Confirm framework, compiler, dependency versions and board target.
3. Confirm Flash/PSRAM settings and partition layout from exact documentation.
4. Confirm source commit SHA and clean build inputs.
5. Build from the approved configuration and record the exact command and complete output.
6. Identify every required binary and its purpose.
7. Obtain flash offsets only from the actual build manifest/tool output.
8. Calculate SHA-256 and record artifact size and source provenance.
9. Distinguish build success from target execution and physical behavior.

## Owner handoff contents
- Board/module target and revision.
- Source commit SHA.
- Framework/toolchain versions.
- Build configuration and partition layout.
- Exact artifacts, purposes, sizes and SHA-256.
- Flash offsets copied from the generated manifest, when required.
- Any bootloader/partition/app image set and ordering from the actual build.
- Known limitations, recovery cautions and checks not run.

Use firmware/RELEASE_MANIFEST_TEMPLATE.md and firmware/ARDUINODROID_FLASH_HANDOFF.md.

## After owner flashing
The owner reports exact artifact hash, physical board revision, tool and version, observed output and test conditions. Record that as OWNER-REPORTED unless independent evidence supports a stronger class.

## Guardrails
Never guess offsets, baud rate, flash mode, erase behavior, memory configuration or required binary set. Never operate ArduinoDroid or the physical board. Never claim a build is flash-verified.
