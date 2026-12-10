# LOGOS S10 — TFT 2.8-inch, XPT2046, Open AP/OTA and Non-blocking Firmware Review

**Date:** 2026-12-10  
**Status:** SOURCE-INSPECTED / DESIGN PROPOSAL — implementation, compilation and hardware tests NOT RUN  
**Target under discussion:** Owner-selected ESP32-S3 DevKitC-1 N16R8; exact module suffix and PCB revision remain unverified.

## 1. Scope and source provenance

This review inspected the temporary, uncommitted test sketch `LOGOS_S10_TFT28_LOCAL_WIFI_TEST.ino` supplied in the current working session. The sketch is not present under the repository's `firmware/` tree and has not been compiled, flashed or physically tested. This note records a source-level review and implementation proposal; it does not certify the display wiring or power rail.

The rear-board close-up provided for the touch-controller marking appears to read **XPT2046**. Treat this as a visual identification pending a sharper image or manufacturer documentation for the exact TFT module. The board header exposes the conventional `T_CLK`, `T_CS`, `T_DIN`, `T_DO` and `T_IRQ` touch signals.

## 2. Findings in the temporary test sketch

| Area | Source-inspected state | Consequence |
|---|---|---|
| Wi-Fi AP | `WiFi.mode(WIFI_AP)`; `WiFi.softAP(AP_SSID, nullptr, ...)` | The current draft already creates an open AP without a passphrase. |
| Local OTA | `/update` routes directly to the firmware upload handlers; no authentication check is present | The current draft already permits unauthenticated local OTA uploads. |
| SPI MISO | `SPI.begin(TFT_SCK, -1, TFT_MOSI, TFT_CS)` | MISO is not routed, so the touch controller cannot return samples to the ESP32. |
| Touch chip select | `TOUCH_CS` is configured HIGH and kept deselected | The controller is never selected for a transaction. |
| Touch IRQ | `T_IRQ` is not configured or read | No pen-down/interrupt event is consumed. |
| Touch driver | No XPT2046 transaction, raw coordinate sampling, filtering or calibration exists | Touch is not merely disabled in the UI; its entire acquisition path is absent. |
| Display | Adafruit ST7789 uses hardware SPI; display SPI clock is set to 4 MHz | A conservative starting point exists, but wiring, mode, CS/DC/RESET and power still require bench isolation. |
| Main loop | No explicit `delay()` in `loop()`; drawing is gated by dirty state and animation work is periodic | The dashboard is not continuously redrawn in the static state. A steady brightness pulse is unlikely to be caused by repeated full-screen rendering. |
| Startup | Explicit delays remain in setup/reset sequencing | The application runtime can be cooperative, but the present startup path is not completely delay-free. |

**Primary defect explaining inactive touch:** the sketch intentionally omits MISO and does not implement an XPT2046 driver. It cannot report touch coordinates in its current form.

## 3. Touch-controller implementation proposal

The XPT2046 datasheet describes a serial resistive-touch controller with a separate active-low chip select and a PENIRQ output. Standard coordinate transactions use command bytes `0xD0` for X and `0x90` for Y; the PENIRQ output indicates contact. See the XPT2046 datasheet and the documented command/IRQ behavior in the references below.

Use the already recorded provisional upper SPI2/FSPI wiring:

| TFT/touch signal | ESP32-S3 candidate | Role |
|---|---:|---|
| `T_CLK` | GPIO12 / J1-18 | Shared SPI clock |
| `T_DIN` | GPIO11 / J1-17 | Shared SPI MOSI |
| `T_DO` | GPIO13 / J1-19 | Shared SPI MISO; **must be connected** |
| `T_CS` | GPIO8 / J1-12 | Dedicated active-low touch select |
| `T_IRQ` | GPIO39 / J3-9 | Touch interrupt candidate; confirm actual module polarity/pad continuity |
| TFT `CS` | GPIO10 / J1-16 | Dedicated display select |
| Built-in SD `SD_CS` | GPIO2 / J3-5 | Keep HIGH while SD is unused |

Initialize SPI with the real MISO GPIO13, not `-1`. Keep every inactive peripheral's CS HIGH and serialize bus ownership: the TFT and touch controller must never be selected at the same time. The built-in SD socket shares the MISO net in the current wiring record; only add SD use after confirming that each deselected peripheral releases MISO to high impedance. If it does not, add suitable isolation or keep that peripheral disconnected.

Implement touch acquisition as a bounded, non-blocking task:
1. Detect PENIRQ active-low (or poll the controller if the exact module's IRQ routing differs).
2. Assert T_CS LOW, perform an XPT2046 SPI transaction with a dedicated conservative SPI setting, then release T_CS HIGH.
3. Read several X and Y samples, reject obvious outliers and use a median/filtered value.
4. Convert raw 12-bit samples to screen coordinates using measured min/max calibration values for all four corners and the selected display rotation.
5. Persist calibration only after the user completes a deliberate calibration action; use NVS/Preferences with range and version validation.
6. Expose raw X/Y, touch-down state and calibrated X/Y in the local diagnostic page before connecting touch to UI actions.
7. Add press/release edge detection and debounce to avoid repeated activation while a finger is held.

Do not copy JE X FYZ's GPIO1/TTP223 implementation. JE X FYZ V7.3 uses a single digital touch input with a TTP223-style HIGH level and a 30 ms qualification/gesture state machine. LOGOS's photographed LCD touch controller appears to be XPT2046 and needs SPI transactions plus coordinate calibration. The reusable concept is the cooperative edge/debounce/gesture state machine, not the electrical driver or raw pin routine.

## 4. TFT signal-stability proposal

Retain the current 4 MHz display SPI clock as the first conservative baseline. Make the bus configuration explicit (SPI mode and bit order) and test at a lower display clock, such as 2 MHz, if pixels/lines/frames show corruption. Keep display and touch transactions separate with their own SPI settings and CS control. Verify the physical SCK, MOSI, MISO, CS, DC, RESET and ground continuity against the provisional wiring record before changing hardware.

Use dirty-region rendering: redraw the complete screen only when its view/state changes; update only changed widgets or animation regions on timed frames. Avoid clearing and repainting the full screen in every loop iteration. Keep network handlers and touch sampling bounded so one HTTP upload or UI action cannot starve other periodic tasks.

A visible whole-panel brightness modulation is a different symptom from data corruption:
- Whole backlight becomes dim/bright while the image remains stable: investigate the TFT LED/VCC rail, USB cable/source, 3V3 regulator margin, ground return and backlight input current. The sketch's static dashboard is not repeatedly repainted, so software rendering is not the leading explanation.
- Pixels/text/lines glitch while backlight intensity stays constant: investigate SPI signal integrity, shared-MISO contention, CS overlap, DC/RESET stability, SPI clock/mode and ground reference.

Firmware changes cannot compensate for an unstable supply or an electrically incompatible module. The TFT VCC/backlight ratings and combined current demand must be verified before approving the 3V3 supply path.

## 5. Open Wi-Fi and unauthenticated OTA decision

The temporary draft already uses an open AP and exposes the local upload route without authentication. The requested behavior is therefore already present in that snapshot; the next source revision should preserve it, not add a password or login.

This is an intentionally insecure bench configuration. Any nearby device able to join the AP may be able to replace the firmware. Use it only in a physically controlled, isolated test environment. Do not bridge the AP to a trusted LAN or leave the device unattended. This open-OTA setting is not suitable for a deployed product.

The local OTA page should display the AP SSID, device IP, upload state and a clear warning that no password/authentication is active. Preserve upload error handling, image-size checks, Update.end validation and safe restart behavior; an unauthenticated route must not mean unchecked or partial firmware writes.

## 6. Cooperative scheduler / no-delay design

Adopt JE X FYZ's general cooperative runtime pattern:
- no fixed `delay()` in the main `loop()`;
- each subsystem exposes a bounded `processXIfDue(nowMs)` / state-machine step;
- timed actions use wrap-safe `millis()` elapsed-time comparisons;
- touch, animation, telemetry, Wi-Fi/HTTP and OTA work are serviced in an explicit priority order;
- use dirty flags and incremental rendering;
- never wait synchronously for touch release, Wi-Fi connection or animation completion.

Replace explicit startup wait sequences with non-blocking reset/initialization state steps where the selected display driver permits it. **Do not promise literal zero-delay operation while retaining a driver whose initialization routine performs internal waits.** The realistic requirement is no blocking delays in the normal control loop and bounded, documented initialization. A fully asynchronous ST7789 initialization would require a driver/initialization sequence that supports it.

## 7. Proposed Code Full acceptance checks

- Exactly one sketch under `firmware/sketches/<SketchName>/<SketchName>.ino`; no Flutter/App changes.
- Open AP starts with no passphrase; local OTA page and POST route require no username/password and show the security warning.
- SPI initialization includes MISO GPIO13; TFT_CS, TOUCH_CS and SD_CS initialize inactive HIGH.
- XPT2046 diagnostic values change when the four screen corners are touched; raw and calibrated coordinates match the selected rotation after calibration.
- Touch single-press and release activate one UI action exactly once; holding a finger does not repeatedly trigger it.
- TFT test pattern remains stable at the baseline clock and at the lower-clock comparison; no MISO/CS overlap.
- Main `loop()` contains no fixed `delay()`; scheduled work uses `millis()`, bounded state steps and dirty-region rendering.
- Wi-Fi client connect/disconnect and OTA upload do not block touch acquisition or corrupt the display.
- All tests and a target compile are recorded against the exact source SHA. Physical touch, flicker, supply and display validation remain owner-operated bench tests and are not claimed by source checks.

## 8. Blockers and evidence boundary

- Exact ESP32-S3 module suffix and DevKitC-1 PCB revision are not physically verified.
- Framework/toolchain remains unselected in the repository's current Firmware authority, despite prior owner-reported Arduino build logs; Code Full must resolve the exact compile target before implementation.
- The XPT2046 marking is a photo-based identification, not a manufacturer-matched module BOM.
- Touch calibration bounds, rotation and IRQ behavior require owner-operated testing.
- TFT module VCC/backlight ratings, 3V3 rail margin, cable/ground quality and MISO high-impedance behavior are not bench-verified.
- No source compilation, flashing, display test, touch test, power measurement or physical operation was performed for this review.

## References

- Espressif, Arduino-ESP32 SPI API and custom pin routing: https://docs.espressif.com/projects/arduino-esp32/en/latest/libraries/spi.html
- Waveshare-hosted XPT2046 datasheet: https://files.waveshare.com/upload/9/98/XPT2046-EN.pdf
- Adafruit ST7789 class API, hardware SPI and init mode: https://adafruit.github.io/Adafruit-ST7735-Library/html/class_adafruit___s_t7789.html
- Adafruit SPITFT SPI clock configuration: https://adafruit.github.io/Adafruit-GFX-Library/html/class_adafruit___s_p_i_t_f_t.html
- JE X FYZ V7.3 reference source (cooperative scheduler and TTP223-style gesture processing only): https://github.com/TenzoNkz/JEXFYZ-App/blob/main/firmware/sketches/JEXFYZ-V7.3/JEXFYZ-V7.3.ino
- LOGOS S10 provisional pinout: https://github.com/TenzoNkz/Logos-S10-App/blob/main/hardware/pinout/DUAL_SPI_HYBRID_WIRING.md
