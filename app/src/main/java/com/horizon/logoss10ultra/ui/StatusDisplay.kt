package com.horizon.logoss10ultra.ui

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.horizon.logoss10ultra.simulation.SimulatorState
import com.horizon.logoss10ultra.simulation.projectTelemetry

/** Read-only projection of the shared simulator state; this surface exposes no actions. */
@Composable
fun StatusDisplay(state: SimulatorState) {
    val telemetry = projectTelemetry(state)
    Surface(
        modifier = Modifier
            .fillMaxWidth()
            .testTag("status-display-preview")
            .semantics {
                contentDescription = "Read-only 1.8-inch display preview"
            },
        shape = RoundedCornerShape(16.dp),
        color = androidx.compose.ui.graphics.Color(0xFF15171B),
        border = BorderStroke(1.dp, LogosPalette.border),
    ) {
        Column(
            modifier = Modifier.padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    "LOGOS S10",
                    color = LogosPalette.text,
                    fontSize = 10.sp,
                    fontWeight = FontWeight.Bold,
                    letterSpacing = 0.6.sp,
                )
                Text("SIM", color = LogosPalette.gold, fontSize = 9.sp, fontWeight = FontWeight.Bold)
            }
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                Metric(
                    label = "SIM °C",
                    value = "${String.format(java.util.Locale.US, "%.1f", telemetry.temperatureC)}°",
                    modifier = Modifier.weight(1f),
                )
                Metric(
                    label = "SIM W",
                    value = "${String.format(java.util.Locale.US, "%.1f", telemetry.powerWatts)}",
                    modifier = Modifier.weight(1f),
                )
            }
            Spacer(Modifier.height(1.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Readout("PELTIER", if (telemetry.peltierEnabled) "${telemetry.peltierOutputPercent}%" else "OFF")
                Readout("PUMP", if (telemetry.pumpEnabled) "ON ${telemetry.pumpSpeedPercent}%" else "OFF")
                Readout("FAN", if (telemetry.fanEnabled) "ON ${telemetry.fanSpeedPercent}%" else "OFF")
                Readout("RGB", if (telemetry.rgbEnabled) "ON" else "OFF")
            }
        }
    }
}

@Composable
private fun Metric(
    label: String,
    value: String,
    modifier: Modifier = Modifier,
) {
    Column(
        modifier = modifier,
        verticalArrangement = Arrangement.spacedBy(3.dp),
    ) {
        Text(label, color = LogosPalette.muted, fontSize = 9.sp, fontWeight = FontWeight.Medium)
        Text(value, color = LogosPalette.gold, fontSize = 19.sp, fontWeight = FontWeight.SemiBold)
    }
}

@Composable
private fun Readout(label: String, value: String) {
    Column(verticalArrangement = Arrangement.spacedBy(3.dp)) {
        Text(label, color = LogosPalette.muted, fontSize = 8.sp, fontWeight = FontWeight.Medium)
        Text(value, color = LogosPalette.text, fontSize = 9.sp, fontWeight = FontWeight.Bold)
    }
}
