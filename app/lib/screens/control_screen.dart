import 'package:material_ui/material_ui.dart';

import '../simulator/simulator_state.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_panel.dart';

class ControlScreen extends StatelessWidget {
  const ControlScreen({
    super.key,
    required this.state,
    required this.onEvent,
  });

  final SimulatorState state;
  final ValueChanged<SimulatorEvent> onEvent;

  bool get _canAdjustPeltierOutput =>
      state.peltierEnabled && state.mode == OperatingMode.manual;

  void _handlePeltierOutput(double value) {
    onEvent(SetPeltierOutput(value));
  }

  void _handlePeltierEnabled(bool value) {
    onEvent(SetPeltierEnabled(value));
  }

  void _handleAdaptiveTarget(double value) {
    onEvent(SetAdaptiveTarget(value));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionHeading(
                  title: 'OPERATING MODE',
                  subtitle: 'Local simulator control',
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('Manual'),
                      selected: state.mode == OperatingMode.manual,
                      onSelected: (_) => onEvent(
                        const SetOperatingMode(OperatingMode.manual),
                      ),
                    ),
                    ChoiceChip(
                      label: const Text('Adaptive'),
                      selected: state.mode == OperatingMode.adaptive,
                      onSelected: (_) => onEvent(
                        const SetOperatingMode(OperatingMode.adaptive),
                      ),
                    ),
                  ],
                ),
                if (state.mode == OperatingMode.adaptive) ...[
                  const SizedBox(height: 16),
                  _AdaptiveTargetField(
                    value: state.adaptiveTargetC,
                    onChanged: _handleAdaptiveTarget,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Adaptive response: ${state.adaptiveDemoOutput}%',
                    style: const TextStyle(
                      color: AppColors.ice,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Demo only. No sensor or physical control loop is connected.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionHeading(
                  title: 'PELTIER',
                  subtitle: 'Thermoelectric output simulation',
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Master power',
                        style: TextStyle(
                          color: AppColors.primaryText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      key: const ValueKey('peltier-master-switch'),
                      value: state.peltierEnabled,
                      onChanged: _handlePeltierEnabled,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Peltier Output',
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                    Text(
                      '${state.peltierOutput}%',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Slider(
                  key: const ValueKey('peltier-output-slider'),
                  value: state.peltierOutput.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 10,
                  label: '${state.peltierOutput}%',
                  semanticFormatterCallback: _formatPeltierOutput,
                  onChanged: _canAdjustPeltierOutput
                      ? _handlePeltierOutput
                      : null,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 16,
                      color: AppColors.secondaryText,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Fixed-voltage supply',
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Text(
                      'NOT USER-ADJUSTABLE',
                      style: const TextStyle(
                        color: AppColors.mutedText,
                        fontSize: 10,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _DeviceControlPanel(
            title: 'Pump',
            icon: Icons.water_drop_outlined,
            enabled: state.pumpEnabled,
            speed: state.pumpSpeed,
            interlocked: state.peltierEnabled,
            switchKey: const ValueKey('pump-enable-switch'),
            speedKey: const ValueKey('pump-speed-slider'),
            onEnabled: (value) => onEvent(SetPumpEnabled(value)),
            onSpeed: (value) => onEvent(SetPumpSpeed(value)),
          ),
          const SizedBox(height: 14),
          _DeviceControlPanel(
            title: 'Fan',
            icon: Icons.air,
            enabled: state.fanEnabled,
            speed: state.fanSpeed,
            interlocked: state.peltierEnabled,
            switchKey: const ValueKey('fan-enable-switch'),
            speedKey: const ValueKey('fan-speed-slider'),
            onEnabled: (value) => onEvent(SetFanEnabled(value)),
            onSpeed: (value) => onEvent(SetFanSpeed(value)),
          ),
          const SizedBox(height: 14),
          _TelemetryPreview(state: state),
        ],
      ),
    );
  }
}

class _AdaptiveTargetField extends StatelessWidget {
  const _AdaptiveTargetField({
    required this.value,
    required this.onChanged,
  });

  final double value;
  final ValueChanged<double> onChanged;

  void _handleTextChanged(String text) {
    final parsed = double.tryParse(text);
    if (parsed == null || !parsed.isFinite || parsed <= 0) return;
    onChanged(parsed);
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: const ValueKey('adaptive-target-field'),
      initialValue: value.toStringAsFixed(1),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: const InputDecoration(
        labelText: 'Demo target (°C)',
        helperText: 'Simulation input only; not an operating limit.',
        border: OutlineInputBorder(),
      ),
      onChanged: _handleTextChanged,
    );
  }
}

class _DeviceControlPanel extends StatelessWidget {
  const _DeviceControlPanel({
    required this.title,
    required this.icon,
    required this.enabled,
    required this.speed,
    required this.interlocked,
    required this.switchKey,
    required this.speedKey,
    required this.onEnabled,
    required this.onSpeed,
  });

  final String title;
  final IconData icon;
  final bool enabled;
  final int speed;
  final bool interlocked;
  final Key switchKey;
  final Key speedKey;
  final ValueChanged<bool> onEnabled;
  final ValueChanged<double> onSpeed;

  String _formatSpeed(double value) => '$title speed ${value.round()} percent';

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.gold, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (interlocked)
                const Text(
                  'INTERLOCK ACTIVE',
                  style: TextStyle(
                    color: AppColors.ice,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  enabled ? 'ON' : 'OFF',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),
                ),
              ),
              Switch(
                key: switchKey,
                value: enabled,
                onChanged: interlocked ? null : onEnabled,
              ),
            ],
          ),
          if (interlocked)
            const Padding(
              padding: EdgeInsets.only(bottom: 6),
              child: Text(
                'LOCKED BY PELTIER INTERLOCK',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 11,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$title speed',
                style: const TextStyle(color: AppColors.secondaryText),
              ),
              Text(
                '$speed%',
                style: const TextStyle(
                  color: AppColors.gold,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Slider(
            key: speedKey,
            value: speed.toDouble(),
            min: 0,
            max: 100,
            divisions: 10,
            label: '$speed%',
            semanticFormatterCallback: _formatSpeed,
            onChanged: onSpeed,
          ),
        ],
      ),
    );
  }
}

class _TelemetryPreview extends StatelessWidget {
  const _TelemetryPreview({required this.state});

  final SimulatorState state;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: _SectionHeading(
                  title: '1.8-INCH TELEMETRY PREVIEW',
                  subtitle: 'Read-only · simulated values',
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                child: const Text(
                  'SIM',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.25,
            children: [
              _TelemetryMetric(
                label: 'SIM °C',
                value: state.simulatedTemperatureC.toStringAsFixed(1),
              ),
              _TelemetryMetric(
                label: 'SIM W',
                value: state.simulatedPowerW.toStringAsFixed(1),
              ),
              _TelemetryMetric(
                label: 'PELTIER OUTPUT',
                value: '${state.peltierOutput}%',
              ),
              _TelemetryMetric(
                label: 'PUMP SPEED',
                value: '${state.pumpSpeed}%',
              ),
              _TelemetryMetric(
                label: 'FAN SPEED',
                value: '${state.fanSpeed}%',
              ),
              _TelemetryMetric(
                label: 'RGB STATE',
                value: state.rgbEnabled ? 'ON' : 'OFF',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TelemetryMetric extends StatelessWidget {
  const _TelemetryMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.panelRaised,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.7)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.mutedText,
              fontSize: 9,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.primaryText,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

String _formatPeltierOutput(double value) => 'Peltier ${value.round()} percent';

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.primaryText,
            fontWeight: FontWeight.w800,
            fontSize: 12,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.secondaryText,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
