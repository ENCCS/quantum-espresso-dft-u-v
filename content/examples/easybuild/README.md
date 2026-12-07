# QE EasyConfigs for LUMI

Adapted from [LUMI-EasyBuild-contrib](https://github.com/Lumi-supercomputer/LUMI-EasyBuild-contrib/tree/276874f40b6793402c134c1eba2de16cd4fcf51f), revision `276874f40b6793402c134c1eba2de16cd4fcf51f`. These derived recipes retain its GPLv3 licence; see LICENSE.LUMI. The surrounding lesson template's MIT code licence does not replace it.

## MR3004 patch

Both LUMI recipes now apply `QuantumESPRESSO-7.6-MR3004.patch`, SHA256
`94402a84bf2b86aad4819d51fb71cb16a95af4393bd20e269063298a6d4b5ca6`.
The patch is the source change from QEF commit
[`4bbc0c43470bd0e60d32a9d149423c1e56efd8bb`](https://gitlab.com/QEF/q-e/-/commit/4bbc0c43470bd0e60d32a9d149423c1e56efd8bb),
by Spencer Mattes, merged through [MR3004](https://gitlab.com/QEF/q-e/-/merge_requests/3004).
It corrects the collinear/noncollinear occupation read and broadcast in
`PW/src/write_ns.f90`. The source patch is covered by QE's GPL licence
(`LICENSE.QE`), separately from the GPLv3 EasyConfigs (`LICENSE.LUMI`).

On 27 November 2026, the pinned release and AMD-port `write_ns.f90` files were
verified byte-identical and unfixed. The patch applies to each without offsets
or fuzz; the resulting file matches the corrected source from the tested
Arrhenius builds. Both patched recipes were subsequently built and tested on LUMI on 7 December 2026.

The new module suffixes `-CPU-MR3004` and `-rocm-MR3004` keep patched installs
separate from the earlier unpatched builds. The bundled patch must remain next
to the `.eb` files. Source and patch checksums are distinct; Git-generated
submodule archives retain their pinned commits and omit unstable archive checksums.

## CPU: upstream QE 7.6 + MR3004

Base: `QuantumESPRESSO-7.5-cpeGNU-25.03-CPU.eb`. Retains cpeGNU/25.03, Cray FFTW/HDF5, ELPA and libxc. Updates the release archive/checksum, d3q submodule pin and removed GPU CMake options. Sanity checks require pw.x, hp.x, bands.x and projwfc.x.

Optional GIPAW/D3q/QMCPACK plugins are disabled: the exercises do not use them, and the inherited GIPAW pin failed at the FoX interface. The recipe uses QE's default built-in XML parser because FoX crashed in HP restart reading. Explicit OpenMP ELPA library/headers avoid loading both serial and threaded LibSci. Cray wrappers provide math libraries via -lm placeholders.

The MR3004 CPU build completed the original CoO relaxation and the starting CoO/MnO SCF and full HP calculations on LUMI (7 December 2026). The on-site U values were 6.7553 eV for CoO and 4.5183 eV for MnO. These checks do not validate every inter-site V value. Floating-point exit flags remain in the logs; the calculations completed and the on-site U values match the handout references.

Git-generated source archives use gzip instead of xz to shorten first-install packaging, with the same pins, contents and retained Git metadata. The release archive retains its SHA256 check.

## AMD: separate OpenMP port + MR3004

Base: `QuantumESPRESSO-7.5-cpeCray-25.09-rocm.eb`. Retains cpeCray/25.09, ROCm 6.4.4, site dependencies, CCE workaround, GPU-aware MPI option and pw-only build. Updates to tag qe-7.6omp, peeled commit `1999eb555853c39f9a38090e4ea2142ecd8d2849`, with archive SHA256. The tag reports 8.0dev internally; it is not the unmodified main QE 7.6 release. Updates the offload selection to --with-gpu=openmp and fixes the missing space after --with-rocm. Uses canonical EasyBuild parameter names and loads lumi-CrayPath for the newer runtime environment.

The MR3004 AMD build completed the original CoO relaxation and the starting CoO/MnO SCF calculations on one MI250X GCD (7 December 2026). The final printed energies match the CPU results to the reported precision. Earlier Si profiling recorded GPU math kernels for the unpatched port; profiling was not repeated for MR3004.

Use CPU `hp.x`. A separate GPU HP build failed during the response calculation. A diagnostic patch removed the runtime errors but did not reproduce the CPU susceptibility. It is not included here.

The main-release 7.6 OpenMP/ROCm experiment is not bundled: it compiled and completed SCFs but profiling showed no Si GPU activity. Missing package offload coverage cannot be fixed by selecting a GPU CMake option alone.

The MR3004 AMD recipe also uses the canonical `toolchainopts` spelling. Keep PW-only and CPU HP; MR3004 does not resolve the separate GPU HP response failure.
