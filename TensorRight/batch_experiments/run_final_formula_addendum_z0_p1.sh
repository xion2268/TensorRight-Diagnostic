\
#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/final_formula_addendum_z0_p1"
ANALYSIS="$ROOT/analysis_outputs"

cd "$REPO" || exit 1
export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

rm -rf "$OUT"
mkdir -p "$OUT" "$ANALYSIS"

echo "============================================================"
echo "FINAL FORMULA ADDENDUM: Slice(Pad(A)) ⇒ A"
echo "Variants: Z0 and P1"
echo "Budget: 60s each"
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

run_variant() {
  VARIANT="$1"
  DESCRIPTION="$2"
  VDIR="$OUT/$VARIANT"
  mkdir -p "$VDIR"

  echo
  echo "------------------------------------------------------------"
  echo "FORMULA ADDENDUM $VARIANT"
  echo "$DESCRIPTION"
  echo "------------------------------------------------------------"

  git restore rules/xla/slice/Main.hs

  python3 - "$VARIANT" <<'PY'
import re
import sys
from pathlib import Path

variant = sys.argv[1]
path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

rcsize_block = re.compile(
    r'''  \[rcSize, rcLow, rcHigh, rcInt\] <-\n\s+newNonNegMaps \["rcSize", "rcLow", "rcHigh", "rcInt"\] rclass'''
)
rcsize_newmap_block = '''  rcSize <- newMap "rcSize" rclass
  [rcLow, rcHigh, rcInt] <-
    newNonNegMaps ["rcLow", "rcHigh", "rcInt"] rclass'''

text, count = rcsize_block.subn(rcsize_newmap_block, text)
if count != 1:
    raise SystemExit(f"{variant}: rcSize replacement failed, count={count}")

anchor = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
if anchor not in text:
    raise SystemExit(f"{variant}: rcHigh anchor not found")

if variant == "Z0":
    insert = anchor + '  precondition [rcSize] $ \\[sz] -> sz .== 0\n'
elif variant == "P1":
    insert = anchor + '  precondition [rcSize] $ \\[sz] -> sz .>= 2\n'
else:
    raise SystemExit(f"Unknown variant: {variant}")

text = text.replace(anchor, insert, 1)

main_pattern = re.compile(r'main :: IO \(\)\nmain = do\n.*\Z', re.S)
new_main = f'''main :: IO ()
main = do
  print "############################## final_formula_{variant}_rule04 ##############################"
  verifyAnyDTypeDSLWith cvc5 rule04
'''

text, count = main_pattern.subn(new_main, text)
if count != 1:
    raise SystemExit(f"{variant}: main replacement failed, count={count}")

path.write_text(text)
print(f"Applied final formula addendum variant {variant}.")
PY

  PATCH_CODE=$?
  echo "$PATCH_CODE" > "$VDIR/patch_exit_code.txt"
  if [ "$PATCH_CODE" -ne 0 ]; then
    echo "PATCH_FAIL" > "$VDIR/status.txt"
    return
  fi

  stack build tensor-right:exe:rules-xla-slice > "$VDIR/build.log" 2>&1
  BUILD_CODE=$?
  echo "$BUILD_CODE" > "$VDIR/build_exit_code.txt"
  if [ "$BUILD_CODE" -ne 0 ]; then
    echo "BUILD_FAIL" > "$VDIR/status.txt"
    return
  fi

  /usr/bin/time \
    -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" \
    -o "$VDIR/time_meta.txt" \
    timeout -k 10s 60s \
    stack exec rules-xla-slice -- \
    > "$VDIR/run.log" 2>&1

  RUN_CODE=$?
  echo "$RUN_CODE" > "$VDIR/run_exit_code.txt"

  if grep -q '\[SUCCESS-Overall\]' "$VDIR/run.log"; then
    echo "SUCCESS_60S" > "$VDIR/status.txt"
  elif [ "$RUN_CODE" -eq 124 ]; then
    echo "TIMEOUT_60S" > "$VDIR/status.txt"
  else
    echo "OTHER_FAIL_60S" > "$VDIR/status.txt"
  fi

  LAST_MARKER="$(grep -E '\[BOUND-INFERENCE-START\]|\[BOUND-INFERENCE-END\]|\[TASK-START\]|\[TASK-END\]|\[TASK-FAIL\]|\[STAGE-START\]|\[STAGE-END\]|\[STAGE-FAIL\]' "$VDIR/run.log" | tail -n 1 || true)"
  printf "%s\n" "$LAST_MARKER" > "$VDIR/last_timing_marker.txt"

  echo "$VARIANT => $(cat "$VDIR/status.txt")"
  echo "Last timing marker: $LAST_MARKER"
}

run_variant "Z0" "newMap(rcSize) + sz == 0"
run_variant "P1" "newMap(rcSize) + sz >= 2"

git restore rules/xla/slice/Main.hs
echo "Final formula addendum completed."
