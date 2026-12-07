# Arrhenius: QE 7.6 + MR3004

These are project-local CPU and NVIDIA GPU builds, separate from the official
QE 7.6 modules. The recipes preserve the site toolchains and installed dependencies.
Original recipe authors are credited in each `.eb` header (CSCS, LUMI and KCSC).
The LUMI-derived recipes retain GPLv3 (`LICENSE.LUMI`); the upstream source patch
retains QE's GPL licence (`LICENSE.QE`). The local toolchain adapter uses the
surrounding material's MIT code licence.

## Source and validation

- Official `qe-7.6` source archive SHA256:
  `945c8f16ab330c8f0b30f4de1a9a088b85038476fcd819394e641f4d2d8b7d51`.
- QEF [MR3004](https://gitlab.com/QEF/q-e/-/merge_requests/3004), source commit
  `4bbc0c43470bd0e60d32a9d149423c1e56efd8bb`, by Spencer Mattes.
- Bundled patch SHA256:
  `94402a84bf2b86aad4819d51fb71cb16a95af4393bd20e269063298a6d4b5ca6`.
- The two `.eb` files are unchanged copies of the configurations tested on
  13 November 2026. CPU and GPU passed original U-form CoO `vc-relax` including
  its final SCF, followed by CoO SCF/HP and MnO U+V SCF/HP. These are functional
  checks of the starting cases, not convergence/scaling or outer-loop validation.
- GPU configuration repairs beyond MR3004 preserve LIBXC/OpenMP/HDF5 options
  and select CUDA/OpenACC for `sm_90`. The CPU/GPU recipes build standard
  executables; EPW and the broad upstream regression target are not included.

## Prepare once on the login node

Keep the extracted bundle on shared project storage. Edit the selected job's
`--account` and `QE_EB_PREFIX` before submission. Use different CPU and GPU
prefixes. These example job scripts adapt the validated commands, remove private
paths and accounts, and perform the build only.

For CPU source fetching, start in a fresh shell from this directory:

```bash
module purge
module load buildtool-easybuild/5.2.1-hpca3ef7d197
eb ./QuantumESPRESSO-7.6-gmpflf-2026.03-MR3004.eb \
    --sourcepath="$PWD/sources:/software/sse2/generic/easybuild/sources" --fetch
```

For the GPU recipe, use a separate fresh shell:

```bash
module purge
module load GPU/buildtool-easybuild/5.2.1-hpca3ef7d197
qe_toolchains="/software/sse2/generic/manual/easybuild/5.2.1-hpca3ef7d197/toolchains/*.py,/software/sse2/generic/manual/easybuild/5.2.1-hpca3ef7d197/toolchains/*/*.py,$PWD/toolchains/*.py"
eb ./QuantumESPRESSO-7.6-nvmpichcnvpl-25.9-MR3004.eb \
    --include-toolchains="$qe_toolchains" \
    --sourcepath="$PWD/sources:/software/sse2/generic/easybuild/sources" --fetch
```

The adapter supplies the missing `nvmpichcnvpl` toolchain class from existing
EasyBuild components. It selects MPICH BLACS and does not install/change site
dependencies. Keep the site include patterns: the NVPL class comes from them.
Run the same recipe command with `--dry-run` in place of `--fetch` to inspect
dependency availability. The build scripts deliberately omit `--robot`; a
missing site dependency should be resolved before allocating a build job.

Fetching and build jobs use the same project source directory and site cache.

## Build in an allocation

Submit only the backend you need, after fetching completes:

```bash
sbatch arrhenius-cpu-build.sbatch
# Or, with the GPU account and prefix set:
sbatch arrhenius-gpu-build.sbatch
```

Each job requests 16 CPU cores, 48 GB and up to 20 minutes. The GPU job explicitly
requests one GPU and runs compilation in a short node-local temporary directory
to avoid NVHPC device-symbol collisions from long paths. Build diagnostics remain
in the Slurm output and the installed EasyBuild metadata on shared storage; the
node-local build tree is temporary. This first-install time limit assumes the
site dependencies are already present.

## Load the installed module

In a fresh shell, replace the prefix below with the value set in the CPU job:

```bash
export QE_EB_PREFIX=/YOUR_PROJECT/EasyBuild/qe76-mr3004-cpu
module load buildtool-easybuild/5.2.1-hpca3ef7d197 gmpflf/2026.03
module use "$QE_EB_PREFIX/modules/all/MPI/GCC/14.3.0/MPICH/4.3.2"
module load QuantumESPRESSO/7.6-MR3004
command -v pw.x
command -v hp.x
```

For GPU, use a fresh shell and the GPU prefix:

```bash
export QE_EB_PREFIX=/YOUR_PROJECT/EasyBuild/qe76-mr3004-gpu
module load GPU/buildtool-easybuild/5.2.1-hpca3ef7d197 nvmpichcnvpl/25.9
module use "$QE_EB_PREFIX/modules/all/MPI/nvidia-compilers/25.9-CUDA-12.9.1/MPICH/4.3.2"
module load QuantumESPRESSO/7.6-MR3004
command -v pw.x
command -v hp.x
```

These are the tested hierarchical module paths. Use them in the calculation's
batch script too. The source version remains 7.6; record the `-MR3004` module
suffix and patch checksum with results.
