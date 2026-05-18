# TensorRight final required rerun bundle

This bundle is designed for the **remaining reruns needed before writing the final report**.

It performs two logically separate reruns:

1. **Corrected full XLA-style batch reproduction under the poly-enabled cvc5 binary**
   - This produces the updated full-batch rule-level table and category summaries.
   - These outputs can replace or qualify the earlier preliminary `109 success + 3 warning success + 6 failed` table.

2. **Separate targeted Dot rule03 fixed diagnostic**
   - The current source contains:
     ```haskell
     rewrite "Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)" lhs lhs
     ```
   - The script temporarily changes only that line to:
     ```haskell
     rewrite "Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)" lhs rhs
     ```
   - It then runs the dot executable and restores the original source file automatically.

---

## One-command run

### Option A: run from the TensorRight repo root

```bash
cd "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/repo/TensorRight"
export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
bash /absolute/path/to/final_required_rerun_bundle/run_required_final_rerun.sh
```

### Option B: pass the repo path explicitly

```bash
export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
bash /absolute/path/to/final_required_rerun_bundle/run_required_final_rerun.sh "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/repo/TensorRight"
```

---

## Output location

Each run creates a timestamped folder:

```text
TensorRight/final_required_rerun_outputs/YYYYMMDD_HHMMSS/
```

The most important final-report outputs are:

```text
report_ready_overview.md
full_batch_poly/analysis/xla_rule_results_corrected_poly.csv
full_batch_poly/analysis/category_summary_corrected_poly.csv
full_batch_poly/analysis/failure_rules_corrected_poly.csv
full_batch_poly/analysis/warning_rules_corrected_poly.csv
full_batch_poly/analysis/slow_rules_corrected_poly.csv
dot_rule03_fixed_targeted/dot_rule03_fixed_summary.md
```

---

## What the pipeline checks before running

The script verifies that:

- `stack` is available;
- `python3` is available;
- `z3` is available;
- `cvc5` is available;
- the visible `cvc5` binary reports **LibPoly** support;
- the visible `cvc5` binary exposes `--nl-cov`.

If the wrong cvc5 binary is visible, the pipeline stops before running experiments.

---

## Files included in this bundle

```text
run_required_final_rerun.sh
README_run_first.md
scripts/check_environment.sh
scripts/run_full_xla_poly_batch.sh
scripts/parse_xla_log_flexible.py
scripts/summarize_xla_results_flexible.py
scripts/run_dot_rule03_fixed_targeted.sh
scripts/summarize_dot_rule03_fixed.py
scripts/make_report_ready_overview.py
```

---

## Why these reruns matter for the final report

The final report needs a clean distinction between:

- the **initial batch reproduction**, which exposed warning/failure patterns;
- the **solver-corrected full-batch reproduction**, which removes the earlier non-poly cvc5 configuration issue;
- the **separate Dot rule03 fixed diagnostic**, which addresses the implementation caveat without contaminating the baseline full-batch reproduction.
