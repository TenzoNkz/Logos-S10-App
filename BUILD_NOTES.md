# Logos S10 — Build App Notes

## Current status

The LOGOS S10 ULTRA UI simulator target is selected as standalone native Android using Kotlin and Jetpack Compose, with application ID `com.horizon.logoss10ultra`. Source implementation is still pending; no application build or release is currently authorized. Build profile, dependency lockfile and exact toolchain must follow the active Build App task.

This file defines the future Build App operating procedure. It does not authorize a build.

## Scope

Build App is restricted to the companion application:
- Dependency resolution from the approved lockfile.
- Formatter, analyzer and unit/widget test commands.
- Debug/profile/release build targets when explicitly requested.
- Packaging and artifact provenance.
- Signing, publishing or GitHub Release only when the active BUILD_APP_TASK explicitly authorizes them.

Build App does not author application or firmware source. Source defects must return to Diskusi for a Code Work Package. Firmware compilation and firmware flashing are outside this workspace.

## Required task inputs

Every task must be recorded in the BUILD_APP_TASK section of CHAT_TRANSFER.md with:
- Exact source commit SHA or deterministic source selection rule.
- Application framework and version.
- Target platform, build flavor/profile and required environment.
- Dependency and lockfile policy.
- Exact validation commands and acceptance criteria.
- Expected artifact names, formats and provenance.
- Signing/release permission and protected constraints.
- Required report updates and stop condition.

## Execution procedure

1. Read the live main branch, active checkpoint and full relevant build workflow.
2. Confirm the exact application source SHA and framework/toolchain.
3. Inspect existing Actions/build state before triggering anything.
4. Execute only the checks and build steps listed in the ready task.
5. Inspect actual workflow jobs, step results, logs and generated artifacts.
6. Verify artifact identity and checksum where the task requires it.
7. Record the exact source SHA, run/job IDs, commands, artifact and terminal outcome in APP_BUILD_REPORT.md.
8. Update CHAT_TRANSFER.md and stop after the one authorized task.

The current simulator framework decision is Android/Kotlin/Jetpack Compose. Do not infer a source SHA, build profile, signing setup or release permission from that decision; use only the complete active `BUILD_APP_TASK`. Embedded firmware remains a separate target.

## Credential boundary

Never put signing keys, passwords, tokens, keystore files or private credentials into the repository, chat prompt, workflow log or build report. Use only explicitly configured secure secret mechanisms when the owner has authorized a signed release task.

## Current task state

`BUILD_APP_TASK` is `NONE`. The UI-simulator framework is selected, but app source is not yet implemented and no exact source SHA exists. Wait for Code to complete its authorized source WP, then for Diskusi to publish one complete task as `READY_FOR_BUILD_COMMAND`.
