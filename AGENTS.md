# LOGOS S10 — Agent Entry

Read [BRAIN_MEMORY.md](BRAIN_MEMORY.md) first. Tenzo Brain-Memory defines shared reusable engineering standards, bug/tool intelligence and cross-project duties. This repository's MASTER_PROMPT.md and subject documents remain authoritative for LOGOS requirements and safety.

## Mandatory startup
1. Read 00_WORK_STATUS.md and the active bounded checkpoint in CHAT_TRANSFER.md.
2. Read BRAIN_MEMORY.md, inspect the pinned Brain revision and compare against live Brain main.
3. Read MASTER_PROMPT.md, MEMORY_INDEX.md, PROJECT_STATE.md, HANDOVER.md, REPOSITORY_GUIDE.md and relevant skills.
4. Verify live main HEAD/tree and exact target blob SHAs before writing.
5. Load only relevant LOGOS and shared skills; read local hardware/safety evidence for electrical, thermal or physical work.

## Two modes — one conversation
- Diskusi!: research, decisions, safety review, memory and direct edits outside App source and Firmware source.
- Eksekusi!: exactly one complete task marked READY_FOR_EXECUTION in CHAT_TRANSFER.md. May implement only its allowlist and explicit operations.
- No separate Code or Build App conversation exists. Builds/QC/releases are task types within Eksekusi.
- Generic Eksekusi does not authorize firmware flashing, serial/device access, energizing loads, production, signing or publishing.

## LOGOS invariants
Preserve exact hardware evidence, ESP32-S3 board/module uncertainty, Peltier identity, power-tree and GPIO uncertainty, fail-safe outputs, independent protections, coolant-flow and condensation controls, hot-side heat rejection and owner-operated ArduinoDroid flashing.

## Shared Brain
Every reusable bug/tool finding must be evaluated for JE X FYZ. Do not transfer JE-specific Flutter, ESP32-C3, BLE/P1, OTA, pinout, electrical or product assumptions into LOGOS.
