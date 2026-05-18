# Relationship to the Original TensorRight Project

This artifact is built on the public TensorRight project by ADAPT-uiuc:

- Original repository: https://github.com/ADAPT-uiuc/TensorRight

The `TensorRight/` directory in this artifact is a modified snapshot of that public codebase, retained to make the experiments in this study directly runnable and reproducible from a single repository.

The original TensorRight license and notice files are preserved under:

- `TensorRight/LICENSE`
- `TensorRight/NOTICE`

## Project-specific additions

The study-specific contributions in this artifact include:

1. Verification timing instrumentation in:
   - `TensorRight/src/TensorRight/Internal/Core/Verify.hs`
   - `TensorRight/src/TensorRight/Internal/DSL/Verify.hs`

2. Diagnostic experiment scripts under:
   - `TensorRight/batch_experiments/`
   - `TensorRight/final_required_rerun_bundle/`

3. Parsed summaries, raw logs, and controlled diagnostics under:
   - `analysis_outputs/`
   - `experiments/`
   - `TensorRight/final_required_rerun_outputs/`

4. Artifact documentation under:
   - `docs/`

Development-only scripts and superseded intermediate summaries are preserved separately under:
- `archive/`
