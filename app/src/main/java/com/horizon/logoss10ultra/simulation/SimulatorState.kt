package com.horizon.logoss10ultra.simulation

enum class OperatingMode {
    MANUAL,
    ADAPTIVE,
}

enum class RgbPreset(val argb: Long, val label: String) {
    GOLD(0xFFFFC85A, "Gold"),
    ICE(0xFF78DDF2, "Ice"),
    VIOLET(0xFFB7A0FF, "Violet"),
    CRIMSON(0xFFFF7D91, "Crimson"),
}

enum class LightingEffect(val label: String) {
    STATIC("Static"),
    PULSE("Pulse"),
    SPECTRUM("Spectrum"),
}

/**
 * In-memory state for the offline UI demonstration.
 *
 * Demo samples and output calculations are intentionally not calibrated sensor or power data.
 */
data class SimulatorState(
    val mode: OperatingMode = OperatingMode.MANUAL,
    val peltierEnabled: Boolean = false,
    val peltierOutputPercent: Int = 0,
    val pumpEnabled: Boolean = false,
    val pumpSpeedPercent: Int = 50,
    val fanEnabled: Boolean = false,
    val fanSpeedPercent: Int = 50,
    val demoTemperatureC: Double = 31.6,
    val adaptiveTargetC: Double? = null,
    val rgbEnabled: Boolean = true,
    val rgbPreset: RgbPreset = RgbPreset.GOLD,
    val rgbBrightnessPercent: Int = 60,
    val lightingEffect: LightingEffect = LightingEffect.STATIC,
)

data class TelemetryProjection(
    val temperatureC: Double,
    val powerWatts: Double,
    val peltierEnabled: Boolean,
    val peltierOutputPercent: Int,
    val pumpEnabled: Boolean,
    val pumpSpeedPercent: Int,
    val fanEnabled: Boolean,
    val fanSpeedPercent: Int,
    val rgbEnabled: Boolean,
    val rgbPreset: RgbPreset,
)

/** Rounds to the nearest ten after clamping to the command interval. */
fun quantizePercent(value: Int): Int {
    val bounded = value.coerceIn(0, 100)
    return (((bounded + 5) / 10) * 10).coerceIn(0, 100)
}

/**
 * Returns a deterministic, bounded response for the simulator only.
 * No physical temperature range or control threshold is represented here.
 */
fun adaptiveDemoOutputPercent(temperatureC: Double, targetC: Double?): Int {
    if (!temperatureC.isFinite() || targetC == null || !targetC.isFinite()) return 0
    val error = temperatureC - targetC
    if (!error.isFinite()) return if (error > 0.0) 100 else 0
    val illustrativeRequest = (50.0 + error * 16.0).coerceIn(0.0, 100.0)
    return quantizePercent(illustrativeRequest.toInt())
}

/** Read-only values projected from the one simulator state owner. */
fun projectTelemetry(state: SimulatorState): TelemetryProjection {
    val peltierWatts = if (state.peltierEnabled) state.peltierOutputPercent * 0.22 else 0.0
    val pumpWatts = if (state.pumpEnabled) state.pumpSpeedPercent * 0.018 else 0.0
    val fanWatts = if (state.fanEnabled) state.fanSpeedPercent * 0.012 else 0.0
    val rgbWatts = if (state.rgbEnabled) state.rgbBrightnessPercent * 0.004 else 0.0
    val demoWatts = (peltierWatts + pumpWatts + fanWatts + rgbWatts).coerceAtLeast(0.0)

    return TelemetryProjection(
        temperatureC = state.demoTemperatureC,
        powerWatts = (demoWatts * 10.0).toInt() / 10.0,
        peltierEnabled = state.peltierEnabled,
        peltierOutputPercent = state.peltierOutputPercent,
        pumpEnabled = state.pumpEnabled,
        pumpSpeedPercent = state.pumpSpeedPercent,
        fanEnabled = state.fanEnabled,
        fanSpeedPercent = state.fanSpeedPercent,
        rgbEnabled = state.rgbEnabled,
        rgbPreset = state.rgbPreset,
    )
}
