#!/usr/bin/env bash
set -u

ROOT="/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project"
REPO="$ROOT/repo/TensorRight"
OUT="$ROOT/experiments/phase2A_cvc5_transcripts"

cd "$REPO" || exit 1

mkdir -p \
  "$OUT/F4_exp_rule" \
  "$OUT/F3_dot_rule" \
  "$OUT/F5_slice_pad_rule" \
  "$OUT/F6_slice_reverse_rule"

echo "=== Restoring source files to committed baseline ==="
git restore rules/xla/mul/Main.hs rules/xla/dot/Main.hs rules/xla/slice/Main.hs

echo "=== Patching source files to emit SBV transcripts through Grisette sbvConfig ==="
python3 - <<'PY'
from pathlib import Path
import re

ROOT = Path("/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project")
REPO = ROOT / "repo" / "TensorRight"
OUT = ROOT / "experiments" / "phase2A_cvc5_transcripts"

# ---------- F4: mul/Main.hs ----------
mul = REPO / "rules/xla/mul/Main.hs"
text = mul.read_text()

old_import = "import Grisette (cvc5)\nimport TensorRight\n"
new_import = "import Grisette (GrisetteSMTConfig (..), cvc5)\nimport Data.SBV (SMTConfig (..))\nimport TensorRight\n"
if old_import not in text:
    raise SystemExit("F4 import block not found in mul/Main.hs")
text = text.replace(old_import, new_import, 1)

pattern = r'(?m)^(\s*)verifyDSLWith\s+cvc5\s+rule10\s*$'
replacement = rf'''\1verifyDSLWith
\1  ( cvc5
\1      {{ sbvConfig =
\1          (sbvConfig cvc5)
\1            {{ transcript =
\1                Just
\1                  "{OUT}/F4_exp_rule/F4_exp_rule_transcript.smt2"
\1            }}
\1      }}
\1  )
\1  rule10'''
text, count = re.subn(pattern, replacement, text)
if count != 1:
    raise SystemExit(f"F4 verify replacement count={count}, expected 1")
mul.write_text(text)

# ---------- F3: dot/Main.hs ----------
dot = REPO / "rules/xla/dot/Main.hs"
text = dot.read_text()

old_import = "import Grisette hiding (dot, (-->))\nimport TensorRight\n"
new_import = "import Grisette hiding (dot, (-->))\nimport Data.SBV (SMTConfig (..))\nimport TensorRight\n"
if old_import not in text:
    raise SystemExit("F3 import block not found in dot/Main.hs")
text = text.replace(old_import, new_import, 1)

pattern = r'(?m)^(\s*)verifyNumDSLWith\s+cvc5\s+rule01\s*$'
replacement = rf'''\1verifyNumDSLWith
\1  ( cvc5
\1      {{ sbvConfig =
\1          (sbvConfig cvc5)
\1            {{ transcript =
\1                Just
\1                  "{OUT}/F3_dot_rule/F3_dot_rule_transcript.smt2"
\1            }}
\1      }}
\1  )
\1  rule01'''
text, count = re.subn(pattern, replacement, text)
if count != 1:
    raise SystemExit(f"F3 verify replacement count={count}, expected 1")
dot.write_text(text)

# ---------- F5 / F6: slice/Main.hs ----------
slc = REPO / "rules/xla/slice/Main.hs"
text = slc.read_text()

old_import = "import Grisette hiding ((-->))\nimport TensorRight\n"
new_import = "import Grisette hiding ((-->))\nimport Data.SBV (SMTConfig (..))\nimport TensorRight\n"
if old_import not in text:
    raise SystemExit("Slice import block not found in slice/Main.hs")
text = text.replace(old_import, new_import, 1)

pattern = r'(?m)^(\s*)verifyAnyDTypeDSLWith\s+cvc5\s+rule04\s*$'
replacement = rf'''\1verifyAnyDTypeDSLWith
\1  ( cvc5
\1      {{ sbvConfig =
\1          (sbvConfig cvc5)
\1            {{ transcript =
\1                Just
\1                  "{OUT}/F5_slice_pad_rule/F5_slice_pad_rule_transcript.smt2"
\1            }}
\1      }}
\1  )
\1  rule04'''
text, count = re.subn(pattern, replacement, text)
if count != 1:
    raise SystemExit(f"F5 verify replacement count={count}, expected 1")

pattern = r'(?m)^(\s*)verifyAnyDTypeDSLWith\s+cvc5\s+rule13\s*$'
replacement = rf'''\1verifyAnyDTypeDSLWith
\1  ( cvc5
\1      {{ sbvConfig =
\1          (sbvConfig cvc5)
\1            {{ transcript =
\1                Just
\1                  "{OUT}/F6_slice_reverse_rule/F6_slice_reverse_rule_transcript.smt2"
\1            }}
\1      }}
\1  )
\1  rule13'''
text, count = re.subn(pattern, replacement, text)
if count != 1:
    raise SystemExit(f"F6 verify replacement count={count}, expected 1")

slc.write_text(text)

print("Phase 2A patches applied successfully.")
PY

echo "=== Running mul / dot / slice with transcript instrumentation ==="
stack run rules-xla-mul 2>&1 | tee "$OUT/F4_exp_rule/F4_exp_rule_run.log"
stack run rules-xla-dot 2>&1 | tee "$OUT/F3_dot_rule/F3_dot_rule_run.log"
stack run rules-xla-slice 2>&1 | tee "$OUT/F5_F6_slice_rules_run.log"

echo "=== Checking generated transcript files ==="
find "$OUT" -name "*.smt2" -type f -exec ls -lh {} \; | tee "$OUT/transcript_files_found.txt"

echo "=== Directly replaying all available transcripts with cvc5 ==="
set -o pipefail
while IFS= read -r smtfile; do
  base="$(basename "$smtfile" .smt2)"
  dir="$(dirname "$smtfile")"
  echo "----- Replaying $smtfile -----"
  /usr/bin/cvc5 --lang smt --incremental --nl-cov "$smtfile" 2>&1 | tee "$dir/${base}_direct_replay.log"
  code="${PIPESTATUS[0]}"
  echo "$code" | tee "$dir/${base}_direct_replay_exit_code.txt"
done < <(find "$OUT" -name "*.smt2" -type f | sort)

echo "=== Restoring source files after Phase 2A ==="
git restore rules/xla/mul/Main.hs rules/xla/dot/Main.hs rules/xla/slice/Main.hs

echo "=== Phase 2A completed ==="
