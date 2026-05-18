#!/usr/bin/env bash
set -u

./batch_experiments/run_boundary_study.sh
./batch_experiments/replay_boundary_transcripts_with_stats.sh
python3 ./batch_experiments/summarize_boundary_study.py

echo
echo "============================================================"
echo "BOUNDARY PIPELINE COMPLETED"
echo "============================================================"
echo
echo "Summary files:"
echo "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/analysis_outputs/boundary_study_summary.csv"
echo "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/analysis_outputs/boundary_study_summary.md"
