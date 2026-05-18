#!/usr/bin/env python3
"""Parse a TensorRight full-batch XLA verification log into rule-level CSV.

Usage:
    python3 parse_xla_log_flexible.py INPUT_LOG OUTPUT_CSV
"""
from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

if len(sys.argv) != 3:
    raise SystemExit("Usage: parse_xla_log_flexible.py INPUT_LOG OUTPUT_CSV")

log_path = Path(sys.argv[1]).expanduser().resolve()
out_path = Path(sys.argv[2]).expanduser().resolve()

if not log_path.exists():
    raise SystemExit(f"Input log not found: {log_path}")

text = log_path.read_text(errors="replace")
lines = text.splitlines()


def main_operator(rule: str) -> str:
    rule = rule.strip()
    m = re.match(r"([A-Za-z0-9_]+)\(", rule)
    if m:
        return m.group(1)
    m = re.match(r"([A-Za-z0-9_]+)\s*⇒", rule)
    if m:
        return m.group(1)
    return "Unknown"


def classify_category(rule: str) -> str:
    r = rule.lower()
    if "conv" in r:
        return "conv"
    if "dot" in r:
        return "dot"
    if "reduce" in r:
        return "reduce"
    if "dynamicupdateslice" in r or "dynamic update" in r:
        return "dynamic_update_slice"
    if "dynamicslice" in r or "dynamic slice" in r:
        return "dynamic_slice"
    if "slice" in r:
        return "slice"
    if "pad" in r:
        return "pad"
    if "concat" in r:
        return "concat"
    if "broadcast" in r:
        return "broadcast"
    if "transpose" in r or "reverse" in r or "relabel" in r:
        return "layout_like"
    if "rem(" in r or "divide" in r or "div(" in r:
        return "div_rem"
    if "exp(" in r:
        return "exp_nonlinear"
    if any(x in r for x in ["add(", "sub(", "mul(", "negate", "abs("]):
        return "elementwise_arithmetic"
    if any(x in r for x in ["and(", "or(", "not(", "gt(", "lt(", "ge(", "le(", "eqv(", "ne("]):
        return "logical_comparison"
    if "iota" in r:
        return "iota"
    if any(x in r for x in ["max(", "min(", "clamp", "select"]):
        return "min_max_clamp_select"
    return "other"


def extract_inferred_bounds(block: str) -> str:
    matches = re.findall(r"Inferred bounds:\s*(.*)", block)
    return " ; ".join(x.strip() for x in matches) if matches else ""


def extract_bounded_tasks(block: str) -> str:
    matches = re.findall(r"Number of bounded verification tasks:\s*([0-9]+)", block)
    return " ; ".join(matches) if matches else ""


def extract_runtime(block: str) -> float | None:
    patterns = [
        r"\[SUCCESS-Overall\]: \[([0-9.eE+-]+)s\]",
        r"\[FAIL-Overall\]: \[([0-9.eE+-]+)s\]",
        r"\[SUCCESS\]: \[([0-9.eE+-]+)s\]",
        r"\[FAIL\]: \[([0-9.eE+-]+)s\]",
    ]
    for pattern in patterns:
        matches = re.findall(pattern, block)
        if matches:
            try:
                return float(matches[-1])
            except ValueError:
                return None
    return None


def extract_solver(block: str) -> str:
    lower = block.lower()
    solvers: list[str] = []
    if "z3" in lower:
        solvers.append("z3")
    if "cvc5" in lower:
        solvers.append("cvc5")
    return "+".join(solvers)


def classify_status_and_failure(block: str) -> tuple[str, str]:
    lower = block.lower()
    has_fail = "[fail" in lower
    has_success = "[success" in lower
    has_warning = "[warning" in lower

    if has_fail:
        if "timeout" in lower:
            return "failed", "timeout"
        if (
            "prematurely ended communication" in lower
            or "seg-fault" in lower
            or "end of file" in lower
            or "cannot use --nl-cov without libpoly" in lower
        ):
            return "failed", "solver_crash_or_configuration_failure"
        if "unexpected solver failure" in lower or "solvingerror" in lower:
            return "failed", "unexpected_solver_failure"
        return "failed", "verification_failed"

    if has_success and has_warning:
        if "timeout" in lower:
            return "success_with_warning", "warning_timeout_or_accessibility"
        return "success_with_warning", "warning"

    if has_success:
        return "success", ""

    return "unknown", "unknown"


def short_failure_message(block: str) -> str:
    keep: list[str] = []
    for line in block.splitlines():
        s = line.strip()
        if (
            "[FAIL" in s
            or "[WARNING" in s
            or "Timeout" in s
            or "timeout" in s
            or "SolvingError" in s
            or "prematurely ended" in s
            or "seg-fault" in s
            or "Cannot use --nl-cov without LibPoly" in s
        ):
            keep.append(s)
    return " | ".join(keep[:6])


records: list[dict[str, str]] = []
current_rule: str | None = None
current_block: list[str] = []


def flush_rule() -> None:
    global current_rule, current_block
    if current_rule is None:
        return
    block = "\n".join(current_block)
    status, failure_type = classify_status_and_failure(block)
    runtime = extract_runtime(block)
    records.append(
        {
            "rule_name": current_rule,
            "main_operator": main_operator(current_rule),
            "category": classify_category(current_rule),
            "status": status,
            "runtime_sec": "" if runtime is None else f"{runtime:.6f}",
            "has_warning": "yes" if "[WARNING" in block else "no",
            "failure_type": failure_type,
            "solver_in_failure": extract_solver(block),
            "inferred_bounds": extract_inferred_bounds(block),
            "bounded_tasks": extract_bounded_tasks(block),
            "message_excerpt": short_failure_message(block),
        }
    )


for line in lines:
    if line.startswith("====> "):
        flush_rule()
        current_rule = line.replace("====> ", "", 1).strip()
        current_block = []
    else:
        current_block.append(line)

flush_rule()

out_path.parent.mkdir(parents=True, exist_ok=True)
fieldnames = [
    "rule_name",
    "main_operator",
    "category",
    "status",
    "runtime_sec",
    "has_warning",
    "failure_type",
    "solver_in_failure",
    "inferred_bounds",
    "bounded_tasks",
    "message_excerpt",
]
with out_path.open("w", newline="", encoding="utf-8") as handle:
    writer = csv.DictWriter(handle, fieldnames=fieldnames)
    writer.writeheader()
    writer.writerows(records)

print(f"Wrote {len(records)} rules to {out_path}")

status_counts: dict[str, int] = {}
for row in records:
    status_counts[row["status"]] = status_counts.get(row["status"], 0) + 1
print("\nStatus counts:")
for key, value in sorted(status_counts.items()):
    print(f"{key}: {value}")

category_counts: dict[tuple[str, str], int] = {}
for row in records:
    key = (row["category"], row["status"])
    category_counts[key] = category_counts.get(key, 0) + 1
print("\nCategory/status counts:")
for (category, status), count in sorted(category_counts.items()):
    print(f"{category:28s} {status:24s} {count}")
