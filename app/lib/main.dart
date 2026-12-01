import 'package:material_ui/material_ui.dart';

import 'screens/control_screen.dart';
import 'screens/lighting_screen.dart';
import 'simulator/simulator_state.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const LogosS10App());
}

class LogosS10App extends StatefulWidget {
  const LogosS10App({super.key});

  @override
  State<LogosS10App> createState() => _LogosS10AppState();
}

class _LogosS10AppState extends State<LogosS10App> {
  SimulatorState _simulator = const SimulatorState();
  int _destinationIndex = 0;

  void _dispatch(SimulatorEvent event) {
    setState(() {
      _simulator = reduceSimulatorState(_simulator, event);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LOGOS S10 ULTRA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.gold,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: AppColors.canvas,
        sliderTheme: const SliderThemeData(
          activeTrackColor: AppColors.gold,
          thumbColor: AppColors.gold,
          inactiveTrackColor: AppColors.border,
          overlayColor: Color(0x22D6B46B),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.panel,
          indicatorColor: AppColors.gold.withValues(alpha: 0.16),
          labelTextStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      home: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const _BrandHeader(),
              Expanded(
                child: IndexedStack(
                  index: _destinationIndex,
                  children: [
                    ControlScreen(
                      state: _simulator,
                      onEvent: _dispatch,
                    ),
                    LightingScreen(
                      state: _simulator,
                      onEvent: _dispatch,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _destinationIndex,
          onDestinationSelected: (index) {
            setState(() {
              _destinationIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.tune_outlined),
              selectedIcon: Icon(Icons.tune),
              label: 'Control',
            ),
            NavigationDestination(
              icon: Icon(Icons.lightbulb_outline),
              selectedIcon: Icon(Icons.lightbulb),
              label: 'Lighting',
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 17, 20, 13),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LOGOS S10 ULTRA',
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'DEVELOPED BY HORIZON',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.34),
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, size: 7, color: AppColors.gold),
                SizedBox(width: 7),
                Text(
                  'SIM',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
