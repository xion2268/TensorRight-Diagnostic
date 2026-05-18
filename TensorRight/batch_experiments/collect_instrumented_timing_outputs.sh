#!/usr/bin/env bash
set -euo pipefail

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
OUT_ZIP="$ROOT/analysis_outputs/instrumented_timing_outputs_for_review.zip"

cd "$ROOT"
mkdir -p "$ROOT/analysis_outputs"
rm -f "$OUT_ZIP"

zip -r "$OUT_ZIP" \
  experiments/instrumented_formula_boundary_slice_pad \
  experiments/instrumented_rank_tasks_dot_rule01 \
  analysis_outputs/instrumented_formula_timing_summary.md \
  analysis_outputs/instrumented_formula_timing_summary.csv \
  analysis_outputs/instrumented_formula_stage_events.csv \
  analysis_outputs/instrumented_formula_task_events.csv \
  analysis_outputs/instrumented_rank_timing_summary.md \
  analysis_outputs/instrumented_rank_timing_summary.csv \
  analysis_outputs/instrumented_rank_task_times.csv \
  analysis_outputs/instrumented_rank_stage_times.csv

echo "$OUT_ZIP"
