# Report-ready overview of the required reruns

## 1. Corrected full-batch reproduction under poly-enabled cvc5

- Total parsed rules: **119**
- Success: **112**
- Success with warning: **4**
- Failed: **2**
- Unknown: **1**
- Verified including warning-success: **116/119**

### Category summary

| Category | Total | Success | Warning success | Failed | Unknown | Avg runtime (s) | Max runtime (s) |
|---|---:|---:|---:|---:|---:|---:|---:|
| broadcast | 9 | 9 | 0 | 0 | 0 | 0.231048 | 0.305127 |
| concat | 4 | 4 | 0 | 0 | 0 | 0.508263 | 0.961421 |
| conv | 4 | 2 | 1 | 0 | 1 | 11.352752 | 19.961548 |
| div_rem | 8 | 6 | 0 | 2 | 0 | 4.036253 | 11.195473 |
| dot | 7 | 5 | 2 | 0 | 0 | 1.535549 | 4.192852 |
| dynamic_slice | 6 | 6 | 0 | 0 | 0 | 0.471730 | 0.847234 |
| dynamic_update_slice | 4 | 4 | 0 | 0 | 0 | 1.125903 | 1.936692 |
| elementwise_arithmetic | 16 | 16 | 0 | 0 | 0 | 0.218195 | 0.418418 |
| exp_nonlinear | 1 | 1 | 0 | 0 | 0 | 0.040967 | 0.040967 |
| iota | 1 | 1 | 0 | 0 | 0 | 0.214153 | 0.214153 |
| layout_like | 6 | 6 | 0 | 0 | 0 | 0.412015 | 0.548466 |
| logical_comparison | 19 | 19 | 0 | 0 | 0 | 0.169120 | 0.313964 |
| min_max_clamp_select | 6 | 6 | 0 | 0 | 0 | 0.314732 | 0.427506 |
| pad | 5 | 5 | 0 | 0 | 0 | 2.820483 | 9.652435 |
| reduce | 7 | 6 | 1 | 0 | 0 | 0.902352 | 1.837514 |
| slice | 16 | 16 | 0 | 0 | 0 | 1.702222 | 7.438872 |

### Failed rules after corrected full-batch rerun

- **Rem(Add(Iota, Const), Const) ⇒ Rem(Iota, Const)** — category=div_rem; failure=timeout; runtime=10.141231s
- **Rem(Add(X, Const), Const) ⇒ Rem(X, Const)** — category=div_rem; failure=timeout; runtime=10.138586s

### Warning-success rules after corrected full-batch rerun

- **Conv(Pad(input, innerLow, innerInt, innerHigh), weights, convLow, convInt, convHigh, rdilation)** — category=conv; warning=unknown; runtime=s
- **Reduce(Concat(Reduce(X), Reduce(Y))) ⇒ Reduce(Concat(X,Y))** — category=reduce; warning=warning; runtime=1.837514s
- **Conv(Pad(input, innerLow, innerInt, innerHigh), weights, convLow, 1, convHigh, rdilation)** — category=conv; warning=warning_timeout_or_accessibility; runtime=19.961548s
- **Dot(Concat(X, Y), Concat(C, D)) ⇒ Reduce(Concat(Broadcast(Dot(X, C)), Broadcast(Dot(Y, D)))** — category=dot; warning=warning; runtime=4.192852s
- **Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)** — category=dot; warning=warning; runtime=0.800684s

## 2. Separate Dot rule03 fixed diagnostic

- Rule: **Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)**
- Status: **success**
- Warning present: **no**
- Runtime: **1.2638616059994092 s**
- Failure type: **n/a**

## 3. Files to use in the final report

- `full_batch_poly/analysis/xla_rule_results_corrected_poly.csv`
- `full_batch_poly/analysis/category_summary_corrected_poly.csv`
- `full_batch_poly/analysis/failure_rules_corrected_poly.csv`
- `full_batch_poly/analysis/warning_rules_corrected_poly.csv`
- `full_batch_poly/analysis/slow_rules_corrected_poly.csv`
- `dot_rule03_fixed_targeted/dot_rule03_fixed_summary.md`

