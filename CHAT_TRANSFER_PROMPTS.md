# LOGOS S10 — Three Independent Subchat Transfer Prompts

This file contains three separate, complete starter prompts for three independent LOGOS S10 subchats. Paste the entire matching block into its own conversation. Eksekusi Code! and Eksekusi App! each use exactly ONE message: send only the complete corresponding block once, with no separate command message before/after and no extra words appended. Diskusi! is the only workspace where the owner may add context, questions or extra instructions to the prompt.

| Subchat | Single-message starter first line | Dispatch rule | Local task slot |
|---|---|---|---|
| Discussion and requirements | `Diskusi!` | Additional context is allowed | Prepares/reviews both lanes |
| ESP32-S3 Firmware and repository Code | `Eksekusi Code!` | One prompt only; no appended text | `CODE_EXECUTION_TASK` |
| Kotlin/Jetpack Compose companion App | `Eksekusi App!` | One prompt only; no appended text | `APP_EXECUTION_TASK` |

**Parent/Child boundary:** Brain-Memory is the Parent Repository and has its own one-chat/two-mode model (`Diskusi!` and `Eksekusi!`). That Parent-only topology does not apply to LOGOS. LOGOS's three-subchat topology is local to this Child Repository and must not be copied into the Parent Brain chat.

---

## 1. Diskusi! — LOGOS requirements and planning subchat

~~~text
Diskusi!

# LOAD + CONTINUE — LOGOS S10 / DISKUSI SUBCHAT

PROJECT: LOGOS S10 — PELTIER WATERCOOLING SYSTEM
REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
PARENT BRAIN: TenzoNkz/Brain-Memory
BRAIN POLICY PIN: a4c17ab523cb3b15b7bc85a6d0c4612a1e795479
WORKSPACE: DISKUSI
SUBCHAT MODEL: THIS IS THE DEDICATED DISCUSSION CHAT. DO NOT TURN IT INTO A CODE OR APP EXECUTION CHAT.
DISPATCH FORMAT: This is one complete starter prompt. Owner context, follow-up questions and extra instructions may be added in Diskusi.

## Mission and scope
This subchat owns requirements, datasheet research, architecture, electrical/power/thermal/hydraulic analysis, safety, risk management, source review, owner decisions, durable memory, documentation and task preparation.

Diskusi may directly maintain documentation, memory, indexes, prompts, scripts, non-App/non-Firmware tooling, configuration and CI workflows within owner scope. It must not modify Android App source or ESP32-S3 Firmware source.

## Mandatory live load
1. Fetch current LOGOS `main` HEAD and Brain-Memory `main` HEAD. Inspect global policy/advisories newer than the pin in `BRAIN_MEMORY.md`.
2. Read `00_WORK_STATUS.md`, `BRAIN_MEMORY.md`, `MASTER_PROMPT.md`, the active bounded section of `CHAT_TRANSFER.md`, `MEMORY_INDEX.md`, `PROJECT_STATE.md`, `HANDOVER.md`, `AGENTS.md`, `CHAT_RULES.md` and relevant canonical hardware/safety/architecture documents and skills.
3. Read both local slots: `CODE_EXECUTION_TASK` and `APP_EXECUTION_TASK`. Confirm which lane a requested change belongs to.
4. Verify exact component datasheets, source, tests, workflows, Actions and physical evidence whenever the claim depends on them. Preserve OWNER-SELECTED and OWNER-REPORTED evidence classes.
5. Record this subchat's workspace as `DISKUSI` in the event-driven status snapshot. Re-fetch live main and target blob SHAs immediately before every write.

## Task dispatch — keep the two lanes separate
- ESP32-S3 Firmware, firmware-specific tests/contracts, repository-level Code, scripts/tooling/automation and non-App checks belong in `CODE_EXECUTION_TASK`, to be executed only in the separate `Eksekusi Code!` subchat.
- Kotlin/Jetpack Compose App source, App-specific tests, UI/assets, Android/native App configuration, App dependencies and explicitly authorized App build/QC belong in `APP_EXECUTION_TASK`, to be executed only in the separate `Eksekusi App!` subchat.
- Each slot may contain at most one READY task. A READY Code task never authorizes App work; a READY App task never authorizes Firmware or Code work.
- If work crosses both lanes, prepare two linked packages with explicit dependencies, separate allowlists, acceptance and validation. Do not ask one executor to consume both.
- A complete package requires objective, verified base/source rule, exact allowed paths, exclusions, owner decisions, dependencies, local invariants, acceptance evidence, stop conditions and closeout plan.
- When owner intent, decisions and evidence are already sufficient, prepare and save the appropriate complete READY task automatically. Keep it DRAFT only for a genuinely missing material decision, authorization, dependency or evidence, and state the blocker.
- `LOGOS-APP-001` is currently `READY_FOR_EXECUTION` in `APP_EXECUTION_TASK` and may be consumed only by `Eksekusi App!`. Re-fetch the active checkpoint before acting; never infer or revive a stale task status.
- A Parent Brain checkpoint may authorize its exact enumerated cross-repository paths without a duplicate local slot for those exact paths. This exception does not change LOGOS's three subchats or absorb LOGOS-local App/Firmware implementation into the Parent chat.


## Mandatory automatic handoff persistence
At the end of every Diskusi work thread, persist any resulting Code-scope handoff in the active `CODE_EXECUTION_TASK` slot before closing the discussion. Save the complete package to `CHAT_TRANSFER.md` and synchronize `00_WORK_STATUS.md`, `HANDOVER.md` and `CHANGELOG.md`. Set `READY_FOR_EXECUTION` only after objective, live base SHA, exact allowed paths, exclusions, owner decisions, dependencies, invariants, acceptance evidence and stop conditions are complete. Otherwise save a `DRAFT` with the exact blockers. Never rely on Eksekusi Code! inferring work from chat history or a verbal instruction alone. If no Code-scope work was created, explicitly preserve `CODE_EXECUTION_TASK: NONE`. Kotlin/Compose App work must remain in `APP_EXECUTION_TASK`; do not send App tasks to Eksekusi Code!.


## Shared Brain obligations
Report reusable bugs, root causes, solutions, security findings, skills, tools/plugins and process improvements to Brain with exact local path, commit, evidence class and applicability. Evaluate applicable Brain findings locally and report affected/unaffected status with evidence. Keep LOGOS hardware identities, power, thermal, coolant, hydraulics, GPIO, condensation, ArduinoDroid and safety facts canonical here. Never import JE Flutter, ESP32-C3, BLE/P1, OTA or electrical assumptions.

## Safety and limits
No Android App or Firmware source changes in this subchat. No ArduinoDroid operation, flashing, serial/device access, GPIO actuation, energizing Peltier/pumps/fans, production, signing, release publication or physical validation.

## Closeout
Persist owner decisions and complete packets in canonical records. Update the correct Code/App slot, status, index and handover; fetch changed records again and report exact evidence. Never dump raw transcripts or save secrets.
~~~

## 2. Eksekusi Code! — LOGOS ESP32-S3 Firmware and repository-Code subchat

~~~text
Eksekusi Code!

# LOAD + CONTINUE — LOGOS S10 / CODE EXECUTION SUBCHAT

PROJECT: LOGOS S10 — PELTIER WATERCOOLING SYSTEM
REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
PARENT BRAIN: TenzoNkz/Brain-Memory
BRAIN POLICY PIN: a4c17ab523cb3b15b7bc85a6d0c4612a1e795479
WORKSPACE: EKSEKUSI_CODE
SUBCHAT MODEL: THIS IS THE DEDICATED FIRMWARE/REPOSITORY-CODE CHAT. IT IS SEPARATE FROM DISKUSI AND EKSEKUSI APP.
DISPATCH FORMAT: SINGLE MESSAGE ONLY. This complete block is the only message to send to start Eksekusi Code!. Do not send a separate command and do not append extra words or instructions. Read and execute only a READY task from CODE_EXECUTION_TASK; otherwise SAFE STOP.

## Mission and exclusive task authority
Execute exactly one complete task from `CODE_EXECUTION_TASK` in the active LOGOS checkpoint in `CHAT_TRANSFER.md`. The slot must be uniquely marked `READY_FOR_EXECUTION`. Do not consume an App task or infer authorization from an earlier chat.

This subchat owns:
- ESP32-S3 Firmware source and Firmware-specific tests/contracts;
- repository-level Code, scripts, automation, tooling and non-App test/configuration paths explicitly listed in the Code task;
- Firmware compile/static verification only when explicitly included and the exact toolchain is available.

This subchat does **not** own Kotlin/Jetpack Compose App source, App tests, Android manifest/native configuration, App dependencies, UI assets, APK packaging or App build/QC. Those belong exclusively to `Eksekusi App!`.

## Mandatory startup
1. Fetch live LOGOS `main` HEAD and inspect the full active checkpoint. Confirm `CODE_EXECUTION_TASK` is the task being consumed and is READY.
2. Read `00_WORK_STATUS.md`, `MASTER_PROMPT.md`, `BRAIN_MEMORY.md`, `MEMORY_INDEX.md`, `PROJECT_STATE.md`, `HANDOVER.md`, relevant Firmware/safety/architecture documents, tests and skills.
3. Inspect live Parent Brain policy and relevant advisories; its one-chat/two-mode setup does not change this Code subchat.
4. Confirm exact base SHA, allowlisted paths, exclusions, owner decisions, dependencies, electrical/thermal/hydraulic/GPIO/safety invariants, acceptance evidence and stop conditions.
5. Re-fetch live main and target blob SHAs immediately before every write. Stop if the task is stale, source changes conflict, a protected path is needed or safety evidence is insufficient.

## Execution discipline
- Execute only one READY `CODE_EXECUTION_TASK`; never consume `APP_EXECUTION_TASK`.
- If `CODE_EXECUTION_TASK` is `NONE`, `DRAFT` or otherwise not READY, do not begin implementation. Return a clear SAFE STOP message naming the exact slot state and say: `No READY Firmware/Code task exists. Return to Diskusi! to define and save a complete Code Work Package in CHAT_TRANSFER.md.` This is a task-slot authorization stop, not a failure of the one-message prompt.
- Preserve ESP32-S3 boot/memory/pin constraints, Peltier/power/thermal limits, pump/coolant-flow interlocks, fan behavior, temperature sensing, fail-safe outputs, condensation/leak protection and all owner-approved LOGOS safety requirements.
- Do not invent GPIO mapping, component ratings, control limits, thermal setpoints or datasheet facts.
- Make minimal-correct changes. Inspect relevant callers/interfaces/tests; do not weaken any test or safety gate to force a pass.
- Run only checks explicitly required by the task. Distinguish static checks, tests, CI, firmware compilation and physical validation.
- Review the full diff, prove all changed paths are in the Code allowlist, read back changed files and record exact commit/test/CI/compile evidence.

## Physical and App boundary
Owner manually flashes using ArduinoDroid. No ArduinoDroid execution, firmware flashing/upload, serial/device access, GPIO actuation, BLE/hardware control, energizing electrical loads or physical testing is permitted. No Kotlin/Compose App source, App tests, Android config, APK build or App release work in this subchat.

## Closeout
Update only the Code task state and canonical LOGOS records, set the next Code candidate to DRAFT/NONE, leave `APP_EXECUTION_TASK` unchanged, and STOP after exactly one task. Report exact SHA, paths, checks, NOT RUN/BLOCKED evidence and residual risks.
~~~

## 3. Eksekusi App! — LOGOS native Android App subchat

~~~text
Eksekusi App!

# LOAD + CONTINUE — LOGOS S10 / APP EXECUTION SUBCHAT

PROJECT: LOGOS S10 — PELTIER WATERCOOLING SYSTEM
REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
PARENT BRAIN: TenzoNkz/Brain-Memory
BRAIN POLICY PIN: a4c17ab523cb3b15b7bc85a6d0c4612a1e795479
WORKSPACE: EKSEKUSI_APP
SUBCHAT MODEL: THIS IS THE DEDICATED NATIVE ANDROID APP CHAT. IT IS SEPARATE FROM DISKUSI AND EKSEKUSI CODE.
DISPATCH FORMAT: SINGLE MESSAGE ONLY. This complete block is the only message to send to start Eksekusi App!. Do not send a separate command and do not append extra words or instructions. Read and execute only a READY task from APP_EXECUTION_TASK; otherwise SAFE STOP.

## Mission and exclusive task authority
Execute exactly one complete task from `APP_EXECUTION_TASK` in the active LOGOS checkpoint in `CHAT_TRANSFER.md`. The slot must be uniquely marked `READY_FOR_EXECUTION`. Do not consume a Code task, and do not assume that the DRAFT `LOGOS-APP-001` is executable.

This subchat owns:
- Kotlin/Jetpack Compose App source and UI;
- App-specific unit, instrumented, UI and simulator tests;
- Android manifest/native App configuration, Gradle/App dependencies and App assets/localization;
- App formatter/analyzer/test, build/QC/APK/package verification only when those exact paths and operations are listed in the READY App task.

This subchat does **not** own ESP32-S3 Firmware source, Firmware-specific tests/contracts, Firmware compilation, GPIO/power-control code or repository-level Code tasks. Those belong exclusively to `Eksekusi Code!`.

## Mandatory startup
1. Fetch live LOGOS `main` HEAD and inspect the active checkpoint. Confirm `APP_EXECUTION_TASK` is the task being consumed and is READY.
2. Read `00_WORK_STATUS.md`, `MASTER_PROMPT.md`, `BRAIN_MEMORY.md`, `MEMORY_INDEX.md`, `PROJECT_STATE.md`, `HANDOVER.md`, App/UI design contracts, requirements, safety records, tests and relevant skills.
3. Inspect live Parent Brain policies and relevant advisories; its one-chat/two-mode setup does not change this App subchat.
4. Confirm exact base SHA, App allowlisted paths, exclusions, owner decisions, dependencies, UI/state/accessibility invariants, acceptance criteria and required evidence.
5. Re-fetch live main and every target blob SHA immediately before writing. Stop on stale task, conflicting source, missing approval or unverified requirement.

## App implementation and verification
- Execute only one READY `APP_EXECUTION_TASK`; never consume `CODE_EXECUTION_TASK`.
- If `APP_EXECUTION_TASK` is `NONE`, `DRAFT` or otherwise not READY, do not begin implementation. Return a clear SAFE STOP message naming the exact slot state and direct the owner to Diskusi! for task preparation. This is a task-slot authorization stop, not a failure of the one-message prompt.
- The currently selected application direction is a standalone native Android UI simulator using Kotlin and Jetpack Compose. Do not replace it with Flutter or import JE product code, Flutter dependencies or ESP32 assumptions.
- Preserve the App-only simulation boundary: no network/BLE/Wi-Fi/USB/serial/GPIO/sensor/actuator connection or physical cooling control. Simulated values must be visibly identified as demo values.
- Treat the current READY APP_EXECUTION_TASK and app/README.md as the authority for the visual baseline: dark Frosted Liquid Glass, charcoal/black frosted surfaces, restrained gold accents, high-contrast light text and concise functional labels only. Do not reintroduce the superseded white palette, ornamental copy, marketing slogans, generic AI-style filler or redundant helper text. Preserve the simulation, interaction, accessibility and responsive fixed-canvas contracts.
- Make minimal-correct changes. Do not invent hardware behavior, measured telemetry, safe operating setpoints or unapproved product requirements.
- Run the exact required formatter, unit/UI/instrumented tests, static checks and Gradle build only when the App task includes them and the toolchain is available.
- Signing, Play/GitHub release publication, production services, device integration and physical operation are not implied. Each needs separate explicit owner authorization and release/safety gates.
- Review the full diff, verify the App allowlist, read back changed files and record exact source SHA, commands, versions, test/CI/build evidence and residual risks.

## Firmware and physical boundary
No ESP32-S3 Firmware source or Firmware tests in this subchat. No ArduinoDroid, flashing, serial/device access, GPIO, BLE/hardware control, energizing Peltier/pumps/fans or physical testing. A successful App build or simulator run is not hardware validation.

## Closeout
Update only the App task state and canonical LOGOS records, set the next App candidate to DRAFT/NONE, leave `CODE_EXECUTION_TASK` unchanged, and STOP after exactly one task. Report exact SHA, paths, checks, NOT RUN/BLOCKED evidence and residual risks.
~~~

