# LOGOS S10 ULTRA — Flutter Android App Specification

## Authority and implementation state

This file is the canonical product/UI specification for the existing Flutter Android simulator. The owner selected Flutter on 2026-11-30. New App source implementation and App-owned tests are Code Full work through `CODE_WORK_PACKAGE`; its dependent Android debug build/QC is Build App work through `BUILD_APP_TASK`. A separately owner-authorized standalone rerun remains a narrowly defined policy exception, but it is not the current owner-selected sequence and must not be revived from the superseded `LOGOS-APP-DEBUG-BUILD-001` packet.

- Current source state: PRESENT under `app/**`. The exact Code Full implementation/source SHA is `ab8001c671ded5eca19cdf696878d79b0cd891ca`; the complete repository tree SHA is `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3` (279 entries; `truncated=false`).
- Current source evidence: Code Full task `LOGOS-APP-REGRESSION-001` is COMPLETED. Source Validation run `47058826393`, job `144088908336`, SUCCESS on exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca`; Flutter 3.50.1 / Dart 3.14.0, locked Pub, formatter, fatal analyzer, inventory and all 15/15 Flutter tests passed. The Code Full delta changed only `app/test/widget_test.dart`.
- Current Child task slots (2026-12-03): `CODE_WORK_PACKAGE = COMPLETED — LOGOS-APP-REGRESSION-001`; `BUILD_APP_TASK = READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-002` in `DEPENDENT_CODE_FULL_BUILD` / `CODE_FULL_COMPLETED` mode. The owner-authored issue trigger remains pending; the Build App workflow has not run. No Android debug APK, checksum or artifact is claimed.
- `LOGOS-FLUTTER-001`, `LOGOS-FLUTTER-CODE-002`, `LOGOS-FLUTTER-REBUILD-001` and the former standalone `LOGOS-APP-DEBUG-BUILD-001` are superseded historical records. The app-absence bootstrap must not be run; do not generate, delete or recreate the existing App project.
- For new implementation work, Diskusi prepares a complete `CODE_WORK_PACKAGE`, Code Full implements and closes it at an exact SHA, and Code Full then issues the linked `BUILD_APP_TASK`. A standalone Build App rerun is a separate owner-authorized mode: its READY packet must identify a completed Parent package whose READY allowlist explicitly covered the exact App source path(s), the exact source/tree SHA, and a successful Source Validation run/job on that SHA. A bare previously validated SHA is not authorization; this Parent mode does not claim or require a Code Full implementation SHA.
- This App is a self-contained Android UI simulator and interactive reference for later ESP32-S3 TFT firmware. It does not connect to or control hardware.
- The superseded Kotlin/Jetpack Compose plan is retained only as history. Do not create Kotlin/Compose source.

## Product identity

- App display name: `LOGOS S10 ULTRA`.
- Brand credit: `DEVELOPED BY HORIZON`.
- Android application ID: `com.horizon.logoss10ultra`.
- Flutter project/package name: `logos_s10_ultra`.
- Primary target: Android phone, portrait orientation.
- Default language: English only. Every UI label, status, tooltip, semantics/accessibility description, validation message and settings label must be English. No Bahasa Indonesia, second locale, language selector or runtime language switching.
- Offline-first local simulator. No accounts, backend, telemetry upload, analytics, ads or external API.

## Visual system — dark Liquid Glass

- Overall direction: restrained dark Liquid Glass / Frosted Glass.
- Palette: charcoal and dark gray surfaces, near-black canvas, controlled neutral-gray borders and restrained metallic-gold accents.
- Text: white / cool light-gray for primary content; muted gray for secondary content. Gold is an accent, not a body-text color.
- Surfaces: layered translucent cards, subtle tonal gradients, fine borders, soft highlights and carefully limited backdrop blur. Never blur text or controls.
- Gold highlights active selections, primary values and active states only. Do not fill every surface with gold.
- Keep functional density appropriate for a phone and the reference 2.8-inch display. Touch targets must be at least 48 logical pixels/dp.
- Header: compact `LOGOS S10 ULTRA` title with `DEVELOPED BY HORIZON` below it.
- No marketing slogans, filler copy, fake measurements, decorative emoji or ornamental labels.
- Use state indicators that do not rely on color alone. Pair color with labels, iconography, control position or shape.
- Motion should be subtle (approximately 200 ms) and respect platform reduced-motion / disabled-animation settings.

## Screens and navigation

Use two primary destinations only:

1. **Control** — main dashboard and interactive simulated controls.
2. **Lighting** — RGB state and lighting controls.

Keep the screen hierarchy compact and stable. The 1.8-inch display preview appears on the Control surface as a read-only representation of the future telemetry panel. Do not add unrelated destinations or settings screens.

## Control surface

Required content, in this order:

1. Compact brand header and one clear `SIM` status marker.
2. Manual / Adaptive mode selector.
3. Peltier card:
   - Master ON/OFF.
   - Label the percentage `Peltier Output`, never `Peltier Speed`.
   - Output from 0% to 100% in 10-percentage-point increments.
   - Show only a fixed-voltage indicator. Do not invent or expose an unapproved voltage selection.
4. Separate Pump and Fan cards:
   - Individual local ON/OFF state.
   - Speed controls in 10-percentage-point increments.
   - When Peltier is ON, force Pump and Fan ON and disable both individual OFF controls. Their speed controls remain usable.
   - When Peltier is switched OFF, unlock individual controls and preserve current Pump/Fan states and values.
5. A compact, read-only 1.8-inch telemetry preview:
   - Simulated temperature labelled `SIM °C`.
   - Simulated power labelled `SIM W`.
   - Peltier Output.
   - Pump speed.
   - Fan speed.
   - RGB state.
   - It must be derived from the same simulator state and must never issue commands.

## Lighting surface

Required local controls:

- RGB ON/OFF.
- A focused set of color presets.
- Brightness control.
- A small set of simple visual effects.
- Current RGB state mirrored to the read-only telemetry preview.

All lighting controls affect only local presentation state. Do not add a hardware, BLE, Wi-Fi, serial or GPIO output.

## Simulation and state contract

- The entire App is local-only and simulation-only.
- Use one explicit simulator state owner. Keep state transitions in a small pure reducer/state-transition layer; UI widgets dispatch typed events and render derived state.
- Peltier OFF always yields Peltier Output = 0%.
- Output and speed values are clamped and quantized to valid 10-point increments.
- Peltier ON forces Pump and Fan ON and disables their OFF controls.
- Peltier OFF unlocks independent Pump/Fan controls without silently resetting their retained values or state.
- Manual and Adaptive modes are demonstrations. Adaptive may use generated temperature data and a deterministic bounded illustrative response only.
- The battery-temperature target is a simulator input, not a recommended/safe operating range. Do not claim a real battery sensor, validated setpoint, cooling algorithm, dew-point guard or safety override.
- Generated temperature and wattage are demo values only. Keep the `SIM`, `SIM °C` and `SIM W` indicators compact but unmistakable. Never describe them as measured, actual, connected or hardware-derived.
- RGB colors, brightness and effects are local presentation state.
- State resets on process relaunch. No persistence, remote calls or Android runtime permissions are needed.
- Never expose `Connected`, `Measured`, `Hardware Active`, `Safe` or equivalent physical-state claims.

## Flutter framework and dependency baseline

- Flutter stable SDK: `3.50.1`.
- Bundled Dart SDK baseline: `3.14.0`; the exact output of `flutter --version` and `dart --version` must be recorded by the executor.
- Use the standard Android runner generated by the pinned Flutter SDK. Do not hand-copy an old Gradle/AGP template.
- Material design package: use the standalone official `material_ui` package, pinned to `1.11.1`; do not import the deprecated `package:flutter/material.dart` library.
- No third-party state-management, routing, animation, glassmorphism, chart, icon, networking or hardware packages. Prefer Flutter SDK widgets and a minimal explicit state layer.
- Keep `pubspec.yaml` and `pubspec.lock` committed and reproducible. Pin the Flutter SDK in the Pub environment to the approved version, and use exact direct dependency versions rather than unbounded version ranges.
- Do not add iOS, web or desktop platform scaffolds unless a later owner request authorizes them. The current deliverable is Android only.
- Review the Flutter 3.50 material-library migration guidance before implementation; the in-SDK Material/Cupertino libraries are deprecated in Flutter 3.50 and the standalone `material_ui` package is the intended import.

## Source validation and Android debug artifact

Code Full owns approved App implementation and App-owned tests through `CODE_WORK_PACKAGE`. Its source closeout must identify the exact source commit/tree and pass the source-validation workflow: locked Pub resolution, formatter, `flutter analyze --fatal-infos`, `flutter test --reporter expanded` and repository inventory. Parent-authorized App source work may serve as provenance for a standalone Build App rerun only when the Parent package was owner-authorized, its READY allowlist explicitly named the exact App paths/operations, the Parent package is closed, and the local READY Build App packet records separate owner authorization, Parent package, exact source/tree SHA, successful Source Validation run/job and all Code Full task, closeout-status, implementation-SHA and recursive source-tree-SHA fields explicitly NOT APPLICABLE. This is not a Code Full implementation closeout.

Build App owns only the dependent or explicitly authorized standalone debug-build rerun. Against the exact source SHA named by `BUILD_APP_TASK`, the hosted workflow must:

1. Record `flutter --version`, `dart --version`, `java -version` and `flutter doctor -v`.
2. Run `flutter pub get --enforce-lockfile`.
3. Run `dart format --output=none --set-exit-if-changed lib test`.
4. Run `flutter analyze --fatal-infos`.
5. Run `flutter test --reporter expanded`.
6. Run `flutter build apk --debug`.
7. Verify the APK exists and is non-empty; record byte size and SHA-256; upload exactly one `app-debug.apk` artifact with the task-defined retention.
8. Download the artifact again and verify exact file count, size, SHA-256 and byte-for-byte equality.
9. Inspect every workflow job/step/log and record the exact source SHA. Documentation Validation is not Android build evidence.
10. Mark emulator/device interaction NOT RUN unless it is explicitly required and actually performed.

A debug APK is an installable test artifact, not a production release. Production signing, Play publication and release credentials are outside this task and require separate owner authorization. Build App is strictly repository read-only: it never creates, edits, deletes, moves, formats-in-place, repairs or commits any repository file.

## Physical-system boundary

- No BLE, Bluetooth, Wi-Fi, USB, serial, network, GPIO, sensor, Peltier, pump, fan or LED hardware interface.
- No physical output or power-stage code.
- The Android App is a visual/behavioral reference for later firmware implementation. It does not run on the 2.8-inch or 1.8-inch TFTs.
- Embedded screen drivers and interaction will be separately implemented in ESP32-S3 Firmware.
- RISK-024 remains OPEN. No real adaptive cooling or battery-temperature safety claim is authorized.
- This App decision does not approve electrical rails, GPIO assignments, Peltier drivers, pump operating voltage, thermal limits, coolant flow or physical test procedures.

## Official framework references

- [Flutter 3.50 release announcement](https://flutter.dev/blog/whats-new-in-flutter-3-50) — Flutter 3.50 with Dart 3.14.
- [Flutter 3.50.1 changelog](https://github.com/flutter/flutter/blob/master/CHANGELOG.md#350-changes) — official hotfix entries for the 3.50 series.
- [Material/Cupertino standalone package migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui) — formal deprecation of the SDK-bundled design libraries in Flutter 3.50 and migration to standalone packages.
- [material_ui 1.11.1](https://pub.dev/packages/material_ui/versions/1.11.1) — official Flutter-published Material UI package version selected for this task.

## Completion rule

The App is complete only when the Flutter project is committed, formatting/analyze/tests pass, Android debug APK build succeeds, the APK artifact and SHA-256 are recorded, exact-SHA CI evidence is read back, the repository inventory is updated, and the active `BUILD_APP_TASK` is closed with a truthful result. A generated template, source files without tests, or documentation-only green workflow is not completion.
