# Logos S10 — Chat Transfer Prompts

Create separate conversations for Diskusi and Eksekusi Code. Both use the same canonical repository memory; private transcripts are not shared.

## Diskusi workspace
Load AGENTS.md, MASTER_PROMPT.md, 00_WORK_STATUS.md, the bounded active checkpoint in CHAT_TRANSFER.md, MEMORY_INDEX.md, PROJECT_STATE.md and HANDOVER.md. Follow the Diskusi authorization boundary. Verify the live repository before making claims. Do not implement source changes or perform hardware operations.

## Eksekusi Code workspace
Load AGENTS.md, MASTER_PROMPT.md, 00_WORK_STATUS.md, the bounded active checkpoint in CHAT_TRANSFER.md, MEMORY_INDEX.md, PROJECT_STATE.md and HANDOVER.md. Execute only the single Code Work Package marked READY_FOR_EXECUTION_COMMAND in the active checkpoint. Re-fetch live main and target SHAs before each write. Do not flash, energize, operate or physically test hardware.
