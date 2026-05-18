\
#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/higher_rank_diagnostic_dot_pad"
ANALYSIS="$ROOT/analysis_outputs"

cd "$REPO" || exit 1
export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

rm -rf "$OUT"
mkdir -p "$OUT" "$ANALYSIS"

echo "============================================================"
echo "HIGHER-RANK DIAGNOSTIC PROBE"
echo "Extra manual diagnostic ranks: 3 and 4"
echo "Targets: Dot rule01, Pad rule02"
echo "Module cap: 900s each"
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
  echo
  echo "TENSORRIGHT_EXTRA_RANKS=3 4"
} > "$OUT/environment_check.txt" 2>&1

run_dot_rule01() {
  LABEL="dot_rule01"
  VDIR="$OUT/$LABEL"
  mkdir -p "$VDIR"

  echo
  echo "------------------------------------------------------------"
  echo "HIGHER-RANK DOT RULE01"
  echo "------------------------------------------------------------"

  git restore rules/xla/dot/Main.hs

  python3 - <<'PY'
import re
from pathlib import Path

path = Path("rules/xla/dot/Main.hs")
text = path.read_text()
main_pattern = re.compile(r'main :: IO \(\)\nmain = do\n.*\Z', re.S)
new_main = '''main :: IO ()
main = do
  print "############################## higher_rank_dot_rule01 ##############################"
  verifyNumDSLWith cvc5 rule01
'''
text, count = main_pattern.subn(new_main, text)
if count != 1:
    raise SystemExit(f"dot rule01: main replacement failed, count={count}")
path.write_text(text)
print("Isolated dot rule01 for higher-rank diagnostics.")
PY

  stack build tensor-right:exe:rules-xla-dot > "$VDIR/build.log" 2>&1
  BUILD_CODE=$?
  echo "$BUILD_CODE" > "$VDIR/build_exit_code.txt"
  if [ "$BUILD_CODE" -ne 0 ]; then
    echo "BUILD_FAIL" > "$VDIR/status.txt"
    return
  fi

  /usr/bin/time \
    -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" \
    -o "$VDIR/time_meta.txt" \
    timeout -k 10s 900s \
    env TENSORRIGHT_EXTRA_RANKS="3 4" \
    stack exec rules-xla-dot -- \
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

  git restore rules/xla/dot/Main.hs
  echo "dot_rule01 => $(cat "$VDIR/status.txt")"
}

run_pad_rule02() {
  LABEL="pad_rule02"
  VDIR="$OUT/$LABEL"
  mkdir -p "$VDIR"

  echo
  echo "------------------------------------------------------------"
  echo "HIGHER-RANK PAD RULE02"
  echo "------------------------------------------------------------"

  git restore rules/xla/pad/Main.hs

  python3 - <<'PY'
import re
from pathlib import Path

path = Path("rules/xla/pad/Main.hs")
text = path.read_text()
main_pattern = re.compile(r'main :: IO \(\)\nmain = do\n.*\Z', re.S)
new_main = '''main :: IO ()
main = do
  print "############################## higher_rank_pad_rule02 ##############################"
  verifyAnyDTypeDSLWith cvc5 rule02
'''
text, count = main_pattern.subn(new_main, text)
if count != 1:
    raise SystemExit(f"pad rule02: main replacement failed, count={count}")
path.write_text(text)
print("Isolated pad rule02 for higher-rank diagnostics.")
PY

  stack build tensor-right:exe:rules-xla-pad > "$VDIR/build.log" 2>&1
  BUILD_CODE=$?
  echo "$BUILD_CODE" > "$VDIR/build_exit_code.txt"
  if [ "$BUILD_CODE" -ne 0 ]; then
    echo "BUILD_FAIL" > "$VDIR/status.txt"
    return
  fi

  /usr/bin/time \
    -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" \
    -o "$VDIR/time_meta.txt" \
    timeout -k 10s 900s \
    env TENSORRIGHT_EXTRA_RANKS="3 4" \
    stack exec rules-xla-pad -- \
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

  git restore rules/xla/pad/Main.hs
  echo "pad_rule02 => $(cat "$VDIR/status.txt")"
}

run_dot_rule01
run_pad_rule02

echo "Higher-rank diagnostic probe completed."
