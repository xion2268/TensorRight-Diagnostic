# cvc5 with LibPoly Support

Several TensorRight rules require cvc5 nonlinear-coverage functionality exposed through `--nl-cov`.
The initial cvc5 environment lacked the required LibPoly support, which caused several apparent solver failures.

The corrected experiments used:
- cvc5 1.1.2
- LibPoly-enabled build
- `--nl-cov` visible in `cvc5 --help`

Before rerunning corrected experiments, confirm:

```bash
which cvc5
cvc5 --version
cvc5 --help | grep nl-cov
```

The experiment scripts support:

```bash
export POLY_CVC5_BIN="/home/danda/tools/cvc5-poly-install/bin"
```

and will prepend that directory to `PATH`.
