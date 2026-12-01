# Repository Load Manifest — LOGOS S10

This file is the stable recursive loading map for the live repository. A folder scope is not an edit permission.

## Mandatory load

Fetch live main and the full recursive Git tree; require `truncated=false`. Read `brain/policy/MASTER_POLICY.md`, `brain/operations/00_WORK_STATUS.md`, `brain/operations/CHAT_TRANSFER.md`, `brain/operations/CHAT_TRANSFER_PROMPTS.md`, `brain/memory/MEMORY_INDEX.md`, `brain/memory/PROJECT_STATE.md`, `brain/memory/HANDOVER.md`, `brain/integration/PARENT_BRAIN.md` and this manifest.

## Diskusi!

Load `docs/**` and `hardware/**` recursively, along with relevant `brain/**`, `firmware/**`, `scripts/**`, `tests/repository/**`, skills and workflows. Diskusi may maintain ordinary files but may not alter App implementation source, App-owned verification tests or Firmware source.

## Eksekusi Code Full!

Load `app/**` for the complete Flutter project, App implementation and App-owned tests. Load `firmware/**`, `hardware/**`, related requirements/safety/design in `docs/**`, repository config, `.github/workflows/code-full-bootstrap.yml`, `.github/workflows/app-code-validation.yml`, tests and applicable skills. Read only `CODE_WORK_PACKAGE` for authorization. Current package: `LOGOS-FLUTTER-REBUILD-001` (READY_FOR_EXECUTION_COMMAND). Do not install Flutter or run Flutter commands in Work; bootstrap and source checks run on GitHub-hosted Actions.

## Eksekusi Build App!

Load `app/**`, including Pub files, `lib/`, `test/`, analyzer configuration and the complete Android runner/Gradle wrapper. Read only `BUILD_APP_TASK` for authorization, plus `.github/workflows/app-validation.yml`, `.github/workflows/app-code-validation.yml`, `docs/product/APP_SPECIFICATION.md`, `docs/validation/APP_BUILD_PROCEDURE.md` and `evidence/app/APP_BUILD_REPORT.md`. Dispatch the guarded Build App issue with the exact READY source SHA; repair only paths allowed by that task. All Flutter/Android commands run on the GitHub-hosted runner.

## Folder ownership

- `brain/**` — local policy, operations, memory, Parent integration and maps.
- `docs/**` — product, requirements, architecture, design, interfaces, safety, validation, decisions, research, records, glossary and templates.
- `app/**` — one complete standalone Flutter Android project; Flutter unit/widget tests stay in `app/test/`.
- `firmware/**` — one Arduino sketch and owner handoff; source directory and `.ino` basename match.
- `hardware/**` — components, pinout and power records.
- `scripts/**` — repository maintainer tools only.
- `tests/**` — repository, Firmware-host and integration tests; never a second Flutter test root.
- `evidence/**` — completed source-linked App, Firmware, hardware and repository evidence.
- `archive/**` — historical records; read-only.
- `.agents/skills/**` is canonical; `.github/skills/**` must remain byte-identical mirrors.

Before every write, re-fetch main and target blob SHA. After writing, inspect full diff, complete recursive tree, links and exact read-back.