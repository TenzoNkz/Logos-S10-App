import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/simulation/simulator_state.dart';
import 'package:logos_s10_ultra/ui/app_primitives.dart';

class LightingScreen extends StatelessWidget {
  const LightingScreen({
    required this.state,
    required this.dispatch,
    super.key,
  });

  final SimulatorState state;
  final ValueChanged<SimulatorAction> dispatch;

  Color get _activeColor => Color(state.rgbPreset.argb);

  BoxDecoration _previewDecoration(BuildContext context) {
    final reducedMotion = MediaQuery.of(context).disableAnimations;
    final opacity = state.rgbEnabled
        ? state.rgbBrightnessPercent / 100.0
        : 0.0;
    if (!state.rgbEnabled) {
      return BoxDecoration(
        color: raisedSurfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: subtleBorderColor),
      );
    }

    return switch (state.lightingEffect) {
      LightingEffect.staticEffect => BoxDecoration(
          color: _activeColor.withValues(alpha: opacity),
          borderRadius: BorderRadius.circular(14),
        ),
      LightingEffect.pulse => BoxDecoration(
          color: _activeColor.withValues(alpha: 
            (reducedMotion ? opacity : opacity * 0.72),
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: goldColor.withValues(alpha: 150 / 255.0), width: 1.5),
          boxShadow: reducedMotion
              ? const []
              : [
                  BoxShadow(
                    color: _activeColor.withValues(alpha: 65 / 255.0),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
        ),
      LightingEffect.spectrum => BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFFFF647C).withValues(alpha: opacity),
              const Color(0xFFFFD66B).withValues(alpha: opacity),
              const Color(0xFF78DDF2).withValues(alpha: opacity),
              const Color(0xFFB7A0FF).withValues(alpha: opacity),
            ],
          ),
          borderRadius: BorderRadius.circular(14),
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final previewDecoration = _previewDecoration(context);
    final transitionDuration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 200);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        glassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'RGB',
                style: TextStyle(
                  color: primaryTextColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 7),
              labeledSwitch(
                label: 'RGB',
                value: state.rgbEnabled,
                onChanged: (value) =>
                    dispatch(SetRgbEnabled(value)),
                key: const ValueKey('rgb-power-toggle'),
              ),
              const SizedBox(height: 10),
              sectionHeading('PREVIEW'),
              const SizedBox(height: 7),
              AnimatedContainer(
                key: const ValueKey('rgb-effect-preview'),
                duration: transitionDuration,
                height: 58,
                decoration: previewDecoration,
              ),
            ],
          ),
        ),
        glassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'COLOR',
                style: TextStyle(
                  color: primaryTextColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: RgbPreset.values.map((preset) {
                  final selected = state.rgbPreset == preset;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: OutlinedButton(
                        key: ValueKey('rgb-preset-' + preset.name),
                        onPressed: () =>
                            dispatch(SetRgbPreset(preset)),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(48, 50),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          backgroundColor: Color(preset.argb),
                          foregroundColor: const Color(0xFF151515),
                          side: BorderSide(
                            color: selected
                                ? primaryTextColor
                                : Color(preset.argb),
                            width: selected ? 2 : 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        child: Text(
                          preset.label.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        glassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'BRIGHTNESS',
                    style: TextStyle(
                      color: primaryTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    state.rgbBrightnessPercent.toString() + '%',
                    style: const TextStyle(
                      color: goldColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Semantics(
                label: 'RGB brightness',
                value: state.rgbBrightnessPercent.toString() + ' percent',
                child: Slider(
                  key: const ValueKey('rgb-brightness'),
                  value: state.rgbBrightnessPercent.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 10,
                  onChanged: state.rgbEnabled
                      ? (value) => dispatch(
                            SetRgbBrightness(value.round()),
                          )
                      : null,
                ),
              ),
            ],
          ),
        ),
        glassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'EFFECT',
                style: TextStyle(
                  color: primaryTextColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              ...LightingEffect.values.map((effect) {
                final selected = state.lightingEffect == effect;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: FilledButton(
                    key: ValueKey('lighting-effect-' + effect.name),
                    style: goldButtonStyle(selected: selected),
                    onPressed: () =>
                        dispatch(SetLightingEffect(effect)),
                    child: Text(effect.label.toUpperCase()),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
