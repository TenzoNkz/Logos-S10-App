import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/simulation/simulator_state.dart';
import 'package:logos_s10_ultra/ui/lighting_screen.dart';
import 'package:logos_s10_ultra/ui/logos_s10_app.dart';

void main() {
  testWidgets('shows English branding and only the two primary destinations', (
    tester,
  ) async {
    await tester.pumpWidget(const LogosS10App());

    expect(find.text('LOGOS S10 ULTRA'), findsOneWidget);
    expect(find.text('DEVELOPED BY HORIZON'), findsOneWidget);
    expect(find.text('SIM'), findsOneWidget);
    expect(find.text('CONTROL'), findsWidgets);
    expect(find.text('LIGHTING'), findsOneWidget);
    expect(find.text('PELTIER OUTPUT'), findsOneWidget);
    expect(find.text('SIM °C'), findsOneWidget);
    expect(find.text('SIM W'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('destination-lighting')));
    await tester.pumpAndSettle();

    expect(find.text('BRIGHTNESS'), findsOneWidget);
    expect(find.text('COLOR'), findsOneWidget);
    expect(find.text('EFFECT'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('destination-control')));
    await tester.pumpAndSettle();
    expect(find.text('PELTIER OUTPUT'), findsOneWidget);
  });

  testWidgets(
    'Peltier interlock forces Pump and Fan on and locks their switches',
    (tester) async {
      await tester.pumpWidget(const LogosS10App());

      final peltier = find.byKey(const ValueKey('peltier-power-toggle'));
      await tester.ensureVisible(peltier);
      await tester.tap(peltier);
      await tester.pumpAndSettle();

      final pump = tester.widget<Switch>(
        find.byKey(const ValueKey('pump-power-toggle')),
      );
      final fan = tester.widget<Switch>(
        find.byKey(const ValueKey('fan-power-toggle')),
      );
      final pumpSpeed = tester.widget<Slider>(
        find.byKey(const ValueKey('pump-speed')),
      );

      expect(pump.value, isTrue);
      expect(pump.onChanged, isNull);
      expect(fan.value, isTrue);
      expect(fan.onChanged, isNull);
      expect(pumpSpeed.onChanged, isNotNull);
      expect(find.text('FORCED ON'), findsNWidgets(2));

      await tester.tap(peltier);
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Switch>(find.byKey(const ValueKey('pump-power-toggle')))
            .onChanged,
        isNotNull,
      );
      expect(
        tester
            .widget<Switch>(find.byKey(const ValueKey('fan-power-toggle')))
            .onChanged,
        isNotNull,
      );
    },
  );

  testWidgets('telemetry preview is explicitly read-only', (tester) async {
    await tester.pumpWidget(const LogosS10App());

    final preview = find.byKey(const ValueKey('status-display-preview'));
    expect(preview, findsOneWidget);
    expect(
      find.descendant(of: preview, matching: find.byType(IgnorePointer)),
      findsOneWidget,
    );
    expect(find.text('SIM °C'), findsOneWidget);
    expect(find.text('SIM W'), findsOneWidget);
  });

  testWidgets(
    'Adaptive target rejects malformed values with English feedback',
    (tester) async {
      await tester.pumpWidget(const LogosS10App());

      await tester.tap(find.byKey(const ValueKey('mode-adaptive')));
      await tester.pumpAndSettle();

      final input = find.byKey(const ValueKey('adaptive-target-input'));
      await tester.ensureVisible(input);
      await tester.enterText(input, 'NaN');
      await tester.tap(find.byKey(const ValueKey('adaptive-target-apply')));
      await tester.pumpAndSettle();

      expect(find.text('Enter a finite numeric value.'), findsOneWidget);

      await tester.enterText(input, '28.5');
      await tester.tap(find.byKey(const ValueKey('adaptive-target-apply')));
      await tester.pumpAndSettle();

      expect(find.text('Enter a finite numeric value.'), findsNothing);
    },
  );

  testWidgets('RGB presets and effects update the local Lighting surface', (
    tester,
  ) async {
    await tester.pumpWidget(const LogosS10App());

    await tester.tap(find.byKey(const ValueKey('destination-lighting')));
    await tester.pumpAndSettle();

    final icePreset = find.byKey(const ValueKey('rgb-preset-ice'));
    await tester.ensureVisible(icePreset);
    await tester.tap(icePreset);
    await tester.pumpAndSettle();
    final spectrumEffect = find.byKey(
      const ValueKey('lighting-effect-spectrum'),
    );
    await tester.ensureVisible(spectrumEffect);
    await tester.tap(spectrumEffect);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('rgb-effect-preview')), findsOneWidget);
    expect(find.text('BRIGHTNESS'), findsOneWidget);
    expect(
      tester
          .widget<Slider>(find.byKey(const ValueKey('rgb-brightness')))
          .onChanged,
      isNotNull,
    );
  });

  testWidgets(
    'Lighting preview disables transitions for reduced-motion users',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: child!,
          ),
          home: LightingScreen(state: const SimulatorState(), dispatch: (_) {}),
        ),
      );

      final preview = tester.widget<AnimatedContainer>(
        find.byKey(const ValueKey('rgb-effect-preview')),
      );
      expect(preview.duration, Duration.zero);
    },
  );
}
