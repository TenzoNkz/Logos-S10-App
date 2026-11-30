# LOGOS S10 — Agent Entry

Read REPOSITORY_LOAD_MANIFEST.md first and follow its role-specific folder scopes recursively from live main. Then read BRAIN_MEMORY.md, MASTER_PROMPT.md, 00_WORK_STATUS.md, the active CHAT_TRANSFER.md checkpoint and both task slots, MEMORY_INDEX.md, PROJECT_STATE.md, HANDOVER.md, REPOSITORY_GUIDE.md and SKILLS_INDEX.md.

## Three dedicated subchats
- Diskusi! — requirements, research and direct maintenance of ordinary repository files and non-App/non-Firmware code. App and Firmware implementation source are protected.
- Eksekusi Code Full! — consumes only CODE_WORK_PACKAGE; owns ESP32-S3 Firmware and explicitly assigned repository Code/tooling.
- Eksekusi Build App! — consumes only BUILD_APP_TASK; owns the complete Flutter Android App, App-owned tests/configuration and authorized build/QC, repairing fixable in-scope failures iteratively until acceptance or a genuine blocker.
- The three starter first lines are exactly Diskusi!, Eksekusi Code Full! and Eksekusi Build App!; no @Thinking prefix. The old CODE_EXECUTION_TASK and APP_EXECUTION_TASK names are retired.
- These are three separate conversations, each with its own starter. Code/App starters are single-message prompts; do not append task titles or extra wording.
- Parent Brain may authorize exact cross-repository paths in its READY checkpoint; local LOGOS technical and safety requirements remain binding.

## LOGOS invariants
Preserve exact hardware evidence, ESP32-S3 board/module uncertainty, Peltier identity, power-tree and GPIO uncertainty, fail-safe outputs, independent protections, coolant-flow and condensation controls, hot-side heat rejection and owner-operated ArduinoDroid flashing. A source or build result is not physical safety evidence.
