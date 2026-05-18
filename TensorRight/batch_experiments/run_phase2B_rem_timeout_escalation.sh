#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
REPO="$ROOT/repo/TensorRight"
OUT="$ROOT/experiments/phase2B_rem_timeout_escalation"

cd "$REPO" || exit 1
mkdir -p "$OUT/30s" "$OUT/60s"

for TIMEOUT in 30000000 60000000; do
  LABEL=""
  if [ "$TIMEOUT" = "30000000" ]; then LABEL="30s"; fi
  if [ "$TIMEOUT" = "60000000" ]; then LABEL="60s"; fi

  echo "=== Restoring divmod/Main.hs before ${LABEL} run ==="
  git restore rules/xla/divmod/Main.hs

  echo "=== Patching Rem timeout to ${LABEL} ==="
  python3 - <<PY
from pathlib import Path
path = Path("rules/xla/divmod/Main.hs")
text = path.read_text()
old = "withTimeout 10000000 z3"
new = "withTimeout ${TIMEOUT} z3"
count = text.count(old)
if count != 2:
    raise SystemExit(f"Expected 2 baseline timeout occurrences, found {count}")
path.write_text(text.replace(old, new))
print("Updated", count, "timeout occurrences to ${TIMEOUT}.")
PY

  echo "=== Running rules-xla-divmod with ${LABEL} timeout ==="
  stack run rules-xla-divmod 2>&1 | tee "$OUT/$LABEL/divmod_${LABEL}.log"
done

echo "=== Restoring divmod/Main.hs after Phase 2B ==="
git restore rules/xla/divmod/Main.hs

echo "=== Phase 2B completed ==="
