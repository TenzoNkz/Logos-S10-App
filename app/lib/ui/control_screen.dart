import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/simulation/simulator_state.dart';
import 'package:logos_s10_ultra/ui/app_primitives.dart';
import 'package:logos_s10_ultra/ui/status_display.dart';

class ControlScreen extends StatelessWidget {
  const ControlScreen({
    required this.state,
    required this.dispatch,
    super.key,
  });

  final SimulatorState state;
  final ValueChanged<SimulatorAction> dispatch;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        glassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              sectionHeading('OPERATING MODE'),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      key: const ValueKey('mode-manual'),
                      style: goldButtonStyle(
                        selected: state.mode == OperatingMode.manual,
                      ),
                      onPressed: () =>
                          dispatch(const SetMode(OperatingMode.manual)),
                      child: const Text('MANUAL'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      key: const ValueKey('mode-adaptive'),
                      style: goldButtonStyle(
                        selected: state.mode == OperatingMode.adaptive,
                      ),
                      onPressed: () =>
                          dispatch(const SetMode(OperatingMode.adaptive)),
                      child: const Text('ADAPTIVE'),
                    ),
                  ),
                ],
              ),
              if (state.mode == OperatingMode.adaptive) ...[
                const SizedBox(height: 14),
                AdaptiveTargetInput(
                  targetC: state.adaptiveTargetC,
                  onApply: (text) {
                    if (text.trim().isEmpty) {
                      dispatch(const ClearAdaptiveTarget());
                    } else {
                      dispatch(SetAdaptiveTargetInput(text));
                    }
                  },
                ),
              ],
            ],
          ),
        ),
        glassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'PELTIER',
                style: TextStyle(
                  color: primaryTextColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 7),
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FIXED VOLTAGE',
                          style: TextStyle(
                            color: mutedTextColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.65,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'SUPPLY RAIL',
                          style: TextStyle(
                            color: mutedTextColor,
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                  labeledSwitch(
                    label: 'Peltier',
                    value: state.peltierEnabled,
                    onChanged: (value) =>
                        dispatch(SetPeltierEnabled(value)),
                    key: const ValueKey('peltier-power-toggle'),
                  ),
                ],
              ),
              percentControl(
                label: 'PELTIER OUTPUT',
                percent: state.peltierOutputPercent,
                enabled: state.peltierEnabled &&
                    state.mode == OperatingMode.manual,
                key: const ValueKey('peltier-output'),
                onChanged: (value) =>
                    dispatch(SetPeltierOutput(value)),
              ),
            ],
          ),
        ),
        _PowerControlCard(
          title: 'PUMP',
          enabled: state.pumpEnabled,
          speedPercent: state.pumpSpeedPercent,
          locked: state.peltierEnabled,
          powerKey: const ValueKey('pump-power-toggle'),
          speedKey: const ValueKey('pump-speed'),
          onPowerChanged: (value) =>
              dispatch(SetPumpEnabled(value)),
          onSpeedChanged: (value) =>
              dispatch(SetPumpSpeed(value)),
        ),
        _PowerControlCard(
          title: 'FAN',
          enabled: state.fanEnabled,
          speedPercent: state.fanSpeedPercent,
          locked: state.peltierEnabled,
          powerKey: const ValueKey('fan-power-toggle'),
          speedKey: const ValueKey('fan-speed'),
          onPowerChanged: (value) =>
              dispatch(SetFanEnabled(value)),
          onSpeedChanged: (value) =>
              dispatch(SetFanSpeed(value)),
        ),
        sectionHeading('1.8-INCH DISPLAY'),
        StatusDisplay(state: state),
      ],
    );
  }
}

class AdaptiveTargetInput extends StatefulWidget {
  const AdaptiveTargetInput({
    required this.targetC,
    required this.onApply,
    super.key,
  });

  final double? targetC;
  final ValueChanged<String> onApply;

  @override
  State<AdaptiveTargetInput> createState() => _AdaptiveTargetInputState();
}

class _AdaptiveTargetInputState extends State<AdaptiveTargetInput> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.targetC?.toString() ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant AdaptiveTargetInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetC != widget.targetC) {
      _controller.text = widget.targetC?.toString() ?? '';
      _error = null;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _apply() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      widget.onApply(text);
      setState(() => _error = null);
      return;
    }
    final parsed = double.tryParse(text);
    if (parsed == null || !parsed.isFinite) {
      setState(() => _error = 'Enter a finite numeric value.');
      return;
    }
    widget.onApply(text);
    setState(() => _error = null);
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        sectionHeading('BATTERY TEMPERATURE TARGET'),
        const SizedBox(height: 7),
        Row(
          children: [
            Expanded(
              child: TextField(
                key: const ValueKey('adaptive-target-input'),
                controller: _controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _apply(),
                style: const TextStyle(
                  color: primaryTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: '°C',
                  hintStyle: const TextStyle(color: mutedTextColor),
                  errorText: _error,
                  filled: true,
                  fillColor: const Color(0xFF1E2025),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              key: const ValueKey('adaptive-target-apply'),
              style: goldButtonStyle(),
              onPressed: _apply,
              child: const Text('APPLY'),
            ),
          ],
        ),
      ],
    );
  }
}

class _PowerControlCard extends StatelessWidget {
  const _PowerControlCard({
    required this.title,
    required this.enabled,
    required this.speedPercent,
    required this.locked,
    required this.powerKey,
    required this.speedKey,
    required this.onPowerChanged,
    required this.onSpeedChanged,
  });

  final String title;
  final bool enabled;
  final int speedPercent;
  final bool locked;
  final Key powerKey;
  final Key speedKey;
  final ValueChanged<bool> onPowerChanged;
  final ValueChanged<int> onSpeedChanged;

  @override
  Widget build(BuildContext context) {
    return glassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: primaryTextColor,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.45,
            ),
          ),
          const SizedBox(height: 7),
          labeledSwitch(
            label: title,
            value: enabled,
            onChanged: locked ? null : onPowerChanged,
            key: powerKey,
            status: locked ? 'FORCED ON' : null,
          ),
          percentControl(
            label: 'SPEED',
            percent: speedPercent,
            enabled: true,
            key: speedKey,
            onChanged: onSpeedChanged,
          ),
        ],
      ),
    );
  }
}
