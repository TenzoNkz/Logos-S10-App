import 'package:material_ui/material_ui.dart';

import 'package:logos_s10_ultra/simulation/simulator_state.dart';
import 'package:logos_s10_ultra/ui/app_primitives.dart';
import 'package:logos_s10_ultra/ui/control_screen.dart';
import 'package:logos_s10_ultra/ui/lighting_screen.dart';

enum _Destination { control, lighting }

class LogosS10App extends StatefulWidget {
  const LogosS10App({super.key});

  @override
  State<LogosS10App> createState() => _LogosS10AppState();
}

class _LogosS10AppState extends State<LogosS10App> {
  SimulatorState _simulator = const SimulatorState();
  _Destination _destination = _Destination.control;

  void _dispatch(SimulatorAction action) {
    setState(() {
      _simulator = reduceSimulator(_simulator, action);
    });
  }

  @override
  Widget build(BuildContext context) {
    const scheme = ColorScheme.dark(
      primary: goldColor,
      secondary: goldColor,
      surface: surfaceColor,
      onPrimary: Color(0xFF171717),
      onSurface: primaryTextColor,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LOGOS S10 ULTRA',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: canvasColor,
        sliderTheme: const SliderThemeData(
          activeTrackColor: goldColor,
          inactiveTrackColor: Color(0xFF575B63),
          thumbColor: goldColor,
          overlayColor: Color(0x33E8BD63),
          trackHeight: 3,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return mutedTextColor;
            }
            return states.contains(WidgetState.selected)
                ? goldColor
                : primaryTextColor;
          }),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const Color(0xFF4B463B);
            }
            return states.contains(WidgetState.selected)
                ? const Color(0xFF705A2D)
                : const Color(0xFF454950);
          }),
        ),
      ),
      home: Builder(
        builder: (homeContext) {
          final reducedMotion = MediaQuery.of(homeContext).disableAnimations;
          return Scaffold(
            body: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF1B1D22), canvasColor, Color(0xFF0D0E11)],
                ),
              ),
              child: SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          appHeader(),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  key: const ValueKey('destination-control'),
                                  style: goldButtonStyle(
                                    selected:
                                        _destination == _Destination.control,
                                  ),
                                  onPressed: () => setState(
                                    () => _destination = _Destination.control,
                                  ),
                                  child: const Text('CONTROL'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: FilledButton(
                                  key: const ValueKey('destination-lighting'),
                                  style: goldButtonStyle(
                                    selected:
                                        _destination == _Destination.lighting,
                                  ),
                                  onPressed: () => setState(
                                    () => _destination = _Destination.lighting,
                                  ),
                                  child: const Text('LIGHTING'),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          AnimatedSwitcher(
                            duration: reducedMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 200),
                            child: _destination == _Destination.control
                                ? ControlScreen(
                                    key: const ValueKey('control-screen'),
                                    state: _simulator,
                                    dispatch: _dispatch,
                                  )
                                : LightingScreen(
                                    key: const ValueKey('lighting-screen'),
                                    state: _simulator,
                                    dispatch: _dispatch,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
