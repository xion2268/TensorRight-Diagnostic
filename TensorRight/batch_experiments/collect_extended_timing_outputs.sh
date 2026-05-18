\
#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
cd "$ROOT" || exit 1

OUT="$ROOT/analysis_outputs/extended_timing_outputs_for_review.zip"
rm -f "$OUT"

zip -r "$OUT" \
  "experiments/extended_formula_timeout_stage_60s" \
  "experiments/extended_formula_long_probe_300s" \
  "experiments/extended_rank_task_benchmark" \
  "analysis_outputs/extended_formula_timeout_stage_60s_summary.csv" \
  "analysis_outputs/extended_formula_timeout_stage_60s_summary.md" \
  "analysis_outputs/extended_formula_long_probe_300s_summary.csv" \
  "analysis_outputs/extended_formula_long_probe_300s_summary.md" \
  "analysis_outputs/extended_rank_task_benchmark_summary.csv" \
  "analysis_outputs/extended_rank_task_benchmark_summary.md" \
  "analysis_outputs/extended_rank_task_times.csv" \
  "analysis_outputs/extended_rank_stage_times.csv"

echo "$OUT"
