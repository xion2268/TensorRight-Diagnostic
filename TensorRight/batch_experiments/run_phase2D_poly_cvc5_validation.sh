#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/phase2D_poly_cvc5_validation"
SUMMARY="$ROOT/analysis_outputs/phase2D_poly_cvc5_validation_summary.txt"

cd "$REPO" || exit 1

mkdir -p \
  "$OUT/environment_check" \
  "$OUT/transcript_replay" \
  "$OUT/poly_reruns/mul" \
  "$OUT/poly_reruns/dot" \
  "$OUT/poly_reruns/slice" \
  "$OUT/slice_variants/S1_rcSize_general_map" \
  "$OUT/slice_variants/S2_remove_rcHigh_precondition" \
  "$OUT/slice_variants/R1_fixed_stride_reverse" \
  "$ROOT/analysis_outputs"

echo "============================================================"
echo "PHASE 2D: USING POLY-ENABLED CVC5"
echo "============================================================"

export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

{
  echo "which cvc5:"
  which cvc5
  echo
  echo "cvc5 --version:"
  cvc5 --version
  echo
  echo "cvc5 --help | grep nl-cov:"
  cvc5 --help | grep -n "nl-cov"
} 2>&1 | tee "$OUT/environment_check/poly_cvc5_environment_check.txt"

echo
echo "============================================================"
echo "STEP A: DIRECT REPLAY OF OLD TRANSCRIPTS WITH POLY CVC5"
echo "============================================================"

set -o pipefail
TRANSCRIPT_ROOT="$ROOT/experiments/phase2A_cvc5_transcripts"

find "$TRANSCRIPT_ROOT" -name "*.smt2" -type f | sort | while IFS= read -r smtfile; do
  base="$(basename "$smtfile" .smt2)"
  echo "----- Replaying $smtfile -----"
  cvc5 --lang smt --incremental --nl-cov "$smtfile" \
    2>&1 | tee "$OUT/transcript_replay/${base}_poly_direct_replay.log"
  code="${PIPESTATUS[0]}"
  echo "$code" | tee "$OUT/transcript_replay/${base}_poly_direct_replay_exit_code.txt"
done

echo
echo "============================================================"
echo "STEP B: RERUN F3-F6 UNDER POLY-ENABLED CVC5"
echo "============================================================"

git restore rules/xla/mul/Main.hs rules/xla/dot/Main.hs rules/xla/slice/Main.hs

stack run rules-xla-mul \
  2>&1 | tee "$OUT/poly_reruns/mul/mul_poly.log"

stack run rules-xla-dot \
  2>&1 | tee "$OUT/poly_reruns/dot/dot_poly.log"

stack run rules-xla-slice \
  2>&1 | tee "$OUT/poly_reruns/slice/slice_poly.log"

echo
echo "============================================================"
echo "STEP C: SLICE STRUCTURAL VARIANTS UNDER POLY-ENABLED CVC5"
echo "============================================================"

# ------------------------------------------------------------
# Variant S1: rcSize ordinary map instead of non-negative map
# ------------------------------------------------------------
echo "=== Variant S1: rcSize ordinary map ==="
git restore rules/xla/slice/Main.hs

python3 - <<'PY'
from pathlib import Path
import re

path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

pattern = re.compile(
    r'''  \[rcSize, rcLow, rcHigh, rcInt\] <-\n\s+newNonNegMaps \["rcSize", "rcLow", "rcHigh", "rcInt"\] rclass'''
)

replacement = '''  rcSize <- newMap "rcSize" rclass
  [rcLow, rcHigh, rcInt] <-
    newNonNegMaps ["rcLow", "rcHigh", "rcInt"] rclass'''

new_text, count = pattern.subn(replacement, text)
if count != 1:
    raise SystemExit(f"S1 patch failed: expected 1 replacement, got {count}")

path.write_text(new_text)
print("Applied S1 successfully.")
PY

stack run rules-xla-slice \
  2>&1 | tee "$OUT/slice_variants/S1_rcSize_general_map/S1_slice_variant_poly.log"

# ------------------------------------------------------------
# Variant S2: remove rcHigh >= 0 precondition
# ------------------------------------------------------------
echo "=== Variant S2: remove rcHigh >= 0 precondition ==="
git restore rules/xla/slice/Main.hs

python3 - <<'PY'
from pathlib import Path

path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

old = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
if old not in text:
    raise SystemExit("S2 patch failed: target precondition not found")

path.write_text(text.replace(old, "", 1))
print("Applied S2 successfully.")
PY

stack run rules-xla-slice \
  2>&1 | tee "$OUT/slice_variants/S2_remove_rcHigh_precondition/S2_slice_variant_poly.log"

# ------------------------------------------------------------
# Variant R1: fix stride to 1 in Slice(Reverse(...))
# ------------------------------------------------------------
echo "=== Variant R1: fixed stride = 1 in Slice(Reverse(...)) ==="
git restore rules/xla/slice/Main.hs

python3 - <<'PY'
from pathlib import Path
import re

path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

pattern = re.compile(
    r'''  \[rc0Size, rc0Start, rc0End, rc0Stride\] <-\n\s+newMaps \["rc0Size", "rc0Start", "rc0End", "rc0Stride"\] rclass0'''
)

replacement = '''  [rc0Size, rc0Start, rc0End] <-
    newMaps ["rc0Size", "rc0Start", "rc0End"] rclass0
  rc0Stride <- newConstMap "rc0Stride" 1 rclass0'''

new_text, count = pattern.subn(replacement, text)
if count != 1:
    raise SystemExit(f"R1 patch failed: expected 1 replacement, got {count}")

path.write_text(new_text)
print("Applied R1 successfully.")
PY

stack run rules-xla-slice \
  2>&1 | tee "$OUT/slice_variants/R1_fixed_stride_reverse/R1_slice_variant_poly.log"

echo
echo "============================================================"
echo "STEP D: RESTORE SOURCE FILES"
echo "============================================================"

git restore rules/xla/mul/Main.hs rules/xla/dot/Main.hs rules/xla/slice/Main.hs

echo
echo "============================================================"
echo "STEP E: WRITE SUMMARY"
echo "============================================================"

{
  echo "============================================================"
  echo "POLY CVC5 ENVIRONMENT"
  echo "============================================================"
  cat "$OUT/environment_check/poly_cvc5_environment_check.txt"

  echo
  echo "============================================================"
  echo "DIRECT TRANSCRIPT REPLAY EXIT CODES"
  echo "============================================================"
  find "$OUT/transcript_replay" -name "*exit_code.txt" -type f -print -exec cat {} \;

  echo
  echo "============================================================"
  echo "DIRECT TRANSCRIPT REPLAY KEY OUTPUTS"
  echo "============================================================"
  grep -R -n -E 'sat|unsat|unknown|error|Error|unsupported' \
    "$OUT/transcript_replay" 2>/dev/null || true

  echo
  echo "============================================================"
  echo "F3-F6 RERUNS UNDER POLY CVC5"
  echo "============================================================"
  grep -R -n -E \
    'Mul\(Exp\(A\)|Dot\(Concat|Slice\(Pad\(A\)\)|Slice\(Reverse|SUCCESS|FAIL|Timeout|Broken pipe|prematurely ended communication' \
    "$OUT/poly_reruns" 2>/dev/null || true

  echo
  echo "============================================================"
  echo "SLICE VARIANTS UNDER POLY CVC5"
  echo "============================================================"
  grep -R -n -E \
    'Applied S1|Applied S2|Applied R1|Slice\(Pad\(A\)\)|Slice\(Reverse|SUCCESS-Overall|FAIL-Overall|Timeout|Broken pipe|prematurely ended communication' \
    "$OUT/slice_variants" 2>/dev/null || true
} | tee "$SUMMARY"

echo
echo "Summary written to:"
echo "$SUMMARY"

echo
echo "=== Phase 2D poly-cvc5 validation completed ==="
