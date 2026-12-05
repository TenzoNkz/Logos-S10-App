# BUILD_APP_TASK — [TASK-ID] — [NON-PUBLISHING BUILD OBJECTIVE]

- Status: DRAFT / READY_FOR_BUILD_COMMAND / IN_PROGRESS / COMPLETED / SUPERSEDED.
- Objective: [measurable build/QC/artifact objective].
- Build authorization mode: [DEPENDENT_CODE_FULL_BUILD / STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN].
- Source closeout type: [CODE_FULL_COMPLETED / PARENT_AUTHORIZED_SOURCE_CLOSEOUT].
- Owner authorization reference: [exact task ID/source SHA and owner/Parent authorization].
- Parent package ID/status/READY evidence/allowlisted App paths: [complete for standalone mode; NOT APPLICABLE for dependent mode].
- Code Full task ID/status/implementation SHA/tree SHA: [complete for dependent mode; NOT APPLICABLE for standalone mode].
- Exact source SHA: [40-character commit SHA].
- Exact recursive source tree SHA: [40-character tree SHA].
- Source Validation run/job/result: [run ID / job ID / SUCCESS].
- Source Validation exact SHA: [must equal Exact source SHA].
- Source closeout evidence: [exact commits, tree, validation result and tests].
- Environment: [hosted runner and pinned Java/Flutter/Dart].
- Trigger: [owner issue title, unique marker, exact TASK_ID and EXPECTED_SOURCE_SHA; or owner-only workflow_dispatch].
- Exact build scope: [locked Pub, formatter, analyzer, tests, Debug APK, inventory, checksum and artifact round-trip].
- Expected artifact: [one non-empty APK, exact artifact name, size/hash/byte verification and retention].
- WRITE_OBJECTIVE: [NONE for a run-only task; otherwise exact evidence-backed minimum build-blocking repair outcome].
- WRITE_SCOPE: [NONE; or semicolon-separated exact path/operation entries, with no wildcards].
- REPAIR_BASE_SHA: [40-character commit SHA; must equal Exact source SHA for run-only tasks].
- MAX_REPAIR_CYCLES: [0 when WRITE_SCOPE=NONE; otherwise 1–3, default 3].
- REPAIR_RETRY_ENABLED: [NO while READY; YES only while IN_PROGRESS after a failing-step record].
- REPAIR_COMMIT_MARKER: [NONE for run-only tasks; otherwise unique uppercase task-specific marker].
- Failing step record: [NONE while retry is disabled; otherwise exact run/job/step and observed failure].
- Exclusions: dependencies/manifests/lockfiles, generated code/assets, Firmware, signing/secrets/permissions, production release/publication, device/emulator, serial/GPIO, flashing and physical operations.
- Stop conditions: source/tree mismatch, missing validation evidence, unmarked or unscoped diff, invalid retry state, retry cap, failing gate without safe repair, artifact mismatch or high-impact operation.
- Required evidence: exact SHA/tree, workflow runs/jobs/steps/logs, toolchain, test counts, APK size/SHA-256, artifact identity and byte-for-byte verification.

A task is not dispatchable until exact provenance, task-slot checker, workflow contract and Source Validation evidence pass. Build App is Child-local. Parent Eksekusi never runs an App build.


## Repair continuation validation requirement

For a non-empty WRITE_SCOPE task, document the exact task-bound repair marker, exact REPAIR_BASE_SHA, retry state, observed failing run/job/step and 1–3 cycle budget. The Build App workflow must verify every repair commit and every file operation against the complete exact WRITE_SCOPE. Before packaging a repair commit, it must locate the Source Validation Actions run using the exact pushed SHA, verify the app-code-validation.yml workflow path, main branch, push event, completed/success conclusion and a successful completed validation job. The original source-validation run/job establishes only the base source and cannot substitute for repair-SHA validation. Keep WRITE_SCOPE=NONE paired with WRITE_OBJECTIVE=NONE and zero cycles.
