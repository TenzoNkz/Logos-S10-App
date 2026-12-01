import 'package:material_ui/material_ui.dart';

import '../simulator/simulator_state.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_panel.dart';

class LightingScreen extends StatelessWidget {
  const LightingScreen({
    super.key,
    required this.state,
    required this.onEvent,
  });

  final SimulatorState state;
  final ValueChanged<SimulatorEvent> onEvent;

  void _handleRgbEnabled(bool value) {
    onEvent(SetRgbEnabled(value));
  }

  void _handleRgbPreset(RgbPreset value) {
    onEvent(SetRgbPreset(value));
  }

  void _handleRgbBrightness(double value) {
    onEvent(SetRgbBrightness(value));
  }

  void _handleLightingEffect(LightingEffect value) {
    onEvent(SetLightingEffect(value));
  }

  @override
  Widget build(BuildContext context) {
    final selectedColor = _colorForPreset(state.rgbPreset);
    var glowOpacity = 0.0;
    var previewTitle = _presetLabel(state.rgbPreset);
    var previewCaption = '${state.rgbBrightness}%';
    previewCaption = '$previewCaption · ${_effectLabel(state.lightingEffect)}';
    var previewTextColor = selectedColor;
    var previewBorderColor = AppColors.border;

    if (state.rgbEnabled) {
      glowOpacity = state.rgbBrightness / 100 * 0.34;
      previewBorderColor = selectedColor.withValues(alpha: 0.78);
    } else {
      previewTitle = 'RGB OFF';
      previewCaption = 'Local preview disabled';
      previewTextColor = AppColors.secondaryText;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RGB LIGHTING',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Local color and effect preview',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'RGB power',
                        style: TextStyle(
                          color: AppColors.primaryText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      key: const ValueKey('rgb-master-switch'),
                      value: state.rgbEnabled,
                      onChanged: _handleRgbEnabled,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'COLOR PRESETS',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 9,
                  runSpacing: 8,
                  children: _buildPresetChoices(),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Brightness',
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                    Text(
                      '${state.rgbBrightness}%',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Slider(
                  key: const ValueKey('rgb-brightness-slider'),
                  value: state.rgbBrightness.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 10,
                  label: '${state.rgbBrightness}%',
                  semanticFormatterCallback: _formatBrightness,
                  onChanged: _handleRgbBrightness,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LIGHTING EFFECT',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 9,
                  runSpacing: 8,
                  children: _buildEffectChoices(),
                ),
                const SizedBox(height: 16),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  height: 118,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.canvas,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: previewBorderColor),
                    boxShadow: [
                      if (glowOpacity > 0)
                        BoxShadow(
                          color: selectedColor.withValues(alpha: glowOpacity),
                          blurRadius: 26,
                          spreadRadius: 1,
                        ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        previewTitle,
                        style: TextStyle(
                          color: previewTextColor,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        previewCaption,
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Preview only. No LED hardware is connected.',
                  style: TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPresetChoices() {
    final choices = <Widget>[];
    for (final preset in RgbPreset.values) {
      choices.add(
        ChoiceChip(
          label: Text(_presetLabel(preset)),
          selected: state.rgbPreset == preset,
          onSelected: (_) => _handleRgbPreset(preset),
          selectedColor: _selectedPresetColor(preset),
        ),
      );
    }
    return choices;
  }

  List<Widget> _buildEffectChoices() {
    final choices = <Widget>[];
    for (final effect in LightingEffect.values) {
      choices.add(
        ChoiceChip(
          label: Text(_effectLabel(effect)),
          selected: state.lightingEffect == effect,
          onSelected: (_) => _handleLightingEffect(effect),
        ),
      );
    }
    return choices;
  }
}

String _presetLabel(RgbPreset preset) {
  return switch (preset) {
    RgbPreset.ice => 'Ice',
    RgbPreset.violet => 'Violet',
    RgbPreset.amber => 'Amber',
    RgbPreset.emerald => 'Emerald',
    RgbPreset.crimson => 'Crimson',
  };
}

String _effectLabel(LightingEffect effect) {
  return switch (effect) {
    LightingEffect.steady => 'Steady',
    LightingEffect.pulse => 'Pulse',
    LightingEffect.spectrum => 'Spectrum',
  };
}

String _formatBrightness(double value) => 'RGB ${value.round()} percent';

Color _selectedPresetColor(RgbPreset preset) {
  return _colorForPreset(preset).withValues(alpha: 0.24);
}

Color _colorForPreset(RgbPreset preset) {
  return switch (preset) {
    RgbPreset.ice => AppColors.ice,
    RgbPreset.violet => const Color(0xFFAA8BDE),
    RgbPreset.amber => AppColors.gold,
    RgbPreset.emerald => const Color(0xFF79C8A3),
    RgbPreset.crimson => const Color(0xFFE47C82),
  };
}
