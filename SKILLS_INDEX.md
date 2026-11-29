# Logos S10 — Engineering Skills Index

Last reconciled: 2026-11-29 (Asia/Jakarta). MASTER_PROMPT.md remains the only permission and operating authority.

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
