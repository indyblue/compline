# Compline

Generate the Latin Sunday Compline chant book as an 11 × 17 inch PDF.

## Build

With Docker (or its Podman compatibility command) installed and running:

```sh
./start.sh
```

For the A5 comb-bound edition:

```sh
./start.sh dom_compl_a5.tex
```

This writes `dom_compl_a5.pdf` at 148 × 210 mm, with 12 pt body text,
9.5 pt rubrics, and smaller chant notation. Duplex pages have a 17 mm inner
margin and 12 mm outer, top, and bottom margins. The extra 5 mm on the inner
edge allows for comb binding. Adjust the settings in `dom_compl_a5.tex` to
change this edition without changing the large-format defaults.

For Compline throughout the week in the same A5 format:

```sh
./start.sh compline_week_a5.tex
```

This writes `compline_week_a5.pdf`. The opening, hymns, concluding prayers,
Marian antiphons, and seasonal material appear once. The front index and each
day's psalm section refer to these common pages; the PDF references are clickable.
Sunday's psalms lead directly into the common conclusion and final Marian
antiphons. The remaining weekday psalm sections follow, with flowing headings
instead of mandatory page breaks. Space is reserved for each heading and the
start of its antiphon.
Wednesday, Friday, and Saturday also have Paschaltide psalm pointing in tone
VIII G, matching the common Easter antiphon.

The weekly and Sunday editions share the files in `tex/common/`. A5 settings
are centralized in `config/a5.tex`. Weekday psalm texts are in `data/psalms/`,
with pointed text and first-verse notation in `tex/psalms/`; the daily order is
recorded in `data/weekdays.json`. Antiphon scores are in `chants/weekdays/`.
The TeX files are the build inputs; the plain data files preserve the source
texts and do not automatically regenerate cadence pointing when edited.
See [SOURCES.md](SOURCES.md) for the weekday sources and editorial scope.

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
