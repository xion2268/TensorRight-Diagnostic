#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/boundary_study_slice_pad"
ANALYSIS="$ROOT/analysis_outputs"

cd "$REPO" || exit 1

mkdir -p "$OUT" "$ANALYSIS"

export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

echo "============================================================"
echo "BOUNDARY STUDY: Slice(Pad(A)) ⇒ A"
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
  echo "cvc5 --help | grep nl-cov:"
  cvc5 --help | grep -n "nl-cov"
} > "$OUT/environment_check.txt" 2>&1

run_variant() {
  VARIANT="$1"
  DESCRIPTION="$2"

  VDIR="$OUT/$VARIANT"
  mkdir -p "$VDIR"

  echo
  echo "============================================================"
  echo "VARIANT $VARIANT"
  echo "$DESCRIPTION"
  echo "============================================================"

  git restore rules/xla/slice/Main.hs

  python3 - "$VARIANT" "$VDIR" <<'PY'
import re
import sys
from pathlib import Path

variant = sys.argv[1]
vdir = Path(sys.argv[2])

path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

# ------------------------------------------------------------
# 1. Add Data.SBV import for transcript field
# ------------------------------------------------------------
grisette_line = "import Grisette hiding ((-->))\n"
sbv_line = "import Data.SBV (SMTConfig (..))\n"

if grisette_line not in text:
    raise SystemExit("Cannot find Grisette import in slice/Main.hs")

if sbv_line not in text:
    text = text.replace(grisette_line, grisette_line + sbv_line, 1)

# ------------------------------------------------------------
# 2. Apply variant-specific rule04 patch
# ------------------------------------------------------------

rule04_nonneg_block = re.compile(
    r'''  \[rcSize, rcLow, rcHigh, rcInt\] <-\n\s+newNonNegMaps \["rcSize", "rcLow", "rcHigh", "rcInt"\] rclass'''
)

replacement_general_size = '''  rcSize <- newMap "rcSize" rclass
  [rcLow, rcHigh, rcInt] <-
    newNonNegMaps ["rcLow", "rcHigh", "rcInt"] rclass'''

if variant in {"I1", "I2", "S1"}:
    text, count = rule04_nonneg_block.subn(replacement_general_size, text)
    if count != 1:
        raise SystemExit(f"{variant}: failed to replace rcSize block, count={count}")

if variant == "I1":
    anchor = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
    insert = anchor + '  precondition [rcSize] $ \\[sz] -> sz .>= 0\n'
    if anchor not in text:
        raise SystemExit("I1: rcHigh anchor not found")
    text = text.replace(anchor, insert, 1)

elif variant == "I2":
    anchor = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
    insert = anchor + '  precondition [rcSize] $ \\[sz] -> sz .>= 1\n'
    if anchor not in text:
        raise SystemExit("I2: rcHigh anchor not found")
    text = text.replace(anchor, insert, 1)

elif variant == "S2":
    target = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
    if target not in text:
        raise SystemExit("S2: rcHigh precondition not found")
    text = text.replace(target, "", 1)

elif variant == "B0":
    pass

elif variant == "S1":
    pass

else:
    raise SystemExit(f"Unknown variant: {variant}")

# ------------------------------------------------------------
# 3. Replace main so only rule04 runs
# ------------------------------------------------------------
main_pattern = re.compile(r'main :: IO \(\)\nmain = do\n.*\Z', re.S)

transcript_path = vdir / f"{variant}_rule04_transcript.smt2"

new_main = f'''main :: IO ()
main = do
  print "############################## boundary_{variant}_rule04 ##############################"
  verifyAnyDTypeDSLWith
    ( cvc5
        {{ sbvConfig =
            (sbvConfig cvc5)
              {{ transcript =
                  Just
                    "{transcript_path}"
              }}
        }}
    )
    rule04
'''

text, count = main_pattern.subn(new_main, text)
if count != 1:
    raise SystemExit(f"{variant}: failed to replace main block, count={count}")

path.write_text(text)
print(f"Applied variant {variant} and isolated rule04.")
PY

  echo "Building isolated rule04 executable for $VARIANT..."
  stack build tensor-right:exe:rules-xla-slice > "$VDIR/build.log" 2>&1
  BUILD_CODE=$?
  echo "$BUILD_CODE" > "$VDIR/build_exit_code.txt"

  if [ "$BUILD_CODE" -ne 0 ]; then
    echo "BUILD_FAIL" > "$VDIR/final_status.txt"
    echo "Variant $VARIANT build failed."
    return
  fi

  for BUDGET in 60 300 900; do
    RDIR="$VDIR/${BUDGET}s"
    mkdir -p "$RDIR"

    echo "Running $VARIANT with ${BUDGET}s timeout..."

    /usr/bin/time \
      -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" \
      -o "$RDIR/time_meta.txt" \
      timeout -k 10s "${BUDGET}s" \
      stack exec rules-xla-slice -- \
      > "$RDIR/run.log" 2>&1

    CODE=$?
    echo "$CODE" > "$RDIR/exit_code.txt"

    if grep -q '\[SUCCESS-Overall\]' "$RDIR/run.log"; then
      echo "SUCCESS" > "$RDIR/status.txt"
      echo "SUCCESS_AT_${BUDGET}s" > "$VDIR/final_status.txt"
      echo "$BUDGET" > "$VDIR/final_budget_sec.txt"
      break
    elif [ "$CODE" -eq 124 ]; then
      echo "TIMEOUT" > "$RDIR/status.txt"
      echo "TIMEOUT_AT_${BUDGET}s" > "$VDIR/final_status.txt"
      echo "$BUDGET" > "$VDIR/final_budget_sec.txt"
    else
      echo "OTHER_FAIL" > "$RDIR/status.txt"
      echo "OTHER_FAIL_AT_${BUDGET}s" > "$VDIR/final_status.txt"
      echo "$BUDGET" > "$VDIR/final_budget_sec.txt"
      break
    fi
  done
}

run_variant "B0" "Original baseline: rcSize non-negative, rcHigh >= 0 kept."
run_variant "I1" "rcSize generalized to newMap, explicit rcSize >= 0 added."
run_variant "I2" "rcSize generalized to newMap, explicit rcSize >= 1 added."
run_variant "S1" "rcSize generalized to newMap, no explicit size lower bound."
run_variant "S2" "Original rcSize kept non-negative, but explicit rcHigh >= 0 removed."

echo
echo "Restoring slice/Main.hs to repository baseline..."
git restore rules/xla/slice/Main.hs

echo "Boundary study completed."
