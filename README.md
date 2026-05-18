# TensorRight Diagnostic Study Artifact

This repository contains the source code, experiment scripts, and results for the course project:

**Residual Difficulty in Bounded Tensor Rewrite Verification:  
A Reproduction and Diagnostic Study of TensorRight**

The project reproduces TensorRight's XLA-style rewrite verification benchmark, diagnoses solver-configuration artifacts, and studies the residual tractability limits that remain after TensorRight reduces arbitrary-rank verification to bounded proof obligations.

## Main Findings

1. A corrected poly-enabled cvc5 environment changes the interpretation of several apparent failures.
2. The corrected full-batch rerun verifies 116 of 119 parsed rules when warning-success cases are counted as verified.
3. Persistent hard failures concentrate in modular arithmetic rewrites.
4. Controlled variants of `Slice(Pad(A)) => A` show that hard cases stall at:
   - `precondition-valid-input-check`
   rather than at the final semantic equivalence proof.
5. Domain splitting shows that zero-size and positive-size domains are each easy in isolation, while their mixed symbolic encoding causes severe solver difficulty.
6. Operator-level timing benchmarks show that practical verification cost depends on symbolic structure, not bounded-task count alone.

## Repository Layout

```text
TensorRight_Diagnostic_Study_GitHub/
├── README.md
├── .gitignore
├── TensorRight/                 # TensorRight codebase plus final experiment scripts
├── experiments/                 # Selected raw experiment outputs used in the report
├── analysis_outputs/            # Report-ready CSV / Markdown summaries
├── materials/                   # Rule snippets and helper materials
├── docs/                        # Packaging notes, code patch diff, manifests
└── paper/                       # Place the final submitted PDF here if desired
```

## Key Code Changes

The study uses instrumented versions of:

- `TensorRight/src/TensorRight/Internal/Core/Verify.hs`
- `TensorRight/src/TensorRight/Internal/DSL/Verify.hs`

These modifications add:
- bound-inference timing,
- per-bounded-task timing,
- proof-stage timing,
- line-flushed timeout markers,
- optional diagnostic higher-rank probes.

A code diff against the source workspace is stored in:

- `docs/instrumentation_patch.diff`

## Dependencies

The experiments were run with:

- Ubuntu / WSL
- GHC 9.10.1
- Stack 3.9.3
- Python 3.12.3
- Z3 4.8.12
- cvc5 1.1.2 with LibPoly support for `--nl-cov`

See:

- `docs/SOLVER_SETUP_CVC5_POLY.md`

## Reproducing Main Results

From the artifact root:

```bash
cd TensorRight
stack build
```

### A. Corrected full-batch reproduction and dot rule diagnostic

```bash
export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
bash final_required_rerun_bundle/run_required_final_rerun.sh
```

### B. Formula-side tractability diagnostics

```bash
bash batch_experiments/run_extended_timing_pipeline.sh
```

### C. Final Z0 / P1 and higher-rank addendum

```bash
bash batch_experiments/run_final_addendum_and_higher_rank_pipeline.sh
```

## Results Included

Selected precomputed outputs are included under:

- `experiments/`
- `analysis_outputs/`
- `TensorRight/final_required_rerun_outputs/`

The most report-relevant summaries include:

- `analysis_outputs/extended_formula_timeout_stage_60s_summary.md`
- `analysis_outputs/extended_formula_long_probe_300s_summary.md`
- `analysis_outputs/extended_rank_task_benchmark_summary.md`
- `analysis_outputs/final_formula_addendum_z0_p1_summary.md`
- `analysis_outputs/higher_rank_diagnostic_dot_pad_summary.md`

## Course Context

Course: **CS 790/657: Domain Specific Programming for AI**

Add the final submitted PDF to `paper/` if desired, and paste this repository URL into the report's final “Project Links” section.
