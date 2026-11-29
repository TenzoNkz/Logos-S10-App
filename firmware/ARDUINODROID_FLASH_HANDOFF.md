# ArduinoDroid — Owner Firmware Flash Handoff

This document defines the evidence package to hand to the owner. It is not authorization for ChatGPT to flash a device and does not provide generic offsets or settings.

## Ownership
Firmware flashing is performed manually by the owner using ArduinoDroid. ChatGPT may prepare source, compile under an approved Code Work Package and document build outputs. It must never connect to the board, control ArduinoDroid, upload firmware or operate hardware.

## Required artifact handoff
A firmware artifact is not ready for owner handoff until the following are recorded:
- Exact firmware source commit SHA.
- Exact board/module marking and revision supported by the build.
- Framework and toolchain versions.
- Build target and configuration.
- Full list of generated binary artifacts.
- Flash offsets and partition layout taken from the actual build output/manifest, never inferred.
- SHA-256 for each file.
- Required bootloader, partition table, application and other images, if applicable.
- Any required erase, NVS or migration warning supported by framework-specific documentation.
- Known limitations and tests not performed.

## Owner verification checklist
- Confirm the physical board matches the documented target.
- Confirm the delivered files and SHA-256 values.
- Confirm the exact flash layout and offsets from the matching build manifest.
- Confirm supply and wiring are in a safe, de-energized configuration before connecting.
- Use ArduinoDroid according to its current documentation and the exact board/build instructions.
- Do not proceed when artifact identity, target or flash mapping is unclear.
- After manual flashing, report the board revision, artifact SHA, observed serial/log output and test conditions.

## Prohibited assumptions
Do not assume a universal UART baud rate, flash offset, bootloader file set, flash mode, frequency, partition table, PSRAM setting or erase option. These depend on the confirmed board, framework and build artifact.

## Record outcome
Append the owner's reported result and evidence to a dated test/flash record. Classify it as OWNER-REPORTED unless the evidence and method support a stronger class. A successful upload does not prove safe thermal or electrical operation.
