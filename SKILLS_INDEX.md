# Logos S10 — Engineering Skills Index

Last reconciled: 2026-11-30 (Asia/Jakarta). BRAIN_MEMORY.md pins the global reusable standards; MASTER_PROMPT.md remains the local permission and safety authority.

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
| Visual anti-slop / design QA | `product-design-and-visual-quality`, `flutter-design-polish` | Apply generic principles to native Kotlin/Compose only | Do not import Flutter-specific scripts, dependencies or UI code. |

## Global tool/plugin registry — local applicability review

Consult [Brain-Memory TOOL_PLUGIN_REGISTRY](https://github.com/TenzoNkz/Brain-Memory/blob/a4c17ab523cb3b15b7bc85a6d0c4612a1e795479/TOOLS/TOOL_PLUGIN_REGISTRY.md) before adopting a new tool. This table records LOGOS applicability and evidence, not installation or enablement.

| Brain registry entry | LOGOS applicability | Current evidence / disposition |
|---|---|---|
| Ponytail 5.3.3 (TOOL-001) | RECOMMENDED, conditional on a compatible Codex CLI environment | Not installed or runtime-verified here; evaluate only when that environment and a bounded task exist. |
| Elephant-Goldfish Model 0.1.1 (TOOL-002) | OPTIONAL | No isolated local executor is established; not installed or runtime-verified. |
| Dart/Flutter Agent Plugins 1.0.8 (TOOL-003), Patrol (TOOL-006), Alchemist (TOOL-007), Flutter Skills (TOOL-005) | NOT_APPLICABLE to current native Kotlin/Compose + ESP32-S3 architecture | Framework-specific; retain only generic QA principles where independently useful. |
| Unslop principles (TOOL-004) | RECOMMENDED — principles only | Generic audit-first / evidence-led design review is already reflected in LOGOS documentation and review skills; no plugin/scripts installed. |
| Codex Security (TOOL-008) | RECOMMENDED | Read-only repository/diff review is relevant; no compatible scan runtime or scan evidence established in this session. Not installed or run. |
| zizmor 1.33.1 (TOOL-009) and actionlint 1.7.12 (TOOL-010) | RECOMMENDED; applicable because .github/workflows/documentation-validation.yml exists | Workflow reviewed: contents: read, immutable checkout action SHA, documentation-only checks. Neither audit tool is installed or run; security lint remains NOT RUN. |
| OSV-Scanner 2.7.1 (TOOL-011) | NOT_APPLICABLE for Gradle scanning at present | App source/build manifests are not implemented; Firmware build stack and dependency lockfiles are not established. Reassess when real dependency manifests/lockfiles exist. |
| GitHub Dependabot (TOOL-012) | RECOMMENDED for Actions dependency updates | .github/dependabot.yml is absent (GitHub contents API returned 404). No configuration was added. Evaluate github-actions updates when owner authorizes; retain human PR review and no auto-merge by default. |
| GitHub CodeQL (TOOL-013) | NOT_APPLICABLE at present | No Kotlin/Java App source or C/C++ Firmware source exists to analyze; reassess when those source trees are implemented. |
| Secret Scanning + Push Protection (TOOL-014) | GLOBAL_REQUIRED — applicable because this repository is public | Repository visibility is SOURCE-INSPECTED as public. Actual feature settings/alert state could not be read through the available GitHub connection; status remains UNVERIFIED / BLOCKED, not enabled or NOT_APPLICABLE. Owner/admin verification is required. |

No plugin, scanner, dependency bot or repository security feature was installed, connected, enabled, configured or run by this review. A registry recommendation does not establish installation, account connection, security approval or successful runtime operation.
A registry entry does not establish installation, account connection, security approval or successful runtime operation.
