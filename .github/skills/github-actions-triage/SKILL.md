---
name: github-actions-triage
description: Use for Logos S10 GitHub Actions workflow review, documentation CI diagnosis, runner/job/step/log inspection and exact-SHA validation evidence.
---

# GitHub Actions Triage

## Objective
Establish the actual workflow state and diagnose failures without duplicate or unauthorized side effects.

## Procedure
1. Identify the exact workflow file and trigger path.
2. Inspect workflow permissions, pinned actions, concurrency, timeouts, conditions and artifact behavior.
3. Identify the exact run ID, event, branch and head SHA.
4. Inspect every job, step, log and terminal conclusion.
5. Distinguish queued, in progress, cancelled, failed, skipped and successful.
6. Read failure logs before proposing retry or repair.
7. Compare the failed run SHA with current main and the task's source SHA.
8. Re-run only when authorized and after determining why a rerun is appropriate.
9. Record exact run/job IDs, SHA, root cause, repair, final state and unrun checks.

## Security and reliability review
- Use least-privilege GITHUB_TOKEN permissions.
- Pin third-party actions to reviewed immutable SHAs where practicable.
- Do not print secrets or pass them to untrusted actions.
- Avoid recursive workflow triggers and duplicate concurrent releases.
- Keep documentation validation separate from app build/release and firmware compile workflows.
- Artifact publishing and release require explicit task authorization.

## Guardrails
A workflow definition is not evidence it ran. A green run proves only its executed steps. Never invent run state, job result or artifact provenance.
