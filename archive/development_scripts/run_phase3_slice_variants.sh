#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
REPO="$ROOT/repo/TensorRight"
OUT="$ROOT/experiments/phase3_slice_variants"

cd "$REPO" || exit 1
mkdir -p "$OUT/S1_rcSize_general_map" "$OUT/S2_remove_rcHigh_precondition" "$OUT/R1_fixed_stride_reverse"

# ------------------------------------------------------------
# Variant S1: rcSize becomes ordinary map, other maps stay non-negative
# ------------------------------------------------------------
echo "=== Variant S1: rcSize ordinary map ==="
git restore rules/xla/slice/Main.hs

python3 - <<'PY'
from pathlib import Path
path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

old = '  [rcSize, rcLow, rcHigh, rcInt] <- newNonNegMaps ["rcSize", "rcLow", "rcHigh", "rcInt"] rclass'
new = '''  rcSize <- newMap "rcSize" rclass
  [rcLow, rcHigh, rcInt] <- newNonNegMaps ["rcLow", "rcHigh", "rcInt"] rclass'''

if old not in text:
    raise SystemExit("S1 target line not found.")
path.write_text(text.replace(old, new, 1))
print("Applied S1.")
PY

stack run rules-xla-slice 2>&1 | tee "$OUT/S1_rcSize_general_map/S1_slice_variant.log"

# ------------------------------------------------------------
# Variant S2: remove redundant rcHigh >= 0 precondition
# ------------------------------------------------------------
echo "=== Variant S2: remove rcHigh >= 0 precondition ==="
git restore rules/xla/slice/Main.hs

python3 - <<'PY'
from pathlib import Path
path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

old = '  precondition [rcHigh] $ \\[h] -> h .>= 0\n'
if old not in text:
    raise SystemExit("S2 target precondition not found.")
path.write_text(text.replace(old, "", 1))
print("Applied S2.")
PY

stack run rules-xla-slice 2>&1 | tee "$OUT/S2_remove_rcHigh_precondition/S2_slice_variant.log"

# ------------------------------------------------------------
# Variant R1: rule13 rc0Stride fixed to 1
# ------------------------------------------------------------
echo "=== Variant R1: fixed stride = 1 in Slice(Reverse(...)) rule13 ==="
git restore rules/xla/slice/Main.hs

python3 - <<'PY'
from pathlib import Path
path = Path("rules/xla/slice/Main.hs")
text = path.read_text()

old = '  [rc0Size, rc0Start, rc0End, rc0Stride] <- newMaps ["rc0Size", "rc0Start", "rc0End", "rc0Stride"] rclass0'
new = '''  [rc0Size, rc0Start, rc0End] <- newMaps ["rc0Size", "rc0Start", "rc0End"] rclass0
  rc0Stride <- newConstMap "rc0Stride" 1 rclass0'''

if old not in text:
    raise SystemExit("R1 target stride declaration not found.")
path.write_text(text.replace(old, new, 1))
print("Applied R1.")
PY

stack run rules-xla-slice 2>&1 | tee "$OUT/R1_fixed_stride_reverse/R1_slice_variant.log"

echo "=== Restoring slice/Main.hs after Phase 3 ==="
git restore rules/xla/slice/Main.hs

echo "=== Phase 3 completed ==="
