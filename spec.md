---
title: "Normaklub — specification"
subtitle: "A Hungarian handbook about internet safety for children, parents and teachers"
version: 0.4.0
status: draft
last-review: 2026-12-04
---

# Normaklub — specification

This document is the contract of the repository. Everything in `chapters/` starts here.
When the spec and a chapter disagree, decide here which one is right, and record the
change in [section 21](#21-change-log).

> **State of this file:** the structure, the file-name patterns and the build pipeline
> work — `make check`, `make html`, `make pdf`, `make epub` all run. Sections marked
> `[TODO]` still need an editorial decision.

**Language policy.** The harness is English: this file, `README.md`, `Makefile`,
`scripts/`, `filters/`, template comments. The manuscript is Hungarian: `chapters/`,
`templates/chapter.md`, figure labels, and the *values* in `metadata.yaml`. Front matter
keys and status values are ASCII (no accents) so scripts can read them.

---

## 1. Purpose

A freely distributable Hungarian handbook on the basics of online self-defence. Two main
audiences:

1. **Children and teenagers** (6–18), split by age band.
2. **Parents, grandparents and teachers**, who must not need a technical background.

[TODO] One sentence: what does the book promise? (For example: “Advice you can act on
tonight, with no paid tool.”)

[TODO] Why now? Which situations matter in 2026 that did not matter ten years ago?

## 2. Scope

**In scope:**

- Basics of digital self-defence: passwords, two-factor sign-in, backups, updates,
  recognising malware.
- Scams: phishing, fake shops, prize scams, in-game payments.
- Relational risks: online bullying, approaches from strangers, the spread of intimate
  images — framed for children, without scare tactics.
- Institutional and legal background in Hungary: where to report, which rights apply
  (NAIH, police, Kék Vonal, NMHH).
- Practical tools: checklists, a family media-rules template, settings walkthroughs.

**Out of scope:**

- Network and server administration, ethical hacking, penetration testing.
- Brand recommendations and product comparisons.
- Copying legal text; only interpreted extracts with sources.
- Handling individual cases. The book does not replace the police, a lawyer or a
  psychologist.

[TODO] Edge cases: private messaging, public posting, money advice, content creation.

## 3. Readers

| Group | Front matter label | Reading level | Assumed device |
|---|---|---|---|
| Young child (6–10) | `gyerek-6-10` | grades 3–4 | tablet, with a parent nearby |
| Upper primary (11–14) | `gyerek-11-14` | grades 6–8 | smartphone |
| Teenager (15–18) | `serdulo-15-18` | grades 9–12 | own phone and laptop |
| Parent, grandparent | `szulo` | general | phone, home internet |
| Teacher | `pedagogus` | — | classroom, projector |

[TODO] One typical situation per group. These become the opening stories of chapters.

## 4. Editorial principles

1. **Inform, do not frighten.** Fear closes people up; knowledge makes them act.
2. **There is no perfect protection and we do not promise one.** Always describe what
   “good enough” means, and what to do when something goes wrong anyway.
3. **Never blame the victim.**
4. **Child-safe framing.** Violent, sexual or self-harm topics stay in the adult-facing
   parts. In child-facing text the advice goes no further than “tell an adult you know”.
5. **Inclusive.** Do not assume a two-parent family, an expensive device, fast internet
   or English.
6. **Every factual claim carries a source** with a date.
7. **Currency.** Service names, interfaces and phone numbers change. A chapter with a
   `last-review` older than 12 months does not go into a release.
8. **Practical.** Every chapter ends with an action list of at most seven items.

[TODO] Tone sample: one paragraph as it should read, one as it should not.

## 5. Repository layout

```
normaklub/
├── spec.md                     ← this file (English)
├── README.md                   ← the entry page (English)
├── metadata.yaml               ← book metadata; keys English, values Hungarian
├── Makefile                    ← build targets (English)
├── .opencode/skills/           ← editorial and build skills (section 13)
│   ├── hungarian-house-style/     ← house style, terminology, kid-safe framing
│   ├── hungarian-humanizer/    ← strips AI tells from Hungarian (external, MIT)
│   └── pandoc/                 ← conversion recipes (external, MIT)
├── chapters/                   ← the manuscript: one file per chapter (Hungarian)
│   ├── 00-elozet.md, 00-hogyan-olvasd.md
│   ├── 01-…md … 16-…md
│   └── 90-…md … 92-…md         ← annexes
├── templates/                  ← epub.css, chapter.md, hunspell-user.dic
│   └── elegant-bootstrap/      ← the HTML template with its css, js and licences
├── filters/                    ← pandoc Lua filters (sections 10 and 12)
├── scripts/                    ← new-chapter.sh, check.sh
├── figures/                    ← figures, source: svg
├── sample/                     ← a style sample (chapter 5 topic), not part of the book
└── build/                      ← generated output, never version controlled
```

Rules:

- File name: `NN-topic.md`, lower case, no accents, hyphenated.
- One chapter per file. Sub-headings are `##`, the title stands at `#` level.
- Figures: `figures/04-password-diagram.svg` — the file name carries the chapter number,
  the label text inside is Hungarian.
- `build/` never enters version control.

## 6. Chapter plan

Status values, in order: `plan` → `draft` → `copy` → `review` → `done`.

### Part I — Basics

| File | Title | Audience | Length | Status |
|---|---|---|---|---|
| `01-a-csalad-digitalis-terve.md` | A család digitális terve | szulo, serdulo, pedagogus | 1900 words | copy |
| `02-internet-hogyan-mukodik.md` | Hogyan működik az internet? | gyerek-11-14, szulo | 1500 words | draft |
| `03-adatvedelem-es-jog.md` | Miről szól az adatvédelem? | serdulo, szulo, pedagogus | 1400 words | draft |

Chapter 1 is based on the EFF Surveillance Self-Defense module *“Online Privacy for
Parents and Youth”* (CC BY) and absorbed the former `02-szemelyes-adatok.md`
digital-footprint material and the whole of the former `15-szuloi-felugyelet.md`. The
Hungarian and EU legal part (the 16-year rule, DSA, KIDS Act, AI Act, NAIH, helplines)
lives in this chapter; the detailed legal explanation stays in chapter 3.

### Part II — Accounts and devices

| File | Title | Audience | Length | Status |
|---|---|---|---|---|
| `04-jelszavak.md` | Jelszavak, amelyek nem felejtődnek el | serdulo, szulo | 2000 words | plan |
| `05-ketfaktoros-bejelentkezes.md` | Kétfaktoros bejelentkezés | serdulo, szulo | 1500 words | plan |
| `06-keszuletek-alapbeallitasai.md` | Telefon, tablet, számítógép: alapbeállítások | szulo | 1800 words | plan |
| `07-frissites-kartevok.md` | Frissítés, letöltés, kártevők | gyerek-11-14, serdulo, szulo | 1600 words | plan |
| `08-biztonsagi-mentes.md` | Biztonsági mentés a családi fotóktól | szulo | 1200 words | plan |

### Part III — People online

| File | Title | Audience | Length | Status |
|---|---|---|---|---|
| `09-adathalaszat.md` | Adathalászat és csaló üzenetek | serdulo, szulo | 1800 words | plan |
| `10-jatekok-es-fizetes.md` | Játékok, loot box, hamis webshop | gyerek-11-14, szulo | 1600 words | plan |
| `11-kozonseges-media.md` | Mit osztunk meg magunkról? | gyerek-11-14, serdulo | 2000 words | plan |
| `12-idegenek-online.md` | Idegenek az interneten | serdulo, szulo, pedagogus | 2200 words | plan |
| `13-online-zaklatas.md` | Online zaklatás: mit tegyél? | gyerek-11-14, serdulo, szulo, pedagogus | 2000 words | plan |
| `14-kepernyoido-es-jollethet.md` | Képernyőidő és jóllét | serdulo, szulo | 1500 words | plan |

### Part IV — Family and school

| File | Title | Audience | Length | Status |
|---|---|---|---|---|
| `15-csaladi-mediaszabalyok.md` | Családi médiaszabályok | szulo | 1200 words | plan |
| `16-segitsegkeres.md` | Segítségkérés: hova, kinek, mit | minden | 1400 words | plan |

The former “Szülői felügyelet” chapter no longer exists: the router, device and app
levels, and the limits of supervision, are in chapter 1.

### Annexes

| File | Title |
|---|---|
| `90-fogalomtar.md` | Fogalomtár |
| `91-ellenorzo-listak.md` | Ellenőrző listák (printable) |
| `92-forrasok-es-tovabblepes.md` | Források, telefonszámok, továbblépés |

[TODO] Three to five key points per chapter that must appear at its end.

[TODO] Overlapping age bands: the same topic (say, passwords) needs a different depth at
6–10, 11–14 and 15–18. Is there a separate “quick child version”?

## 7. Markdown conventions

- Source format: pandoc markdown, not GFM.
- Each chapter: front matter (section 8), `#` title, `##` sub-heading, `###` only when
  justified.
- **No numbers in the headings.** The build numbers the book (`--number-sections`), so the
  chapter number comes from the file order. The preface, “Hogyan olvasd” and the annexes
  use `# Title {-}`, and their sub-headings stay unnumbered too
  (`filters/unnumbered-headings.lua`).
- No HTML in the text, apart from the divs allowed in section 10.
- Wrap at about 90 characters. A line break is not a sentence break.
- Lists use `-`, numbered lists use `1.`. Task lists use `- [ ]`, which prints a box to
  tick in the PDF.
- `**bold**` for actions, `*italic*` for the first mention of a term.

### Callout blocks

Callouts stay format-independent:

```markdown
> **Figyelem:** A nyilvános Wi-Fi nem biztonságos hálózat.
```

The bold word carries the type: `Figyelem:`, `Tipp:`, `Szülőknek:`, `Gyakori hiba:`,
`Mit tegyél:`. The build styles them (section 12).

The template (`templates/chapter.md`) gives the standard shape: opening situation,
explanation, action list, adult-facing part, help, sources. Middle section titles can be
adapted to the topic, but the closing three — **Mit tegyél?**, **Hova fordulhatsz?**,
**Források** — are mandatory, in that order.

[TODO] Do we want a `::: figyelem` div variant and a Lua filter for boxed callouts in the
PDF?

## 8. Front matter schema

```yaml
---
chapter-title: „Kétfaktoros bejelentkezés”
summary: "Egy mondat a tartalomjegyzékbe és a webes előnézetbe."
chapter: 5
part: II
audience: [serdulo-15-18, szulo]
status: draft             # plan | draft | copy | review | done
reading-level: 9          # school grade, for child-facing text
sources:
  - url: https://example.hu
    accessed: 2026-12-04
    claim: "Melyik állításra vonatkozik"
figures:
  - figures/05-two-factor.svg
last-review: 2026-12-04
owner: "[TODO]"
reviewer: "[TODO]"
---
```

`scripts/check.sh` reads these keys. The field is `chapter-title`, not `title`: `title`
belongs to the book in `metadata.yaml`, and a chapter that sets it overwrites the title
page of the PDF.

## 9. Language and orthography

The detailed rules are in `.opencode/skills/hungarian-house-style/SKILL.md`. The essentials:

- Hungarian (hu-HU), AKH.12. Loan words follow the house terminology table.
- Direct address (`te`) throughout, for children and adults alike.
- Quotes: „…”; dash: – ; ellipsis: … .
- Short sentences, active verbs, a clear action list. In child-facing text, 12–18 words
  per sentence.
- Every chapter passes through `hungarian-humanizer` before it reaches `review`.

[TODO] Decide: keep „online”, or use „internetes” everywhere?
[TODO] Decide: „app” or „alkalmazás”?

## 10. Figures, tables

- Source: SVG from Inkscape or any drawing tool. The markdown links the SVG:
  `![Ábra: …](figures/01-csaladi-terv.svg)`.
- Build derivatives: `make figures` renders `build/figures/*.pdf` (for LaTeX) and
  `*.png` (for EPUB, Word); `filters/figure-format.lua` swaps the extension per output
  format. LaTeX cannot read SVG, which is why this step exists.
- Every figure has an `alt` text: `![Ábra: …](figures/…svg)`.
- Child-facing figures contain nothing frightening. Instead of a real person or a live
  screenshot, use a drawn version.
- Tables are pipe tables. When wide, `-V fontsize` or `--columns` helps in the PDF; on the
  web they scroll.

[TODO] Screenshot policy: which app, which version, mock data.

## 11. Sources and fact checking

- A footnote follows each factual claim: URL and access date.
- For legislation the source is the Nemzeti Jogszabálytár, not a third party's extract.
- For statistics: publication date, and the sampling method where known.
- When a chapter adapts a foreign guide, both the source and its licence must be stated
  (see the EFF CC BY note at the end of chapter 1).
- `chapters/92-forrasok-es-tovabblepes.md` collects the whole link set.

Sources used in chapter 1, verified on 2026-12-04:

| Source | What it supports |
|---|---|
| [EFF Surveillance Self-Defense](https://ssd.eff.org/module/online-privacy-for-parents-and-youth) | chapter structure, parental-control levels, small settings |
| [NAIH — Gyermekjogok](https://www.naih.hu/gyermekjogok) | permanence of uploaded content, children's data rights |
| [GDPR Article 8, Hungarian text](https://gdpr-text.com/hu/read/article-8/) | the 16-year consent threshold |
| [European Commission: Protecting and empowering young people online](https://digital-strategy.ec.europa.eu/en/policies/protecting-young-people-online) | DSA, the 2025 Commission guidelines, KIDS Act, AI Act, AVMSD |
| [Biztonságosinternet.hu](https://www.biztonsagosinternet.hu/) | content reporting (International Children's Safety Service) |
| [Kék Vonal](https://kek-vonal.hu), [2025 report](https://kek-vonal.hu/wp-content/uploads/2026-03-2025-szakmai-beszamolo-Kek-Vonal-Gyermekkrizis-Alapitvany.pdf) | 116 111 and 116 000, the channels |
| [NMHH Internet Hotline](https://nmhh.hu/internethotline/) | the nine reporting categories |

[TODO] Fact-checking process: who reviews, how often, with which marker.

## 12. Build and publishing

The build rule: **markdown is the single source.** Anything generatable must not be
written by hand into the output.

| Target | Command | Output |
|---|---|---|
| Web (primary) | `make html` | `build/index.html` — **elegant bootstrap** template, one file, css/js/images embedded, opens offline |
| Multi-page web | `make site` | `build/web/` — one page per chapter, same template; the menu lives on the index page |
| Book PDF (A4) | `make pdf` | `build/normaklub.pdf` — lualatex, Hungarian hyphenation |
| Large print PDF | `make pdf-large` | `build/normaklub-large.pdf` — 17pt |
| E-book | `make epub` | `build/normaklub.epub` |
| Word | `make docx` | `build/normaklub.docx` — for editorial comments |
| Figure derivatives | `make figures` | `build/figures/*.pdf`, `*.png` from the SVG sources |
| Proof build | `make sample` | `build/sample.pdf`, `build/sample.html` — chapter 1 |
| Checks | `make check` | spelling, missing keys, dead links |
| Everything | `make all` | all output formats |
| Cleanup | `make clean` | removes `build/` |

Pandoc flag details: `.opencode/skills/pandoc/SKILL.md`.

Decided:

- `pandoc 3.8.3`, PDF engine `lualatex`. Hungarian hyphenation works
  (`babel magyar` + `hyph-hu`), and the “Tartalomjegyzék” heading comes from `lang: hu`.
- Fonts: TeX Gyre Pagella, shipped with TeX Live, covering ő and ű. On the web the CSS
  stack provides the fallback.
- `metadata.yaml` carries the book title and author, `toc-title` the Hungarian contents
  heading. Chapters therefore use `chapter-title` instead of `title`.
- **All HTML output uses the elegant bootstrap template**
  (`--template=templates/elegant-bootstrap/template.html`) with its vendored css and js.
  The single-file build embeds everything, so it opens without internet.
- The multi-page site uses `--split-level=1` with `--chunk-template='%i.html'`; the file
  name is the transliterated title, and accented names are allowed. In chunked output
  pandoc puts the menu on the index page only — that is a pandoc limit, not a template
  fault.
- Figures stay SVG in the source, and `filters/figure-format.lua` switches the extension.

[TODO] Cover (EPUB and the PDF title page).
[TODO] Header, footer, page numbering style.
[TODO] CI: a GitHub Action that runs `make all` and uploads the artefacts.
[TODO] Where does the website live? (own hosting or GitHub Pages.)
[TODO] Linux/CI packages: `texlive-latex-recommended`, `texlive-lang-hungarian`,
`fonts-tex-gyre`, `librsvg`, plus a Hungarian hunspell dictionary.

## 13. Skills

Installed under `.opencode/skills/`, version controlled with the repository.

| Skill | Source | Licence | Use |
|---|---|---|---|
| `hungarian-house-style` | local | — | house style, terminology, register, QA list |
| `hungarian-humanizer` | [bencium/bencium-marketplace](https://github.com/bencium/bencium-marketplace) | MIT | finds and removes AI tells in Hungarian (26 patterns) |
| `pandoc` | [eins78/agent-skills](https://github.com/eins78/agent-skills) | MIT | conversion recipes, PDF engines, EPUB, Lua filters |

Install and update:

```sh
git clone --depth 1 https://github.com/bencium/bencium-marketplace /tmp/bm
cp -R /tmp/bm/hungarian-humanizer/skills/hungarian-humanizer .opencode/skills/
git clone --depth 1 https://github.com/eins78/agent-skills /tmp/as
cp -R /tmp/as/skills/pandoc .opencode/skills/
```

[TODO] Update rhythm: twice a year, re-check the overwritten files.

[TODO] Wanted: a Hungarian orthography reference (AKH.12, MTA online dictionaries). The
available “Magyar Nyelvtan” skill contains many typos, so it was not installed;
`hungarian-house-style` covers its role.

## 14. Quality assurance

A chapter is deliverable when:

1. The front matter is complete and the status is `copy` or better.
2. Content review: one reader from the target group, one subject reviewer.
3. Language review: `hunspell`, then `hungarian-humanizer`.
4. Child-safety review against section 4: no scare tactics, no victim blaming, no promise
   of complete protection.
5. Source review: every URL alive, every claim sourced.
6. The build is green: `make check && make all`.

[TODO] Owners: is there one editor-in-chief?
[TODO] Monthly ten minutes over the error list; record the fixes here.

## 15. Release process and versioning

- Version: `major.minor.patch` (for example `0.3.1`), in the header of this file and in
  `metadata.yaml`.
- Each release carries a date, a chapter list and known gaps.
- [TODO] File-name pattern: `normaklub-0.3.1-hu.pdf`, `-hu.epub`.
- [TODO] Licence: CC BY-NC-SA for the text? Separate licences for figures?
- [TODO] Is there a printed edition? (Extent, cost, ISBN.)

## 16. Accessibility

- Every figure has an `alt` text, chapter titles reach the table of contents.
- Contrast: `templates/elegant-bootstrap/overrides.css` targets WCAG AA; the
  `pdf-large` target is the print fallback.
- EPUB text scales, because readers get an e-book, not a fixed-layout PDF.
- Colour is never the only signal: emphasis is bold as well.

[TODO] Is there an audio version for the youngest band?
[TODO] Website: keyboard navigation, skip-to-contents link.

## 17. Legal and ethical notes

- **HTML template:** we use the “elegant bootstrap” template from
  [easy-pandoc-templates](https://github.com/ryangrose/easy-pandoc-templates), **GPL-3.0**
  with no additional exception. Its css and js background is Apache-2.0, jQuery is MIT.
  A template is only a formatter and by pandoc practice the generated file is not a
  derivative work, but the question is not settled everywhere, and the book licence is
  undecided. Until then: the HTML output is for reading and review, the release path is
  PDF and EPUB. Details in `templates/elegant-bootstrap/README.md`.
- **Adapted foreign material:** chapter 1 builds on the EFF Surveillance Self-Defense
  module *“Online Privacy for Parents and Youth”*, adapted under its **CC BY** licence.
  The note sits in the chapter's `sources:` field and in its closing footnote. Any other
  adapted source must be listed here and in the chapter.
- [TODO] Copyright: quotation length, image licences, the licence of our own SVG figures.
- [TODO] Depicting children: only with parental consent, and only drawn.
- [TODO] Does the website need a privacy notice even without analytics?
- [TODO] Disclaimer: the book gives no individual legal or technical advice; this goes
  behind the title page. The 16-year rule and the DSA passages especially need a lawyer's
  read, because the rules change in 2026–2027 (KIDS Act).

## 18. Development environment

Required tools:

```sh
brew install pandoc        # mandatory
brew install librsvg       # rsvg-convert: SVG → PDF/PNG figures
brew install hunspell      # plus a hu_HU dictionary (macOS: /Library/Spelling)
# the PDF needs TeX Live: lualatex, babel magyar, TeX Gyre fonts, extsizes
```

Verify:

```sh
pandoc --version && which lualatex && which rsvg-convert && hunspell -D | grep -i hu_HU
```

[TODO] A Linux/CI image with the same capabilities.
[TODO] The macOS hu_HU hunspell dictionary is small and flags many correct words. Treat
the list as advice; correct-but-unknown forms belong in
`templates/hunspell-user.dic`.

## 19. Open questions

| # | Question | Decision |
|---|---|---|
| 1 | One book or separate booklets (child / parent / teacher)? | [TODO] |
| 2 | Interactive elements (quiz, printable worksheets)? | [TODO] |
| 3 | Search on the website? | [TODO] |
| 4 | An English edition for Hungarian families abroad? | [TODO] |
| 5 | A Lua filter for boxed callouts in the PDF? | [TODO] |
| 6 | Keep the GPL HTML template, or switch when the site becomes primary? | [TODO] |

## 20. Roadmap

1. **M0 — skeleton** *(done)*: specification, chapter plan, green build.
2. **M1 — sample chapter** *(half done)*: chapter 1 exists in `copy` state; no reviewer
   and no child reader yet. The 6–10 band is still missing.
3. **M2 — basics and tools**: chapters 2–8, with two reviewers.
4. **M3 — child edition**: the child-facing chapters, read-aloud test in a school.
5. **M4 — release**: cover, epub, pdf, web, licence decision.

## 21. Change log

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-04 | First skeleton: chapter plan, skills, build pipeline. |
| 0.2.0 | 2026-12-04 | Chapter 1 written from the EFF module with Hungarian and EU legal material. Merges: personal data and parental control absorbed into chapter 1, chapters renumbered. `chapter-title` field, `{-}` numbering exclusion, SVG → PDF/PNG filter, sample target. Kék Vonal numbers corrected (116 111, 116 000). |
| 0.3.0 | 2026-12-04 | Local **elegant bootstrap** HTML template (easy-pandoc-templates, GPL-3.0) with its css and js; `make html` single-page, `make site` multi-page; `templates/stilus.css` replaced by `overrides.css`. |
| 0.4.0 | 2026-12-04 | Language policy: the harness is English, the manuscript stays Hungarian. Directories renamed (`chapters/`, `templates/`, `filters/`, `figures/`, `sample/`), scripts and filters renamed, status values now `plan/draft/copy/review/done`, targets renamed (`make check`, `make clean`, `make sample`, `make pdf-large`, `make figures`). |
