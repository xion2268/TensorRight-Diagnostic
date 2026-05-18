\
from pathlib import Path
import csv
import re

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "experiments" / "higher_rank_diagnostic_dot_pad"
ANALYSIS = ROOT / "analysis_outputs"
ANALYSIS.mkdir(parents=True, exist_ok=True)

targets = [
    ("dot_rule01", "Dot rule01"),
    ("pad_rule02", "Pad rule02"),
]

task_end_re = re.compile(r"\[TASK-END\]: ndim=(.+), elapsed=([0-9.eE+-]+)s")
task_start_re = re.compile(r"\[TASK-START\]: ndim=(.+)")
probe_ndim_re = re.compile(r"\[HIGHER-RANK-PROBE-NDIM\]: (.+)")
probe_config_re = re.compile(r"\[HIGHER-RANK-PROBE\]: requested ranks=(.+)")

summary_rows = []
task_rows = []

def read_text(path: Path) -> str:
    return path.read_text(errors="replace").strip() if path.exists() else ""

for key, label in targets:
    tdir = OUT / key
    log = read_text(tdir / "run.log")
    tm = read_text(tdir / "time_meta.txt")
    wall = re.search(r"WALL_SECONDS=([0-9.]+)", tm)
    rss = re.search(r"MAX_RSS_KB=([0-9.]+)", tm)
    probe_ndims = set(probe_ndim_re.findall(log))
    task_ends = task_end_re.findall(log)
    task_starts = task_start_re.findall(log)
    probe_configs = probe_config_re.findall(log)

    completed_probe_tasks = 0
    completed_theorem_tasks = 0

    for ndim, elapsed in task_ends:
        is_probe = ndim in probe_ndims
        if is_probe:
            completed_probe_tasks += 1
        else:
            completed_theorem_tasks += 1
        task_rows.append({
            "target": key,
            "label": label,
            "ndim": ndim,
            "elapsed_seconds": elapsed,
            "is_manual_higher_rank_probe": "yes" if is_probe else "no",
        })

    summary_rows.append({
        "target": key,
        "label": label,
        "status": read_text(tdir / "status.txt"),
        "run_exit_code": read_text(tdir / "run_exit_code.txt"),
        "wall_seconds": wall.group(1) if wall else "",
        "max_rss_kb": rss.group(1) if rss else "",
        "probe_config": " | ".join(probe_configs),
        "manual_probe_tasks_announced": len(probe_ndims),
        "task_start_events": len(task_starts),
        "task_end_events": len(task_ends),
        "completed_theorem_tasks": completed_theorem_tasks,
        "completed_manual_higher_rank_probe_tasks": completed_probe_tasks,
    })

summary_csv = ANALYSIS / "higher_rank_diagnostic_dot_pad_summary.csv"
tasks_csv = ANALYSIS / "higher_rank_diagnostic_dot_pad_task_times.csv"
summary_md = ANALYSIS / "higher_rank_diagnostic_dot_pad_summary.md"

with summary_csv.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(summary_rows[0].keys()))
    writer.writeheader()
    writer.writerows(summary_rows)

with tasks_csv.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(task_rows[0].keys()) if task_rows else ["target", "label", "ndim", "elapsed_seconds", "is_manual_higher_rank_probe"])
    writer.writeheader()
    writer.writerows(task_rows)

with summary_md.open("w") as f:
    f.write("# Higher-Rank Diagnostic Probe Summary\n\n")
    f.write("| Target | Status | Wall (s) | Manual probe tasks announced | Completed theorem tasks | Completed manual 3D/4D probe tasks |\n")
    f.write("|---|---|---:|---:|---:|---:|\n")
    for r in summary_rows:
        f.write(
            f"| {r['label']} | {r['status']} | {r['wall_seconds']} | {r['manual_probe_tasks_announced']} | "
            f"{r['completed_theorem_tasks']} | {r['completed_manual_higher_rank_probe_tasks']} |\n"
        )
    f.write("\nDetailed per-task timings are in `higher_rank_diagnostic_dot_pad_task_times.csv`.\n")
    f.write("\nManual 3D/4D tasks are diagnostic probes beyond TensorRight's inferred sufficient bound; they are used to study practical runtime scaling, not to alter the theorem-backed proof obligation set.\n")

print(summary_csv)
print(tasks_csv)
print(summary_md)
