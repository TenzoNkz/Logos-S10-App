# LOGOS S10 ULTRA — Android UI Simulator

## Purpose and authority

This is a standalone Android UI simulator for reviewing the LOGOS S10 ULTRA interface and exercising local control-state behavior before hardware integration. It is not ESP32 firmware and is not a hardware-connected controller.

On 2026-11-30 the owner delegated the remaining App Template choices to Diskusi with the instruction “lakukan yang terbaik”. This document records the selected implementation baseline under that delegation. It does not approve any electrical, thermal, hydraulic, battery-temperature or physical operating limit.

## Selected product and architecture

- Native Android application using Kotlin and Jetpack Compose.
- Application ID: `com.horizon.logoss10ultra`.
- Standalone, offline, local-state simulator; no BLE, Wi-Fi, USB, serial, network, GPIO, sensor, Peltier, pump or fan connection.
- Portrait-oriented application with a fixed 360 dp master canvas.
- English-first UI and a white, restrained liquid-glass visual language.
- Header: `LOGOS S10 ULTRA`; subtitle: `DEVELOPED BY HORIZON`.
- All simulator state is in memory and resets on process relaunch; no account, cloud, telemetry upload or persistent device state.

## UI template

### Control surface

Use one compact, vertically scrollable control dashboard. Preserve the same component order and logical geometry across supported widths; do not reflow into new columns or reorder controls.

1. Brand header with a visible `SIMULATOR` / `DEMO DATA` indicator.
2. Manual / Adaptive mode selector.
3. Primary Peltier card with master ON/OFF, a fixed-voltage indicator without a numeric voltage, and `Peltier Output` from 0–100% in 10-point steps.
4. Separate Pump and Fan cards, each with local ON/OFF and 10-point speed controls.
5. Read-only 1.8-inch status-display preview showing generated demo telemetry: `SIM W`, Peltier Output, pump, fan and RGB state. It must never issue commands.

### Lighting surface

Provide a separate focused Lighting destination, reachable from a simple two-destination navigation control (`Control` / `Lighting`). It contains RGB ON/OFF, a small set of color presets, brightness and simple local demo effects. It has no hardware output.

### Visual and accessibility rules

- Use an off-white / cool-neutral canvas, high-contrast dark typography, restrained cyan/blue accents, translucent-looking layered surfaces, soft outlines and modest elevation.
- Achieve the liquid-glass appearance with lightweight Compose surfaces, borders and gradients. Do not add heavy blur effects, third-party animation packages or decorative effects that reduce readability/performance.
- Use subtle state transitions around 200 ms. Respect Android's system animation-disabled / reduced-motion setting.
- Keep touch targets at least 50 dp in the 360 dp master canvas. At the narrowest supported 350 dp viewport, the width scale is 350/360; a 50 dp logical target therefore remains at least 48 dp effective.
- Scale the complete canvas uniformly from available width. Keep text scaling fixed inside the canvas. Apply safe-area/window insets in canvas coordinates. Height may scroll vertically; it must not cause reflow or reorder.
- Validate logical widths of 350 dp and 420 dp at density factors 1.0, 1.5, 2.0, 3.0 and 4.0.

## State and simulation contract

- One immutable simulator state and a pure reducer own all control behavior. The status preview derives from that same state; it has no independent state owner.
- Peltier OFF means Peltier Output is zero. Pump and fan can be controlled independently while Peltier is OFF.
- Peltier ON forces pump and fan ON and disables their individual OFF controls. Their 10-point speed controls remain available. Switching Peltier OFF unlocks their controls and preserves their current state/value; do not silently restore an earlier state.
- Manual and Adaptive are demonstration modes only. Adaptive uses generated temperature data and a deterministic, bounded illustrative response. It must not be presented as a real control law.
- Do not hard-code or imply a safe battery-temperature range, approved setpoint, dew-point limit or cooling recommendation. Accept/reject input only for numeric validity/format; visibly label the entire feature as simulation.
- Temperature and power are generated demo data only. Label power `SIM W`; never label it measured, actual or connected. Do not derive the simulator's power ceiling from the owner-reported Peltier 12 V / 8 A shorthand.
- RGB colors, brightness and effects are local presentation state only.
- No `Connected`, `Measured`, `Hardware Active`, `Safe` or equivalent physical-state claims.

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

Use AGP built-in Kotlin; do not apply `org.jetbrains.kotlin.android`. Apply `org.jetbrains.kotlin.plugin.compose` at 2.4.20. Keep exact versions in the version catalog and do not use dynamic versions. If the exact toolchain or SDK cannot resolve, stop and report the blocker; do not silently downgrade versions.

Primary compatibility references:
- [Android Gradle Plugin 9.6.0 release notes](https://developer.android.com/build/releases/agp-9-6-0-release-notes) — Gradle 9.8.2, JDK 17, API 37 / Build Tools 37.0.0 and built-in Kotlin defaults.
- [Migrate to built-in Kotlin](https://developer.android.com/build/migrate-to-built-in-kotlin) — no separate Kotlin Android plugin; AGP 9.6 default KGP 2.4.20.
- [Compose Compiler Gradle plugin setup](https://developer.android.com/develop/ui/compose/setup-compose-dependencies-and-compiler) — Kotlin-aligned Compose compiler plugin.
- [Compose BOM](https://developer.android.com/develop/ui/compose/bom) — stable Compose BOM 2026.09.00.

Dependencies remain minimal: AndroidX Activity Compose, Compose UI/Foundation/Material3, JUnit, AndroidX test runner and Compose UI test support only. No external animation, icon, networking or hardware libraries.

## Safety and simulation boundary

- No runtime permissions or platform integration beyond launching the local UI.
- No real battery-temperature input, current/voltage measurement, sensor calibration or physical output.
- The simulator's Peltier/pump/fan interlock is a UI demonstration, not an approved physical safety sequence or cooldown policy.
- RISK-024 remains OPEN. Do not implement real adaptive cooling or claim safe battery-temperature behavior.
- Embedded 2.8-inch touchscreen and 1.8-inch telemetry display implementation remains a separate Firmware task.

## Build and implementation status

- Framework and App Template: SELECTED under owner delegation.
- Source implementation: NOT STARTED.
- Required source-task verification: formatter where available, `./gradlew testDebugUnitTest`, and available Android lint/static checks; record exact tool versions and commands.
- Instrumentation tests must be authored for fixed-canvas geometry and key UI flows. Execute them only if an Android emulator/test target is available; otherwise report `NOT RUN`.
- APK packaging, signing, release and hardware integration are not included in the source task. A separate App build/QC task is required after the source commit exists.
