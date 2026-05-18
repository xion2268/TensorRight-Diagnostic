# Instrumented Formula-Boundary Timing Summary

| Variant | Meaning | Status | Wall (s) | Success runtime (s) | Last timing marker |
|---|---|---|---:|---:|---|
| D0 | Baseline | SUCCESS_60S | 2.07 | 1.198591148997366 | `[TASK-END]: ndim=fromList [(rclass,1)], elapsed=0.3141881720002857s` |
| D1 | newMap(rcSize) + sz>=1 | SUCCESS_60S | 2.00 | 1.1395091470003536 | `[TASK-END]: ndim=fromList [(rclass,1)], elapsed=0.3163737779977964s` |
| D2 | newMap(rcSize) + sz>=0 | TIMEOUT_60S | 60.01 |  | `` |
| D3 | newMap(rcSize), no size lower bound | TIMEOUT_60S | 60.01 |  | `` |
| H1 | remove explicit rcHigh>=0 | TIMEOUT_60S | 60.01 |  | `` |

Files generated:
- `instrumented_formula_timing_summary.csv`
- `instrumented_formula_stage_events.csv`
- `instrumented_formula_task_events.csv`
