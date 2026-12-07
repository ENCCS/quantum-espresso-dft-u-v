#!/bin/bash
# Run from the extracted recipe directory on the login node.
set -eo pipefail
module load spack/0.22-06
set -u
# Keep login-node preparation below the documented CPU-time limit.
ulimit -t 480
mkdir -p config env
cat > config/repos.yaml <<YAML
repos:
- $PWD/spack-repo
YAML
cat > config/config.yaml <<YAML
config:
  build_jobs: 4
  build_stage:
  - $PWD/stage
YAML
cat > env/spack.yaml <<'YAML'
spack:
  specs:
  - webinar.quantum-espresso@7.6%oneapi@2024.1.0+mpi~openmp~scalapack~libxc~fox~gipaw~qmcpack hdf5=none ^intel-oneapi-mpi/s5hpfy2 ^intel-oneapi-mkl/vexzfit ^cmake@3.27.9
  concretizer:
    reuse: true
  view: false
YAML
spack -C "$PWD/config" -e "$PWD/env" concretize -q
spack -C "$PWD/config" -e "$PWD/env" fetch --missing
# Configure only; compilation belongs in the Slurm build job.
spack -C "$PWD/config" -e "$PWD/env" install --only package --until=cmake
