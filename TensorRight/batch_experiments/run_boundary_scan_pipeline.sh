#!/usr/bin/env bash
set -u

./batch_experiments/run_boundary_scan_60s.sh
python3 ./batch_experiments/summarize_boundary_scan_60s.py

echo
echo "============================================================"
echo "60s BOUNDARY SCAN PIPELINE COMPLETED"
echo "============================================================"
echo
echo "Summary files:"
echo "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/analysis_outputs/boundary_scan_60s_summary.csv"
echo "/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project/analysis_outputs/boundary_scan_60s_summary.md"
