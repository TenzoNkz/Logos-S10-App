---
name: documentation-memory-governance
description: Use for Markdown authority, documentation audits, project memory, ADRs, handovers, link checks and checkpoint hygiene.
---
# Documentation and Memory Governance

## Objective
Keep project memory concise, traceable and internally consistent.

## Authority model
- MASTER_PROMPT.md is the sole operating policy.
- 00_WORK_STATUS.md is the current interaction snapshot.
- CHAT_TRANSFER.md is one bounded active checkpoint, not a transcript.
- PROJECT_STATE.md is current-only truth.
- HANDOVER.md is the immediate next action.
- MEMORY_INDEX.md maps document authority.
- ADR files preserve design rationale.
- CHANGELOG.md records dated history.
- Subject documents own requirements, hardware, safety, firmware and validation contracts.

## Procedure
Classify documents by role, remove duplicated rules by linking to canonical sources, preserve evidence and uncertainty, check links before moving files, update MEMORY_INDEX.md when roles change, keep checkpoints bounded, and verify writes before handoff.

## Guardrails
Do not store credentials or private data. Do not rewrite historical evidence as current truth. Do not label unrun checks as passed. Keep canonical and compatibility skill copies byte-identical.
