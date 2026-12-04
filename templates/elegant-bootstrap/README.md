# Elegant bootstrap HTML template

Every HTML output uses this template: `make html`, `make site` and `make sample`.
The build flag is `--template=templates/elegant-bootstrap/template.html`.

## Provenance

| File | Upstream | Licence |
|---|---|---|
| `template.html` | [ryangrose/easy-pandoc-templates](https://github.com/ryangrose/easy-pandoc-templates), `html/elegant_bootstrap_menu.html`, pin `948e28e5` | **GPL-3.0** |
| `css/elegant_bootstrap.css` | same repository, pin `948e28e5` | **GPL-3.0** |
| `adaptive/` (template.css, script.js, jquery.sticky-kit.js, menu/) | [diversen/pandoc-bootstrap-adaptive-template](https://github.com/diversen/pandoc-bootstrap-adaptive-template), pin `959c3622` | Apache-2.0 |
| `js/jquery-2.2.1.min.js` | code.jquery.com | MIT |
| `overrides.css` | local | follows the book licence |

Both upstream licence texts are kept in this directory.

## Changes against the upstream template

1. The CDN references now load **local** versioned files (`adaptive/`, `css/`, `js/`), so the
   build works without internet and `--embed-resources` can inline everything into the
   single-file output.
2. The video.js and MathJax includes are removed. There is no video or formula in this
   book; the `$math$` block remains, so `--mathjax` still works.
3. `$toc$` was replaced by `$table-of-contents$` for the menu body. In pandoc 3 `$toc` is
   only a boolean, and the upstream template printed the word `true` instead of a
   table of contents.

## Licence warning

The template is GPL-3.0 without an additional exception. A template is only a
formatter, and by pandoc practice the generated document is not a derivative work, but
this is not a settled position everywhere, and the book licence is still undecided
(spec.md sections 15 and 17). Until that is resolved:

- the HTML output is for **reading and review**,
- the release path stays PDF and EPUB, which use pandoc's own templates,
- if the website becomes the primary deliverable, switch to an Apache/MIT HTML template
  or obtain permission. The other build targets are unaffected.

## Updating

```sh
git clone --depth 1 https://github.com/ryangrose/easy-pandoc-templates /tmp/ept
git clone --depth 1 https://github.com/diversen/pandoc-bootstrap-adaptive-template /tmp/pbat
cp /tmp/ept/css/elegant_bootstrap.css css/
rm -rf adaptive && mkdir adaptive
cp /tmp/pbat/template.css /tmp/pbat/script.js /tmp/pbat/jquery.sticky-kit.js adaptive/
cp -R /tmp/pbat/menu adaptive/
```

The three local changes above have to be re-applied to `template.html` by hand. Record
the update in spec.md section 21.
