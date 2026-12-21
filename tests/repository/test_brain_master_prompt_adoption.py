from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[2]
STANDARD_URL = "https://github.com/TenzoNkz/Brain-Memory/blob/b5aa9cf2408fe07f9c8557e818c8761a66bf2b2b/brain/operations/MASTER_PROMPT_STANDARD.md"


def read_repo_file(relative_path):
    return (ROOT / relative_path).read_text(encoding="utf-8")


class ParentMasterPromptAdoptionTests(unittest.TestCase):
    def test_parent_standard_is_loaded_by_all_required_entry_points(self):
        for path in (
            "AGENTS.md", "README.md", "brain/policy/MASTER_POLICY.md",
            "brain/policy/OPERATING_MODEL.md", "brain/policy/CHAT_RULES.md",
            "brain/maps/REPOSITORY_LOAD_MANIFEST.md", "brain/operations/CHAT_TRANSFER.md",
            "brain/operations/CHAT_TRANSFER_PROMPTS.md", "brain/integration/PARENT_BRAIN.md",
            "brain/memory/MEMORY_INDEX.md",
        ):
            with self.subTest(path=path):
                self.assertIn("MASTER_PROMPT_STANDARD.md", read_repo_file(path))
        self.assertIn(STANDARD_URL, read_repo_file("brain/integration/PARENT_BRAIN.md"))

    def test_three_separate_role_starters_compile_ordinary_requests(self):
        content = read_repo_file("brain/operations/CHAT_TRANSFER_PROMPTS.md")
        for role in ("Diskusi!", "Eksekusi Code Full!", "Eksekusi Build App!"):
            with self.subTest(role=role):
                self.assertIn(role, content)
        self.assertEqual(content.count("~~~text"), 3)
        for role_heading, next_heading in (
            ("## 1. Diskusi!", "## 2. Eksekusi Code Full!"),
            ("## 2. Eksekusi Code Full!", "## 3. Eksekusi Build App!"),
            ("## 3. Eksekusi Build App!", None),
        ):
            start = content.index(role_heading)
            end = content.index(next_heading, start + len(role_heading)) if next_heading else len(content)
            with self.subTest(role=role_heading):
                self.assertIn("internally compile", content[start:end])
        self.assertIn("independent 10-owner-message counter", content)

    def test_active_checkpoint_preserves_ready_firmware_task(self):
        checkpoint = read_repo_file("brain/operations/CHAT_TRANSFER.md")
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", checkpoint)
        self.assertIn("READY_FOR_EXECUTION_COMMAND", checkpoint)
        status = read_repo_file("brain/operations/00_WORK_STATUS.md")
        self.assertIn("| BUILD_APP_TASK | COMPLETED — `LOGOS-APP-DEBUG-BUILD-004`", status)
        self.assertIn("Android debug APK", status)

    def test_logos_app_remains_local_simulator_only(self):
        agents = read_repo_file("AGENTS.md")
        policy = read_repo_file("brain/policy/MASTER_POLICY.md")
        status = read_repo_file("brain/operations/00_WORK_STATUS.md")
        for content in (agents, policy, status):
            self.assertTrue(any(term in content.lower() for term in ("sim-only", "simulator only", "local-only")))
        self.assertTrue((ROOT / "docs/product/APP_SPECIFICATION.md").is_file())


    def test_repository_scoped_agent_preserves_local_firmware_and_chatgpt_roles(self):
        prompt = read_repo_file("brain/operations/AI_AGENT_MASTER_PROMPT.md")
        state = read_repo_file("brain/operations/AI_AGENT_SESSION_STATE.md")
        starters = read_repo_file("brain/operations/CHAT_TRANSFER_PROMPTS.md")
        checkpoint = read_repo_file("brain/operations/CHAT_TRANSFER.md")
        self.assertIn("TenzoNkz/Logos-S10-App", prompt)
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", prompt)
        self.assertIn("CHAT_CREATED | false", state)
        self.assertIn("PROMPT_COUNTER | 0", state)
        self.assertIn("ACTIVE_MODE | NONE", state)
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", checkpoint)
        self.assertEqual(3, starters.count("~~~text"))

if __name__ == "__main__":
    unittest.main()
