package com.horizon.logoss10ultra.simulation

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class SimulatorReducerTest {
    @Test
    fun percentageCommandsClampAndQuantizeToTenPointSteps() {
        assertEquals(0, quantizePercent(-20))
        assertEquals(0, quantizePercent(4))
        assertEquals(10, quantizePercent(5))
        assertEquals(10, quantizePercent(14))
        assertEquals(20, quantizePercent(15))
        assertEquals(90, quantizePercent(94))
        assertEquals(100, quantizePercent(95))
        assertEquals(100, quantizePercent(140))
    }

    @Test
    fun peltierOffAlwaysHasZeroOutputAndManualOutputRequiresPowerOn() {
        val initial = SimulatorState(peltierOutputPercent = 70)
        assertEquals(0, reduce(initial, SimulatorAction.SetPeltierOutput(90)).peltierOutputPercent)

        val enabled = reduce(initial, SimulatorAction.SetPeltierEnabled(true))
        val output = reduce(enabled, SimulatorAction.SetPeltierOutput(77))
        assertEquals(80, output.peltierOutputPercent)

        val disabled = reduce(output, SimulatorAction.SetPeltierEnabled(false))
        assertFalse(disabled.peltierEnabled)
        assertEquals(0, disabled.peltierOutputPercent)
    }

    @Test
    fun peltierOnForcesPumpAndFanOnAndBlocksIndividualOff() {
        val initial = SimulatorState(
            pumpEnabled = false,
            fanEnabled = false,
            pumpSpeedPercent = 40,
            fanSpeedPercent = 60,
        )
        val active = reduce(initial, SimulatorAction.SetPeltierEnabled(true))

        assertTrue(active.pumpEnabled)
        assertTrue(active.fanEnabled)
        assertEquals(active, reduce(active, SimulatorAction.SetPumpEnabled(false)))
        assertEquals(active, reduce(active, SimulatorAction.SetFanEnabled(false)))
    }

    @Test
    fun peltierOffUnlocksPumpAndFanWithoutChangingRetainedValues() {
        val active = reduce(
            SimulatorState(pumpSpeedPercent = 30, fanSpeedPercent = 80),
            SimulatorAction.SetPeltierEnabled(true),
        )
        val adjusted = reduce(
            reduce(active, SimulatorAction.SetPumpSpeed(64)),
            SimulatorAction.SetFanSpeed(26),
        )
        val stopped = reduce(adjusted, SimulatorAction.SetPeltierEnabled(false))

        assertFalse(stopped.peltierEnabled)
        assertEquals(0, stopped.peltierOutputPercent)
        assertTrue(stopped.pumpEnabled)
        assertTrue(stopped.fanEnabled)
        assertEquals(60, stopped.pumpSpeedPercent)
        assertEquals(30, stopped.fanSpeedPercent)

        val pumpOff = reduce(stopped, SimulatorAction.SetPumpEnabled(false))
        val fanOff = reduce(pumpOff, SimulatorAction.SetFanEnabled(false))
        assertFalse(fanOff.pumpEnabled)
        assertFalse(fanOff.fanEnabled)
    }

    @Test
    fun adaptiveModeUsesOnlyFiniteNumericDemoInputAndIsBounded() {
        val active = reduce(
            SimulatorState(peltierEnabled = true, pumpEnabled = true, fanEnabled = true),
            SimulatorAction.SetMode(OperatingMode.ADAPTIVE),
        )
        val withTarget = reduce(active, SimulatorAction.SetAdaptiveTargetInput("28.5"))
        assertEquals(28.5, withTarget.adaptiveTargetC!!, 0.0)
        assertTrue(withTarget.peltierOutputPercent in 0..100)
        assertEquals(0, withTarget.peltierOutputPercent % 10)

        val invalidInputs = listOf("not-a-number", "NaN", "Infinity", "-Infinity", "")
        invalidInputs.forEach { invalid ->
            assertEquals(withTarget, reduce(withTarget, SimulatorAction.SetAdaptiveTargetInput(invalid)))
        }
        assertEquals(100, adaptiveDemoOutputPercent(1.0e300, -1.0e300))
        assertEquals(0, adaptiveDemoOutputPercent(-1.0e300, 1.0e300))
    }

    @Test
    fun adaptiveModeHasNoImpliedTargetUntilFiniteInputIsProvided() {
        val active = reduce(
            SimulatorState(),
            SimulatorAction.SetPeltierEnabled(true),
        )
        val adaptive = reduce(active, SimulatorAction.SetMode(OperatingMode.ADAPTIVE))
        assertEquals(null, adaptive.adaptiveTargetC)
        assertEquals(0, adaptive.peltierOutputPercent)

        val targeted = reduce(adaptive, SimulatorAction.SetAdaptiveTargetInput("30"))
        assertNotEquals(0, targeted.peltierOutputPercent)
        val cleared = reduce(targeted, SimulatorAction.ClearAdaptiveTarget)
        assertEquals(null, cleared.adaptiveTargetC)
        assertEquals(0, cleared.peltierOutputPercent)
    }

    @Test
    fun telemetryIsAReadOnlyProjectionOfTheSingleState() {
        val state = SimulatorState(
            peltierEnabled = true,
            peltierOutputPercent = 70,
            pumpEnabled = true,
            pumpSpeedPercent = 40,
            fanEnabled = true,
            fanSpeedPercent = 80,
            rgbEnabled = false,
        )
        val projection = projectTelemetry(state)

        assertEquals(state.demoTemperatureC, projection.temperatureC, 0.0)
        assertTrue(projection.powerWatts > 0.0)
        assertEquals(state.peltierOutputPercent, projection.peltierOutputPercent)
        assertEquals(state.pumpEnabled, projection.pumpEnabled)
        assertEquals(state.fanSpeedPercent, projection.fanSpeedPercent)
        assertEquals(state.rgbEnabled, projection.rgbEnabled)
    }

    @Test
    fun rgbPresentationActionsRemainLocalStateOnly() {
        val initial = SimulatorState()
        val updated = reduce(
            reduce(
                reduce(initial, SimulatorAction.SetRgbEnabled(false)),
                SimulatorAction.SetRgbPreset(RgbPreset.ICE),
            ),
            SimulatorAction.SetRgbBrightness(77),
        )
        val effected = reduce(updated, SimulatorAction.SetLightingEffect(LightingEffect.PULSE))

        assertFalse(effected.rgbEnabled)
        assertEquals(RgbPreset.ICE, effected.rgbPreset)
        assertEquals(80, effected.rgbBrightnessPercent)
        assertEquals(LightingEffect.PULSE, effected.lightingEffect)
    }
}
