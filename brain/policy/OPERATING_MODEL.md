# LOGOS S10 Child Operating Model

LOGOS uses three separate conversations with the Parent-approved role boundaries.

| Role | Repository permission | Required sequence |
|---|---|---|
| Diskusi! | Read/write all paths except `app/**` and `firmware/**` | Research, decide and prepare CODE_WORK_PACKAGE |
| Eksekusi Code Full! | Full repository read/write for the approved task | Implement, test and close at exact SHA; then issue BUILD_APP_TASK |
| Eksekusi Build App! | Repository read-only; commands/build/QC only | Execute formatter/checks/tests/build and artifact verification |

Build App MUST NOT create, edit, delete, move, format-in-place or commit any repository file. Any defect that needs a file change returns to Code Full; rerun only after a new verified source SHA. No repair allowlist applies.

Task sequence: Diskusi → CODE_WORK_PACKAGE → Code Full exact-SHA closeout → BUILD_APP_TASK → Build App read-only QC. Preserve local product and safety controls.
