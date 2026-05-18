# Experiment Timeline

## Phase 0: Environment restoration
- Located the existing TensorRight project.
- Moved it into the course workspace.
- Verified Stack, Z3, and cvc5 availability.

## Phase 1: Initial full-batch reproduction
- Parsed 118 rule outcomes.
- Observed 109 clean successes, 3 warning-successes, and 6 failures.

## Phase 2A: cvc5 transcript diagnosis
- Generated and replayed SMT transcripts for representative cvc5 failures.
- Identified missing LibPoly / `--nl-cov` capability in the initial solver environment.

## Phase 2B: Modular arithmetic timeout escalation
- Increased timeout budgets for two div/rem failures.
- Persistent Z3 timeouts remained.

## Phase 2C: Convolution warning timeout escalation
- Investigated accessibility-check timeouts in convolution cases.

## Phase 2D: Poly-enabled cvc5 corrected rerun
- Rebuilt cvc5 with LibPoly support.
- Corrected full batch produced 112 clean successes, 4 warning-successes, 2 failures, and 1 unknown among 119 parsed rules.

## Phase 3: Dot reassociation source inspection
- Found a benchmark-level `lhs lhs` invocation error.
- Patched temporarily to `lhs rhs`, reran, and restored the source.

## Phase 4: Slice(Pad(A)) boundary scan
- D0/D1 succeeded.
- D2/D3/H1 timed out under 60 seconds.

## Phase 5: Timing instrumentation
- Added bound/task/stage timing to TensorRight verification internals.

## Phase 6: 60s and 300s stage localization
- D2/D3/H1 timed out at `precondition-valid-input-check`.

## Phase 7: Operator-level timing benchmark
- Benchmarked dot, pad, reduce, and dynamic-update-slice modules.

## Phase 8: Final formula addendum
- Z0 (`sz == 0`) and P1 (`sz >= 2`) both completed quickly.

## Phase 9: Higher-rank diagnostic probe
- Dot probe exposed structural invalidity under naive rank lifting.
- Pad probe timed out before high-rank tasks were reached.
