---
name: repository-forensics
description: Use for repository startup, live source-of-truth recovery, recursive-tree inspection, history/diff review and documentation consistency audits.
---
# Repository Forensics

## Objective
Establish an evidence-backed understanding of the live repository before changes.

## Procedure
1. Confirm canonical repository, branch, scope and current HEAD.
2. Fetch the complete recursive tree and note whether it is truncated.
3. Read MASTER_PROMPT.md, the bounded checkpoint, MEMORY_INDEX.md, PROJECT_STATE.md and HANDOVER.md.
4. Inspect live files and relevant history rather than trusting copied excerpts.
5. Build a compact claim/evidence/uncertainty map.
6. Trace references, callers, configuration, workflows and tests affected by a change.
7. Re-fetch target blob SHA and branch HEAD before writing. Verify commit, file contents and final tree afterward.

## Guardrails
Live main and exact manufacturer documentation outrank stale notes for implementation facts. Owner decisions remain authoritative for intent. Never infer that a test passed because it exists. Never invent paths, SHAs, markings or tool results. Do not remove historical evidence merely to reduce repository size.
