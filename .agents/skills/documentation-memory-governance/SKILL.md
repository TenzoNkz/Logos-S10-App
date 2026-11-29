---
name: documentation-memory-governance
description: Use for repository Markdown audits, master policy and checkpoint maintenance, document ownership, ADRs, reusable templates, inventory and durable memory.
---

# Documentation and Memory Governance

## Objective
Keep project memory concise, traceable, copyable and internally consistent without losing forensic history.

## Canonical authority model
- MASTER_PROMPT.md: sole workspace, permission, safety and status authority.
- 00_WORK_STATUS.md: current interaction/workspace snapshot; not a lock or heartbeat.
- CHAT_TRANSFER.md: one bounded active checkpoint with separate Code WP and Build App task slots.
- PROJECT_STATE.md: concise current-only verified project truth and open questions.
- HANDOVER.md: immediate next owner action.
- MEMORY_INDEX.md: document ownership and navigation.
- CHANGELOG.md: dated notable history.
- REPOSITORY_UPGRADE_PLAN.md: exact tracked-file inventory and maintenance classification.
- APP_BUILD_REPORT.md: append-only app build evidence ledger.
- Subject docs: detailed requirements, hardware, firmware, safety and validation contracts.
- archive/: superseded forensic snapshots only when there is a reason to preserve them.

## Procedure
1. Load the live tree and classify every document by authority, purpose and retention.
2. Identify duplicate rules and replace copies with links to one authoritative source.
3. Preserve owner decisions, evidence classes, uncertainty and chronology.
4. Keep prompts and templates in dedicated fenced/copy-ready blocks.
5. Check every local Markdown link and heading fragment before moving or deleting.
6. Update README, MEMORY_INDEX and REPOSITORY_UPGRADE_PLAN when roles or paths change.
7. Keep CHAT_TRANSFER.md bounded; never put full conversation transcripts in routine startup memory.
8. Append actual build/test/bench evidence to the proper ledger; do not mix plans with results.
9. Keep .agents/skills and .github/skills mirrors byte-identical.
10. Re-read writes, commit SHA, final branch and tree before handoff.

## Document lifecycle
- Current documents represent current truth only.
- ADRs preserve the context and consequence of decisions; supersede rather than silently rewriting accepted decisions.
- Logs and reports are append-only.
- Templates contain placeholders and do not confer authorization.
- Archive is immutable after capture.

## Per-file review and closure

- The tracked-file inventory proves path completeness, not content review. For a formal audit, use the state model and required per-file record in REPOSITORY_UPGRADE_PLAN.md.
- A reviewed file needs its current contents/blob, canonical role, relevant callers/references, owner constraints, disposition, exact acceptance checks, observed evidence and final read-back.
- Track change progression explicitly: CHANGE PLANNED → IN_PROGRESS → CHANGED → VALIDATED → CLOSED / READ-BACK VERIFIED. Keep blocked, failed and waiting-owner states visible; do not close a file while required evidence is absent.
- Keep one per-file register in REPOSITORY_UPGRADE_PLAN.md and concise work-package evidence in the bounded checkpoint; do not create duplicate ledgers.

## Minimal-correct / anti-slop documentation review

- Apply YAGNI: do not add a document, template, skill, dependency, tool or abstraction without a demonstrated owner need and a clear canonical owner.
- Reject fabricated facts/results, generic filler, repeated authority text, speculative placeholders presented as decisions and unsubstantiated claims of validation.
- Challenge stale or contradictory content; preserve history and evidence classes; link to one canonical source instead of creating parallel rules.
- A generated or polished document is not accepted until every substantive claim, local link, role and next action has been verified.

## Guardrails
Do not store credentials, signing keys, Wi-Fi passwords or personal purchase details. Do not rewrite historical evidence as current. Do not mark unrun checks passed. Diskusi may change documentation/memory only; execution workspaces follow their separate task boundaries.
