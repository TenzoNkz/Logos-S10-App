# Logos S10 — Project State

Last reconciled: 2026-11-29 (Asia/Jakarta)

## Current phase
**BOOTSTRAP / REQUIREMENTS DISCOVERY**

The repository has an engineering documentation and governance baseline. Product requirements, detailed electrical design, thermal design, firmware architecture and physical test procedures remain to be developed.

## Owner-provided inputs
- Project name: Logos S10.
- Project type: Peltier-based watercooling system.
- Reported controller: ESP32 DevKitC-1 N16R8.

These are owner inputs, not proof of inspected hardware.

## Verified findings
- Initial repository tree contained only README.md.
- Official Espressif documentation identifies ESP32-S3-DevKitC-1 as a board family using ESP32-S3-WROOM-1, WROOM-1U or WROOM-2 modules.
- Espressif's official DevKitC-1 ordering table lists N16R8V / WROOM-2-N16R8V, while the WROOM-1 datasheet separately lists WROOM-1-N16R8.
- If WROOM-1-N16R8 is the exact module, its published variant is 16 MB Quad SPI Flash, 8 MB Octal SPI PSRAM and a -40 to +65 °C module ambient operating range.
- Applicable octal-memory configurations reserve GPIO35, GPIO36 and GPIO37 for internal memory communication.

## Not established
Exact board/module identity and revision; cooling target and heat load; Peltier model; supply and protection; pump, radiator, fans, coolant and sensors; GPIO assignments; firmware framework; control algorithm; user interface; physical performance; electrical/thermal validation; safety certification.

## Next decision area
Define the cooling use case and identify physical hardware. Start with the controller module marking and exact Peltier part number. Do not proceed to GPIO allocation or power-stage sizing from a generic title.
