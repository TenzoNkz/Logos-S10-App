# LOGOS S10 Chat Rules

Canonical workflow and permission authority: MASTER_PROMPT.md.
Canonical recursive loading map: REPOSITORY_LOAD_MANIFEST.md.
Current interaction and task authorization: 00_WORK_STATUS.md and the active checkpoint in CHAT_TRANSFER.md.

## Language boundary

- All ChatGPT replies to the owner are in clear standard Bahasa Indonesia, including discussion, explanations, progress, decisions and handoffs.
- All committed GitHub/repository content is in concise technical English, including documentation, engineering records, task packets, prompts, indexes, reports, workflow/configuration comments and commit messages.
- All visible Flutter App text remains English only, including labels, statuses, tooltips, accessibility/semantics, validation/errors and settings. Do not add Indonesian UI, another locale or language switching.


LOGOS uses three separate conversations:
- Diskusi! may directly edit in-scope ordinary repository files and non-App/non-Firmware implementation code, but not App/Firmware implementation source or App-owned implementation/verification tests.
- Eksekusi Code Full! consumes only CODE_WORK_PACKAGE and owns approved Flutter App implementation/App-owned tests plus ESP32-S3 Firmware .ino source and explicitly assigned repository Code/tooling.
- After successful exact-SHA Code Full closeout, Code Full issues the dependent BUILD_APP_TASK.
- Eksekusi Build App! consumes only BUILD_APP_TASK for App formatter/analyzer/tests/Android build/QC and explicitly allowlisted App-only repairs; it repeats repair/verification until acceptance or a genuine blocker.
- Firmware is delivered as one .ino sketch for manual owner compilation in ArduinoDroid. ChatGPT must not claim manual compilation, flashing or physical verification without owner evidence.
- Existing IN_PROGRESS LOGOS-FLUTTER-001 remains grandfathered in its original Build App conversation and is not affected by the new sequence.
- All three starter payloads begin with exact bare tokens Diskusi!, Eksekusi Code Full! and Eksekusi Build App!; no @Thinking prefix is used. CODE_EXECUTION_TASK and APP_EXECUTION_TASK are retired, not aliases.

Code and App starters are complete single-message prompts. Send the matching prompt once, without a separate command, task title or appended words. Only the Diskusi starter accepts extra owner context.

A READY Parent Brain package may authorize exact LOGOS paths without a duplicate local task slot for those exact paths. It never bypasses LOGOS product, hardware, electrical, thermal, safety or evidence requirements. Physical/production/release operations need separate explicit owner authorization.

## Prompt counter

Every project conversation is limited to 10 owner/user messages. Count once per separately sent user message; do not count assistant replies or tool calls. The first message pasting a starter is 1/10. Every assistant response ends with `PROMPT n/10 — STATUS`; warn at 8, prepare transfer at 9, and close/hand off at 10. Each lane has a separate counter. See the final section of MASTER_PROMPT.md for the full protocol.


## Owner-mandated permission override — 2026-12-02

This section supersedes older conflicting role descriptions above.

- Diskusi! may read/write all repository files except `app/**` and `firmware/**`.
- Eksekusi Code Full! has full repository read/write for the approved task, with the task objective and product/safety/evidence invariants binding.
- Eksekusi Build App! is strictly repository read-only. Commands/build/QC only; never modify or commit any file. Return every file defect to Code Full. No repair allowlist or exception.
- The only new-work task sequence is `CODE_WORK_PACKAGE` → Code Full closeout at an exact SHA → dependent `BUILD_APP_TASK` → Build App verification.
