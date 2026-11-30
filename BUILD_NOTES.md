# Logos S10 — Android App Build and QC Notes

## Authority and current state

`MASTER_PROMPT.md` and the active `APP_EXECUTION_TASK` in `CHAT_TRANSFER.md` are the only permission and task authorities. This document is an operational aid, not a separate task slot or authorization.

- App lane: `Eksekusi App!`.
- Current task: `LOGOS-APP-001`, `IN_PROGRESS` from base commit `b1359fbf6ac48c7a238be7ec6e0191f4f319e5fd`; consumption was recorded in commit `f9a23a4dfdc6b6735ec8ce5b851616ccdbc3d920`.
- Current implementation baseline at the latest inspected main: App module source, Gradle project and wrapper files are not yet committed. This is not evidence of a compiler failure; it means App source/build verification has not yet been evidenced in this repository.
- App-specific Android CI workflow: NOT CONFIGURED. The documentation-only workflow does not compile, test or lint the Android App.
- No APK packaging, signing, publication, release or physical-device operation is authorized by LOGOS-APP-001.

There is no separate current `BUILD_APP_TASK`, `Build App!` executor or `READY_FOR_BUILD_COMMAND` dispatch. Those records are historical/superseded. App source implementation, tests, Android configuration and the source-task build/QC checks all belong to `Eksekusi App!` under `APP_EXECUTION_TASK`.

## Scope of App source verification

The App executor performs only the checks required by the active App task and records actual tool versions and results:

1. Confirm the exact source commit, full recursive tree, current task state and allowlisted paths before changing anything.
2. Confirm JDK 17, Gradle Wrapper 9.8.2, Android Gradle Plugin 9.6.0, SDK platform/API 37 and Android Build Tools 37.0.0 are available. Do not silently downgrade or substitute versions.
3. Run an available Kotlin formatter and record the exact formatter/version. Do not add a runtime dependency only to format source.
4. Run `./gradlew testDebugUnitTest`.
5. Run available static/lint verification, including `./gradlew lintDebug` when supported by the configured Android SDK.
6. Author the required instrumentation tests. Run them only when a compatible Android emulator/test target is available; otherwise record `NOT RUN` and why.
7. Record exact commands, source SHA, Gradle/JDK/SDK versions, job/log identifiers if applicable, test counts, terminal status and unresolved checks in `APP_BUILD_REPORT.md`.

These tasks may compile source as part of tests or lint. They do not authorize APK assembly/package, signing, publishing, release, physical-device operation or hardware integration.

## Failure diagnosis and repair

A failed source-task check remains owned by the same `Eksekusi App!` task. The App executor must identify the first causal error, distinguish source/configuration defects from unavailable environment or external dependency failures, make the minimal in-scope repair and rerun the affected check plus relevant regressions.

| Failure class | Evidence to capture | Correct disposition |
|---|---|---|
| JDK / Gradle mismatch | `java -version`, `./gradlew --version`, exact Gradle exception | Restore the pinned JDK 17 / wrapper 9.8.2 environment; do not change project versions to mask the mismatch. |
| Wrapper missing or invalid | Presence/hash of wrapper scripts, properties and JAR; first wrapper error | Generate/restore the official Gradle 9.8.2 wrapper artifacts and verify them. If no compatible Gradle installation or trustworthy wrapper source is available, report the exact environment blocker. |
| Android SDK absent or incomplete | SDK location, installed platform/build-tools list, SDK license result and first SDK error | Install/accept only the task-pinned API 37 / Build Tools 37.0.0 in the execution environment when available; never claim an unrun build. |
| Plugin/Kotlin/Compose resolution | First `Could not resolve` / plugin marker / variant error and dependency coordinates | Verify the AGP 9.6 built-in Kotlin and Compose plugin alignment specified in `app/README.md`; correct repository/configuration errors without arbitrary upgrades. |
| Dependency download / repository outage | Exact URL/coordinate, HTTP/TLS/status and retry result | Retry only transient transport failures; persistent external outages are `BLOCKED / NOT RUN`, not source failures. |
| Kotlin / Compose compile or lint failure | First source location, diagnostic and complete task result | Fix the relevant App source/configuration within the active App allowlist, then rerun tests and lint. |
| Test failure | Failing test name, assertion, source SHA and full failure output | Fix implementation or test only when the expectation conflicts with the canonical task; never delete/weaken tests to force green. |
| Emulator unavailable | Device/AVD inventory and instrumentation task output | Keep instrumentation authored and mark execution `NOT RUN`; do not claim UI runtime verification. |

Do not classify a missing source file or absent App workflow as a failed Android build. Record it as `NOT STARTED` / `NOT CONFIGURED` until the corresponding source or workflow exists.

## Future APK / release phase

Any APK packaging or later release operation requires a new, explicit owner-approved App task recorded in `APP_EXECUTION_TASK` after the source task is complete. That task must list the exact source SHA, artifact type/name, build profile, signing/release permissions, credentials mechanism, validation and rollback/containment rules. Never place secrets in source, chat, logs or reports.

Firmware compilation, ArduinoDroid, flashing, serial/device access, GPIO actuation and physical tests remain outside App build/QC and are never implied by an Android build.

## Related records

- Product and toolchain baseline: `app/README.md`
- Current task, allowlist and acceptance: active `APP_EXECUTION_TASK` in `CHAT_TRANSFER.md`
- Workspace permissions and failure-repair policy: `MASTER_PROMPT.md`
- Append-only validation evidence: `APP_BUILD_REPORT.md`
