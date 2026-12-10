# Hardware Baseline

The current logical wiring map is consolidated in [WIRING_FINAL_BASELINE.md](../../hardware/WIRING_FINAL_BASELINE.md). This document remains authoritative for controller/component identity and verification evidence.

## Evidence status
The controller selection below is OWNER-REPORTED from the supplied product image/title and the owner's explicit confirmation. The physical board has not yet been inspected.

## Owner-selected DIY hardware inventory

The following items are confirmed by the owner as the intended hardware for the DIY build. This records selection intent, not physical inspection or design approval.

| Component ID | Owner-selected hardware | Evidence class | Remaining identity gate |
|---|---|---|---|
| CTRL-001 | ESP32-S3 DevKitC-1 N16R8 | OWNER-REPORTED | Exact module suffix, board vendor and PCB revision from physical inspection |
| TEC-001 | Peltier 12708 [12 V / 8 A] | OWNER-REPORTED | Full physical marking, manufacturer/supplier, ordering variant and matching datasheet |

See [Hardware Component Register](../../hardware/components/COMPONENT_REGISTER.md) for the canonical DIY BOM and the evidence/status rules.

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

## Dual TFT and ESP32-S3 GPIO research — 2026-11-30

The owner wants both SPI TFTs connected directly to the same ESP32-S3 DevKitC-1: 2.8-inch TFT (owner-reported ST7789, touch T_* signals and microSD socket) plus 1.8-inch TFT (owner-reported ST7735 and microSD socket). Exact module header order and touch-controller IC remain NOT VERIFIED.

Two different LCD controller drivers do not require two electrical SPI buses. ESP-IDF supports multiple SPI devices on one host sharing SCLK/MOSI/MISO, with an individual CS line for every active device. Historical estimate: approximately 13–15 GPIOs when touch and both SD sockets were assumed enabled. The owner has since confirmed no microSD use; this SD-enabled estimate is superseded by the later no-SD estimate of approximately 10–13 GPIOs for a shared bus with touch, or 14–15 GPIOs for separate display buses.

For the owner-reported N16R8 / Octal-PSRAM configuration, conservatively treat GPIO33–37 as unavailable for external I/O on Octal flash/PSRAM variants; the DevKitC-1 header reference specifically marks GPIO35–37 as internal memory signals. Do not allocate GPIO0/3/45/46 because they are ESP32-S3 strapping pins. Reserve GPIO19/20 for native USB OTG, GPIO43/44 for UART0 / USB-to-UART programming and logs, and both GPIO38/48 until the physical board revision identifies which drives the onboard RGB LED. Reserve GPIO39–42 if pad-JTAG debugging is required.

A conservative preliminary pool, with strap/memory/USB/UART/LED pins excluded and JTAG still available, is about 19 candidate GPIOs. This count suggests two displays are feasible, but the remaining controls/sensors may need an I2C GPIO expander or a reduced set of enabled SD/touch/backlight functions. No project GPIO has been assigned.

The owner-supplied board identity and exact PCB revision remain unverified. Official DevKitC-1 v1.0 and v1.1 revisions differ in onboard RGB LED pin (GPIO48 versus GPIO38). Inspect the actual PCB revision before relying on either pin.

References:
- [ESP-IDF SPI Master — multiple devices share bus lines with individual CS](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/spi_master.html)
- [ESP32-S3-DevKitC-1 v1.1 hardware reference](https://docs.espressif.com/projects/esp-idf/en/v5.3/esp32s3/hw-reference/esp32s3/user-guide-devkitc-1.html)
- [ESP32-S3 hardware design guidelines — strapping pins](https://documentation.espressif.com/esp-hardware-design-guidelines/en/latest/esp32s3/esp-hardware-design-guidelines-en-master-esp32s3.pdf)

## Owner clarification — no microSD and dedicated TFT buses — 2026-11-30

The owner confirms microSD will not be used on either TFT. The separate microSD pads shown on the 1.8-inch board and the microSD socket on the 2.8-inch module must not receive GPIO assignments.

Owner-supplied photos of the actual 1.8-inch board show the main header labels: LED, SCK, SDA, A0, RESET, CS, GND, VCC. This is six signal/control pins plus VCC/GND. On this SPI-marked board, SDA is the serial data input (MOSI/SDI), A0 is the display D/C control, and LED is the backlight connection. No MISO signal is present on the visible main 8-pin header. The exact driver IC, VCC range, logic-level compatibility and backlight current are not established by the photo.

The owner is considering fully separate GPIO/SPI signals for each display. This is technically possible: ESP32-S3 exposes two user general-purpose SPI hosts (SPI2 and SPI3) with independent signal buses. The 1.8-inch display would require up to six GPIOs if the LED/backlight is independently controlled, or five if the backlight is handled by a verified fixed supply/driver. The 2.8-inch display plus touch would use the second bus; its eventual header is still pending. Estimated total for separate buses is about 14–15 GPIOs, subject to that module's actual touch and reset/backlight arrangement.

The preferred lower-pin option remains a shared bus: common SCLK/MOSI and MISO where the 2.8-inch touch controller requires return data; separate CS for each display and touch. D/C and RESET may be shared if both modules and driver logic support it; backlights can be independent or shared. With no SD and the 2.8-inch touch enabled, the revised estimate is approximately 10–13 GPIOs. This replaces the earlier 13–15 estimate that included both SD sockets.

References:
- [ESP-IDF SPI Master — multiple devices on one bus](https://docs.espressif.com/projects/esp-idf/en/latest/esp32s3/api-reference/peripherals/spi_master.html)
- [ESP32-S3 SPI2/SPI3 independent buses, SPI0/SPI1 internal flash](https://docs.espressif.com/projects/esp-idf/en/v5.1/esp32s3/api-reference/peripherals/spi_master.html)
