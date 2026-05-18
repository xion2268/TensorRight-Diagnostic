from pathlib import Path
import csv
import re

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "experiments" / "boundary_scan_60s_slice_pad"
ANALYSIS = ROOT / "analysis_outputs"

ANALYSIS.mkdir(parents=True, exist_ok=True)

variants = [
    ("D0", "Baseline"),
    ("D1", "newMap(rcSize) + sz>=1"),
    ("D2", "newMap(rcSize) + sz>=0"),
    ("D3", "newMap(rcSize), no size lower bound"),
    ("H1", "remove explicit rcHigh>=0"),
]

def read_text(path: Path) -> str:
    return path.read_text(errors="replace") if path.exists() else ""

def extract_all(pattern: str, text: str):
    return re.findall(pattern, text)

rows = []

for variant, description in variants:
    vdir = OUT / variant
    status = read_text(vdir / "status.txt").strip()
    build_exit = read_text(vdir / "build_exit_code.txt").strip()
    run_exit = read_text(vdir / "run_exit_code.txt").strip()
    run_log = read_text(vdir / "run.log")
    time_meta = read_text(vdir / "time_meta.txt")

    wall_seconds = ""
    max_rss_kb = ""

    m_wall = re.search(r"WALL_SECONDS=([0-9.]+)", time_meta)
    m_rss = re.search(r"MAX_RSS_KB=([0-9.]+)", time_meta)
    if m_wall:
        wall_seconds = m_wall.group(1)
    if m_rss:
        max_rss_kb = m_rss.group(1)

    success_runtime = ""
    m = re.search(r"\[SUCCESS-Overall\]: \[([0-9.eE+-]+)s\]", run_log)
    if m:
        success_runtime = m.group(1)

    all_conditions = "; ".join(extract_all(r"# all conditions: ([0-9]+)", run_log))
    all_accesses = "; ".join(extract_all(r"# all accesses: ([0-9]+)", run_log))
    filtered_conditions = "; ".join(extract_all(r"# filtered conditions: ([0-9]+)", run_log))
    filtered_accesses = "; ".join(extract_all(r"# filtered accesses: ([0-9]+)", run_log))
    bounded_tasks = "; ".join(extract_all(r"Number of bounded verification tasks: ([0-9]+)", run_log))
    inferred_bounds = " | ".join(extract_all(r"Inferred bounds: (.+)", run_log))

    transcript_exists = "yes" if list(vdir.glob("*_rule04_transcript.smt2")) else "no"

    rows.append({
        "variant": variant,
        "description": description,
        "status": status,
        "build_exit_code": build_exit,
        "run_exit_code": run_exit,
        "wall_seconds": wall_seconds,
        "max_rss_kb": max_rss_kb,
        "success_overall_runtime_sec": success_runtime,
        "all_conditions_seq": all_conditions,
        "all_accesses_seq": all_accesses,
        "filtered_conditions_seq": filtered_conditions,
        "filtered_accesses_seq": filtered_accesses,
        "bounded_tasks_seq": bounded_tasks,
        "inferred_bounds_seq": inferred_bounds,
        "transcript_exists": transcript_exists,
    })

csv_path = ANALYSIS / "boundary_scan_60s_summary.csv"
with csv_path.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    writer.writeheader()
    writer.writerows(rows)

md_path = ANALYSIS / "boundary_scan_60s_summary.md"
with md_path.open("w") as f:
    f.write("# 60s Boundary Scan Summary: `Slice(Pad(A)) ⇒ A`\n\n")
    f.write("| Variant | Meaning | Status | Wall time (s) | Success runtime (s) | Conditions | Accesses | Tasks |\n")
    f.write("|---|---|---|---:|---:|---|---|---|\n")
    for row in rows:
        f.write(
            f"| {row['variant']} | {row['description']} | {row['status']} | "
            f"{row['wall_seconds']} | {row['success_overall_runtime_sec']} | "
            f"{row['all_conditions_seq']} | {row['all_accesses_seq']} | "
            f"{row['bounded_tasks_seq']} |\n"
        )

    f.write("\n## Reading the statuses\n\n")
    f.write("- `SUCCESS_60S`: completed within the common 60-second tractability budget.\n")
    f.write("- `TIMEOUT_60S`: did not complete within 60 seconds.\n")
    f.write("- `OTHER_FAIL_60S`: terminated for a non-timeout reason and needs inspection.\n")
    f.write("- `BUILD_FAIL`: generated Haskell variant did not compile.\n")

print(f"Wrote {csv_path}")
print(f"Wrote {md_path}")
