"""Unit tests for the local Markdown link checker."""

import tempfile
import unittest
from pathlib import Path

from check_markdown_links import check_links, heading_anchors


class MarkdownLinkCheckerTests(unittest.TestCase):
    def setUp(self):
        self.temp_dir = tempfile.TemporaryDirectory()
        self.root = Path(self.temp_dir.name)

    def tearDown(self):
        self.temp_dir.cleanup()

    def write(self, relative_path: str, content: str) -> None:
        target = self.root / relative_path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(content, encoding="utf-8")

    def test_valid_relative_link_and_fragment(self):
        self.write("README.md", "[Guide](docs/guide.md#overview)")
        self.write("docs/guide.md", "# Overview\n\nContent.")
        self.assertEqual(check_links(self.root), [])

    def test_missing_file_is_reported(self):
        self.write("README.md", "[Missing](docs/missing.md)")
        errors = check_links(self.root)
        self.assertEqual(len(errors), 1)
        self.assertIn("missing target", errors[0])

    def test_missing_fragment_is_reported(self):
        self.write("README.md", "[Guide](guide.md#unknown)")
        self.write("guide.md", "# Overview")
        errors = check_links(self.root)
        self.assertEqual(len(errors), 1)
        self.assertIn("missing heading", errors[0])

    def test_external_links_are_ignored(self):
        self.write("README.md", "[External](https://example.com/path)")
        self.assertEqual(check_links(self.root), [])

    def test_duplicate_heading_anchors_are_supported(self):
        anchors = heading_anchors("# Setup\n\n# Setup\n")
        self.assertIn("setup", anchors)
        self.assertIn("setup-1", anchors)

    def test_fenced_code_links_are_ignored(self):
        fence = chr(96) * 3
        self.write("README.md", f"{fence}md\n[not-real](missing.md)\n{fence}\n")
        self.assertEqual(check_links(self.root), [])


if __name__ == "__main__":
    unittest.main()
