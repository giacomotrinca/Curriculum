#!/usr/bin/env bash
# Build both CV variants from src/ and copy the PDFs into dist/.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="$ROOT/build"
fail=0

mkdir -p "$BUILD" "$ROOT/dist"
cd "$ROOT/src"

for driver in academic industry; do
    [ "$driver" = academic ] && want=2 || want=1

    if ! latexmk -pdf -interaction=nonstopmode -halt-on-error \
                 -outdir="$BUILD" "$driver.tex" >/dev/null; then
        echo "ERROR: $driver failed to compile" >&2
        fail=1
        continue
    fi

    pages=$(pdfinfo "$BUILD/$driver.pdf" | awk '/^Pages/{print $2}')
    if [ "$pages" -ne "$want" ]; then
        echo "ERROR: $driver is $pages pages, expected $want" >&2
        fail=1
    fi

    cp "$BUILD/$driver.pdf" "$ROOT/dist/cv-$driver.pdf"
    printf 'built dist/cv-%s.pdf (%s pages)\n' "$driver" "$pages"
done

exit "$fail"
