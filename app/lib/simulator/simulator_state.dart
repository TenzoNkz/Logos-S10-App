enum OperatingMode { manual, adaptive }

enum RgbPreset { ice, violet, amber, emerald, crimson }

enum LightingEffect { steady, pulse, spectrum }

sealed class SimulatorEvent {
  const SimulatorEvent();
}

final class SetOperatingMode extends SimulatorEvent {
  const SetOperatingMode(this.mode);
  final OperatingMode mode;
}

final class SetPeltierEnabled extends SimulatorEvent {
  const SetPeltierEnabled(this.enabled);
  final bool enabled;
}

final class SetPeltierOutput extends SimulatorEvent {
  const SetPeltierOutput(this.value);
  final num value;
}

final class SetPumpEnabled extends SimulatorEvent {
  const SetPumpEnabled(this.enabled);
  final bool enabled;
}

final class SetPumpSpeed extends SimulatorEvent {
  const SetPumpSpeed(this.value);
  final num value;
}

final class SetFanEnabled extends SimulatorEvent {
  const SetFanEnabled(this.enabled);
  final bool enabled;
}

final class SetFanSpeed extends SimulatorEvent {
  const SetFanSpeed(this.value);
  final num value;
}

final class SetAdaptiveTarget extends SimulatorEvent {
  const SetAdaptiveTarget(this.value);
  final double value;
}

final class SetRgbEnabled extends SimulatorEvent {
  const SetRgbEnabled(this.enabled);
  final bool enabled;
}

final class SetRgbPreset extends SimulatorEvent {
  const SetRgbPreset(this.preset);
  final RgbPreset preset;
}

final class SetRgbBrightness extends SimulatorEvent {
  const SetRgbBrightness(this.value);
  final num value;
}

final class SetLightingEffect extends SimulatorEvent {
  const SetLightingEffect(this.effect);
  final LightingEffect effect;
}

class SimulatorState {
  const SimulatorState({
    this.mode = OperatingMode.manual,
    this.peltierEnabled = false,
    this.peltierOutput = 0,
    this.pumpEnabled = false,
    this.pumpSpeed = 40,
    this.fanEnabled = false,
    this.fanSpeed = 50,
    this.adaptiveTargetC = 30.0,
    this.rgbEnabled = true,
    this.rgbPreset = RgbPreset.ice,
    this.rgbBrightness = 70,
    this.lightingEffect = LightingEffect.steady,
  });

  final OperatingMode mode;
  final bool peltierEnabled;
  final int peltierOutput;
  final bool pumpEnabled;
  final int pumpSpeed;
  final bool fanEnabled;
  final int fanSpeed;
  final double adaptiveTargetC;
  final bool rgbEnabled;
  final RgbPreset rgbPreset;
  final int rgbBrightness;
  final LightingEffect lightingEffect;

  double get simulatedTemperatureC {
    final cooling = peltierEnabled ? peltierOutput * 0.045 : 0.0;
    final pumpOffset = pumpEnabled ? 0.0 : 0.8;
    final fanOffset = fanEnabled ? 0.0 : 0.6;
    return 31.2 - cooling + pumpOffset + fanOffset;
  }

  double get simulatedPowerW {
    final peltierPower = peltierEnabled ? peltierOutput * 0.32 : 0.0;
    final pumpPower = pumpEnabled ? 2.8 : 0.0;
    final fanPower = fanEnabled ? 1.6 : 0.0;
    return peltierPower + pumpPower + fanPower;
  }

  int get adaptiveDemoOutput => adaptiveDemoOutputFor(adaptiveTargetC);

  SimulatorState copyWith({
    OperatingMode? mode,
    bool? peltierEnabled,
    int? peltierOutput,
    bool? pumpEnabled,
    int? pumpSpeed,
    bool? fanEnabled,
    int? fanSpeed,
    double? adaptiveTargetC,
    bool? rgbEnabled,
    RgbPreset? rgbPreset,
    int? rgbBrightness,
    LightingEffect? lightingEffect,
  }) {
    return SimulatorState(
      mode: mode ?? this.mode,
      peltierEnabled: peltierEnabled ?? this.peltierEnabled,
      peltierOutput: peltierOutput ?? this.peltierOutput,
      pumpEnabled: pumpEnabled ?? this.pumpEnabled,
      pumpSpeed: pumpSpeed ?? this.pumpSpeed,
      fanEnabled: fanEnabled ?? this.fanEnabled,
      fanSpeed: fanSpeed ?? this.fanSpeed,
      adaptiveTargetC: adaptiveTargetC ?? this.adaptiveTargetC,
      rgbEnabled: rgbEnabled ?? this.rgbEnabled,
      rgbPreset: rgbPreset ?? this.rgbPreset,
      rgbBrightness: rgbBrightness ?? this.rgbBrightness,
      lightingEffect: lightingEffect ?? this.lightingEffect,
    );
  }
}

int quantizePercentage(num value) {
  if (!value.isFinite) return 0;
  final bounded = value.clamp(0, 100);
  final stepped = (bounded / 10).round() * 10;
  return stepped.clamp(0, 100).toInt();
}

int adaptiveDemoOutputFor(double targetC) {
  if (!targetC.isFinite || targetC <= 0) return 0;
  return quantizePercentage((31.0 - targetC) * 10);
}

SimulatorState reduceSimulatorState(
  SimulatorState state,
  SimulatorEvent event,
) {
  if (event is SetOperatingMode) {
    final next = state.copyWith(mode: event.mode);
    if (next.mode == OperatingMode.adaptive && next.peltierEnabled) {
      return next.copyWith(peltierOutput: next.adaptiveDemoOutput);
    }
    return next;
  }

  if (event is SetPeltierEnabled) {
    if (!event.enabled) {
      return state.copyWith(peltierEnabled: false, peltierOutput: 0);
    }
    final next = state.copyWith(
      peltierEnabled: true,
      pumpEnabled: true,
      fanEnabled: true,
    );
    if (next.mode == OperatingMode.adaptive) {
      return next.copyWith(peltierOutput: next.adaptiveDemoOutput);
    }
    return next;
  }

  if (event is SetPeltierOutput) {
    if (!state.peltierEnabled || state.mode == OperatingMode.adaptive) {
      return state;
    }
    return state.copyWith(peltierOutput: quantizePercentage(event.value));
  }

  if (event is SetPumpEnabled) {
    if (state.peltierEnabled && !event.enabled) return state;
    return state.copyWith(pumpEnabled: event.enabled);
  }

  if (event is SetPumpSpeed) {
    return state.copyWith(pumpSpeed: quantizePercentage(event.value));
  }

  if (event is SetFanEnabled) {
    if (state.peltierEnabled && !event.enabled) return state;
    return state.copyWith(fanEnabled: event.enabled);
  }

  if (event is SetFanSpeed) {
    return state.copyWith(fanSpeed: quantizePercentage(event.value));
  }

  if (event is SetAdaptiveTarget) {
    if (!event.value.isFinite || event.value <= 0) return state;
    final next = state.copyWith(adaptiveTargetC: event.value);
    if (next.mode == OperatingMode.adaptive && next.peltierEnabled) {
      return next.copyWith(peltierOutput: next.adaptiveDemoOutput);
    }
    return next;
  }

  if (event is SetRgbEnabled) {
    return state.copyWith(rgbEnabled: event.enabled);
  }

  if (event is SetRgbPreset) {
    return state.copyWith(rgbPreset: event.preset);
  }

  if (event is SetRgbBrightness) {
    return state.copyWith(rgbBrightness: quantizePercentage(event.value));
  }

  if (event is SetLightingEffect) {
    return state.copyWith(lightingEffect: event.effect);
  }

  return state;
}
