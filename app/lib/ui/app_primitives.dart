import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

const canvasColor = Color(0xFF111216);
const surfaceColor = Color(0xD92A2D33);
const raisedSurfaceColor = Color(0xEE343840);
const goldColor = Color(0xFFE8BD63);
const primaryTextColor = Color(0xFFF2F2F3);
const mutedTextColor = Color(0xFFA6A9B0);
const subtleBorderColor = Color(0x42FFFFFF);

Widget glassPanel({
  required Widget child,
  EdgeInsetsGeometry padding = const EdgeInsets.all(16),
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: BackdropFilter(
      filter: ui.ImageFilter.blur(sigmaX: 2.2, sigmaY: 2.2),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xE832353B), Color(0xD91D2025)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: subtleBorderColor),
          boxShadow: const [
            BoxShadow(
              color: Color(0x39000000),
              blurRadius: 18,
              offset: Offset(0, 7),
            ),
          ],
        ),
        child: Padding(padding: padding, child: child),
      ),
    ),
  );
}

Widget sectionHeading(String text) {
  return Text(
    text,
    style: const TextStyle(
      color: mutedTextColor,
      fontSize: 10,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.15,
    ),
  );
}

Widget percentControl({
  required String label,
  required int percent,
  required ValueChanged<int> onChanged,
  required Key key,
  bool enabled = true,
}) {
  final normalized = percent.clamp(0, 100);
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: mutedTextColor,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          Text(
            '$normalized%',
            style: TextStyle(
              color: enabled ? goldColor : mutedTextColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      Semantics(
        label: label,
        value: '$normalized percent',
        child: Slider(
          key: key,
          value: normalized.toDouble(),
          min: 0,
          max: 100,
          divisions: 10,
          onChanged: enabled
              ? (value) => onChanged(value.round())
              : null,
        ),
      ),
    ],
  );
}

Widget labeledSwitch({
  required String label,
  required bool value,
  required ValueChanged<bool>? onChanged,
  required Key key,
  String? status,
}) {
  return Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              status ?? (value ? 'ON' : 'OFF'),
              style: TextStyle(
                color: value ? goldColor : mutedTextColor,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.7,
              ),
            ),
          ],
        ),
      ),
      Semantics(
        label: '$label power',
        value: value ? 'On' : 'Off',
        child: Switch(
          key: key,
          value: value,
          onChanged: onChanged,
        ),
      ),
    ],
  );
}

ButtonStyle goldButtonStyle({bool selected = true}) {
  return FilledButton.styleFrom(
    minimumSize: const Size(48, 50),
    backgroundColor: selected ? goldColor : raisedSurfaceColor,
    foregroundColor: selected ? const Color(0xFF171717) : primaryTextColor,
    disabledBackgroundColor: const Color(0xFF4B463B),
    disabledForegroundColor: primaryTextColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(13),
    ),
    textStyle: const TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.65,
    ),
  );
}

Widget appHeader() {
  return Padding(
    padding: const EdgeInsets.only(top: 8, bottom: 2),
    child: Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LOGOS S10 ULTRA',
                style: TextStyle(
                  color: primaryTextColor,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.55,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'DEVELOPED BY HORIZON',
                style: TextStyle(
                  color: mutedTextColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.05,
                ),
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFF332C20),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xAAE8BD63)),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: goldColor,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(width: 6, height: 6),
                ),
                SizedBox(width: 7),
                Text(
                  'SIM',
                  style: TextStyle(
                    color: goldColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
