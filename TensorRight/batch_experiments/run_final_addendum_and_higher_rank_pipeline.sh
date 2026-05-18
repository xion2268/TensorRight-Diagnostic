\
#!/usr/bin/env bash
set -u

./batch_experiments/run_final_formula_addendum_z0_p1.sh
python3 ./batch_experiments/summarize_final_formula_addendum_z0_p1.py

./batch_experiments/run_higher_rank_diagnostic_dot_pad.sh
python3 ./batch_experiments/summarize_higher_rank_diagnostic_dot_pad.py

echo
echo "============================================================"
echo "FINAL ADDENDUM + HIGHER-RANK DIAGNOSTIC PIPELINE COMPLETED"
echo "============================================================"
