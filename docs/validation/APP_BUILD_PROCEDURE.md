# LOGOS S10 — Flutter Build App Procedure

## Authority and current dispatch

The sole execution authority is BUILD_APP_TASK in the active section of CHAT_TRANSFER.md. The required command is Eksekusi Build App!. This document is a procedure guide, not a second task slot.

- Current source task: CODE_WORK_PACKAGE = READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-CODE-002; Code Full owns the bounded App-owned test repair and source-level closeout.
- Current build slot: BUILD_APP_TASK = NONE. Code Full must issue the dependent task with the exact source SHA after successful source-level acceptance; do not dispatch Build App before that closeout.
- Previous task LOGOS-FLUTTER-001 is superseded as an active Build App dispatch by the owner-directed Code Full-first sequence. Its failed CI evidence is recorded in evidence/app/APP_BUILD_REPORT.md.
- Current App framework: Flutter stable 3.50.1 / bundled Dart 3.14.0.
- Official Material package: material_ui 1.11.1; do not use deprecated package:flutter/material.dart imports.
- Current output: complete local simulator source, formatter/analyzer/unit/widget tests, Android debug APK, SHA-256, and exact-SHA GitHub Actions artifact.
- Flutter/Dart simulator source, unit/widget tests and the pinned Flutter Android workflow are part of the current migration. The first hosted workflow generates the Android runner and pubspec.lock from Flutter 3.50.1, commits them with an updated inventory, then dispatches a second run on the exact final SHA. The superseded Kotlin/Compose source and root Gradle project are retired; no APK is accepted until the final run and uploaded artifact are verified.

## One-command / one-slot dispatch contract

| Exact command | Sole task slot | Initial ready value |
|---|---|---|
| Eksekusi Code Full! | CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND |
| Eksekusi Build App! | BUILD_APP_TASK | READY_FOR_BUILD_COMMAND (new dispatch only) |

The task packet heading, slot table row, status string and matching starter must agree exactly. Build App must not search APP_EXECUTION_TASK or CODE_EXECUTION_TASK as aliases. A task already IN_PROGRESS belongs only to its original conversation; a fresh parallel chat must SAFE STOP. If the task field is absent or ambiguous, report the precise missing header/status and do not infer authorization.

## Flutter source and build procedure

The authorized Build App task performs the following on the exact source revision:

1. Re-fetch live main and the recursive tree; record exact commit and tree SHA. Initial dispatch must have found exactly one READY task; this original conversation continues only while that same task is IN_PROGRESS.
2. Verify flutter --version and dart --version. The required version is Flutter 3.50.1 stable / Dart 3.14.0.
3. Run flutter doctor -v and assess Android toolchain readiness. Distinguish Android blockers from unrelated iOS/desktop tooling warnings.
4. Run flutter pub get --enforce-lockfile.
5. Run dart format --output=none --set-exit-if-changed lib test.
6. Run flutter analyze --fatal-infos.
7. Run flutter test --reporter expanded.
8. Run flutter build apk --debug.
9. Verify app/build/app/outputs/flutter-apk/app-debug.apk exists, is non-empty, record file size and SHA-256.
10. Implement the pinned Flutter Android GitHub Actions workflow in .github/workflows/app-validation.yml. Pin third-party actions to full immutable commit SHAs. CI runs locked dependencies, format, analyze, tests and debug APK build; it uploads the APK artifact.
11. Verify the workflow's actual run against the exact final App source commit. Inspect terminal result, all jobs/steps and logs. Documentation Validation alone is not App verification.
12. If an emulator is available, run a real app launch/smoke check. Otherwise mark it NOT RUN with the environment reason.

The workflow does not generate, commit or push a project scaffold. The complete Flutter Android runner and lockfile must already be committed in the Code Full source closeout. The workflow verifies them and skips the build job while app/pubspec.yaml is absent. The follow-up run on the resulting main SHA is the required final build/QC evidence; do not mistake the bootstrap run for APK acceptance.

## Flutter 3.50 migration constraints

Flutter 3.50 formally deprecated the Material/Cupertino libraries formerly bundled inside the SDK. Use the standalone official material_ui package at the exact version in docs/product/APP_SPECIFICATION.md. Do not keep old imports, a compatibility bridge, or suppress deprecation warnings to hide a migration issue. Pin pubspec.lock and resolve all transitive dependencies reproducibly.

Keep packages minimal. Do not add state management, navigation, animation, glass UI, icon, charts, networking or hardware plugins unless a proven need and explicit owner approval exist. No BLE/network/hardware dependencies are needed for the local simulator.

## Failure diagnosis and repair

A failed in-scope App build/test is owned by the same Build App task. Record the first causal error and exact source SHA, command, version and environment before editing.

| Failure class | Required evidence | Correct response |
|---|---|---|
| Flutter SDK/version | flutter --version, dart --version, SDK channel/ref | Restore the pinned stable SDK; do not silently move to beta or a different patch. |
| Android toolchain/JDK | flutter doctor -v, java -version, Android SDK platform/build-tools, licenses | Fix the runner/host environment or report exact missing tool; unrelated platform warnings must not be confused with Android build failure. |
| pub dependency resolution | First pub solver error, package/version, lockfile diff | Correct exact compatible package/version or repo availability; do not use dynamic versions or omit the lockfile. |
| Deprecated Material imports | flutter analyze diagnostics and imports | Use material_ui 1.11.1 imports; do not downgrade to the old SDK-embedded library or silence warnings. |
| Dart formatting/analyzer | First file/line diagnostic and exact command | Repair source; rerun format and analyzer. |
| Unit/widget test | Failing test and assertion plus relevant reducer/widget source | Correct implementation or genuinely invalid test expectation; do not delete/weaken tests to force green. |
| Android Gradle/runner | First Gradle exception, Flutter/Java versions, generated Android config | Keep Flutter 3.50.1-generated template consistent; fix only evidenced compatibility problems. Avoid manual AGP/Gradle upgrades guessed from older project templates. |
| APK packaging | First build exception, task and path | Repair source/Android runner/config and rerun the full acceptance set. Do not call a successful analyze/test an APK build. |
| GitHub Actions | Exact run SHA, job/step, runner env and complete failed logs | Repair workflow or source in allowlist; rerun until exact-SHA CI passes. |
| Emulator/device unavailable | flutter devices output, emulator inventory and failed/unavailable launch | Keep emulator acceptance NOT RUN. Do not fabricate runtime/device evidence. |

Do not classify a missing source or workflow as a compiler error. Do not classify documentation CI as an Android build.

## Artifact, signing and physical boundary

- The task must produce an installable Android debug APK and publish it as an Actions artifact with exact source SHA and SHA-256.
- The debug artifact is for owner review/sideload testing, not a production-signed release.
- Production signing, Play publication, credentials, hardware integration, firmware flashing, ArduinoDroid, serial/device access, GPIO actuation and physical tests are outside this task.
- Generated build directories, caches, signing keys, keystores and secrets must not be committed.

## Related records

- Complete product/UI/toolchain requirements: docs/product/APP_SPECIFICATION.md
- Current authorization/allowlist/acceptance: BUILD_APP_TASK in CHAT_TRANSFER.md
- Role and permission authority: MASTER_PROMPT.md
- Append-only build/QC evidence: evidence/app/APP_BUILD_REPORT.md
- Exact executor command and task-detection contract: CHAT_TRANSFER_PROMPTS.md
