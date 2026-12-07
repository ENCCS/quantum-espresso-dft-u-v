# Quantum ESPRESSO DFT+U+V hands-on

Webinar material for 10 December 2026.

[Read the hands-on material](https://enccs.github.io/quantum-espresso-dft-u-v/).
Open `content/index.md` for the lesson sources.
The setup episode covers Arrhenius, Leonardo and LUMI. The scientific examples link to the MARVEL repository. The job examples use CPU QE for SCF and HP. Arrhenius and LUMI CPU execution is checked. The Leonardo Spack build, CoO relaxation and CoO/MnO SCF/full HP checks pass. Validation records are kept in the workspace management files. CPU setup and job commands use machine tabs; optional GPU builds are in an appendix.

## Build the material

Use Python 3.13 and install `requirements.txt` in a virtual environment. Notebook execution is disabled during documentation builds. From this directory:

```bash
make dirhtml
make singlehtml
```

In the CC3 workspace, output defaults to `scratch/Task5/quantum-espresso-dft-u-v/build/`. For a standalone copy, choose an output directory explicitly:

```bash
make dirhtml BUILDDIR=/tmp/qe-webinar-build
python3 -m http.server 8000 --bind 127.0.0.1 --directory /tmp/qe-webinar-build/dirhtml
```

The virtual environment's `sphinx-build` must be on PATH, or set `SPHINXBUILD` when invoking make. Job files in `content/examples/` are downloadable lesson material, not jobs submitted by the build.

## Attribution

Adapted from the ENCCS Sphinx lesson template at `b460ac1af94049533a41abdb03ed4c0cf0177f1e` and the companion JDFTx tutorial's theme and funding footer. Template notices are retained in LICENSE and LICENSE.code. Official logo sources and use notes remain in `content/_static/logos/SOURCES.md`.

The LUMI-derived EasyConfigs have their own GPLv3 licence in `content/examples/easybuild/LICENSE.LUMI`; the template MIT notice does not replace it.

The downloadable MR3004 source patch retains QE's GPL licence in `content/examples/easybuild/LICENSE.QE`. Recipe bundles include their own licence and provenance notes.

The example pages give the task, upstream reference, job commands and output locations. Scientific explanations remain in the upstream handout. Do not add discussion questions, performance comparisons or custom example-file downloads.

## GitHub Pages

The Pages workflow builds directory and single-page HTML with Python 3.13.
Pushes to `main` deploy the directory site, with the single-page version under
`singlehtml/`. Pull requests build the lessons without deployment.
