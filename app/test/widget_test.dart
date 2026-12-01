import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/main.dart';
import 'package:logos_s10_ultra/simulator/simulator_state.dart';

void main() {
  group('Simulator state transitions', () {
    test('Peltier ON forces Pump and Fan ON', () {
      final state = reduceSimulatorState(
        const SimulatorState(),
        const SetPeltierEnabled(true),
      );

      expect(state.peltierEnabled, isTrue);
      expect(state.pumpEnabled, isTrue);
      expect(state.fanEnabled, isTrue);
    });

    test('Pump and Fan cannot be switched OFF while Peltier is ON', () {
      final active = reduceSimulatorState(
        const SimulatorState(),
        const SetPeltierEnabled(true),
      );

      final pumpAttempt = reduceSimulatorState(
        active,
        const SetPumpEnabled(false),
      );
      final fanAttempt = reduceSimulatorState(
        active,
        const SetFanEnabled(false),
      );

      expect(pumpAttempt.pumpEnabled, isTrue);
      expect(fanAttempt.fanEnabled, isTrue);
      expect(identical(pumpAttempt, active), isTrue);
      expect(identical(fanAttempt, active), isTrue);
    });

    test('Peltier OFF zeros output and retains Pump and Fan state and speeds', () {
      var state = reduceSimulatorState(
        const SimulatorState(),
        const SetPeltierEnabled(true),
      );
      state = reduceSimulatorState(state, const SetPeltierOutput(60));
      state = reduceSimulatorState(state, const SetPumpSpeed(40));
      state = reduceSimulatorState(state, const SetFanSpeed(80));

      final stopped = reduceSimulatorState(
        state,
        const SetPeltierEnabled(false),
      );

      expect(stopped.peltierEnabled, isFalse);
      expect(stopped.peltierOutput, 0);
      expect(stopped.pumpEnabled, isTrue);
      expect(stopped.fanEnabled, isTrue);
      expect(stopped.pumpSpeed, 40);
      expect(stopped.fanSpeed, 80);
    });

    test('Pump and Fan remain independently controllable while Peltier is OFF', () {
      var state = const SimulatorState();
      state = reduceSimulatorState(state, const SetPumpEnabled(true));
      state = reduceSimulatorState(state, const SetFanEnabled(true));
      state = reduceSimulatorState(state, const SetPumpEnabled(false));
      state = reduceSimulatorState(state, const SetFanEnabled(false));

      expect(state.pumpEnabled, isFalse);
      expect(state.fanEnabled, isFalse);
    });

    test('Output and speed values are clamped and quantized in ten-point steps', () {
      var state = reduceSimulatorState(
        const SimulatorState(),
        const SetPeltierEnabled(true),
      );
      state = reduceSimulatorState(state, const SetPeltierOutput(47));
      state = reduceSimulatorState(state, const SetPumpSpeed(106));
      state = reduceSimulatorState(state, const SetFanSpeed(-7));

      expect(state.peltierOutput, 50);
      expect(state.pumpSpeed, 100);
      expect(state.fanSpeed, 0);
    });

    test('Adaptive response is bounded and rejects invalid targets', () {
      var state = reduceSimulatorState(
        const SimulatorState(),
        const SetOperatingMode(OperatingMode.adaptive),
      );
      state = reduceSimulatorState(state, const SetPeltierEnabled(true));

      expect(state.peltierOutput, inInclusiveRange(0, 100));
      expect(state.peltierOutput % 10, 0);

      final unchanged = reduceSimulatorState(
        state,
        const SetAdaptiveTarget(double.nan),
      );
      expect(identical(unchanged, state), isTrue);
    });

    test('Peltier output is inhibited while its master power is OFF', () {
      final state = reduceSimulatorState(
        const SimulatorState(),
        const SetPeltierOutput(70),
      );

      expect(state.peltierEnabled, isFalse);
      expect(state.peltierOutput, 0);
    });
  });

  testWidgets('App exposes its two specified destinations and SIM header', (
    tester,
  ) async {
    await tester.pumpWidget(const LogosS10App());

    expect(find.text('LOGOS S10 ULTRA'), findsOneWidget);
    expect(find.text('DEVELOPED BY HORIZON'), findsOneWidget);
    expect(find.text('SIM'), findsNWidgets(2));
    expect(find.text('Peltier Output'), findsOneWidget);
    expect(find.text('SIM °C'), findsOneWidget);
    expect(find.text('SIM W'), findsOneWidget);
    expect(find.text('Control'), findsOneWidget);
    expect(find.text('Lighting'), findsOneWidget);

    await tester.tap(find.text('Lighting'));
    await tester.pumpAndSettle();

    expect(find.text('RGB LIGHTING'), findsOneWidget);
    expect(find.text('COLOR PRESETS'), findsOneWidget);
    expect(find.text('LIGHTING EFFECT'), findsOneWidget);
  });

  testWidgets('Peltier master activates Pump and Fan interlocks', (
    tester,
  ) async {
    await tester.pumpWidget(const LogosS10App());

    await tester.tap(find.byKey(const ValueKey('peltier-master-switch')));
    await tester.pumpAndSettle();

    expect(find.text('LOCKED BY PELTIER INTERLOCK'), findsNWidgets(2));

    final pumpSwitch = tester.widget<Switch>(
      find.byKey(const ValueKey('pump-enable-switch')),
    );
    final fanSwitch = tester.widget<Switch>(
      find.byKey(const ValueKey('fan-enable-switch')),
    );

    expect(pumpSwitch.value, isTrue);
    expect(pumpSwitch.onChanged, isNull);
    expect(fanSwitch.value, isTrue);
    expect(fanSwitch.onChanged, isNull);
  });
}
