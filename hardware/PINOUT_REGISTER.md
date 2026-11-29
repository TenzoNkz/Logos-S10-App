# ESP32-S3 Pinout and Peripheral Register

## Status
NO PROJECT GPIO ALLOCATION APPROVED.

The selected product is owner-reported as ESP32-S3 DevKitC-1 N16R8. The exact module suffix and PCB revision must be inspected before assigning pins.

## Identification gate
- Module shield marking: PENDING
- Board vendor/model: PENDING
- PCB revision: PENDING
- Exact schematic/datasheet: PENDING
- Flash/PSRAM interface and GPIO restrictions: PENDING
- Onboard LED, USB/JTAG and peripheral connections: PENDING

## Allocation table
| GPIO | Proposed function | Direction | Electrical interface | Boot/strap constraint | Owner/peripheral | Status |
|---|---|---|---|---|---|---|
| NONE | No allocation approved | — | — | Must be reviewed | — | NOT ALLOCATED |

## Review checklist
- Check flash/PSRAM reserved pins for the exact module.
- Check strapping pins and reset/boot levels.
- Check USB/JTAG and native USB behavior.
- Check onboard LED, USB bridge and board-specific peripherals.
- Check input-only, output capability, drive limits and ADC/PWM/I2C/SPI/UART constraints from official documentation.
- Define safe external driver input state during reset, boot and brownout.
- Record source links and review date for every assigned pin.

Do not treat generic DevKitC-1 pin diagrams as authoritative for an unverified third-party board variant.
