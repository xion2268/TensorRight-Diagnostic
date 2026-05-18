#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="${1:-$PWD}"

if [ ! -f "$REPO_ROOT/tensor-right.cabal" ]; then
  echo "ERROR: Please run this script from the TensorRight repo root, or pass the repo root as argument." >&2
  exit 1
fi

if git -C "$REPO_ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$REPO_ROOT" restore \
    src/TensorRight/Internal/Core/Verify.hs \
    src/TensorRight/Internal/DSL/Verify.hs
  echo "Restored instrumented Verify.hs files from git."
else
  CORE_BAK="$REPO_ROOT/project_timing_backups/Core.Verify.hs.before_timing"
  DSL_BAK="$REPO_ROOT/project_timing_backups/DSL.Verify.hs.before_timing"
  if [ -f "$CORE_BAK" ] && [ -f "$DSL_BAK" ]; then
    cp "$CORE_BAK" "$REPO_ROOT/src/TensorRight/Internal/Core/Verify.hs"
    cp "$DSL_BAK" "$REPO_ROOT/src/TensorRight/Internal/DSL/Verify.hs"
    echo "Restored instrumented Verify.hs files from local backups."
  else
    echo "ERROR: Cannot restore Verify.hs files. No git restore available and backups are missing." >&2
    exit 1
  fi
fi
