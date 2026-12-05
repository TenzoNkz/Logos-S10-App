"""Unit tests for checkpoint/task-slot/prompt synchronization."""

import unittest

from check_task_slots import validate_task_slots


DEFAULT_BUILD_PACKET = """- Objective: Build one Android debug APK from the exact verified Flutter source SHA.
- Build authorization mode: STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN.
- Source closeout type: PARENT_AUTHORIZED_SOURCE_CLOSEOUT.
- Owner authorization reference: Owner instruction explicitly authorizes LOGOS-APP-DEBUG-BUILD-003 at exact source SHA 1111111111111111111111111111111111111111.
- Parent package ID: BRAIN-LOGOS-GITHUB-ACTIONS-PARITY-001.
- Parent package status: COMPLETED
- Parent package READY evidence at authorization: Owner-approved Parent package was READY_FOR_PARENT_EKSEKUSI before completion.
- Parent allowlisted App path(s) and operation(s): app/lib/** MODIFY; app/test/** MODIFY; actual changed path app/lib/screens/control_screen.dart MODIFY.
- Code Full task ID: NOT APPLICABLE.
- Code Full closeout status: NOT APPLICABLE.
- Code Full implementation SHA: NOT APPLICABLE.
- Code Full recursive source tree SHA: NOT APPLICABLE.
- Exact source SHA: 1111111111111111111111111111111111111111
- Exact recursive source tree SHA: 2222222222222222222222222222222222222222
- Source Validation run/job/result: 12345678901 / 12345678902 / SUCCESS.
- Source Validation exact SHA: 1111111111111111111111111111111111111111
- Source closeout evidence: Parent-authorized source closeout and Source Validation SUCCESS on exact source SHA above.
- Trigger: Owner-authored issue or controlled workflow_dispatch with exact source SHA.
- Exact build scope: Locked Pub, formatter check, analyzer, Flutter tests, debug APK, checksum and artifact round-trip.
- Acceptance: Exact-SHA workflow SUCCESS and byte-identical artifact verification.
- Task-scoped repair boundary: Repairs are limited to exact task WRITE_OBJECTIVE and WRITE_SCOPE.
- WRITE_OBJECTIVE: Fix a demonstrated build-blocking App defect only.
- WRITE_SCOPE: MODIFY app/lib/screens/control_screen.dart; MODIFY app/test/widget_test.dart; MODIFY app/android/app/build.gradle.
- REPAIR_BASE_SHA: 1111111111111111111111111111111111111111
- MAX_REPAIR_CYCLES: 3
- REPAIR_RETRY_ENABLED: NO
- REPAIR_COMMIT_MARKER: LOGOS-APP-DEBUG-BUILD-003-REPAIR
- Failing step record: NONE
- Exclusions: No dependencies/lockfiles, Firmware, flashing, device access, signing or release.
- Stop conditions: Source SHA mismatch, failed checks, file defects or artifact mismatch.
"""


def make_checkpoint(
    code_state="NONE",
    code_heading="### CODE_WORK_PACKAGE — NONE",
    code_packet_status="NONE",
    code_packet_body="",
    build_state="READY_FOR_BUILD_COMMAND",
    build_heading="### BUILD_APP_TASK — LOGOS-APP-DEBUG-BUILD-003 — TEST APP",
    build_packet_status="READY_FOR_BUILD_COMMAND",
    build_packet_body=DEFAULT_BUILD_PACKET,
    aliases=True,
):
    alias_row = (
        "| APP_EXECUTION_TASK | RETIRED / SUPERSEDED — old alias. | NONE |\n"
        if aliases
        else ""
    )
    return f"""# Checkpoint
<!-- ACTIVE_CHECKPOINT_START -->
{code_heading}
- Status: {code_packet_status} — code packet state.
{code_packet_body}

{build_heading}
- Status: {build_packet_status} — build packet state.
{build_packet_body}

| Slot | Current state | Exact consumer |
|---|---|---|
| CODE_WORK_PACKAGE | {code_state} — Code state. | Eksekusi Code Full! |
| BUILD_APP_TASK | {build_state} — LOGOS-APP-DEBUG-BUILD-003 is the App task. | Eksekusi Build App! |
{alias_row}<!-- ACTIVE_CHECKPOINT_END -->
"""


def make_prompts(
    diskusi_command="Diskusi!",
    code_command="Eksekusi Code Full!",
    build_command="Eksekusi Build App!",
    code_slot="CODE_WORK_PACKAGE",
    build_slot="BUILD_APP_TASK",
):
    return f"""# Starters
## 1. Diskusi!
~~~text
{diskusi_command}
# Diskusi loader
~~~
## 2. Eksekusi Code Full!
~~~text
{code_command}
Read:\n- brain/operations/CHAT_TRANSFER.md — complete active {code_slot}\n- Follow the loaded Code Full task acceptance/evidence fields.
~~~
## 3. Eksekusi Build App!
~~~text
{build_command}
Read:\n- brain/operations/CHAT_TRANSFER.md — complete active {build_slot}\n- Follow task WRITE_OBJECTIVE/WRITE_SCOPE and the canonical build procedure.
~~~
"""


class TaskSlotCheckerTests(unittest.TestCase):
    def test_current_none_and_ready_slots_pass(self):
        errors = validate_task_slots(
            make_checkpoint(),
            make_prompts(),
            "Eksekusi Code Full! Eksekusi Build App!",
            "Eksekusi Code Full! Eksekusi Build App!",
        )
        self.assertEqual(errors, [])

    def test_missing_active_checkpoint_markers_fail(self):
        errors = validate_task_slots("no markers", make_prompts())
        self.assertTrue(any("ACTIVE_CHECKPOINT_START" in error for error in errors))

    def test_packet_status_mismatch_fails(self):
        checkpoint = make_checkpoint(build_state="DRAFT")
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertTrue(any("does not match active slot row" in error for error in errors))

    def test_missing_packet_heading_fails(self):
        checkpoint = make_checkpoint(code_heading="## wrong code heading")
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertTrue(any("CODE_WORK_PACKAGE: expected exactly one active task-packet heading" in error for error in errors))

    def test_wrong_build_starter_slot_fails(self):
        prompts = make_prompts(build_slot="APP_EXECUTION_TASK")
        errors = validate_task_slots(make_checkpoint(), prompts)
        self.assertTrue(any("complete active BUILD_APP_TASK" in error for error in errors))

    def test_wrong_build_command_fails(self):
        prompts = make_prompts(build_command="Eksekusi App!")
        errors = validate_task_slots(make_checkpoint(), prompts)
        self.assertTrue(any("first non-empty line" in error for error in errors))

    def test_prefixed_diskusi_starter_fails(self):
        prompts = make_prompts(diskusi_command="@Thinking Diskusi!")
        errors = validate_task_slots(make_checkpoint(), prompts)
        self.assertTrue(any("Starter 'Diskusi!'" in error and "first non-empty line" in error for error in errors))

    def test_prefixed_code_starter_fails(self):
        prompts = make_prompts(code_command="@Thinking Eksekusi Code Full!")
        errors = validate_task_slots(make_checkpoint(), prompts)
        self.assertTrue(any("Starter 'Eksekusi Code Full!'" in error and "first non-empty line" in error for error in errors))

    def test_prefixed_build_starter_fails(self):
        prompts = make_prompts(build_command="@Thinking Eksekusi Build App!")
        errors = validate_task_slots(make_checkpoint(), prompts)
        self.assertTrue(any("Starter 'Eksekusi Build App!'" in error and "first non-empty line" in error for error in errors))

    def test_prefixed_active_checkpoint_fails(self):
        checkpoint = make_checkpoint().replace("CODE_WORK_PACKAGE", "@Thinking CODE_WORK_PACKAGE", 1)
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertTrue(any("Active checkpoint must not contain @Thinking" in error for error in errors))

    def test_task_id_mismatch_fails(self):
        checkpoint = make_checkpoint(
            build_heading="### BUILD_APP_TASK — LOGOS-OTHER-999 — TEST APP"
        )
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertTrue(any("task ID mismatch" in error for error in errors))

    def test_active_legacy_alias_fails(self):
        checkpoint = make_checkpoint(aliases=False).replace(
            "| CODE_WORK_PACKAGE | NONE — Code state. |",
            "| CODE_WORK_PACKAGE | NONE — Code state. |\n| APP_EXECUTION_TASK | READY_FOR_EXECUTION — stale | NONE |",
        )
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertTrue(any("APP_EXECUTION_TASK" in error and "retired alias" in error for error in errors))

    def test_ready_build_packet_requires_exact_source_sha(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "- Exact source SHA: 1111111111111111111111111111111111111111",
            "- Exact source SHA: TBD",
        )
        errors = validate_task_slots(
            make_checkpoint(build_packet_body=packet),
            make_prompts(),
        )
        self.assertTrue(any("exact source SHA field must contain a 40-character" in error for error in errors))

    def test_ready_build_packet_requires_stop_conditions(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "- Stop conditions: Source SHA mismatch, failed checks, file defects or artifact mismatch.\n",
            "",
        )
        errors = validate_task_slots(
            make_checkpoint(build_packet_body=packet),
            make_prompts(),
        )
        self.assertTrue(any("missing stop conditions" in error for error in errors))

    def test_ready_code_packet_requires_stop_conditions(self):
        code_body = """## Objective

Implement one explicitly approved App/Firmware source requirement.

- Base SHA: 3333333333333333333333333333333333333333

## Allowed paths
- app/lib/example.dart

## Explicit exclusions
- All unlisted paths.

## Invariants
- Preserve existing behavior and safety controls.

## Dependencies and preconditions
- Owner decision and required technical inputs are verified.

## Implementation outline
1. Implement the approved behavior.

## Acceptance criteria
- Required behavior and tests pass.

## Required evidence
- Exact source SHA, tree, tests and full diff.

"""
        errors = validate_task_slots(
            make_checkpoint(
                code_state="READY_FOR_EXECUTION_COMMAND — LOGOS-TEST-001",
                code_heading="### CODE_WORK_PACKAGE — LOGOS-TEST-001 — TEST CODE",
                code_packet_status="READY_FOR_EXECUTION_COMMAND",
                code_packet_body=code_body,
            ),
            make_prompts(),
        )
        self.assertTrue(any("missing stop conditions" in error for error in errors))

    def test_parent_authorized_standalone_packet_does_not_require_code_full_sha(self):
        errors = validate_task_slots(make_checkpoint(), make_prompts(), "Eksekusi Code Full! Eksekusi Build App!", "Eksekusi Code Full! Eksekusi Build App!")
        self.assertEqual(errors, [])

    def test_parent_authorized_packet_requires_owner_authorization(self):
        packet = DEFAULT_BUILD_PACKET.replace("- Owner authorization reference: Owner instruction explicitly authorizes LOGOS-APP-DEBUG-BUILD-003 at exact source SHA 1111111111111111111111111111111111111111.\n", "")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("separate owner authorization reference" in error for error in errors))

    def test_parent_authorized_packet_owner_reference_must_bind_task_id_and_source_sha(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "- Owner authorization reference: Owner instruction explicitly authorizes LOGOS-APP-DEBUG-BUILD-003 at exact source SHA 1111111111111111111111111111111111111111.",
            "- Owner authorization reference: Owner instruction authorizes LOGOS-APP-OTHER-BUILD-999 at exact source SHA 1111111111111111111111111111111111111111.",
        )
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("owner authorization reference must name the exact active task ID and exact source SHA" in error for error in errors))

    def test_parent_authorized_packet_requires_parent_ready_evidence(self):
        packet = DEFAULT_BUILD_PACKET.replace("- Parent package READY evidence at authorization: Owner-approved Parent package was READY_FOR_PARENT_EKSEKUSI before completion.\n", "")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("was READY when owner-authorized" in error for error in errors))

    def test_parent_authorized_packet_requires_explicit_app_allowlist(self):
        packet = DEFAULT_BUILD_PACKET.replace("- Parent allowlisted App path(s) and operation(s): app/lib/** MODIFY; app/test/** MODIFY; actual changed path app/lib/screens/control_screen.dart MODIFY.\n", "- Parent allowlisted App path(s) and operation(s): NOT APPLICABLE.\n")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("explicit App paths and ADD/MODIFY operations" in error for error in errors))

    def test_parent_authorized_packet_source_validation_sha_must_match(self):
        packet = DEFAULT_BUILD_PACKET.replace("- Source Validation exact SHA: 1111111111111111111111111111111111111111", "- Source Validation exact SHA: 3333333333333333333333333333333333333333")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("Source Validation exact SHA must equal" in error for error in errors))

    def test_parent_authorized_packet_must_mark_code_full_fields_not_applicable(self):
        packet = DEFAULT_BUILD_PACKET.replace("- Code Full implementation SHA: NOT APPLICABLE.", "- Code Full implementation SHA: 4444444444444444444444444444444444444444.")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("mark every Code Full provenance field NOT APPLICABLE" in error for error in errors))

    def test_authorization_mode_and_closeout_type_must_match(self):
        packet = DEFAULT_BUILD_PACKET.replace("- Source closeout type: PARENT_AUTHORIZED_SOURCE_CLOSEOUT.", "- Source closeout type: CODE_FULL_COMPLETED.")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("standalone Parent rerun requires source closeout type" in error for error in errors))

    def test_build_app_starter_is_pointer_only(self):
        prompts = make_prompts()
        errors = validate_task_slots(make_checkpoint(), prompts)
        self.assertEqual(errors, [])
        self.assertNotIn("REPAIR_ALLOWLIST", prompts)
        self.assertIn("WRITE_OBJECTIVE/WRITE_SCOPE", prompts)

    def test_dependent_code_full_mode_remains_valid_and_sequential(self):
        packet = DEFAULT_BUILD_PACKET
        replacements = (
            ("- Build authorization mode: STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN.", "- Build authorization mode: `DEPENDENT_CODE_FULL_BUILD`."),
            ("- Source closeout type: PARENT_AUTHORIZED_SOURCE_CLOSEOUT.", "- Source closeout type: `CODE_FULL_COMPLETED`."),
            ("- Parent package ID: BRAIN-LOGOS-GITHUB-ACTIONS-PARITY-001.", "- Parent package ID: NOT APPLICABLE."),
            ("- Parent package status: COMPLETED", "- Parent package status: NOT APPLICABLE"),
            ("- Parent package READY evidence at authorization: Owner-approved Parent package was READY_FOR_PARENT_EKSEKUSI before completion.", "- Parent package READY evidence at authorization: NOT APPLICABLE"),
            ("- Parent allowlisted App path(s) and operation(s): app/lib/** MODIFY; app/test/** MODIFY; actual changed path app/lib/screens/control_screen.dart MODIFY.", "- Parent allowlisted App path(s) and operation(s): NOT APPLICABLE"),
            ("- Code Full task ID: NOT APPLICABLE.", "- Code Full task ID: LOGOS-CODE-APP-NEW-001."),
            ("- Code Full closeout status: NOT APPLICABLE.", "- Code Full closeout status: COMPLETED"),
            ("- Code Full implementation SHA: NOT APPLICABLE.", "- Code Full implementation SHA: `1111111111111111111111111111111111111111`"),
            ("- Code Full recursive source tree SHA: NOT APPLICABLE.", "- Code Full recursive source tree SHA: `2222222222222222222222222222222222222222`"),
        )
        for old, new in replacements:
            packet = packet.replace(old, new)
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertEqual(errors, [])

    def test_parent_authorized_inline_code_values_are_parsed_exactly(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "- Build authorization mode: STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN.",
            "- Build authorization mode: `STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN`.",
        ).replace(
            "- Source closeout type: PARENT_AUTHORIZED_SOURCE_CLOSEOUT.",
            "- Source closeout type: `PARENT_AUTHORIZED_SOURCE_CLOSEOUT` — standalone rerun.",
        ).replace(
            "- Exact source SHA: 1111111111111111111111111111111111111111",
            "- Exact source SHA: `1111111111111111111111111111111111111111` — immutable source.",
        ).replace(
            "- Parent package status: COMPLETED",
            "- Parent package status: `COMPLETED` — closed Parent package.",
        )
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertEqual(errors, [])

    def test_master_or_readme_role_mismatch_fails(self):
        errors = validate_task_slots(make_checkpoint(), make_prompts(), "Eksekusi Code Full!", "Eksekusi Build App!")
        self.assertTrue(any("brain/policy/MASTER_POLICY.md" in error for error in errors))


    def test_build_task_requires_exact_write_scope(self):
        packet = DEFAULT_BUILD_PACKET.replace("- WRITE_SCOPE:", "- RETIRED_WRITE_SCOPE:")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("missing WRITE_SCOPE" in error for error in errors))

    def test_build_task_rejects_firmware_repair_path(self):
        packet = DEFAULT_BUILD_PACKET.replace("MODIFY app/lib/screens/control_screen.dart", "MODIFY firmware/main.ino")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("prohibited high-impact or dependency path" in error for error in errors))

    def test_build_task_exact_path_is_not_limited_to_fixed_folders(self):
        packet = DEFAULT_BUILD_PACKET.replace("MODIFY app/lib/screens/control_screen.dart", "MODIFY docs/validation/APP_BUILD_PROCEDURE.md")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertEqual(errors, [])

    def test_build_task_rejects_build_workflow_self_write(self):
        for workflow_path in (
            ".github/workflows/app-validation.yml",
            ".github/workflows/app-code-validation.yml",
        ):
            packet = DEFAULT_BUILD_PACKET.replace(
                "MODIFY app/lib/screens/control_screen.dart",
                f"MODIFY {workflow_path}",
            )
            errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
            self.assertTrue(any("prohibited high-impact or dependency path" in error for error in errors), workflow_path)

    def test_completed_historical_packet_keeps_its_recorded_marker(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "LOGOS-APP-DEBUG-BUILD-003-REPAIR",
            "LOGOS-BUILD-APP-REPAIR-003",
        )
        checkpoint = make_checkpoint(
            build_state="COMPLETED",
            build_packet_status="COMPLETED",
            build_packet_body=packet,
        )
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertFalse(any("must contain the exact active task ID" in error for error in errors))
    def test_repair_marker_must_contain_the_active_task_id(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "LOGOS-APP-DEBUG-BUILD-003-REPAIR",
            "LOGOS-APP-DEBUG-BUILD-999-REPAIR",
        )
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("must contain the exact active task ID" in error for error in errors))
    def test_build_task_rejects_lockfile_repair(self):
        packet = DEFAULT_BUILD_PACKET.replace("MODIFY app/lib/screens/control_screen.dart", "MODIFY app/pubspec.lock")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("prohibited high-impact or dependency path" in error for error in errors))

    def test_build_task_repair_cycle_cap_is_at_most_three(self):
        packet = DEFAULT_BUILD_PACKET.replace("- MAX_REPAIR_CYCLES: 3", "- MAX_REPAIR_CYCLES: 4")
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("MAX_REPAIR_CYCLES must be between 1 and 3" in error for error in errors))

    def test_repair_retry_requires_in_progress_and_failing_step_evidence(self):
        packet = DEFAULT_BUILD_PACKET.replace("- REPAIR_RETRY_ENABLED: NO", "- REPAIR_RETRY_ENABLED: YES")
        errors = validate_task_slots(
            make_checkpoint(build_state="IN_PROGRESS — LOGOS-APP-DEBUG-BUILD-003",
                            build_packet_status="IN_PROGRESS",
                            build_packet_body=packet),
            make_prompts(),
        )
        self.assertTrue(any("retries require IN_PROGRESS and an actual Failing step record" in error for error in errors))

    def test_run_only_none_scope_requires_zero_repair_cycles(self):
        packet = DEFAULT_BUILD_PACKET.replace(
            "- WRITE_OBJECTIVE: Fix a demonstrated build-blocking App defect only.",
            "- WRITE_OBJECTIVE: NONE.",
        ).replace(
            "- WRITE_SCOPE: MODIFY app/lib/screens/control_screen.dart; MODIFY app/test/widget_test.dart; MODIFY app/android/app/build.gradle.",
            "- WRITE_SCOPE: NONE",
        ).replace("- MAX_REPAIR_CYCLES: 3", "- MAX_REPAIR_CYCLES: 0").replace(
            "- REPAIR_COMMIT_MARKER: LOGOS-APP-DEBUG-BUILD-003-REPAIR", "- REPAIR_COMMIT_MARKER: NONE"
        )
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertEqual(errors, [])

    def test_retry_requires_failing_step_record(self):
        packet = DEFAULT_BUILD_PACKET.replace("- REPAIR_RETRY_ENABLED: NO", "- REPAIR_RETRY_ENABLED: YES").replace(
            "- Failing step record: NONE", "- Failing step record: run 12345678901 / job 12345678902 / analyze step failed"
        )
        errors = validate_task_slots(make_checkpoint(build_packet_body=packet), make_prompts())
        self.assertTrue(any("retries require IN_PROGRESS" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
