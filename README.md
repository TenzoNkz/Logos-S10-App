# LOGOS S10 — Peltier Watercooling System

Canonical engineering repository for the Logos S10 Peltier-based watercooling project.

## Identity
- Project: Logos S10
- System: Peltier / thermoelectric watercooling prototype
- Controller reported by owner: ESP32 DevKitC-1 N16R8
- Working interpretation: ESP32-S3 DevKitC-1-class board with an N16R8-family module; exact board SKU, module marking and PCB revision are not physically verified
- Repository: TenzoNkz/Logos-S10-App
- Branch: main
- Stage: repository bootstrap and requirements discovery

## Purpose
This repository is the durable engineering record for requirements, decisions, hardware design, embedded firmware, validation evidence and handovers. The initial setup is documentation-first. No firmware framework, GPIO map, Peltier module, supply rating, pump, fan, sensor, coolant path or thermal setpoint is assumed.

## Start here
1. [Project charter](docs/PROJECT_CHARTER.md)
2. [System requirements](docs/SYSTEM_REQUIREMENTS.md)
3. [System architecture](docs/SYSTEM_ARCHITECTURE.md)
4. [Hardware baseline](docs/HARDWARE_BASELINE.md)
5. [Power and thermal design](docs/POWER_THERMAL_DESIGN.md)
6. [Safety and risk register](docs/SAFETY_AND_RISK_REGISTER.md)
7. [Firmware plan](docs/FIRMWARE_PLAN.md)
8. [Validation plan](docs/VALIDATION_PLAN.md)
9. [Current project state](PROJECT_STATE.md)
10. [Immediate handover](HANDOVER.md)

## Operating rules
[AGENTS.md](AGENTS.md) is the repository entrypoint. [MASTER_PROMPT.md](MASTER_PROMPT.md) is the sole operating authority. The repository, not private chat transcripts, is the canonical project memory.

- Diskusi! is the requirements, architecture, research and work-package planning workspace.
- Eksekusi Code! implements one bounded work package explicitly marked ready in the active checkpoint.
- Code execution does not authorize firmware flashing, Peltier energization, pump/fan operation or physical testing.
- Hardware decisions require exact part identification, manufacturer documentation and measured evidence where applicable.

The JE X FYZ repository is a process-quality reference only. Its project-specific app, firmware, electrical and hardware assumptions do not transfer to Logos S10.
