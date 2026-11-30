package com.horizon.logoss10ultra.ui

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.size
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.test.assertExists
import androidx.compose.ui.test.createComposeRule
import androidx.compose.ui.test.onNodeWithTag
import androidx.compose.ui.unit.dp
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Rule
import org.junit.Test

class FixedCanvasTest {
    @get:Rule
    val composeRule = createComposeRule()

    @Test
    fun widthScaleAndEffectiveTouchBoundsHoldAcrossViewportDensityMatrix() {
        val widths = listOf(350f, 420f)
        val densities = listOf(1f, 1.5f, 2f, 3f, 4f)

        densities.forEach { density ->
            widths.forEach { width ->
                val scale = canvasScaleForWidth(width)
                assertEquals(width / 360f, scale, 0.0001f)
                assertEquals(width * density, 360f * scale * density, 0.001f)
                assertTrue(effectiveTouchTargetDp(50f, width) >= 48f)
            }
        }
    }

    @Test
    fun fixedCanvasAndLogicalTouchTargetAreComposed() {
        composeRule.setContent {
            FixedCanvas {
                Box(
                    modifier = Modifier
                        .size(50.dp)
                        .testTag("canvas-hit-target"),
                )
            }
        }

        composeRule.onNodeWithTag("fixed-canvas").assertExists()
        composeRule.onNodeWithTag("canvas-hit-target").assertExists()
    }
}
