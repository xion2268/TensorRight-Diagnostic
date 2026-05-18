#!/usr/bin/env python3
"""Summarize rule-level TensorRight verification CSV into report-ready CSVs.

Usage:
    python3 summarize_xla_results_flexible.py INPUT_RULE_CSV OUTPUT_DIR
"""
from __future__ import annotations

import csv
import sys
from collections import defaultdict
from pathlib import Path

if len(sys.argv) != 3:
    raise SystemExit("Usage: summarize_xla_results_flexible.py INPUT_RULE_CSV OUTPUT_DIR")

in_path = Path(sys.argv[1]).expanduser().resolve()
out_dir = Path(sys.argv[2]).expanduser().resolve()
out_dir.mkdir(parents=True, exist_ok=True)

if not in_path.exists():
    raise SystemExit(f"Input CSV not found: {in_path}")

category_out = out_dir / "category_summary_corrected_poly.csv"
failure_out = out_dir / "failure_rules_corrected_poly.csv"
warning_out = out_dir / "warning_rules_corrected_poly.csv"
slow_out = out_dir / "slow_rules_corrected_poly.csv"
status_out = out_dir / "status_counts_corrected_poly.csv"
summary_md_out = out_dir / "full_batch_corrected_poly_summary.md"
top_slow_n = 15

rows: list[dict[str, str | float | None]] = []
with in_path.open(newline="", encoding="utf-8") as handle:
    reader = csv.DictReader(handle)
    for row in reader:
        runtime_raw = row.get("runtime_sec", "") or ""
        row["runtime_float"] = float(runtime_raw) if runtime_raw else None
        rows.append(row)

summary = defaultdict(
    lambda: {
        "total": 0,
        "success": 0,
        "success_with_warning": 0,
        "failed": 0,
        "unknown": 0,
        "runtime_sum": 0.0,
        "runtime_count": 0,
        "max_runtime": 0.0,
    }
)
status_counts: dict[str, int] = defaultdict(int)

for row in rows:
    category = str(row.get("category", "other"))
    status = str(row.get("status", "unknown"))
    status_counts[status] += 1
    summary[category]["total"] += 1
    if status in summary[category]:
        summary[category][status] += 1
    else:
        summary[category]["unknown"] += 1

    runtime = row.get("runtime_float")
    if isinstance(runtime, float):
        summary[category]["runtime_sum"] += runtime
        summary[category]["runtime_count"] += 1
        summary[category]["max_runtime"] = max(summary[category]["max_runtime"], runtime)

with category_out.open("w", newline="", encoding="utf-8") as handle:
    fieldnames = [
        "category",
        "total",
        "success",
        "success_with_warning",
        "failed",
        "unknown",
        "success_rate_including_warnings",
        "avg_runtime_sec",
        "max_runtime_sec",
    ]
    writer = csv.DictWriter(handle, fieldnames=fieldnames)
    writer.writeheader()
    for category, data in sorted(summary.items()):
        total = int(data["total"])
        success_including_warnings = int(data["success"]) + int(data["success_with_warning"])
        success_rate = success_including_warnings / total if total else 0.0
        runtime_count = int(data["runtime_count"])
        avg_runtime = float(data["runtime_sum"]) / runtime_count if runtime_count else 0.0
        writer.writerow(
            {
                "category": category,
                "total": total,
                "success": data["success"],
                "success_with_warning": data["success_with_warning"],
                "failed": data["failed"],
                "unknown": data["unknown"],
                "success_rate_including_warnings": f"{success_rate:.3f}",
                "avg_runtime_sec": f"{avg_runtime:.6f}",
                "max_runtime_sec": f"{float(data['max_runtime']):.6f}",
            }
        )

with status_out.open("w", newline="", encoding="utf-8") as handle:
    writer = csv.DictWriter(handle, fieldnames=["status", "count"])
    writer.writeheader()
    for status, count in sorted(status_counts.items()):
        writer.writerow({"status": status, "count": count})

failed = [row for row in rows if row.get("status") == "failed"]
warnings = [row for row in rows if row.get("has_warning") == "yes"]
slow = sorted(
    [row for row in rows if isinstance(row.get("runtime_float"), float)],
    key=lambda item: float(item["runtime_float"]),
    reverse=True,
)[:top_slow_n]

selected_fields = [
    "rule_name",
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


def write_selected(path: Path, data: list[dict[str, str | float | None]]) -> None:
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=selected_fields)
        writer.writeheader()
        for row in data:
            writer.writerow({field: row.get(field, "") for field in selected_fields})


write_selected(failure_out, failed)
write_selected(warning_out, warnings)
write_selected(slow_out, slow)

success_total = status_counts.get("success", 0)
warning_total = status_counts.get("success_with_warning", 0)
failed_total = status_counts.get("failed", 0)
unknown_total = status_counts.get("unknown", 0)
verified_total = success_total + warning_total
rule_total = len(rows)

md_lines: list[str] = []
md_lines.append("# Corrected full-batch poly-cvc5 summary")
md_lines.append("")
md_lines.append(f"- Total parsed rules: **{rule_total}**")
md_lines.append(f"- Success: **{success_total}**")
md_lines.append(f"- Success with warning: **{warning_total}**")
md_lines.append(f"- Failed: **{failed_total}**")
md_lines.append(f"- Unknown: **{unknown_total}**")
md_lines.append(f"- Verified including warning-success: **{verified_total}/{rule_total}**")
md_lines.append("")
md_lines.append("## Category summary")
md_lines.append("")
md_lines.append("| Category | Total | Success | Warning success | Failed | Unknown | Avg runtime (s) | Max runtime (s) |")
md_lines.append("|---|---:|---:|---:|---:|---:|---:|---:|")
for category, data in sorted(summary.items()):
    total = int(data["total"])
    runtime_count = int(data["runtime_count"])
    avg_runtime = float(data["runtime_sum"]) / runtime_count if runtime_count else 0.0
    md_lines.append(
        f"| {category} | {total} | {data['success']} | {data['success_with_warning']} | "
        f"{data['failed']} | {data['unknown']} | {avg_runtime:.6f} | {float(data['max_runtime']):.6f} |"
    )
md_lines.append("")
md_lines.append("## Failed rules")
md_lines.append("")
if failed:
    for row in failed:
        md_lines.append(
            f"- **{row.get('rule_name', '')}** — {row.get('failure_type', '')}; "
            f"runtime={row.get('runtime_sec', '')}s"
        )
else:
    md_lines.append("- None.")
md_lines.append("")
md_lines.append("## Warning-success rules")
md_lines.append("")
if warnings:
    for row in warnings:
        md_lines.append(
            f"- **{row.get('rule_name', '')}** — {row.get('failure_type', '')}; "
            f"runtime={row.get('runtime_sec', '')}s"
        )
else:
    md_lines.append("- None.")
md_lines.append("")
summary_md_out.write_text("\n".join(md_lines) + "\n", encoding="utf-8")

print(f"Wrote {category_out}")
print(f"Wrote {failure_out} ({len(failed)} failed rules)")
print(f"Wrote {warning_out} ({len(warnings)} warning rules)")
print(f"Wrote {slow_out} (top {len(slow)} slow rules)")
print(f"Wrote {status_out}")
print(f"Wrote {summary_md_out}")
print("")
print("Status summary:")
for status, count in sorted(status_counts.items()):
    print(f"  {status}: {count}")
