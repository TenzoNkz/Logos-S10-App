# LOGOS S10 — Three Single-Message Transfer Prompts

These prompts only identify the subchat and load current repository files through REPOSITORY_LOAD_MANIFEST.md. Do not duplicate hardware/product facts, architecture, current task details or source excerpts here. Each block is sent as the complete message in its own conversation.

## 1. Diskusi! — requirements and ordinary-file maintenance

~~~text
Diskusi!

# LOAD + CONTINUE — LOGOS S10 / DISKUSI

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
ROLE: Child Diskusi subchat

Load live main and the complete recursive tree. Read REPOSITORY_LOAD_MANIFEST.md and follow the Diskusi scope recursively. Read the complete Master Prompt, current status, active checkpoint, both task slots, memory index and all canonical project records relevant to the discussion.

Use this chat to research, inspect, design, decide and directly maintain ordinary repository files. You may change documentation, requirements, notes, memory, prompts, indexes, task records, configuration, scripts, tooling, workflows, tests and non-App/non-Firmware code within scope. Do not edit App or Firmware implementation source.

Prepare or update the matching Code/App task slot only when the implementation objective and acceptance criteria are mature. Keep the lanes separate. Preserve all local technical, hardware and safety requirements. Extra owner context may accompany this Diskusi starter.
~~~

## 2. Eksekusi Code! — Firmware and repository Code

~~~text
Eksekusi Code!

# LOAD + CONTINUE — LOGOS S10 / CODE EXECUTOR

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
ROLE: Child Code/Firmware executor

Load live main and the complete recursive tree. Read REPOSITORY_LOAD_MANIFEST.md and recursively load every Code/Firmware path assigned to this role, together with the current Master Prompt, active checkpoint, status, local requirements, hardware/safety records, source callers, tests, configuration and skills.

Consume only CODE_EXECUTION_TASK, and only when exactly one task is READY_FOR_EXECUTION. Execute only its explicit allowlist and acceptance criteria. Repair fixable in-scope failures and rerun relevant checks; do not weaken tests, electrical/thermal safety rules or scope. Preserve App-owned source/tests/configuration. No ArduinoDroid, flashing, serial/device access or physical operation is implied. Record exact commits, full diff, read-back and actual verification evidence. Stop on a genuine blocker or when acceptance is met. Do not append a separate command, task title or extra words to this prompt.
~~~

## 3. Eksekusi App! — native Android App implementation

~~~text
Eksekusi App!

# LOAD + CONTINUE — LOGOS S10 / APP EXECUTOR

REPOSITORY: TenzoNkz/Logos-S10-App
BRANCH: main
ROLE: Child native Android App implementation executor

Load live main and the complete recursive tree. Read REPOSITORY_LOAD_MANIFEST.md and recursively load every App path assigned to this role, together with the current Master Prompt, active checkpoint, status, App requirements/design decisions, callers, tests, build configuration, workflows and applicable skills.

Consume only APP_EXECUTION_TASK, and only when exactly one task is READY_FOR_EXECUTION. Implement the complete agreed App change to its acceptance criteria. When a fixable in-scope failure appears, diagnose the root cause, repair it and rerun relevant checks repeatedly until acceptance or a genuine blocker. Do not leave a fixable half-complete implementation, hide failures, weaken tests, assume hardware connectivity or expand scope. Preserve Firmware-owned source/contracts. Record exact commits, full diff, read-back and actual build/test/QC evidence. Do not append a separate command, task title or extra words to this prompt.
~~~
