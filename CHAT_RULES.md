# LOGOS S10 Chat Rules

Canonical workflow and permission authority: MASTER_PROMPT.md.
Canonical recursive loading map: REPOSITORY_LOAD_MANIFEST.md.
Current interaction and task authorization: 00_WORK_STATUS.md and the active checkpoint in CHAT_TRANSFER.md.

LOGOS uses three separate conversations:
- Diskusi! may directly edit ordinary repository files and non-App/non-Firmware code, but not App or Firmware implementation source.
- Eksekusi Code! consumes only CODE_EXECUTION_TASK and owns Firmware/repository Code.
- Eksekusi App! consumes only APP_EXECUTION_TASK and owns native Android App implementation. It must repair fixable in-scope failures iteratively until acceptance or a genuine blocker.

Code and App starters are complete single-message prompts. Send the matching prompt once, without a separate command, task title or appended words. Only the Diskusi starter accepts extra owner context.

A READY Parent Brain package may authorize exact LOGOS paths without a duplicate local task slot for those exact paths. It never bypasses LOGOS product, hardware, electrical, thermal, safety or evidence requirements. Physical/production/release operations need separate explicit owner authorization.
