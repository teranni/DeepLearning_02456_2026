#!/usr/bin/env bash
#BSUB -q gpua100
#BSUB -J week2_2_1_gpu
#BSUB -n 4
#BSUB -R "span[hosts=1]"
#BSUB -R "rusage[mem=16GB]"
#BSUB -gpu "num=1:mode=exclusive_process"
#BSUB -W 24:00
#BSUB -R "select[gpu80gb]"
#BSUB -o run_2_1_gpu.%J.out
#BSUB -e run_2_1_gpu.%J.err

# The notebook's custom Var operations are CPU-only; the GPU allocation is unused.
set -euo pipefail

cd /zhome/7e/0/224017/DeepLearning_02456_2026

source .venv/bin/activate
mkdir -p "Week2 Feedforward Python/batch_output_gpu"

jupyter nbconvert \
  --to notebook \
  --execute \
  --ExecutePreprocessor.timeout=-1 \
  --ExecutePreprocessor.kernel_name=dl02456 \
  --output 2.1-executed-gpu \
  --output-dir "Week2 Feedforward Python/batch_output_gpu" \
  "Week2 Feedforward Python/2.1 FNN AutoDif Nanograd.ipynb"
