# Artifact Structure and Recommended Reading Order

## Recommended starting points

1. Read the root `README.md`.
2. Read `docs/UPSTREAM_ATTRIBUTION.md` to understand what comes from the public TensorRight repository and what was added for this study.
3. Read `docs/RESULT_MANIFEST.md` to locate report-relevant result files.
4. Read `paper/TensorRight_Final_Report.pdf` if included.

## Main directory roles

| Directory | Purpose |
|---|---|
| `TensorRight/` | Modified TensorRight snapshot plus final experiment scripts |
| `experiments/` | Selected raw logs and run outputs referenced by the report |
| `analysis_outputs/` | Report-ready CSV/Markdown summaries |
| `docs/` | Reproducibility and attribution documentation |
| `paper/` | Final course report |
| `materials/` | Supporting snippets and presentation materials |
| `archive/` | Development-only scripts and superseded outputs retained for traceability |

## Recommended reproduction commands

From the repository root:

```bash
cd TensorRight
stack build
```

### Corrected reproduction and dot-rule diagnostic

```bash
export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
bash final_required_rerun_bundle/run_required_final_rerun.sh
```

### Formula-side tractability diagnostics

```bash
bash batch_experiments/run_extended_timing_pipeline.sh
```

### Final Z0/P1 and higher-rank diagnostics

```bash
bash batch_experiments/run_final_addendum_and_higher_rank_pipeline.sh
```
