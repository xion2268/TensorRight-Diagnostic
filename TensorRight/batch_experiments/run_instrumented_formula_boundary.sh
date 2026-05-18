#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/instrumented_formula_boundary_slice_pad"
ANALYSIS="$ROOT/analysis_outputs"

cd "$REPO" || exit 1

export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

rm -rf "$OUT"
mkdir -p "$OUT" "$ANALYSIS"

echo "============================================================"
echo "INSTRUMENTED FORMULA-SIDE BOUNDARY STUDY"
echo "Rule: Slice(Pad(A)) ⇒ A"
echo "Budget: 60s per variant"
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
  echo "============================================================"
  echo "FORMULA VARIANT $VARIANT"
  echo "$DESCRIPTION"
  echo "============================================================"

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

if variant in {"D1", "D2", "D3"}:
    text, count = rcsize_block.subn(rcsize_newmap_block, text)
    if count != 1:
        raise SystemExit(f"{variant}: rcSize replacement failed, count={count}")

if variant == "D1":
    anchor = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
    insert = anchor + '  precondition [rcSize] $ \\[sz] -> sz .>= 1\n'
    if anchor not in text:
        raise SystemExit("D1: rcHigh anchor not found")
    text = text.replace(anchor, insert, 1)

elif variant == "D2":
    anchor = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
    insert = anchor + '  precondition [rcSize] $ \\[sz] -> sz .>= 0\n'
    if anchor not in text:
        raise SystemExit("D2: rcHigh anchor not found")
    text = text.replace(anchor, insert, 1)

elif variant == "D3":
    pass

elif variant == "H1":
    target = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
    if target not in text:
        raise SystemExit("H1: rcHigh precondition not found")
    text = text.replace(target, "", 1)

elif variant == "D0":
    pass

else:
    raise SystemExit(f"Unknown variant: {variant}")

main_pattern = re.compile(r'main :: IO \(\)\nmain = do\n.*\Z', re.S)

new_main = f'''main :: IO ()
main = do
  print "############################## instrumented_formula_{variant}_rule04 ##############################"
  verifyAnyDTypeDSLWith cvc5 rule04
'''

text, count = main_pattern.subn(new_main, text)
if count != 1:
    raise SystemExit(f"{variant}: main replacement failed, count={count}")

path.write_text(text)
print(f"Applied variant {variant} and isolated rule04.")
PY

  PATCH_CODE=$?
  echo "$PATCH_CODE" > "$VDIR/patch_exit_code.txt"
  if [ "$PATCH_CODE" -ne 0 ]; then
    echo "PATCH_FAIL" > "$VDIR/status.txt"
    echo "Variant $VARIANT patch failed."
    return
  fi

  echo "Building isolated rule04 executable for $VARIANT..."
  stack build tensor-right:exe:rules-xla-slice > "$VDIR/build.log" 2>&1
  BUILD_CODE=$?
  echo "$BUILD_CODE" > "$VDIR/build_exit_code.txt"

  if [ "$BUILD_CODE" -ne 0 ]; then
    echo "BUILD_FAIL" > "$VDIR/status.txt"
    echo "Variant $VARIANT build failed."
    return
  fi

  echo "Running $VARIANT with 60s timeout..."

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

  echo "Variant $VARIANT finished with status: $(cat "$VDIR/status.txt")"
}

run_variant "D0" "Baseline: rcSize non-negative, explicit rcHigh >= 0 kept."
run_variant "D1" "rcSize generalized to newMap, explicit rcSize >= 1 added."
run_variant "D2" "rcSize generalized to newMap, explicit rcSize >= 0 added."
run_variant "D3" "rcSize generalized to newMap, no explicit size lower bound."
run_variant "H1" "Baseline rcSize kept non-negative, explicit rcHigh >= 0 removed."

echo
echo "Restoring slice/Main.hs to repository baseline..."
git restore rules/xla/slice/Main.hs

echo "Instrumented formula-side boundary study completed."
