# GitHub Actions triage — shared execution lanes

Diagnose exact run/attempt, source SHA, job and failing step. Check concurrency and existing runs before retry. Keep owner-trigger guards and least-privilege permissions. A job failure is not a source defect until logs establish the cause.

## DEC-BRAIN-019 — task-scoped Build App writes

Build App is Child-local and is not universally read-only. Read the complete repository and exact BUILD_APP_TASK before acting. Repair only the packet's WRITE_OBJECTIVE and exact WRITE_SCOPE path/operation entries; WRITE_SCOPE=NONE means run-only with MAX_REPAIR_CYCLES=0. A non-empty scope requires a declared 1–3 cycle cap, task-specific REPAIR_COMMIT_MARKER, IN_PROGRESS/retry-enabled state and actual failing-step logs. Verify the complete source-base-to-head diff against WRITE_SCOPE before every guarded retry. Do not weaken checks, change requirements, add features, touch Firmware or change unlisted paths. Dependency/lockfile, signing/secret, permission, release and physical operations remain separately gated.
