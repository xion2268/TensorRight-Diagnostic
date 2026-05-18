\
#!/usr/bin/env bash
set -u

./batch_experiments/run_extended_formula_timeout_stage_60s.sh
./batch_experiments/run_extended_formula_long_probe_300s.sh
./batch_experiments/run_extended_rank_task_benchmark.sh

python3 ./batch_experiments/summarize_extended_formula_results.py
python3 ./batch_experiments/summarize_extended_rank_benchmark.py

echo
echo "============================================================"
echo "EXTENDED TIMING PIPELINE COMPLETED"
echo "============================================================"
