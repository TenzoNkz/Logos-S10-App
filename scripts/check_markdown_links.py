#!/usr/bin/env python3
"""Validate local Markdown links and heading fragments without network access."""

from __future__ import annotations

import html
import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

LINK_RE = re.compile(r"""!?\[[^\]]*\]\((<[^>]+>|[^)\s]+)(?:\s+["'][^"']*["'])?\)""")
HEADING_RE = re.compile(r"^#{1,6}\s+(.+?)\s*#*\s*$")


def without_code(markdown: str) -> str:
    kept: list[str] = []
    fence: str | None = None
    marker = chr(96) * 3
    for line in markdown.splitlines():
        stripped = line.lstrip()
        if fence is None and (stripped.startswith(marker) or stripped.startswith("~~~")):
            fence = marker if stripped.startswith(marker) else "~~~"
            continue
        if fence is not None:
            if stripped.startswith(fence):
                fence = None
            continue
        kept.append(line)
    visible = "\n".join(kept)
    tick = re.escape(chr(96))
    return re.sub(tick + r"+[^\n]*?" + tick + r"+", "", visible)


def slug_base(heading: str) -> str:
    heading = html.unescape(heading)
    heading = re.sub(r"<[^>]+>", "", heading)
    heading = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", heading)
    heading = heading.replace(chr(96), "").lower().strip()
    heading = re.sub(r"[^\w\- ]", "", heading)
    return re.sub(r"\s+", "-", heading)


def heading_anchors(markdown: str) -> set[str]:
    anchors: set[str] = set()
    counts: dict[str, int] = {}
    for line in without_code(markdown).splitlines():
        match = HEADING_RE.match(line)
        if not match:
            continue
        base = slug_base(match.group(1))
        if not base:
            continue
        count = counts.get(base, 0)
        anchors.add(base if count == 0 else f"{base}-{count}")
        counts[base] = count + 1
    return anchors


def check_links(root: Path) -> list[str]:
    root = root.resolve()
    errors: list[str] = []
    markdown_files = sorted(root.rglob("*.md"))

    for source in markdown_files:
        visible_text = without_code(source.read_text(encoding="utf-8"))
        for match in LINK_RE.finditer(visible_text):
            raw_target = match.group(1).strip("<>")
            parsed = urlsplit(raw_target)
            if parsed.scheme or parsed.netloc or raw_target.startswith("//"):
                continue

            path_part = unquote(parsed.path)
            fragment = unquote(parsed.fragment)
            candidate = (source.parent / path_part).resolve() if path_part else source.resolve()

            if root not in candidate.parents and candidate != root:
                errors.append(f"{source.relative_to(root)}: link escapes repository: {raw_target}")
                continue

            if candidate.is_dir():
                options = (candidate / "README.md", candidate / "index.md")
                candidate = next((item for item in options if item.is_file()), candidate)

            if not candidate.exists():
                errors.append(f"{source.relative_to(root)}: missing target: {raw_target}")
                continue

            if fragment and candidate.suffix.lower() == ".md":
                anchors = heading_anchors(candidate.read_text(encoding="utf-8"))
                if fragment not in anchors:
                    errors.append(
                        f"{source.relative_to(root)}: missing heading '#{fragment}' "
                        f"in {candidate.relative_to(root)}"
                    )

    return errors


def main() -> int:
    repo_root = Path(__file__).resolve().parents[1]
    errors = check_links(repo_root)
    if errors:
        print("\n".join(errors), file=sys.stderr)
        print(f"Markdown link validation failed: {len(errors)} issue(s).", file=sys.stderr)
        return 1
    count = len(list(repo_root.rglob("*.md")))
    print(f"Markdown link validation passed for {count} file(s).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
