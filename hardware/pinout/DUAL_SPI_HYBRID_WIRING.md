# LOGOS S10 — Owner-Selected Dual-SPI Hybrid Wiring

**Decision recorded:** 2026-12-10  
**Status:** CURRENT OWNER-SELECTED LOGICAL WIRING BASELINE — physical electrical validation and power approval pending  
**Controller:** ESP32-S3 DevKitC-1, owner-reported N16R8  
**External JTAG:** Not used  
**Storage mode:** Hybrid — the built-in microSD slot on the 2.8-inch TFT is used when a card is present; internal Flash assets are the fallback when no card is available.

This is the detailed pin-level wiring reference. The consolidated current decision record is [WIRING_FINAL_BASELINE.md](../WIRING_FINAL_BASELINE.md). It supersedes earlier register notes that said no SD card would be used or that both TFTs must share one SPI host. This design record is not proof of physical continuity, module voltage/current ratings, completed soldering or physical safety.

## 1. Architecture

- SPI2 / FSPI (upper bus): 2.8-inch ST7789 display, its SPI touchscreen and the microSD socket physically fitted to the 2.8-inch TFT PCB.
- SPI3 / HSPI (lower bus): 1.8-inch ST7735 display only.
- The microSD card is inserted into the 2.8-inch TFT PCB's built-in socket. No external microSD adapter is planned.
- Four SD breakout pads on the 2.8-inch PCB receive individual wires: SD_SCK, SD_MOSI, SD_MISO and SD_CS. SD_SCK/MOSI/MISO share the same ESP32 GPIO nets as the upper TFT/touch bus; SD_CS is dedicated.
- The 1.8-inch board's own SD slot is unused.
- The first bench firmware initializes the 2.8-inch ST7789 and the likely XPT2046 touch path. SD_CS remains HIGH and SD access is disabled for that test; the remaining selected connections are the planned full-system baseline.

## 2. ESP32-S3 pin assignments

Header references use the Espressif ESP32-S3-DevKitC-1 J1/J3 numbering. The owner's exact module suffix and board PCB revision remain unverified; confirm the physical board silkscreen and module marking before soldering. In particular, distinguish N16R8 from any voltage-distinct N16R8V variant before connecting display logic.

| GPIO | Header | Assigned use | Shared net / notes |
|---:|---|---|---|
| GPIO1 | J3-4 | ACS712 analog OUT after divider | ADC1_CH0; never connect raw 5 V sensor OUT directly |
| GPIO2 | J3-5 | microSD SD_CS | Dedicated to the built-in 2.8-inch TFT SD socket |
| GPIO4 | J1-4 | TFT 1.8 RESET | Dedicated |
| GPIO5 | J1-5 | TFT 2.8 RESET | Dedicated |
| GPIO6 | J1-6 | TFT 1.8 A0 / D-C | Dedicated |
| GPIO7 | J1-7 | TFT 2.8 D-C | Dedicated |
| GPIO8 | J1-12 | 2.8-inch touch T_CS | Dedicated |
| GPIO9 | J1-15 | TFT 1.8 CS | Dedicated |
| GPIO10 | J1-16 | TFT 2.8 CS | Dedicated |
| GPIO11 | J1-17 | SPI2 MOSI | TFT 2.8 SDI + touch T_DIN + SD_MOSI pad |
| GPIO12 | J1-18 | SPI2 SCK | TFT 2.8 SCK + touch T_CLK + SD_SCK pad |
| GPIO13 | J1-19 | SPI2 MISO | touch T_DO + SD_MISO pad; inactive device must release MISO |
| GPIO14 | J1-20 | D4184 #1 TRIG/PWM | Peltier control |
| GPIO15 | J1-8 | D4184 #2 TRIG/PWM | Fan control |
| GPIO16 | J1-9 | D4184 #3 TRIG/PWM | Pump control |
| GPIO17 | J1-10 | WS2812B RGB A data | Through 5 V AHCT/HCT buffer and series resistor |
| GPIO18 | J1-11 | WS2812B RGB B data | Through separate buffer channel and series resistor |
| GPIO39 | J3-9 | Touch T_IRQ | External JTAG not used; verify touch IRQ is exposed/needed |
| GPIO40 | J3-8 | SPI3 SCK | TFT 1.8 ST7735 |
| GPIO41 | J3-7 | SPI3 MOSI | TFT 1.8 ST7735 |

**Allocated unique GPIO count: 20.** Candidate spare GPIOs in this family-level map: GPIO21, GPIO42 and GPIO47. This is not blanket approval for every electrical function; exact board revision and module must still be verified.

## 3. TFT 2.8-inch ST7789 — SPI2 / FSPI

### Main TFT header

| TFT 2.8-inch PCB label | ESP32 connection |
|---|---|
| VCC | 3V3 junction, conditional on module VCC specification and regulator budget |
| GND | Common logic GND junction |
| LED | 3V3 junction for fixed backlight, conditional on backlight input/current rating |
| CS | GPIO10 / J1-16 |
| RESET | GPIO5 / J1-5 |
| DC | GPIO7 / J1-7 |
| SCK | GPIO12 / J1-18 |
| SDI (MOSI) | GPIO11 / J1-17 |
| SDO (TFSD0) | Not connected in the selected wiring |
| T_CLK | GPIO12 / J1-18 |
| T_CS | GPIO8 / J1-12 |
| T_DIN | GPIO11 / J1-17 |
| T_DO | GPIO13 / J1-19 |
| T_IRQ | GPIO39 / J3-9 |

The exact touchscreen controller IC is not confirmed. T_DO sharing with SD_MISO on GPIO13 is acceptable only if the touch controller and SD device both release MISO when their CS is inactive. Firmware must serialize access and assert only one of T_CS or SD_CS at a time. If the exact touch controller/module does not provide high-impedance MISO when deselected, add appropriate bus isolation before operation.

### Four built-in microSD breakout pads on the 2.8-inch PCB

| 2.8-inch PCB pad | ESP32 connection | Header |
|---|---|---|
| SD_SCK | GPIO12 | J1-18 |
| SD_MOSI | GPIO11 | J1-17 |
| SD_MISO | GPIO13 | J1-19 |
| SD_CS | GPIO2 | J3-5 |

Each pad receives its own solder wire to the designated GPIO/junction. The three signal nets are deliberately shared with the upper SPI2 bus. SD_CS is dedicated. The owner-reported continuity check did not beep between the SD breakout pads and the display header; this design therefore uses direct pad wiring and does not rely on those PCB paths being internally connected. Do not add a second output driver to the same net or bridge pads to the header without a new electrical inspection.

## 4. TFT 1.8-inch ST7735 — SPI3 / HSPI

| TFT 1.8-inch PCB label | ESP32 connection |
|---|---|
| VCC | 3V3 junction, subject to module rating/current verification |
| GND | Common logic GND junction |
| LED | 3V3 junction for fixed backlight, subject to current verification |
| SCK | GPIO40 / J3-8 |
| SDA (MOSI) | GPIO41 / J3-7 |
| A0 | GPIO6 / J1-6 |
| RESET | GPIO4 / J1-4 |
| CS | GPIO9 / J1-15 |

The 1.8-inch board's built-in microSD slot and separate SD pads are unused. The 1.8-inch display does not require MISO for the selected write-only display operation.

## 5. TFT power distribution

Create a 3V3 distribution junction and a common GND junction instead of repeatedly soldering several wires directly to an ESP32 header pad.

**3V3 junction candidates:**
- TFT 2.8 VCC
- TFT 2.8 LED
- TFT 1.8 VCC
- TFT 1.8 LED

**GND junction candidates:**
- TFT 2.8 GND
- TFT 1.8 GND
- Touch/microSD grounds through the 2.8-inch module PCB

J1-1 and J1-2 are the same 3.3 V rail, not separate regulators. Verify that the DevKitC-1 3.3 V regulator can supply the combined logic and backlight current with margin. If it cannot, use a suitably rated external 3.3 V regulator; do not parallel its positive output with the DevKitC-1 3V3 output. Do not assume a TFT module accepts 3.3 V solely from its appearance.

The owner selected fixed backlight brightness: both TFT LED pins are intended to connect to the 3V3 junction, with no PWM or external brightness transistor. This is conditional on the actual modules' backlight input circuit and current requirement. Never connect a backlight load directly to a GPIO.

## 6. Three D4184 MOSFET modules

| Module | GPIO control | Header | Intended load |
|---|---:|---|---|
| D4184 #1 | GPIO14 | J1-20 | Peltier |
| D4184 #2 | GPIO15 | J1-8 | Fan |
| D4184 #3 | GPIO16 | J1-9 | Pump |

Each module's TRIG/PWM input connects to its own GPIO. All control grounds reference common logic GND. No external gate resistor is allocated by default until the exact board underside/input circuit is verified; do not duplicate onboard pull-down or gate-series components blindly.

For a module whose actual terminal silkscreen is confirmed as VIN+, VIN-, OUT+, OUT-, the provisional low-side topology is source positive to VIN+, source negative to VIN-, load positive to OUT+, load negative to OUT-. Verify each physical module's labels and circuit before connecting power; same-name D4184 variants may differ.

Owner-proposed branches are main bus 13 V to the Peltier and Fan D4184 boards, and a buck-regulated 9 V branch to the Pump D4184. The 13 V load setpoint is not approved until the exact Peltier and fan ratings are verified. A D4184 is a switch, not a TEC current regulator.

## 7. ACS712 20 A current sensor

### Signal side
| ACS712 module pin | Connection |
|---|---|
| VCC | +5V_LOGIC |
| GND | Common logic GND |
| OUT | 10 kΩ series/top resistor to ADC_NODE |
| ADC_NODE | GPIO1 / J3-4 / ADC1_CH0 |
| ADC_NODE to GND | 9.1 kΩ bottom resistor |
| ADC_NODE to GND | 100 nF filter capacitor near ESP32 |

The 10 kΩ / 9.1 kΩ divider is only a candidate for a raw ACS712-20A analog output. Inspect the exact breakout for onboard conditioning or a divider before adding this network. Calibrate zero and gain against a trusted meter. Never connect a raw 5 V sensor output directly to GPIO1.

### Primary current path
MAIN_BUCK_OUT+ → F_MAIN → ACS712 IP+ → ACS712 IP− → MAIN_POSITIVE_DISTRIBUTION

Every branch to be measured must take its positive supply downstream of ACS712. ACS712 only measures current and is not a fuse, breaker or current limiter. Confirm the exact breakout board's PCB, terminal and continuous-current capability.

## 8. Two WS2812B RGB data paths

| LED path | ESP32 data GPIO | Header | Interface |
|---|---:|---|---|
| RGB A | GPIO17 | J1-10 | 74AHCT125 channel 1 → 330 Ω series → DIN A |
| RGB B | GPIO18 | J1-11 | 74AHCT125 channel 2 → 330 Ω series → DIN B |

74AHCT125: pin 14 to +5V_LED; pin 7 to GND; pin 1 (/1OE) to GND, pin 2 (1A) from GPIO17, pin 3 (1Y) through 330 Ω to DIN A; pin 4 (/2OE) to GND, pin 5 (2A) from GPIO18, pin 6 (2Y) through 330 Ω to DIN B. Fit 100 nF between IC pins 14 and 7. Keep unused channel input/enable pins at defined logic levels. RGB strips and buffer use +5V_LED, not the ESP32 5 V or 3V3 GPIO.

Keep +5V_LED separate from +5V_LOGIC; do not parallel converter positive outputs. Common signal ground is required.

## 9. Supply and grounding architecture

Owner-proposed power tree (not yet approved for energization):
- USB-C PD EPR 28 V / 5 A source and EPR sink/decoy; exact models unverified.
- Main CC/CV buck, latest owner target 13 V (not approved for nominal 12 V Peltier/fans without datasheet evidence).
- Main positive branch through DC-rated F_MAIN and ACS712 before branch distribution.
- Main bus proposed for Peltier and Fan D4184 branches.
- Buck 9 V proposed for Pump D4184 branch.
- Dedicated buck +5V_LED for two WS2812B strips and 74AHCT125.
- Separate buck +5V_LOGIC for ESP32 5 V input and ACS712 VCC.
- Shared ground reference using power distribution/star returns; high-current Peltier/motor return currents must not flow through thin ESP32 ground wiring.

When the board is powered from USB for programming, do not also feed external 5 V into the DevKit 5V pin unless a verified power-OR circuit is installed. DevKitC-1 power options (USB, 5 V pin, or 3V3 pin) must be treated as mutually exclusive.

Fuse values, wire gauges, connectors, TVS, branch-current ratings, motor suppression and load interlocks remain NOT SELECTED until exact loads and hardware are identified.

## 10. Hybrid storage behavior

Physical wiring remains unchanged whether a microSD card is present or absent:
- If a valid card is present in the 2.8-inch board's built-in socket, firmware may mount it and load media assets from it.
- If the slot is empty or mounting fails, firmware should continue using internal Flash fallback assets.
- The 1.8-inch SD slot is unused.
- A missing card must not prevent TFT UI, local Wi-Fi control or OTA from starting.

The 2.8-inch TFT, touch and microSD share SPI2 and require exclusive CS handling. The 1.8-inch display uses the independent SPI3 bus. Separate buses improve bus availability, but do not guarantee parallel pixel transfer unless the display drivers and task model support DMA/asynchronous transfers.

## 11. First firmware test boundary

The first canonical bench firmware task is limited to the 2.8-inch ST7789 and the likely XPT2046 SPI touch controller:
- Upper SPI2 signals: SCK GPIO12, MOSI GPIO11, MISO GPIO13; TFT CS GPIO10, DC GPIO7, RESET GPIO5.
- Touch: T_CS GPIO8 and T_IRQ GPIO39; the rear IC marking appears to read XPT2046 but is not yet datasheet-verified.
- Keep the built-in SD_CS GPIO2 HIGH and do not initialize or access SD in this first touch test. Its physical breakout wiring remains in the full selected wiring baseline.
- VCC/GND and fixed LED 3V3 are conditional on module input ratings and measured/verified current.
- Do not initialize the 1.8-inch TFT or drive MOSFET, ACS712 or RGB pins.
- Local open Wi-Fi SoftAP and unauthenticated local OTA are bench-only; no router STA or GitHub Online OTA is enabled.
- The main loop is intended to use bounded `millis()` scheduling and no fixed `delay()`; driver-internal initialization waits must still be documented.

## 12. GPIO exclusions and reserve notes

- Do not allocate GPIO0, GPIO3, GPIO45 or GPIO46 to this design.
- Do not allocate GPIO35–GPIO37 on the N16R8 Octal Flash/PSRAM configuration.
- Preserve GPIO19/20 for native USB and GPIO43/44 for UART0 as required by the selected upload/debug setup.
- GPIO39–GPIO42 have pad-JTAG alternate functions, but external JTAG is not used in this design; GPIO39/40/41 are assigned to touch IRQ and lower TFT SPI, respectively. GPIO42 remains spare.
- GPIO38/GPIO48 onboard RGB LED mapping depends on DevKitC-1 revision; do not use either until physical revision is confirmed.
- Exact module suffix (N16R8 vs N16R8V), DevKit PCB revision and onboard nets remain to be physically identified.

## Official references

- [ESP32-S3-DevKitC-1 v1.1 User Guide — J1/J3 header table and power options](https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide_v1.1.html)
- [ESP-IDF SPI Master documentation](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/spi_master.html)
- [Arduino-ESP32 OTA Web Update documentation](https://docs.espressif.com/projects/arduino-esp32/en/latest/ota_web_update.html)
- [Arduino-ESP32 3.3.5 FFat OTA partition table](https://github.com/espressif/arduino-esp32/blob/3.3.5/tools/partitions/ffat.csv)

**No physical soldering, power-on, flashing or electrical safety approval is claimed by this document.**
