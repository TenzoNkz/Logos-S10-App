# BUILD_APP_TASK — [TASK-ID] — [NON-PUBLISHING BUILD OBJECTIVE]

- Status: DRAFT / READY_FOR_BUILD_COMMAND / IN_PROGRESS / COMPLETED / SUPERSEDED.
- Objective: [measurable build, QC and artifact objective].
- Build authorization mode: [DEPENDENT_CODE_FULL_BUILD / STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN].
- Source closeout type: [CODE_FULL_COMPLETED / PARENT_AUTHORIZED_SOURCE_CLOSEOUT].
- Owner authorization reference: [exact task ID/source SHA and owner/Parent authorization; issue trigger is still required].
- Parent package ID/status/READY evidence/allowlisted App paths: [complete for standalone mode; NOT APPLICABLE for dependent Code Full mode].
- Code Full task ID/status/implementation SHA/tree SHA: [complete for dependent mode; NOT APPLICABLE for standalone mode].
- Exact source SHA: [40-character SHA].
- Exact recursive source tree SHA: [40-character tree SHA].
- Source Validation run/job/result: [run ID / job ID / SUCCESS].
- Source Validation exact SHA: [must equal Exact source SHA].
- Source closeout evidence: [exact commits, tree, validation result and tests].
- Environment: [hosted runner and pinned Java/Flutter/Dart].
- Trigger: [owner issue title, unique marker, exact TASK_ID and EXPECTED_SOURCE_SHA; or owner-only workflow_dispatch].
- Exact build scope: [locked Pub, formatter, analyzer, tests, Debug APK, inventory, checksum and artifact round-trip].
- Expected artifact: [one non-empty APK, exact artifact name, size/hash/byte verification and retention].
- Acceptance: [every required gate succeeds on exact current SHA].
- Task-scoped repair boundary: [minimal evidence-led fixes only; exact paths and MODIFY operations below].
- REPAIR_ALLOWLIST: MODIFY app/lib/[exact-file]; MODIFY app/test/[exact-file]; MODIFY app/android/[exact-build-file]; MODIFY .github/workflows/[exact-build-workflow].
- MAX_REPAIR_CYCLES: 3.
- REPAIR_RETRY_ENABLED: NO.
- Repair commit marker: [exact task ID, e.g. LOGOS-BUILD-APP-REPAIR:<TASK-ID>].
- Repair retry protocol: [only IN_PROGRESS + enabled; count marked repair commits from exact source base; verify each complete commit diff is fully inside allowlist; stop at the cap].
- Exclusions: dependencies/manifests/lockfiles, generated code/assets, Firmware, signing/secrets/permissions, production release/publication, device/emulator installation, serial/GPIO, flashing and physical operations.
- Stop conditions: source/tree mismatch, missing validation evidence, unmarked or unallowlisted diff, retry cap, failing gate without safe repair, artifact mismatch or high-impact operation.
- Required evidence: exact SHA/tree, workflow runs/jobs/steps/logs, toolchain, test counts, APK size/SHA-256, artifact identity and byte-for-byte verification.

A task is not dispatchable until exact provenance, current task checker, workflow contracts and Source Validation evidence pass. A task ID/source SHA pair must be present in the owner-authored trigger. The workflow never writes or pushes repairs; Build App prepares and verifies each bounded repair commit.
