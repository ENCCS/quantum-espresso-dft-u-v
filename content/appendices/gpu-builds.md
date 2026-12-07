# Appendix: GPU builds

Use this appendix to prepare a GPU installation. The exercise jobs use CPU QE.
For the CPU setup, see [episode 1](../short-tutorials/s01e01.md).

:::::{tab-set}
:sync-group: machine

::::{tab-item} Arrhenius
:sync: arrhenius

## Load the installed GPU module

Start a fresh login shell and load the GPU modules:

```bash
module load GPU/buildtool-easybuild/5.2.1-hpca3ef7d197
module load nvmpichcnvpl/25.9
module load QuantumESPRESSO/7.6
command -v pw.x
command -v hp.x
```

Use the same modules in your batch script.
[NAISS QE guide](https://user.naiss.se/applications/quantum-espresso/arrhenius/)

## Build QE 7.6 + MR3004

For CoO relaxation, use QE 7.6 + [MR3004](https://gitlab.com/QEF/q-e/-/merge_requests/3004).
Download the {download}`Arrhenius recipe bundle <../examples/easybuild/qe76-arrhenius-mr3004-recipes.tar.gz>`
and unpack it on shared project storage:

```bash
tar -xzf qe76-arrhenius-mr3004-recipes.tar.gz
cd qe76-arrhenius-mr3004-recipes
```

The bundle includes:

- CPU and NVIDIA GPU EasyConfigs.
- The MR3004 patch and licences.
- A GPU toolchain adapter in `toolchains/`.
- Separate CPU and GPU build jobs.
- A README with build and module-loading instructions.

From the extracted directory, fetch sources on the login node:

```bash
module purge
module load GPU/buildtool-easybuild/5.2.1-hpca3ef7d197
qe_toolchains="/software/sse2/generic/manual/easybuild/5.2.1-hpca3ef7d197/toolchains/*.py,/software/sse2/generic/manual/easybuild/5.2.1-hpca3ef7d197/toolchains/*/*.py,$PWD/toolchains/*.py"
eb ./QuantumESPRESSO-7.6-nvmpichcnvpl-25.9-MR3004.eb \
    --include-toolchains="$qe_toolchains" \
    --sourcepath="$PWD/sources:/software/sse2/generic/easybuild/sources" --fetch
```

Use `--dry-run` instead of `--fetch` to check dependencies.
Keep all toolchain include paths. They supply the site toolchains and bundled adapter.
After the downloads finish, set `--account` and `QE_EB_PREFIX` in
`arrhenius-gpu-build.sbatch`. Then submit from the recipe directory:

```bash
sbatch arrhenius-gpu-build.sbatch
```

The build job requests one GPU. After it succeeds, start a fresh shell.
Use the GPU installation prefix from the job:

```bash
export QE_EB_PREFIX=/YOUR_PROJECT/EasyBuild/qe76-mr3004-gpu
module load GPU/buildtool-easybuild/5.2.1-hpca3ef7d197 nvmpichcnvpl/25.9
module use "$QE_EB_PREFIX/modules/all/MPI/nvidia-compilers/25.9-CUDA-12.9.1/MPICH/4.3.2"
module load QuantumESPRESSO/7.6-MR3004
command -v pw.x
command -v hp.x
```

See the {download}`bundle README <../examples/easybuild/arrhenius/README.md>` for build details.

The patched CPU and GPU builds passed the initial CoO and MnO calculations
on 13 November 2026.

::::

::::{tab-item} LUMI-G
:sync: lumi

## Build the AMD OpenMP port

Download the {download}`LUMI recipe bundle <../examples/easybuild/qe76-lumi-recipes.tar.gz>`
and unpack it in your working directory:

```bash
tar -xzf qe76-lumi-recipes.tar.gz
cd qe76-lumi-recipes
export EBU_USER_PREFIX=/project/project_XXX/EasyBuild
```

Use the same installation prefix when fetching, building and loading the module.
The bundle includes:

- {download}`AMD EasyConfig <../examples/easybuild/QuantumESPRESSO-7.6omp-cpeCray-25.09-rocm-MR3004.eb>` and the CPU EasyConfig.
- The [MR3004](https://gitlab.com/QEF/q-e/-/merge_requests/3004) patch.
- {download}`Adaptation notes <../examples/easybuild/README.md>` and licences.

The AMD build completed on 7 December 2026. CoO relaxation and CoO/MnO SCF checks passed.

| Component | AMD port (`pw.x`) |
| --- | --- |
| QE source | Tag `qe-7.6omp` + MR3004 |
| LUMI software stack | 25.09, `partition/G` |
| EasyBuild | 5.2.0 |
| Fortran compiler | Cray 20.0.0 |
| Cray MPICH | 9.0.1 |
| Cray LibSci | 25.09.0 |
| ROCm / target | 6.4.4 / `gfx90a` |

The AMD recipe uses QEF's `qe-7.6omp` tag at commit
`1999eb555853c39f9a38090e4ea2142ecd8d2849`. This port reports `8.0dev`
internally. It is separate from the CPU 7.6 release.
Record the tag and commit with your results.
[LUMI AMD recipe](https://lumi-supercomputer.github.io/LUMI-EasyBuild-docs/q/QuantumESPRESSO/QuantumESPRESSO-7.5-cpeCray-25.09-rocm/),
[pinned OpenMP source](https://gitlab.com/QEF/q-e-omp-repository/-/tree/1999eb555853c39f9a38090e4ea2142ecd8d2849)

This port uses OpenMP target offload and ROCm for MI250X (`gfx90a`).
The recipe retains LUMI's compiler workaround and selects `--with-gpu=openmp`.
MR3004 fixes `read_ns`; it does not add GPU support to `hp.x`.

On the login node, check dependencies and fetch sources from the recipe directory:

```bash
module --force purge
module load LUMI/25.09 partition/G EasyBuild-user
eb ./QuantumESPRESSO-7.6omp-cpeCray-25.09-rocm-MR3004.eb -Dr
eb ./QuantumESPRESSO-7.6omp-cpeCray-25.09-rocm-MR3004.eb -r --fetch
```

`-Dr` shows the dependency plan. `-r --fetch` downloads QE and dependency sources.
Wait for the downloads to finish. Save
{download}`lumi-amd-build.sbatch <../examples/lumi-amd-build.sbatch>` in the recipe
directory. Set its account to a CPU allocation and set its installation prefix:

```{literalinclude} ../examples/lumi-amd-build.sbatch
:language: bash
```

```bash
sbatch lumi-amd-build.sbatch
```

`partition/G` selects the GPU software stack. The build job runs on the CPU
`debug` partition. Request a GPU allocation to run the installed program.

After installation, start a fresh shell and load:

```bash
export EBU_USER_PREFIX=/project/project_XXX/EasyBuild
module load LUMI/25.09 partition/G EasyBuild-user
module load QuantumESPRESSO/7.6omp-cpeCray-25.09-rocm-MR3004
module load lumi-CrayPath
command -v pw.x
```

Load `lumi-CrayPath` last. Load it again after a module change.

:::{important}
Use the CPU build for `hp.x`. This GPU port did not pass the Hubbard-response checks.
:::

::::

::::{tab-item} Leonardo Booster — draft
:sync: leonardo

The Booster GPU instructions are not yet checked. CINECA documents NVHPC
with OpenMPI/HPCX. Use the [CINECA QE guide](https://docs.hpc.cineca.it/hpc/software/qe.html)
to select the full QE module name and its required modules.

::::

:::::
