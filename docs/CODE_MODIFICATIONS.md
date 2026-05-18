# Code Modifications

The study intentionally modifies two TensorRight internal verifier files:

1. `TensorRight/src/TensorRight/Internal/Core/Verify.hs`
2. `TensorRight/src/TensorRight/Internal/DSL/Verify.hs`

The modifications add:
- bound-inference timing,
- bounded-task timing,
- proof-stage timing,
- line-buffered / flushed output for timeout localization,
- optional higher-rank diagnostic probes.

The exact diff captured from the source workspace is stored in:

- `docs/instrumentation_patch.diff`

Temporary rule-source edits used for targeted experiments are performed by scripts and restored afterward.
