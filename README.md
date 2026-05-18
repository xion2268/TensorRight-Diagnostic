# TensorRight Diagnostic Study Artifact

This repository contains the code, experiment scripts, result summaries, and reproducibility materials for:

**Understanding Verification Difficulty in Tensor Graph Rewrite Rules:  
A TensorRight-Based Reproduction and Diagnostic Study**

## Relationship to the Original TensorRight Project

This artifact is built on the public TensorRight project by ADAPT-uiuc:

- Original TensorRight repository: https://github.com/ADAPT-uiuc/TensorRight

The `TensorRight/` directory in this repository is a modified snapshot of that public codebase, kept here so the study can be reproduced from a single artifact repository. The original TensorRight license and notice files are preserved under:

- `TensorRight/LICENSE`
- `TensorRight/NOTICE`

My project-specific additions include:
- verifier instrumentation in `Core/Verify.hs` and `DSL/Verify.hs`,
- diagnostic experiment scripts,
- parsed summaries and raw output logs,
- artifact documentation,
- the final report folder.

For a fuller attribution note, see `docs/UPSTREAM_ATTRIBUTION.md`.

## Research Focus

TensorRight proves arbitrary-rank tensor rewrite correctness by reducing the problem to finite bounded proof obligations. This project studies the complementary practical question:

> After bounded proof obligations are generated, why are some tensor rewrite rules easy to verify while others remain slow, warning-prone, or timeout-limited?

## Main Findings

1. The corrected full-batch rerun verifies **116 of 119 parsed rules** when warning-success cases are counted as verified.
2. Persistent failed cases concentrate in **modular-arithmetic rewrites**.
3. Controlled variants of `Slice(Pad(A)) => A` show that several hard cases stall at:
   - `precondition-valid-input-check`
   rather than at the final semantic equivalence proof.
4. Split-domain variants show that zero-size and positive-size regimes are tractable in isolation, while their mixed symbolic domain is much harder.
5. Operator-level timing benchmarks show that practical verification cost depends on symbolic structure, not bounded-task count alone.

## Repository Layout

```text
TensorRight-Diagnostic/
├── README.md
├── TensorRight/                 # Modified TensorRight snapshot + final scripts
├── experiments/                 # Selected raw outputs used by the report
├── analysis_outputs/            # Report-ready summaries
├── docs/                        # Attribution, reproducibility, and result maps
├── paper/                       # Note on the separately submitted course report
├── materials/                   # Supporting snippets and presentation materials
└── archive/                     # Development-only scripts and superseded outputs
```

## Key Artifact Documents

- `docs/UPSTREAM_ATTRIBUTION.md`
- `docs/ARTIFACT_STRUCTURE.md`
- `docs/PAPER_TO_ARTIFACT_MAP.md`
- `docs/RESULT_MANIFEST.md`
- `docs/SOLVER_SETUP_CVC5_POLY.md`
- `docs/CODE_MODIFICATIONS.md`

## Dependencies

The experiments were run with:

- Ubuntu / WSL
- GHC 9.10.1
- Stack 3.9.3
- Python 3.12.3
- Z3 4.8.12
- cvc5 1.1.2 with LibPoly support for `--nl-cov`

See `docs/SOLVER_SETUP_CVC5_POLY.md`.

## Reproducing the Main Results

From the repository root:

```bash
cd TensorRight
stack build
```

### A. Corrected full-batch reproduction and dot-rule diagnostic

```bash
export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
bash final_required_rerun_bundle/run_required_final_rerun.sh
```

### B. Formula-side tractability diagnostics

```bash
bash batch_experiments/run_extended_timing_pipeline.sh
```

### C. Final Z0/P1 and higher-rank diagnostics

```bash
bash batch_experiments/run_final_addendum_and_higher_rank_pipeline.sh
```

## Report-Relevant Output Files

Start with:

- `analysis_outputs/extended_formula_timeout_stage_60s_summary.md`
- `analysis_outputs/extended_formula_long_probe_300s_summary.md`
- `analysis_outputs/final_formula_addendum_z0_p1_summary.md`
- `analysis_outputs/extended_rank_task_benchmark_summary.md`
- `analysis_outputs/higher_rank_diagnostic_dot_pad_summary.md`

For a fuller map, see `docs/PAPER_TO_ARTIFACT_MAP.md`.

## Course Context

Course: **CS 790/657: Domain Specific Programming for AI**

Repository URL used in the report:

- https://github.com/xion2268/TensorRight-Diagnostic
