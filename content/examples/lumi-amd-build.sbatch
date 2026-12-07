#!/bin/bash
#SBATCH --job-name=qe76-amd-build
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
module load LUMI/25.09 partition/G EasyBuild-user
cd "$SLURM_SUBMIT_DIR"
eb ./QuantumESPRESSO-7.6omp-cpeCray-25.09-rocm-MR3004.eb -r --parallel="$SLURM_CPUS_PER_TASK"
