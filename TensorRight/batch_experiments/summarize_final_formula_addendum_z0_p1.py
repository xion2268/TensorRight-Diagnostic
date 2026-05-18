\
from pathlib import Path
import csv
import re

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "experiments" / "final_formula_addendum_z0_p1"
ANALYSIS = ROOT / "analysis_outputs"
ANALYSIS.mkdir(parents=True, exist_ok=True)

variants = [
    ("Z0", "newMap(rcSize) + sz == 0"),
    ("P1", "newMap(rcSize) + sz >= 2"),
]

def read_text(path: Path) -> str:
    return path.read_text(errors="replace").strip() if path.exists() else ""

rows = []
for variant, meaning in variants:
    vdir = OUT / variant
    log = read_text(vdir / "run.log")
    tm = read_text(vdir / "time_meta.txt")
    wall = re.search(r"WALL_SECONDS=([0-9.]+)", tm)
    rss = re.search(r"MAX_RSS_KB=([0-9.]+)", tm)
    success_runtime = re.search(r"\[SUCCESS-Overall\]: \[([0-9.eE+-]+)s\]", log)
    started = re.findall(r"\[STAGE-START\]: ([^\n]+)", log)
    ended = re.findall(r"\[STAGE-END\]: ([^,\n]+), elapsed=([0-9.eE+-]+)s", log)

    rows.append({
        "variant": variant,
        "meaning": meaning,
        "status": read_text(vdir / "status.txt"),
        "run_exit_code": read_text(vdir / "run_exit_code.txt"),
        "wall_seconds": wall.group(1) if wall else "",
        "max_rss_kb": rss.group(1) if rss else "",
        "success_overall_runtime_sec": success_runtime.group(1) if success_runtime else "",
        "last_timing_marker": read_text(vdir / "last_timing_marker.txt"),
        "started_stages": " | ".join(started),
        "completed_stages": " | ".join(f"{n}:{t}s" for n, t in ended),
    })

csv_path = ANALYSIS / "final_formula_addendum_z0_p1_summary.csv"
md_path = ANALYSIS / "final_formula_addendum_z0_p1_summary.md"

with csv_path.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    writer.writeheader()
    writer.writerows(rows)

with md_path.open("w") as f:
    f.write("# Final Formula Addendum: Z0 vs P1\n\n")
    f.write("| Variant | Meaning | Status | Wall (s) | Success runtime (s) | Last timing marker |\n")
    f.write("|---|---|---|---:|---:|---|\n")
    for r in rows:
        f.write(
            f"| {r['variant']} | {r['meaning']} | {r['status']} | {r['wall_seconds']} | "
            f"{r['success_overall_runtime_sec']} | `{r['last_timing_marker']}` |\n"
        )
    f.write("\n## Started stages\n\n")
    for r in rows:
        f.write(f"- **{r['variant']}**: {r['started_stages']}\n")
    f.write("\n## Completed stages\n\n")
    for r in rows:
        f.write(f"- **{r['variant']}**: {r['completed_stages']}\n")

print(csv_path)
print(md_path)
