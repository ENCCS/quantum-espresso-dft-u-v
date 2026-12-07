#!/bin/bash
#SBATCH --job-name=qe76-build
#SBATCH --account=project_XXX
#SBATCH --partition=debug
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=32G
#SBATCH --time=00:30:00
set -euo pipefail
export EBU_USER_PREFIX=/project/project_XXX/EasyBuild
module --force purge
module load LUMI/25.03 partition/C EasyBuild-user
cd "$SLURM_SUBMIT_DIR"
eb ./QuantumESPRESSO-7.6-cpeGNU-25.03-CPU-MR3004.eb -r --parallel="$SLURM_CPUS_PER_TASK"
