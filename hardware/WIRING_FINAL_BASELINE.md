# LOGOS S10 — Final Owner-Selected Wiring Baseline

**Revision date:** 2026-12-10  
**Status:** OWNER-SELECTED LOGICAL WIRING BASELINE — DESIGN CONFIGURATION RECORDED; PHYSICAL VERIFICATION AND POWER APPROVAL PENDING  
**Controller:** ESP32-S3 DevKitC-1 N16R8 (owner-reported; exact module suffix and PCB revision unverified)  
**Architecture:** Dual SPI + hybrid storage; separated LED and logic 5 V rails; whole-bus ACS712 current measurement  
**External JTAG:** Not used in the selected configuration

> This document consolidates the current owner-selected wiring decisions in one durable place. “Final” means the logical pin map and intended routing have been recorded as the current project baseline. It does **not** mean every module identity, solder joint, rating, fuse value, power rail or physical connection has been verified or approved for energization.

## 1. Canonical source of truth and precedence

This is the first document to read when planning physical wiring. Detailed records remain in their subject-specific documents:

- [Dual-SPI display and peripheral pin wiring](pinout/DUAL_SPI_HYBRID_WIRING.md) — exact J1/J3 pin table, each TFT header, SD breakout pads and GPIO map.
- [Pinout Register](pinout/PINOUT_REGISTER.md) — GPIO exclusions, alternate functions and historical architecture decisions.
- [Power Tree](power/POWER_TREE.md) — power source, bus, branch fuses, ACS712 placement, converter and protection requirements.
- [Component Register](components/COMPONENT_REGISTER.md) — owner-selected parts, quantities, ratings and evidence status.
- [Hardware Baseline](../docs/requirements/HARDWARE_BASELINE.md) — board identity and hardware evidence.
- [TFT 2.8-inch / XPT2046 firmware review](../docs/research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md) — touch-controller identification and first bench firmware constraints.

This baseline supersedes older historical notes where they conflict with the current owner-selected topology: no-SD assumptions, single/shared SPI architecture, preliminary unallocated GPIO estimates and the earlier single +5V_STEPDOWN proposal. Those older sections are retained as history, not as current wiring instructions.

## 2. Selected architecture

1. **Upper bus — SPI2 / FSPI:** 2.8-inch, 240 × 320 TFT (owner-reported ST7789), its SPI touchscreen, and the built-in microSD socket on that TFT PCB.
2. **Lower bus — SPI3 / HSPI:** 1.8-inch, 128 × 160 TFT (owner-reported ST7735) only.
3. **Hybrid media storage:** use the built-in 2.8-inch SD socket when a valid card is available; use internal Flash/FFat assets when the card is absent or cannot be mounted. The 1.8-inch TFT's SD slot remains unused. Missing SD must not prevent TFT UI, local Wi-Fi or OTA from starting.
4. **Touch and SD share upper-bus MISO:** GPIO13 is wired to touch T_DO and the 2.8-inch SD_MISO breakout pad. Firmware must select only one peripheral at a time. The deselected peripheral must release MISO to high impedance; otherwise add bus isolation before enabling both.
5. **Power domains:** main load bus, +5V_LED, +5V_LOGIC and the ESP32 3V3 rail are distinct roles. +5V_LED and +5V_LOGIC positives must never be paralleled; their planned grounds share a deliberate common reference/star strategy.
6. **Fixed display backlight preference:** the owner selected fixed brightness, with both TFT LED inputs routed to the 3V3 junction and no PWM. This connection remains conditional on each module's actual backlight circuit, input rating and current demand.

## 3. Final selected GPIO and J1/J3 allocation

Header positions refer to the Espressif ESP32-S3-DevKitC-1 J1/J3 reference. Confirm the physical board orientation, module shield marking and exact PCB revision before soldering.

| GPIO | Header | Final selected signal / use | Connection notes |
|---:|---|---|---|
| GPIO1 | J3-4 | ACS712 analog measurement | ADC1_CH0; use only through the reviewed divider/filter candidate below |
| GPIO2 | J3-5 | 2.8-inch built-in SD_CS | Dedicated active-low SD chip-select |
| GPIO4 | J1-4 | 1.8-inch TFT RESET | SPI3 / lower display |
| GPIO5 | J1-5 | 2.8-inch TFT RESET | SPI2 / upper display |
| GPIO6 | J1-6 | 1.8-inch TFT A0 / D-C | SPI3 / lower display |
| GPIO7 | J1-7 | 2.8-inch TFT DC | SPI2 / upper display |
| GPIO8 | J1-12 | Touch T_CS | Dedicated active-low touch chip-select |
| GPIO9 | J1-15 | 1.8-inch TFT CS | SPI3 / lower display |
| GPIO10 | J1-16 | 2.8-inch TFT CS | SPI2 / upper display |
| GPIO11 | J1-17 | SPI2 MOSI | Shared: 2.8-inch TFT SDI, touch T_DIN, SD_MOSI pad |
| GPIO12 | J1-18 | SPI2 SCK | Shared: 2.8-inch TFT SCK, touch T_CLK, SD_SCK pad |
| GPIO13 | J1-19 | SPI2 MISO | Shared: touch T_DO and SD_MISO pad; inactive devices must tri-state |
| GPIO14 | J1-20 | D4184 #1 control | Peltier control/enable role; not a TEC current regulator |
| GPIO15 | J1-8 | D4184 #2 control | Fan control; fan-specific control compatibility must be verified |
| GPIO16 | J1-9 | D4184 #3 control | Pump-pair control |
| GPIO17 | J1-10 | WS2812B RGB A data | Through 74AHCT125 channel and series resistor |
| GPIO18 | J1-11 | WS2812B RGB B data | Through separate 74AHCT125 channel and series resistor |
| GPIO39 | J3-9 | Touch T_IRQ | External pad-JTAG not used; touch IRQ pin/polarity to be confirmed |
| GPIO40 | J3-8 | SPI3 SCK | 1.8-inch ST7735 |
| GPIO41 | J3-7 | SPI3 MOSI | 1.8-inch ST7735 |

**Total: 20 unique GPIOs allocated.** Candidate spare GPIOs are GPIO21, GPIO42 and GPIO47, subject to exact board revision, header exposure and electrical suitability. These are candidates, not blanket approval for any particular peripheral.

### Reserved / excluded pins

| GPIO | Reason | Rule |
|---|---|---|
| GPIO0, GPIO3, GPIO45, GPIO46 | ESP32-S3 strapping functions | Keep unallocated to avoid boot, download, JTAG-source or VDD_SPI strap effects |
| GPIO33–GPIO37 | Octal Flash/PSRAM family restrictions; GPIO35–37 are internal-memory signals on the cited DevKitC-1 variant | Treat as unavailable until exact module documentation proves otherwise |
| GPIO19 / GPIO20 | Native USB D− / D+ | Preserve for USB functions |
| GPIO43 / GPIO44 | UART0 / USB-to-UART programming and diagnostics | Preserve |
| GPIO38 / GPIO48 | Onboard RGB LED mapping differs by DevKitC-1 revision | Reserve both until the actual PCB revision/net is identified |
| GPIO39–GPIO42 | Pad-JTAG alternate function | External JTAG is not used in this design; GPIO39–41 are assigned above and GPIO42 remains a candidate spare |

## 4. 2.8-inch TFT, touch and SD wiring — SPI2 / FSPI

### 2.8-inch TFT main header

| TFT board label | Connection |
|---|---|
| VCC | ESP32 3V3 distribution junction, only after the module's VCC range and combined current demand are verified |
| GND | Common low-voltage logic GND |
| LED | 3V3 distribution junction for fixed brightness, only after backlight input/current is verified |
| CS | GPIO10 / J1-16 |
| RESET | GPIO5 / J1-5 |
| DC | GPIO7 / J1-7 |
| SCK | GPIO12 / J1-18 |
| SDI / MOSI | GPIO11 / J1-17 |
| SDO / TFSD0 | Not connected in the selected wiring |
| T_CLK | GPIO12 / J1-18 |
| T_CS | GPIO8 / J1-12 |
| T_DIN | GPIO11 / J1-17 |
| T_DO / MISO | GPIO13 / J1-19 |
| T_IRQ | GPIO39 / J3-9 |

The supplied close-up of the touch IC appears to read **XPT2046**, but this remains a photo-based identification, not a confirmed module BOM or matched datasheet. Treat XPT2046 as the implementation target only while the actual marking/interface remains consistent. Touch requires SPI MISO; do not leave GPIO13 disconnected.

### Four built-in SD breakout pads on the 2.8-inch PCB

| SD breakout pad | Connection |
|---|---|
| SD_SCK | GPIO12 / J1-18 |
| SD_MOSI | GPIO11 / J1-17 |
| SD_MISO | GPIO13 / J1-19 |
| SD_CS | GPIO2 / J3-5 |

Each breakout pad receives its own wire. SCK/MOSI/MISO share the upper SPI2 signal nets; SD_CS is dedicated. The 1.8-inch TFT SD slot and pads are not connected.

**SPI ownership rules:** TFT_CS GPIO10, TOUCH_CS GPIO8 and SD_CS GPIO2 must all default HIGH. Only the intended device may be selected at a time. Serialize all display, touch and SD transactions. Before enabling SD, verify that the non-selected touch controller and SD device each release MISO to high impedance; add isolation if they do not.

## 5. 1.8-inch TFT wiring — SPI3 / HSPI

| TFT board label | Connection |
|---|---|
| VCC | ESP32 3V3 distribution junction, conditional on module VCC/current verification |
| GND | Common low-voltage logic GND |
| LED | 3V3 distribution junction for fixed brightness, conditional on backlight verification |
| SCK | GPIO40 / J3-8 |
| SDA / MOSI | GPIO41 / J3-7 |
| A0 / D-C | GPIO6 / J1-6 |
| RESET | GPIO4 / J1-4 |
| CS | GPIO9 / J1-15 |

The visible main header is write-only for this selected display use; no MISO connection is required. Its microSD socket/pads remain unused. Do not interpret the SPI header's SDA label as I²C SDA or its A0 label as an ADC input.

## 6. Three D4184-style MOSFET control connections

| Module | ESP32 control | Header | Assigned role |
|---|---|---|---|
| D4184 #1 | GPIO14 | J1-20 | Peltier control/enable role |
| D4184 #2 | GPIO15 | J1-8 | Fan control |
| D4184 #3 | GPIO16 | J1-9 | Pump-pair control |

Each board has one independent TRIG/PWM input and one signal GND reference. Connect all three signal grounds to the planned common logic reference. Do not count the two visible D4184 packages on a board as two independent controller channels.

The exact board underside, screw-terminal VIN/OUT order, active trigger polarity, onboard pull-down, current/thermal capacity and PWM envelope remain unverified. Do not wire load screw terminals from the front-side photo alone.

A D4184 board is a switch, not a Peltier current regulator. The Peltier branch must use a properly rated current-controlled power stage and independent temperature/flow interlocks. Use each D4184 only where the exact load/driver topology is proven compatible.

If the verified module is active-high and has no adequate onboard pull-down, add a 10 kΩ TRIG-to-GND pull-down for default-OFF behavior. Do not duplicate onboard components blindly.

## 7. ACS712 whole-bus measurement wiring

### Primary current path

`MAIN_BUCK_OUT+ → F_MAIN → ACS712 IP+ → ACS712 IP− → MAIN_POSITIVE_DISTRIBUTION → individual branch fuses`

- The ACS712 primary terminals are in series with the main positive bus so the module can measure all downstream branch input current.
- Every branch positive must originate downstream of the ACS712.
- The main buck negative returns to the planned power return/star point; it does not pass through the ACS712 primary conductor.
- The ACS712 is a measurement device, not a fuse, breaker or current limiter.
- Verify the exact breakout's copper, terminal, solder and continuous-current/thermal capacity before using it as the permanent main-bus conductor.

### Signal-side candidate network

| ACS712 signal | Connection |
|---|---|
| VCC | +5V_LOGIC, after exact module rating verification |
| GND | Common ESP32 signal GND |
| OUT | 10 kΩ (1%) top/series resistor → ADC_NODE |
| ADC_NODE | GPIO1 / J3-4 / ADC1_CH0 |
| ADC_NODE → GND | 9.1 kΩ (1%) bottom resistor |
| ADC_NODE → GND | 100 nF filter capacitor near ESP32 |

The proposed divider ratio is approximately 0.476. For a plain 5 V ACS712-20A output, nominal 2.5 V zero-current output scales to about 1.19 V at ADC_NODE; a nominal 0.5–4.5 V output range scales to about 0.24–2.14 V. These are calculations, not calibrated measurements. Inspect the exact breakout first: if it already has a divider, amplifier or conditioning network, recalculate rather than stacking another divider. Never connect raw 5 V-class OUT directly to GPIO1. Verify the ESP32-S3 ADC first-5-ms startup voltage constraint with the actual power sequence.

## 8. Two WS2812B data paths

| Signal | Connection |
|---|---|
| RGB A data | GPIO17 / J1-10 → 74AHCT125 channel 1 → 330 Ω nominal series resistor → chain A DIN |
| RGB B data | GPIO18 / J1-11 → 74AHCT125 channel 2 → 330 Ω nominal series resistor → chain B DIN |
| Buffer VCC | +5V_LED |
| Buffer GND | Common low-voltage GND |
| Buffer /1OE and /2OE | GND (enabled), after confirming the exact IC pinout |
| LED VDD | +5V_LED, fused branch |
| LED GND | Common planned reference |

74AHCT125 reference connections for the two used channels: pin 14 → +5V_LED; pin 7 → GND; pin 1 (/1OE) → GND; pin 2 (1A) ← GPIO17; pin 3 (1Y) → 330 Ω → DIN A; pin 4 (/2OE) → GND; pin 5 (2A) ← GPIO18; pin 6 (2Y) → 330 Ω → DIN B. Fit 100 nF local decoupling between pins 14 and 7. Keep unused channel inputs/enables at defined logic levels.

Fit 500–1000 μF bulk capacitance at each strip supply entry as a design candidate, with a voltage rating above the actual rail and correct polarity. Pixel count, strip revision, current budget, wire gauge, connector and injection points remain unselected.

## 9. Power distribution and return topology

### Main source and whole-bus path

`USB-C PD EPR source (28 V / 5 A target) → EPR-rated cable → PD EPR sink/decoy → CC/CV main buck → F_MAIN → ACS712 → MAIN_POSITIVE_DISTRIBUTION`

The 28 V / 5 A EPR target requires an EPR-capable source, sink/decoy and cable plus successful negotiation. Exact charger, decoy, cable and main buck identities remain unverified.

**Main-bus voltage status:** 12.0 V nominal remains the recommended design basis for owner-reported 12 V Peltier/fans. The owner's 13 V setpoint proposal is recorded historically but is **not approved** for direct application to those nominal 12 V loads. Final main-bus setpoint remains blocked on exact component datasheets and a complete power/protection review. Do not treat 13 V as approved or assume a generic D4184 protects a Peltier.

### Protected branch topology

| Branch | Intended wiring topology | Current design boundary |
|---|---|---|
| TEC / Peltier | MAIN_POSITIVE_DISTRIBUTION → F_TEC → dedicated current-controlled TEC power stage with hardware enable/interlock → Peltier | Peltier current stage and independent hot-side over-temperature / verified-flow shutdown required; exact stage not selected |
| Fans | MAIN_POSITIVE_DISTRIBUTION → F_FAN → suitable nominal 12 V fan supply/control → fan-specific switch/control → two fans | Exact fan model and wire count unknown; 4-wire PWM fans retain rated supply and use their control input |
| Pump pair | MAIN_POSITIVE_DISTRIBUTION → F_PUMP_IN → MP2315 #1 candidate set to 9 V → F_PUMP_OUT → D4184 #3 → two 12 V nominal pumps in hydraulic parallel | 9 V is owner-selected reduced-voltage intent, not the pump's rating; verify dual startup, current, flow and temperature under final loop head |
| RGB LEDs | MAIN_POSITIVE_DISTRIBUTION → F_RGB_IN → separate 5 V LED buck (+5V_LED) → F_RGB_OUT → two WS2812B chains | 74AHCT125 powered from +5V_LED; pixel count and maximum current must be measured/identified |
| Logic | MAIN_POSITIVE_DISTRIBUTION → F_LOGIC_IN → separate 5 V logic buck (+5V_LOGIC) → ESP32 5V input in standalone mode and ACS712 signal VCC | Do not feed external 5 V to ESP32 5V while USB VBUS also powers the board unless verified power-OR/isolation is installed |
| TFT supply | ESP32 DevKitC-1 3V3 rail → both TFT VCC inputs and fixed-backlight LED inputs, only if each actual module supports it | J1-1 and J1-2 are the same 3V3 rail, not separate regulators. Combined panel/touch/backlight current must fit regulator budget with margin |

### Grounds and physical routing

- Use a deliberate common low-voltage reference/star junction for ESP32 GND, TFT grounds, touch/SD grounds through the 2.8-inch PCB, +5V_LED negative, +5V_LOGIC negative, 74AHCT125 GND, ACS712 signal GND and the three D4184 signal grounds.
- High-current Peltier, fan and pump return currents must use appropriately sized power-return conductors to the power distribution return. Do not route them through ESP32 GND leads, thin display wires, SPI returns or logic PCB traces.
- Route high-current power/return conductors separately from SPI, ADC and WS2812B data wiring. Use short signal references and sensible local decoupling.
- Never parallel +5V_LED and +5V_LOGIC positive outputs. Their planned grounds share a common reference.
- While programming from USB, use USB as the ESP32 board supply and keep external +5V_LOGIC positive isolated from the ESP32 5V header. For standalone use, select the regulated +5V_LOGIC rail as the single board source and prevent USB VBUS from becoming a second source unless verified power isolation is present.
- Never power WS2812B pixels from ESP32 GPIO. Never connect 5 V logic directly to ESP32-S3 GPIO.

## 10. Protection and required passive parts

| Item | Current design status |
|---|---|
| F_MAIN + DC-rated holder | Required; numeric rating not selected |
| F_TEC, F_FAN, F_PUMP_IN, F_RGB_IN, F_LOGIC_IN | Required independent branch protection; numeric ratings not selected |
| F_PUMP_OUT / F_RGB_OUT and other converter output fuses | Add where load-side wiring/converter design requires them; values not selected |
| DC-rated master disconnect | Recommended; voltage/current/fault rating not selected |
| Main-bus TVS | Recommended after final voltage and transient envelope are measured; part not selected |
| Reverse-polarity protection / keyed connectors | Required design review; part/topology not selected |
| ACS divider 10 kΩ + 9.1 kΩ, both 1% | Candidate pending exact ACS712 breakout inspection |
| ACS ADC 100 nF capacitor | Recommended candidate near GPIO1 |
| 74AHCT125 two-channel buffer | Recommended conservative logic interface for two WS2812B paths |
| 2 × 330 Ω data resistors | Recommended nominal value in each buffered DIN path |
| 500–1000 μF LED bulk capacitors | Recommended candidate per LED supply entry |
| 100 nF local decoupling | Recommended at buffer and other modules per datasheet |
| Motor transient suppression | Must be designed for the exact brushed/brushless pump/fan topology; no arbitrary diode selection |
| Up to 3 × 10 kΩ D4184 input pull-downs | Conditional on active polarity and absence of adequate onboard pull-downs |
| D4184 input series resistance | Optional only after exact input circuit/threshold is inspected |

Numeric fuse values, conductor cross-sections, connector series, terminal blocks, TVS part numbers and motor suppressors are **NOT SELECTED**. Choose them from actual load/startup current, source limits, conductor/connector ratings, fault duty, voltage drop and thermal conditions. Do not use a solderless breadboard or Dupont leads for the main-current bus.

## 11. Physical identification and first-energization gates

The following remain NOT VERIFIED and must not be inferred from this document:

1. Exact ESP32-S3 module shield suffix (N16R8 vs N16R8V), board manufacturer and PCB revision; physical J1/J3 orientation.
2. Exact 2.8-inch TFT VCC range, SPI logic levels, LED/backlight circuit/current, touch IC marking and XPT2046 behavior.
3. Deselect/high-impedance MISO behavior of touch and SD before both are operated on GPIO13.
4. Exact 1.8-inch TFT VCC/backlight/current and actual ST7735 variant.
5. D4184 rear-side terminal mapping, PCB revision, MOSFET suffix, active trigger polarity, onboard pull-downs, current/thermal rating and PWM envelope.
6. Exact Peltier and fan model/datasheets; a suitable TEC current-controlled stage and fan-specific control method.
7. Exact pump part numbers, startup/run current, 9 V restart reliability, flow under real loop head and pump protection.
8. ACS712 breakout schematic/OUT range, terminal/PCB thermal capability and calibrated ADC response.
9. WS2812B exact revision, pixel count, maximum current, connector/wire and injection requirements.
10. Every fuse value, wire size, connector, TVS, reverse-polarity scheme, transient suppressor and protective cutoff.

**Do not energize the complete system or connect the Peltier until these gates, branch protection, coolant flow and independent thermal protections are verified.** The owner performs physical continuity, voltage/current measurement, ArduinoDroid compilation/flashing and all bench tests. This repository record does not claim soldering, power-on, flashing, GPIO measurement or physical safety approval.

## 12. Change-control rule

When a physical module identity, pin label, board revision, connector or operating rating is verified or changed, update the appropriate subject record and this baseline in the same documented change. Preserve old entries as superseded history; do not silently overwrite an unverified assumption with a guessed value. Firmware must follow this baseline but may not energize a load or imply electrical approval.

