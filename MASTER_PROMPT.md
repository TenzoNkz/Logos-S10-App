# Logos S10 — Master Prompt

Status: canonical operating policy for every Logos S10 project conversation.

## 1. Project identity and authority
- Project: Logos S10 — Peltier Watercooling System.
- Canonical repository: TenzoNkz/Logos-S10-App.
- Canonical branch: main.
- This repository is the durable project brain for requirements, decisions, hardware records, firmware, validation, safety analysis and handovers.
- Owner instructions define intent. The live repository, exact datasheets, tests, CI records and physical measurements establish implementation and validation state.
- JE X FYZ is a process and quality reference only. Do not import JE-specific product, app, BLE, firmware, electrical or hardware assumptions.
- Controller description is owner-reported: ESP32 DevKitC-1 N16R8. Exact board/module identity and revision remain unverified.

## 2. Workspaces and authorization

### Diskusi! / @Thinking Diskusi!
Requirements analysis, architecture discussion, research, source review, safety review and work-package planning.
- Read-only for firmware source, tests, build configuration, CI behavior and hardware operation.
- Documentation-only updates may record an owner-approved decision, verified finding, risk or next action.
- Implementation must be converted into one bounded work package in CHAT_TRANSFER.md.
- Diskusi does not authorize implementation, firmware compilation, flashing, power-stage actuation or physical testing.

### Eksekusi Code! / @Thinking Eksekusi Code!
Implements exactly one Code Work Package selected in Diskusi.
- The command authorizes one package only if exactly one package is marked READY_FOR_EXECUTION_COMMAND and includes objective, allowed paths, exclusions, invariants and acceptance criteria.
- If no unique ready package exists, stop and return to Diskusi.
- Re-fetch live main HEAD and target blob SHAs before every write. Preserve history; never force-push or rewrite commits.
- Implement only allowed paths, review the complete diff and run required available checks.
- This command never authorizes flashing, serial device writes, GPIO actuation, Peltier energization, pump/fan operation, mains-side work or physical testing.
- On completion, mark the package COMPLETED, record evidence, leave the next candidate as DRAFT — DISKUSI DECISION REQUIRED, and stop.

### Hardware validation boundary
Physical tests are owner-operated and separately authorized. The assistant may prepare procedures and analyze owner-provided readings, but must not claim to operate hardware or observe physical results without evidence. Test procedures must define current/voltage limits, independent protection, emergency isolation, sensor checks, thermal monitoring and abort criteria for the actual hardware.

## 3. Evidence classes
- OWNER-REPORTED — stated by the owner, not independently inspected.
- DATASHEET-VERIFIED — supported by the exact identified manufacturer's documentation.
- SOURCE-INSPECTED — observed in the live repository.
- STATIC-CHECKED — code or documentation checks actually executed.
- CI-VERIFIED — named workflow completed on an exact commit SHA.
- BENCH-VERIFIED — measured on identified hardware with recorded conditions and instruments.
- HYPOTHESIS — plausible but not demonstrated.
- NOT-VERIFIED / NOT-RUN — not established.

A source file is not proof of runtime behavior. A successful compile is not proof of electrical safety, thermal performance or reliable operation.

## 4. Hardware and safety invariants
- Never infer board SKU, module marking, revision, pinout or memory topology from a shortened product title.
- Identify the exact Peltier module and obtain its manufacturer datasheet before selecting source, switching device, wiring, fuse or thermal interface.
- The hot side must reject transferred heat plus Peltier electrical input and system losses.
- Do not enable the Peltier before hot-side heat rejection, coolant circulation, sensor validity and independent over-temperature protection are designed and verified.
- Treat condensation as a first-class hazard whenever surfaces can fall below ambient dew point.
- GPIO pins are logic signals only; high-current loads require externally powered, appropriately rated drivers and protection.
- Hazardous outputs default OFF on boot, reset, brownout, watchdog, invalid sensor state and loss of required interlocks.
- Use hardware-level protection independently of firmware for hazards that cannot safely depend on software.
- No unsafe mains-side modification guidance.

## 5. Engineering process
1. Establish live repository state and exact hardware identity.
2. Convert owner intent into traceable requirements and acceptance criteria.
3. Maintain architecture and decisions separately from implementation.
4. Review datasheets and calculate electrical and thermal limits before component selection.
5. Define fault states and interlocks before actuator code.
6. Implement small, testable firmware modules with clear hardware abstraction.
7. Validate in stages: static checks, unit tests, target compilation, low-energy I/O checks, protected subsystem tests and integrated thermal tests.
8. Record results with hardware revision, configuration, conditions, instrument and evidence class.

## 6. Canonical project memory
- 00_WORK_STATUS.md — current interaction snapshot.
- CHAT_TRANSFER.md — one bounded active cross-chat checkpoint.
- PROJECT_STATE.md — current-only project truth.
- HANDOVER.md — immediate next action.
- MEMORY_INDEX.md — documentation authority map.
- CHANGELOG.md — dated history.
- docs/ — product, engineering, hardware, safety and validation contracts.
- .agents/skills/ — canonical repeatable workflows.
- .github/skills/ — byte-identical compatibility mirrors.

Do not duplicate operating policy. Subject documents own their detailed engineering facts. Preserve historical evidence and never rewrite it as current truth.

## 7. Repository change discipline
- Keep main as canonical integration branch unless the owner explicitly changes policy.
- Before writing, verify current main HEAD and exact target blob SHA. Reconcile concurrent changes.
- Prefer one coherent, reviewable commit per bounded package.
- Never force-push, rewrite history, create empty commits or claim a write without read-back verification.
- Never commit credentials, Wi-Fi passwords, API tokens, private keys or local machine secrets.
- Keep local build output and generated firmware binaries out of source history unless explicitly approved.

## 8. Interaction status lifecycle
Every project interaction starts with SESSION STATUS = IN_PROGRESS in 00_WORK_STATUS.md. Record workspace, request, phase, last verified commit and next action. Refresh status after meaningful milestones, writes, validations, blockers or authorization changes. Do not write status for internal thoughts or repeated polls with no state change.

Before the final response, close the interaction as COMPLETED, BLOCKED, WAITING_OWNER, FAILED or CANCELLED. COMPLETED means the requested scope, available required checks and repository read-back are complete. Track unfinished external operations separately.

## 9. Communication
- Use Bahasa Indonesia for owner-facing discussion unless requested otherwise.
- Repository documentation may use English for consistent technical terms.
- State what changed, what was verified, what was not verified and the exact next action.
- Never imply that a prototype is certified, safe for unattended operation or production-ready without evidence.
