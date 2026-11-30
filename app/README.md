# LOGOS S10 ULTRA — Android UI Simulator

## Purpose and authority

A standalone Android UI simulator and interactive design reference for the LOGOS S10 ULTRA interface intended for later embedded TFT implementation. It lets the owner review the complete interface and exercise local control-state behavior before hardware integration. The Android application is not ESP32 firmware, is not deployed directly to either TFT, and is not a hardware-connected controller.

On 2026-11-30 the owner delegated the remaining App Template choices to Diskusi with “lakukan yang terbaik”. This document records the selected implementation baseline under that delegation. It does not approve any electrical, thermal, hydraulic, battery-temperature or physical operating limit.

## Selected product and architecture

- Native Android application using Kotlin and Jetpack Compose.
- Application ID: com.horizon.logoss10ultra.
- Standalone, offline, local-state simulator; no BLE, Wi-Fi, USB, serial, network, GPIO, sensor, Peltier, pump or fan connection.
- Portrait-oriented application with a fixed 360 dp master canvas.
- English-only UI: every visible label, value descriptor, status and accessibility string is in English. Indonesian or any second language is not included; no language selector or language switching is provided. Use a dark Frosted Liquid Glass visual system with charcoal, deep gray and black surfaces and restrained gold accents.
- The selected visual and copy baseline matches embedded requirement SYS-018 for the later TFT implementation.
- Brand lockup: LOGOS S10 ULTRA with the previously requested DEVELOPED BY HORIZON line in a compact treatment.
- Simulator data remains local and resets on process relaunch; no account, cloud, telemetry upload or persistent device state.

## UI template

### Control surface

This is the Android prototype of the later 2.8-inch primary touchscreen. Use one compact, vertically scrollable control dashboard. Preserve the same component order and logical geometry across supported widths; do not reflow into new columns or reorder controls.

1. Compact brand header with one small SIM indicator.
2. Manual / Adaptive mode selector.
3. Primary Peltier card with master ON/OFF, a fixed-voltage indicator without a numeric voltage, and Peltier Output from 0–100% in 10-point steps.
4. Separate Pump and Fan cards, each with local ON/OFF and 10-point speed controls.
5. Read-only 1.8-inch status-display preview showing demo telemetry: SIM °C, SIM W, Peltier Output, Pump, Fan and RGB state. It must never issue commands.

### Lighting surface

Provide a separate focused Lighting destination, reachable from a simple two-destination navigation control (Control / Lighting). It contains RGB ON/OFF, a small set of color presets, Brightness and simple local effects. It has no hardware output.

### Visual system — dark Frosted Liquid Glass

- Canvas: deep charcoal / near-black with a restrained tonal gradient. Avoid a flat pure-black screen.
- Surfaces: layered translucent charcoal and dark-gray cards with a frosted appearance, controlled background separation, fine borders, soft inner highlights and restrained depth.
- Gold: use as a selective accent for active selections, key values and primary interaction states. Do not flood the interface with gold or use it as the default body-text color.
- Typography: white / cool light-gray for primary content; muted gray for secondary metadata. Maintain WCAG-conscious contrast and clear disabled-state treatment.
- Frosted treatment: achieve it with lightweight Compose surfaces, translucent fills, subtle gradients and fine edge highlights. Use blur sparingly and only where it materially supports the glass effect; never blur labels, values or controls.
- Keep the interface functional and restrained. No ornamental copy, marketing phrases, generic AI-generated slogans, fake product claims, unnecessary subtitles, emoji or decorative labels.
- Use concise functional labels only, such as Peltier, Pump, Fan, Output, Mode, Manual, Adaptive, Lighting, RGB, Brightness, Temperature and Power. Do not add explanatory paragraphs or redundant helper text when a control label is sufficient.
- Keep the SIM indication compact but unambiguous. Temperature and power are demo values; retain SIM °C / SIM W or an equally explicit compact marker. Do not add a long disclaimer block.
- Do not use color as the only state indicator. Pair gold / gray state styling with text, shape or control-position changes.

### Motion and accessibility

- Use subtle transitions around 200 ms; respect Android's system animation-disabled / reduced-motion setting. No motion-only indication of state.
- Keep touch targets at least 50 dp in the 360 dp master canvas. At the narrowest supported 350 dp viewport, the width scale is 350/360; a 50 dp logical target therefore remains at least 48 dp effective.
- Scale the complete canvas uniformly from available width. Keep text scaling fixed inside the canvas. Apply safe-area/window insets in canvas coordinates. Height may scroll vertically; it must not cause reflow or reorder.
- Validate logical widths of 350 dp and 420 dp at density factors 1.0, 1.5, 2.0, 3.0 and 4.0.

## State and simulation contract

- One immutable simulator state and a pure reducer own all control behavior. The status preview derives from that same state; it has no independent state owner.
- Peltier OFF means Peltier Output is zero. Pump and Fan can be controlled independently while Peltier is OFF.
- Peltier ON forces Pump and Fan ON and disables their individual OFF controls. Their 10-point speed controls remain available. Switching Peltier OFF unlocks their controls and preserves their current state/value; do not silently restore an earlier state.
- Manual and Adaptive are demonstration modes only. Adaptive uses generated temperature data and a deterministic, bounded illustrative response. It must not be presented as a real control law.
- Do not hard-code or imply a safe battery-temperature range, approved setpoint, dew-point limit or cooling recommendation. Accept/reject input only for numeric validity/format; visibly identify the feature as simulation without adding verbose copy.
- Temperature and power are generated demo data only. Keep SIM °C / SIM W labels or an equally clear compact SIM marker; never label them measured, actual or connected. Do not derive the simulator's power ceiling from the owner-reported Peltier 12 V / 8 A shorthand.
- RGB colors, brightness and effects are local presentation state only.
- No Connected, Measured, Hardware Active, Safe or equivalent physical-state claims.

## Toolchain baseline selected for the source task

| Component | Pinned baseline |
|---|---|
| Android Gradle Plugin | 9.6.0 |
| Gradle Wrapper | 9.8.2 |
| JDK | 17 |
| Kotlin support | AGP 9.6 built-in Kotlin; default KGP 2.4.20 |
| Compose Compiler Gradle plugin | 2.4.20, aligned with KGP |
| Compose BOM | 2026.09.00 (stable) |
| compileSdk | 37 |
| targetSdk | 36 |
| minSdk | 26 |
| Android SDK Build Tools | 37.0.0 |

Use AGP built-in Kotlin; do not apply org.jetbrains.kotlin.android. Apply org.jetbrains.kotlin.plugin.compose at 2.4.20. Keep exact versions in the version catalog and do not use dynamic versions. If the exact toolchain or SDK cannot resolve, stop and report the blocker; do not silently downgrade versions.

Primary compatibility references:
- [Android Gradle Plugin 9.6.0 release notes](https://developer.android.com/build/releases/agp-9-6-0-release-notes) — Gradle 9.8.2, JDK 17, API 37 / Build Tools 37.0.0 and built-in Kotlin defaults.
- [Migrate to built-in Kotlin](https://developer.android.com/build/migrate-to-built-in-kotlin) — no separate Kotlin Android plugin; AGP 9.6 default KGP 2.4.20.
- [Compose Compiler Gradle plugin setup](https://developer.android.com/develop/ui/compose/setup-compose-dependencies-and-compiler) — Kotlin-aligned Compose compiler plugin.
- [Compose BOM](https://developer.android.com/develop/ui/compose/bom) — stable Compose BOM 2026.09.00.

Dependencies remain minimal: AndroidX Activity Compose, Compose UI/Foundation/Material3, JUnit, AndroidX test runner and Compose UI test support only. No external animation, icon, networking or hardware libraries.

## Safety and simulation boundary

- No runtime permissions or platform integration beyond launching the local UI.
- No real battery-temperature input, current/voltage measurement, sensor calibration or physical output.
- The simulator's Peltier/Pump/Fan interlock is a UI demonstration, not an approved physical safety sequence or cooldown policy.
- RISK-024 remains OPEN. Do not implement real adaptive cooling or claim safe battery-temperature behavior.
- The Android simulator is implemented first as the interaction/design reference for the later 2.8-inch primary touchscreen and 1.8-inch read-only telemetry TFT. Their ESP32-S3 drivers, layout adaptation and hardware behavior remain a separate Firmware task; Android source is not portable to or executed by the TFTs.

## Build and implementation status

- Framework and App Template: SELECTED under owner delegation.
- Source implementation: COMMITTED — native Activity/Compose application, fixed canvas, Control/Lighting screens, single-state simulator/reducer, read-only telemetry preview, version catalog and official Gradle 9.8.2 wrapper are committed on main.
- Unit and instrumentation test source: AUTHORED — reducer boundaries/interlocks/adaptive handling/telemetry projection, fixed-canvas width/density calculations and key UI flows are covered by test sources.
- Required source-task verification: BLOCKED / NOT RUN in the current executor environment. Only JDK 21.0.12.1 is available (required JDK 17 absent); Gradle is not preinstalled; Android SDK/API 37 and Build Tools 37.0.0, sdkmanager, emulator and adb are absent; DNS cannot resolve services.gradle.org. No Kotlin formatter (ktfmt/ktlint) is installed. This is an environment limitation, not an observed source compile failure. Do not downgrade the pinned toolchain.
- Required commands remain ./gradlew testDebugUnitTest and ./gradlew lintDebug; instrumentation tests need a compatible Android test target and are NOT RUN. Retry with the exact pinned JDK/SDK/toolchain and dependency network access.
- APK packaging, signing, release and hardware integration are not included in LOGOS-APP-001. A later APK/package/release phase requires separate explicit owner authorization in APP_EXECUTION_TASK after source completion; there is no separate current BUILD_APP_TASK.
