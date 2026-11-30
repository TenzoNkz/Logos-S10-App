package com.horizon.logoss10ultra.simulation

sealed interface SimulatorAction {
    data class SetMode(val mode: OperatingMode) : SimulatorAction
    data class SetPeltierEnabled(val enabled: Boolean) : SimulatorAction
    data class SetPeltierOutput(val percent: Int) : SimulatorAction
    data class SetPumpEnabled(val enabled: Boolean) : SimulatorAction
    data class SetPumpSpeed(val percent: Int) : SimulatorAction
    data class SetFanEnabled(val enabled: Boolean) : SimulatorAction
    data class SetFanSpeed(val percent: Int) : SimulatorAction
    data class SetAdaptiveTargetInput(val text: String) : SimulatorAction
    data object ClearAdaptiveTarget : SimulatorAction
    data class SetRgbEnabled(val enabled: Boolean) : SimulatorAction
    data class SetRgbPreset(val preset: RgbPreset) : SimulatorAction
    data class SetRgbBrightness(val percent: Int) : SimulatorAction
    data class SetLightingEffect(val effect: LightingEffect) : SimulatorAction
}

private fun normalize(state: SimulatorState): SimulatorState = state.copy(
    peltierOutputPercent = if (state.peltierEnabled) {
        quantizePercent(state.peltierOutputPercent)
    } else {
        0
    },
    pumpEnabled = state.pumpEnabled || state.peltierEnabled,
    pumpSpeedPercent = quantizePercent(state.pumpSpeedPercent),
    fanEnabled = state.fanEnabled || state.peltierEnabled,
    fanSpeedPercent = quantizePercent(state.fanSpeedPercent),
    rgbBrightnessPercent = quantizePercent(state.rgbBrightnessPercent),
)

/** Pure state transition function. It has no Android, device or hardware dependencies. */
fun reduce(state: SimulatorState, action: SimulatorAction): SimulatorState {
    val current = normalize(state)
    return when (action) {
        is SimulatorAction.SetMode -> {
            val output = if (action.mode == OperatingMode.ADAPTIVE && current.peltierEnabled) {
                adaptiveDemoOutputPercent(current.demoTemperatureC, current.adaptiveTargetC)
            } else {
                current.peltierOutputPercent
            }
            current.copy(
                mode = action.mode,
                peltierOutputPercent = if (current.peltierEnabled) output else 0,
            )
        }

        is SimulatorAction.SetPeltierEnabled -> {
            if (action.enabled) {
                val output = if (current.mode == OperatingMode.ADAPTIVE) {
                    adaptiveDemoOutputPercent(current.demoTemperatureC, current.adaptiveTargetC)
                } else {
                    current.peltierOutputPercent
                }
                current.copy(
                    peltierEnabled = true,
                    peltierOutputPercent = output,
                    pumpEnabled = true,
                    fanEnabled = true,
                )
            } else {
                current.copy(peltierEnabled = false, peltierOutputPercent = 0)
            }
        }

        is SimulatorAction.SetPeltierOutput -> {
            if (!current.peltierEnabled || current.mode != OperatingMode.MANUAL) {
                current
            } else {
                current.copy(peltierOutputPercent = quantizePercent(action.percent))
            }
        }

        is SimulatorAction.SetPumpEnabled -> {
            if (current.peltierEnabled && !action.enabled) current
            else current.copy(pumpEnabled = action.enabled)
        }

        is SimulatorAction.SetPumpSpeed -> current.copy(
            pumpSpeedPercent = quantizePercent(action.percent),
        )

        is SimulatorAction.SetFanEnabled -> {
            if (current.peltierEnabled && !action.enabled) current
            else current.copy(fanEnabled = action.enabled)
        }

        is SimulatorAction.SetFanSpeed -> current.copy(
            fanSpeedPercent = quantizePercent(action.percent),
        )

        is SimulatorAction.SetAdaptiveTargetInput -> {
            val parsed = action.text.trim().toDoubleOrNull()
            if (parsed == null || !parsed.isFinite()) {
                current
            } else {
                current.copy(
                    adaptiveTargetC = parsed,
                    peltierOutputPercent = if (
                        current.peltierEnabled && current.mode == OperatingMode.ADAPTIVE
                    ) {
                        adaptiveDemoOutputPercent(current.demoTemperatureC, parsed)
                    } else {
                        current.peltierOutputPercent
                    },
                )
            }
        }

        SimulatorAction.ClearAdaptiveTarget -> current.copy(
            adaptiveTargetC = null,
            peltierOutputPercent = if (
                current.peltierEnabled && current.mode == OperatingMode.ADAPTIVE
            ) {
                0
            } else {
                current.peltierOutputPercent
            },
        )

        is SimulatorAction.SetRgbEnabled -> current.copy(rgbEnabled = action.enabled)
        is SimulatorAction.SetRgbPreset -> current.copy(rgbPreset = action.preset)
        is SimulatorAction.SetRgbBrightness -> current.copy(
            rgbBrightnessPercent = quantizePercent(action.percent),
        )
        is SimulatorAction.SetLightingEffect -> current.copy(lightingEffect = action.effect)
    }
}
