#!/usr/bin/env bash
#BSUB -q hpc
#BSUB -J week2_2_1
#BSUB -n 1
#BSUB -W 24:00
#BSUB -R "rusage[mem=8GB]"
#BSUB -o week2_2_1.%J.out
#BSUB -e week2_2_1.%J.err

set -euo pipefail

cd /zhome/7e/0/224017/DeepLearning_02456_2026

source .venv/bin/activate
mkdir -p batch_output

jupyter nbconvert \
  --to notebook \
  --execute \
  --ExecutePreprocessor.timeout=-1 \
  --ExecutePreprocessor.kernel_name=dl02456 \
  --output 2.1-executed \
  --output-dir batch_output \
  "Week2 Feedforward Python/2.1 FNN AutoDif Nanograd.ipynb"
