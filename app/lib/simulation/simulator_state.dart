enum OperatingMode { manual, adaptive }

enum RgbPreset {
  gold(0xFFFFC85A, 'Gold'),
  ice(0xFF78DDF2, 'Ice'),
  violet(0xFFB7A0FF, 'Violet'),
  crimson(0xFFFF7D91, 'Crimson');

  const RgbPreset(this.argb, this.label);

  final int argb;
  final String label;
}

enum LightingEffect {
  staticEffect('Static'),
  pulse('Pulse'),
  spectrum('Spectrum');

  const LightingEffect(this.label);

  final String label;
}

class SimulatorState {
  const SimulatorState({
    this.mode = OperatingMode.manual,
    this.peltierEnabled = false,
    this.peltierOutputPercent = 0,
    this.pumpEnabled = false,
    this.pumpSpeedPercent = 50,
    this.fanEnabled = false,
    this.fanSpeedPercent = 50,
    this.demoTemperatureC = 31.6,
    this.adaptiveTargetC,
    this.rgbEnabled = true,
    this.rgbPreset = RgbPreset.gold,
    this.rgbBrightnessPercent = 60,
    this.lightingEffect = LightingEffect.staticEffect,
  });

  final OperatingMode mode;
  final bool peltierEnabled;
  final int peltierOutputPercent;
  final bool pumpEnabled;
  final int pumpSpeedPercent;
  final bool fanEnabled;
  final int fanSpeedPercent;

  /// Generated demonstration data. This is not a physical sensor reading.
  final double demoTemperatureC;
  final double? adaptiveTargetC;

  final bool rgbEnabled;
  final RgbPreset rgbPreset;
  final int rgbBrightnessPercent;
  final LightingEffect lightingEffect;

  SimulatorState copyWith({
    OperatingMode? mode,
    bool? peltierEnabled,
    int? peltierOutputPercent,
    bool? pumpEnabled,
    int? pumpSpeedPercent,
    bool? fanEnabled,
    int? fanSpeedPercent,
    double? demoTemperatureC,
    double? adaptiveTargetC,
    bool clearAdaptiveTarget = false,
    bool? rgbEnabled,
    RgbPreset? rgbPreset,
    int? rgbBrightnessPercent,
    LightingEffect? lightingEffect,
  }) {
    return SimulatorState(
      mode: mode ?? this.mode,
      peltierEnabled: peltierEnabled ?? this.peltierEnabled,
      peltierOutputPercent:
          peltierOutputPercent ?? this.peltierOutputPercent,
      pumpEnabled: pumpEnabled ?? this.pumpEnabled,
      pumpSpeedPercent: pumpSpeedPercent ?? this.pumpSpeedPercent,
      fanEnabled: fanEnabled ?? this.fanEnabled,
      fanSpeedPercent: fanSpeedPercent ?? this.fanSpeedPercent,
      demoTemperatureC: demoTemperatureC ?? this.demoTemperatureC,
      adaptiveTargetC: clearAdaptiveTarget
          ? null
          : adaptiveTargetC ?? this.adaptiveTargetC,
      rgbEnabled: rgbEnabled ?? this.rgbEnabled,
      rgbPreset: rgbPreset ?? this.rgbPreset,
      rgbBrightnessPercent:
          rgbBrightnessPercent ?? this.rgbBrightnessPercent,
      lightingEffect: lightingEffect ?? this.lightingEffect,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SimulatorState &&
        other.mode == mode &&
        other.peltierEnabled == peltierEnabled &&
        other.peltierOutputPercent == peltierOutputPercent &&
        other.pumpEnabled == pumpEnabled &&
        other.pumpSpeedPercent == pumpSpeedPercent &&
        other.fanEnabled == fanEnabled &&
        other.fanSpeedPercent == fanSpeedPercent &&
        other.demoTemperatureC == demoTemperatureC &&
        other.adaptiveTargetC == adaptiveTargetC &&
        other.rgbEnabled == rgbEnabled &&
        other.rgbPreset == rgbPreset &&
        other.rgbBrightnessPercent == rgbBrightnessPercent &&
        other.lightingEffect == lightingEffect;
  }

  @override
  int get hashCode => Object.hash(
        mode,
        peltierEnabled,
        peltierOutputPercent,
        pumpEnabled,
        pumpSpeedPercent,
        fanEnabled,
        fanSpeedPercent,
        demoTemperatureC,
        adaptiveTargetC,
        rgbEnabled,
        rgbPreset,
        rgbBrightnessPercent,
        lightingEffect,
      );
}

sealed class SimulatorAction {
  const SimulatorAction();
}

final class SetMode extends SimulatorAction {
  const SetMode(this.mode);
  final OperatingMode mode;
}

final class SetPeltierEnabled extends SimulatorAction {
  const SetPeltierEnabled(this.enabled);
  final bool enabled;
}

final class SetPeltierOutput extends SimulatorAction {
  const SetPeltierOutput(this.percent);
  final int percent;
}

final class SetPumpEnabled extends SimulatorAction {
  const SetPumpEnabled(this.enabled);
  final bool enabled;
}

final class SetPumpSpeed extends SimulatorAction {
  const SetPumpSpeed(this.percent);
  final int percent;
}

final class SetFanEnabled extends SimulatorAction {
  const SetFanEnabled(this.enabled);
  final bool enabled;
}

final class SetFanSpeed extends SimulatorAction {
  const SetFanSpeed(this.percent);
  final int percent;
}

final class SetAdaptiveTargetInput extends SimulatorAction {
  const SetAdaptiveTargetInput(this.text);
  final String text;
}

final class ClearAdaptiveTarget extends SimulatorAction {
  const ClearAdaptiveTarget();
}

final class SetRgbEnabled extends SimulatorAction {
  const SetRgbEnabled(this.enabled);
  final bool enabled;
}

final class SetRgbPreset extends SimulatorAction {
  const SetRgbPreset(this.preset);
  final RgbPreset preset;
}

final class SetRgbBrightness extends SimulatorAction {
  const SetRgbBrightness(this.percent);
  final int percent;
}

final class SetLightingEffect extends SimulatorAction {
  const SetLightingEffect(this.effect);
  final LightingEffect effect;
}

int quantizePercent(num value) {
  if (!value.isFinite) return 0;
  final bounded = value.round().clamp(0, 100);
  return (((bounded + 5) ~/ 10) * 10).clamp(0, 100).toInt();
}

int adaptiveDemoOutputPercent(double temperatureC, double? targetC) {
  if (!temperatureC.isFinite || targetC == null || !targetC.isFinite) {
    return 0;
  }
  final error = temperatureC - targetC;
  if (!error.isFinite) return error > 0 ? 100 : 0;
  final request = (50.0 + error * 16.0).clamp(0.0, 100.0);
  return quantizePercent(request);
}

SimulatorState _normalize(SimulatorState state) {
  final peltierOn = state.peltierEnabled;
  return state.copyWith(
    peltierOutputPercent:
        peltierOn ? quantizePercent(state.peltierOutputPercent) : 0,
    pumpEnabled: state.pumpEnabled || peltierOn,
    pumpSpeedPercent: quantizePercent(state.pumpSpeedPercent),
    fanEnabled: state.fanEnabled || peltierOn,
    fanSpeedPercent: quantizePercent(state.fanSpeedPercent),
    rgbBrightnessPercent: quantizePercent(state.rgbBrightnessPercent),
  );
}

/// Pure, deterministic simulation reducer. It has no platform or device access.
SimulatorState reduceSimulator(
  SimulatorState state,
  SimulatorAction action,
) {
  final current = _normalize(state);

  if (action is SetMode) {
    final output = action.mode == OperatingMode.adaptive &&
            current.peltierEnabled
        ? adaptiveDemoOutputPercent(
            current.demoTemperatureC,
            current.adaptiveTargetC,
          )
        : current.peltierOutputPercent;
    return _normalize(current.copyWith(
      mode: action.mode,
      peltierOutputPercent: output,
    ));
  }

  if (action is SetPeltierEnabled) {
    if (action.enabled) {
      final output = current.mode == OperatingMode.adaptive
          ? adaptiveDemoOutputPercent(
              current.demoTemperatureC,
              current.adaptiveTargetC,
            )
          : current.peltierOutputPercent;
      return _normalize(current.copyWith(
        peltierEnabled: true,
        peltierOutputPercent: output,
        pumpEnabled: true,
        fanEnabled: true,
      ));
    }
    return _normalize(current.copyWith(
      peltierEnabled: false,
      peltierOutputPercent: 0,
    ));
  }

  if (action is SetPeltierOutput) {
    if (!current.peltierEnabled ||
        current.mode != OperatingMode.manual) {
      return current;
    }
    return _normalize(current.copyWith(
      peltierOutputPercent: action.percent,
    ));
  }

  if (action is SetPumpEnabled) {
    if (current.peltierEnabled && !action.enabled) return current;
    return _normalize(current.copyWith(pumpEnabled: action.enabled));
  }

  if (action is SetPumpSpeed) {
    return _normalize(current.copyWith(
      pumpSpeedPercent: action.percent,
    ));
  }

  if (action is SetFanEnabled) {
    if (current.peltierEnabled && !action.enabled) return current;
    return _normalize(current.copyWith(fanEnabled: action.enabled));
  }

  if (action is SetFanSpeed) {
    return _normalize(current.copyWith(
      fanSpeedPercent: action.percent,
    ));
  }

  if (action is SetAdaptiveTargetInput) {
    final parsed = double.tryParse(action.text.trim());
    if (parsed == null || !parsed.isFinite) return current;
    final output = current.peltierEnabled &&
            current.mode == OperatingMode.adaptive
        ? adaptiveDemoOutputPercent(current.demoTemperatureC, parsed)
        : current.peltierOutputPercent;
    return _normalize(current.copyWith(
      adaptiveTargetC: parsed,
      peltierOutputPercent: output,
    ));
  }

  if (action is ClearAdaptiveTarget) {
    return _normalize(current.copyWith(
      clearAdaptiveTarget: true,
      peltierOutputPercent:
          current.peltierEnabled &&
                  current.mode == OperatingMode.adaptive
              ? 0
              : current.peltierOutputPercent,
    ));
  }

  if (action is SetRgbEnabled) {
    return _normalize(current.copyWith(rgbEnabled: action.enabled));
  }

  if (action is SetRgbPreset) {
    return _normalize(current.copyWith(rgbPreset: action.preset));
  }

  if (action is SetRgbBrightness) {
    return _normalize(current.copyWith(
      rgbBrightnessPercent: action.percent,
    ));
  }

  if (action is SetLightingEffect) {
    return _normalize(current.copyWith(lightingEffect: action.effect));
  }

  throw ArgumentError.value(action, 'action', 'Unsupported simulator action.');
}

class TelemetryProjection {
  const TelemetryProjection({
    required this.temperatureC,
    required this.powerWatts,
    required this.peltierEnabled,
    required this.peltierOutputPercent,
    required this.pumpEnabled,
    required this.pumpSpeedPercent,
    required this.fanEnabled,
    required this.fanSpeedPercent,
    required this.rgbEnabled,
    required this.rgbPreset,
  });

  final double temperatureC;
  final double powerWatts;
  final bool peltierEnabled;
  final int peltierOutputPercent;
  final bool pumpEnabled;
  final int pumpSpeedPercent;
  final bool fanEnabled;
  final int fanSpeedPercent;
  final bool rgbEnabled;
  final RgbPreset rgbPreset;
}

TelemetryProjection projectTelemetry(SimulatorState state) {
  final peltierWatts = state.peltierEnabled
      ? state.peltierOutputPercent * 0.22
      : 0.0;
  final pumpWatts =
      state.pumpEnabled ? state.pumpSpeedPercent * 0.018 : 0.0;
  final fanWatts =
      state.fanEnabled ? state.fanSpeedPercent * 0.012 : 0.0;
  final rgbWatts = state.rgbEnabled
      ? state.rgbBrightnessPercent * 0.004
      : 0.0;
  final demoWatts =
      ((peltierWatts + pumpWatts + fanWatts + rgbWatts) * 10).round() /
          10.0;

  return TelemetryProjection(
    temperatureC: state.demoTemperatureC,
    powerWatts: demoWatts,
    peltierEnabled: state.peltierEnabled,
    peltierOutputPercent: state.peltierOutputPercent,
    pumpEnabled: state.pumpEnabled,
    pumpSpeedPercent: state.pumpSpeedPercent,
    fanEnabled: state.fanEnabled,
    fanSpeedPercent: state.fanSpeedPercent,
    rgbEnabled: state.rgbEnabled,
    rgbPreset: state.rgbPreset,
  );
}
