# Logos S10 — Engineering Skills Index

Last reconciled: 2026-11-29 (Asia/Jakarta). MASTER_PROMPT.md remains the sole authority for permissions and operation.

## Skill locations
- Canonical definitions: .agents/skills/<skill-name>/SKILL.md
- Compatibility mirrors: .github/skills/<skill-name>/SKILL.md
- Keep each pair byte-identical. Edit canonical first and verify the mirror.
- Load only the smallest one to three skills relevant to the task.
- Skills describe methods; they do not authorize flashing, energization or physical operation.

## Catalogue
| Skill | Primary use | Canonical file |
|---|---|---|
| Repository forensics | Live repository boot, evidence mapping and diff review | [.agents/skills/repository-forensics/SKILL.md](.agents/skills/repository-forensics/SKILL.md) |
| Documentation and memory governance | Markdown authority, checkpoint and handover hygiene | [.agents/skills/documentation-memory-governance/SKILL.md](.agents/skills/documentation-memory-governance/SKILL.md) |
| ESP32-S3 firmware engineering | Target identification, firmware architecture, timing and safe actuator control | [.agents/skills/esp32-s3-firmware-engineering/SKILL.md](.agents/skills/esp32-s3-firmware-engineering/SKILL.md) |
| Hardware power and thermal analysis | Peltier loads, source sizing, switching and heat rejection | [.agents/skills/hardware-power-thermal-analysis/SKILL.md](.agents/skills/hardware-power-thermal-analysis/SKILL.md) |
| Peltier watercooling safety review | Condensation, flow/hot-side interlocks and hazards | [.agents/skills/peltier-watercooling-safety/SKILL.md](.agents/skills/peltier-watercooling-safety/SKILL.md) |
| Code review and verification | Regression review, tests and evidence classification | [.agents/skills/code-review-and-verification/SKILL.md](.agents/skills/code-review-and-verification/SKILL.md) |

A green documentation workflow checks only its named documentation tests; it does not compile firmware or validate hardware.
