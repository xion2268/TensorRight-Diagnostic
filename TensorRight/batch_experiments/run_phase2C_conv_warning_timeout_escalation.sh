#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
REPO="$ROOT/repo/TensorRight"
OUT="$ROOT/experiments/phase2C_conv_warning_timeout_escalation"

cd "$REPO" || exit 1
mkdir -p "$OUT/30s" "$OUT/60s"

for TIMEOUT in 30000000 60000000; do
  LABEL=""
  if [ "$TIMEOUT" = "30000000" ]; then LABEL="30s"; fi
  if [ "$TIMEOUT" = "60000000" ]; then LABEL="60s"; fi

  echo "=== Restoring Core/Verify.hs before ${LABEL} run ==="
  git restore src/TensorRight/Internal/Core/Verify.hs

  echo "=== Patching SI-accessibility timeout to ${LABEL} ==="
  python3 - <<PY
from pathlib import Path
path = Path("src/TensorRight/Internal/Core/Verify.hs")
text = path.read_text()
old = "withTimeout 5000000 config"
new = "withTimeout ${TIMEOUT} config"
count = text.count(old)
if count != 2:
    raise SystemExit(f"Expected 2 SI-check timeout occurrences, found {count}")
path.write_text(text.replace(old, new))
print("Updated", count, "SI-check timeout occurrences to ${TIMEOUT}.")
PY

  echo "=== Running rules-xla-conv with ${LABEL} SI timeout ==="
  stack run rules-xla-conv 2>&1 | tee "$OUT/$LABEL/conv_${LABEL}.log"
done

echo "=== Restoring Core/Verify.hs after Phase 2C ==="
git restore src/TensorRight/Internal/Core/Verify.hs

echo "=== Phase 2C completed ==="
