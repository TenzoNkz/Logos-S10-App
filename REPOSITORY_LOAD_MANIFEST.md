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
- Diskusi may directly edit ordinary repository files and non-App/non-Firmware code, but not App or Firmware implementation source.

## Eksekusi Code Full! — Firmware and repository Code implementation
- Load firmware/** recursively, including source, headers, board/build contracts and Firmware-specific tests/contracts.
- Load hardware/** plus the relevant docs/** requirements, architecture, safety, power/thermal, hydraulic, condensation and validation records connected to the active CODE_WORK_PACKAGE.
- Load scripts/**, relevant tests/** paths, repository-level configuration and connected source callers/interfaces.
- Load applicable .agents/skills/** definitions for Firmware engineering, power/thermal safety, ArduinoDroid handoff, code review and verification.
- Read only CODE_WORK_PACKAGE for Code Full task authorization; current initial ready status is READY_FOR_EXECUTION_COMMAND.

## Eksekusi Build App! — Flutter Android App implementation/build/QC
- Load app/** recursively, including Dart source, tests, assets, pubspec.yaml/pubspec.lock, analysis options, Android runner, Gradle wrapper/configuration and all generated platform files.
- Load the active BUILD_APP_TASK in CHAT_TRANSFER.md, app/README.md, BUILD_NOTES.md and APP_BUILD_REPORT.md.
- Load .github/workflows/flutter-android.yml and inspect exact triggers/path filters, action pins, toolchain and build/test/upload steps.
- Load root README, repository inventory and required status/handover/checkpoint records named in BUILD_APP_TASK.
- Load docs/** product/UI/safety requirements needed by the App; preserve the local simulation-only boundary.
- Load relevant Flutter/Dart design, testing, Android build and App quality skills. Read every caller/test/configuration connected to changed behavior.
- Read only BUILD_APP_TASK for Build App task authorization; current initial ready status is READY_FOR_BUILD_COMMAND.
- Do not load or consume legacy APP_EXECUTION_TASK as an authorization source.

## Shared rules
- Folder scopes are recursive and include new files under the mapped folders automatically. They are not frozen file lists.
- If a folder is added, renamed, moved or retired outside current scopes, update this manifest and navigation. Do not copy technical details into the transfer prompts.
- Loading a folder does not authorize editing it. The active matching task allowlist is the write boundary.
- Before every write, re-fetch live main and target blob SHA. After writing, inspect full diff, verify the recursive tree and read back exact content.
