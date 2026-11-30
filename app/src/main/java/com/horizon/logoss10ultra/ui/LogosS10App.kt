package com.horizon.logoss10ultra.ui

import android.animation.ValueAnimator
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.border
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.horizon.logoss10ultra.simulation.SimulatorAction
import com.horizon.logoss10ultra.simulation.SimulatorState

private enum class AppDestination {
    CONTROL,
    LIGHTING,
}

internal object LogosPalette {
    val canvas = Color(0xFF111216)
    val surface = Color(0xDD292C32)
    val surfaceRaised = Color(0xEF343840)
    val gold = Color(0xFFE8BD63)
    val text = Color(0xFFF2F2F3)
    val muted = Color(0xFFA6A9B0)
    val border = Color(0x42FFFFFF)
    val green = Color(0xFF91D2AB)
}

@Composable
fun LogosS10App() {
    var simulatorState by remember { mutableStateOf(SimulatorState()) }
    var destination by remember { mutableStateOf(AppDestination.CONTROL) }
    var contentAlpha by remember { mutableFloatStateOf(1f) }
    val reducedMotion = !ValueAnimator.areAnimatorsEnabled()

    DisposableEffect(destination, reducedMotion) {
        if (reducedMotion) {
            contentAlpha = 1f
            onDispose { }
        } else {
            contentAlpha = 0f
            val animator = ValueAnimator.ofFloat(0f, 1f).apply {
                duration = 200L
                addUpdateListener { contentAlpha = it.animatedValue as Float }
                start()
            }
            onDispose { animator.cancel() }
        }
    }

    val dispatch: (SimulatorAction) -> Unit = { action ->
        simulatorState = com.horizon.logoss10ultra.simulation.reduce(simulatorState, action)
    }

    MaterialTheme(
        colorScheme = darkColorScheme(
            primary = LogosPalette.gold,
            onPrimary = Color(0xFF171717),
            background = LogosPalette.canvas,
            surface = LogosPalette.surface,
            onSurface = LogosPalette.text,
        ),
    ) {
        Surface(
            modifier = Modifier.fillMaxSize(),
            color = LogosPalette.canvas,
        ) {
            androidx.compose.foundation.layout.Box(
                modifier = Modifier
                    .fillMaxSize()
                    .background(
                        Brush.verticalGradient(
                            listOf(
                                Color(0xFF1B1D22),
                                LogosPalette.canvas,
                                Color(0xFF0D0E11),
                            ),
                        ),
                    ),
            ) {
                FixedCanvas {
                    BrandHeader()
                    Spacer(Modifier.height(14.dp))
                    DestinationNavigation(
                        selected = destination,
                        onSelect = { destination = it },
                    )
                    Spacer(Modifier.height(14.dp))
                    androidx.compose.foundation.layout.Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .graphicsLayer { alpha = contentAlpha }
                            .testTag("screen-content"),
                    ) {
                        when (destination) {
                            AppDestination.CONTROL -> ControlScreen(simulatorState, dispatch)
                            AppDestination.LIGHTING -> LightingScreen(simulatorState, dispatch)
                        }
                    }
                }
            }
        }
    }
}

@Composable
internal fun GlassPanel(
    modifier: Modifier = Modifier,
    content: @Composable ColumnScope.() -> Unit,
) {
    Surface(
        modifier = modifier.fillMaxWidth(),
        shape = RoundedCornerShape(20.dp),
        color = LogosPalette.surface,
        border = BorderStroke(1.dp, LogosPalette.border),
        shadowElevation = 6.dp,
    ) {
        Column(
            modifier = Modifier.padding(15.dp),
            content = content,
        )
    }
}

@Composable
private fun BrandHeader() {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(top = 8.dp),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Column(verticalArrangement = Arrangement.spacedBy(3.dp)) {
            Text(
                text = "LOGOS S10 ULTRA",
                color = LogosPalette.text,
                fontSize = 19.sp,
                fontWeight = FontWeight.Bold,
                letterSpacing = 0.7.sp,
            )
            Text(
                text = "DEVELOPED BY HORIZON",
                color = LogosPalette.muted,
                fontSize = 10.sp,
                fontWeight = FontWeight.Medium,
                letterSpacing = 1.15.sp,
            )
        }
        Surface(
            shape = CircleShape,
            color = Color(0xFF332C20),
            border = BorderStroke(1.dp, Color(0xAAE8BD63)),
        ) {
            Row(
                modifier = Modifier.padding(horizontal = 13.dp, vertical = 8.dp),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(6.dp),
            ) {
                Surface(
                    modifier = Modifier.size(6.dp),
                    shape = CircleShape,
                    color = LogosPalette.gold,
                ) {}
                Text(
                    text = "SIM",
                    color = LogosPalette.gold,
                    fontSize = 10.sp,
                    fontWeight = FontWeight.Bold,
                    letterSpacing = 0.8.sp,
                )
            }
        }
    }
}

@Composable
private fun DestinationNavigation(
    selected: AppDestination,
    onSelect: (AppDestination) -> Unit,
) {
    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        DestinationButton(
            label = "CONTROL",
            selected = selected == AppDestination.CONTROL,
            modifier = Modifier.weight(1f),
            onClick = { onSelect(AppDestination.CONTROL) },
        )
        DestinationButton(
            label = "LIGHTING",
            selected = selected == AppDestination.LIGHTING,
            modifier = Modifier.weight(1f),
            onClick = { onSelect(AppDestination.LIGHTING) },
        )
    }
}

@Composable
private fun DestinationButton(
    label: String,
    selected: Boolean,
    modifier: Modifier = Modifier,
    onClick: () -> Unit,
) {
    Button(
        onClick = onClick,
        modifier = modifier.height(50.dp).testTag("destination-$${label.lowercase()}"),
        shape = RoundedCornerShape(14.dp),
        colors = ButtonDefaults.buttonColors(
            containerColor = if (selected) LogosPalette.gold else LogosPalette.surfaceRaised,
            contentColor = if (selected) Color(0xFF171717) else LogosPalette.text,
        ),
    ) {
        Text(label, fontSize = 11.sp, fontWeight = FontWeight.Bold, letterSpacing = 0.8.sp)
    }
}
