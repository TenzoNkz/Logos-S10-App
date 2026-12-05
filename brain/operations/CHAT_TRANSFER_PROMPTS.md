# LOGOS S10 — Transfer Prompts

## 1. Diskusi!

~~~text
Diskusi!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/10. Apply brain/policy/MASTER_POLICY.md.

READ:
- AGENTS.md
- brain/maps/REPOSITORY_LOAD_MANIFEST.md
- brain/policy/MASTER_POLICY.md
- brain/policy/OPERATING_MODEL.md
- brain/policy/CHAT_RULES.md
- brain/operations/00_WORK_STATUS.md
- brain/operations/CHAT_TRANSFER.md — active checkpoint and task slots
- brain/memory/MEMORY_INDEX.md
- brain/memory/HANDOVER.md
- brain/memory/PROJECT_STATE.md
- docs/product/APP_SPECIFICATION.md
- Relevant requirements, architecture and safety files named by the manifest.

CONTINUE:
- Read the active request and relevant canonical files/folders named by the manifest.
- Follow the loaded Diskusi role and repository rules.
~~~

## 2. Eksekusi Code Full!

~~~text
Eksekusi Code Full!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/10. Apply brain/policy/MASTER_POLICY.md.

READ:
- AGENTS.md
- brain/maps/REPOSITORY_LOAD_MANIFEST.md
- brain/policy/MASTER_POLICY.md
- brain/policy/OPERATING_MODEL.md
- brain/policy/CHAT_RULES.md
- brain/operations/00_WORK_STATUS.md
- brain/operations/CHAT_TRANSFER.md — complete active CODE_WORK_PACKAGE
- brain/memory/MEMORY_INDEX.md
- brain/memory/PROJECT_STATE.md
- docs/product/APP_SPECIFICATION.md
- All task paths, source folders, callers, tests, configs, scripts, workflows, skills and safety files named by the manifest/task.

CONTINUE:
- Consume the live Code Full task and follow its acceptance/evidence fields.
- Follow the loaded Code Full role, write and validation rules.
~~~

## 3. Eksekusi Build App!

~~~text
Eksekusi Build App!

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
COUNTER: 1/10. Apply brain/policy/MASTER_POLICY.md.

READ:
- AGENTS.md
- brain/maps/REPOSITORY_LOAD_MANIFEST.md
- brain/policy/MASTER_POLICY.md
- brain/policy/OPERATING_MODEL.md
- brain/policy/CHAT_RULES.md
- brain/operations/00_WORK_STATUS.md
- brain/operations/CHAT_TRANSFER.md — complete active BUILD_APP_TASK
- brain/memory/MEMORY_INDEX.md
- brain/memory/PROJECT_STATE.md
- docs/product/APP_SPECIFICATION.md
- docs/validation/APP_BUILD_PROCEDURE.md
- app/**, App-owned tests, Android/Gradle config, build workflows, scripts and skills named by the manifest/task.

CONTINUE:
- Consume the live Build App task and follow its WRITE_OBJECTIVE/WRITE_SCOPE, build/QC and artifact acceptance fields.
- Before triggering, inspect open issues for the task's exact title, marker, task ID and source SHA. If an identical issue is already open and its opened/reopened event has been consumed, do not create a duplicate; use the task's owner-only workflow_dispatch fallback on main with the exact task ID and source SHA. Otherwise create the exact owner-authored issue declared in the packet and verify its author, body, URL/number and resulting Actions run/job. If the connector cannot create an owner-authored issue, use the owner-only dispatch fallback; never treat a non-owner issue as valid.
- Do not expect Code Full completion or ordinary App pushes to start Build App; those events run source-quality CI only. Only the separately authorized Build App issue/dispatch initiates the initial APK build.
- Do not create an issue, dispatch a workflow or build an APK from Diskusi or Code Full.
- A task-marked repair continuation remains Child Build App work: consume only the same active IN_PROGRESS task with retry YES, an observed failing step, its task-specific marker, exact WRITE_SCOPE and remaining cycle budget. The Build App workflow must verify Source Validation SUCCESS on the exact repair commit SHA before packaging. No ordinary push or Code Full event starts an APK build.
- A linked completed Code Full task may legitimately have CODE_WORK_PACKAGE=NONE; validate its exact closeout fields in the BUILD_APP_TASK instead of requiring a second READY Code slot. Do not send a complete READY Build App task back to Diskusi merely because the previous issue event was consumed, historical task packets are superseded, or unrelated metadata commits advanced main. Reconcile compatible metadata drift and continue. Return to Diskusi only for a concrete missing/invalid task authorization, a genuine scope conflict or a required source repair outside WRITE_SCOPE; state the exact field and remediation.
~~~
