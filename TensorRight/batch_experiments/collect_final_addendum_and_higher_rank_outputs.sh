\
#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
cd "$ROOT" || exit 1

OUT="$ROOT/analysis_outputs/final_addendum_and_higher_rank_outputs_for_review.zip"
rm -f "$OUT"

zip -r "$OUT" \
  "experiments/final_formula_addendum_z0_p1" \
  "experiments/higher_rank_diagnostic_dot_pad" \
  "analysis_outputs/final_formula_addendum_z0_p1_summary.csv" \
  "analysis_outputs/final_formula_addendum_z0_p1_summary.md" \
  "analysis_outputs/higher_rank_diagnostic_dot_pad_summary.csv" \
  "analysis_outputs/higher_rank_diagnostic_dot_pad_summary.md" \
  "analysis_outputs/higher_rank_diagnostic_dot_pad_task_times.csv"

echo "$OUT"
