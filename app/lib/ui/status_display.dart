import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/simulation/simulator_state.dart';
import 'package:logos_s10_ultra/ui/app_primitives.dart';

class StatusDisplay extends StatelessWidget {
  const StatusDisplay({
    required this.state,
    super.key,
  });

  final SimulatorState state;

  @override
  Widget build(BuildContext context) {
    final telemetry = projectTelemetry(state);
    return Semantics(
      key: const ValueKey('status-display-preview'),
      container: true,
      label: 'Read-only 1.8-inch display preview',
      child: IgnorePointer(
        child: glassPanel(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'LOGOS S10',
                    style: TextStyle(
                      color: primaryTextColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.7,
                    ),
                  ),
                  Text(
                    'SIM',
                    style: TextStyle(
                      color: goldColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 11),
              Row(
                children: [
                  Expanded(
                    child: _Metric(
                      label: 'SIM °C',
                      value: telemetry.temperatureC.toStringAsFixed(1) + '°',
                    ),
                  ),
                  Expanded(
                    child: _Metric(
                      label: 'SIM W',
                      value: telemetry.powerWatts.toStringAsFixed(1),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _Readout(
                    label: 'PELTIER',
                    value: telemetry.peltierEnabled
                        ? telemetry.peltierOutputPercent.toString() + '%'
                        : 'OFF',
                  ),
                  _Readout(
                    label: 'PUMP',
                    value: telemetry.pumpEnabled
                        ? 'ON ' + telemetry.pumpSpeedPercent.toString() + '%'
                        : 'OFF',
                  ),
                  _Readout(
                    label: 'FAN',
                    value: telemetry.fanEnabled
                        ? 'ON ' + telemetry.fanSpeedPercent.toString() + '%'
                        : 'OFF',
                  ),
                  _Readout(
                    label: 'RGB',
                    value: telemetry.rgbEnabled ? 'ON' : 'OFF',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: mutedTextColor,
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: goldColor,
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _Readout extends StatelessWidget {
  const _Readout({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: mutedTextColor,
            fontSize: 8,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: primaryTextColor,
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
