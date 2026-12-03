import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/main.dart';
import 'package:logos_s10_ultra/simulator/simulator_state.dart';

void main() {
  final flutterRoot = Platform.environment['FLUTTER_ROOT']!;
  final dartExecutable = '$flutterRoot/bin/cache/dart-sdk/bin/dart';
  final formattingPreview = Process.runSync(
    dartExecutable,
    ['format', '--output=show', 'test/widget_test.dart'],
  );
  stdout.write(formattingPreview.stdout);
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

    test(
      'Peltier OFF resets output and preserves Pump/Fan state and speeds',
      () {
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
      },
    );

    test(
      'Pump and Fan stay independently controllable when Peltier is OFF',
      () {
        var state = const SimulatorState();
        state = reduceSimulatorState(state, const SetPumpEnabled(true));
        state = reduceSimulatorState(state, const SetFanEnabled(true));
        state = reduceSimulatorState(state, const SetPumpEnabled(false));
        state = reduceSimulatorState(state, const SetFanEnabled(false));

        expect(state.pumpEnabled, isFalse);
        expect(state.fanEnabled, isFalse);
      },
    );

    test('Output and speeds clamp to ten-point steps', () {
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

    test(
      'Manual Peltier output requires an enabled master and Manual mode',
      () {
        var state = const SimulatorState();
        final offAttempt = reduceSimulatorState(
          state,
          const SetPeltierOutput(70),
        );
        expect(identical(offAttempt, state), isTrue);
        expect(offAttempt.peltierOutput, 0);

        state = reduceSimulatorState(state, const SetPeltierEnabled(true));
        state = reduceSimulatorState(state, const SetPeltierOutput(40));
        expect(state.peltierOutput, 40);

        state = reduceSimulatorState(
          state,
          const SetOperatingMode(OperatingMode.adaptive),
        );
        expect(state.peltierOutput, state.adaptiveDemoOutput);

        final adaptiveManualAttempt = reduceSimulatorState(
          state,
          const SetPeltierOutput(90),
        );
        expect(identical(adaptiveManualAttempt, state), isTrue);

        state = reduceSimulatorState(state, const SetAdaptiveTarget(26.2));
        expect(state.peltierOutput, 50);

        state = reduceSimulatorState(
          state,
          const SetOperatingMode(OperatingMode.manual),
        );
        expect(state.peltierOutput, 50);

        state = reduceSimulatorState(state, const SetPeltierOutput(47));
        expect(state.peltierOutput, 50);
      },
    );

    test('Adaptive target updates a bounded and quantized demo output', () {
      var state = reduceSimulatorState(
        const SimulatorState(),
        const SetOperatingMode(OperatingMode.adaptive),
      );
      state = reduceSimulatorState(state, const SetPeltierEnabled(true));

      expect(state.adaptiveTargetC, 30.0);
      expect(state.peltierOutput, 10);

      state = reduceSimulatorState(state, const SetAdaptiveTarget(24.4));

      expect(state.adaptiveTargetC, 24.4);
      expect(state.adaptiveDemoOutput, 70);
      expect(state.peltierOutput, 70);
      expect(state.peltierOutput, inInclusiveRange(0, 100));
      expect(state.peltierOutput % 10, 0);

      state = reduceSimulatorState(state, const SetAdaptiveTarget(10));
      expect(state.peltierOutput, 100);

      state = reduceSimulatorState(state, const SetAdaptiveTarget(35));
      expect(state.peltierOutput, 0);
    });

    test('Adaptive target rejects non-finite and non-positive values', () {
      final state = reduceSimulatorState(
        reduceSimulatorState(
          const SimulatorState(),
          const SetOperatingMode(OperatingMode.adaptive),
        ),
        const SetPeltierEnabled(true),
      );

      for (final invalidTarget in <double>[
        double.nan,
        double.infinity,
        double.negativeInfinity,
        0,
        -1,
      ]) {
        final unchanged = reduceSimulatorState(
          state,
          SetAdaptiveTarget(invalidTarget),
        );
        expect(identical(unchanged, state), isTrue);
      }
    });

    test('RGB power, preset, brightness and effect transitions stay local', () {
      var state = const SimulatorState();
      state = reduceSimulatorState(state, const SetRgbEnabled(false));
      state = reduceSimulatorState(
        state,
        const SetRgbPreset(RgbPreset.violet),
      );
      state = reduceSimulatorState(state, const SetRgbBrightness(83));
      state = reduceSimulatorState(
        state,
        const SetLightingEffect(LightingEffect.spectrum),
      );

      expect(state.rgbEnabled, isFalse);
      expect(state.rgbPreset, RgbPreset.violet);
      expect(state.rgbBrightness, 80);
      expect(state.lightingEffect, LightingEffect.spectrum);

      state = reduceSimulatorState(state, const SetRgbBrightness(106));
      expect(state.rgbBrightness, 100);

      state = reduceSimulatorState(state, const SetRgbBrightness(-7));
      expect(state.rgbBrightness, 0);

      state = reduceSimulatorState(state, const SetRgbEnabled(true));
      expect(state.rgbEnabled, isTrue);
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

  testWidgets('App navigation', (tester) async {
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

  testWidgets(
    'Manual and Adaptive controls expose only valid Peltier input',
    (tester) async {
      await tester.pumpWidget(const LogosS10App());

      var outputSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('peltier-output-slider')),
      );
      expect(outputSlider.onChanged, isNull);

      await tester.tap(find.byKey(const ValueKey('peltier-master-switch')));
      await tester.pumpAndSettle();

      outputSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('peltier-output-slider')),
      );
      expect(outputSlider.onChanged, isNotNull);

      outputSlider.onChanged!(46);
      await tester.pump();

      outputSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('peltier-output-slider')),
      );
      expect(outputSlider.value, 50);

      await tester.tap(find.text('Adaptive'));
      await tester.pumpAndSettle();

      outputSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('peltier-output-slider')),
      );
      expect(outputSlider.onChanged, isNull);
      expect(
        find.byKey(const ValueKey('adaptive-target-field')),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const ValueKey('adaptive-target-field')),
        '24.0',
      );
      await tester.pumpAndSettle();

      outputSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('peltier-output-slider')),
      );
      expect(outputSlider.value, 70);
      expect(outputSlider.onChanged, isNull);

      await tester.tap(find.text('Manual'));
      await tester.pumpAndSettle();

      outputSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('peltier-output-slider')),
      );
      expect(outputSlider.value, 70);
      expect(outputSlider.onChanged, isNotNull);
    },
  );

  testWidgets(
    'Peltier interlock preserves Pump/Fan speed controls and unlocks OFF',
    (tester) async {
      await tester.pumpWidget(const LogosS10App());

      await tester.tap(find.byKey(const ValueKey('peltier-master-switch')));
      await tester.pumpAndSettle();

      expect(find.text('LOCKED BY PELTIER INTERLOCK'), findsNWidgets(2));

      var pumpSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('pump-enable-switch')),
      );
      var fanSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('fan-enable-switch')),
      );

      expect(pumpSwitch.value, isTrue);
      expect(pumpSwitch.onChanged, isNull);
      expect(fanSwitch.value, isTrue);
      expect(fanSwitch.onChanged, isNull);

      var pumpSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('pump-speed-slider')),
      );
      var fanSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('fan-speed-slider')),
      );

      expect(pumpSlider.onChanged, isNotNull);
      expect(fanSlider.onChanged, isNotNull);

      pumpSlider.onChanged!(64);
      fanSlider.onChanged!(87);
      await tester.pump();

      pumpSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('pump-speed-slider')),
      );
      fanSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('fan-speed-slider')),
      );
      expect(pumpSlider.value, 60);
      expect(fanSlider.value, 90);

      await tester.tap(find.byKey(const ValueKey('peltier-master-switch')));
      await tester.pumpAndSettle();

      pumpSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('pump-enable-switch')),
      );
      fanSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('fan-enable-switch')),
      );
      pumpSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('pump-speed-slider')),
      );
      fanSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('fan-speed-slider')),
      );

      expect(pumpSwitch.value, isTrue);
      expect(pumpSwitch.onChanged, isNotNull);
      expect(fanSwitch.value, isTrue);
      expect(fanSwitch.onChanged, isNotNull);
      expect(pumpSlider.value, 60);
      expect(fanSlider.value, 90);

      pumpSwitch.onChanged!(false);
      await tester.pump();

      pumpSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('pump-enable-switch')),
      );
      fanSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('fan-enable-switch')),
      );
      expect(pumpSwitch.value, isFalse);
      expect(fanSwitch.value, isTrue);

      fanSwitch.onChanged!(false);
      await tester.pump();

      fanSwitch = tester.widget<Switch>(
        find.byKey(const ValueKey('fan-enable-switch')),
      );
      expect(fanSwitch.value, isFalse);
    },
  );

  testWidgets(
    'Lighting controls update the shared telemetry RGB state',
    (tester) async {
      await tester.pumpWidget(const LogosS10App());

      await tester.tap(find.text('Lighting'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Violet'));
      await tester.pumpAndSettle();

      final violetChip = tester.widget<ChoiceChip>(
        find.widgetWithText(ChoiceChip, 'Violet'),
      );
      expect(violetChip.selected, isTrue);

      await tester.tap(find.text('Spectrum'));
      await tester.pumpAndSettle();

      final spectrumChip = tester.widget<ChoiceChip>(
        find.widgetWithText(ChoiceChip, 'Spectrum'),
      );
      expect(spectrumChip.selected, isTrue);

      var brightnessSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('rgb-brightness-slider')),
      );
      expect(brightnessSlider.onChanged, isNotNull);
      brightnessSlider.onChanged!(83);
      await tester.pump();

      brightnessSlider = tester.widget<Slider>(
        find.byKey(const ValueKey('rgb-brightness-slider')),
      );
      expect(brightnessSlider.value, 80);
      expect(find.text('80% · Spectrum'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('rgb-master-switch')));
      await tester.pumpAndSettle();

      expect(find.text('RGB OFF'), findsOneWidget);
      expect(find.text('Local preview disabled'), findsOneWidget);

      await tester.tap(find.text('Control'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('RGB STATE'));

      final telemetryGrid = find.ancestor(
        of: find.text('RGB STATE'),
        matching: find.byType(GridView),
      );
      expect(telemetryGrid, findsOneWidget);
      expect(
        find.descendant(of: telemetryGrid, matching: find.text('OFF')),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Telemetry preview is simulated, derived and read-only',
    (tester) async {
      await tester.pumpWidget(const LogosS10App());

      await tester.ensureVisible(find.text('SIM °C'));

      expect(find.text('SIM °C'), findsOneWidget);
      expect(find.text('SIM W'), findsOneWidget);
      expect(find.text('Read-only · simulated values'), findsOneWidget);

      final telemetryGrid = find.ancestor(
        of: find.text('SIM °C'),
        matching: find.byType(GridView),
      );
      expect(telemetryGrid, findsOneWidget);

      expect(
        find.descendant(of: telemetryGrid, matching: find.text('32.6')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: telemetryGrid, matching: find.text('0.0')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: telemetryGrid, matching: find.text('40%')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: telemetryGrid, matching: find.text('50%')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: telemetryGrid, matching: find.text('ON')),
        findsOneWidget,
      );

      expect(
        find.descendant(of: telemetryGrid, matching: find.byType(Slider)),
        findsNothing,
      );
      expect(
        find.descendant(of: telemetryGrid, matching: find.byType(Switch)),
        findsNothing,
      );
      expect(
        find.descendant(of: telemetryGrid, matching: find.byType(Checkbox)),
        findsNothing,
      );
    },
  );
}
