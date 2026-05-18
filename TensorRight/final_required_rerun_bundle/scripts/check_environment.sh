#!/usr/bin/env bash
set -Eeuo pipefail

REPO="$(cd "$1" && pwd)"
OUT_ROOT="$2"
OUT="$OUT_ROOT/environment_check"
mkdir -p "$OUT"

# Make the poly-enabled cvc5 visible if the user provides its bin directory.
if [[ -n "${POLY_CVC5_BIN:-}" ]]; then
  export PATH="$POLY_CVC5_BIN:$PATH"
fi
hash -r || true

check_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "[ERROR] Required command not found: $cmd"
    exit 3
  fi
}

check_cmd stack
check_cmd python3
check_cmd z3
check_cmd cvc5

CVC5_BIN="$(command -v cvc5)"
Z3_BIN="$(command -v z3)"
STACK_BIN="$(command -v stack)"
PY_BIN="$(command -v python3)"

{
  echo "============================================================"
  echo "Environment check"
  echo "============================================================"
  echo "Timestamp: $(date -Is)"
  echo "Repository: $REPO"
  echo
  echo "PATH head:"
  printf '%s\n' "$PATH" | tr ':' '\n' | sed -n '1,12p'
  echo
  echo "which stack: $STACK_BIN"
  echo "which python3: $PY_BIN"
  echo "which z3: $Z3_BIN"
  echo "which cvc5: $CVC5_BIN"
  echo
  echo "stack --version:"
  stack --version || true
  echo
  echo "python3 --version:"
  python3 --version || true
  echo
  echo "z3 --version:"
  z3 --version || true
  echo
  echo "cvc5 --version:"
  cvc5 --version || true
  echo
  echo "cvc5 --help | grep nl-cov:"
  cvc5 --help 2>&1 | grep -n "nl-cov" || true
  echo
  echo "Git commit and worktree state, if available:"
  if git -C "$REPO" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "git commit: $(git -C "$REPO" rev-parse HEAD)"
    echo "git status --short:"
    git -C "$REPO" status --short || true
  else
    echo "Not a git worktree, or git metadata is unavailable."
  fi
} 2>&1 | tee "$OUT/environment_check.txt"

# Require a poly-enabled cvc5 for the corrected rerun.
if ! cvc5 --version 2>&1 | grep -i "LibPoly" >/dev/null; then
  echo "[ERROR] The visible cvc5 binary does not report LibPoly support."
  echo "[ERROR] Set POLY_CVC5_BIN to the directory containing the poly-enabled cvc5 binary, then rerun."
  echo "[ERROR] Current cvc5: $CVC5_BIN"
  exit 4
fi

if ! (cvc5 --help 2>&1 || true) | grep -F -- "--nl-cov" >/dev/null; then
  echo "[ERROR] The visible cvc5 binary does not expose --nl-cov."
  echo "[ERROR] Current cvc5: $CVC5_BIN"
  exit 4
fi

cat > "$OUT/environment_ok.txt" <<TXT
Environment OK.
poly-enabled cvc5: $CVC5_BIN
z3: $Z3_BIN
stack: $STACK_BIN
python3: $PY_BIN
TXT

echo "[OK] Environment check passed."
