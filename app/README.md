# LOGOS S10 ULTRA — Android UI Simulator

## Purpose

A standalone Android app for reviewing the LOGOS S10 ULTRA interface and exercising its control flows before hardware arrives.

This app is a simulator, not ESP32 firmware and not a hardware-connected companion controller. The embedded TFT implementation will be a later, separate task.

## Selected stack

- Native Android
- Kotlin with Jetpack Compose
- Application ID: `com.horizon.logoss10ultra`
- English UI; white liquid-glass visual system
- Local-only state; no network or device permissions

## Layout contract

Use a 360 dp master-canvas width. Preserve the same logical composition and geometry across display-density changes with one width-derived uniform scale transform; do not reflow or reorder controls at breakpoints. Disable system font scaling inside the fixed canvas, compensate safe-area insets in canvas coordinates, and keep interactive hit areas at least 48 dp after the supported scale transform. Validate 350 dp and 420 dp logical widths and multiple density values.

This adopts the fixed-canvas principle inspected in JE X FYZ while implementing it natively in Compose. No JE Flutter code, dependencies, or product behavior are transferred.

## UI scope

- **Control:** Peltier master ON/OFF; Peltier Output in 10% steps; fixed-voltage indicator; pump and fan output in 10% steps; pump/fan OFF unavailable while Peltier is ON.
- **Adaptive:** editable battery-temperature target and simulated battery temperature. The demo controller changes the simulated Peltier Output only.
- **Status display:** read-only 1.8-inch preview for simulated watts, Peltier Output, pump, fan, and RGB state.
- **Lighting:** RGB ON/OFF, color, brightness, and sample effects.
- Header: `LOGOS S10 ULTRA` / `DEVELOPED BY HORIZON`.

Peltier is labelled **Output**, never motor speed. The fixed-voltage indicator is informational; no voltage selection is exposed.

## Simulation boundary

Every temperature, watt, output response, and RGB state is simulated. Display watts as `SIM W`, not a measured electrical value. Adaptive mode is a UI demonstration, not an approved thermal-control algorithm or safe battery-temperature range. Do not connect sensors, Bluetooth, Wi-Fi, serial, firmware protocols, GPIO, Peltier, pump, or fan.

When Peltier is ON, pump and fan are forced ON and their OFF controls are disabled. When Peltier is turned OFF in the simulator, pump/fan state is retained and their independent controls become available. This is a UI-test rule only; the physical post-run/cooldown sequence remains an unresolved engineering decision.

## Build status

- Framework: SELECTED for the simulator
- Source: NOT IMPLEMENTED
- Debug APK: NOT BUILT
- Hardware integration: OUT OF SCOPE
- Build App task: NONE until an exact source commit exists and a separate task is authorized
