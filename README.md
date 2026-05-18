# TensorRight Diagnostic Study

This repository contains the code, experiment scripts, and result artifacts for:

**Understanding Verification Difficulty in Tensor Graph Rewrite Rules:  
A TensorRight-Based Reproduction and Diagnostic Study**

## Overview

TensorRight reduces arbitrary-rank tensor rewrite verification to finite bounded proof obligations.  
This project studies a complementary practical question:

> Why do some bounded tensor rewrite checks remain easy to verify, while others become slow, warning-prone, or timeout-limited?

## Relationship to TensorRight

This artifact is built on the public TensorRight project:

- Original repository: https://github.com/ADAPT-uiuc/TensorRight

The `TensorRight/` directory is a modified snapshot retained for reproducibility.  
The original license and notice files are preserved in:

- `TensorRight/LICENSE`
- `TensorRight/NOTICE`

Project-specific additions include verifier instrumentation, diagnostic scripts, experiment outputs, and reproducibility documentation.

## Repository Structure

```text
TensorRight-Diagnostic/
├── TensorRight/          # Modified TensorRight code and experiment scripts
├── experiments/          # Selected raw experiment outputs
├── analysis_outputs/     # Report summaries
├── docs/                 # Attribution, setup, and result mapping
├── materials/            # Supporting materials
└── archive/              # Development-only or superseded files
