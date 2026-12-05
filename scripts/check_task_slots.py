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


def _packet_raw_field(packet: str, field: str) -> str:
    """Return one raw single-line task field; empty means missing or duplicated."""
    matches = re.findall(rf"(?m)^\s*-\s*{re.escape(field)}\s*(.*?)\s*$", packet)
    return matches[0].strip() if len(matches) == 1 else ""


def _packet_field(packet: str, field: str) -> str:
    """Return the first Markdown code value, or the raw value when it is plain text."""
    raw = _packet_raw_field(packet, field)
    code_value = re.match(r"^`([^`]+)`", raw)
    return code_value.group(1) if code_value else raw.rstrip(".").strip()


def _ready_packet_errors(
    slot: str, packet: str, task_id: str | None = None
) -> list[str]:
    """Require objective, source identity, conditional provenance and boundaries before READY dispatch."""
    errors: list[str] = []
    if slot == "CODE_WORK_PACKAGE":
        required = (("objective", "## Objective"), ("base SHA", "Base SHA:"), ("allowed paths", "## Allowed paths"), ("explicit exclusions", "## Explicit exclusions"), ("invariants", "## Invariants"), ("dependencies", "## Dependencies and preconditions"), ("implementation outline", "## Implementation outline"), ("acceptance", "## Acceptance criteria"), ("required evidence", "## Required evidence"), ("stop conditions", "## Stop conditions"))
        if not re.search(r"(?<![0-9a-f])[0-9a-f]{40}(?![0-9a-f])", packet):
            errors.append("CODE_WORK_PACKAGE: READY packet must include a 40-character base commit SHA.")
    elif slot == "BUILD_APP_TASK":
        required = (("objective", "Objective:"), ("build authorization mode", "Build authorization mode:"), ("source closeout type", "Source closeout type:"), ("owner authorization reference", "Owner authorization reference:"), ("Parent package ID", "Parent package ID:"), ("Parent package status", "Parent package status:"), ("Parent READY evidence at authorization", "Parent package READY evidence at authorization:"), ("Parent App-path allowlist", "Parent allowlisted App path(s) and operation(s):"), ("Code Full task ID disposition", "Code Full task ID:"), ("Code Full closeout status disposition", "Code Full closeout status:"), ("Code Full implementation SHA disposition", "Code Full implementation SHA:"), ("Code Full source-tree SHA disposition", "Code Full recursive source tree SHA:"), ("exact source SHA", "Exact source SHA:"), ("source tree SHA", "Exact recursive source tree SHA:"), ("Source Validation run/job/result", "Source Validation run/job/result:"), ("Source Validation exact SHA", "Source Validation exact SHA:"), ("source closeout evidence", "Source closeout evidence:"), ("trigger", "Trigger:"), ("exact build scope", "Exact build scope:"), ("acceptance", "Acceptance:"), ("task-scoped repair objective", "WRITE_OBJECTIVE:"), ("exact repair scope", "WRITE_SCOPE:"), ("repair base SHA", "REPAIR_BASE_SHA:"), ("repair cycle cap", "MAX_REPAIR_CYCLES:"), ("repair retry state", "REPAIR_RETRY_ENABLED:"), ("repair commit marker", "REPAIR_COMMIT_MARKER:"), ("failing step record", "Failing step record:"), ("exclusions", "Exclusions:"), ("stop conditions", "Stop conditions:"))
        source_sha = _packet_field(packet, "Exact source SHA:")
        tree_sha = _packet_field(packet, "Exact recursive source tree SHA:")
        validation_sha = _packet_field(packet, "Source Validation exact SHA:")
        if not re.fullmatch(r"[0-9a-f]{40}", source_sha):
            errors.append("BUILD_APP_TASK: exact source SHA field must contain a 40-character commit SHA (exactly one).")
        if not re.fullmatch(r"[0-9a-f]{40}", tree_sha):
            errors.append("BUILD_APP_TASK: source tree SHA field must contain exactly one 40-character tree SHA.")
        if validation_sha != source_sha or not re.fullmatch(r"[0-9a-f]{40}", validation_sha):
            errors.append("BUILD_APP_TASK: Source Validation exact SHA must equal the exact source SHA field.")
        run_job = _packet_raw_field(packet, "Source Validation run/job/result:")
        if len(re.findall(r"\b\d{8,}\b", run_job)) < 2 or "SUCCESS" not in run_job:
            errors.append("BUILD_APP_TASK: Source Validation run/job/result must identify run ID, job ID and SUCCESS.")
        mode = _packet_field(packet, "Build authorization mode:")
        closeout_type = _packet_field(packet, "Source closeout type:")
        if mode == "DEPENDENT_CODE_FULL_BUILD":
            if closeout_type != "CODE_FULL_COMPLETED":
                errors.append("BUILD_APP_TASK: DEPENDENT_CODE_FULL_BUILD requires source closeout type CODE_FULL_COMPLETED.")
            if _packet_field(packet, "Code Full closeout status:") != "COMPLETED":
                errors.append("BUILD_APP_TASK: CODE_FULL_COMPLETED requires Code Full closeout status COMPLETED.")
            code_task = _packet_field(packet, "Code Full task ID:")
            if not code_task or code_task.startswith("NOT APPLICABLE"):
                errors.append("BUILD_APP_TASK: CODE_FULL_COMPLETED requires one linked Code Full task ID.")
            parent_fields = ("Parent package ID:", "Parent package status:", "Parent package READY evidence at authorization:", "Parent allowlisted App path(s) and operation(s):")
            if not all(_packet_field(packet, field).startswith("NOT APPLICABLE") for field in parent_fields):
                errors.append("BUILD_APP_TASK: Code Full mode must mark all Parent-source provenance fields NOT APPLICABLE.")
            if _packet_field(packet, "Code Full implementation SHA:") != source_sha:
                errors.append("BUILD_APP_TASK: Code Full implementation SHA must equal Exact source SHA.")
            if _packet_field(packet, "Code Full recursive source tree SHA:") != tree_sha:
                errors.append("BUILD_APP_TASK: Code Full recursive source tree SHA must equal Exact source tree SHA.")
        elif mode == "STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN":
            if closeout_type != "PARENT_AUTHORIZED_SOURCE_CLOSEOUT":
                errors.append("BUILD_APP_TASK: standalone Parent rerun requires source closeout type PARENT_AUTHORIZED_SOURCE_CLOSEOUT.")
            owner_reference = _packet_raw_field(packet, "Owner authorization reference:")
            if not owner_reference:
                errors.append("BUILD_APP_TASK: standalone Parent rerun requires a separate owner authorization reference.")
            elif task_id is None or task_id not in owner_reference or source_sha not in owner_reference:
                errors.append("BUILD_APP_TASK: owner authorization reference must name the exact active task ID and exact source SHA.")
            if not _packet_field(packet, "Parent package ID:"):
                errors.append("BUILD_APP_TASK: standalone Parent rerun requires a Parent package ID.")
            if not _packet_field(packet, "Parent package status:").startswith("COMPLETED"):
                errors.append("BUILD_APP_TASK: standalone Parent rerun requires a COMPLETED Parent package.")
            if not _packet_field(packet, "Parent package READY evidence at authorization:"):
                errors.append("BUILD_APP_TASK: standalone Parent rerun requires evidence that the Parent package was READY when owner-authorized.")
            parent_paths = _packet_raw_field(packet, "Parent allowlisted App path(s) and operation(s):")
            if "app/" not in parent_paths or not any(op in parent_paths for op in ("MODIFY", "ADD")):
                errors.append("BUILD_APP_TASK: standalone Parent rerun must identify explicit App paths and ADD/MODIFY operations.")
            code_fields = ("Code Full task ID:", "Code Full closeout status:", "Code Full implementation SHA:", "Code Full recursive source tree SHA:")
            if not all(_packet_field(packet, field).startswith("NOT APPLICABLE") for field in code_fields):
                errors.append("BUILD_APP_TASK: Parent source-closeout mode must mark every Code Full provenance field NOT APPLICABLE; do not fabricate a Code Full implementation SHA.")
        else:
            errors.append("BUILD_APP_TASK: build authorization mode must be exactly DEPENDENT_CODE_FULL_BUILD or STANDALONE_PARENT_AUTHORIZED_BUILD_RERUN.")
    else:
        return errors
    for label, phrase in required:
        if phrase not in packet:
            errors.append(f"{slot}: READY packet is missing {label} ({phrase!r}).")
    return errors


def _repair_contract_errors(packet: str, packet_state: str, task_id: str | None = None) -> list[str]:
    """Validate exact task-scoped repair intent, path operations and bounded retry state."""
    errors: list[str] = []
    objective = _packet_field(packet, "WRITE_OBJECTIVE:")
    scope = _packet_raw_field(packet, "WRITE_SCOPE:")
    repair_base = _packet_field(packet, "REPAIR_BASE_SHA:")
    source_sha = _packet_field(packet, "Exact source SHA:")
    cycles_raw = _packet_field(packet, "MAX_REPAIR_CYCLES:")
    retry = _packet_field(packet, "REPAIR_RETRY_ENABLED:")
    marker = _packet_field(packet, "REPAIR_COMMIT_MARKER:")
    failure = _packet_field(packet, "Failing step record:")

    required = {
        "WRITE_OBJECTIVE": objective,
        "WRITE_SCOPE": scope,
        "REPAIR_BASE_SHA": repair_base,
        "MAX_REPAIR_CYCLES": cycles_raw,
        "REPAIR_RETRY_ENABLED": retry,
        "REPAIR_COMMIT_MARKER": marker,
        "Failing step record": failure,
    }
    for label, value in required.items():
        if not value:
            errors.append(f"BUILD_APP_TASK: missing {label}.")

    if not re.fullmatch(r"[0-9a-f]{40}", repair_base):
        errors.append("BUILD_APP_TASK: REPAIR_BASE_SHA must be a 40-character lowercase commit SHA.")
    if retry not in {"YES", "NO"}:
        errors.append("BUILD_APP_TASK: REPAIR_RETRY_ENABLED must be YES or NO.")
    try:
        cycles = int(cycles_raw)
    except ValueError:
        cycles = -1
        errors.append("BUILD_APP_TASK: MAX_REPAIR_CYCLES must be an integer.")

    if scope.upper() == "NONE":
        if objective.upper() != "NONE":
            errors.append("BUILD_APP_TASK: WRITE_SCOPE=NONE requires WRITE_OBJECTIVE=NONE.")
        if cycles != 0:
            errors.append("BUILD_APP_TASK: WRITE_SCOPE=NONE requires MAX_REPAIR_CYCLES=0.")
        if retry != "NO" or marker.upper() != "NONE" or failure.upper() != "NONE":
            errors.append("BUILD_APP_TASK: run-only scope requires retry NO, marker NONE and Failing step record NONE.")
        if source_sha and repair_base != source_sha:
            errors.append("BUILD_APP_TASK: run-only scope requires REPAIR_BASE_SHA equal to Exact source SHA.")
        return errors

    if objective.upper() == "NONE":
        errors.append("BUILD_APP_TASK: non-empty WRITE_SCOPE requires a specific WRITE_OBJECTIVE.")
    entries = [entry.strip() for entry in scope.split(";") if entry.strip()]
    if not entries:
        errors.append("BUILD_APP_TASK: WRITE_SCOPE must contain exact path/operation entries or NONE.")
    if len(entries) != len(set(entries)):
        errors.append("BUILD_APP_TASK: WRITE_SCOPE contains duplicate entries.")
    for entry in entries:
        match = re.fullmatch(r"(MODIFY|ADD|DELETE) ([A-Za-z0-9_./-]+)", entry)
        if not match:
            errors.append(f"BUILD_APP_TASK: invalid WRITE_SCOPE entry {entry!r}; expected MODIFY, ADD or DELETE plus an exact relative path.")
            continue
        path = match.group(2)
        if path.startswith("/") or "*" in path or any(part == ".." for part in path.split("/")) or path.endswith("/"):
            errors.append(f"BUILD_APP_TASK: WRITE_SCOPE must use an exact safe relative path: {path}")
        lowered = path.lower()
        prohibited = path.startswith(("firmware/", "hardware/", "secrets/", "credentials/", "keys/")) or any(
            token in lowered
            for token in ("pubspec.yaml", "pubspec.lock", "gradle-wrapper", "key.properties", ".jks", ".keystore", ".p12", ".pem", ".lock", "app-release")
        )
        if packet_state != "COMPLETED" and path in {".github/workflows/app-validation.yml", ".github/workflows/app-code-validation.yml"}:
            prohibited = True
        if prohibited:
            errors.append(f"BUILD_APP_TASK: prohibited high-impact or dependency path: {path}")

    if cycles < 1 or cycles > 3:
        errors.append("BUILD_APP_TASK: MAX_REPAIR_CYCLES must be between 1 and 3 for a non-empty WRITE_SCOPE.")
    if not re.fullmatch(r"[A-Z0-9][A-Z0-9-]{7,63}", marker):
        errors.append("BUILD_APP_TASK: non-empty WRITE_SCOPE requires a unique uppercase REPAIR_COMMIT_MARKER.")
    if packet_state != "COMPLETED" and task_id and task_id not in marker:
        errors.append("BUILD_APP_TASK: REPAIR_COMMIT_MARKER must contain the exact active task ID.")
    if retry == "YES" and (packet_state != "IN_PROGRESS" or not failure or failure.upper() == "NONE"):
        errors.append("BUILD_APP_TASK: retries require IN_PROGRESS and an actual Failing step record.")
    if retry == "NO" and failure.upper() != "NONE":
        errors.append("BUILD_APP_TASK: Failing step record must be NONE while retries are disabled.")
    if "REPAIR_ALLOWLIST:" in packet:
        errors.append("BUILD_APP_TASK: legacy REPAIR_ALLOWLIST is retired; use exact WRITE_SCOPE.")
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
        if slot == "BUILD_APP_TASK" and packet_state != "NONE":
            errors.extend(_repair_contract_errors(packet, packet_state, heading_id))
        if packet_state == config["ready_status"]:
            errors.extend(_ready_packet_errors(slot, packet, heading_id))

        section = extract_prompt_section(prompts, config["prompt_start"], config["prompt_end"])
        if not section:
            errors.append(f"{slot}: matching starter section {config['prompt_start']!r} is missing.")
        else:
            required = [
                config["command"],
                f"complete active {slot}",
            ]
            if slot == "BUILD_APP_TASK":
                required.append("WRITE_OBJECTIVE/WRITE_SCOPE")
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
