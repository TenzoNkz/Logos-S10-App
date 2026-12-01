# Repository Load Manifest — LOGOS S10

This is the canonical dynamic path map for loading current LOGOS files. Transfer prompts point here instead of carrying hardware facts, product specifications, source excerpts or mutable task status.

## Mandatory load for every subchat
- Fetch live main HEAD and the full recursive Git tree. Require truncated=false.
- Read complete current versions of: 00_WORK_STATUS.md, BRAIN_MEMORY.md, MASTER_PROMPT.md, CHAT_RULES.md, CHAT_TRANSFER.md (active checkpoint and both task slots), MEMORY_INDEX.md, PROJECT_STATE.md, HANDOVER.md, README.md, AGENTS.md, REPOSITORY_GUIDE.md and SKILLS_INDEX.md.
- Load all relevant active root-level records linked from the memory index. Follow links to the canonical requirements, design, safety, hardware, App and Firmware sources; a summary does not replace the underlying file.
- Load relevant canonical skills recursively from .agents/skills/**. Load corresponding .github/skills/** mirrors when checking mirror parity or a Copilot workflow. Load applicable .github/workflows/** files and inspect their actual path filters before relying on CI.
- Do not load archive/** by default; use it only for an explicit historical/forensic requirement.

## Diskusi! — requirements, design and ordinary-file maintenance
- Load docs/** and hardware/** recursively for requirements, architecture, research, decisions, hazards, component evidence, power tree, GPIO register and validation planning.
- Load relevant root-level project records and README files under app/** and firmware/** as needed. App/Firmware implementation source may be inspected read-only to understand current behavior or prepare a task.
- Load relevant scripts/**, tests/**, .agents/skills/**, mirrored skills and workflow/configuration files for repository-quality or tooling changes.
- Diskusi may directly edit in-scope ordinary repository files and non-App/non-Firmware implementation code. App/Firmware implementation source and App-owned implementation/verification code remain protected.

## Eksekusi Code Full! — Flutter App and Firmware implementation
- Load app/** recursively for Flutter/Dart source, App-owned implementation tests, assets and App-facing configuration connected to the CODE_WORK_PACKAGE.
- Load firmware/** recursively, including the single .ino sketch, board/build contracts and Firmware-specific tests/contracts. The sketch directory and primary .ino basename must match.
- Load hardware/** plus relevant docs/** requirements, architecture, safety, power/thermal, hydraulic, condensation and validation records connected to the package.
- Load scripts/**, relevant tests/** paths, repository configuration and connected source callers/interfaces.
- Load applicable .agents/skills/** definitions for Flutter engineering, ESP32-S3 Firmware, power/thermal safety, ArduinoDroid handoff, code review and source verification.
- Read only CODE_WORK_PACKAGE for Code Full task authorization. Current live state is READY_FOR_EXECUTION_COMMAND — LOGOS-FLUTTER-CODE-002; consume it only in its dedicated Code Full conversation.
- Firmware output is one .ino source sketch for owner-manual ArduinoDroid compilation; no compile, flash or device validation is implied.

## Eksekusi Build App! — Flutter App build/QC and bounded repair
- Load app/** recursively, including Dart source, tests, assets, pubspec.yaml/pubspec.lock, analysis options, Android runner, Gradle wrapper/configuration and generated platform files.
- Load the active BUILD_APP_TASK in CHAT_TRANSFER.md, its exact Code Full source SHA, repair-allowed App paths, app/README.md, BUILD_NOTES.md and APP_BUILD_REPORT.md.
- Load .github/workflows/flutter-android.yml and inspect exact triggers/path filters, action pins, toolchain and build/test/upload steps.
- Load root README, repository inventory and required status/handover/checkpoint records named in BUILD_APP_TASK.
- Load docs/** product/UI/safety requirements and Flutter/Dart design, testing, Android build and App quality skills.
- Run only the authorized formatter/analyzer/test/build/QC steps. Build App may modify only App paths explicitly listed as repair-allowed and only to fix the approved build/verification task; it does not implement new features or modify Firmware.
- LOGOS-FLUTTER-001 is SUPERSEDED as an active dispatch and retained only as historical source/CI evidence. No grandfathered Build App task is active.
- Read only BUILD_APP_TASK for Build App task authorization. Current state is NONE; a new task is issued only after successful Code Full exact-SHA closeout. Do not start or revive LOGOS-FLUTTER-001.
- Do not load or consume legacy APP_EXECUTION_TASK as an authorization source.

## Shared rules
- Folder scopes are recursive and include new files under the mapped folders automatically. They are not frozen file lists.
- If a folder is added, renamed, moved or retired outside current scopes, update this manifest and navigation. Do not copy technical details into the transfer prompts.
- Loading a folder does not authorize editing it. The active matching task allowlist is the write boundary.
- Before every write, re-fetch live main and target blob SHA. After writing, inspect full diff, verify the recursive tree and read back exact content.
