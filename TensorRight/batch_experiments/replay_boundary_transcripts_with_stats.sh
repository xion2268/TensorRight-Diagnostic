#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
OUT="$ROOT/experiments/boundary_study_slice_pad"

export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

echo "============================================================"
echo "REPLAY BOUNDARY TRANSCRIPTS WITH CVC5 STATS"
echo "============================================================"

find "$OUT" -name "*_rule04_transcript.smt2" -type f | sort | while IFS= read -r SMTFILE; do
  VDIR="$(dirname "$SMTFILE")"
  BASE="$(basename "$SMTFILE" .smt2)"

  echo
  echo "Replaying $SMTFILE"

  /usr/bin/time \
    -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" \
    -o "$VDIR/${BASE}_stats_time_meta.txt" \
    cvc5 \
      --lang smt \
      --incremental \
      --nl-cov \
      --stats \
      --tlimit=60000 \
      "$SMTFILE" \
      > "$VDIR/${BASE}_stats_replay.log" 2>&1

  CODE=$?
  echo "$CODE" > "$VDIR/${BASE}_stats_replay_exit_code.txt"
done

echo "Transcript replay with stats completed."
