#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPO="$ROOT/TensorRight"
POLY_CVC5_BIN="${POLY_CVC5_BIN:-/home/danda/tools/cvc5-poly-install/bin}"
OUT="$ROOT/experiments/instrumented_rank_tasks_dot_rule01"
ANALYSIS="$ROOT/analysis_outputs"

cd "$REPO"
mkdir -p "$OUT" "$ANALYSIS"

export PATH="$POLY_CVC5_BIN:$PATH"
hash -r

{
  echo "Timestamp: $(date)"
  echo "Repo: $REPO"
  echo "Git commit: $(git rev-parse --short HEAD)"
  echo "which cvc5: $(which cvc5)"
  echo "cvc5 --version:"
  cvc5 --version
} > "$OUT/environment_check.txt" 2>&1

git restore rules/xla/dot/Main.hs

python3 - "$OUT" <<'PY'
import re
import sys
from pathlib import Path

out = Path(sys.argv[1])
path = Path("rules/xla/dot/Main.hs")
text = path.read_text()

old_import = "import Grisette hiding (dot, (-->))\nimport TensorRight\n"
new_import = "import Grisette hiding (dot, (-->))\nimport Data.SBV (SMTConfig (..))\nimport TensorRight\n"
if old_import not in text:
    raise SystemExit("Expected dot import block not found")
text = text.replace(old_import, new_import, 1)

main_pattern = re.compile(r'main :: IO \(\)\nmain = do\n.*\Z', re.S)
transcript_path = out / "dot_rule01_rank_tasks_transcript.smt2"
new_main = f'''main :: IO ()
main = do
  print "############################## instrumented_dot_rule01 ##############################"
  verifyNumDSLWith
    ( cvc5
        {{ sbvConfig =
            (sbvConfig cvc5)
              {{ transcript =
                  Just
                    "{transcript_path}"
              }}
        }}
    )
    rule01
'''
text, count = main_pattern.subn(new_main, text)
if count != 1:
    raise SystemExit(f"dot main replacement failed, count={count}")
path.write_text(text)
print("Isolated dot rule01 and enabled transcript output.")
PY

stack build tensor-right:exe:rules-xla-dot > "$OUT/build.log" 2>&1

timeout -k 10s 120s \
  /usr/bin/time -f "WALL_SECONDS=%e\nMAX_RSS_KB=%M" -o "$OUT/time_meta.txt" \
  stack exec rules-xla-dot -- \
  > "$OUT/run.log" 2>&1
CODE=$?
echo "$CODE" > "$OUT/run_exit_code.txt"

if grep -q '\[SUCCESS-Overall\]' "$OUT/run.log"; then
  echo "SUCCESS" > "$OUT/status.txt"
elif [ "$CODE" -eq 124 ]; then
  echo "TIMEOUT_120S" > "$OUT/status.txt"
else
  echo "OTHER_FAIL" > "$OUT/status.txt"
fi

git restore rules/xla/dot/Main.hs

echo "Instrumented rank-task run for dot rule01 completed."
