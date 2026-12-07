# TOC-sidebar HTML template (vendored)

Used by `make html`, `make site` and the HTML proof in `make sample`.

## Source

- Base template/layout: [pandoc-toc-sidebar](https://github.com/Mushiyo/pandoc-toc-sidebar) by Mushiyo (Bootstrap dashboard layout with a TOC sidebar). Files `bootstrap.min.css`, `dashboard.css`, `ie10-viewport-bug-workaround.css`, and the `template.html` structure are based on that project.
- Pinned upstream reference: pandoc-toc-sidebar `master` fetched 2026-12-07.

## Local changes

- `template.html`: kept the left-sidebar TOC layout; replaced the upstream `$toc$` body with pandoc 3's `$table-of-contents$`; removed external JS/CDN dependencies (jQuery/bootstrap JS/IE hacks not needed); added an inline, dependency-free TOC search/filter field (accent-insensitive) and kept the anchor-scroll offset.
- `overrides.css`: sets ETbb/Rubik/OpenMono fonts (Hungarian accents), readable text measure, and renders markdown blockquotes (`>`) as right-side notes in the desktop gutter (no overlap with main text); on small screens notes become inline callouts.
- Fonts: reused from `templates/tufte/fonts/` (symlinked as `fonts/`) and embedded by `pandoc --embed-resources` — ETbb (serif, MIT/LPPL per CTAN package), Rubik (sans, SIL OFL 1.1), OpenMono (mono, SIL OFL 1.1).

## Notes

- The single-file `make html` output is large (~7–8 MB) because fonts are embedded as data URIs for offline/self-contained use.
- No external CDN/JS is required; the only script is a small inline TOC filter.
