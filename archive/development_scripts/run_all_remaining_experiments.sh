#!/usr/bin/env bash
set -u

./batch_experiments/run_phase2A_cvc5_transcripts.sh
./batch_experiments/run_phase2B_rem_timeout_escalation.sh
./batch_experiments/run_phase2C_conv_warning_timeout_escalation.sh
./batch_experiments/run_phase3_slice_variants.sh
./batch_experiments/summarize_all_experiments.sh
