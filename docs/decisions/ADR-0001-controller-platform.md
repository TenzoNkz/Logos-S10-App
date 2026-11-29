# ADR-0001 — Initial Controller Platform

- Status: PROVISIONAL / PHYSICAL IDENTIFICATION REQUIRED
- Date: 2026-11-29
- Decision owner: Project owner

## Context
The owner selected a controller described as ESP32-S3 DevKitC-1 N16R8. The supplied product image/title establishes the selected product family, but it does not show a sufficiently legible full module shield marking or PCB revision.

## Decision
Use ESP32-S3 DevKitC-1 N16R8 as the owner-selected target platform. Treat exact module suffix, manufacturer SKU, memory topology and board revision as pending physical confirmation. Do not allocate GPIOs or finalize board settings from this ADR alone.

## Manufacturer evidence
- Espressif documents ESP32-S3-DevKitC-1 as a board family populated with ESP32-S3-WROOM-1, WROOM-1U or WROOM-2 modules.
- The official DevKitC-1 ordering list includes N16R8V / WROOM-2-N16R8V, which differs from WROOM-1-N16R8.
- The WROOM-1 datasheet separately lists WROOM-1-N16R8 as 16 MB Quad SPI Flash plus 8 MB Octal SPI PSRAM.
- Applicable octal-memory module configurations reserve GPIO35, GPIO36 and GPIO37 for internal memory communication.
- Initial and v1.1 DevKitC-1 revisions differ in onboard RGB LED GPIO assignment.

## Consequences
- The shield marking and PCB revision must be checked before board configuration or GPIO planning.
- Keep N16R8 and N16R8V distinct in hardware records.
- Treat memory-reserved pins and board peripherals as unavailable until the exact revision is established.
- The owner will use ArduinoDroid for manual flashing; no chat workspace may flash the board.

## Evidence required to close provisional status
1. Clear photograph of the module shield text.
2. Photographs of both PCB sides and revision silkscreen.
3. Exact manufacturer/vendor part number if available.
4. Confirmation against the matching module datasheet and board schematic.

## References
- [ESP32-S3-DevKitC-1 v1.1 Hardware Reference](https://docs.espressif.com/projects/esp-idf/en/v5.3/esp32s3/hw-reference/esp32s3/user-guide-devkitc-1.html)
- [ESP32-S3-WROOM-1 / WROOM-1U Datasheet](https://www.espressif.com/sites/default/files/documentation/esp32-s3-wroom-1_wroom-1u_datasheet_en.pdf)
