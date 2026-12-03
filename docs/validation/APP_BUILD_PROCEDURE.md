# LOGOS S10 Android Debug APK Build Procedure

## Purpose and authority

This is the non-publishing Android Debug APK/QC procedure for a valid active BUILD_APP_TASK. Parent Brain is the central authority for enumerated global work orders. All Child roles have full-repository read access; Build App writes are permitted only within the task's explicit repair contract. No production signing/release, Firmware or physical operation is in scope.

## Preconditions

Before dispatch, verify exactly one BUILD_APP_TASK with status READY_FOR_BUILD_COMMAND, exact task ID, selected authorization mode and matching source closeout type. Verify a 40-character exact source commit SHA and recursive tree SHA, Source Validation run/job terminal SUCCESS on the same exact source SHA, Code Full completion for dependent mode (or all standalone Parent provenance fields), a unique owner-authored issue marker plus TASK_ID and EXPECTED_SOURCE_SHA, a non-empty exact REPAIR_ALLOWLIST, MAX_REPAIR_CYCLES between 1 and 3, and REPAIR_RETRY_ENABLED=NO. Run `python3 scripts/check_task_slots.py` and all repository contract tests first. The source SHA must be an ancestor of main.

## Initial build and QC

The owner-only issue/dispatch guard verifies task ID, active slot, source SHA/tree, exact task packet and task checker before the workflow checks out the immutable source commit. Run locked `flutter pub get --enforce-lockfile`, Dart formatter check, `flutter analyze --fatal-infos`, `flutter test --reporter expanded`, `flutter build apk --debug`, and repository inventory. Verify one non-empty APK; upload and download the artifact; compare exact file count, size, SHA-256 and bytes. Retain exact source SHA, workflow/run/job/step/log evidence and toolchain versions. No APK is considered present unless the run and artifact have been inspected.

## Bounded repair protocol

Build App may repair a build-blocking App source/test/Android build configuration/designated workflow defect only when exact failing-step logs demonstrate the cause and the path is listed in REPAIR_ALLOWLIST. Apply the smallest justified change; do not change behavior or tests to hide a failure. Each repair commit message must contain `LOGOS-BUILD-APP-REPAIR:<TASK-ID>`. Before retry, set the task to IN_PROGRESS and REPAIR_RETRY_ENABLED=YES, then verify every marked commit from the task source base: its entire changed-path list must be a subset of the exact REPAIR_ALLOWLIST. The workflow rejects any App/build commit without the marker, any out-of-allowlist path, empty/unmarked retry or repair count greater than MAX_REPAIR_CYCLES. Every retry reruns all locked source, formatter, analyzer, test, build, inventory and artifact-integrity gates on the exact pushed SHA. The workflow has contents:read only and never writes or pushes files.

## Stop conditions and exclusions

Stop when the source/tree or task provenance is inconsistent; checker/contract tests fail; a failure cannot be safely repaired within the allowlist; the retry cap is reached; an unmarked or out-of-scope path appears; or artifact verification fails. Dependency manifests/lockfiles, new packages, generated code/assets, Firmware, secrets/signing, permissions, production releases/publication, device/emulator, serial/GPIO, flashing and physical operations are excluded and separately gated.

## Historical evidence

- The superseded task LOGOS-APP-DEBUG-BUILD-002 is preserved as history; replacement task 003 retains its original Debug APK/QC/checksum/artifact-round-trip objective and adds only bounded repair permission.
- Source Validation for the current closeout: run 47058826393 / job 144088908336 / SUCCESS, exact SHA ab8001c671ded5eca19cdf696878d79b0cd891ca, 15/15 tests, Flutter 3.50.1 / Dart 3.14.0.
- Previous Documentation Validation: run 47080385701 / job 144162471238 / SUCCESS, exact prior main SHA 7268d6cdb1658d599996066acc3718edb47655b1. Current migration exact-SHA results must be recorded separately.
- No Build App task has been triggered as part of the Parent migration; no APK, checksum or artifact is claimed.
