#!/bin/bash
#SBATCH --job-name=qe76-mr3004-build
#SBATCH --partition=lrd_all_serial
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=01:30:00
#SBATCH --output=build-%j.out
set -eo pipefail
module load spack/0.22-06
set -u
cd "$SLURM_SUBMIT_DIR"
export OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
spack -C "$PWD/config" -e "$PWD/env" install --only package -j "$SLURM_CPUS_PER_TASK"
spack -C "$PWD/config" -e "$PWD/env" find -lv
