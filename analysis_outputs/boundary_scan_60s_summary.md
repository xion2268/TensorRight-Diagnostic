# 60s Boundary Scan Summary: `Slice(Pad(A)) ⇒ A`

| Variant | Meaning | Status | Wall time (s) | Success runtime (s) | Conditions | Accesses | Tasks |
|---|---|---|---:|---:|---|---|---|
| D0 | Baseline | SUCCESS_60S | 7.89 | 7.5066233329998795 | 1; 1; 1 | 2; 2; 2 | 1; 1; 1 |
| D1 | newMap(rcSize) + sz>=1 | SUCCESS_60S | 8.44 | 7.5424646379942715 | 1; 1; 1 | 2; 2; 2 | 1; 1; 1 |
| D2 | newMap(rcSize) + sz>=0 | TIMEOUT_60S | 59.08 |  |  |  |  |
| D3 | newMap(rcSize), no size lower bound | TIMEOUT_60S | 59.06 |  |  |  |  |
| H1 | remove explicit rcHigh>=0 | TIMEOUT_60S | 59.06 |  |  |  |  |

## Reading the statuses

- `SUCCESS_60S`: completed within the common 60-second tractability budget.
- `TIMEOUT_60S`: did not complete within 60 seconds.
- `OTHER_FAIL_60S`: terminated for a non-timeout reason and needs inspection.
- `BUILD_FAIL`: generated Haskell variant did not compile.
