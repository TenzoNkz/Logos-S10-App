# Logos S10 — Repository Guide

This guide explains where information belongs, how the three chats share memory and how to copy reusable templates. MASTER_PROMPT.md remains the sole permission authority.

## 1. Quick navigation

| Need | Open |
|---|---|
| What is happening now? | 00_WORK_STATUS.md and PROJECT_STATE.md |
| Continue a chat in the correct role | CHAT_TRANSFER_PROMPTS.md |
| What task may execute next? | Active checkpoint in CHAT_TRANSFER.md |
| Who may change source code? | MASTER_PROMPT.md |
| Where should a decision be recorded? | docs/decisions/ |
| Where should research be saved? | docs/research/ |
| Where do hardware parts and pin assignments live? | hardware/ |
| Where is firmware behavior documented? | firmware/ |
| Where are reusable templates? | docs/templates/ |
| What files are tracked and why? | REPOSITORY_UPGRADE_PLAN.md |
| What is the next owner action? | HANDOVER.md |

## 2. Three-chat operating sequence

1. Use Diskusi for problem definition, research, architecture, hardware analysis, safety and owner decisions.
2. Diskusi records a complete Code Work Package or Build App task in the active checkpoint.
3. Open the matching dedicated execution conversation and send only its short command.
4. Eksekusi Code changes application and/or firmware source within the one approved package.
5. Build App builds/QCs/packages/releases only the companion application and only under its own approved task.
6. The execution chat records evidence, closes its task and stops. Diskusi chooses the next task.

The chats do not share private transcripts. They share only the latest canonical GitHub files. Always read the live repository; copied prompts and past chat summaries can be stale.

## 3. Copy-ready documents

Open the linked template, copy its full Markdown content and replace every bracketed placeholder. Do not leave unresolved placeholders in an approved decision or work package.

| Template | Use |
|---|---|
| [Code Work Package](docs/templates/CODE_WORK_PACKAGE_TEMPLATE.md) | Bound one source implementation task |
| [Build App Task](docs/templates/BUILD_APP_TASK_TEMPLATE.md) | Bound one application build/QC/release task |
| [Architecture Decision Record](docs/templates/ADR_TEMPLATE.md) | Record a design decision and its rationale |
| [Hardware Component Record](docs/templates/HARDWARE_COMPONENT_TEMPLATE.md) | Record exact component identity and datasheet evidence |
| [Research Note](docs/templates/RESEARCH_NOTE_TEMPLATE.md) | Record source-backed technical research |
| [Test Record](docs/templates/TEST_RECORD_TEMPLATE.md) | Record a reproducible validation or bench test |

For transfer prompts, use the separate fenced text payloads in CHAT_TRANSFER_PROMPTS.md. Copy one whole payload into its own dedicated chat.

## 4. Document ownership

- MASTER_PROMPT.md owns permissions and operating rules.
- CHAT_TRANSFER.md owns only the bounded active task/checkpoint.
- PROJECT_STATE.md owns current project facts and unresolved questions.
- HANDOVER.md owns the immediate next owner action.
- Subject documents own detailed requirements, design contracts, hardware facts and validation records.
- CHANGELOG.md records notable chronology.
- APP_BUILD_REPORT.md is append-only evidence for actual app builds; it is not a plan.
- REPOSITORY_UPGRADE_PLAN.md inventories every tracked file and its purpose.

If information changes, update its canonical owner and any affected summary/index. Do not create competing sources of truth.

## 5. Evidence language

Use OWNER-REPORTED for the owner's statement, DATASHEET-VERIFIED for exact manufacturer data, SOURCE-INSPECTED for live source review, STATIC-CHECKED for executed static checks, BUILD-VERIFIED for an exact build, CI-VERIFIED for a named workflow, and BENCH-VERIFIED for recorded physical measurements.

A proposal is not an approval. A build is not a flash. A source-level test is not a hardware test. A successful compile does not prove electrical or thermal safety.

## 6. Adding or changing repository files

1. Identify the canonical document owner before creating a new file.
2. Prefer updating the existing document over creating a duplicate.
3. When adding a tracked file, add its path and purpose to REPOSITORY_UPGRADE_PLAN.md.
4. Add a relative link from the relevant index or README.
5. Run the documentation workflow and the complete relevant tests.
6. Keep .agents/skills and .github/skills copies byte-identical.
7. Re-read every changed file, inspect the final diff and verify the exact main commit/tree.

The repository inventory checker intentionally fails if a tracked file is missing from the inventory or an inventory path is stale.

## 7. Naming and formatting

- Use uppercase underscore names for root operational records where they are established.
- Use descriptive uppercase file names for engineering contracts and templates.
- Use ADR-NNNN-title.md for numbered architecture decisions.
- Use stable requirement IDs such as SYS-001 and risk IDs such as RISK-001.
- Use SI units, state measurement conditions and distinguish nominal, continuous, peak and derated ratings.
- Put reusable copy content inside fenced Markdown text blocks or dedicated template files.
- Keep current-state documents concise; append evidence to the correct ledger instead of rewriting history.
