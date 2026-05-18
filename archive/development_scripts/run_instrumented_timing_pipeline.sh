#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="${1:-$PWD}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUNDLE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ ! -f "$REPO_ROOT/tensor-right.cabal" ]; then
  echo "ERROR: Run this script from the TensorRight repo root, or pass the repo root as argument." >&2
  exit 1
fi

"$SCRIPT_DIR/apply_tensorright_timing_instrumentation.sh" "$REPO_ROOT"

cd "$REPO_ROOT"
"$SCRIPT_DIR/run_instrumented_formula_boundary.sh"
"$SCRIPT_DIR/run_instrumented_rank_tasks_dot_rule01.sh"
python3 "$SCRIPT_DIR/summarize_instrumented_formula_timing.py"
python3 "$SCRIPT_DIR/summarize_instrumented_rank_timing.py"

echo
 echo "============================================================"
 echo "INSTRUMENTED TIMING PIPELINE COMPLETED"
 echo "============================================================"
 echo "Summary files are in:"
 echo "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/analysis_outputs"
