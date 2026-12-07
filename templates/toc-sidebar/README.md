# pandoc-toc-sidebar template (vendored)

Used by `make html`, `make site` and the HTML proof in `make sample`.

Source: https://github.com/Mushiyo/pandoc-toc-sidebar (as listed on https://pandoc-templates.org/template/pandoc-toc-sidebar/).

Vendored upstream files (kept as-is, except the required pandoc 3 TOC variable):
- `template.html` — from upstream `toc-sidebarL.html`; only `$toc$` replaced with `$table-of-contents$` for pandoc 3 compatibility.
- `nav` — top navbar include (used with pandoc `-B nav`), adapted for this project.
- `css/bootstrap.min.css`, `css/dashboard.css`, `css/ie10-viewport-bug-workaround.css`, `css/custom.css` (`custom.css` is a small local readability override: max reading width).
- `js/jquery.min.js`, `js/bootstrap.min.js`, `js/ie10-viewport-bug-workaround.js`

No Tufte styling, no custom fonts. The build uses `pandoc --embed-resources` so the HTML opens offline.
