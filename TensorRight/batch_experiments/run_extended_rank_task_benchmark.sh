\
#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/extended_rank_task_benchmark"
ANALYSIS="$ROOT/analysis_outputs"

cd "$REPO" || exit 1
export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

rm -rf "$OUT"
mkdir -p "$OUT" "$ANALYSIS"

echo "============================================================"
echo "EXPANDED RANK-TASK BENCHMARK"
echo "Modules: dot, pad, reduce, dyupslice"
echo "Module wall-time budget: 900s each"
echo "============================================================"

{
  echo "Timestamp: $(date)"
  echo "Repo: $REPO"
  echo "Git commit: $(git rev-parse --short HEAD)"
  echo
  echo "which cvc5:"
  which cvc5
  echo
  echo "cvc5 --version:"
  cvc5 --version
} > "$OUT/environment_check.txt" 2>&1

run_module() {
  LABEL="$1"
  EXE="$2"
  VDIR="$OUT/$LABEL"
  mkdir -p "$VDIR"

  echo
  echo "------------------------------------------------------------"
  echo "RANK BENCHMARK MODULE: $LABEL"
  echo "Executable: $EXE"
  echo "------------------------------------------------------------"

  git restore "rules/xla/$LABEL/Main.hs" 2>/dev/null || true

  stack build "tensor-right:exe:$EXE" > "$VDIR/build.log" 2>&1
  BUILD_CODE=$?
  echo "$BUILD_CODE" > "$VDIR/build_exit_code.txt"
  if [ "$BUILD_CODE" -ne 0 ]; then
    echo "BUILD_FAIL" > "$VDIR/status.txt"
    echo "$LABEL => BUILD_FAIL"
    return
  fi

  /usr/bin/time \
    -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" \
    -o "$VDIR/time_meta.txt" \
    timeout -k 10s 900s \
    stack exec "$EXE" -- \
    > "$VDIR/run.log" 2>&1

  RUN_CODE=$?
  echo "$RUN_CODE" > "$VDIR/run_exit_code.txt"

  if [ "$RUN_CODE" -eq 124 ]; then
    echo "TIMEOUT_900S" > "$VDIR/status.txt"
  elif grep -q '\[FAIL' "$VDIR/run.log"; then
    echo "COMPLETED_WITH_RULE_FAILURES" > "$VDIR/status.txt"
  else
    echo "COMPLETED" > "$VDIR/status.txt"
  fi

  echo "$LABEL => $(cat "$VDIR/status.txt")"
}

run_module "dot" "rules-xla-dot"
run_module "pad" "rules-xla-pad"
run_module "reduce" "rules-xla-reduce"
run_module "dyupslice" "rules-xla-dyupslice"

echo "Expanded rank-task benchmark completed."
