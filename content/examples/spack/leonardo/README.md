# Leonardo: QE 7.6 + MR3004 CPU recipe

This local Spack repository extends the builtin Quantum ESPRESSO package in
Leonardo's Spack 0.22.2 stack (`spack/0.22-06`). It does not edit the site repository.
Source fetching, patch application and CMake configuration passed on 7 December 2026.
The CPU build, CoO relaxation and starting CoO/MnO SCF/full HP calculations passed.
The on-site U values were 6.7553 eV for CoO and 4.5185 eV for MnO. These checks
do not validate every inter-site V value or the remaining handout workflows.

## Contents

- `spack-repo/`: local `webinar` namespace, package and MR3004 patch.
- `prepare.sh`: create a local configuration/environment, fetch and configure.
- `leonardo-cpu-build.sbatch`: build in the serial partition with four CPUs.
- `LICENSE.code`: MIT licence for the local package and scripts.
- `LICENSE.QE`: GPL licence for the upstream QE patch.

## Source and dependencies

The package imports Spack's builtin QE package and CMake builder, adds the 7.6
release archive (SHA256 `945c8f16ab330c8f0b30f4de1a9a088b85038476fcd819394e641f4d2d8b7d51`)
and applies [MR3004](https://gitlab.com/QEF/q-e/-/merge_requests/3004), commit
`4bbc0c43470bd0e60d32a9d149423c1e56efd8bb` by Spencer Mattes. Patch SHA256:
`94402a84bf2b86aad4819d51fb71cb16a95af4393bd20e269063298a6d4b5ca6`.
The inherited Spack package retains its own Apache-2.0 OR MIT licensing.

The specification selects oneAPI 2024.1, installed Intel MPI 2021.12.1 and MKL
2024.0, and CMake 3.27.9. The MPI/MKL hashes identify the observed site builds;
use `spack find -lv intel-oneapi-mpi` and `spack find -lv intel-oneapi-mkl` to
check them if the site stack changes. The dependency graph also reuses an existing OpenBLAS 0.3.25 build.
All dependencies must already be installed.
`--only package` prevents the job from rebuilding dependencies.

This recipe installs only `pw.x`, `hp.x`, `bands.x`, `projwfc.x`, `plotband.x`
and `dos.x`. It disables OpenMP, ScaLAPACK, ELPA, libxc, FoX, HDF5 and optional
plugins. Use MPI ranks with one thread for the supplied exercises. It is not
a replacement for a full site QE installation.

## Prepare on the login node

Keep the bundle on shared storage. From its extracted directory:

```bash
bash prepare.sh
```

This creates `config/`, `env/` and `stage/`. Keep these directories until the build
finishes. Named dependency hashes avoid a specification-formatting error in
this Spack version. `concretize -q` saves the environment without printing the spec.
The script configures QE but does not compile it. It applies an eight-minute
CPU-time limit to preparation processes.

Review the dependency plan before submission:

```bash
module load spack/0.22-06
spack -C "$PWD/config" -e "$PWD/env" spec -Il
```

Only QE should be marked as not installed. If another package needs building,
resolve its specification before requesting a build allocation.

## Build and load

```bash
sbatch leonardo-cpu-build.sbatch
```

The job requests four CPUs, 16 GB and 90 minutes in `lrd_all_serial`, QoS `normal`.
It does not specify a project account. Queue acceptance was checked for this user;
other users must check their own access. The partition is budget-free according
to the [Leonardo guide](https://docs.hpc.cineca.it/hpc/leonardo.html#job-managing-and-slurm-partitions).
No GPU compilation or GPU testing is included.

After a successful build, start a fresh shell in this recipe directory:

```bash
module load spack/0.22-06 intel-oneapi-mpi/2021.12.1
qe_prefix=$(spack -C "$PWD/config" -e "$PWD/env" location -i quantum-espresso)
export PATH="$qe_prefix/bin:$PATH"
command -v pw.x
command -v hp.x
```

Loading the full dependency environment with `spack load` fails on this stack:
an OpenBLAS dependency exports an invalid `{name}_INC` variable. The commands
above use the matching MPI module and add only QE to PATH. Runtime library
resolution was checked with `ldd`.

The site Spack module selects the user's installation tree under `$PUBLIC`.
Record the environment directory for use in calculation jobs. Keep the environment
and package repository available when loading it.
