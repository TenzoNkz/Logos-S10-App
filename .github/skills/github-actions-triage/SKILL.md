# GitHub Actions triage — shared execution lanes

Diagnose exact run/attempt, source SHA, job and failing step. Check concurrency and existing runs before retry. Keep owner-trigger guards and least-privilege permissions. A job failure is not a source defect until logs establish the cause.

## DEC-BRAIN-017 — task-scoped Build App repair

Build App is not globally read-only. Read the active BUILD_APP_TASK and verify exact task ID, source SHA/tree, REPAIR_ALLOWLIST and MAX_REPAIR_CYCLES (default 3). Use exact failing-step logs to justify the smallest repair. Every repair commit must use the task's repair marker and its complete diff must stay within the exact allowlist. Reject retries outside the allowlist or above the cycle cap. Do not weaken tests or gates, change dependencies/lockfiles, add packages, modify Firmware, signing/secrets, token permissions, production release, device/serial/GPIO, flashing or physical behavior. Verify exact-SHA Source Validation/build/artifact evidence after each retry.
