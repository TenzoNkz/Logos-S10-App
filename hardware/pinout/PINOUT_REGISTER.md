# ESP32-S3 Pinout and Peripheral Register

## Status
Current consolidated wiring authority: [WIRING_FINAL_BASELINE.md](../WIRING_FINAL_BASELINE.md). The detailed selected dual-SPI map remains in [DUAL_SPI_HYBRID_WIRING.md](DUAL_SPI_HYBRID_WIRING.md).

PROVISIONAL OWNER-SELECTED DUAL-SPI / HYBRID-SD GPIO BASELINE — recorded 2026-12-10; physical electrical validation is still pending.

The selected product is owner-reported as ESP32-S3 DevKitC-1 N16R8. The exact module suffix (including N16R8 versus N16R8V), board vendor and PCB revision must be physically verified. The current owner-selected wiring is documented in [DUAL_SPI_HYBRID_WIRING.md](DUAL_SPI_HYBRID_WIRING.md). That document supersedes earlier no-SD and single/shared-SPI notes.

## Identification gate
- Module shield marking: PENDING
- Board vendor/model: PENDING
- PCB revision: PENDING
- Exact schematic/datasheet: PENDING
- Flash/PSRAM interface and GPIO restrictions: PENDING
- Onboard LED, USB/JTAG and peripheral connections: PENDING

## Current owner-selected allocation
See [DUAL_SPI_HYBRID_WIRING.md](DUAL_SPI_HYBRID_WIRING.md) for the complete 20-GPIO Dual-SPI map, J1/J3 header positions, SD-pad wiring, power junctions and validation gates. This is a provisional wiring baseline, not a physical validation or energization approval.

## Review checklist
- Check flash/PSRAM reserved pins for the exact module.
- Check strapping pins and reset/boot levels.
- Check USB/JTAG and native USB behavior.
- Check onboard LED, USB bridge and board-specific peripherals.
- Check input-only, output capability, drive limits and ADC/PWM/I2C/SPI/UART constraints from official documentation.
- Define safe external driver input state during reset, boot and brownout.
- Record source links and review date for every assigned pin.

Do not treat generic DevKitC-1 pin diagrams as authoritative for an unverified third-party board variant.

## Historical shared-SPI architecture for the two TFT modules — SUPERSEDED 2026-12-10

Owner-selected displays:
- DISP-001: 2.8-inch SPI TFT, 240 × 320; owner reports ST7789. A prior product image shows separate T_* touch signals and a microSD socket. The touch-controller IC and complete header order remain NOT VERIFIED. Owner confirms no microSD will be used.
- DISP-002: 1.8-inch SPI TFT, 128 × 160; owner reports ST7735. Owner-supplied front/back board photos now show an 8-pin TFT header labelled LED, SCK, SDA, A0, RESET, CS, GND and VCC, plus separate microSD pads labelled SD_CS, SD_MOSI, SD_MISO and SD_SCK. Owner confirms microSD will NOT be used; those SD pads remain unconnected.

A different LCD controller does not by itself require a second SPI bus. ST7789 and ST7735 are distinct display-controller drivers, but both can be devices on one ESP32-S3 general-purpose SPI bus when the modules expose compatible SPI signals and each peripheral can be individually deselected.

### Shared-bus signal model

| Shared or separate signal | Suggested electrical topology | GPIO count |
|---|---|---:|
| SCLK / CLK | One ESP32 SPI clock shared by both TFTs, touch controller and enabled SD devices | 1 |
| MOSI / DIN / SDI | One ESP32 data-out line shared by all SPI devices | 1 |
| MISO / DO / SDO | One ESP32 data-in line for the 2.8-inch touch controller if required; TFT panels may not require readback | 1 |
| TFT 2.8-inch CS | Dedicated chip-select for DISP-001 | 1 |
| TFT 1.8-inch CS | Dedicated chip-select for DISP-002 | 1 |
| TFT D/C | One per display for maximum independence; may be shared if both driver implementations control it consistently and only one TFT CS is active | 1–2 |
| TFT RESET | May be shared if both modules have compatible reset polarity and timing; separate lines allow independent reset | 1–2 |
| Backlight enable/PWM | One per screen for independent brightness, or one shared signal / always-on only if the modules' backlight circuitry permits it | 1–2 |
| Touch CS | Dedicated CS for the 2.8-inch board's SPI touch peripheral | 1 |
| Touch IRQ | Separate input if the touch board exposes/uses its interrupt signal | 1 |
| 2.8-inch SD CS | Not allocated — owner confirms no microSD use | 0 |
| 1.8-inch SD CS | Not allocated — owner confirms no microSD use | 0 |

The earlier **13–15 GPIO** estimate assumed touch and both SD sockets enabled. The owner has now confirmed no microSD will be used, so remove both SD CS functions. For both TFTs plus the 2.8-inch touch controller, the revised shared-bus estimate is approximately **10–13 GPIOs**, depending on whether D/C, RESET and backlight control can be shared. This remains an estimate until the 2.8-inch board header is physically inspected. If the actual display modules do not expose independent TFT CS pins, or a device holds the bus active while deselected, the shared-bus assumption must be revisited.

This is a pin-budget estimate, not a final wiring diagram. The exact display pin labels and module schematics must be checked before assigning GPIOs.

### Transaction and driver rules

- Configure DISP-001 with its own ST7789 driver object and DISP-002 with its own ST7735 driver object.
- Give every active SPI peripheral its own CS. Only one CS should be asserted at a time.
- The SPI host may use per-device clock settings and transaction parameters; do not assume both panels require the same maximum SPI clock.
- The 2.8-inch touchscreen is a separate SPI peripheral with its own touch CS and optional IRQ; its CLK/MOSI/MISO wires can share the bus with the 2.8-inch TFT after its pinout is confirmed. No microSD peripheral is planned or allocated.
- A single D/C line can be shared by the two TFTs because the inactive TFT is deselected, but separate D/C pins simplify independent driver wiring. A shared RESET resets both panels together.
- Serialize SPI transactions. If different tasks access the same bus, use the framework's SPI bus arbitration/mutex mechanism; do not issue simultaneous independent transactions.
- Verify all display/touch/SD logic pins are 3.3 V compatible with ESP32-S3. A board powered from 5 V does not prove that its SPI signals are 5 V tolerant. Never apply 5 V logic to ESP32-S3 GPIO.
- Do not drive a TFT backlight directly from a GPIO unless its measured/documented current is within the GPIO electrical limits; use a suitable external transistor/driver for backlight power or PWM.

Espressif documents SPI devices sharing MOSI/MISO/SCLK with an individual CS line on the same host: [ESP-IDF SPI Master](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/spi_master.html).

## ESP32-S3-DevKitC-1 N16R8 pin exclusion review — preliminary, not a project pin map

The owner-selected board identity is still OWNER-REPORTED. The module shield marking, exact N16R8 versus N16R8V suffix, board vendor and PCB revision have not been physically verified. The constraints below are source-inspected for the Espressif ESP32-S3-DevKitC-1 family and the octal-memory module configuration; validate them against the exact physical board before wiring.

### Do not allocate these GPIOs to project peripherals

| GPIO | Reason | Recommendation |
|---|---|---|
| GPIO0 | Boot strapping pin; sampled during reset. Pulling it low with GPIO46 low can select Joint Download Boot instead of normal SPI boot. | Keep unused by external displays, CS, MOSFET gates or pull networks. |
| GPIO46 | Boot-mode strapping pin; default pull-down participates in boot selection with GPIO0. | Keep unused by project peripherals. |
| GPIO45 | VDD_SPI voltage strapping pin. An external pull/load can select the wrong memory supply voltage. | Keep unused by project peripherals. |
| GPIO3 | Strapping pin used for JTAG signal-source selection. It is not the main GPIO0 boot selector, but an external level at reset can change the JTAG source configuration. | Keep unused by project peripherals. |
| GPIO33, GPIO34, GPIO35, GPIO36, GPIO37 | General ESP32-S3 guidance states GPIO33–GPIO37 are occupied for Octal flash/PSRAM configurations; the DevKitC-1 v1.1 header guide explicitly marks GPIO35–37 as internal memory signals. | Treat as unavailable; do not connect external devices. |

These four strapping pins are captured at startup/reset; after reset they can function as normal GPIO, but this project should leave them unallocated to avoid boot/debug/memory configuration sensitivity. Do not attach a TFT CS, touch IRQ, MOSFET enable, fan PWM or external pull-up/down to them.

### Reserve unless the corresponding onboard interface is intentionally abandoned

| GPIO | Board function | Recommendation |
|---|---|---|
| GPIO19 / GPIO20 | Native USB D− / D+ on ESP32-S3 USB OTG connector | Reserve if USB OTG, USB download or USB-JTAG will be used. |
| GPIO43 / GPIO44 | UART0 TX/RX connected to the DevKitC-1 USB-to-UART bridge | Keep free for ArduinoDroid/programming and serial diagnostics. |
| GPIO38 or GPIO48 | Addressable RGB LED pin depends on board revision: v1.1 uses GPIO38; initial v1.0 uses GPIO48 | Reserve both until the physical PCB revision and LED net are identified; afterward, reserve the pin actually connected to the onboard LED. |
| GPIO39–GPIO42 | Pad-JTAG signals MTCK/MTDO/MTDI/MTMS | Reserve while pad-JTAG debugging is required; may be reclaimed only after deciding not to use that JTAG interface. |

### Provisional GPIO candidate pool — not allocated

If strapping pins, Octal-memory pins, USB, UART0 and both possible onboard RGB LED pins are excluded, the candidate pool visible on the documented DevKitC-1 header is approximately:

GPIO1, GPIO2, GPIO4–GPIO18, GPIO21, GPIO39–GPIO42, GPIO47.

This gives 23 candidates before reserving GPIO39–42 for JTAG. If JTAG is kept available, the conservative pool falls to approximately 19. Once board revision is confirmed, the one LED pin not occupied by the onboard LED may also be considered. This count is only a family-level budget; it is not a statement that every candidate is suitable for every function. ADC, PWM, interrupt, boot-safe output, USB/JTAG and board-net constraints must still be checked per signal.

### Pin-control safety rule

External MOSFET/driver inputs must have a hardware-defined default OFF state while ESP32 pins are high-impedance during reset and before firmware initializes. Use a correctly designed external pull resistor or driver enable circuit matched to the actual module's active-high/active-low behavior. Firmware initialization alone is not a boot-safe state.

Official references:
- [ESP32-S3-DevKitC-1 v1.1 hardware reference and J1/J3 header table](https://docs.espressif.com/projects/esp-idf/en/v5.3/esp32s3/hw-reference/esp32s3/user-guide-devkitc-1.html)
- [ESP32-S3-DevKitC-1 initial/v1.1 revision differences](https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide_v1.1.html)
- [ESP32-S3 hardware design guidelines — strapping pins and GPIO defaults](https://documentation.espressif.com/esp-hardware-design-guidelines/en/latest/esp32s3/esp-hardware-design-guidelines-en-master-esp32s3.pdf)
- [ESP32-S3 Technical Reference Manual — Chip Boot Control](https://documentation.espressif.com/esp32-s3_technical_reference_manual_en.pdf)

## Owner photo inspection — 1.8-inch TFT header and no microSD use — 2026-11-30

Evidence class: SOURCE-INSPECTED owner photographs of the actual 1.8-inch module rear and front; owner-confirmed no microSD use. The module marking reads `1.8 TFT SPI 128*160`. Driver remains owner-reported ST7735, not independently verified by the photo.

### 1.8-inch TFT main 8-pin header

| Board label | Electrical role | GPIO use if this display gets its own SPI bus |
|---|---|---:|
| LED | Backlight enable / backlight supply input; exact active level/current not established from photo | 1 if independently switched/PWM; 0 if safely connected to a documented fixed supply/driver |
| SCK | SPI clock input | 1 |
| SDA | SPI serial data input (MOSI/SDI), not I²C SDA on this SPI-marked module | 1 |
| A0 | Display command/data select (D/C), not an analog input | 1 |
| RESET | Display hardware reset | 1 |
| CS | TFT chip-select | 1 |
| GND | Power return | 0 |
| VCC | Module power input; supported 3.3 V/5 V range still needs module documentation | 0 |

The visible 1.8-inch TFT header has **six signal/control pins and two power pins**. No MISO/SDO signal appears on this 8-pin TFT header; treat this panel as write-only unless its exact module documentation proves otherwise.

Separate edge pads are labelled `SD_CS`, `SD_MOSI`, `SD_MISO` and `SD_SCK`. The owner states no SD card will be used, so do not route or allocate GPIOs to those pads. Do not confuse the four SD pads with the eight-pin TFT connector.

Important naming:
- `SDA` on this SPI module is the display's serial data input, electrically the SPI MOSI/SDI function; it is not an I²C bus signal.
- `A0` is the D/C (data/command) control signal; it is not connected to an ADC.
- `LED` is the backlight connection. Do not assume it is safe to drive directly from an ESP32 GPIO; verify current and module circuitry or use an appropriate external transistor/driver.

### Two valid screen wiring architectures

**Option A — one shared SPI bus (recommended first choice)**

- Both displays share SCLK and MOSI.
- The 2.8-inch touch controller shares SCLK/MOSI/MISO with its own touch CS and optional IRQ.
- Each TFT retains its own CS.
- The 1.8-inch `A0` and 2.8-inch `DC` may share one D/C GPIO if the firmware drives it before each serialized transaction and only one TFT CS is active.
- RESET may be shared if reset polarity/timing match.
- Backlights may be independent (one GPIO/driver per screen) or shared if equal brightness is acceptable.
- The 1.8-inch panel needs no MISO line.
- Revised estimate for both TFTs plus 2.8-inch touch, with no SD: approximately **10–13 GPIOs**.

**Option B — independent SPI bus for each display**

- The 1.8-inch display uses its own SCK and SDA/MOSI GPIOs, plus A0/D-C, RESET, CS and optional LED/backlight control: **6 GPIOs maximum** when LED is controlled independently; **5** if LED is handled safely by a fixed supply/driver.
- The 2.8-inch TFT and its touch controller use a second independent SPI bus. The touch controller can share that display's SCLK/MOSI/MISO and have its own T_CS and optional T_IRQ. The exact board header has not arrived, so its count remains provisional.
- ESP32-S3 provides two user GP-SPI hosts, SPI2 and SPI3, with independent signal buses. SPI0/SPI1 are reserved for internal flash access and are not the project display buses. Framework/library support must still be confirmed when firmware architecture is selected.
- Expected total is approximately **14–15 GPIOs** for separate display buses plus 2.8-inch touch, subject to its eventual header and LED wiring.

Separate buses are technically valid but consume about 2–5 more GPIOs than the revised shared-bus estimate. Different display-driver ICs do not require separate buses: one SPI host can serve multiple devices with per-device CS and transaction configuration. The driver must serialize access.

### Current disposition

- Owner decision: NO microSD use on either display.
- Owner preference: separate per-display pins is being considered; this is not yet a final architecture decision.
- Recommended candidate: share SCLK/MOSI initially, retain separate CS for each device; decide whether to split SPI2/SPI3 only after receiving the 2.8-inch module and completing the total GPIO budget.
- Exact 2.8-inch header, touch controller, power input, logic level and backlight current remain NOT VERIFIED.
- No ESP32 GPIO number has been assigned.


## Owner request — independent dual-TFT controls and peripheral GPIO budget — 2026-12-10

Evidence class: OWNER-REQUESTED DESIGN REQUIREMENT. This section records a provisional signal architecture and pin budget only. It does NOT allocate physical GPIO numbers or approve wiring/energization.

### Required independently controlled devices

- DISP-001: 2.8-inch SPI TFT (owner-reported ST7789) with touchscreen.
- DISP-002: 1.8-inch SPI TFT (owner-reported ST7735), header source-inspected in the 2026-11-30 owner-photo record.
- Three SW-001 MOSFET modules, each requested to have an independent controller output.
- One SNS-002 ACS712 current-sensor module, requested as one analog measurement channel.
- Two separate RGB data outputs, provisionally interpreted as two addressable LED data lines. RGB technology is not yet verified.

### Recommended screen architecture — shared SPI bus, independent per-screen control

Use one shared GP-SPI bus for DISP-001, DISP-002 and the 2.8-inch touch controller, subject to confirmation that the actual 2.8-inch touch IC exposes a compatible SPI interface and that all devices can be deselected correctly.

| Net name | Connected functions | GPIO budget |
|---|---|---:|
| DISP_SPI_SCLK | 2.8-inch TFT, 1.8-inch TFT and touch SCLK | 1 |
| DISP_SPI_MOSI | 2.8-inch TFT, 1.8-inch TFT and touch data-in | 1 |
| DISP_SPI_MISO | Touch data-out; only if required by the confirmed touch controller | 1 |
| DISP28_CS | 2.8-inch TFT chip-select | 1 |
| DISP18_CS | 1.8-inch TFT chip-select | 1 |
| TOUCH_CS | Touch-controller chip-select | 1 |
| DISP28_DC / DISP18_DC | Separate command/data control per TFT | 2 |
| DISP28_RST / DISP18_RST | Separate reset control per TFT | 2 |
| DISP28_BL / DISP18_BL | Independent backlight control through appropriately rated external driver circuitry | 2 |
| TOUCH_IRQ | Touch interrupt, if exposed and used by the confirmed controller | 1 |
| **Dual-display and touch subtotal** | **Independent screen controls on shared SPI** | **13** |

The 1.8-inch module's visible main header has no MISO pin and is treated as write-only unless exact module documentation proves otherwise. Its SDA label is SPI MOSI/SDI, and A0 is D/C.

Independent screen operation does NOT require a dedicated SPI bus for each TFT. Separate CS, D/C, RESET and backlight controls permit independent selection, drawing, reset and brightness. SPI transfers must be serialized; use one bus owner/driver or an appropriate mutex. The screens may update at different times and display different content.

Separate reset and D/C controls are intentionally budgeted even though sharing either may reduce GPIO use. Backlight GPIOs must only command suitable transistor/driver inputs; do not power backlight LEDs directly from ESP32 GPIO unless their documented current is within the applicable GPIO limits.

### Peripheral budget — requested baseline

| Function | Provisional signal count | Assumption / open check |
|---|---:|---|
| Three D4184-style MOSFET modules | 3 | OWNER-CONFIRMED count and control intent. The supplied front photo shows one TRIG/PWM signal input and GND reference per module; the two fitted D4184 devices form one combined switch stage, not two independently addressed channels. Exact board revision and rear terminal labels remain to be inspected. |
| ACS712 output | 1 | One ADC input through a verified safe signal-conditioning stage. The sensor module's output must not be connected directly to ESP32-S3 ADC until its full output range is proven safe. |
| WS2812B data output A and B | 2 | OWNER-CONFIRMED: two separate WS2812B data paths, one GPIO data output per chain/zone. LED count, strip revision, 5 V current budget and physical routing remain open. |
| **Peripheral subtotal under baseline assumptions** | **6** | **No voltage/current/driver approval implied.** |

### Total budget and architecture trade-off

| Architecture | TFT + touch | MOSFETs | ACS712 | RGB | Total |
|---|---:|---:|---:|---:|---:|
| Shared SPI; independent CS/DC/RESET/backlights; one MOSFET control each; addressable RGB | 13 | 3 | 1 | 2 | **19 GPIO** |
| Separate SPI bus per TFT; same peripheral assumptions | 15 | 3 | 1 | 2 | **21 GPIO** |

The conservative candidate pool previously recorded is approximately 19 GPIO when GPIO39–GPIO42 remain reserved for pad-JTAG. Up to approximately 23 candidates exist at the documented board-family level if pad-JTAG is deliberately not required and GPIO39–GPIO42 are reclaimed after exact-board verification. The DevKitC-1 board revision also determines whether the onboard RGB LED uses GPIO38 or GPIO48; reserve both until physical revision and LED net are confirmed. This budget is not a substitute for exact board/module inspection.

**Disposition:** The requested baseline can fit the conservative 19-GPIO pool only with the shared SPI architecture and the assumptions above. It leaves NO spare GPIO. The fully separate-SPI alternative is 21 GPIO and exceeds the conservative pool by 2. Do not commit to that option unless the owner explicitly retires pad-JTAG after board inspection or another verified signal is eliminated. Do not reclaim strapping, Octal-memory, native USB, UART0 or board LED pins to make the count fit.

### Electrical and firmware constraints before physical wiring

- Confirm exact ESP32-S3 module shield suffix, flash/PSRAM configuration and DevKitC-1 PCB revision before physical GPIO assignment.
- Keep GPIO0, GPIO3, GPIO45 and GPIO46 unallocated due to strapping constraints; keep GPIO33–GPIO37 unavailable for the selected Octal-memory configuration.
- Preserve GPIO19/GPIO20 for native USB and GPIO43/GPIO44 for the USB-to-UART programming/diagnostic path where those interfaces are required.
- Preserve GPIO38/GPIO48 until the onboard RGB LED pin is identified from the physical board revision; preserve GPIO39–GPIO42 while pad-JTAG is required.
- Use one independently controlled TRIG/PWM GPIO per D4184-style module (three GPIO in total), subject to rear-side terminal/pad verification and 3.3 V trigger compatibility. Provide a hardware-defined default-OFF state during reset, boot and brownout.
- Verify ACS712 board supply and output swing. The ACS712 IC is a 5 V device with an analog output; use a designed divider/buffer/conditioning path and calibration before connection to an ESP32-S3 ADC.
- Use two separate WS2812B DIN data outputs. Keep LED power on a separately rated 5 V branch; share signal ground with the controller. Select a 5 V AHCT/HCT-compatible level buffer for each data line unless the exact purchased WS2812B revision is verified to accept 3.3 V logic. Do not power LED pixels from GPIO.
- Verify each TFT/touch supply range, 3.3 V logic compatibility, CS behavior and backlight current. Do not infer logic tolerance from a module's VCC label.
- Define where the ACS712 measures current (entire input, Peltier branch, or another branch) before locating it in the power conductor path.
- Keep high-current load power and signal routing physically separated and use an engineered common-reference/star-return strategy; do not route load current through ESP32 ground traces or breadboard signal wiring.

### Source references

- [Espressif ESP32-S3-DevKitC-1 v1.1 User Guide](https://documentation.espressif.com/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide_v1.1.html) — header functions and board-revision RGB LED difference.
- [Espressif ESP32-S3 Datasheet](https://documentation.espressif.com/esp32_s3_datasheet_en.pdf) — GPIO restrictions, strapping, USB/JTAG, UART and Octal-memory pin functions.
- [ESP-IDF SPI Master Driver](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/spi_master.html) — multiple devices sharing SCLK/MOSI/MISO with individual CS.
- [Allegro ACS712 Datasheet](https://www.allegromicro.com/-/media/files/datasheets/acs712-datasheet.pdf) — 5 V supply and analog VIOUT characteristics.

No physical GPIO number has been allocated by this provisional budget. Final wiring remains blocked by exact 2.8-inch TFT/touch header identification, MOSFET rear-side VIN/OUT and J1 pad mapping, WS2812B strip revision/current budget and physical ESP32 board/module verification.


## Owner confirmation — three single-channel D4184-style switches and two WS2812B data paths — 2026-12-10

Evidence class:
- MOSFET module: SOURCE-INSPECTED owner photo (front/component side) and OWNER-CONFIRMED quantity/control intent; matching-layout reference drawing is linked below. Exact seller SKU, PCB revision and rear-side markings are not verified.
- RGB: OWNER-CONFIRMED type and two independent DATA paths; exact LED strip/pixel variant and quantities are not yet verified.

### MOSFET module interpretation

The supplied board photo shows two power devices marked D4184 and a J1 signal area marked GND and TRIG/PWM. A matching XY-MOS/D4184 module reference identifies the two MOSFETs as a parallel output stage and documents one trigger/PWM input plus signal ground. Therefore, count this as **one switching channel per module**, not two channels merely because two MOSFET packages are fitted.

For the three modules:
- MOSFET-1: one independent TRIG/PWM signal from one ESP32 GPIO.
- MOSFET-2: one independent TRIG/PWM signal from one ESP32 GPIO.
- MOSFET-3: one independent TRIG/PWM signal from one ESP32 GPIO.
- Each control input also needs its signal GND reference. Do not count GND as an additional GPIO.
- The two sets of duplicated/solderable J1 pads are connection options for the same signal/ground nets; they are not separate PWM and TRIG channels.
- The two screw-terminal blocks are the power-input and switched-load connections. Their exact physical order and polarity must be read from the module underside/marking before connecting any supply or load.
- Do not infer a continuous current rating from marketplace “15 A / 400 W” headlines. The fitted MOSFET marking alone does not establish board copper, terminal, thermal or safe continuous-load ratings.
- The reference describes a low-side switch. Confirm the real module circuit/revision and load topology; inductive pump/fan loads require an engineered transient-suppression strategy. The module must not be presumed to provide adequate flyback protection.
- A generic D4184 switch remains unsuitable as a Peltier current regulator. It is only a switching stage; the TEC requires a separately designed and protected current-control stage.

Reference for visual/layout comparison only: [D4184 / XY-MOS module reference sheet](https://make.epfl.ch/storage/media/1426/Module_D4184.pdf), especially the module connection descriptions. This is not a manufacturer-matched datasheet for the owner's exact boards.

### WS2812B dual-data interpretation

The owner confirms two separate WS2812B data outputs:
- RGB-DATA-A: one dedicated ESP32 GPIO to the DIN of LED chain/zone A.
- RGB-DATA-B: one dedicated ESP32 GPIO to the DIN of LED chain/zone B.
- Each chain can receive its own data stream and update independently.
- Both chains may share a properly sized regulated 5 V supply and common ground, provided the total current, conductor, connector and injection points are designed for the actual pixel count and maximum brightness.
- Do not connect the 5 V LED supply to an ESP32 GPIO. Route only logic DATA from the controller/buffer.
- Because WS2812B revisions differ in specified input-high thresholds, use a 5 V 74AHCT125/74HCT-compatible buffer (two channels used) as the conservative interface unless the exact LED revision's datasheet guarantees 3.3 V input logic. Place a series data resistor near each chain's DIN and follow the exact strip's power/decoupling guidance.
- LED pixel count, chain length, injection plan, strip revision and maximum current remain OPEN; no 5 V supply rating is allocated yet.

Manufacturer datasheet examples:
- [Worldsemi WS2812B V5 datasheet](https://datasheet.lcsc.com/lcsc/2106062036_Worldsemi-WS2812B-B_W_C2761795.pdf) — one DIN per chain and revision-specific VIH limits.
- [74AHCT125 level-shifter connection guidance](https://make.cs.umass.edu/uc/level-shifters.html) — 3.3 V MCU to 5 V addressable-LED data interface.

### Updated owner-confirmed GPIO subtotal

| Function | GPIO |
|---|---:|
| Two TFTs + compatible 2.8-inch touch, shared SPI and independent display controls | 13 |
| Three independent D4184-style modules (one TRIG/PWM each) | 3 |
| ACS712 analog measurement input (conditioned) | 1 |
| Two independent WS2812B data paths | 2 |
| **Total** | **19** |

This confirms the previous 19-GPIO planning total under the shared-SPI architecture. It does not create GPIO headroom: the conservative candidate pool is fully consumed, subject to final touch-controller and exact-board verification. No physical GPIO numbers are assigned.


## Provisional physical GPIO assignment — owner wiring request — 2026-12-10

Status: PROPOSED PIN MAP — NOT YET PHYSICALLY VERIFIED OR APPROVED FOR ENERGIZATION.

This map translates the agreed 19-signal budget into ESP32-S3-DevKitC-1 J1/J3 header pins using Espressif's official v1.1 header table. The board selected by the owner is N16R8, but the physical module shield suffix and PCB revision must still be inspected. Verify header labels and orientation on the actual board before inserting wires. The assignment intentionally avoids GPIO0/3/45/46, GPIO35–37, native USB GPIO19/20, UART0 GPIO43/44, board RGB candidate GPIO38/48, and pad-JTAG GPIO39–42.

### ESP32-S3 candidate pin map

| ESP32 GPIO | DevKitC-1 header | Signal name | Destination | Electrical direction / note |
|---:|---|---|---|---|
| GPIO12 | J1 pin 18 | DISP_SPI_SCLK | TFT 2.8 SCK + TFT 1.8 SCK + touch CLK | Output; common clock |
| GPIO11 | J1 pin 17 | DISP_SPI_MOSI | TFT 2.8 MOSI/SDI + TFT 1.8 SDA/MOSI + touch DIN | Output; common data |
| GPIO13 | J1 pin 19 | DISP_SPI_MISO | Touch DO/MISO only | Input; only if confirmed touch IC is SPI |
| GPIO10 | J1 pin 16 | DISP28_CS | TFT 2.8 CS | Output; active level follows panel interface |
| GPIO9 | J1 pin 15 | DISP18_CS | TFT 1.8 CS | Output |
| GPIO8 | J1 pin 12 | TOUCH_CS | 2.8-inch touch controller CS | Output; only if touch controller is SPI |
| GPIO7 | J1 pin 7 | DISP28_DC | TFT 2.8 D/C | Output |
| GPIO6 | J1 pin 6 | DISP18_DC | TFT 1.8 A0/D-C | Output |
| GPIO5 | J1 pin 5 | DISP28_RST | TFT 2.8 RESET | Output |
| GPIO4 | J1 pin 4 | DISP18_RST | TFT 1.8 RESET | Output |
| GPIO21 | J3 pin 18 | DISP28_BL_CTRL | External backlight driver for TFT 2.8 | PWM/control only; do not drive LED current directly |
| GPIO47 | J3 pin 17 | DISP18_BL_CTRL | External backlight driver for TFT 1.8 | PWM/control only; do not drive LED current directly |
| GPIO2 | J3 pin 5 | TOUCH_IRQ | 2.8-inch touch IRQ | Input; optional if board exposes IRQ |
| GPIO14 | J1 pin 20 | MOSFET_1_TRIG | D4184 module 1 J1 TRIG/PWM | Output; one control channel |
| GPIO15 | J1 pin 8 | MOSFET_2_TRIG | D4184 module 2 J1 TRIG/PWM | Output; one control channel |
| GPIO16 | J1 pin 9 | MOSFET_3_TRIG | D4184 module 3 J1 TRIG/PWM | Output; one control channel |
| GPIO17 | J1 pin 10 | RGB_DATA_A | 74AHCT125 channel A input → WS2812B chain A DIN | Output; 5 V level buffer recommended |
| GPIO18 | J1 pin 11 | RGB_DATA_B | 74AHCT125 channel B input → WS2812B chain B DIN | Output; 5 V level buffer recommended |
| GPIO1 | J3 pin 4 | ACS712_ADC | Conditioned ACS712 OUT signal | ADC1_CH0 input; ADC conditioning required before connection |

This uses all 19 signals in the conservative candidate pool; there is no spare GPIO under this allocation. GPIO2 can be reclaimed only if the confirmed touch module has no IRQ output or the selected driver does not use it. GPIO13/8 are conditional on an SPI touch IC; if the actual touch IC is I2C or uses another interface, revise the map before wiring.

### Display signal wiring by module

**TFT 1.8-inch — known 8-pin header from owner photo**

| 1.8-inch TFT label | Connect to |
|---|---|
| LED | Backlight driver input controlled by GPIO47 / DISP18_BL_CTRL |
| SCK | GPIO12 / DISP_SPI_SCLK |
| SDA | GPIO11 / DISP_SPI_MOSI (SPI data, not I2C SDA) |
| A0 | GPIO6 / DISP18_DC |
| RESET | GPIO4 / DISP18_RST |
| CS | GPIO9 / DISP18_CS |
| GND | Common logic ground; ESP32 GND reference |
| VCC | ESP32 3V3 rail only after module VCC range and total 3V3 current are verified |

**TFT 2.8-inch — connect by function, not assumed header order**

| Module signal (identify from actual rear silk/header) | Connect to |
|---|---|
| SCK / CLK | GPIO12 / DISP_SPI_SCLK |
| MOSI / SDA / DIN | GPIO11 / DISP_SPI_MOSI |
| MISO / SDO | GPIO13 only if required by touch/panel |
| TFT_CS | GPIO10 / DISP28_CS |
| TFT_DC / D-C | GPIO7 / DISP28_DC |
| TFT_RST / RESET | GPIO5 / DISP28_RST |
| TFT_LED / BL | External backlight driver; control GPIO21 |
| GND | Common logic ground |
| VCC | ESP32 3V3 rail only after module VCC range and total 3V3 current are verified |
| T_CS | GPIO8 / TOUCH_CS, if SPI touch |
| T_DO / T_MISO | GPIO13 / DISP_SPI_MISO, if SPI touch |
| T_DIN / T_MOSI | GPIO11 / DISP_SPI_MOSI, if SPI touch |
| T_CLK | GPIO12 / DISP_SPI_SCLK, if SPI touch |
| T_IRQ | GPIO2 / TOUCH_IRQ, if exposed and used |

The 1.8-inch display is write-only on its visible main header; do not connect a MISO line to the unused SD pads. Both microSD interfaces remain unused.

### D4184 control wiring

| ESP32 signal | D4184 module J1 signal pad |
|---|---|
| GPIO14 / MOSFET_1_TRIG | TRIG/PWM on module 1 |
| GPIO15 / MOSFET_2_TRIG | TRIG/PWM on module 2 |
| GPIO16 / MOSFET_3_TRIG | TRIG/PWM on module 3 |
| ESP32 common GND | GND on all three module J1 signal headers |

Use one independent TRIG/PWM wire per module. The visible paired/solderable J1 pad options are treated as duplicate connections for the same control nets, not separate input channels. Inspect the exact module's underside/silkscreen to confirm the pad position and signal polarity. Leave both screw-terminal blocks unconnected until their VIN/OUT and polarity labels are verified from the rear/underside. Do not connect the module screw terminals to 5 V merely because the signal header is connected to the 5 V peripheral ground bus. The screw-terminal power path must match the actual load's approved supply rail.

### WS2812B and logic buffer wiring

Use a 5 V 74AHCT125 (or suitable 5 V AHCT/HCT buffer) as a two-channel data-level interface unless the exact WS2812B revision's datasheet guarantees 3.3 V VIH.

| ESP32 / power net | Buffer / LED destination |
|---|---|
| GPIO17 / RGB_DATA_A | 74AHCT125 A input → A output → series resistor near chain → WS2812B chain A DIN |
| GPIO18 / RGB_DATA_B | 74AHCT125 B input → B output → series resistor near chain → WS2812B chain B DIN |
| +5V_STEPDOWN | 74AHCT125 VCC and WS2812B chain A/B VDD |
| Common GND | 74AHCT125 GND and both WS2812B grounds |
| 74AHCT125 /OE | GND (enabled), subject to exact IC pinout |
| Decoupling | 100 nF local ceramic between buffer VCC and GND; LED bulk capacitance and data-series resistor values to follow the exact strip/manufacturer guidance |

The two WS2812B chains receive independent streams; a common 5 V supply does not merge their data signals. Pixel count, strip revision and maximum current must be known before selecting the 5 V converter, fuse, wire, connector or injection points.

### ACS712 connection and safety boundary

- Power ACS712 module VCC from the regulated +5V_STEPDOWN bus and its GND from the common signal reference, only after confirming the exact module pinout.
- Connect module OUT to GPIO1 (ADC1_CH0) only through a reviewed voltage-conditioning circuit. Do not connect a 5 V-powered ACS712 analog output directly to ESP32-S3 GPIO/ADC.
- This pin assignment reserves an ADC input only. The sensor's high-current screw-terminal location (whole input, Peltier branch, or another branch) remains undecided; do not insert it into a power path until that measurement target and conductor/fuse rating are defined.
- ADC calibration, filtering, sensor offset and current scale require measured validation.

### Proposed ground and power distribution

**Common reference:** Join the ESP32 GND, both TFT GNDs, 5 V step-down negative, WS2812B grounds, 74AHCT125 GND, ACS712 GND and each D4184 signal GND at a deliberately planned low-voltage common-reference/star point. Keep high-current Peltier/pump/fan return currents in their own appropriately sized power distribution conductors; do not route load return current through the ESP32 ground lead or logic-board traces.

**Screen supply (owner preference, conditional):**
- TFT 2.8 VCC → ESP32 DevKitC-1 3V3 header J1 pin 1.
- TFT 1.8 VCC → ESP32 DevKitC-1 3V3 header J1 pin 2.
- Each TFT GND → common GND.
- This is allowed only if the exact module documentation/inspection confirms the VCC input range includes 3.3 V and the combined panel/touch/backlight load stays within the board 3V3 regulator's available current with margin. The 3.3 V logic interface does not by itself prove the module VCC range or power consumption. Backlight current must be measured/documented and controlled using the external driver outputs above; do not route backlight current directly through a GPIO.

**Screen power header connections (conditional):**
- TFT 2.8 VCC → DevKitC-1 3V3 J1 pin 1; TFT 2.8 GND → DevKitC-1 GND J1 pin 22.
- TFT 1.8 VCC → DevKitC-1 3V3 J1 pin 2; TFT 1.8 GND → DevKitC-1 GND J3 pin 1.
- J1 pin 1 and pin 2 are the same 3V3 rail, not two separate regulators or independent current budgets. Connecting one screen to each header pin does not double the available 3V3 current. These GND pins are the same board ground network; the +5V_STEPDOWN negative, both TFT grounds and all peripheral signal grounds must share the planned common reference.
- Only use the 3V3 VCC routes after verifying the two display modules explicitly accept 3.3 V and combined display/touch current is within the 3V3 regulator's available budget. Otherwise stop and redesign the display supply rail; do not substitute 5 V at TFT logic pins.

**5 V step-down peripheral bus (not USB VBUS):**
- +5V_STEPDOWN → WS2812B A/B VDD, 74AHCT125 VCC and ACS712 VCC (after verifying each module's pinout/rating).
- +5V_STEPDOWN GND → common GND.
- The 5 V bus may also power the ESP32 5V header J1 pin 21 for standalone operation only if this is the single selected board power source.
- Do not connect +5V_STEPDOWN to ESP32 5V/J1 pin 21 while USB is simultaneously supplying board power unless a verified power-ORing/isolation arrangement prevents source contention/backfeed. For USB programming, use USB as the board source and keep the external 5 V peripheral bus positive isolated from the ESP32 5V pin; GND may remain common. For standalone operation, use the regulated 5 V step-down at J1 pin 21 and do not allow USB VBUS to be a second source.
- The D4184 load screw terminals are not a generic 5 V logic input. Feed each switched load from its own separately approved load rail after terminal mapping and load ratings are verified.

### Before first power-on

1. Inspect the ESP32 module shield text and PCB revision; verify J1/J3 labels and orientation against the selected official board guide.
2. Inspect the 2.8-inch TFT/touch rear labels and identify the touch IC/interface, pin order, logic level, VCC range and backlight circuit.
3. Inspect both faces of every D4184 board; confirm J1 GND/TRIG/PWM pad location, screw-terminal VIN/OUT order, active level and current/thermal limits.
4. Confirm both TFT VCC ranges and measure/obtain each module's peak current, including backlights, before using the ESP32 3V3 rail.
5. Identify ACS712 exact IC/module revision, confirm OUT range and complete/calibrate the ADC conditioning stage.
6. Identify WS2812B strip revision and pixel count; size 5 V bus, fuse, wiring, injection and data buffer accordingly.
7. Verify common-ground strategy, branch protection, default-OFF control states and load-specific driver/protection before energizing anything.

No physical test, firmware change, GPIO measurement, or board connection was performed by this documentation update.

### Official board references

- [Espressif ESP32-S3-DevKitC-1 v1.1 User Guide — J1/J3 header tables, board power options and RGB LED pin](https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide_v1.1.html)
- [Espressif ESP32-S3-DevKitC-1 v1.0 User Guide — J1/J3 header tables and legacy board revision](https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32s3/esp32-s3-devkitc-1/user_guide_v1.0.html)
- [Espressif ESP32-S3 GPIO ADC reference](https://documentation.espressif.com/projects/esp-hardware-design-guidelines/en/latest/esp32s3/schematic-checklist.html)


## ACS712 whole-main-bus sensing and protection wiring — 2026-12-10

The owner intends to place the ACS712 20 A module after the main CC/CV buck so it measures the combined current consumed by every downstream branch. This is a valid measurement location only when every branch positive is fed from the distribution bus after the sensor and the actual breakout board's continuous-current/thermal capability is verified.

### Primary current path (series connection)

`MAIN_BUCK_OUT+ → F_MAIN → ACS712 IP+ → ACS712 IP− → MAIN_POSITIVE_DISTRIBUTION → branch fuses → loads/converters`

- The ACS712 primary current terminals (module's two power screw terminals, corresponding to IC IP+ and IP−) must carry the complete downstream positive-bus current in series.
- The main buck negative returns to the common power-distribution return/star point. It does not pass through the ACS712 primary current path.
- Place F_MAIN close to the buck positive output before the sensor/distribution harness. Put one appropriately rated fuse at the source of every branch after the sensor.
- A 20 A sensor is not a 20 A fuse, current limiter or circuit breaker. The sensor only reports current; it does not disconnect power.
- The IC variant's ±20 A range and typical 100 mV/A sensitivity do not prove the generic breakout board, screw terminals, PCB copper, solder or wire can carry 20 A continuously. Inspect the exact PCB/current path and verify temperature rise under the actual intended continuous bus current.

### Signal side and GPIO1 ADC network

| Module pin | Connection |
|---|---|
| ACS712 VCC | +5V_LOGIC, regulated 5 V (not the 13 V main bus) |
| ACS712 GND | ESP32 common signal GND |
| ACS712 OUT | 10 kΩ (1%) series/top resistor → ADC_NODE |
| ADC_NODE | GPIO1 / ADC1_CH0 |
| ADC_NODE → GND | 9.1 kΩ (1%) bottom resistor |
| ADC_NODE → GND | 100 nF ceramic filter capacitor placed near ESP32 GPIO1 |

This is a candidate divider for a plain ACS712-20A output module: scale factor ≈0.476. Nominal 0 A output at 2.5 V becomes about 1.19 V at ADC_NODE. A nominal ±20 A output span around 0.5–4.5 V becomes approximately 0.24–2.14 V. The equivalent current sensitivity at the ADC node is about 47.6 mV/A. Calibrate the zero-current offset and scale against a trusted ammeter; exact sensor-board filtering/amplification must be inspected before adopting these values.

Espressif's ESP32-S3 schematic checklist lists GPIO1 as ADC1_CH0, recommends a 0.1 μF capacitor from the ADC pin to GND, recommends ADC1, and requires ADC GPIO voltage to be ≤1.4 V or ≥2.0 V for the first 5 ms of chip startup. With the loads hardware-held OFF and ACS output near VCC/2, this divider keeps the nominal zero-current ADC input below 1.4 V even at the ACS712 upper supply tolerance. Verify the real power-up waveform; add delayed analog power/connect circuitry if the actual module output enters the forbidden startup band.

Do not connect raw ACS712 OUT directly to GPIO1. If the module contains a built-in divider, op-amp, output filter or other conditioning, recalculate from its exact schematic rather than stacking another divider without analysis.

### Two WS2812B data-path protection parts

- RGB_DATA_A and RGB_DATA_B remain on GPIO17 and GPIO18, each feeding its own input channel of a 5 V 74AHCT125/compatible buffer.
- Fit one 300–500 Ω series resistor (330 Ω nominal candidate) in each buffered data line near the first pixel DIN.
- Fit a 500–1000 μF bulk capacitor across +5V_LED and GND at each LED supply entry, voltage rating above the 5 V rail with margin; follow exact strip vendor guidance.
- Buffer VCC and local 100 nF decoupling go to +5V_LED. Buffer ground and both LED grounds join the common reference.
- Keep +5V_LED load supply separate from +5V_LOGIC. Do not parallel converter outputs. Power the LED strip from its own fused +5 V branch, never from ESP32 GPIO.

### MOSFET trigger default state

The three D4184 control signals remain GPIO14/GPIO15/GPIO16, one TRIG/PWM per module. Check the exact module input circuit first. If active-high and no adequate onboard pull-down exists, add a 10 kΩ pull-down from each TRIG/PWM input to signal GND so each power stage defaults OFF while the ESP32 pin is high-impedance. A small series resistor may be considered after the trigger input current/threshold has been verified. Do not duplicate onboard resistors blindly.

No numerical fuse, TVS, cable gauge, MOSFET terminal connection, motor clamp or ACS712 module-current approval is created by this pinout note. See [POWER_TREE.md](../power/POWER_TREE.md) for the branch/fuse and safety architecture.


## Current owner decision — Dual SPI + hybrid built-in SD — 2026-12-10

The owner selected two independent hardware SPI buses:
- SPI2 / FSPI: 2.8-inch ST7789, touchscreen, and built-in microSD socket on the 2.8-inch TFT PCB.
- SPI3 / HSPI: 1.8-inch ST7735 only.
- The 2.8-inch board's four built-in SD breakout pads receive individual wires: SD_SCK → GPIO12, SD_MOSI → GPIO11, SD_MISO → GPIO13, SD_CS → GPIO2. The SCK/MOSI/MISO nets share GPIO with the upper TFT/touch bus; only SD_CS is dedicated.
- Upper TFT: CS GPIO10, DC GPIO7, RESET GPIO5; touch T_CS GPIO8, T_IRQ GPIO39; upper bus SCK/MOSI/MISO GPIO12/11/13.
- Lower TFT: CS GPIO9, A0 GPIO6, RESET GPIO4; SPI3 SCK/MOSI GPIO40/41.
- Three D4184 controls: GPIO14/15/16 for Peltier/Fan/Pump.
- ACS712 conditioned analog output: GPIO1 / ADC1_CH0.
- Two RGB data outputs: GPIO17/18 through two 5 V AHCT/HCT buffer channels.
- Total 20 unique GPIOs allocated. Candidate spare GPIOs: GPIO21, GPIO42, GPIO47, subject to exact board revision and electrical verification.

The owner requests hybrid storage: when a valid card is present in the 2.8-inch TFT's built-in slot, media assets may load from SD; when absent or unreadable, firmware should continue using internal Flash fallback assets. SD card presence must not gate UI, local web control or OTA startup. The 1.8-inch board's SD slot is unused.

The owner-selected TFT backlight arrangement is fixed brightness: both LED pins to the 3V3 junction, with no PWM. This is conditional on confirming each module's 3.3 V LED/backlight input and combined current draw. J1-1 and J1-2 are one shared 3V3 rail, not independent supplies.

GPIO13 is shared by touch T_DO and SD_MISO. The exact touch-controller and SD module behavior must ensure the non-selected device releases MISO; firmware must exclusively select T_CS or SD_CS. If not, add bus isolation before operating both.

The initial bench firmware draft for this discussion uses only the 2.8-inch ST7789, with SD, touch, lower display and all actuators intentionally uninitialized. It starts a local Wi-Fi SoftAP, web UI and local OTA upload endpoint. This draft is provided as a local .ino download, not committed as firmware source, and has not been compiled or physically tested. GitHub Online OTA remains a required product path but is not activated in the first local test sketch until the verified Release asset/manifest and station-Wi-Fi configuration are established.

No physical soldering, power-on, flashing, GPIO measurement or electrical safety approval is claimed. Exact module suffix, VCC/backlight current, touch-controller behavior, D4184 variants, ACS712 breakout conditioning, fuse ratings and load supply limits remain verification gates.

