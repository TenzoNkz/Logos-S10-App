# LOGOS S10 — Agent Entry

Read REPOSITORY_LOAD_MANIFEST.md first and follow its role-specific folder scopes recursively from live main. Then read BRAIN_MEMORY.md, MASTER_PROMPT.md, 00_WORK_STATUS.md, the active CHAT_TRANSFER.md checkpoint and both task slots, MEMORY_INDEX.md, PROJECT_STATE.md, HANDOVER.md, REPOSITORY_GUIDE.md and SKILLS_INDEX.md.

## Three dedicated subchats
- Diskusi! — requirements, research and direct maintenance of in-scope ordinary repository files and non-App/non-Firmware implementation code. App/Firmware source and App-owned implementation/verification code are protected.
- Eksekusi Code Full! — consumes only CODE_WORK_PACKAGE; owns approved Flutter App implementation/App-owned tests, ESP32-S3 Firmware as a single .ino sketch and explicitly assigned repository Code/tooling.
- Eksekusi Build App! — consumes only BUILD_APP_TASK after successful Code Full closeout for new work; owns App formatter/analyzer/tests/build/QC and explicitly allowlisted App-only repairs until acceptance or a genuine blocker.
- Firmware is compiled manually by the owner in ArduinoDroid. Do not claim manual compilation, flashing or physical validation without owner evidence.
- Existing LOGOS-FLUTTER-001 remains IN_PROGRESS in its original Build App conversation under its original task packet/allowlist; do not take it over or re-scope it.
- The three starter first lines are exactly Diskusi!, Eksekusi Code Full! and Eksekusi Build App!; no @Thinking prefix. The old CODE_EXECUTION_TASK and APP_EXECUTION_TASK names are retired.
- These are three separate conversations, each with its own starter. Code/App starters are single-message prompts; do not append task titles or extra wording.
- Parent Brain may authorize exact cross-repository paths in its READY checkpoint; local LOGOS technical and safety requirements remain binding.

## LOGOS invariants
Preserve exact hardware evidence, ESP32-S3 board/module uncertainty, Peltier identity, power-tree and GPIO uncertainty, fail-safe outputs, independent protections, coolant-flow and condensation controls, hot-side heat rejection and owner-operated ArduinoDroid flashing. A source or build result is not physical safety evidence.
