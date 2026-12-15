# Normaklub — build
#
# The markdown is the single source. Targets:
#
#   make html         primary web output: one self-contained file, TOC-sidebar style,
#                     embedded css/fonts/images (build/index.html)
#   make site         multi-page web output, one page per chapter (build/web/)
#   make pdf          A4 book PDF via lualatex, with Hungarian hyphenation
#   make pdf-large    17pt print-friendly variant
#   make epub         e-book
#   make docx         Word, for editorial comments
#   make figures      PDF/PNG derivatives of the SVG figures into build/figures/
#   make sample       one-chapter proof build (chapter 1)
#   make check        spelling, front matter, broken links
#   make all          all output formats
#   make clean        remove the build directory
#
# Tools: pandoc, rsvg-convert (librsvg) for figures, lualatex for the PDF,
# hunspell with a hu_HU dictionary for the spell check. See spec.md section 18.
#
# Language policy: the harness (this file, scripts/, filters/, templates/) is in
# English; the manuscript in chapters/ is in Hungarian.

BOOK        := normaklub
BUILD       := build
META        := metadata.yaml
CHAPTERS    := $(sort $(wildcard chapters/*.md))
EPUBCSS     := templates/epub.css
FILTERS     := $(wildcard filters/*.lua)
FILTERARGS  := $(addprefix --lua-filter=,$(FILTERS))
SVG         := $(wildcard figures/*.svg)
FIGPDF      := $(patsubst figures/%.svg,$(BUILD)/figures/%.pdf,$(SVG))
FIGPNG      := $(patsubst figures/%.svg,$(BUILD)/figures/%.png,$(SVG))

# HTML template: pandoc-toc-sidebar (upstream), vendored locally.
# Source: https://github.com/Mushiyo/pandoc-toc-sidebar (see templates/toc-sidebar/README.md)
HTMLTEMPLATE := templates/toc-sidebar/template.html
HTMLNAV      := templates/toc-sidebar/nav
SIDEBAR_BOOT := templates/toc-sidebar/css/bootstrap.min.css
SIDEBAR_DASH := templates/toc-sidebar/css/dashboard.css
SIDEBAR_CUSTOM := templates/toc-sidebar/css/custom.css
SIDEBAR_IE   := templates/toc-sidebar/css/ie10-viewport-bug-workaround.css
SIDEBAR_JQ   := templates/toc-sidebar/js/jquery.min.js
SIDEBAR_BJS  := templates/toc-sidebar/js/bootstrap.min.js
SIDEBAR_IEJS := templates/toc-sidebar/js/ie10-viewport-bug-workaround.js
SIDEBAR_HUW  := templates/toc-sidebar/js/hu-words.js
SIDEBAR_PWG  := templates/toc-sidebar/js/passphrase-gen.js
HTMLASSETS   := $(HTMLNAV) $(SIDEBAR_BOOT) $(SIDEBAR_DASH) $(SIDEBAR_CUSTOM) $(SIDEBAR_IE) $(SIDEBAR_JQ) $(SIDEBAR_BJS) $(SIDEBAR_IEJS) $(SIDEBAR_HUW) $(SIDEBAR_PWG)

# lualatex handles Hungarian hyphenation (babel magyar + hyph-hu).
PDFENGINE ?= lualatex
# Fonts that ship with TeX Live, so the build does not depend on the OS.
SERIF ?= TeX Gyre Pagella
SANS  ?= TeX Gyre Heros
MONO  ?= DejaVu Sans Mono

BASE := --standalone \
        --metadata-file=$(META) \
        --resource-path=.:$(BUILD):chapters:figures:templates:templates/toc-sidebar \
        --syntax-highlighting=tango \
        --wrap=none \
        $(FILTERARGS)

LATEXBASE := --pdf-engine=$(PDFENGINE) \
        -V papersize=a4 -V geometry:margin=2.4cm \
        -V mainfont="$(SERIF)" -V sansfont="$(SANS)" -V monofont="$(MONO)" \
        -V colorlinks=true -V urlcolor=NavyBlue \
        -V toc-title="Tartalomjegyzék"

.PHONY: all html site pdf pdf-large epub docx figures onepager sample check clean

all: html site pdf pdf-large epub docx
	@echo "Done. Output is in $(BUILD)/"

$(BUILD):
	@mkdir -p $(BUILD)

# SVG is the source of every figure; PDF and PNG are build derivatives.
$(BUILD)/figures/%.pdf: figures/%.svg | $(BUILD)
	@mkdir -p $(@D)
	rsvg-convert -f pdf -o $@ $<

$(BUILD)/figures/%.png: figures/%.svg | $(BUILD)
	@mkdir -p $(@D)
	rsvg-convert -f png -w 1600 -b white -o $@ $<

figures: $(FIGPDF) $(FIGPNG)

html: $(CHAPTERS) $(HTMLTEMPLATE) $(HTMLASSETS) $(SVG) | $(BUILD)
	pandoc $(BASE) --number-sections --toc --toc-depth=3 --section-divs \
	  --template=$(HTMLTEMPLATE) -B $(HTMLNAV) --embed-resources \
	  -o $(BUILD)/index.html $(CHAPTERS)
	@echo "Web: $(BUILD)/index.html — pandoc-toc-sidebar, embedded, opens offline"

site: $(CHAPTERS) $(HTMLTEMPLATE) $(HTMLASSETS) $(SVG) | $(BUILD)
	@rm -rf $(BUILD)/web
	pandoc $(BASE) --number-sections --toc --toc-depth=2 \
	  --to=chunkedhtml --split-level=1 --chunk-template='%i.html' \
	  --template=$(HTMLTEMPLATE) -B $(HTMLNAV) \
	  -o $(BUILD)/web $(CHAPTERS)
	@mkdir -p $(BUILD)/web/css $(BUILD)/web/js
	@cp $(SIDEBAR_BOOT) $(SIDEBAR_DASH) $(SIDEBAR_CUSTOM) $(SIDEBAR_IE) $(BUILD)/web/css/
	@cp $(SIDEBAR_JQ) $(SIDEBAR_BJS) $(SIDEBAR_IEJS) $(SIDEBAR_HUW) $(SIDEBAR_PWG) $(BUILD)/web/js/
	@if [ -d figures ]; then mkdir -p $(BUILD)/web/figures && cp figures/*.svg $(BUILD)/web/figures/ 2>/dev/null || true; fi
	@echo "Multi-page site: $(BUILD)/web/index.html (pandoc-toc-sidebar)"

pdf: $(CHAPTERS) figures | $(BUILD)
	pandoc $(BASE) --number-sections --toc --toc-depth=2 \
	  $(LATEXBASE) -V documentclass=book -V fontsize=11pt -V linestretch=1.05 \
	  -o $(BUILD)/$(BOOK).pdf $(CHAPTERS)
	@echo "PDF: $(BUILD)/$(BOOK).pdf"

pdf-large: $(CHAPTERS) figures | $(BUILD)
	pandoc $(BASE) --number-sections --toc --toc-depth=2 \
	  $(LATEXBASE) -V documentclass=extbook -V fontsize=17pt -V geometry:margin=2.5cm -V linestretch=1.2 \
	  -o $(BUILD)/$(BOOK)-large.pdf $(CHAPTERS)
	@echo "Large-print PDF: $(BUILD)/$(BOOK)-large.pdf"

# The e-book reader handles chapter numbering itself, so no --number-sections here.
epub: $(CHAPTERS) $(EPUBCSS) figures | $(BUILD)
	pandoc $(BASE) --toc --toc-depth=2 --split-level=1 \
	  --css=$(EPUBCSS) \
	  -o $(BUILD)/$(BOOK).epub $(CHAPTERS)
	@echo "EPUB: $(BUILD)/$(BOOK).epub"

docx: $(CHAPTERS) figures | $(BUILD)
	pandoc $(BASE) --number-sections --toc --toc-depth=2 \
	  -o $(BUILD)/$(BOOK).docx $(CHAPTERS)
	@echo "Word: $(BUILD)/$(BOOK).docx"

# Proof build of a single chapter: checks the style and the figures.
sample: $(HTMLTEMPLATE) $(HTMLASSETS) $(SVG) | $(BUILD)
	pandoc $(BASE) -M title="1. A család digitális terve" \
	  --pdf-engine=$(PDFENGINE) -V documentclass=report -V fontsize=11pt \
	  -V mainfont="$(SERIF)" -V monofont="$(MONO)" -V lang=hu \
	  -o $(BUILD)/sample.pdf chapters/01-a-csalad-digitalis-terve.md
	pandoc $(BASE) -M title="1. A család digitális terve" \
	  --toc --toc-depth=2 --section-divs \
	  --template=$(HTMLTEMPLATE) -B $(HTMLNAV) --embed-resources \
	  -o $(BUILD)/sample.html chapters/01-a-csalad-digitalis-terve.md
	@echo "Proof: $(BUILD)/sample.pdf, $(BUILD)/sample.html"

check:
	@bash scripts/check.sh

# One-page A4 family plan handout, from the chapter-1 figure and checklist.
# Committed to docs/ (like index.html) so links resolve on GitHub Pages;
# lualatex runs inside $(BUILD) so figures/01-csaladi-terv.pdf resolves there.
docs/csaladi-digitalis-terv.pdf: templates/one-pager.tex $(FIGPDF) | $(BUILD)
	cd $(BUILD) && lualatex -interaction=nonstopmode -jobname csaladi-digitalis-terv ../templates/one-pager.tex >/dev/null
	@mkdir -p docs
	@mv $(BUILD)/csaladi-digitalis-terv.pdf $@
	@echo "One-pager: $@"

onepager: docs/csaladi-digitalis-terv.pdf

clean:
	rm -rf $(BUILD)
	@echo "Build removed."
