# ADR-0001 — Initial Controller Platform

- Status: PROVISIONAL / PHYSICAL IDENTIFICATION REQUIRED
- Date: 2026-11-29
- Decision owner: Project owner

## Context
The owner selected a controller described as ESP32 DevKitC-1 N16R8. The shortened name does not identify the exact ESP32 family, module suffix, board SKU, memory interface, revision or GPIO availability.

## Decision
Use the owner-reported ESP32 DevKitC-1 N16R8 as the intended starting point. Treat the likely ESP32-S3 interpretation as provisional until the board and module markings are physically checked. Do not allocate GPIOs, select a board definition or finalize memory settings from this ADR alone.

## Manufacturer evidence
- Espressif describes ESP32-S3-DevKitC-1 as a board family populated with ESP32-S3-WROOM-1, WROOM-1U or WROOM-2 modules.
- The official DevKitC-1 ordering list includes ESP32-S3-DevKitC-1-N16R8V with ESP32-S3-WROOM-2-N16R8V. This differs from WROOM-1-N16R8.
- The WROOM-1 datasheet lists ESP32-S3-WROOM-1-N16R8 as 16 MB Quad SPI Flash plus 8 MB Octal SPI PSRAM, with -40 to +65 °C module ambient operating range.
- Applicable octal-memory configurations reserve GPIO35, GPIO36 and GPIO37 for internal memory communication.
- Initial and v1.1 DevKitC-1 revisions differ in onboard RGB LED GPIO assignment.

## Consequences
- Board/module identity must be captured before firmware board configuration or GPIO allocation.
- Preserve the N16R8 versus N16R8V distinction in records.
- Treat GPIO35/36/37 as unavailable until exact module compatibility is confirmed.
- Do not assume the onboard RGB LED GPIO from a generic board name.

## Evidence required to close provisional status
1. Photograph of module shield text.
2. Photograph of both board sides, including silkscreen and revision.
3. Exact manufacturer/seller part number if available.
4. Confirmation against the matching datasheet and schematic.

## References
- [ESP32-S3-DevKitC-1 v1.1 Hardware Reference](https://docs.espressif.com/projects/esp-idf/en/v5.3/esp32s3/hw-reference/esp32s3/user-guide-devkitc-1.html)
- [ESP32-S3-WROOM-1 / WROOM-1U Datasheet](https://www.espressif.com/sites/default/files/documentation/esp32-s3-wroom-1_wroom-1u_datasheet_en.pdf)
