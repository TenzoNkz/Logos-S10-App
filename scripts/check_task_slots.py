#!/usr/bin/env python3
"""Fail closed when active task slots, packets and one-message starters drift."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ACTIVE_START = "<!-- ACTIVE_CHECKPOINT_START -->"
ACTIVE_END = "<!-- ACTIVE_CHECKPOINT_END -->"

SLOT_CONFIG = {
    "CODE_WORK_PACKAGE": {
        "ready_status": "READY_FOR_EXECUTION_COMMAND",
        "command": "Eksekusi Code Full!",
        "role": "Eksekusi Code Full!",
        "prompt_start": "## 2. Eksekusi Code Full!",
        "prompt_end": "## 3. Eksekusi Build App!",
    },
    "BUILD_APP_TASK": {
        "ready_status": "READY_FOR_BUILD_COMMAND",
        "command": "Eksekusi Build App!",
        "role": "Eksekusi Build App!",
        "prompt_start": "## 3. Eksekusi Build App!",
        "prompt_end": None,
    },
}

STARTER_COMMANDS = (
    ("Diskusi!", "## 1. Diskusi!", "## 2. Eksekusi Code Full!"),
    ("Eksekusi Code Full!", "## 2. Eksekusi Code Full!", "## 3. Eksekusi Build App!"),
    ("Eksekusi Build App!", "## 3. Eksekusi Build App!", None),
)


VALID_STATES = {
    "NONE",
    "DRAFT",
    "READY_FOR_EXECUTION_COMMAND",
    "READY_FOR_BUILD_COMMAND",
    "IN_PROGRESS",
    "COMPLETED",
    "SUPERSEDED",
}
TASK_ID_RE = re.compile(r"\bLOGOS-[A-Z0-9]+(?:-[A-Z0-9]+)*\b")
STATUS_LINE_RE = re.compile(r"^\s*- Status:\s*`?(NONE|DRAFT|READY_FOR_EXECUTION_COMMAND|READY_FOR_BUILD_COMMAND|IN_PROGRESS|COMPLETED|SUPERSEDED)`?(?:\s*[—-].*)?$", re.MULTILINE)


def extract_active_checkpoint(markdown: str) -> tuple[str, list[str]]:
    errors: list[str] = []
    if markdown.count(ACTIVE_START) != 1:
        errors.append(f"Expected exactly one {ACTIVE_START} marker.")
    if markdown.count(ACTIVE_END) != 1:
        errors.append(f"Expected exactly one {ACTIVE_END} marker.")
    if errors:
        return "", errors

    start = markdown.index(ACTIVE_START) + len(ACTIVE_START)
    end = markdown.index(ACTIVE_END, start)
    if end <= start:
        return "", ["Active checkpoint end marker must follow its start marker."]
    return markdown[start:end], []


def extract_prompt_section(prompts: str, start_heading: str, end_heading: str | None) -> str:
    start = prompts.find(start_heading)
    if start < 0:
        return ""
    start += len(start_heading)
    end = prompts.find(end_heading, start) if end_heading else len(prompts)
    if end < 0:
        return ""
    return prompts[start:end]


def _first_nonempty_starter_line(section: str) -> str:
    """Return the first non-empty line inside the first fenced starter payload."""
    in_fence = False
    for line in section.splitlines():
        token = line.strip()
        if not in_fence:
            if token.startswith(("~~~", "```")):
                in_fence = True
            continue
        if token in {"~~~", "```"}:
            break
        if token:
            return token
    return ""


def _rows_for_slot(active: str, slot: str) -> list[list[str]]:
    rows: list[list[str]] = []
    for line in active.splitlines():
        if line.strip().startswith(f"| {slot} |"):
            rows.append([cell.strip() for cell in line.strip().strip("|").split("|")])
    return rows


def _packet_for_slot(active: str, slot: str) -> tuple[str | None, str]:
    lines = active.splitlines()
    heading_prefix = f"### {slot} —"
    matches = [index for index, line in enumerate(lines) if line.startswith(heading_prefix)]
    if len(matches) != 1:
        return None, ""
    index = matches[0]
    packet_lines: list[str] = []
    for line in lines[index + 1 :]:
        if line.startswith("### "):
            break
        packet_lines.append(line)
    return lines[index], "\n".join(packet_lines)


def _first_token(value: str) -> str:
    return value.split("—", 1)[0].strip()


def _single_task_id(value: str) -> str | None:
    matches = TASK_ID_RE.findall(value)
    unique = list(dict.fromkeys(matches))
    return unique[0] if len(unique) == 1 else None


def _ready_packet_errors(slot: str, packet: str) -> list[str]:
    """Require objective, source identity, boundaries and evidence before READY dispatch."""
    errors: list[str] = []
    if slot == "CODE_WORK_PACKAGE":
        required = (
            ("objective", "## Objective"),
            ("base SHA", "Base SHA:"),
            ("allowed paths", "## Allowed paths"),
            ("explicit exclusions", "## Explicit exclusions"),
            ("invariants", "## Invariants"),
            ("dependencies", "## Dependencies and preconditions"),
            ("implementation outline", "## Implementation outline"),
            ("acceptance", "## Acceptance criteria"),
            ("required evidence", "## Required evidence"),
            ("stop conditions", "## Stop conditions"),
        )
        if not re.search(r"(?<![0-9a-f])[0-9a-f]{40}(?![0-9a-f])", packet):
            errors.append("CODE_WORK_PACKAGE: READY packet must include a 40-character base commit SHA.")
    elif slot == "BUILD_APP_TASK":
        required = (
            ("objective", "Objective:"),
            ("source closeout type", "Source closeout type:"),
            ("exact source SHA", "Exact source SHA:"),
            ("source tree SHA", "Exact recursive source tree SHA:"),
            ("source closeout evidence", "Source closeout evidence:"),
            ("trigger", "Trigger:"),
            ("exact build scope", "Exact build scope:"),
            ("acceptance", "Acceptance:"),
            ("strict read-only boundary", "Strict read-only boundary:"),
            ("exclusions", "Exclusions:"),
            ("stop conditions", "Stop conditions:"),
        )
        if not re.search(r"(?<![0-9a-f])[0-9a-f]{40}(?![0-9a-f])", packet):
            errors.append("BUILD_APP_TASK: READY packet must include a 40-character exact source SHA.")
        source_field = packet.split("Exact source SHA:", 1)[1] if "Exact source SHA:" in packet else ""
        if not re.search(r"(?<![0-9a-f])[0-9a-f]{40}(?![0-9a-f])", source_field):
            errors.append("BUILD_APP_TASK: exact source SHA field must contain a 40-character commit SHA.")
        tree_field = packet.split("Exact recursive source tree SHA:", 1)[1] if "Exact recursive source tree SHA:" in packet else ""
        if not re.search(r"(?<![0-9a-f])[0-9a-f]{40}(?![0-9a-f])", tree_field):
            errors.append("BUILD_APP_TASK: source tree SHA field must contain a 40-character tree SHA.")
    else:
        return errors

    for label, phrase in required:
        if phrase not in packet:
            errors.append(f"{slot}: READY packet is missing {label} ({phrase!r}).")
    return errors


def validate_task_slots(
    checkpoint: str,
    prompts: str,
    master_prompt: str = "",
    readme: str = "",
) -> list[str]:
    errors: list[str] = []
    active, marker_errors = extract_active_checkpoint(checkpoint)
    errors.extend(marker_errors)
    if marker_errors:
        return errors

    if "@Thinking" in active:
        errors.append("Active checkpoint must not contain @Thinking-prefixed dispatch commands.")

    for command, start_heading, end_heading in STARTER_COMMANDS:
        section = extract_prompt_section(prompts, start_heading, end_heading)
        if not section:
            errors.append(f"Starter {command!r}: section {start_heading!r} is missing.")
            continue
        first_line = _first_nonempty_starter_line(section)
        if first_line != command:
            errors.append(
                f"Starter {command!r}: first non-empty line inside the starter payload "
                f"must be exactly {command!r}, not {first_line!r}."
            )
        if "@Thinking" in section:
            errors.append(f"Starter {command!r}: @Thinking prefixes are not permitted.")

    for slot, config in SLOT_CONFIG.items():
        rows = _rows_for_slot(active, slot)
        if len(rows) != 1:
            errors.append(f"{slot}: expected exactly one active slot table row; found {len(rows)}.")
            continue
        if len(rows[0]) < 3:
            errors.append(f"{slot}: slot table row must contain state and exact consumer columns.")
            continue

        row_state = _first_token(rows[0][1])
        row_consumer = rows[0][2]
        if row_state not in VALID_STATES:
            errors.append(f"{slot}: unsupported slot state {row_state!r}.")
        if config["role"] not in row_consumer:
            errors.append(f"{slot}: slot consumer must be {config['role']!r}, not {row_consumer!r}.")

        heading, packet = _packet_for_slot(active, slot)
        if heading is None:
            errors.append(f"{slot}: expected exactly one active task-packet heading.")
            continue

        status_matches = STATUS_LINE_RE.findall(packet)
        if len(status_matches) != 1:
            errors.append(f"{slot}: packet must contain exactly one '- Status: `...`' line; found {len(status_matches)}.")
            continue
        packet_state = status_matches[0].split("—", 1)[0].strip()
        if packet_state != row_state:
            errors.append(
                f"{slot}: packet status {packet_state!r} does not match active slot row {row_state!r}."
            )
        if packet_state not in VALID_STATES:
            errors.append(f"{slot}: unsupported packet status {packet_state!r}.")

        heading_id = _single_task_id(heading)
        row_id = _single_task_id(rows[0][1])
        if packet_state == "NONE":
            if heading_id is not None or row_id is not None:
                errors.append(f"{slot}: NONE state must not name an executable task.")
        elif packet_state in {"DRAFT", "READY_FOR_EXECUTION_COMMAND", "READY_FOR_BUILD_COMMAND", "IN_PROGRESS"}:
            if heading_id is None or row_id is None:
                errors.append(f"{slot}: {packet_state} requires one LOGOS task ID in both heading and slot row.")
            elif heading_id != row_id:
                errors.append(f"{slot}: task ID mismatch between heading {heading_id!r} and row {row_id!r}.")

        if packet_state == config["ready_status"] and packet_state != row_state:
            errors.append(f"{slot}: READY status is not synchronized between packet and slot row.")
        if packet_state == config["ready_status"]:
            errors.extend(_ready_packet_errors(slot, packet))

        section = extract_prompt_section(prompts, config["prompt_start"], config["prompt_end"])
        if not section:
            errors.append(f"{slot}: matching starter section {config['prompt_start']!r} is missing.")
        else:
            required = [
                config["command"],
                f"Read only {slot}",
                f"status {config['ready_status']}",
            ]
            for phrase in required:
                if phrase not in section:
                    errors.append(f"{slot}: matching starter is missing exact detection phrase {phrase!r}.")
            if config["role"] not in section:
                errors.append(f"{slot}: matching starter does not identify {config['role']!r}.")

        if master_prompt and config["role"] not in master_prompt:
            errors.append(f"brain/policy/MASTER_POLICY.md: missing current role {config['role']!r}.")
        if readme and config["role"] not in readme:
            errors.append(f"README.md: missing current role {config['role']!r}.")

    for alias in ("CODE_EXECUTION_TASK", "APP_EXECUTION_TASK"):
        for line in active.splitlines():
            if line.strip().startswith(f"| {alias} |"):
                cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
                if len(cells) > 1 and _first_token(cells[1]) not in {"RETIRED / SUPERSEDED", "NONE", "SUPERSEDED"}:
                    errors.append(f"{alias}: retired alias has an active slot state {cells[1]!r}.")

    return errors


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    files = {
        "CHAT_TRANSFER.md": root / "brain/operations/CHAT_TRANSFER.md",
        "CHAT_TRANSFER_PROMPTS.md": root / "brain/operations/CHAT_TRANSFER_PROMPTS.md",
        "MASTER_POLICY.md": root / "brain/policy/MASTER_POLICY.md",
        "README.md": root / "README.md",
    }
    try:
        contents = {name: path.read_text(encoding="utf-8") for name, path in files.items()}
    except OSError as exc:
        print(f"Task-slot validation could not read required files: {exc}", file=sys.stderr)
        return 2

    errors = validate_task_slots(
        contents["CHAT_TRANSFER.md"],
        contents["CHAT_TRANSFER_PROMPTS.md"],
        contents["MASTER_POLICY.md"],
        contents["README.md"],
    )
    if errors:
        print("\n".join(errors), file=sys.stderr)
        print(f"Task-slot validation failed: {len(errors)} issue(s).", file=sys.stderr)
        return 1

    print("Task-slot validation passed: CODE_WORK_PACKAGE and BUILD_APP_TASK match their packets, READY states, consumers and one-message starters.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
