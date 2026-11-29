# Logos S10 — Chat Rules Pointer

This file is retained as a compatibility entrypoint. It is not a second policy.

The single authoritative operating, permission, safety and interaction-lifecycle policy is [MASTER_PROMPT.md](MASTER_PROMPT.md). Do not duplicate workspace authorizations here.

Use exactly three permanent conversations and their copy-ready starters in [CHAT_TRANSFER_PROMPTS.md](CHAT_TRANSFER_PROMPTS.md):
1. Diskusi — `@Thinking Diskusi!`
2. Eksekusi Code — `@Thinking Eksekusi Code!`
3. Build App — `@Thinking Build App!`

All three conversations share canonical memory on GitHub `main`; private transcripts are not shared. Read the live work marker, full Master Prompt and bounded active checkpoint before work. A command authorizes only the one matching task already marked READY in the active checkpoint.

`@Thinking Chat Stuck!` is recovery within the same permanent conversation only. It does not create a new task or widen permissions.

The owner performs firmware flashing manually using ArduinoDroid. No ChatGPT workspace flashes, uploads, connects to serial/device or operates hardware. See [MASTER_PROMPT.md](MASTER_PROMPT.md) for the full boundaries.
