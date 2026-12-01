# Logos S10 — Engineering Skills Index

Last reconciled: 2026-12-01 (Asia/Jakarta). brain/integration/PARENT_BRAIN.md pins the global reusable standards; brain/policy/MASTER_POLICY.md remains the local permission and safety authority.

## Canonical skill locations
- Canonical definitions: .agents/skills/<skill-name>/SKILL.md
- GitHub compatibility mirrors: .github/skills/<skill-name>/SKILL.md
- Every pair must be byte-identical. Edit canonical first and mirror the exact contents.
- Load the smallest one to three skills relevant to the active task.
- Skills describe methods; they do not authorize source changes, releases, flashing or physical operation.

## Skill catalogue

| Skill | Primary use | Canonical path |
|---|---|---|
| Repository forensics | Live repository startup, inventory, source-of-truth and diff review | .agents/skills/repository-forensics/SKILL.md |
| Documentation and memory governance | Markdown ownership, ADRs, templates, checkpoint and inventory hygiene | .agents/skills/documentation-memory-governance/SKILL.md |
| ESP32-S3 firmware engineering | Board/module identity, memory, pins, real-time behavior and firmware architecture | .agents/skills/esp32-s3-firmware-engineering/SKILL.md |
| Hardware power and thermal analysis | Peltier, PSU, converters, MOSFETs, coolant and heat rejection | .agents/skills/hardware-power-thermal-analysis/SKILL.md |
| Peltier watercooling safety | Condensation, flow interlocks, thermal cutoffs and fault analysis | .agents/skills/peltier-watercooling-safety/SKILL.md |
| Code review and verification | App/firmware regression, tests, safety and exact-SHA evidence | .agents/skills/code-review-and-verification/SKILL.md |
| Technical research and datasheet review | Primary sources, suffix/revision checks and evidence-backed recommendations | .agents/skills/technical-research-and-datasheet-review/SKILL.md |
| GitHub Actions triage | Workflow security, run/job/log evidence and CI diagnosis | .agents/skills/github-actions-triage/SKILL.md |
| Firmware build and ArduinoDroid handoff | Reproducible compile, binary provenance and owner manual-flash package | .agents/skills/firmware-build-and-arduinoDroid-handoff/SKILL.md |

## Capability and evidence boundaries
- Documentation Validation checks repository documentation and inventory only.
- Code execution can implement application and firmware source under one approved Code Work Package.
- Build App builds/QCs/packages the companion application only.
- Firmware flashing is owner-operated manually through ArduinoDroid.
- No skill establishes physical hardware validation or production certification.

## Maintenance
Add a skill only for a distinct, repeatable engineering workflow. Keep project requirements and safety invariants in subject documents, not duplicated across every skill. Update both copies and verify blob SHA parity.


## Shared JE X FYZ capabilities adopted through Brain-Memory

The following common capabilities are aligned with mature JE X FYZ references. LOGOS keeps its specialized implementations and adds the cross-project rules; local skill files remain authoritative for LOGOS procedures.

| Shared capability | JE X FYZ reference | LOGOS local equivalent | Adoption |
|---|---|---|---|
| Repository forensics | `repository-forensics` | `repository-forensics` | Shared method; verify live HEAD/tree, exact file SHA and full read-back. |
| Code review | `code-review` | `code-review-and-verification` | Shared review discipline; preserve LOGOS hardware and firmware invariants. |
| Documentation/memory governance | `documentation-memory-governance` | `documentation-memory-governance` | Shared canonical ownership, checkpoint, inventory and retention. |
| GitHub Actions triage | `github-actions-triage` | `github-actions-triage` | Shared run/job/log/security and exact-SHA evidence. |
| Technical research | `technical-research-and-second-opinion` | `technical-research-and-datasheet-review` | Shared primary-source and version/suffix verification. |
| Visual anti-slop / design QA | `product-design-and-visual-quality`, `flutter-design-polish` | Apply generic audit/review/evidence principles to the Flutter App; LOGOS docs/product/APP_SPECIFICATION.md and local skills remain canonical | Do not import JE BLE/P1, ESP32-C3, product UI, localization, OTA or hardware contracts. |

## Global tool/plugin registry — local applicability review

Consult [Brain-Memory TOOL_PLUGIN_REGISTRY](https://github.com/TenzoNkz/Brain-Memory/blob/1dcadc441a2cb8f1bb7bf6c9099a95ff0bc7b92c/brain/registries/tools/TOOL_PLUGIN_REGISTRY.md) before adopting a new tool. This table records LOGOS applicability and evidence, not installation or enablement.

| Brain registry entry | LOGOS applicability | Current evidence / disposition |
|---|---|---|
| Ponytail 5.3.3 (TOOL-001) | RECOMMENDED, conditional on a compatible Codex CLI environment | Not installed or runtime-verified here; evaluate only when that environment and a bounded task exist. |
| Elephant-Goldfish Model 0.1.1 (TOOL-002) | OPTIONAL | No isolated local executor is established; not installed or runtime-verified. |
| Dart/Flutter Agent Plugins 1.0.8 (TOOL-003), Patrol (TOOL-006), Alchemist (TOOL-007), Flutter Skills (TOOL-005) | FRAMEWORK-APPLICABLE to the owner-approved Flutter App | Existing LOGOS skills and docs/product/APP_SPECIFICATION.md remain canonical; evaluate agent plugins only against the pinned SDK/task; Patrol and Alchemist remain conditional and uninstalled; no third-party Flutter skill copied or plugin installed. |
| Unslop principles (TOOL-004) | RECOMMENDED — principles only | Generic audit-first / evidence-led design review is already reflected in LOGOS documentation and review skills; no plugin/scripts installed. |
| Codex Security (TOOL-008) | RECOMMENDED | Read-only repository/diff review is relevant; no compatible scan runtime or scan evidence established in this session. Not installed or run. |
| zizmor 1.33.1 (TOOL-009) and actionlint 1.7.12 (TOOL-010) | RECOMMENDED; applicable because .github/workflows/documentation-validation.yml exists | Workflow reviewed: contents: read, immutable checkout action SHA, documentation-only checks. Neither audit tool is installed or run; security lint remains NOT RUN. |
| OSV-Scanner 2.7.1 (TOOL-011) | CONDITIONAL — Dart Pub scanning once Flutter manifests exist | Flutter `pubspec.yaml` / `pubspec.lock` are not present at this governance baseline; `LOGOS-FLUTTER-001` owns their creation. Preserve the pinned registry version; not installed/run. |
| GitHub Dependabot (TOOL-012) | CONDITIONAL — evaluate Pub and GitHub Actions ecosystems | `.github/dependabot.yml` is absent; after Flutter manifests exist, evaluate `pub` and `github-actions` update PRs. No configuration was added; retain human PR review and no auto-merge by default. |
| GitHub CodeQL (TOOL-013) | No Dart App coverage; consider Firmware C/C++ and Actions only | CodeQL does not support Dart and cannot be claimed as Flutter source coverage. Reassess only for supported Firmware/Actions languages when implementation exists. |
| Secret Scanning + Push Protection (TOOL-014) | GLOBAL_REQUIRED — applicable because this repository is public | Repository visibility is SOURCE-INSPECTED as public. Actual feature settings/alert state could not be read through the available GitHub connection; status remains UNVERIFIED / BLOCKED, not enabled or NOT_APPLICABLE. Owner/admin verification is required. |

This review did not install, connect, enable, configure or run any plugin, scanner, dependency bot or repository security feature. A registry entry does not establish installation, account connection, security approval or successful runtime operation.

## Parent framework / executor adoption — 2026-11-30

- Adopted Parent policy revision: `ee115ead17d82d928a803ee32ff543fdce00ab13`.
- `Eksekusi Code Full!` consumes `CODE_WORK_PACKAGE` for ESP32-S3 Firmware and scoped repository Code. `Eksekusi Build App!` consumes `BUILD_APP_TASK` for the complete Flutter App, App tests/configuration and authorized build/QC. The slots are independent.
- Prefix-free starter first lines are exactly `Diskusi!`, `Eksekusi Code Full!` and `Eksekusi Build App!`. The legacy `CODE_EXECUTION_TASK` / `APP_EXECUTION_TASK` identifiers are retired.
- The existing LOGOS-local engineering skills remain authoritative for LOGOS hardware, power, thermal, hydraulic, condensation, GPIO and ArduinoDroid safety. No JE product-specific Flutter skill was copied and no plugin/dependency was installed.
