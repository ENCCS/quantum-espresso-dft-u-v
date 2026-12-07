# Quantum ESPRESSO: DFT+U+V hands-on

**Webinar: 10 December 2026**

Use Quantum ESPRESSO (QE) on Arrhenius, Leonardo or LUMI.
The examples calculate Hubbard U and V parameters with `pw.x` and `hp.x`.

The examples come from
[marvel-nccr/ictp-marvel-college-2026](https://github.com/marvel-nccr/ictp-marvel-college-2026/tree/7915f812e2d9e5774a3a9f9eb2ff87194b09c3e0/day-05-advanced-functionals/Hubbard).
Use the upstream files and `Day5_Hubbard_handson.pdf` by Iurii Timrov and Matteo Cococcioni.

## Before you start

:::{prereq}
- Basic familiarity with DFT, pseudopotentials and self-consistent calculations.
- A working shell, SSH access and familiarity with modules and Slurm.
- An account and allocation on the system you will use; the setup paths are alternatives.
:::

## Hands-on material

Select the QE environment for your system in episode 1.
Then use the job instructions for the examples.

```{toctree}
:caption: Hands-on episodes
:maxdepth: 2
:titlesonly:

short-tutorials/s01e01
short-tutorials/s01e02
short-tutorials/s01e03
```

```{toctree}
:caption: Appendices
:maxdepth: 1
:titlesonly:

appendices/gpu-builds
```

## Credits and licenses

This material uses the ENCCS lesson template at commit
`b460ac1af94049533a41abdb03ed4c0cf0177f1e` and the companion HPC tutorial style.
Template notices: {download}`CC BY-SA 4.0 <../LICENSE>` and
{download}`MIT code license <../LICENSE.code>`.

The adapted LUMI EasyBuild recipes retain their upstream GPLv3 licence; see
{download}`EasyConfig licence <examples/easybuild/LICENSE.LUMI>`.
