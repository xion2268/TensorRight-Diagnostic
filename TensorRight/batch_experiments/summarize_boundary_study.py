from pathlib import Path
import csv
import re

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "experiments" / "boundary_study_slice_pad"
ANALYSIS = ROOT / "analysis_outputs"

ANALYSIS.mkdir(parents=True, exist_ok=True)

variants = ["B0", "I1", "I2", "S1", "S2"]
rows = []

def read_text(path: Path) -> str:
    return path.read_text(errors="replace") if path.exists() else ""

def extract_all(pattern: str, text: str):
    return re.findall(pattern, text)

for variant in variants:
    vdir = OUT / variant
    final_status = read_text(vdir / "final_status.txt").strip()
    final_budget = read_text(vdir / "final_budget_sec.txt").strip()
    build_exit = read_text(vdir / "build_exit_code.txt").strip()

    chosen_run_log = ""
    chosen_budget = ""
    exit_code = ""
    wall_seconds = ""
    max_rss = ""
    final_attempt_status = ""

    for budget in ["60", "300", "900"]:
        rdir = vdir / f"{budget}s"
        if rdir.exists():
            chosen_budget = budget
            chosen_run_log = read_text(rdir / "run.log")
            exit_code = read_text(rdir / "exit_code.txt").strip()
            final_attempt_status = read_text(rdir / "status.txt").strip()

            time_meta = read_text(rdir / "time_meta.txt")
            m_wall = re.search(r"WALL_SECONDS=([0-9.]+)", time_meta)
            m_rss = re.search(r"MAX_RSS_KB=([0-9.]+)", time_meta)
            wall_seconds = m_wall.group(1) if m_wall else ""
            max_rss = m_rss.group(1) if m_rss else ""

            if final_attempt_status == "SUCCESS":
                break

    success_runtime = ""
    m = re.search(r"\[SUCCESS-Overall\]: \[([0-9.eE+-]+)s\]", chosen_run_log)
    if m:
        success_runtime = m.group(1)

    all_conditions = "; ".join(extract_all(r"# all conditions: ([0-9]+)", chosen_run_log))
    all_accesses = "; ".join(extract_all(r"# all accesses: ([0-9]+)", chosen_run_log))
    filtered_conditions = "; ".join(extract_all(r"# filtered conditions: ([0-9]+)", chosen_run_log))
    filtered_accesses = "; ".join(extract_all(r"# filtered accesses: ([0-9]+)", chosen_run_log))
    bounded_tasks = "; ".join(extract_all(r"Number of bounded verification tasks: ([0-9]+)", chosen_run_log))
    inferred_bounds = " | ".join(extract_all(r"Inferred bounds: (.+)", chosen_run_log))

    transcript_exists = "yes" if list(vdir.glob("*_rule04_transcript.smt2")) else "no"

    rows.append({
        "variant": variant,
        "final_status": final_status,
        "final_budget_sec": final_budget,
        "build_exit_code": build_exit,
        "last_attempt_budget_sec": chosen_budget,
        "last_attempt_status": final_attempt_status,
        "last_attempt_exit_code": exit_code,
        "wall_seconds_last_attempt": wall_seconds,
        "max_rss_kb_last_attempt": max_rss,
        "success_overall_runtime_sec": success_runtime,
        "all_conditions_seq": all_conditions,
        "all_accesses_seq": all_accesses,
        "filtered_conditions_seq": filtered_conditions,
        "filtered_accesses_seq": filtered_accesses,
        "bounded_tasks_seq": bounded_tasks,
        "inferred_bounds_seq": inferred_bounds,
        "transcript_exists": transcript_exists,
    })

csv_path = ANALYSIS / "boundary_study_summary.csv"
with csv_path.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    writer.writeheader()
    writer.writerows(rows)

md_path = ANALYSIS / "boundary_study_summary.md"
with md_path.open("w") as f:
    f.write("# Boundary Study Summary: `Slice(Pad(A)) ⇒ A`\n\n")
    f.write("| Variant | Final status | Budget | Success runtime (s) | Conditions | Accesses | Tasks | Transcript |\n")
    f.write("|---|---|---:|---:|---|---|---|---|\n")
    for row in rows:
        f.write(
            f"| {row['variant']} | {row['final_status']} | {row['final_budget_sec']} | "
            f"{row['success_overall_runtime_sec']} | {row['all_conditions_seq']} | "
            f"{row['all_accesses_seq']} | {row['bounded_tasks_seq']} | {row['transcript_exists']} |\n"
        )

    f.write("\n## Interpretation guide\n\n")
    f.write("- `SUCCESS_AT_60s`: tractable.\n")
    f.write("- `SUCCESS_AT_300s`: moderately hard.\n")
    f.write("- `SUCCESS_AT_900s`: very hard but finite.\n")
    f.write("- `TIMEOUT_AT_900s`: practically intractable under the study budget.\n")
    f.write("- `OTHER_FAIL_AT_*`: execution ended for a non-timeout reason and should be inspected manually.\n")

print(f"Wrote {csv_path}")
print(f"Wrote {md_path}")
