# SPDX-License-Identifier: MIT
"""Local EasyBuild adapter for Arrhenius's installed NVHPC/CUDA/MPICH/NVPL stack.

Composes existing EasyBuild components; does not install or change dependencies.
The installed site nvmpichcnvpl module exists, but its toolchain Python class is
absent from the published buildtool's include directories.
"""
from easybuild.toolchains.nvidia_compilers import NvidiaCompilersToolchain
from easybuild.toolchains.compiler.cuda import Cuda
from easybuild.toolchains.mpi.mpich import Mpich
from easybuild.toolchains.linalg.nvpl import NVPL

class NVmpichcNVPL(NvidiaCompilersToolchain, Cuda, Mpich, NVPL):
    NAME = 'nvmpichcnvpl'
    SUBTOOLCHAIN = NvidiaCompilersToolchain.NAME
    BLACS_LIB = ['nvpl_blacs_lp64_mpich']
