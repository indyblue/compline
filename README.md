# Compline

Generate the Latin Sunday Compline chant book as an 11 × 17 inch PDF.

## Build

With Docker (or its Podman compatibility command) installed and running:

```sh
./start.sh
```

The first run builds the `compline-tex` image and downloads the TeX dependencies.
The PDF is written to `dom_compl.pdf` in this directory. The launcher can be
called from any working directory.
Generated files belong to the user running the launcher, including with
rootless Podman.
The launcher runs LaTeX twice to resolve chant measurements and references.

The image uses Debian Trixie, upstream TeX Live 2026, and Gregorio 6.2.0.
Gregorio's compiler, macros, and fonts are installed from the same release;
the release archive is checked against its SHA-256 checksum. TeX Live packages
come from the current upstream repository, so their revisions can change
between image rebuilds. The build checks the TeX Live year to avoid silently
switching to a later annual release.

The source is `dom_compl.tex`; shared formatting and chant macros live in
`config/`. Keep the two bundled `.ttf` files alongside the source. Gregorio
generates intermediate chant files in `gtemp/`.

After changing the Dockerfile, rebuild the image with:

```sh
docker build -t compline-tex .
```
