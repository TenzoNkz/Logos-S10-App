---
name: repository-forensics
description: Use for repository startup, live source-of-truth recovery, recursive-tree inspection, commit/diff analysis, file inventory reconciliation and handover verification.
---

# Repository Forensics

## Objective
Establish an evidence-backed understanding of the live repository before making or recommending changes.

## Mandatory boot
1. Confirm repository identity, owner, branch and request scope.
2. Fetch live branch metadata, HEAD commit and complete recursive tree; record whether the tree is truncated.
3. Read 00_WORK_STATUS.md, MASTER_PROMPT.md, the bounded active checkpoint in CHAT_TRANSFER.md, MEMORY_INDEX.md, PROJECT_STATE.md and HANDOVER.md.
4. Inspect the actual current files. A copied prompt, chat summary or prior SHA is not current repository evidence.
5. Load the smallest relevant canonical skill and subject documents.

## Investigation method
- Build a claim/evidence/uncertainty table.
- Distinguish owner statements, datasheet facts, source observations, CI evidence and bench measurements.
- Trace all dependent files, references, callers, tests, build configuration and workflows before editing.
- Compare parent commits when change history or regression cause matters.
- For repository cleanup, enumerate every tracked file, classify its authority/retention, inspect links and reconcile the inventory with the live tree.

## Safe change procedure
1. Re-fetch main HEAD and every target blob SHA immediately before writing.
2. Reconcile concurrent changes; serialize writes to shared main.
3. Keep the change bounded and preserve history.
4. Inspect the complete diff and run the required checks.
5. Read back each changed file, final commit metadata, main HEAD and recursive tree.
6. Update checkpoint, status and canonical memory with exact evidence.

## Required output
- Canonical repository, branch and exact HEAD.
- Tree count and truncation state.
- Relevant file/dependency map.
- Verified findings versus assumptions.
- Regression surface and validation requirements.
- Exact final SHA and next action.

## Guardrails
- Live main and exact manufacturer documents outrank stale prose for implementation facts.
- Owner decisions remain authoritative for project intent and authorization.
- A test file is not proof of a passing test.
- Never invent paths, line numbers, SHAs, board markings or results.
- Never delete historical evidence merely to reduce repository size.
