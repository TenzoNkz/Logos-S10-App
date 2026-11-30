package com.horizon.logoss10ultra.ui

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Slider
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.horizon.logoss10ultra.simulation.OperatingMode
import com.horizon.logoss10ultra.simulation.SimulatorAction
import com.horizon.logoss10ultra.simulation.SimulatorState
import kotlin.math.roundToInt

@Composable
fun ControlScreen(
    state: SimulatorState,
    dispatch: (SimulatorAction) -> Unit,
) {
    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
        GlassPanel {
            Text("MODE", color = LogosPalette.muted, fontSize = 10.sp, fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(9.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ModeButton(
                    label = "MANUAL",
                    selected = state.mode == OperatingMode.MANUAL,
                    modifier = Modifier.weight(1f),
                    onClick = { dispatch(SimulatorAction.SetMode(OperatingMode.MANUAL)) },
                )
                ModeButton(
                    label = "ADAPTIVE",
                    selected = state.mode == OperatingMode.ADAPTIVE,
                    modifier = Modifier.weight(1f),
                    onClick = { dispatch(SimulatorAction.SetMode(OperatingMode.ADAPTIVE)) },
                )
            }
            if (state.mode == OperatingMode.ADAPTIVE) {
                Spacer(Modifier.height(12.dp))
                AdaptiveTargetInput(state, dispatch)
            }
        }

        GlassPanel {
            Text("PELTIER", color = LogosPalette.text, fontSize = 15.sp, fontWeight = FontWeight.SemiBold)
            Spacer(Modifier.height(8.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Column(verticalArrangement = Arrangement.spacedBy(3.dp)) {
                    Text("FIXED VOLTAGE", color = LogosPalette.muted, fontSize = 10.sp)
                    Text(
                        text = if (state.peltierEnabled) "ON" else "OFF",
                        color = if (state.peltierEnabled) LogosPalette.gold else LogosPalette.muted,
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Bold,
                    )
                }
                StateButton(
                    tag = "peltier-power-toggle",
                    enabled = state.peltierEnabled,
                    locked = false,
                    onToggle = { dispatch(SimulatorAction.SetPeltierEnabled(it)) },
                )
            }
            Spacer(Modifier.height(6.dp))
            PercentControl(
                label = "PELTIER OUTPUT",
                percent = state.peltierOutputPercent,
                enabled = state.peltierEnabled && state.mode == OperatingMode.MANUAL,
                tag = "peltier-output",
                onChange = { dispatch(SimulatorAction.SetPeltierOutput(it)) },
            )
        }

        PowerControlCard(
            title = "PUMP",
            enabled = state.pumpEnabled,
            speedPercent = state.pumpSpeedPercent,
            locked = state.peltierEnabled,
            powerTag = "pump-power-toggle",
            speedTag = "pump-speed",
            onPowerChange = { dispatch(SimulatorAction.SetPumpEnabled(it)) },
            onSpeedChange = { dispatch(SimulatorAction.SetPumpSpeed(it)) },
        )

        PowerControlCard(
            title = "FAN",
            enabled = state.fanEnabled,
            speedPercent = state.fanSpeedPercent,
            locked = state.peltierEnabled,
            powerTag = "fan-power-toggle",
            speedTag = "fan-speed",
            onPowerChange = { dispatch(SimulatorAction.SetFanEnabled(it)) },
            onSpeedChange = { dispatch(SimulatorAction.SetFanSpeed(it)) },
        )

        Text(
            text = "1.8-INCH DISPLAY",
            color = LogosPalette.muted,
            fontSize = 10.sp,
            fontWeight = FontWeight.Bold,
            letterSpacing = 1.sp,
        )
        StatusDisplay(state)
    }
}

@Composable
private fun AdaptiveTargetInput(
    state: SimulatorState,
    dispatch: (SimulatorAction) -> Unit,
) {
    var input by remember(state.adaptiveTargetC) {
        mutableStateOf(state.adaptiveTargetC?.toString().orEmpty())
    }
    val keyboard = LocalSoftwareKeyboardController.current

    Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text("BATTERY TEMPERATURE TARGET", color = LogosPalette.muted, fontSize = 10.sp)
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            BasicTextField(
                value = input,
                onValueChange = { input = it },
                singleLine = true,
                textStyle = androidx.compose.ui.text.TextStyle(
                    color = LogosPalette.text,
                    fontSize = 16.sp,
                    fontWeight = FontWeight.SemiBold,
                ),
                keyboardOptions = KeyboardOptions(
                    keyboardType = KeyboardType.Decimal,
                    imeAction = ImeAction.Done,
                ),
                keyboardActions = KeyboardActions(
                    onDone = {
                        submitTarget(input, dispatch)
                        keyboard?.hide()
                    },
                ),
                modifier = Modifier
                    .weight(1f)
                    .heightIn(min = 50.dp)
                    .clip(RoundedCornerShape(12.dp))
                    .background(Color(0xFF1E2025))
                    .padding(horizontal = 12.dp, vertical = 14.dp)
                    .testTag("adaptive-target-input"),
                decorationBox = { innerTextField ->
                    if (input.isEmpty()) Text("°C", color = LogosPalette.muted, fontSize = 14.sp)
                    innerTextField()
                },
            )
            Button(
                onClick = { submitTarget(input, dispatch); keyboard?.hide() },
                modifier = Modifier.heightIn(min = 50.dp).testTag("adaptive-target-apply"),
                shape = RoundedCornerShape(12.dp),
                colors = ButtonDefaults.buttonColors(
                    containerColor = LogosPalette.gold,
                    contentColor = Color(0xFF171717),
                ),
            ) {
                Text("APPLY", fontSize = 11.sp, fontWeight = FontWeight.Bold)
            }
        }
    }
}

private fun submitTarget(
    input: String,
    dispatch: (SimulatorAction) -> Unit,
) {
    if (input.isBlank()) {
        dispatch(SimulatorAction.ClearAdaptiveTarget)
    } else {
        dispatch(SimulatorAction.SetAdaptiveTargetInput(input))
    }
}

@Composable
private fun ModeButton(
    label: String,
    selected: Boolean,
    modifier: Modifier = Modifier,
    onClick: () -> Unit,
) {
    Button(
        onClick = onClick,
        modifier = modifier.heightIn(min = 50.dp).testTag("mode-${label.lowercase()}"),
        shape = RoundedCornerShape(12.dp),
        colors = ButtonDefaults.buttonColors(
            containerColor = if (selected) LogosPalette.gold else LogosPalette.surfaceRaised,
            contentColor = if (selected) Color(0xFF171717) else LogosPalette.text,
        ),
    ) {
        Text(label, fontSize = 11.sp, fontWeight = FontWeight.Bold)
    }
}

@Composable
private fun PowerControlCard(
    title: String,
    enabled: Boolean,
    speedPercent: Int,
    locked: Boolean,
    powerTag: String,
    speedTag: String,
    onPowerChange: (Boolean) -> Unit,
    onSpeedChange: (Int) -> Unit,
) {
    GlassPanel {
        Text(title, color = LogosPalette.text, fontSize = 15.sp, fontWeight = FontWeight.SemiBold)
        Spacer(Modifier.height(7.dp))
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(
                text = if (locked) "FORCED ON" else if (enabled) "ON" else "OFF",
                color = if (enabled) LogosPalette.gold else LogosPalette.muted,
                fontSize = 10.sp,
                fontWeight = FontWeight.Bold,
            )
            StateButton(
                tag = powerTag,
                enabled = enabled,
                locked = locked,
                onToggle = onPowerChange,
            )
        }
        Spacer(Modifier.height(5.dp))
        PercentControl(
            label = "SPEED",
            percent = speedPercent,
            enabled = true,
            tag = speedTag,
            onChange = onSpeedChange,
        )
    }
}

@Composable
private fun StateButton(
    tag: String,
    enabled: Boolean,
    locked: Boolean,
    onToggle: (Boolean) -> Unit,
) {
    Button(
        onClick = { onToggle(!enabled) },
        enabled = !locked,
        modifier = Modifier.heightIn(min = 50.dp).testTag(tag),
        shape = RoundedCornerShape(12.dp),
        colors = ButtonDefaults.buttonColors(
            containerColor = if (enabled) LogosPalette.gold else LogosPalette.surfaceRaised,
            contentColor = if (enabled) Color(0xFF171717) else LogosPalette.text,
            disabledContainerColor = Color(0xFF4B463B),
            disabledContentColor = LogosPalette.text,
        ),
    ) {
        Text(if (enabled) "ON" else "OFF", fontSize = 11.sp, fontWeight = FontWeight.Bold)
    }
}

@Composable
private fun PercentControl(
    label: String,
    percent: Int,
    enabled: Boolean,
    tag: String,
    onChange: (Int) -> Unit,
) {
    Column {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(label, color = LogosPalette.muted, fontSize = 10.sp, fontWeight = FontWeight.Bold)
            Text(
                text = "${percent}%",
                color = if (enabled) LogosPalette.gold else LogosPalette.muted,
                fontSize = 14.sp,
                fontWeight = FontWeight.Bold,
            )
        }
        Slider(
            value = percent.toFloat(),
            onValueChange = { onChange(it.roundToInt()) },
            valueRange = 0f..100f,
            steps = 9,
            enabled = enabled,
            modifier = Modifier
                .fillMaxWidth()
                .heightIn(min = 50.dp)
                .testTag(tag),
        )
    }
}
