#!/bin/bash
#SBATCH --job-name=qe76-mr3004-gpu
#SBATCH --account=GPU_ACCOUNT_XXX
#SBATCH --partition=gpu
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=48G
#SBATCH --time=00:20:00
#SBATCH --gpus=1
#SBATCH --network=single_node_vni
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
# Choose a shared project installation; keep it available after the job.
export QE_EB_PREFIX=/YOUR_PROJECT/EasyBuild/qe76-mr3004-gpu
module purge
module load GPU/buildtool-easybuild/5.2.1-hpca3ef7d197
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
# Short node-local paths avoid NVHPC device-symbol collisions.
qe_build_tmp=$(mktemp -d /tmp/qemr4.XXXXXXXX)
qe_eb_tmp="$SLURM_SUBMIT_DIR/eb-tmp-gpu-${SLURM_JOB_ID}"
mkdir -p "$qe_eb_tmp"
export SRUN_CPUS_PER_TASK=$SLURM_CPUS_PER_TASK
qe_toolchains="/software/sse2/generic/manual/easybuild/5.2.1-hpca3ef7d197/toolchains/*.py,/software/sse2/generic/manual/easybuild/5.2.1-hpca3ef7d197/toolchains/*/*.py,$SLURM_SUBMIT_DIR/toolchains/*.py"
eb ./QuantumESPRESSO-7.6-nvmpichcnvpl-25.9-MR3004.eb \
    --include-toolchains="$qe_toolchains" \
    --prefix="$QE_EB_PREFIX" --buildpath="$qe_build_tmp" --tmpdir="$qe_eb_tmp" \
    --sourcepath="$SLURM_SUBMIT_DIR/sources:/software/sse2/generic/easybuild/sources" \
    --parallel="$SLURM_CPUS_PER_TASK" --max-parallel="$SLURM_CPUS_PER_TASK" \
    --disable-group-writable-installdir --disable-set-gid-bit --umask=077
