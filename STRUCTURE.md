# Repository layout

One set of facts, two documents. `README.md` is the readable version; the two PDFs are
the versions you send.

```
src/
  data.tex              name, contact, links (single source)
  preamble.tex          layout, palette, macros
  academic.tex          driver: universities and research institutes, 2 pages
  industry.tex          driver: companies, 1 page, ATS-safe
  sections/
    header.tex          name block (portrait only in the academic build)
    profile.tex         two versions of the summary
    research.tex        PhD project and the two theses
    education.tex       degrees, compact one-line rows in the industry build
    experience.tex      doctoral post (industry only), CNR fellowship, lab traineeship
    skills.tex          programming, methods, tools, languages
    interests.tex       research interests, or one line in the industry build
    publications.tex    commented template, not built until a preprint exists
assets/
  photo.jpg             portrait, used in both builds and the README
  readme/hero.svg       README hero, deterministic SVG
dist/
  cv-academic.pdf       built, committed, linked from the README
  cv-industry.pdf       built, committed, linked from the README
scripts/build.sh        builds both PDFs through latexmk
```

## Build

```sh
./scripts/build.sh      # or: make
```

`latexmk` writes intermediates to `build/` (ignored by git) and the PDFs to `dist/`.

## Editing rules

- Change facts only in `src/data.tex`, or in the section file that owns them.
- Never duplicate a sentence between the two builds. Use the `\ifacademic` switch.
- Keep `README.md` in sync with `src/sections/`. It is the same resume, not a summary.
- The industry build stays on one page. If it grows, cut, do not shrink the type below
  10pt.

## Licence

The text and the build system belong to Giacomo Trinca Cintioli. The original 2016
Wenneker/LaTeXTemplates layout (CC BY-NC-SA 3.0) is not used any more; the preamble here
is a rewrite.
