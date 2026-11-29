"""Unit tests for tracked-file inventory parsing and comparison."""

import unittest

from check_repository_inventory import inventory_differences, parse_inventory


class RepositoryInventoryTests(unittest.TestCase):
    def test_parse_paths_from_inventory_section(self):
        markdown = (
            "# Inventory\n\n"
            "## Tracked-file inventory\n"
            "| Path | Purpose | Retention |\n"
            "|---|---|---|\n"
            "| [README.md](README.md) | Landing page | TRACKED |\n"
            "| [docs/guide.md](docs/guide.md) | Guide | TRACKED |\n"
            "\n## Next section\n"
            "| [not-in-inventory.md](not-in-inventory.md) | Ignore | TRACKED |\n"
        )
        self.assertEqual(
            parse_inventory(markdown),
            ["README.md", "docs/guide.md"],
        )

    def test_exact_inventory_passes(self):
        self.assertEqual(
            inventory_differences(["A.md", "B.md"], ["B.md", "A.md"]),
            ([], [], []),
        )

    def test_missing_tracked_file_is_reported(self):
        missing, stale, duplicates = inventory_differences(
            ["README.md", "new.md"],
            ["README.md"],
        )
        self.assertEqual(missing, ["new.md"])
        self.assertEqual(stale, [])
        self.assertEqual(duplicates, [])

    def test_stale_inventory_path_is_reported(self):
        missing, stale, duplicates = inventory_differences(
            ["README.md"],
            ["README.md", "deleted.md"],
        )
        self.assertEqual(missing, [])
        self.assertEqual(stale, ["deleted.md"])
        self.assertEqual(duplicates, [])

    def test_duplicate_rows_are_reported(self):
        missing, stale, duplicates = inventory_differences(
            ["README.md"],
            ["README.md", "README.md"],
        )
        self.assertEqual(missing, [])
        self.assertEqual(stale, [])
        self.assertEqual(duplicates, ["README.md"])

    def test_missing_inventory_section_is_rejected(self):
        with self.assertRaises(ValueError):
            parse_inventory("# No inventory section")


if __name__ == "__main__":
    unittest.main()
