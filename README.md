# Normaklub

A Hungarian handbook about internet safety, written for children, parents and teachers.
The manuscript is markdown, and every output format is generated from it: website, PDF
book, e-book, Word.

**Language split.** Everything in this repository is English except the manuscript:
`chapters/`, the figure labels and the book metadata values are Hungarian. Harness —
Makefile, scripts, filters, templates, this file, spec.md — is English.

The rules of the repository live in [spec.md](spec.md). Wherever a `[TODO]` is still
open, a decision is pending.

## Quick start

```sh
make check         # tools, front matter, links, spelling
make html          # build/index.html — one file, pandoc-toc-sidebar, opens offline
make site          # build/web/ — one page per chapter, same template
make pdf           # build/normaklub.pdf (needs lualatex)
make epub          # build/normaklub.epub
make sample        # proof build of chapter 1
make all           # everything
```

Requires [pandoc](https://pandoc.org) and `rsvg-convert` (librsvg) for the figures. The
PDF needs TeX Live (`lualatex`, `babel magyar`, TeX Gyre fonts, `extsizes`); the spell
check needs `hunspell` with a `hu_HU` dictionary.

## A new chapter

```sh
bash scripts/new-chapter.sh 4 "Jelszavak, amelyek nem felejtődnek el" "serdulo-15-18,szulo" II
```

The script fills `templates/chapter.md` and writes the skeleton into `chapters/`. The
skeleton itself is Hungarian, because it is manuscript text.

## Skills

Three skills in `.opencode/skills/` support the work:

- `hungarian-house-style` — house style, terminology, register, kid-safe framing.
- `hungarian-humanizer` — removes the tells of AI-written Hungarian.
  [Source](https://github.com/bencium/bencium-marketplace), MIT.
- `pandoc` — conversion recipes, PDF engines, EPUB.
  [Source](https://github.com/eins78/agent-skills), MIT.

The HTML uses the [pandoc-toc-sidebar](https://github.com/Mushiyo/pandoc-toc-sidebar)
template, vendored under `templates/toc-sidebar/` (see `templates/toc-sidebar/README.md`).

## GitHub Pages

The published site is the generated, self-contained HTML (`build/index.html` copied to
`docs/index.html` by `scripts/build-html.sh`). It needs no network access, no Jekyll and
no build step to view.

- **Branch deploy (primary):** in the repo settings choose *Settings → Pages →
  Source: Deploy from a branch*, branch `main`, folder `/docs`. After each manuscript
  change run `./scripts/build-html.sh` and commit the regenerated `docs/index.html`.
- **Automatic build (optional):** `.github/workflows/pages.yml` installs pandoc 3.8.3,
  rebuilds the HTML on every push to `main` and deploys `docs/`. For this path choose
  *Source: GitHub Actions* instead; it also requires enabling the `pages` and
  `id-token` permissions, already set in the workflow.

## Direction

The target is a book a teenager can read alone and a parent puts on the shelf. No
scare tactics, concrete steps, Hungarian reality.
