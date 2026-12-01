# LOGOS S10 ULTRA

An Android-only, offline, local-state simulator for the LOGOS S10 ULTRA control and lighting interface.

## Toolchain

- Flutter stable 3.50.1
- Dart 3.14.0
- Android application ID: `com.horizon.logoss10ultra`
- Material UI: `material_ui 1.11.1`

## Hosted verification

Run all Flutter and Pub commands on the pinned GitHub Actions runner:

```sh
flutter pub get --enforce-lockfile
dart format --output=none --set-exit-if-changed lib test
flutter analyze --fatal-infos
flutter test --reporter expanded
```

## Simulator boundary

All controls, telemetry values, adaptive responses and RGB effects are demonstrations stored in local App state. The App has no network, Bluetooth, USB, serial, GPIO, sensor or actuator interface. SIM values are not measurements and do not establish physical operating limits or safety.
