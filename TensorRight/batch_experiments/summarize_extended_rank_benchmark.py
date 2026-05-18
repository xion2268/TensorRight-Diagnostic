\
from pathlib import Path
import csv
import re

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "experiments" / "extended_rank_task_benchmark"
ANALYSIS = ROOT / "analysis_outputs"
ANALYSIS.mkdir(parents=True, exist_ok=True)

modules = ["dot", "pad", "reduce", "dyupslice"]

summary_rows = []
task_rows = []
stage_rows = []

task_start_re = re.compile(r"\[TASK-START\]: ndim=(.+)")
task_end_re = re.compile(r"\[TASK-END\]: ndim=(.+), elapsed=([0-9.eE+-]+)s")
stage_start_re = re.compile(r"\[STAGE-START\]: ([^\n]+)")
stage_end_re = re.compile(r"\[STAGE-END\]: ([^,\n]+), elapsed=([0-9.eE+-]+)s")
bound_end_re = re.compile(r"\[BOUND-INFERENCE-END\]: elapsed=([0-9.eE+-]+)s")

for module in modules:
    mdir = OUT / module
    def read(name):
        p = mdir / name
        return p.read_text(errors="replace").strip() if p.exists() else ""
    log = read("run.log")
    time_meta = read("time_meta.txt")
    wall = re.search(r"WALL_SECONDS=([0-9.]+)", time_meta)
    rss = re.search(r"MAX_RSS_KB=([0-9.]+)", time_meta)
    task_ends = task_end_re.findall(log)
    stage_ends = stage_end_re.findall(log)
    bounds = bound_end_re.findall(log)

    summary_rows.append({
        "module": module,
        "status": read("status.txt"),
        "run_exit_code": read("run_exit_code.txt"),
        "wall_seconds": wall.group(1) if wall else "",
        "max_rss_kb": rss.group(1) if rss else "",
        "bound_inference_events": len(bounds),
        "bound_inference_total_seconds": sum(float(x) for x in bounds) if bounds else 0.0,
        "task_end_events": len(task_ends),
        "task_total_seconds": sum(float(t) for _, t in task_ends) if task_ends else 0.0,
        "stage_end_events": len(stage_ends),
    })

    for ndim, elapsed in task_ends:
        task_rows.append({
            "module": module,
            "ndim": ndim,
            "elapsed_seconds": elapsed,
        })

    for stage, elapsed in stage_ends:
        stage_rows.append({
            "module": module,
            "stage": stage,
            "elapsed_seconds": elapsed,
        })

summary_csv = ANALYSIS / "extended_rank_task_benchmark_summary.csv"
tasks_csv = ANALYSIS / "extended_rank_task_times.csv"
stages_csv = ANALYSIS / "extended_rank_stage_times.csv"
summary_md = ANALYSIS / "extended_rank_task_benchmark_summary.md"

with summary_csv.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(summary_rows[0].keys()))
    writer.writeheader()
    writer.writerows(summary_rows)

with tasks_csv.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(task_rows[0].keys()) if task_rows else ["module", "ndim", "elapsed_seconds"])
    writer.writeheader()
    writer.writerows(task_rows)

with stages_csv.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(stage_rows[0].keys()) if stage_rows else ["module", "stage", "elapsed_seconds"])
    writer.writeheader()
    writer.writerows(stage_rows)

with summary_md.open("w") as f:
    f.write("# Expanded Rank-Task Benchmark Summary\n\n")
    f.write("| Module | Status | Wall (s) | Bound inference events | Bound inference total (s) | Task events | Task total (s) | Stage-end events |\n")
    f.write("|---|---|---:|---:|---:|---:|---:|---:|\n")
    for r in summary_rows:
        f.write(
            f"| {r['module']} | {r['status']} | {r['wall_seconds']} | {r['bound_inference_events']} | "
            f"{r['bound_inference_total_seconds']:.6f} | {r['task_end_events']} | {r['task_total_seconds']:.6f} | {r['stage_end_events']} |\n"
        )
    f.write("\nDetailed task and stage CSV files were also generated.\n")

print(summary_csv)
print(tasks_csv)
print(stages_csv)
print(summary_md)
