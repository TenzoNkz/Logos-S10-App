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

## Global tool/plugin registry

Consult [Brain-Memory TOOL_PLUGIN_REGISTRY](https://github.com/TenzoNkz/Brain-Memory/blob/a4a96884bec9964010686cbc16d87afaac218c7e/TOOLS/TOOL_PLUGIN_REGISTRY.md) before adopting a new tool.

- Ponytail 5.3.3: RECOMMENDED to evaluate in a compatible Codex CLI environment; installation remains NOT VERIFIED.
- Elephant-Goldfish Model 0.1.1: OPTIONAL; requires an available local executor; not installed or runtime-verified.
- Dart/Flutter Agent Plugin 1.0.8: NOT_APPLICABLE to the current native Kotlin/Compose + ESP32-S3 stack.
- Patrol and Alchemist: Flutter-specific and NOT_APPLICABLE to the current LOGOS app architecture.
- Generic audit-first and anti-slop design principles may be reused without importing Flutter implementation.

A registry entry does not establish installation, account connection, security approval or successful runtime operation.
