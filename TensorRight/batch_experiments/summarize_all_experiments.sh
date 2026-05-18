#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
SUMMARY="$ROOT/analysis_outputs/final_batch_experiment_summary.txt"

mkdir -p "$ROOT/analysis_outputs"
: > "$SUMMARY"

{
  echo "============================================================"
  echo "PHASE 2A: CVC5 TRANSCRIPT DIAGNOSTICS"
  echo "============================================================"
  find "$ROOT/experiments/phase2A_cvc5_transcripts" -name "*.smt2" -type f -exec ls -lh {} \; 2>/dev/null || true
  echo
  find "$ROOT/experiments/phase2A_cvc5_transcripts" -name "*exit_code.txt" -type f -print -exec cat {} \; 2>/dev/null || true
  echo
  grep -R -n -E 'FAIL|prematurely ended communication|Broken pipe|Solver process prematurely ended communication' \
    "$ROOT/experiments/phase2A_cvc5_transcripts" 2>/dev/null || true

  echo
  echo "============================================================"
  echo "PHASE 2B: REM TIMEOUT ESCALATION"
  echo "============================================================"
  grep -R -n -E 'Rem\(Add\(Iota|Rem\(Add\(X|SUCCESS|FAIL|Timeout' \
    "$ROOT/experiments/phase2B_rem_timeout_escalation" 2>/dev/null || true

  echo
  echo "============================================================"
  echo "PHASE 2C: CONV WARNING TIMEOUT ESCALATION"
  echo "============================================================"
  grep -R -n -E 'Conv\(Pad\(input|WARNING|Timeout|SUCCESS-Overall' \
    "$ROOT/experiments/phase2C_conv_warning_timeout_escalation" 2>/dev/null || true

  echo
  echo "============================================================"
  echo "PHASE 3: SLICE VARIANTS"
  echo "============================================================"
  grep -R -n -E 'Slice\(Pad\(A\)\)|Slice\(Reverse|SUCCESS|FAIL|Timeout|prematurely ended communication' \
    "$ROOT/experiments/phase3_slice_variants" 2>/dev/null || true
} | tee "$SUMMARY"

echo
echo "Summary written to:"
echo "$SUMMARY"
