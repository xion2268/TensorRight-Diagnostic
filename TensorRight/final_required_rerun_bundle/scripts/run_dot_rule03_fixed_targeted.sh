#!/usr/bin/env bash
set -Eeuo pipefail

REPO="$(cd "$1" && pwd)"
OUT_ROOT="$2"
OUT="$OUT_ROOT/dot_rule03_fixed_targeted"
mkdir -p "$OUT"

if [[ -n "${POLY_CVC5_BIN:-}" ]]; then
  export PATH="$POLY_CVC5_BIN:$PATH"
fi
hash -r || true

DOT_FILE="$REPO/rules/xla/dot/Main.hs"
BACKUP_FILE="$OUT/Main.hs.before_dot_rule03_fix"
PATCHED_FILE="$OUT/Main.hs.after_dot_rule03_fix"
PATCH_DIFF="$OUT/dot_rule03_fix.diff"
BUILD_LOG="$OUT/build_dot_rule03_fixed.log"
RUN_LOG="$OUT/dot_rule03_fixed_full_dot_run.log"

if [[ ! -f "$DOT_FILE" ]]; then
  echo "[ERROR] Dot rule file not found: $DOT_FILE"
  exit 5
fi

cp "$DOT_FILE" "$BACKUP_FILE"

restore_dot_file() {
  if [[ -f "$BACKUP_FILE" ]]; then
    cp "$BACKUP_FILE" "$DOT_FILE"
  fi
}
trap restore_dot_file EXIT

python3 - "$DOT_FILE" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8")

old = '  rewrite "Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)" lhs lhs\n'
new = '  rewrite "Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)" lhs rhs\n'

if old not in text:
    raise SystemExit(
        "[ERROR] Exact Dot rule03 lhs/lhs line not found. "
        "The script did not modify the source file."
    )

path.write_text(text.replace(old, new, 1), encoding="utf-8")
print("[OK] Patched Dot rule03 from lhs lhs to lhs rhs.")
PY

cp "$DOT_FILE" "$PATCHED_FILE"
diff -u "$BACKUP_FILE" "$PATCHED_FILE" > "$PATCH_DIFF" || true

cd "$REPO"

{
  echo "============================================================"
  echo "Targeted Dot rule03 fixed diagnostic"
  echo "============================================================"
  echo "Timestamp: $(date -Is)"
  echo "Repository: $REPO"
  echo "Visible cvc5: $(command -v cvc5)"
  echo "Visible z3: $(command -v z3)"
  echo "Patched file: $DOT_FILE"
  echo "Patch diff: $PATCH_DIFF"
  echo
} | tee "$RUN_LOG"

echo "[BUILD] stack build tensor-right:exe:rules-xla-dot" | tee -a "$RUN_LOG"
set +e
stack build tensor-right:exe:rules-xla-dot 2>&1 | tee "$BUILD_LOG" | tee -a "$RUN_LOG"
BUILD_CODE=${PIPESTATUS[0]}
set -e
echo "$BUILD_CODE" > "$OUT/build_exit_code.txt"
if [[ "$BUILD_CODE" -ne 0 ]]; then
  echo "[ERROR] Dot executable build failed with exit code $BUILD_CODE." | tee -a "$RUN_LOG"
  exit "$BUILD_CODE"
fi

echo "[RUN] stack exec rules-xla-dot --" | tee -a "$RUN_LOG"
set +e
stack exec rules-xla-dot -- 2>&1 | tee -a "$RUN_LOG"
RUN_CODE=${PIPESTATUS[0]}
set -e
echo "$RUN_CODE" > "$OUT/run_exit_code.txt"

{
  echo
  echo "[DONE] Targeted Dot rule03 fixed diagnostic finished."
  echo "Run exit code: $RUN_CODE"
  echo "Source file will now be restored to its pre-diagnostic state."
} | tee -a "$RUN_LOG"
