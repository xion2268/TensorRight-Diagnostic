import csv
from pathlib import Path
from collections import defaultdict

IN_PATH = Path("project_results/xla_rule_results.csv")
CATEGORY_OUT = Path("project_results/category_summary.csv")
FAILURE_OUT = Path("project_results/failure_rules.csv")
WARNING_OUT = Path("project_results/warning_rules.csv")
SLOW_OUT = Path("project_results/slow_rules.csv")
TOP_SLOW_N = 15

rows = []
with IN_PATH.open(newline="", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    for row in reader:
        row["runtime_float"] = float(row["runtime_sec"]) if row["runtime_sec"] else None
        rows.append(row)

summary = defaultdict(lambda: {
    "total": 0,
    "success": 0,
    "success_with_warning": 0,
    "failed": 0,
    "unknown": 0,
    "runtime_sum": 0.0,
    "runtime_count": 0,
    "max_runtime": 0.0,
})

for r in rows:
    cat = r["category"]
    status = r["status"]

    summary[cat]["total"] += 1
    if status in summary[cat]:
        summary[cat][status] += 1
    else:
        summary[cat]["unknown"] += 1

    rt = r["runtime_float"]
    if rt is not None:
        summary[cat]["runtime_sum"] += rt
        summary[cat]["runtime_count"] += 1
        summary[cat]["max_runtime"] = max(summary[cat]["max_runtime"], rt)

with CATEGORY_OUT.open("w", newline="", encoding="utf-8") as f:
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
    writer = csv.DictWriter(f, fieldnames=fieldnames)
    writer.writeheader()

    for cat, s in sorted(summary.items()):
        success_including_warnings = s["success"] + s["success_with_warning"]
        success_rate = success_including_warnings / s["total"] if s["total"] else 0
        avg_runtime = s["runtime_sum"] / s["runtime_count"] if s["runtime_count"] else 0

        writer.writerow({
            "category": cat,
            "total": s["total"],
            "success": s["success"],
            "success_with_warning": s["success_with_warning"],
            "failed": s["failed"],
            "unknown": s["unknown"],
            "success_rate_including_warnings": f"{success_rate:.3f}",
            "avg_runtime_sec": f"{avg_runtime:.6f}",
            "max_runtime_sec": f"{s['max_runtime']:.6f}",
        })

failed = [r for r in rows if r["status"] == "failed"]
warnings = [r for r in rows if r["has_warning"] == "yes"]
slow = sorted(
    [r for r in rows if r["runtime_float"] is not None],
    key=lambda x: x["runtime_float"],
    reverse=True
)[:TOP_SLOW_N]

def write_rows(path, data):
    if not data:
        path.write_text("")
        return
    with path.open("w", newline="", encoding="utf-8") as f:
        fieldnames = [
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
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for r in data:
            writer.writerow({k: r.get(k, "") for k in fieldnames})

write_rows(FAILURE_OUT, failed)
write_rows(WARNING_OUT, warnings)
write_rows(SLOW_OUT, slow)

print(f"Wrote {CATEGORY_OUT}")
print(f"Wrote {FAILURE_OUT} ({len(failed)} failed rules)")
print(f"Wrote {WARNING_OUT} ({len(warnings)} warning rules)")
print(f"Wrote {SLOW_OUT} (top {len(slow)} slow rules)")

print("\nCategory summary:")
with CATEGORY_OUT.open(encoding="utf-8") as f:
    print(f.read())

print("Failed rules:")
for r in failed:
    print(f"- [{r['category']}] {r['rule_name']} | {r['failure_type']} | {r['runtime_sec']}s")
