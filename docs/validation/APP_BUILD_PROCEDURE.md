# LOGOS S10 — Flutter Android Build and QC Procedure

## Authority and current dispatch

This document defines the Build App verification procedure; it is not an implementation task or a second authorization source.

- App implementation source, App-owned tests, Android runner generation and Pub dependency/lock creation belong to Eksekusi Code Full! through `CODE_WORK_PACKAGE`.
- Eksekusi Build App! starts only after successful exact-SHA Code Full closeout and a linked `BUILD_APP_TASK = READY_FOR_BUILD_COMMAND`.
- Current state: `CODE_WORK_PACKAGE = READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-REBUILD-001`; `BUILD_APP_TASK = NONE`. Do not dispatch Build App until Code Full closes the source package.
- Build App owns the final formatter/analyzer/test re-check, Android debug APK build, APK checksum, exact-SHA workflow/artifact inspection and only the minimum App-only repairs expressly listed in the task.
- The existing `.github/workflows/app-validation.yml` is read-only for the current task flow. It uses manual `workflow_dispatch` with `expected_source_sha`; it does not generate, commit or push source files or bootstrap the Android runner.

## One-command / one-slot dispatch contract

| Exact command | Sole task slot | Initial ready value |
|---|---|---|
| Eksekusi Code Full! | CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND |
| Eksekusi Build App! | BUILD_APP_TASK | READY_FOR_BUILD_COMMAND (new dispatch only) |

The task packet heading, slot table row, status string and matching starter must agree exactly. Build App must not search APP_EXECUTION_TASK or CODE_EXECUTION_TASK as aliases. A task already IN_PROGRESS belongs only to its original conversation; a fresh parallel chat must SAFE STOP. If the task field is absent or ambiguous, report the precise missing header/status and do not infer authorization.

## Flutter build and QC procedure

Run the following against the exact source SHA named in BUILD_APP_TASK:

1. Re-fetch live main and the complete recursive tree. Record exact commit SHA, tree SHA, entry count and truncation state. Confirm the task's expected source SHA is the checked-out revision.
2. Verify `flutter --version`, `dart --version`, `java -version` and Android toolchain readiness through `flutter doctor -v`. Distinguish Android blockers from unrelated iOS/desktop warnings.
3. Confirm `app/pubspec.yaml`, `app/pubspec.lock`, `app/.metadata`, `app/android/gradlew`, `app/android/gradlew.bat` and `app/android/gradle/wrapper/gradle-wrapper.jar` exist and match the source commit.
4. From `app/`, run `flutter pub get --enforce-lockfile`.
5. From `app/`, run `dart format --output=none --set-exit-if-changed lib test`.
6. From `app/`, run `flutter analyze --fatal-infos`.
7. From `app/`, run `flutter test --reporter expanded`.
8. From `app/`, run `flutter build apk --debug`.
9. Verify `app/build/app/outputs/flutter-apk/app-debug.apk` exists and is non-empty. Record byte size and SHA-256.
10. Run the repository inventory validation and preserve its exact output.
11. Dispatch the existing `app-validation.yml` workflow on the exact source SHA with `expected_source_sha` set to that same SHA. Inspect the run, every job/step and logs, terminal conclusion, and uploaded APK artifact identity.
12. If an emulator is available and the task explicitly requires the smoke check, run it and record the result. Otherwise mark device/emulator acceptance NOT RUN with the environment reason.

The workflow does not generate, commit or push the Flutter project. The complete Flutter Android runner and lockfile must already exist in the Code Full source closeout. The workflow verifies their presence and performs the build/QC on the expected source SHA. A workflow result on a different SHA is not acceptance evidence for the task.

## Flutter 3.50 migration constraints

Flutter 3.50 formally deprecated the Material/Cupertino libraries formerly bundled inside the SDK. Use the standalone official `material_ui` package at exactly the version in `docs/product/APP_SPECIFICATION.md`. Do not keep old imports, a compatibility bridge, or suppress deprecation warnings to hide a migration issue. Verify the committed Pub lock reproducibly.

Keep packages minimal. Do not add state management, navigation, animation, glass UI, icon, charts, networking or hardware plugins unless a proven need and explicit owner approval exist. No BLE/network/hardware dependencies are needed for the local simulator.

## Failure diagnosis and repair

A failed in-scope App build/test is owned by the same Build App task. Record the first causal error and exact source SHA, command, version and environment before editing. Repair only the exact App paths listed as repair-allowed in BUILD_APP_TASK. If no path is listed, the repair allowance is NONE and the task must stop for Code Full/Diskusi reconciliation.

| Failure class | Required evidence | Correct response |
|---|---|---|
| Flutter SDK/version | flutter --version, dart --version, SDK channel/ref | Restore the pinned stable SDK; do not silently move to beta or a different patch. |
| Android toolchain/JDK | flutter doctor -v, java -version, Android SDK platform/build-tools, licenses | Fix the runner/host environment or report exact missing tool; unrelated platform warnings must not be confused with Android build failure. |
| Pub dependency resolution | First pub solver error, package/version, lockfile diff | Verify exact package/version or repository availability; do not use dynamic versions or omit the lockfile. |
| Deprecated Material imports | flutter analyze diagnostics and imports | Use material_ui 1.11.1 imports; do not downgrade to the old SDK-embedded library or silence warnings. |
| Dart formatting/analyzer | First file/line diagnostic and exact command | Repair source only when the exact path is repair-allowed; rerun format and analyzer. |
| Unit/widget test | Failing test and assertion plus relevant reducer/widget source | Correct implementation or genuinely invalid test expectation; do not delete/weaken tests to force green. |
| Android Gradle/runner | First Gradle exception, Flutter/Java versions, generated Android config | Keep Flutter 3.50.1-generated template consistent; fix only evidenced compatibility problems. Avoid manual AGP/Gradle upgrades guessed from older project templates. |
| APK packaging | First build exception, task and path | Repair only an allowlisted App path and rerun the full acceptance set. Do not call a successful analyze/test an APK build. |
| GitHub Actions | Exact run SHA, job/step, runner env and complete failed logs | Diagnose workflow or source failure. Workflow edits are not authorized by default; return out-of-scope workflow defects to Diskusi. |
| Emulator/device unavailable | flutter devices output, emulator inventory and failed/unavailable launch | Keep emulator acceptance NOT RUN unless the task requires a device check. Do not fabricate runtime/device evidence. |

Do not classify a missing source or workflow as a compiler error. Do not classify documentation CI as an Android build.

## Artifact, signing and physical boundary

- The task must produce an installable Android debug APK and publish it as an Actions artifact with exact source SHA and SHA-256.
- The debug artifact is for owner review/sideload testing, not a production release.
- Production signing, Play publication, credentials, hardware integration, firmware flashing, ArduinoDroid, serial/device access, GPIO actuation and physical tests are outside this task.
- Generated build directories, caches, signing keys, keystores and secrets must not be committed.

## Related records

- Complete product/UI/toolchain requirements: `docs/product/APP_SPECIFICATION.md`
- Source implementation authority: `CODE_WORK_PACKAGE` in `brain/operations/CHAT_TRANSFER.md`
- Current build/QC authorization/allowlist/acceptance: `BUILD_APP_TASK` in `brain/operations/CHAT_TRANSFER.md`
- Role and permission authority: `brain/policy/MASTER_POLICY.md`
- Append-only build/QC evidence: `evidence/app/APP_BUILD_REPORT.md`
- Exact executor command and task-detection contract: `brain/operations/CHAT_TRANSFER_PROMPTS.md`
