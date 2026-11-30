# LOGOS S10 Chat Rules

Canonical authorities:
- Global reusable intelligence: [BRAIN_MEMORY.md](BRAIN_MEMORY.md) and pinned Tenzo Brain-Memory.
- LOGOS permission/safety authority: [MASTER_PROMPT.md](MASTER_PROMPT.md).
- Current task authorization: active bounded checkpoint in [CHAT_TRANSFER.md](CHAT_TRANSFER.md).
- Canonical local memory: [MEMORY_INDEX.md](MEMORY_INDEX.md).

LOGOS uses three independent subchats: `Diskusi!`, `Eksekusi Code!` and `Eksekusi App!`. Diskusi prepares two independent task lanes. Eksekusi Code consumes only `CODE_EXECUTION_TASK`; Eksekusi App consumes only `APP_EXECUTION_TASK`. Each slot permits at most one READY_FOR_EXECUTION task. This pointer or any starter may not widen the live task's scope.

Execution prompt format:
- Send the complete Eksekusi Code! starter once as a single message. No separate command and no appended words.
- Send the complete Eksekusi App! starter once as a single message. No separate command and no appended words.
- Only Diskusi! accepts additional owner context or instructions alongside/after its starter.
- Single-message dispatch never bypasses the matching READY task-slot gate.
