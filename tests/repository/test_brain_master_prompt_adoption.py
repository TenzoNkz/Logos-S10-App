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
        self.assertIn("independent role-specific counter", content)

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
    def test_dec_brain_043_diskusi_can_change_non_app_code_but_not_active_app_or_firmware_tasks(self):
        agents = read_repo_file("AGENTS.md")
        manifest = read_repo_file("brain/maps/REPOSITORY_LOAD_MANIFEST.md")
        policy = read_repo_file("brain/policy/MASTER_POLICY.md")
        starters = read_repo_file("brain/operations/CHAT_TRANSFER_PROMPTS.md")
        checkpoint = read_repo_file("brain/operations/CHAT_TRANSFER.md")
        for content in (agents, manifest, policy):
            self.assertIn("DEC-BRAIN-043", content)
            self.assertIn("non-App code", content)
        diskusi_start = starters.index("## 1. Diskusi!")
        diskusi_end = starters.index("## 2. Eksekusi Code Full!", diskusi_start)
        code_start = diskusi_end
        code_end = starters.index("## 3. Eksekusi Build App!", code_start)
        build_end = len(starters)
        diskusi = starters[diskusi_start:diskusi_end]
        code_full = starters[code_start:code_end]
        build_app = starters[code_end:build_end]
        self.assertIn("validators", diskusi)
        self.assertIn("generic/repository tests", diskusi)
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", diskusi)
        self.assertIn("must not edit any path", diskusi)
        self.assertIn("CODE_WORK_PACKAGE", code_full)
        self.assertIn("Firmware", code_full)
        self.assertIn("BUILD_APP_TASK", build_app)
        self.assertIn("Do not rebuild", build_app)
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", checkpoint)
        self.assertIn("READY_FOR_EXECUTION_COMMAND", checkpoint)
        self.assertEqual(3, starters.count("~~~text"))

    def test_dec_brain_032_role_specific_prompt_budgets(self):
        agents = (ROOT / "AGENTS.md").read_text(encoding="utf-8")
        policy = (ROOT / "brain/policy/MASTER_POLICY.md").read_text(encoding="utf-8")
        rules = (ROOT / "brain/policy/CHAT_RULES.md").read_text(encoding="utf-8")
        operating = (ROOT / "brain/policy/OPERATING_MODEL.md").read_text(encoding="utf-8")
        manifest = (ROOT / "brain/maps/REPOSITORY_LOAD_MANIFEST.md").read_text(encoding="utf-8")
        starters = (ROOT / "brain/operations/CHAT_TRANSFER_PROMPTS.md").read_text(encoding="utf-8")
        status = (ROOT / "brain/operations/00_WORK_STATUS.md").read_text(encoding="utf-8")
        checkpoint = (ROOT / "brain/operations/CHAT_TRANSFER.md").read_text(encoding="utf-8")
        agent_prompt = (ROOT / "brain/operations/AI_AGENT_MASTER_PROMPT.md").read_text(encoding="utf-8")

        for path, text in (
            ("AGENTS.md", agents),
            ("brain/policy/MASTER_POLICY.md", policy),
            ("brain/policy/CHAT_RULES.md", rules),
            ("brain/policy/OPERATING_MODEL.md", operating),
            ("brain/maps/REPOSITORY_LOAD_MANIFEST.md", manifest),
            ("brain/operations/CHAT_TRANSFER_PROMPTS.md", starters),
            ("brain/operations/00_WORK_STATUS.md", status),
            ("brain/operations/CHAT_TRANSFER.md", checkpoint),
            ("brain/operations/AI_AGENT_MASTER_PROMPT.md", agent_prompt),
        ):
            with self.subTest(path=path):
                self.assertIn("DEC-BRAIN-032", text)

        self.assertIn("`Diskusi!` 10", policy)
        self.assertIn("`Eksekusi Code Full!` 5", policy)
        self.assertIn("`Eksekusi Build App!` 5", policy)

        self.assertEqual(1, starters.count("COUNTER: 1/10."))
        self.assertEqual(2, starters.count("COUNTER: 1/5."))
        self.assertIn("PROMPT n/5", starters)

        # Firmware task and completed build evidence stay intact.
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", status)
        self.assertIn("15860161922", status)
        self.assertIn("no fixed 10-message cap", agent_prompt)




class TransferChatAdoptionTests(unittest.TestCase):
    def test_parent_execution_transfer_protocol_is_loaded_by_all_child_roles(self):
        starter = read_repo_file("brain/operations/CHAT_TRANSFER_PROMPTS.md")
        rules = read_repo_file("brain/policy/CHAT_RULES.md")
        policy = read_repo_file("brain/policy/MASTER_POLICY.md")
        expected = "brain/operations/EXECUTION_TRANSFER_PROTOCOL.md"
        for content in (starter, rules, policy):
            self.assertIn("Transfer Chat!", content)
            self.assertIn("DEC-BRAIN-045", content)
            self.assertIn(expected, content)
            self.assertIn("recovery", content.lower())
        self.assertIn("LOGOS-FW-TFT28-TOUCH-001", starter)
        self.assertIn("15860161922", starter)

if __name__ == "__main__":
    unittest.main()
