"""Unit tests for checkpoint/task-slot/prompt synchronization."""

import unittest

from check_task_slots import validate_task_slots


def make_checkpoint(
    code_state="NONE",
    code_heading="### CODE_WORK_PACKAGE — NONE",
    code_packet_status="NONE",
    build_state="READY_FOR_BUILD_COMMAND",
    build_heading="### BUILD_APP_TASK — LOGOS-FLUTTER-001 — TEST APP",
    build_packet_status="READY_FOR_BUILD_COMMAND",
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
- Status: `{code_packet_status}` — code packet state.

{build_heading}
- Status: `{build_packet_status}` — build packet state.

| Slot | Current state | Exact consumer |
|---|---|---|
| CODE_WORK_PACKAGE | {code_state} — Code state. | Eksekusi Code Full! |
| BUILD_APP_TASK | {build_state} — LOGOS-FLUTTER-001 is the App task. | Eksekusi Build App! |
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
Read only {code_slot} for task authorization. Initial dispatch requires exactly one CODE_WORK_PACKAGE with status READY_FOR_EXECUTION_COMMAND.
~~~
## 3. Eksekusi Build App!
~~~text
{build_command}
Read only {build_slot} for App authorization. Initial dispatch requires exactly one BUILD_APP_TASK with status READY_FOR_BUILD_COMMAND.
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
        self.assertTrue(any("Read only BUILD_APP_TASK" in error for error in errors))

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
            "| BUILD_APP_TASK | READY_FOR_BUILD_COMMAND — LOGOS-FLUTTER-001 is the App task. |",
            "| BUILD_APP_TASK | READY_FOR_BUILD_COMMAND — LOGOS-FLUTTER-001 is the App task. |",
        )
        checkpoint = checkpoint.replace(
            "| CODE_WORK_PACKAGE | NONE — Code state. |",
            "| CODE_WORK_PACKAGE | NONE — Code state. |\n| APP_EXECUTION_TASK | READY_FOR_EXECUTION — stale | NONE |",
        )
        errors = validate_task_slots(checkpoint, make_prompts())
        self.assertTrue(any("APP_EXECUTION_TASK" in error and "retired alias" in error for error in errors))

    def test_master_or_readme_role_mismatch_fails(self):
        errors = validate_task_slots(make_checkpoint(), make_prompts(), "Eksekusi Code Full!", "Eksekusi Build App!")
        self.assertTrue(any("brain/policy/MASTER_POLICY.md" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
