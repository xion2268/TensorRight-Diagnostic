# Dot rule03 fixed diagnostic summary

This diagnostic temporarily patches the rule invocation from `lhs lhs` to `lhs rhs`, runs the dot executable, and restores the original source file afterward.

- Rule: **Dot(A,Dot(B,C)) ⇒ Dot(Dot(A,B),C)**
- Status: **success**
- Warning present: **no**
- Runtime: **1.2638616059994092 s**
- Failure type: **n/a**

## Message excerpt

`[SUCCESS-Overall]: [1.2638616059994092s] Verification succeeded.`

Full extracted rule block: `dot_rule03_fixed_block.txt`
