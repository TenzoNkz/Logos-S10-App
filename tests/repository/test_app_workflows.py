"""Contract tests for the LOGOS Flutter source and debug-build workflows."""

from pathlib import Path
import re
import subprocess
import textwrap
import unittest


ROOT = Path(__file__).resolve().parents[2]
SOURCE_WORKFLOW = ROOT / ".github/workflows/app-code-validation.yml"
BUILD_WORKFLOW = ROOT / ".github/workflows/app-validation.yml"
BOOTSTRAP_WORKFLOW = ROOT / ".github/workflows/code-full-bootstrap.yml"


def read(path: Path) -> str:
    if not path.is_file():
        raise AssertionError(f"Required workflow is missing: {path.relative_to(ROOT)}")
    return path.read_text(encoding="utf-8")


class AppWorkflowContractTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.source = read(SOURCE_WORKFLOW)
        cls.build = read(BUILD_WORKFLOW)
        cls.bootstrap = read(BOOTSTRAP_WORKFLOW)

    def test_source_validation_triggers_for_app_and_its_own_workflow(self):
        push = self.source.split("  pull_request:", 1)[0]
        pull_request = self.source.split("  pull_request:", 1)[1]
        for section in (push, pull_request):
            self.assertIn('"app/**"', section)
            self.assertIn('".github/workflows/app-code-validation.yml"', section)
            self.assertIn('".github/workflows/app-validation.yml"', section)

    def test_source_validation_is_read_only_and_uses_pinned_toolchain(self):
        self.assertRegex(self.source, r"(?m)^permissions:\n  contents: read$")
        self.assertIn(
            "actions/checkout@d23441a48e516b6c34aea4fa41551a30e30af803",
            self.source,
        )
        self.assertIn("persist-credentials: false", self.source)
        self.assertIn(
            "subosito/flutter-action@44ac965b96f18d999802d4b807e3256d5a3f9fa1",
            self.source,
        )
        self.assertIn("flutter-version: '3.50.1'", self.source)
        self.assertIn('grep -Fq "Dart SDK version: 3.14.0"', self.source)
        self.assertIn("flutter pub get --enforce-lockfile", self.source)

    def test_source_quality_gates_are_independent_and_fail_closed(self):
        steps = (
            ("formatting", "Check Dart formatting"),
            ("analysis", "Analyze Flutter application"),
            ("tests", "Run unit and widget tests"),
            ("inventory", "Validate tracked-file inventory"),
        )
        for step_id, step_name in steps:
            pattern = (
                rf"- name: {re.escape(step_name)}\n"
                rf"\s+id: {step_id}\n"
                rf"\s+continue-on-error: true"
            )
            self.assertRegex(self.source, pattern)

        self.assertIn(
            "Diagnose Dart formatter output without modifying source",
            self.source,
        )
        self.assertIn(
            "dart format --output=show lib/screens/control_screen.dart",
            self.source,
        )
        self.assertIn(
            "dart format --output=none --set-exit-if-changed lib test",
            self.source,
        )
        self.assertIn("Publish source validation summary", self.source)
        self.assertIn("Enforce all source validation gates", self.source)
        self.assertIn("if: always()", self.source)
        self.assertNotIn("dart format -w", self.source)
        self.assertNotIn("dart format lib test", self.source)

    def test_build_workflow_has_owner_and_exact_main_sha_guards(self):
        self.assertIn("workflow_dispatch:", self.build)
        self.assertIn("expected_source_sha:", self.build)
        self.assertIn("ISSUE_AUTHOR: ${{ github.event.issue.user.login }}", self.build)
        self.assertIn("REPOSITORY_OWNER: ${{ github.repository_owner }}", self.build)
        self.assertIn('test "$ISSUE_AUTHOR" = "$REPOSITORY_OWNER"', self.build)
        self.assertIn('test "$ISSUE_TITLE" = "LOGOS S10 — EKSEKUSI BUILD APP TRIGGER"', self.build)
        self.assertIn("LOGOS S10 — EKSEKUSI BUILD APP TRIGGER", self.build)
        self.assertIn("LOGOS_BUILD_APP_TRIGGER_V1", self.build)
        self.assertIn('test "$GITHUB_REF" = "refs/heads/main"', self.build)
        self.assertIn('expected" =~ ^[0-9a-f]{40}$', self.build)
        self.assertIn('git merge-base --is-ancestor "$expected" origin/main', self.build)
        self.assertIn('git checkout --detach "$expected"', self.build)
        self.assertIn('test "$(git rev-parse HEAD)" = "$expected"', self.build)
        self.assertIn("persist-credentials: false", self.build)
        self.assertRegex(self.build, r"(?m)^permissions:\n  contents: read\n  actions: read$")
        self.assertNotIn("issues: write", self.build)
        self.assertIn("task_id:", self.build)
        for field in ("WRITE_OBJECTIVE", "WRITE_SCOPE", "REPAIR_BASE_SHA", "MAX_REPAIR_CYCLES", "REPAIR_RETRY_ENABLED", "REPAIR_COMMIT_MARKER", "Failing step record"):
            self.assertIn(field, self.build)
        self.assertIn("git diff-tree --no-commit-id --name-status -r", self.build)
        self.assertNotIn("REPAIR_ALLOWLIST:", self.build)

    def test_build_workflow_only_builds_debug_apk_and_is_read_only(self):
        self.assertIn("flutter build apk --debug", self.build)
        self.assertNotIn("flutter build appbundle", self.build)
        self.assertNotIn("signingConfigs", self.build)
        self.assertNotIn("flutter create", self.build)
        self.assertNotIn("git push", self.build)
        self.assertNotRegex(self.build, r"(?m)^\s*contents:\s*write$")

    def test_debug_artifact_is_downloaded_and_byte_verified_without_issue_write(self):
        upload = self.build.index("- name: Upload Android debug APK")
        download = self.build.index(
            "- name: Download uploaded debug APK for round-trip verification"
        )
        verify = self.build.index(
            "- name: Verify artifact contents and byte-for-byte round trip"
        )
        self.assertLess(upload, download)
        self.assertLess(download, verify)
        self.assertNotIn("Close successful Build App issue", self.build)
        self.assertIn("GH_TOKEN: ${{ github.token }}", self.build)
        self.assertIn("actions: read", self.build)
        self.assertNotIn("issues: write", self.build)
        self.assertRegex(self.build, r"actions/upload-artifact@[0-9a-f]{40}")
        self.assertRegex(self.build, r"actions/download-artifact@[0-9a-f]{40}")
        self.assertIn("retention-days: 14", self.build)
        self.assertIn("artifact_files[@]", self.build)
        self.assertIn("sha256sum", self.build)
        self.assertIn('cmp --silent "$original" "$downloaded"', self.build)
        self.assertIn("ARTIFACT_ROUND_TRIP=PASS", self.build)
        self.assertIn("GITHUB_STEP_SUMMARY", self.build)

    def test_bootstrap_remains_guarded_by_absence_of_app(self):
        self.assertIn("test ! -e app", self.bootstrap)
        self.assertIn(
            "if: steps.request.outputs.mode == 'bootstrap'",
            self.bootstrap,
        )
        self.assertNotIn("code-full-bootstrap.yml", self.build)

    def test_build_workflow_retries_only_marked_scoped_commits_with_cycle_cap(self):
        self.assertIn("push:", self.build)
        self.assertIn("github.event.head_commit.message", self.build)
        self.assertIn("LOGOS-BUILD-APP-REPAIR:", self.build)
        self.assertIn("REPAIR_RETRY_ENABLED", self.build)
        self.assertIn("IN_PROGRESS", self.build)
        self.assertIn("IFS=';' read -r -a scope_entries", self.build)
        self.assertIn('mapfile -t changed_entries < <(git diff-tree --no-commit-id --name-status -r "$commit_sha")', self.build)
        self.assertIn('if [ "$allowed" = "$operation $changed_path" ]; then matched=1; break; fi', self.build)
        self.assertIn('test "${#changed_entries[@]}" -gt 0', self.build)
        self.assertIn('test "$repair_count" -le "$max_cycles"', self.build)
        self.assertIn('test "$repair_count" -ge 1', self.build)
        self.assertIn('test "$retry_enabled" = "YES"', self.build)
        self.assertIn('grep -Fxq "$marker"', self.build)
        self.assertIn('Unscoped repair change:', self.build)

    def test_unmarked_app_push_is_successful_noop_not_empty_failed_run(self):
        self.assertNotIn("skip-ordinary-push:", self.build)
        self.assertIn("  android:", self.build)
        self.assertIn("Skip ordinary App push without starting Build App", self.build)
        self.assertIn(
            "github.event_name == 'push' && !contains(github.event.head_commit.message, 'LOGOS-BUILD-APP-REPAIR:')",
            self.build,
        )
        self.assertIn(
            "github.event_name != 'push' || (github.ref == 'refs/heads/main' && github.actor == github.repository_owner && contains(github.event.head_commit.message, 'LOGOS-BUILD-APP-REPAIR:'))",
            self.build,
        )

    def test_build_workflow_checks_task_contract_before_checking_out_immutable_source(self):
        checker = self.build.index("python3 scripts/check_task_slots.py")
        checkout = self.build.index('git checkout --detach "$expected"')
        self.assertLess(checker, checkout)
        self.assertIn('test "$validation_sha" = "$source_base"', self.build)
        self.assertIn('git merge-base --is-ancestor "$source_base" origin/main', self.build)
        self.assertIn('test "$expected" = "$source_base"', self.build)


    def test_build_workflow_field_parser_handles_slash_in_field_names(self):
        match = re.search(
            r"(?ms)^          field\(\) \{\n(?P<body>.*?)^          \}",
            self.build,
        )
        self.assertIsNotNone(match, "Build App workflow field() parser is missing")
        function = "field() {\n" + textwrap.dedent(match.group("body")) + "\n}"
        script = (
            "set -euo pipefail\n"
            "packet='- Source Validation run/job/result: "
            "47058826393 / 144088908336 / SUCCESS'\n"
            + function
            + "\nfield 'Source Validation run/job/result'\n"
        )
        result = subprocess.run(
            ["bash", "-c", script],
            capture_output=True,
            text=True,
            check=False,
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(
            result.stdout.strip(),
            "47058826393 / 144088908336 / SUCCESS",
        )

    def test_repair_packaging_requires_exact_sha_source_validation_success(self):
        self.assertIn("actions: read", self.build)
        for required in (
            "/actions/runs?branch=main&head_sha=$target_sha&per_page=100",
            "/actions/runs/$run_id",
            'job_id="$known_job_id"',
            '--argjson job_id "$job_id"',
            '.path == ".github/workflows/app-code-validation.yml"',
            '.head_sha == $target_sha',
            '.head_branch == "main"',
            '.event == "push"',
            '.status == "completed"',
            '.conclusion == "success"',
            "/jobs?per_page=100",
            'Flutter formatter, analyzer and App tests',
            'SOURCE_VALIDATION_RUN_ID=$run_id',
            'SOURCE_VALIDATION_JOB_ID=$job_id',
        ):
            self.assertIn(required, self.build)

    def test_repair_commits_are_individually_task_marked_and_scoped(self):
        for required in (
            'LOGOS-BUILD-APP-REPAIR: $task_id',
            'git diff-tree --no-commit-id --name-status -r "$commit_sha"',
            'test "${#changed_entries[@]}" -gt 0',
            'Unscoped repair change:',
            'test "$repair_count" -le "$max_cycles"',
        ):
            self.assertIn(required, self.build)
    def test_build_workflow_scoped_repair_base_may_follow_source_closeout(self):
        self.assertIn(
            'git merge-base --is-ancestor "$source_base" "$repair_base"',
            self.build,
        )
        self.assertIn(
            'git merge-base --is-ancestor "$repair_base" origin/main',
            self.build,
        )
        self.assertIn(
            'test "$repair_base" = "$source_base"',
            self.build,
        )


if __name__ == "__main__":
    unittest.main()
