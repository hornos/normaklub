---
name: Hungarian house style
description: House style for the Normaklub digital-safety book — register per age group, Hungarian terminology, orthography (AKH.12), kid-safe framing, and the editorial checklist every chapter must pass. Use when writing, editing or reviewing the Hungarian markdown in chapters/.
---

# Hungarian house style

House style for the Hungarian manuscript in `chapters/`. This skill fixes content and
style decisions. AI tells are removed with `hungarian-humanizer`; output formats come
from `pandoc`. The rule below is stated in English, the examples and all manuscript text
stay Hungarian.

## Baseline

- Language: Hungarian (hu-HU), following AKH.12.
- Manuscript: markdown, one file per chapter, `chapters/NN-topic.md`.
- Direct address (`te`) throughout, for children and for adults. Use `ön` only inside a
  quotation or an official document.
- One chapter, one topic. Two things to explain means two chapters.

## Audience and register

| Front matter label | Reader | Sentence length | Voice |
|---|---|---|---|
| `gyerek-6-10` | young child | up to 12 words | concrete, picturable, not frightening |
| `gyerek-11-14` | upper primary | up to 18 words | direct, never condescending |
| `serdulo-15-18` | teenager | up to 22 words | as an equal, not lecturing |
| `szulo` | parent | free | calm, capable of action |
| `pedagogus` | teacher | free | tools, classroom breakdown |

The running text of a chapter always addresses the youngest labelled group. Under the
„Szülőknek” sub-heading a more adult register is allowed.

Rules:

- Inform, do not frighten. Fear shuts a child down.
- Never blame the victim. Not „ha nem posztolsz ilyet”, but „ez történt, és nem a te
  hibád”.
- No promise of perfect safety. Always say what counts as good enough, and what to do
  after something went wrong.
- Violent or sexual topics (grooming, sextortion, bullying) belong in the adult-facing
  part. Child-facing text stops at „mikor lehet beszélni valakivel”.
- Do not assume an expensive device, a paid subscription or an IT-literate adult in the
  family. Give the free or built-in alternative too.

## Terminology

First occurrence in Hungarian with the English in brackets, Hungarian only afterwards.

| Avoid | Use |
|---|---|
| password | jelszó |
| two-factor authentication / 2FA | kétfaktoros bejelentkezés |
| phishing | adathalászat |
| malware | kártevő program |
| ransomware | zsarolóvírus |
| screenshot | képernyőkép |
| update | frissítés |
| backup | biztonsági mentés |
| cloud | felhő |
| influencer | befolyásoló személy (or influenszer — pick one) |
| login / sign in | bejelentkezés |

If a term is not in `chapters/90-fogalomtar.md`, add it there.

## Orthography and typography

- Quotation marks: „…” (lower then upper); dash: – , not a hyphen.
- Ellipsis: … , not three separate dots.
- Numbers: 1 000 000 (thin space), decimal comma 3,14, percent 20%.
- Date: 2026. december 4. — a full stop after the year.
- List numbers take a full stop: 1. 2. 3.
- Foreign words in italic unless fully integrated.
- Accents belong in headings too: „Óvatosan”, not „Ovatosan”.

## Sentence structure

- One thought, one sentence. Split anything over twenty-five words.
- Avoid the `-ható/-hető` and `kerül + -ás/-és` constructions: instead of „megvalósításra
  kerül” write „így csináld”.
- Lead with the fact, not with the preamble. Cutting half of a sentence that begins
  „Fontos megjegyezni, hogy…” is usually an improvement.
- Particles (hát, hiszen, ugye, csak, pedig, épp) are allowed and they help — sparingly in
  child-facing text.
- Full pattern list: `hungarian-humanizer` → `references/patterns.md`.

## Front matter

Every chapter starts with:

```yaml
---
chapter-title: "A cím"
summary: "Egy mondat, ami a tartalomjegyzékbe is megy."
chapter: 4
audience: [gyerek-11-14, szulo]
status: plan | draft | copy | review | done
last-review: 2026-12-04
---
```

Keys and status values are ASCII, without accents: scripts read them. The prose stays
Hungarian. `chapter-title`, never `title` — `title` belongs to the book in
`metadata.yaml` and would overwrite the PDF title page.

## References

- A footnote after each factual claim: `Szöveg[^1]`, the list at the end of the file,
  with URL and access date.
- For a service, use the name the service itself uses. If it changed, note it:
  „(2026-ban már …)”.
- Never cite what you have not seen. `last-review` tracks date-sensitive statements.
- When a chapter adapts a foreign guide, name the source and its licence (chapter 1 does
  this for the EFF module, CC BY).

## Checklist before handing in

1. `chapter-title`, `summary`, `audience`, `status`, `last-review` filled in.
2. The chapter ends with „Mit tegyél?”, with concrete steps, then „Hova fordulhatsz?”,
   then „Források”.
3. „Hova fordulhatsz?” lists: Kék Vonal 116 111 (children), 116 000 (adults), 112,
   police, Biztonságosinternet.hu, NMHH Internet Hotline, NAIH, the school.
4. `bash scripts/check.sh chapters/NN-…` reports no error; unknown words reviewed.
5. The whole chapter has been through `hungarian-humanizer`.
6. `make check` and `make all` still build: PDF, EPUB, HTML.
