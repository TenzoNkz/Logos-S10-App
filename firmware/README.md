# Firmware Workspace

Firmware source will be added only after the exact controller board/module and toolchain are confirmed.

## Entry criteria
- Physical board and module identity recorded in [HARDWARE_BASELINE.md](../docs/HARDWARE_BASELINE.md).
- Pin, strap and memory constraints reviewed against exact board documentation.
- Firmware framework and version approved and reproducible.
- Requirements and safe-state behavior approved.
- Driver and sensor interfaces defined.
- First firmware work package marked READY_FOR_EXECUTION_COMMAND in [CHAT_TRANSFER.md](../CHAT_TRANSFER.md).

No placeholder firmware is committed during bootstrap. A non-functional scaffold would create false confidence about pin allocation, memory settings or output safety.
