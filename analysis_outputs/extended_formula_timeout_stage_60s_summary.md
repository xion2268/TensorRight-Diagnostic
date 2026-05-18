# Extended Formula Timeout Stage 60S Summary

| Variant | Meaning | Status | Wall (s) | Last timing marker |
|---|---|---|---:|---|
| D2 | newMap(rcSize) + sz>=0 | TIMEOUT_60S | 60.02 | `[STAGE-START]: precondition-valid-input-check` |
| D3 | newMap(rcSize), no size lower bound | TIMEOUT_60S | 60.01 | `[STAGE-START]: precondition-valid-input-check` |
| H1 | remove explicit rcHigh>=0 | TIMEOUT_60S | 60.01 | `[STAGE-START]: precondition-valid-input-check` |

## Started stages

- **D2**: precondition-weakest-check | precondition-valid-input-check
- **D3**: precondition-weakest-check | precondition-valid-input-check
- **H1**: precondition-weakest-check | precondition-valid-input-check

## Completed stages

- **D2**: precondition-weakest-check:8.059482799944817e-2s
- **D3**: precondition-weakest-check:7.425586899989867e-2s
- **H1**: precondition-weakest-check:7.516819599914015e-2s
