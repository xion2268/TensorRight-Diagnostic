#!/usr/bin/env python3
"""Create a compact markdown overview after the required TensorRight reruns.

Usage:
    python3 make_report_ready_overview.py OUTPUT_ROOT
"""
from __future__ import annotations

import csv
import sys
from pathlib import Path

if len(sys.argv) != 2:
    raise SystemExit("Usage: make_report_ready_overview.py OUTPUT_ROOT")

out_root = Path(sys.argv[1]).expanduser().resolve()
analysis_dir = out_root / "full_batch_poly" / "analysis"
dot_dir = out_root / "dot_rule03_fixed_targeted"

category_csv = analysis_dir / "category_summary_corrected_poly.csv"
status_csv = analysis_dir / "status_counts_corrected_poly.csv"
failure_csv = analysis_dir / "failure_rules_corrected_poly.csv"
warning_csv = analysis_dir / "warning_rules_corrected_poly.csv"
dot_summary_csv = dot_dir / "dot_rule03_fixed_summary.csv"
overview_md = out_root / "report_ready_overview.md"


def read_csv(path: Path) -> list[dict[str, str]]:
    if not path.exists():
        return []
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


category_rows = read_csv(category_csv)
status_rows = read_csv(status_csv)
failure_rows = read_csv(failure_csv)
warning_rows = read_csv(warning_csv)
dot_rows = read_csv(dot_summary_csv)

status_map = {row.get("status", ""): row.get("count", "0") for row in status_rows}
success = int(status_map.get("success", "0") or 0)
warning_success = int(status_map.get("success_with_warning", "0") or 0)
failed = int(status_map.get("failed", "0") or 0)
unknown = int(status_map.get("unknown", "0") or 0)
total = success + warning_success + failed + unknown
verified = success + warning_success

lines: list[str] = []
lines.append("# Report-ready overview of the required reruns")
lines.append("")
lines.append("## 1. Corrected full-batch reproduction under poly-enabled cvc5")
lines.append("")
lines.append(f"- Total parsed rules: **{total}**")
lines.append(f"- Success: **{success}**")
lines.append(f"- Success with warning: **{warning_success}**")
lines.append(f"- Failed: **{failed}**")
lines.append(f"- Unknown: **{unknown}**")
lines.append(f"- Verified including warning-success: **{verified}/{total}**")
lines.append("")
lines.append("### Category summary")
lines.append("")
lines.append("| Category | Total | Success | Warning success | Failed | Unknown | Avg runtime (s) | Max runtime (s) |")
lines.append("|---|---:|---:|---:|---:|---:|---:|---:|")
if category_rows:
    for row in category_rows:
        lines.append(
            f"| {row.get('category', '')} | {row.get('total', '')} | {row.get('success', '')} | "
            f"{row.get('success_with_warning', '')} | {row.get('failed', '')} | {row.get('unknown', '')} | "
            f"{row.get('avg_runtime_sec', '')} | {row.get('max_runtime_sec', '')} |"
        )
else:
    lines.append("| _missing_ |  |  |  |  |  |  |  |")
lines.append("")

lines.append("### Failed rules after corrected full-batch rerun")
lines.append("")
if failure_rows:
    for row in failure_rows:
        lines.append(
            f"- **{row.get('rule_name', '')}** — category={row.get('category', '')}; "
            f"failure={row.get('failure_type', '')}; runtime={row.get('runtime_sec', '')}s"
        )
else:
    lines.append("- None.")
lines.append("")

lines.append("### Warning-success rules after corrected full-batch rerun")
lines.append("")
if warning_rows:
    for row in warning_rows:
        lines.append(
            f"- **{row.get('rule_name', '')}** — category={row.get('category', '')}; "
            f"warning={row.get('failure_type', '')}; runtime={row.get('runtime_sec', '')}s"
        )
else:
    lines.append("- None.")
lines.append("")

lines.append("## 2. Separate Dot rule03 fixed diagnostic")
lines.append("")
if dot_rows:
    row = dot_rows[0]
    lines.append(f"- Rule: **{row.get('rule_name', '')}**")
    lines.append(f"- Status: **{row.get('status', '')}**")
    lines.append(f"- Warning present: **{row.get('has_warning', '')}**")
    lines.append(f"- Runtime: **{row.get('runtime_sec', '') or 'n/a'} s**")
    lines.append(f"- Failure type: **{row.get('failure_type', '') or 'n/a'}**")
else:
    lines.append("- Dot diagnostic summary missing.")
lines.append("")

lines.append("## 3. Files to use in the final report")
lines.append("")
lines.append("- `full_batch_poly/analysis/xla_rule_results_corrected_poly.csv`")
lines.append("- `full_batch_poly/analysis/category_summary_corrected_poly.csv`")
lines.append("- `full_batch_poly/analysis/failure_rules_corrected_poly.csv`")
lines.append("- `full_batch_poly/analysis/warning_rules_corrected_poly.csv`")
lines.append("- `full_batch_poly/analysis/slow_rules_corrected_poly.csv`")
lines.append("- `dot_rule03_fixed_targeted/dot_rule03_fixed_summary.md`")
lines.append("")

overview_md.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"Wrote {overview_md}")
