# Hardware Baseline

## Evidence status
The controller selection below is OWNER-REPORTED from the supplied product image/title and the owner's explicit confirmation. The physical board has not yet been inspected.

## Owner-selected DIY hardware inventory

The following items are confirmed by the owner as the intended hardware for the DIY build. This records selection intent, not physical inspection or design approval.

| Component ID | Owner-selected hardware | Evidence class | Remaining identity gate |
|---|---|---|---|
| CTRL-001 | ESP32-S3 DevKitC-1 N16R8 | OWNER-REPORTED | Exact module suffix, board vendor and PCB revision from physical inspection |
| TEC-001 | Peltier 12708 [12 V / 8 A] | OWNER-REPORTED | Full physical marking, manufacturer/supplier, ordering variant and matching datasheet |

See [Hardware Component Register](../hardware/COMPONENT_REGISTER.md) for the canonical DIY BOM and the evidence/status rules.

## Peltier selection — TEC-001

- Owner-selected designation: `12708 [12 V / 8 A]`.
- The generic designation is not yet confirmed as a complete `TEC1-12708` manufacturer part number. Manufacturer, supplier, ordering suffix and exact module variant remain NOT VERIFIED.
- The owner's 12 V / 8 A notation is retained as OWNER-REPORTED only. It is not yet an approved operating point, continuous rating or basis for sizing the supply and protection.
- Public documents for products named TEC1-12708 report different electrical and thermal parameters. They are useful for identifying the exact datasheet requirement, but must not be substituted for the owner's physical part without a positive identity match.
- Do not select or approve PSU, driver/switch, fuse, wire, connector, heat exchanger, cold plate, mounting pressure or thermal interface from the model shorthand alone.

## Owner-selected controller
- Owner-confirmed product name: ESP32-S3 DevKitC-1 N16R8.
- Supplied product-image title: ESP32 S3 16R8 DEVKITC-1.
- Canonical project shorthand: ESP32-S3 DevKitC-1 N16R8.
- Exact Espressif ordering code, module shield suffix, board vendor and PCB revision: NOT VERIFIED.
- Physical evidence required: clear module shield marking and photographs of both board sides.

## Why exact identification matters
Espressif's ESP32-S3-DevKitC-1 guide describes a board family using ESP32-S3-WROOM-1, WROOM-1U or WROOM-2 modules. The official ordering table includes ESP32-S3-DevKitC-1-N16R8V with a WROOM-2-N16R8V module. The separate WROOM-1 datasheet lists ESP32-S3-WROOM-1-N16R8.

For the exact WROOM-1-N16R8 module, Espressif specifies:
- 16 MB Quad SPI Flash.
- 8 MB Octal SPI PSRAM.
- Module ambient operating range: -40 to +65 °C.

Those specifications must not be applied to the physical board until the exact module shield marking is confirmed. N16R8 and N16R8V are different designations and must not be silently merged.

## Pin and board-revision constraints
- On applicable octal-memory module configurations, GPIO35, GPIO36 and GPIO37 are used for internal memory communication and are unavailable for external use.
- ESP32-S3-DevKitC-1 initial and v1.1 revisions differ in onboard RGB LED GPIO assignment: GPIO48 on the initial revision and GPIO38 on v1.1.
- These are reasons to inspect the physical board before reserving pins. This document is not a project pinout.

## Board power
Espressif's guide describes mutually exclusive board supply approaches: USB-to-UART/USB, 5 V and GND pins, or 3.3 V and GND pins. Check the exact board revision and regulator limits before selecting a supply method.

The development board is a logic controller, not a Peltier, pump or fan power supply. High-current actuators need a separately engineered power path and external driver stage.

## Required identification record
Before pin allocation, add clear top/bottom photographs; full module shield text including suffix; PCB model and revision; USB/regulator/bridge details if relevant; exact manufacturer documentation and schematic; verified memory mode and GPIO restrictions.

## Manufacturer references
- [ESP32-S3-DevKitC-1 v1.1 — ESP-IDF Hardware Reference](https://docs.espressif.com/projects/esp-idf/en/v5.3/esp32s3/hw-reference/esp32s3/user-guide-devkitc-1.html)
- [ESP32-S3-WROOM-1 / WROOM-1U Datasheet](https://www.espressif.com/sites/default/files/documentation/esp32-s3-wroom-1_wroom-1u_datasheet_en.pdf)
- [ESP32-S3-DevKitC-1 board guide](https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide.html)
