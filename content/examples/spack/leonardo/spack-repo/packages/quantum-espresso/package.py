# SPDX-License-Identifier: MIT
"""QE 7.6 + MR3004, using the Spack 0.22 builtin package and site dependencies."""
from spack.package import *
from spack.pkg.builtin.quantum_espresso import QuantumEspresso as BaseQE
from spack.pkg.builtin.quantum_espresso import CMakeBuilder as BaseCMakeBuilder


class QuantumEspresso(BaseQE):
    version("7.6", sha256="945c8f16ab330c8f0b30f4de1a9a088b85038476fcd819394e641f4d2d8b7d51")
    patch("QuantumESPRESSO-7.6-MR3004.patch", when="@7.6")


class CMakeBuilder(BaseCMakeBuilder):
    build_targets = ["qe_pw_exe", "qe_hp_exe", "qe_pp_bands_exe",
                     "qe_pp_projwfc_exe", "qe_pp_plotband_exe", "qe_pp_dos_exe"]

    def cmake_args(self):
        return super().cmake_args() + [
            self.define("QE_ENABLE_FOX", False),
            self.define("QE_ENABLE_PLUGINS", ""),
            self.define("QE_ENABLE_TEST", False),
            self.define("BUILD_SHARED_LIBS", False),
        ]

    def install(self, pkg, spec, prefix):
        # Install only the six requested executables, without triggering all QE targets.
        mkdirp(prefix.bin)
        for name in ("pw.x", "hp.x", "bands.x", "projwfc.x", "plotband.x", "dos.x"):
            install(join_path(self.build_directory, "bin", name), prefix.bin)
