# Tufte HTML template (vendored)

Used by `make html`, `make site` and the HTML proof in `make sample`.

## Source

- Layout/CSS idea: [tufte-pandoc-css](https://github.com/jez/tufte-pandoc-css) by Jake Zimmerman (MIT). Files `pandoc.css` and the `template.html` structure are based on it.
- Base style: [Tufte CSS](https://github.com/edwardtufte/tufte-css) by Dave Liepmann / Edward Tufte project (MIT). `tufte-base.css` is vendored from the upstream `tufte.css`; the original et-book `@font-face` blocks were removed because this project supplies its own fonts.
- Pinned upstream references: tufte-pandoc-css `master` fetched 2026-12-07; tufte-css `gh-pages` fetched 2026-12-07.

## Local changes

- `template.html`: kept the tufte-pandoc-css structure, switched the TOC body to pandoc 3's `$table-of-contents$` variable (pandoc 3 makes `$toc$` a boolean), added `role="doc-toc"`.
- `overrides.css`: loads project fonts from local `fonts/`, sets Hungarian body typography, styles the TOC/callouts/figures/footnotes for a single-page book, and adds the "Ábra N." figure counter label.
- Fonts (vendored in `fonts/`, embedded by `pandoc --embed-resources`):
  - **ETbb** (serif, body) — `ETbb-Regular/Italic/Bold/BoldItalic.otf`, copied from TeX Live 2023 (`/usr/local/texlive/2023/texmf-dist/fonts/opentype/public/etbb/`). Source: https://ctan.org/pkg/etbb (MIT / LPPL 1.3; font files under MIT per package README). Supports Hungarian accented characters.
  - **Rubik** (sans, headings/TOC/UI labels) — `Rubik-wght.ttf`, `Rubik-Italic-wght.ttf` from Google Fonts / github.com/googlefonts/rubik (SIL OFL 1.1).
  - **OpenMono** (monospace, code) — `OpenMono-Regular/Italic/Bold/BoldItalic.ttf` from https://github.com/anomalyco/openmono release v1.001 (SIL OFL 1.1).

## Notes

- The single-file `make html` output is large (~7–8 MB) because ETbb, Rubik and OpenMono are embedded as data URIs for offline/self-contained use. The content itself is small; the fonts dominate.
- The PDF build uses the system/TeX ETbb font name (`-V mainfont="ETbb"`) and does not depend on the vendored webfont files.
