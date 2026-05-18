#!/usr/bin/env bash
set -Eeuo pipefail

REPO="$(cd "$1" && pwd)"
OUT_ROOT="$2"
OUT="$OUT_ROOT/full_batch_poly"
mkdir -p "$OUT"

if [[ -n "${POLY_CVC5_BIN:-}" ]]; then
  export PATH="$POLY_CVC5_BIN:$PATH"
fi
hash -r || true

LOG="$OUT/verify_xla_poly_full.log"
EXIT_CSV="$OUT/module_exit_codes.csv"
BUILD_LOG="$OUT/build_all_executables.log"

# Executable order mirrors the initial reproduction order closely enough to
# generate a comparable full concatenated rule-level log.
EXES=(
  rules-xla-not
  rules-xla-add
  rules-xla-reverse
  rules-xla-logical
  rules-xla-dyupslice
  rules-xla-slice
  rules-xla-concat
  rules-xla-broadcast
  rules-xla-mul
  rules-xla-generalize
  rules-xla-sub
  rules-xla-reduce
  rules-xla-dyslice
  rules-xla-clamp
  rules-xla-pad
  rules-xla-conv
  rules-xla-iota
  rules-xla-dot
  rules-xla-divmod
  rules-xla-select
  rules-xla-max
  rules-xla-compare
  rules-xla-relabel
)

{
  echo "============================================================"
  echo "Corrected full XLA batch under poly-enabled cvc5"
  echo "============================================================"
  echo "Timestamp: $(date -Is)"
  echo "Repository: $REPO"
  echo "Visible cvc5: $(command -v cvc5)"
  echo "Visible z3: $(command -v z3)"
  echo "Executables (${#EXES[@]}): ${EXES[*]}"
  echo
} | tee "$LOG"

cd "$REPO"

echo "[BUILD] stack build" | tee -a "$LOG"
set +e
stack build 2>&1 | tee "$BUILD_LOG" | tee -a "$LOG"
BUILD_CODE=${PIPESTATUS[0]}
set -e

echo "$BUILD_CODE" > "$OUT/build_exit_code.txt"
if [[ "$BUILD_CODE" -ne 0 ]]; then
  echo "[ERROR] stack build failed with exit code $BUILD_CODE." | tee -a "$LOG"
  exit "$BUILD_CODE"
fi

echo 'executable,exit_code,started_at,finished_at' > "$EXIT_CSV"

for exe in "${EXES[@]}"; do
  started="$(date -Is)"
  {
    echo
    echo "######################################################################"
    echo "### MODULE-START: $exe"
    echo "### Started at: $started"
    echo "######################################################################"
  } | tee -a "$LOG"

  set +e
  stack exec "$exe" -- 2>&1 | tee -a "$LOG"
  code=${PIPESTATUS[0]}
  set -e

  finished="$(date -Is)"
  echo "$exe,$code,$started,$finished" >> "$EXIT_CSV"

  {
    echo "######################################################################"
    echo "### MODULE-END: $exe"
    echo "### Exit code: $code"
    echo "### Finished at: $finished"
    echo "######################################################################"
  } | tee -a "$LOG"
done

{
  echo
  echo "============================================================"
  echo "Corrected full XLA batch completed"
  echo "============================================================"
  echo "Finished at: $(date -Is)"
  echo "Module exit codes: $EXIT_CSV"
} | tee -a "$LOG"

echo "[DONE] Full XLA batch log written to $LOG"
