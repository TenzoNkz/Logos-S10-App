# GitHub Actions Workflows — LOGOS S10

- `app-code-validation.yml` — read-only Flutter source quality and inventory validation.
- `app-validation.yml` — owner/task-gated non-publishing Android Debug APK, QC and artifact round-trip workflow. It requires exact BUILD_APP_TASK/source provenance, uses `contents: read` only, and permits retries only for IN_PROGRESS tasks with REPAIR_RETRY_ENABLED=YES, an exact task repair marker, every changed path inside REPAIR_ALLOWLIST and repair count within MAX_REPAIR_CYCLES (maximum 3).
- `code-full-bootstrap.yml` — guarded historical bootstrap gate; superseded when the existing Flutter `app/` project is present.

The workflow never pushes a fix, closes issues or signs/publishes a release. Build App repairs are authored in a separate task-scoped commit and each retry repeats the complete validation/build/artifact gates. All direct actions are pinned to immutable full commit SHAs.