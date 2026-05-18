#!/usr/bin/env bash
set -Eeuo pipefail

# -----------------------------------------------------------------------------
# Final required rerun pipeline for the TensorRight course project.
#
# What this pipeline does:
#   1) Checks that the repository and solver environment are ready.
#   2) Reruns the full XLA-style rule batch under the poly-enabled cvc5 path.
#   3) Parses the corrected full-batch log into report-ready CSV summaries.
#   4) Runs a separate targeted diagnostic in which Dot rule03 is patched from
#      "lhs lhs" to "lhs rhs", then restores the original source file.
#   5) Creates a compact report-ready overview markdown file.
#
# Usage:
#   A. From the TensorRight repo root:
#        export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
#        bash /path/to/final_required_rerun_bundle/run_required_final_rerun.sh
#
#   B. From anywhere:
#        export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
#        bash /path/to/final_required_rerun_bundle/run_required_final_rerun.sh \
#             "/absolute/path/to/TensorRight"
# -----------------------------------------------------------------------------

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ARG="${1:-}"

if [[ -n "$REPO_ARG" ]]; then
  REPO="$(cd "$REPO_ARG" && pwd)"
elif [[ -f "src/TensorRight/Internal/DSL/Verify.hs" && -d "rules/xla" ]]; then
  REPO="$(pwd)"
else
  echo "[ERROR] Could not detect the TensorRight repository root."
  echo "Run this script from the TensorRight repo root, or pass the repo path as the first argument."
  exit 2
fi

if [[ ! -f "$REPO/src/TensorRight/Internal/DSL/Verify.hs" ]]; then
  echo "[ERROR] Invalid repo path: $REPO"
  echo "Expected: $REPO/src/TensorRight/Internal/DSL/Verify.hs"
  exit 2
fi

RUN_ID="$(date +%Y%m%d_%H%M%S)"
OUT_ROOT="$REPO/final_required_rerun_outputs/$RUN_ID"
mkdir -p "$OUT_ROOT"

{
  echo "TensorRight final required rerun"
  echo "Run ID: $RUN_ID"
  echo "Repository: $REPO"
  echo "Output root: $OUT_ROOT"
  echo "Started at: $(date -Is)"
} | tee "$OUT_ROOT/pipeline_start.txt"

echo
echo "============================================================"
echo "STEP 1/5: Environment check"
echo "============================================================"
bash "$SCRIPT_DIR/scripts/check_environment.sh" "$REPO" "$OUT_ROOT"

echo
echo "============================================================"
echo "STEP 2/5: Corrected full XLA batch under poly-enabled cvc5"
echo "============================================================"
bash "$SCRIPT_DIR/scripts/run_full_xla_poly_batch.sh" "$REPO" "$OUT_ROOT"

echo
echo "============================================================"
echo "STEP 3/5: Parse and summarize corrected full-batch results"
echo "============================================================"
FULL_BATCH_DIR="$OUT_ROOT/full_batch_poly"
ANALYSIS_DIR="$FULL_BATCH_DIR/analysis"
mkdir -p "$ANALYSIS_DIR"

python3 "$SCRIPT_DIR/scripts/parse_xla_log_flexible.py" \
  "$FULL_BATCH_DIR/verify_xla_poly_full.log" \
  "$ANALYSIS_DIR/xla_rule_results_corrected_poly.csv" \
  2>&1 | tee "$ANALYSIS_DIR/parse_xla_log_console.txt"

python3 "$SCRIPT_DIR/scripts/summarize_xla_results_flexible.py" \
  "$ANALYSIS_DIR/xla_rule_results_corrected_poly.csv" \
  "$ANALYSIS_DIR" \
  2>&1 | tee "$ANALYSIS_DIR/summarize_xla_results_console.txt"

echo
echo "============================================================"
echo "STEP 4/5: Targeted Dot rule03 fixed diagnostic"
echo "============================================================"
bash "$SCRIPT_DIR/scripts/run_dot_rule03_fixed_targeted.sh" "$REPO" "$OUT_ROOT"

python3 "$SCRIPT_DIR/scripts/summarize_dot_rule03_fixed.py" \
  "$OUT_ROOT/dot_rule03_fixed_targeted/dot_rule03_fixed_full_dot_run.log" \
  "$OUT_ROOT/dot_rule03_fixed_targeted" \
  2>&1 | tee "$OUT_ROOT/dot_rule03_fixed_targeted/summarize_dot_rule03_fixed_console.txt"

echo
echo "============================================================"
echo "STEP 5/5: Create report-ready overview"
echo "============================================================"
python3 "$SCRIPT_DIR/scripts/make_report_ready_overview.py" \
  "$OUT_ROOT" \
  2>&1 | tee "$OUT_ROOT/make_report_ready_overview_console.txt"

{
  echo "Finished at: $(date -Is)"
  echo "Output root: $OUT_ROOT"
  echo
  echo "Most important outputs:"
  echo "  - $ANALYSIS_DIR/xla_rule_results_corrected_poly.csv"
  echo "  - $ANALYSIS_DIR/category_summary_corrected_poly.csv"
  echo "  - $ANALYSIS_DIR/failure_rules_corrected_poly.csv"
  echo "  - $ANALYSIS_DIR/warning_rules_corrected_poly.csv"
  echo "  - $ANALYSIS_DIR/slow_rules_corrected_poly.csv"
  echo "  - $OUT_ROOT/dot_rule03_fixed_targeted/dot_rule03_fixed_summary.md"
  echo "  - $OUT_ROOT/report_ready_overview.md"
} | tee "$OUT_ROOT/pipeline_finished.txt"

echo
echo "[DONE] Final required rerun pipeline completed."
echo "[DONE] Outputs are in: $OUT_ROOT"
