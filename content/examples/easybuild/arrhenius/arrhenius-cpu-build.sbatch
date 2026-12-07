#!/bin/bash
#SBATCH --job-name=qe76-mr3004-cpu
#SBATCH --account=CPU_ACCOUNT_XXX
#SBATCH --partition=cpu
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=48G
#SBATCH --time=00:20:00
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
# Choose a shared project installation; keep it available after the job.
export QE_EB_PREFIX=/YOUR_PROJECT/EasyBuild/qe76-mr3004-cpu
module purge
module load buildtool-easybuild/5.2.1-hpca3ef7d197
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
eb ./QuantumESPRESSO-7.6-gmpflf-2026.03-MR3004.eb \
    --prefix="$QE_EB_PREFIX" --buildpath="$SLURM_SUBMIT_DIR/build-cpu" \
    --sourcepath="$SLURM_SUBMIT_DIR/sources:/software/sse2/generic/easybuild/sources" \
    --parallel="$SLURM_CPUS_PER_TASK" --max-parallel="$SLURM_CPUS_PER_TASK" \
    --disable-group-writable-installdir --disable-set-gid-bit --umask=077
