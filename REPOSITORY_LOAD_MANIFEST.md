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

## Eksekusi Code! — Firmware and repository Code implementation
- Load firmware/** recursively, including source, headers, board/build contracts and Firmware-specific tests/contracts.
- Load hardware/** plus the relevant docs/** requirements, architecture, safety, power/thermal, hydraulic, condensation and validation files connected to the Code task.
- Load scripts/**, the relevant tests/** paths, repository-level configuration and connected source callers/interfaces.
- Load relevant .agents/skills/** definitions for Firmware engineering, power/thermal safety, ArduinoDroid handoff and code verification.

## Eksekusi App! — native Android App implementation
- Load app/** recursively, including all current Kotlin/Compose source, resources and module-level build files.
- Load App-owned tests under tests/** and all relevant root/module Gradle, version catalog, manifest, resource and configuration files discovered in the live tree.
- Load docs/** product requirements, UI/template decisions, architecture and simulator/hardware-boundary records relevant to the requested App behavior.
- Load relevant .github/workflows/** and App engineering/design/quality skills. Read every caller, test, fixture and configuration connected to the changed behavior.
- Preserve the local simulator boundary unless a later owner-approved architecture decision explicitly changes it.

## Shared rules
- Folder scopes are recursive and include new files under the mapped folders automatically. They are not frozen file lists.
- If a folder is added, renamed, moved or retired outside current scopes, update this manifest and navigation. Do not copy technical details into the transfer prompts.
- Loading a folder does not authorize editing it. The active matching task allowlist is the write boundary.
- Before every write, re-fetch live main and target blob SHA. After writing, inspect full diff, verify the recursive tree and read back exact content.
