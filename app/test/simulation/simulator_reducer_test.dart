import 'package:flutter_test/flutter_test.dart';
import 'package:logos_s10_ultra/simulation/simulator_state.dart';

void main() {
  group('Percentage normalization', () {
    test('clamps values and quantizes to ten-point steps', () {
      expect(quantizePercent(-20), 0);
      expect(quantizePercent(4), 0);
      expect(quantizePercent(5), 10);
      expect(quantizePercent(14), 10);
      expect(quantizePercent(15), 20);
      expect(quantizePercent(94), 90);
      expect(quantizePercent(95), 100);
      expect(quantizePercent(140), 100);
      expect(quantizePercent(double.nan), 0);
      expect(quantizePercent(double.infinity), 0);
    });
  });

  group('Peltier and auxiliary interlock', () {
    test('Peltier output is always zero while the master is off', () {
      final initial = const SimulatorState(peltierOutputPercent: 70);
      final ignored = reduceSimulator(
        initial,
        const SetPeltierOutput(90),
      );
      expect(ignored.peltierOutputPercent, 0);

      final enabled = reduceSimulator(
        initial,
        const SetPeltierEnabled(true),
      );
      final output = reduceSimulator(
        enabled,
        const SetPeltierOutput(77),
      );
      expect(output.peltierOutputPercent, 80);

      final stopped = reduceSimulator(
        output,
        const SetPeltierEnabled(false),
      );
      expect(stopped.peltierEnabled, isFalse);
      expect(stopped.peltierOutputPercent, 0);
    });

    test('Peltier on forces Pump and Fan on and rejects individual off', () {
      final initial = const SimulatorState(
        pumpEnabled: false,
        fanEnabled: false,
        pumpSpeedPercent: 40,
        fanSpeedPercent: 60,
      );
      final active = reduceSimulator(
        initial,
        const SetPeltierEnabled(true),
      );

      expect(active.pumpEnabled, isTrue);
      expect(active.fanEnabled, isTrue);
      expect(
        reduceSimulator(active, const SetPumpEnabled(false)),
        active,
      );
      expect(
        reduceSimulator(active, const SetFanEnabled(false)),
        active,
      );
      expect(
        reduceSimulator(active, const SetPumpSpeed(73)).pumpSpeedPercent,
        70,
      );
    });

    test('Peltier off unlocks independent controls without resetting values', () {
      final active = reduceSimulator(
        const SimulatorState(
          pumpSpeedPercent: 30,
          fanSpeedPercent: 80,
        ),
        const SetPeltierEnabled(true),
      );
      final adjusted = reduceSimulator(
        reduceSimulator(active, const SetPumpSpeed(64)),
        const SetFanSpeed(26),
      );
      final stopped = reduceSimulator(
        adjusted,
        const SetPeltierEnabled(false),
      );

      expect(stopped.peltierOutputPercent, 0);
      expect(stopped.pumpEnabled, isTrue);
      expect(stopped.fanEnabled, isTrue);
      expect(stopped.pumpSpeedPercent, 60);
      expect(stopped.fanSpeedPercent, 30);

      final independent = reduceSimulator(
        reduceSimulator(stopped, const SetPumpEnabled(false)),
        const SetFanEnabled(false),
      );
      expect(independent.pumpEnabled, isFalse);
      expect(independent.fanEnabled, isFalse);
      expect(independent.pumpSpeedPercent, 60);
      expect(independent.fanSpeedPercent, 30);
    });
  });

  group('Adaptive demonstration', () {
    test('uses finite numeric input and a deterministic bounded response', () {
      final adaptive = reduceSimulator(
        const SimulatorState(
          peltierEnabled: true,
          pumpEnabled: true,
          fanEnabled: true,
        ),
        const SetMode(OperatingMode.adaptive),
      );
      final withTarget = reduceSimulator(
        adaptive,
        const SetAdaptiveTargetInput('28.5'),
      );

      expect(withTarget.adaptiveTargetC, 28.5);
      expect(withTarget.peltierOutputPercent, greaterThanOrEqualTo(0));
      expect(withTarget.peltierOutputPercent, lessThanOrEqualTo(100));
      expect(withTarget.peltierOutputPercent % 10, 0);
      expect(
        adaptiveDemoOutputPercent(31.6, 28.5),
        adaptiveDemoOutputPercent(31.6, 28.5),
      );

      for (final input in [
        'not-a-number',
        'NaN',
        'Infinity',
        '-Infinity',
        '',
      ]) {
        expect(
          reduceSimulator(
            withTarget,
            SetAdaptiveTargetInput(input),
          ),
          withTarget,
        );
      }

      expect(adaptiveDemoOutputPercent(1.0e300, -1.0e300), 100);
      expect(adaptiveDemoOutputPercent(-1.0e300, 1.0e300), 0);
    });

    test('has no implied target until a value is applied and clears cleanly', () {
      final active = reduceSimulator(
        const SimulatorState(),
        const SetPeltierEnabled(true),
      );
      final adaptive = reduceSimulator(
        active,
        const SetMode(OperatingMode.adaptive),
      );
      expect(adaptive.adaptiveTargetC, isNull);
      expect(adaptive.peltierOutputPercent, 0);

      final targeted = reduceSimulator(
        adaptive,
        const SetAdaptiveTargetInput('30'),
      );
      expect(targeted.peltierOutputPercent, isNot(0));

      final cleared = reduceSimulator(
        targeted,
        const ClearAdaptiveTarget(),
      );
      expect(cleared.adaptiveTargetC, isNull);
      expect(cleared.peltierOutputPercent, 0);
    });
  });

  group('Telemetry and lighting projection', () {
    test('telemetry is a read-only projection of simulator state', () {
      final state = reduceSimulator(
        const SimulatorState(
          peltierOutputPercent: 70,
          rgbEnabled: false,
          pumpSpeedPercent: 40,
          fanSpeedPercent: 80,
        ),
        const SetPeltierEnabled(true),
      );
      final telemetry = projectTelemetry(state);

      expect(telemetry.temperatureC, state.demoTemperatureC);
      expect(telemetry.powerWatts, greaterThan(0));
      expect(telemetry.peltierEnabled, state.peltierEnabled);
      expect(
        telemetry.peltierOutputPercent,
        state.peltierOutputPercent,
      );
      expect(telemetry.pumpEnabled, state.pumpEnabled);
      expect(telemetry.pumpSpeedPercent, state.pumpSpeedPercent);
      expect(telemetry.fanEnabled, state.fanEnabled);
      expect(telemetry.fanSpeedPercent, state.fanSpeedPercent);
      expect(telemetry.rgbEnabled, state.rgbEnabled);
    });

    test('RGB presentation actions only change local state', () {
      final updated = reduceSimulator(
        reduceSimulator(
          reduceSimulator(
            const SimulatorState(),
            const SetRgbEnabled(false),
          ),
          const SetRgbPreset(RgbPreset.ice),
        ),
        const SetRgbBrightness(77),
      );
      final effected = reduceSimulator(
        updated,
        const SetLightingEffect(LightingEffect.pulse),
      );

      expect(effected.rgbEnabled, isFalse);
      expect(effected.rgbPreset, RgbPreset.ice);
      expect(effected.rgbBrightnessPercent, 80);
      expect(effected.lightingEffect, LightingEffect.pulse);
    });
  });
}
