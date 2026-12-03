# LOGOS S10 — Flutter Android Build and QC Procedure

## Authority and current dispatch

This document defines the read-only Build App procedure. It is not an implementation task or a second authorization source.

- App implementation source and App-owned tests belong to Eksekusi Code Full! through CODE_WORK_PACKAGE.
- New implementation follows Diskusi CODE_WORK_PACKAGE → Code Full implementation and exact-SHA source closeout → dependent BUILD_APP_TASK.
- A standalone Parent-source rerun remains a narrow policy mode, but the former active standalone task is superseded and must not be revived.
- Current sequence (2026-12-03): CODE_WORK_PACKAGE = COMPLETED — LOGOS-APP-REGRESSION-001 at source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca` / tree SHA `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3`. BUILD_APP_TASK = READY_FOR_BUILD_COMMAND — LOGOS-APP-DEBUG-BUILD-002, dependent Code Full mode; it awaits the owner-authored issue trigger.
- Code Full Source Validation: run `47058826393`, job `144088908336`, SUCCESS on exact source SHA `ab8001c671ded5eca19cdf696878d79b0cd891ca` and complete repository tree `9297f4b9fa82ad1d6c239c50c7a0406f791c10f3` (279 entries, `truncated=false`). Flutter 3.50.1 / Dart 3.14.0; all workflow steps passed, including 15/15 tests.
- Former standalone task LOGOS-APP-DEBUG-BUILD-001 is SUPERSEDED by the owner's Code Full-first instruction dated 2026-12-03. The active dependent task is LOGOS-APP-DEBUG-BUILD-002; its owner-authored issue trigger must use title `LOGOS S10 — EKSEKUSI BUILD APP TRIGGER`, marker `LOGOS_BUILD_APP_TRIGGER_V1` and exact source `EXPECTED_SOURCE_SHA=ab8001c671ded5eca19cdf696878d79b0cd891ca`. Do not trigger until the owner starts the dedicated Build App conversation.
- The current App source exists under app/**. Do not bootstrap, regenerate, delete, replace or recreate it.
- Build App is strictly repository read-only. All source, test, configuration, workflow, script or documentation defects return to Code Full. No repair allowlist or exception exists.

## One-command / one-slot dispatch contract

| Exact command | Sole task slot | Required initial state |
|---|---|---|
| Eksekusi Code Full! | CODE_WORK_PACKAGE | READY_FOR_EXECUTION_COMMAND |
| Eksekusi Build App! | BUILD_APP_TASK | READY_FOR_BUILD_COMMAND |

The packet heading, one active slot row, task ID, status and matching starter must agree. Code Full reads only CODE_WORK_PACKAGE; Build App reads only BUILD_APP_TASK. A READY task in one lane never authorizes the other. A task already IN_PROGRESS belongs only to its original conversation. A new conversation must not take over an IN_PROGRESS task. Historical or superseded task IDs are not authorization.

Run python3 scripts/check_task_slots.py before dispatch. The checker validates starter commands, slot identity/status/consumer and required READY packet fields. It does not create authorization or establish technical acceptance.

## Owner-triggered GitHub Actions procedure

All Flutter/Android commands run on the authorized GitHub-hosted runner. Do not install or run Flutter, Dart, Pub, Gradle or Android SDK commands in the ChatGPT Work container.

1. Re-fetch live main and its complete recursive tree. Confirm the READY packet source SHA remains an ancestor of main.
2. Re-read .github/workflows/app-validation.yml and the exact READY task. Do not use the app-absence-only historical code-full-bootstrap.yml.
3. For the issue trigger, create an owner-authored issue with title exactly LOGOS S10 — EKSEKUSI BUILD APP TRIGGER and body:
   ~~~text
   LOGOS_BUILD_APP_TRIGGER_V1
   EXPECTED_SOURCE_SHA=8971e6c0da2e45de11ea2b11769c8547a776c83e
   ~~~
   The workflow verifies owner, title, marker, branch and SHA. A controlled workflow_dispatch may be used only for an explicitly authorized rerun with the same expected_source_sha.
4. The workflow verifies that the requested SHA is an ancestor of origin/main, checks out that immutable SHA in detached mode, and verifies the App project, Pub lock and Android runner before running Flutter.
5. Inspect the exact run, every job and step, all relevant logs, terminal conclusion, source SHA, toolchain versions and step summary.
6. Verify the uploaded artifact is named logos-s10-ultra-debug-apk, contains exactly app-debug.apk, has nonzero size, and its SHA-256 and bytes match the original build output. Confirm the task retention is 14 days.
7. Record the exact source SHA, recursive tree SHA, run/job IDs, step outcomes, APK byte size, SHA-256, artifact identity and emulator/device status in evidence/app/APP_BUILD_REPORT.md. Close the task only after every acceptance criterion passes.

## Required workflow checks

The existing .github/workflows/app-validation.yml performs the exact-SHA checkout and the following operations on the hosted runner:

- Java 17, Flutter 3.50.1 stable and bundled Dart 3.14.0 setup.
- Android SDK license acceptance and flutter doctor -v diagnostics.
- flutter pub get --enforce-lockfile.
- dart format --output=none --set-exit-if-changed lib test.
- flutter analyze --fatal-infos.
- flutter test --reporter expanded.
- flutter build apk --debug.
- APK existence, byte size and SHA-256 inspection.
- Repository inventory validation.
- Artifact upload, download and exact file-count/size/SHA-256/byte-for-byte round-trip verification.

The debug APK is a review/test artifact, not a production-signed release.

## Fail-closed behavior and repair routing

Stop the affected validation and record exact diagnostics when any of the following occurs:
- The requested source SHA is missing, malformed, not a commit, not an ancestor of live main, or does not match the checked-out SHA.
- The source closeout reference, source tree SHA, committed Pub lock or required Android runner file is absent or inconsistent.
- The hosted toolchain cannot establish the pinned versions or Android toolchain.
- Locked Pub resolution, formatter, analyzer, tests, inventory, APK build or artifact round-trip fails.
- The artifact is absent, empty, contains an unexpected file count, or has a size/SHA/byte mismatch.
- The task implies a repository file change or any operation outside the Build App read-only scope.

Build App must not edit source, tests, configuration, workflows, scripts, documentation, inventory or any other repository file. Do not format-in-place, regenerate the runner, repair a workflow, change dependencies, weaken a test or retry a modified SHA. Return the defect and exact log evidence to Code Full; a corrected file set requires a new exact-SHA closeout and a new READY Build App task. A workflow infrastructure defect is also returned to Code Full for an authorized file-change task.

## Artifact, signing and physical boundary

- The debug APK is for owner review/sideload testing only, not a production release.
- No production signing, Play publication, GitHub Release, production credentials or public distribution is authorized.
- No Firmware source, Firmware compilation, ArduinoDroid, flashing/upload, serial/device access, GPIO actuation, load energization or physical validation is part of this task.
- No BLE, Wi-Fi, USB, serial, network, GPIO, sensor or actuator integration may be added to the local simulator.
- Mark emulator/device validation NOT RUN unless it is explicitly required and actually performed.

## Related records

- Product/UI/framework requirements: docs/product/APP_SPECIFICATION.md
- App implementation authority: CODE_WORK_PACKAGE in brain/operations/CHAT_TRANSFER.md
- Current App build/QC authorization: BUILD_APP_TASK in brain/operations/CHAT_TRANSFER.md
- Permission and safety authority: brain/policy/MASTER_POLICY.md
- Append-only build/QC evidence: evidence/app/APP_BUILD_REPORT.md
- Executor starters: brain/operations/CHAT_TRANSFER_PROMPTS.md
