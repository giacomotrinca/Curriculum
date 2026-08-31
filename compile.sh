#!/usr/bin/env bash
# Compila il CV (cv_GTC.tex) in una cartella temporanea e copia
# solo il PDF risultante nella cartella Curriculum.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$(mktemp -d /tmp/cv_compile.XXXXXX)"
TEX="cv_GTC.tex"

cleanup() {
    rm -rf "$BUILD_DIR"
}
trap cleanup EXIT

cd "$SCRIPT_DIR"

# Copia i sorgenti e la foto nella cartella di build
cp "$TEX" structure.tex photo_2_mod2.jpg "$BUILD_DIR/"

cd "$BUILD_DIR"

# Due passate per risolvere riferimenti incrociati
pdflatex -interaction=nonstopmode -shell-escape -synctex=0 "$TEX" >/dev/null 2>&1 || true
pdflatex -interaction=nonstopmode -shell-escape -synctex=0 "$TEX" >/dev/null 2>&1 || true

if [[ ! -f "${TEX%.tex}.pdf" ]]; then
    echo "ERRORE: la compilazione non ha prodotto il PDF." >&2
    exit 1
fi

# Copia solo il PDF nella cartella di origine
cp "${TEX%.tex}.pdf" "$SCRIPT_DIR/${TEX%.tex}.pdf"

NAV=$(pdfinfo "${TEX%.tex}.pdf" 2>/dev/null | awk '/^Pages/{print $2}')
echo "OK: ${TEX%.tex}.pdf aggiornato (pagina/e: ${NAV:-?}) in ${SCRIPT_DIR}"
