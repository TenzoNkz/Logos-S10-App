package com.horizon.logoss10ultra.ui

import android.animation.ValueAnimator
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Slider
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.horizon.logoss10ultra.simulation.LightingEffect
import com.horizon.logoss10ultra.simulation.RgbPreset
import com.horizon.logoss10ultra.simulation.SimulatorAction
import com.horizon.logoss10ultra.simulation.SimulatorState
import kotlin.math.roundToInt

@Composable
fun LightingScreen(
    state: SimulatorState,
    dispatch: (SimulatorAction) -> Unit,
) {
    var effectProgress by remember { mutableFloatStateOf(1f) }
    val reducedMotion = !ValueAnimator.areAnimatorsEnabled()

    DisposableEffect(state.rgbEnabled, state.lightingEffect, reducedMotion) {
        if (!state.rgbEnabled || state.lightingEffect == LightingEffect.STATIC || reducedMotion) {
            effectProgress = 1f
            onDispose { }
        } else {
            val animator = ValueAnimator.ofFloat(0f, 1f).apply {
                duration = if (state.lightingEffect == LightingEffect.PULSE) 900L else 3_000L
                repeatCount = ValueAnimator.INFINITE
                repeatMode = if (state.lightingEffect == LightingEffect.PULSE) {
                    ValueAnimator.REVERSE
                } else {
                    ValueAnimator.RESTART
                }
                addUpdateListener { effectProgress = it.animatedValue as Float }
                start()
            }
            onDispose { animator.cancel() }
        }
    }

    val selectedColor = Color(state.rgbPreset.argb)
    val previewColor = when {
        !state.rgbEnabled -> LogosPalette.surfaceRaised
        state.lightingEffect == LightingEffect.SPECTRUM && !reducedMotion -> {
            Color.hsv(effectProgress * 360f, 0.72f, 1f)
                .copy(alpha = state.rgbBrightnessPercent / 100f)
        }
        state.lightingEffect == LightingEffect.PULSE && !reducedMotion -> {
            selectedColor.copy(
                alpha = (state.rgbBrightnessPercent / 100f) * (0.4f + effectProgress * 0.6f),
            )
        }
        else -> selectedColor.copy(alpha = state.rgbBrightnessPercent / 100f)
    }

    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
        GlassPanel {
            Text("RGB", color = LogosPalette.text, fontSize = 15.sp, fontWeight = FontWeight.SemiBold)
            Spacer(Modifier.height(8.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    if (state.rgbEnabled) "ON" else "OFF",
                    color = if (state.rgbEnabled) LogosPalette.gold else LogosPalette.muted,
                    fontSize = 11.sp,
                    fontWeight = FontWeight.Bold,
                )
                Button(
                    onClick = { dispatch(SimulatorAction.SetRgbEnabled(!state.rgbEnabled)) },
                    modifier = Modifier.heightIn(min = 50.dp).testTag("rgb-power-toggle"),
                    shape = RoundedCornerShape(12.dp),
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (state.rgbEnabled) LogosPalette.gold else LogosPalette.surfaceRaised,
                        contentColor = if (state.rgbEnabled) Color(0xFF171717) else LogosPalette.text,
                    ),
                ) {
                    Text(if (state.rgbEnabled) "ON" else "OFF", fontSize = 11.sp, fontWeight = FontWeight.Bold)
                }
            }
            Spacer(Modifier.height(10.dp))
            Text("PREVIEW", color = LogosPalette.muted, fontSize = 9.sp, fontWeight = FontWeight.Bold)
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(56.dp)
                    .clip(RoundedCornerShape(13.dp))
                    .background(previewColor)
                    .testTag("rgb-effect-preview"),
            )
        }

        GlassPanel {
            Text("COLOR", color = LogosPalette.text, fontSize = 14.sp, fontWeight = FontWeight.SemiBold)
            Spacer(Modifier.height(10.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                RgbPreset.entries.forEach { preset ->
                    Button(
                        onClick = { dispatch(SimulatorAction.SetRgbPreset(preset)) },
                        modifier = Modifier
                            .weight(1f)
                            .heightIn(min = 50.dp)
                            .semantics { selected = state.rgbPreset == preset }
                            .testTag("rgb-preset-${preset.name.lowercase()}"),
                        shape = RoundedCornerShape(11.dp),
                        colors = ButtonDefaults.buttonColors(
                            containerColor = Color(preset.argb),
                            contentColor = Color(0xFF151515),
                        ),
                    ) {
                        Text(
                            text = preset.label.uppercase(),
                            fontSize = 9.sp,
                            fontWeight = if (state.rgbPreset == preset) FontWeight.ExtraBold else FontWeight.Medium,
                        )
                    }
                }
            }
        }

        GlassPanel {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text("BRIGHTNESS", color = LogosPalette.text, fontSize = 14.sp, fontWeight = FontWeight.SemiBold)
                Text(
                    "${state.rgbBrightnessPercent}%",
                    color = LogosPalette.gold,
                    fontSize = 14.sp,
                    fontWeight = FontWeight.Bold,
                )
            }
            Slider(
                value = state.rgbBrightnessPercent.toFloat(),
                onValueChange = { dispatch(SimulatorAction.SetRgbBrightness(it.roundToInt())) },
                valueRange = 0f..100f,
                steps = 9,
                enabled = state.rgbEnabled,
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(min = 50.dp)
                    .testTag("rgb-brightness"),
            )
        }

        GlassPanel {
            Text("EFFECT", color = LogosPalette.text, fontSize = 14.sp, fontWeight = FontWeight.SemiBold)
            Spacer(Modifier.height(9.dp))
            Column(verticalArrangement = Arrangement.spacedBy(7.dp)) {
                LightingEffect.entries.forEach { effect ->
                    Button(
                        onClick = { dispatch(SimulatorAction.SetLightingEffect(effect)) },
                        modifier = Modifier
                            .fillMaxWidth()
                            .heightIn(min = 50.dp)
                            .testTag("lighting-effect-${effect.name.lowercase()}"),
                        shape = RoundedCornerShape(12.dp),
                        colors = ButtonDefaults.buttonColors(
                            containerColor = if (state.lightingEffect == effect) LogosPalette.gold else LogosPalette.surfaceRaised,
                            contentColor = if (state.lightingEffect == effect) Color(0xFF171717) else LogosPalette.text,
                        ),
                    ) {
                        Text(effect.label.uppercase(), fontSize = 11.sp, fontWeight = FontWeight.Bold)
                    }
                }
            }
        }
    }
}
