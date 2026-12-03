# Repository Checker Tests

This folder contains unit tests for scripts/ only. These tests validate Markdown-link parsing, tracked-file inventory comparison and task-slot/starter consistency.

Flutter unit/widget tests belong in the standalone Flutter project at app/test/. Firmware-host and system integration tests use their own folders when real test targets exist. A test file is not evidence that a test has run.
Build App workflow contracts assert least-privilege contents:read, exact owner/task/source guards, WRITE_OBJECTIVE/WRITE_SCOPE, per-commit repair marker + exact diff verification, cycle cap and Debug APK artifact round-trip.
