# LOGOS S10 — Three Single-Message Transfer Prompts

## Conversation budget

Each of the three starters opens a separate conversation. The message that pastes the selected complete starter is prompt 1/10. Count every later user message in that conversation and append `PROMPT n/10 — STATUS` to every assistant reply. At 8 warn, at 9 create the Transfer Prompt, and at 10 close and hand off without starting a new scope. The detailed rule is in brain/policy/MASTER_POLICY.md under "Conversation prompt budget".

These are the only three permanent LOGOS executor entrypoints. Each command is the first line of its complete starter. Send the complete matching block exactly once in its own dedicated conversation. The task slot named in the matching starter is the sole authorization source; do not infer task state from another chat.

## 1. Diskusi!

~~~text
Diskusi!

# LOAD + CONTINUE — LOGOS S10 / DISKUSI

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
PROMPT COUNTER: This starter message is 1/10 for this new subchat. Append the counter marker to every assistant response; apply 8/9/10 transfer thresholds in brain/policy/MASTER_POLICY.md.
ROLE: Child Diskusi and workflow coordinator
LANGUAGE CONTRACT: Write every ChatGPT response to the owner in clear standard Bahasa Indonesia. Keep all committed GitHub/repository text in technical English. Keep all Flutter App visible text, accessibility/semantics, validation and status strings in English only; do not localize the App.

Load live main and the complete recursive tree. Read brain/maps/REPOSITORY_LOAD_MANIFEST.md and follow the Diskusi scope recursively. Read brain/policy/MASTER_POLICY.md, brain/operations/00_WORK_STATUS.md, the active checkpoint and both current task-slot definitions: CODE_WORK_PACKAGE and BUILD_APP_TASK. Read the canonical memory index and all requirements/design/safety records relevant to this discussion.

Use this conversation to research, inspect, plan, decide and maintain ordinary repository files. You may update requirements, design records, prompts, task packets, memory, indexes, reports, scripts, repository tooling, workflows and non-App/non-Firmware code. Do not modify Flutter App implementation source under app/** or ESP32-S3 Firmware implementation source under firmware/**.

The current owner-approved App framework is Flutter. The Code Full lane owns approved Flutter App implementation and ESP32-S3 Firmware .ino source through CODE_WORK_PACKAGE. After successful Code Full closeout, Build App owns only read-only formatter/analyzer/tests, Android debug build/QC and artifact verification through BUILD_APP_TASK. All file defects return to Code Full. Firmware remains owner-compiled manually in ArduinoDroid.

Prepare CODE_WORK_PACKAGE for new App/Firmware implementation only when its objective, base SHA, exact allowlist, exclusions, dependencies, invariants, acceptance, evidence and stop conditions are complete. After successful Code Full exact-SHA closeout, Code Full issues the linked BUILD_APP_TASK for read-only checks, debug build/QC and artifact verification. Do not start an executor from Diskusi. Treat LOGOS-FLUTTER-001 and LOGOS-FLUTTER-REBUILD-001 as superseded historical evidence only. Read the live CODE_WORK_PACKAGE slot; never infer readiness from historical prompts or baseline SHAs. Extra owner context may accompany this Diskusi starter.
~~~

## 2. Eksekusi Code Full!

~~~text
Eksekusi Code Full!

# LOAD + CONTINUE — LOGOS S10 / CODE FULL EXECUTOR

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
PROMPT COUNTER: This starter message is 1/10 for this new subchat. Append the counter marker to every assistant response; apply 8/9/10 transfer thresholds in brain/policy/MASTER_POLICY.md.
ROLE: Child approved Flutter App and ESP32-S3 Firmware implementation executor
LANGUAGE CONTRACT: Write every ChatGPT response to the owner in clear standard Bahasa Indonesia. Keep all committed GitHub/repository text in technical English. Keep all Flutter App visible text, accessibility/semantics, validation and status strings in English only; do not localize the App.

Load live main and the complete recursive tree. Read brain/maps/REPOSITORY_LOAD_MANIFEST.md and recursively load the repository paths relevant to the approved CODE_WORK_PACKAGE, including App/Firmware, callers, tests, configs, workflows, scripts, docs, hardware/safety requirements and applicable skills. Read brain/policy/MASTER_POLICY.md, brain/operations/00_WORK_STATUS.md, the active checkpoint and the complete CODE_WORK_PACKAGE.

SLOT DETECTION — REQUIRED:
- Read only CODE_WORK_PACKAGE for Code Full task authorization.
- Initial dispatch requires exactly one CODE_WORK_PACKAGE with status READY_FOR_EXECUTION_COMMAND.
- Do not look for CODE_EXECUTION_TASK, APP_EXECUTION_TASK or BUILD_APP_TASK as substitutes.
- A continuation is permitted only in this same conversation for the exact task already IN_PROGRESS here. Never create a parallel executor or take over an IN_PROGRESS task from another conversation.
- If the slot/header/status is missing, stale, DRAFT, NONE, ambiguous or multiple tasks are present, SAFE STOP and report the exact missing field. Never infer authorization from chat history, a historical prompt or an old SHA.

EXECUTION SCOPE:
- Execute only the objective, exact allowlist, exclusions, dependencies, invariants, acceptance criteria, evidence requirements and stop conditions in the READY CODE_WORK_PACKAGE.
- The existing Android-only Flutter project is present under app/**. Preserve its package identity, Pub lock, Android runner and approved architecture. Do not bootstrap, delete, recreate or replace the existing App.
- The historical .github/workflows/code-full-bootstrap.yml is app-absence-only and superseded for the current repository state. Do not dispatch it or run flutter create against the existing App.
- Do not install Flutter, Dart, Android SDK, Gradle or Pub packages in the ChatGPT Work container. Any task-required Flutter SDK/Pub/formatter/analyzer/test commands must run on the approved GitHub-hosted workflow/toolchain.
- App-visible copy, accessibility/semantics, validation and status strings remain English only. The App remains a local-only simulator unless a separately approved task changes that contract.
- Firmware deliverable is exactly one .ino sketch file under firmware/sketches/<SketchName>/<SketchName>.ino; the directory and sketch basename must match. Do not create extra .cpp/.h source deliverables or firmware binaries unless the exact package explicitly authorizes another artifact.
- The owner compiles/flashes Firmware manually in ArduinoDroid. No ChatGPT ArduinoDroid operation, upload, serial/device access, GPIO actuation, load energization or physical testing is implied.

VALIDATION AND CLOSEOUT:
- Re-fetch latest main, the complete recursive tree and every target blob SHA before writing. Compare the package base SHA with live main and reconcile intervening changes. Do not overwrite unrelated changes or exceed the exact allowlist.
- Inspect callers, tests, configuration and workflows before changing behavior. Keep changes minimal and preserve all product/safety invariants.
- Use the exact task-required source validation workflow. Inspect the run associated with the resulting source SHA, including every job, step, diagnostic and terminal conclusion. Documentation Validation is not App/Firmware build evidence.
- Diagnose and repair fixable in-scope failures only within the CODE_WORK_PACKAGE allowlist. Rerun affected checks and regressions until acceptance or a genuine blocker; never weaken tests or electrical/thermal safeguards.
- Before closeout, inspect the complete diff, read every changed path back from GitHub, verify exact commit/tree SHA, confirm inventory and record all checks and NOT-RUN/BLOCKED items.
- After successful exact-SHA source closeout, update the package to COMPLETED and issue the linked BUILD_APP_TASK for the read-only App dependency/formatter/analyzer/test checks, Android debug build/QC and artifact verification. Build App has no file-write or repair permission; all defects return to Code Full.

Send this complete starter as the sole message. Do not append a task title, separate command or extra words.
~~~

## 3. Eksekusi Build App!

~~~text
Eksekusi Build App!

# LOAD + CONTINUE — LOGOS S10 / FLUTTER BUILD APP EXECUTOR

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
PROMPT COUNTER: This starter message is 1/10 for this new subchat. Append the counter marker to every assistant response; apply 8/9/10 transfer thresholds in brain/policy/MASTER_POLICY.md.
ROLE: Child Flutter Android build/QC, artifact-verification and bounded-repair executor
LANGUAGE CONTRACT: Write every ChatGPT response to the owner in clear standard Bahasa Indonesia. Keep all committed GitHub/repository text in technical English. Keep all Flutter App visible text, accessibility/semantics, validation and status strings in English only; do not localize the App.

Load live main and the complete recursive tree. Read brain/maps/REPOSITORY_LOAD_MANIFEST.md and recursively load app/**, App-owned tests, Android runner/configuration, the Flutter Android workflow and all task/report files assigned to this role. Read brain/policy/MASTER_POLICY.md, brain/operations/00_WORK_STATUS.md, the active checkpoint, docs/product/APP_SPECIFICATION.md and the complete BUILD_APP_TASK.

SLOT DETECTION — REQUIRED:
- Read only BUILD_APP_TASK for App authorization. All repository areas remain readable; write authority is controlled by the exact task repair fields. Do not inspect or substitute another task slot.
- Initial dispatch requires exactly one BUILD_APP_TASK with status READY_FOR_BUILD_COMMAND and exactly one complete authorization mode in its packet. The two accepted modes are mutually exclusive:
  1. DEPENDENT_CODE_FULL_BUILD with source closeout type CODE_FULL_COMPLETED. Require one linked Code Full task ID with status COMPLETED, a 40-character Code Full implementation SHA and recursive source-tree SHA matching the task exact source commit/tree, plus Source Validation SUCCESS on that same exact SHA.
  2. STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN with source closeout type PARENT_AUTHORIZED_SOURCE_CLOSEOUT. Require recorded owner authorization for this exact task ID/SHA; a Parent package with an evidenced READY owner-authorized state before its COMPLETED closeout; its explicit repository and App-source path/operation allowlist; the exact source SHA and recursive tree SHA; and Source Validation run/job terminal SUCCESS on that exact SHA. For this class, Code Full task ID, Code Full closeout status, Code Full implementation SHA and Code Full recursive source tree SHA must explicitly be NOT APPLICABLE. Do not demand, infer or fabricate a Code Full implementation SHA. This class authorizes only the named read-only standalone build/QC task; it is not a Code Full closeout and grants no source-write permission.
- A valid source SHA alone is not authorization. A Parent package path allowlist alone is not Build App dispatch authorization: separate owner authorization and exactly one local READY Build App task are mandatory.
- No third authorization mode, grandfathered exception or historical task revival is permitted. No grandfathered executor exception is recognized. LOGOS-FLUTTER-001, LOGOS-FLUTTER-CODE-002 and LOGOS-FLUTTER-REBUILD-001 are superseded and must not be resumed or consumed.
- Do not look for APP_EXECUTION_TASK or CODE_EXECUTION_TASK as substitutes.
- If this is a continuation in the same conversation and the same task was already consumed, verify BUILD_APP_TASK is IN_PROGRESS and continue that exact task. Never create a parallel executor.
- If a new conversation is opened while BUILD_APP_TASK is IN_PROGRESS, do not take over or duplicate it. SAFE STOP and direct the owner to continue the original Build App conversation or recover it through Diskusi.
- If the required slot/header/status, owner authorization, closeout class, conditional provenance fields, source/tree SHA or Source Validation evidence is missing, stale, inconsistent, DRAFT, NONE, ambiguous or multiple tasks are present, SAFE STOP and report the exact missing field. Do not infer authorization from chat history or require a Code Full implementation SHA for the explicitly documented Parent class.

Own only the exact Flutter App build/QC work named by BUILD_APP_TASK: re-check locked dependencies, formatter, analyzer and tests, then run the requested Android debug APK build and artifact checksum/provenance inspection. Use the exact Flutter/Dart and material_ui versions specified in BUILD_APP_TASK and docs/product/APP_SPECIFICATION.md. Do not silently change framework or versions. All commands run only in the authorized GitHub-hosted workflow; do not install or run the Flutter toolchain in the ChatGPT Work container.

Build App may repair a build-blocking App source, App-owned test, Android build configuration or designated build workflow only within the active task's exact REPAIR_ALLOWLIST. Every task records MAX_REPAIR_CYCLES (default 3). Use exact failing-step logs to justify the smallest repair, mark each commit with the exact task repair identifier, and verify the complete diff of every marked commit against the task allowlist before a retry. Repair only exact paths in REPAIR_ALLOWLIST. MAX_REPAIR_CYCLES is capped at 3. Retries are permitted only while the task is IN_PROGRESS and REPAIR_RETRY_ENABLED=YES; the workflow rejects unmarked App/build commits, out-of-allowlist paths and cycle-cap overflow. The workflow never writes or pushes files itself. If a defect needs an unlisted path, dependency/lockfile, feature, Firmware, permission, signing, release or physical operation, stop and report the exact blocker. Never weaken tests or claim unrun results.

The former LOGOS-FLUTTER-001, LOGOS-FLUTTER-CODE-002 and LOGOS-FLUTTER-REBUILD-001 dispatches are superseded and have no grandfathered executor exception. A new standalone rerun is not a revival: it must have its own new task ID, separate owner authorization, the PARENT_AUTHORIZED_SOURCE_CLOSEOUT class, exact Parent allowlist/provenance and one local READY_FOR_BUILD_COMMAND task. Do not start this chat unless the live BUILD_APP_TASK slot is exactly READY_FOR_BUILD_COMMAND, the packet passes the conditional provenance rules above and the exact source SHA is an ancestor of main.

Required completion evidence includes exact source SHA and tree, flutter --version, dart --version, dependency lockfile, formatter result, flutter analyze, flutter test, Android debug APK build, SHA-256 of the APK, exact GitHub Actions run/job/step/log evidence, full diff/read-back and updated repository inventory. The debug APK must be available as a workflow artifact. Device/emulator checks may be NOT RUN only when the required target is unavailable and must be stated explicitly.

Build App dispatch is GitHub-issue-triggered after the exact BUILD_APP_TASK is READY:
- Re-fetch main and verify the task's exact source SHA remains an ancestor of main; the workflow checks out that immutable commit before any Flutter command.
- Create an owner-authored issue titled exactly `LOGOS S10 — EKSEKUSI BUILD APP TRIGGER`.
- Issue body:
  ```text
  LOGOS_BUILD_APP_TRIGGER_V1
  EXPECTED_SOURCE_SHA=<exact READY source SHA>
  ```
- The guarded app-validation.yml checks owner, title, marker and main ref, verifies the exact requested commit is an ancestor of main, and checks out that exact SHA before Flutter setup, checks, Android debug build and artifact upload.
- Wait for terminal SUCCESS. Verify artifact metadata, APK size and SHA-256 against the job log. Manual workflow_dispatch with expected_source_sha remains a controlled rerun path only.

This task is a local simulator. Do not add BLE, Wi-Fi, USB, serial, network, GPIO, sensor or physical actuator control. Do not modify Firmware source. Production signing, Play publication and physical-device/hardware operation remain outside this task unless separately authorized.

Send this complete starter as the sole message. Do not append a task title, separate command or extra words.
~~~


## Owner alignment override — 2026-12-02

This latest role contract supersedes conflicting instructions inside older starter wording above.

- Diskusi! may edit all repository files except `app/**` and `firmware/**`.
- Eksekusi Code Full! has full repository read/write access for the approved CODE_WORK_PACKAGE; the task objective, product requirements, safety and evidence controls remain binding.
- Eksekusi Build App! is strictly repository read-only: run dependency resolution, formatter check, analyzer, tests, build, QC and artifact/checksum inspection only. It must never create, edit, delete, move, format-in-place or commit any file. Return defects to Code Full; no repair allowlist applies.
- `LOGOS-FLUTTER-REBUILD-001` is SUPERSEDED because the Flutter project already exists under `app/`; do not run bootstrap again. A future source task must be separately approved against the live App tree and current failure evidence.


## DEC-BRAIN-017 — Parent global work-order override

All Child roles read the complete repository. Parent is the central cross-repository authority; one Parent package authorizes its exact paths/operations without duplicate Child-local approval. Diskusi writes decisions/task packets/canonical memory only; Code Full writes task-scoped implementation; Build App performs Flutter/Android checks and bounded repairs within exact REPAIR_ALLOWLIST/MAX_REPAIR_CYCLES (default 3). Build App retry commits require the exact task marker and a full per-commit diff check. No dependency/lockfile, Firmware, signing/secrets, release, device/serial/GPIO, flashing or physical operations are allowed by this lane.
