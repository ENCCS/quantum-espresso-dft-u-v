# Configuration file for the Sphinx documentation builder.
#
# This file only contains a selection of the most common options. For a full
# list see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

# -- Path setup --------------------------------------------------------------

# If extensions (or modules to document with autodoc) are in another directory,
# add these directories to sys.path here. If the directory is relative to the
# documentation root, use os.path.abspath to make it absolute, like shown here.
#

# -- Project information -----------------------------------------------------

project = "Quantum ESPRESSO: DFT+U+V hands-on"
author = "ENCCS and contributors"
copyright = (
    f"2026, ENCCS, {author} | "
    "EuroCC 3 has received funding from the European High-Performance Computing Joint Undertaking"
    " (JU) under Grant Agreement No. 101306701. The JU receives support from the European Union's"
    " Digital Europe Programme and Germany, Albania, Austria, Belgium, Bosnia and Herzegovina, "
    "Bulgaria, Croatia, Cyprus, Czechia, Denmark, Estonia, Finland, France, Greece, Hungary, "
    "Iceland, Ireland, Italy, Latvia, Lithuania, Luxembourg, Malta, Montenegro, the Netherlands, "
    "North Macedonia, Norway, Poland, Portugal, Romania, Serbia, Slovakia, Slovenia, Spain, "
    "Sweden, Türkiye, and Kosovo. Funded by the European Union. Views and opinions expressed are "
    "however those of the author(s) only and do not necessarily reflect those of the European "
    "Union or EuroHPC Joint Undertaking. Neither the European Union nor the EuroHPC Joint "
    "Undertaking can be held responsible for them. ENCCS has also received national funding "
    "through Vinnova and the Swedish Research Council (VR). HPC in Europe is the umbrella brand "
    "uniting Europe's high-performance computing initiatives across 36+ countries. The project is"
    " supported by the European High-Performance Computing Joint Undertaking and its members."
)

from pathlib import Path
HERE = Path(__file__).parent
extensions = ["sphinxcontrib.jquery", "sphinx_lesson", "sphinx_evita.css", "myst_nb", "sphinx_design"]
nb_execution_mode = "off"
myst_enable_extensions = ["colon_fence", "attrs_inline"]
exclude_patterns = ["_build", ".DS_Store", "**/README.md"]
templates_path = ["_templates"]
html_theme = "furo"
html_title = project
html_use_index = False
html_static_path = ["_static"]
html_css_files = ["overrides.css"]
html_favicon = str((HERE / "_static/favicon.ico").resolve())
html_theme_options = {"light_logo": "ENCCS_logo_light.png", "dark_logo": "ENCCS_logo_dark.png"}
evita_eu_funding_badge = "co-funded"
def configure_single_html(app):
    # Sphinx singlehtml does not produce a separate search page.
    if app.builder.name == "singlehtml":
        app.builder.search = False
        app.config.html_sidebars = {"**": [
            "sidebar/brand.html", "sidebar/scroll-start.html",
            "sidebar/navigation.html", "sidebar/ethical-ads.html",
            "sidebar/scroll-end.html", "sidebar/variant-selector.html",
        ]}


def setup(app):
    from sphinx_evita import init_static_path
    app.connect("builder-inited", init_static_path)
    app.connect("builder-inited", configure_single_html)
