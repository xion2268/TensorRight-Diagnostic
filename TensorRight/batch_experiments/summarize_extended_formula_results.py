\
from pathlib import Path
import csv
import re

ROOT = Path(__file__).resolve().parents[2]
ANALYSIS = ROOT / "analysis_outputs"
ANALYSIS.mkdir(parents=True, exist_ok=True)

def summarize_formula(exp_dir_name: str, out_prefix: str):
    OUT = ROOT / "experiments" / exp_dir_name
    variants = [
        ("D2", "newMap(rcSize) + sz>=0"),
        ("D3", "newMap(rcSize), no size lower bound"),
        ("H1", "remove explicit rcHigh>=0"),
    ]
    rows = []
    for variant, meaning in variants:
        vdir = OUT / variant
        def read(name):
            p = vdir / name
            return p.read_text(errors="replace").strip() if p.exists() else ""
        run_log = read("run.log")
        time_meta = read("time_meta.txt")
        wall = re.search(r"WALL_SECONDS=([0-9.]+)", time_meta)
        rss = re.search(r"MAX_RSS_KB=([0-9.]+)", time_meta)
        started = re.findall(r"\[STAGE-START\]: ([^\n]+)", run_log)
        ended = re.findall(r"\[STAGE-END\]: ([^,\n]+), elapsed=([0-9.eE+-]+)s", run_log)
        rows.append({
            "variant": variant,
            "meaning": meaning,
            "status": read("status.txt"),
            "run_exit_code": read("run_exit_code.txt"),
            "wall_seconds": wall.group(1) if wall else "",
            "max_rss_kb": rss.group(1) if rss else "",
            "last_timing_marker": read("last_timing_marker.txt"),
            "started_stages": " | ".join(started),
            "completed_stages": " | ".join(f"{n}:{t}s" for n, t in ended),
        })

    csv_path = ANALYSIS / f"{out_prefix}_summary.csv"
    md_path = ANALYSIS / f"{out_prefix}_summary.md"
    with csv_path.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)
    with md_path.open("w") as f:
        f.write(f"# {out_prefix.replace('_', ' ').title()} Summary\n\n")
        f.write("| Variant | Meaning | Status | Wall (s) | Last timing marker |\n")
        f.write("|---|---|---|---:|---|\n")
        for r in rows:
            f.write(f"| {r['variant']} | {r['meaning']} | {r['status']} | {r['wall_seconds']} | `{r['last_timing_marker']}` |\n")
        f.write("\n## Started stages\n\n")
        for r in rows:
            f.write(f"- **{r['variant']}**: {r['started_stages']}\n")
        f.write("\n## Completed stages\n\n")
        for r in rows:
            f.write(f"- **{r['variant']}**: {r['completed_stages']}\n")
    print(csv_path)
    print(md_path)

summarize_formula("extended_formula_timeout_stage_60s", "extended_formula_timeout_stage_60s")
summarize_formula("extended_formula_long_probe_300s", "extended_formula_long_probe_300s")
