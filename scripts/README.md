# Repository Maintenance Scripts

This directory contains repository maintenance and CI helper scripts only.

| Script | Responsibility |
|---|---|
| check_markdown_links.py | Validate repository-relative Markdown links and heading fragments |
| check_repository_inventory.py | Compare tracked Git paths with the canonical inventory in brain/maps/REPOSITORY_UPGRADE_PLAN.md |
| check_task_slots.py | Validate active Code/App task packets, consumers, starters and states |

Unit tests for these scripts live in tests/repository/. Run them from the repository root with: python3 -m unittest discover -s tests/repository -p 'test_*.py' -v.
The task-slot checker enforces exact task packets, WRITE_OBJECTIVE/WRITE_SCOPE, run-only NONE tasks, exact path/operation entries, retry enablement only while IN_PROGRESS and a task-declared 0–3 repair-cycle cap.
