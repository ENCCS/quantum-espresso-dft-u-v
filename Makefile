SPHINXBUILD ?= sphinx-build
WORKSPACE ?= $(abspath ../../../../..)
BUILDDIR ?= $(WORKSPACE)/scratch/Task5/quantum-espresso-dft-u-v/build
.PHONY: dirhtml singlehtml

dirhtml:
	$(SPHINXBUILD) -b dirhtml -W --keep-going -d "$(BUILDDIR)/doctrees-dirhtml" content "$(BUILDDIR)/dirhtml"
singlehtml:
	$(SPHINXBUILD) -b singlehtml -W --keep-going -d "$(BUILDDIR)/doctrees-singlehtml" content "$(BUILDDIR)/singlehtml"
