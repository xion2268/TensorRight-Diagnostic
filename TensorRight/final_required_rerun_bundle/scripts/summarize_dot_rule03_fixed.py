#!/usr/bin/env python3
"""Extract and summarize the patched Dot rule03 result from a dot-module run log.

Usage:
    python3 summarize_dot_rule03_fixed.py DOT_RUN_LOG OUTPUT_DIR
"""
from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

if len(sys.argv) != 3:
    raise SystemExit("Usage: summarize_dot_rule03_fixed.py DOT_RUN_LOG OUTPUT_DIR")

log_path = Path(sys.argv[1]).expanduser().resolve()
out_dir = Path(sys.argv[2]).expanduser().resolve()
out_dir.mkdir(parents=True, exist_ok=True)

if not log_path.exists():
    raise SystemExit(f"Run log not found: {log_path}")

text = log_path.read_text(errors="replace")
rule_name = "Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)"
marker = f"====> {rule_name}"
start = text.find(marker)

summary_csv = out_dir / "dot_rule03_fixed_summary.csv"
summary_md = out_dir / "dot_rule03_fixed_summary.md"
block_txt = out_dir / "dot_rule03_fixed_block.txt"

if start < 0:
    block = ""
    status = "not_found"
    warning = ""
    runtime = ""
    failure_type = "rule_block_not_found"
    message = "The Dot rule03 block was not found in the run log."
else:
    next_marker = text.find("====> ", start + len(marker))
    block = text[start:] if next_marker < 0 else text[start:next_marker]
    lower = block.lower()
    if "[fail" in lower:
        status = "failed"
        if "timeout" in lower:
            failure_type = "timeout"
        elif "solvingerror" in lower or "unexpected solver failure" in lower:
            failure_type = "unexpected_solver_failure"
        else:
            failure_type = "verification_failed"
    elif "[success" in lower and "[warning" in lower:
        status = "success_with_warning"
        failure_type = "warning"
    elif "[success" in lower:
        status = "success"
        failure_type = ""
    else:
        status = "unknown"
        failure_type = "unknown"

    warning = "yes" if "[WARNING" in block else "no"
    runtime = ""
    for pattern in [
        r"\[SUCCESS-Overall\]: \[([0-9.eE+-]+)s\]",
        r"\[FAIL-Overall\]: \[([0-9.eE+-]+)s\]",
        r"\[SUCCESS\]: \[([0-9.eE+-]+)s\]",
        r"\[FAIL\]: \[([0-9.eE+-]+)s\]",
    ]:
        matches = re.findall(pattern, block)
        if matches:
            runtime = matches[-1]
            break

    keep = []
    for line in block.splitlines():
        s = line.strip()
        if (
            "[FAIL" in s
            or "[WARNING" in s
            or "[SUCCESS-Overall" in s
            or "Timeout" in s
            or "timeout" in s
            or "SolvingError" in s
        ):
            keep.append(s)
    message = " | ".join(keep[:8])

block_txt.write_text(block, encoding="utf-8")

with summary_csv.open("w", newline="", encoding="utf-8") as handle:
    fieldnames = ["rule_name", "status", "has_warning", "runtime_sec", "failure_type", "message_excerpt"]
    writer = csv.DictWriter(handle, fieldnames=fieldnames)
    writer.writeheader()
    writer.writerow(
        {
            "rule_name": rule_name,
            "status": status,
            "has_warning": warning,
            "runtime_sec": runtime,
            "failure_type": failure_type,
            "message_excerpt": message,
        }
    )

md_lines = [
    "# Dot rule03 fixed diagnostic summary",
    "",
    "This diagnostic temporarily patches the rule invocation from `lhs lhs` to `lhs rhs`, runs the dot executable, and restores the original source file afterward.",
    "",
    f"- Rule: **{rule_name}**",
    f"- Status: **{status}**",
    f"- Warning present: **{warning}**",
    f"- Runtime: **{runtime if runtime else 'n/a'} s**",
    f"- Failure type: **{failure_type if failure_type else 'n/a'}**",
    "",
    "## Message excerpt",
    "",
    f"`{message if message else 'No matching summary message was extracted.'}`",
    "",
    f"Full extracted rule block: `{block_txt.name}`",
]
summary_md.write_text("\n".join(md_lines) + "\n", encoding="utf-8")

print(f"Wrote {summary_csv}")
print(f"Wrote {summary_md}")
print(f"Wrote {block_txt}")
print(f"Dot rule03 fixed status: {status}")
