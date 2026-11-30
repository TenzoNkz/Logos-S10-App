package com.horizon.logoss10ultra.ui

import androidx.compose.ui.test.assertDoesNotExist
import androidx.compose.ui.test.assertHasNoClickAction
import androidx.compose.ui.test.assertIsEnabled
import androidx.compose.ui.test.assertIsNotEnabled
import androidx.compose.ui.test.createComposeRule
import androidx.compose.ui.test.onNodeWithTag
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.performClick
import org.junit.Rule
import org.junit.Test

class ControlFlowTest {
    @get:Rule
    val composeRule = createComposeRule()

    @Test
    fun peltierInterlockLocksPumpAndFanOffControlsThenUnlocksThem() {
        composeRule.setContent { LogosS10App() }

        composeRule.onNodeWithTag("peltier-power-toggle").performClick()
        composeRule.onNodeWithTag("pump-power-toggle").assertIsNotEnabled()
        composeRule.onNodeWithTag("fan-power-toggle").assertIsNotEnabled()
        composeRule.onNodeWithText("SIM °C").assertExists()
        composeRule.onNodeWithText("SIM W").assertExists()

        composeRule.onNodeWithTag("peltier-power-toggle").performClick()
        composeRule.onNodeWithTag("pump-power-toggle").assertIsEnabled()
        composeRule.onNodeWithTag("fan-power-toggle").assertIsEnabled()
    }

    @Test
    fun lightingDestinationAndRgbControlsAreAvailable() {
        composeRule.setContent { LogosS10App() }

        composeRule.onNodeWithTag("destination-lighting").performClick()
        composeRule.onNodeWithText("BRIGHTNESS").assertExists()
        composeRule.onNodeWithTag("rgb-power-toggle").assertIsEnabled()
        composeRule.onNodeWithTag("rgb-preset-ice").performClick()
        composeRule.onNodeWithTag("lighting-effect-pulse").performClick()
        composeRule.onNodeWithTag("rgb-effect-preview").assertExists()
        composeRule.onNodeWithTag("rgb-brightness").assertExists()

        composeRule.onNodeWithTag("destination-control").performClick()
        composeRule.onNodeWithTag("peltier-power-toggle").assertIsEnabled()
    }

    @Test
    fun readOnlyTelemetryPreviewDoesNotExposeClickActions() {
        composeRule.setContent { LogosS10App() }

        composeRule.onNodeWithTag("status-display-preview").assertHasNoClickAction()
    }

    @Test
    fun adaptiveTargetInputIsReachableOnlyInAdaptiveMode() {
        composeRule.setContent { LogosS10App() }

        composeRule.onNodeWithTag("mode-adaptive").performClick()
        composeRule.onNodeWithTag("adaptive-target-input").assertExists()
        composeRule.onNodeWithTag("adaptive-target-apply").performClick()
        composeRule.onNodeWithTag("mode-manual").performClick()
        composeRule.onNodeWithTag("adaptive-target-input").assertDoesNotExist()
    }
}
