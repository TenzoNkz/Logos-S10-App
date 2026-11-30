package com.horizon.logoss10ultra.ui

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.requiredHeight
import androidx.compose.foundation.layout.requiredWidth
import androidx.compose.foundation.layout.safeDrawing
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.TransformOrigin
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.dp

private const val MASTER_CANVAS_WIDTH_DP = 360f

fun canvasScaleForWidth(viewportWidthDp: Float): Float =
    (viewportWidthDp / MASTER_CANVAS_WIDTH_DP).coerceAtLeast(0f)

fun effectiveTouchTargetDp(logicalTargetDp: Float, viewportWidthDp: Float): Float =
    logicalTargetDp * canvasScaleForWidth(viewportWidthDp)

/**
 * Keeps one 360 dp portrait design canvas. Only width determines its uniform scale;
 * safe-drawing insets are converted back into canvas coordinates before padding.
 */
@Composable
fun FixedCanvas(
    modifier: Modifier = Modifier,
    content: @Composable ColumnScope.() -> Unit,
) {
    BoxWithConstraints(
        modifier = modifier.fillMaxSize(),
        contentAlignment = Alignment.TopCenter,
    ) {
        val scale = canvasScaleForWidth(maxWidth.value)
        val baseDensity = LocalDensity.current
        val layoutDirection = LocalLayoutDirection.current
        val safeDrawing = WindowInsets.safeDrawing
        val insetStart = with(baseDensity) {
            safeDrawing.getLeft(this, layoutDirection).toDp().value / scale
        }
        val insetEnd = with(baseDensity) {
            safeDrawing.getRight(this, layoutDirection).toDp().value / scale
        }
        val insetTop = with(baseDensity) {
            safeDrawing.getTop(this).toDp().value / scale
        }
        val insetBottom = with(baseDensity) {
            safeDrawing.getBottom(this).toDp().value / scale
        }

        Box(
            modifier = Modifier
                .requiredWidth(360.dp)
                .requiredHeight(maxHeight / scale)
                .graphicsLayer {
                    scaleX = scale
                    scaleY = scale
                    transformOrigin = TransformOrigin(0.5f, 0f)
                }
                .testTag("fixed-canvas"),
        ) {
            CompositionLocalProvider(
                LocalDensity provides Density(
                    density = baseDensity.density,
                    fontScale = 1f,
                ),
            ) {
                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .verticalScroll(rememberScrollState())
                        .padding(
                            start = insetStart.dp,
                            top = insetTop.dp,
                            end = insetEnd.dp,
                            bottom = insetBottom.dp,
                        ),
                    content = content,
                )
            }
        }
    }
}
