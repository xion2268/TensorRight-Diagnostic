#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO_ROOT="${1:-$PWD}"

if [ ! -f "$REPO_ROOT/tensor-right.cabal" ]; then
  echo "ERROR: Please run this script from the TensorRight repo root, or pass the repo root as argument." >&2
  exit 1
fi

mkdir -p "$REPO_ROOT/project_timing_backups"

CORE_DST="$REPO_ROOT/src/TensorRight/Internal/Core/Verify.hs"
DSL_DST="$REPO_ROOT/src/TensorRight/Internal/DSL/Verify.hs"

if [ ! -f "$REPO_ROOT/project_timing_backups/Core.Verify.hs.before_timing" ]; then
  cp "$CORE_DST" "$REPO_ROOT/project_timing_backups/Core.Verify.hs.before_timing"
fi
if [ ! -f "$REPO_ROOT/project_timing_backups/DSL.Verify.hs.before_timing" ]; then
  cp "$DSL_DST" "$REPO_ROOT/project_timing_backups/DSL.Verify.hs.before_timing"
fi

cp "$ROOT/src/TensorRight/Internal/Core/Verify.hs" "$CORE_DST"
cp "$ROOT/src/TensorRight/Internal/DSL/Verify.hs" "$DSL_DST"

echo "Applied TensorRight timing instrumentation."
echo "Patched:"
echo "  $CORE_DST"
echo "  $DSL_DST"
