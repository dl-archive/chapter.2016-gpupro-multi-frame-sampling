#!/usr/bin/env bash
# Reproducible build of the GPU Pro 7 chapter sources as submitted (2015-09-01).
# Requires podman (or docker: export ENGINE=docker).
#   ./build.sh          → build/akpbook-Engel.pdf
# The original was compiled with MiKTeX 2.9 (pdfTeX 1.40.14); built here with TeX Live 2015.
# Limberger.tex reads \bibliography{limberger} (case-insensitive on Windows): the build works on a copy of src/
# with a lowercase alias limberger.bib.
# akpbook.sty, akpbib.bst and float.sty are the A K Peters chapter template files (GPU Pro 7).
set -euo pipefail
cd "$(dirname "$0")"
ENGINE=${ENGINE:-podman}
IMAGE=${IMAGE:-docker.io/texlive/texlive:TL2015-historic}
MAIN=akpbook-Engel
mkdir -p build
"$ENGINE" run --rm -e openout_any=a -v "$PWD/src:/src:ro,Z" -v "$PWD/build:/out:Z" "$IMAGE" sh -c \
  "cp -r /src /tmp/src && cd /tmp/src && ln -s Limberger.bib limberger.bib &&
   latexmk -pdf -interaction=nonstopmode -outdir=/out $MAIN.tex"
