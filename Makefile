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

# HTML template: pandoc-toc-sidebar style, vendored locally.
# Provenance and licence notes: templates/toc-sidebar/README.md
HTMLTEMPLATE := templates/toc-sidebar/template.html
SIDEBAR_BOOT := templates/toc-sidebar/bootstrap.min.css
SIDEBAR_DASH := templates/toc-sidebar/dashboard.css
SIDEBAR_IE   := templates/toc-sidebar/ie10-viewport-bug-workaround.css
OVERRIDES    := templates/toc-sidebar/overrides.css
HTMLCSS      := $(SIDEBAR_BOOT) $(SIDEBAR_DASH) $(SIDEBAR_IE) $(OVERRIDES)
# Fonts are embedded by --embed-resources via the CSS url(...) references.
HTMLFONTS    := $(wildcard templates/tufte/fonts/*)

# lualatex handles Hungarian hyphenation (babel magyar + hyph-hu).
PDFENGINE ?= lualatex
# ETbb supports Hungarian accents; Rubik/OpenMono are vendored for the HTML build.
SERIF ?= ETbb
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

.PHONY: all html site pdf pdf-large epub docx figures sample check clean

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

html: $(CHAPTERS) $(HTMLTEMPLATE) $(HTMLCSS) $(HTMLFONTS) figures | $(BUILD)
	pandoc $(BASE) --number-sections --toc --toc-depth=3 --section-divs \
	  --template=$(HTMLTEMPLATE) --css=$(SIDEBAR_BOOT) --css=$(SIDEBAR_DASH) --css=$(SIDEBAR_IE) --css=$(OVERRIDES) --embed-resources \
	  -o $(BUILD)/index.html $(CHAPTERS)
	@echo "Web: $(BUILD)/index.html — TOC-sidebar style, css/fonts/images embedded, opens offline"

site: $(CHAPTERS) $(HTMLTEMPLATE) $(HTMLCSS) $(HTMLFONTS) figures | $(BUILD)
	@rm -rf $(BUILD)/web
	pandoc $(BASE) --number-sections --toc --toc-depth=2 \
	  --to=chunkedhtml --split-level=1 --chunk-template='%i.html' \
	  --template=$(HTMLTEMPLATE) --css=bootstrap.min.css --css=dashboard.css --css=ie10-viewport-bug-workaround.css --css=overrides.css \
	  -o $(BUILD)/web $(CHAPTERS)
	@cp $(HTMLCSS) $(BUILD)/web/
	@mkdir -p $(BUILD)/web/fonts && cp $(HTMLFONTS) $(BUILD)/web/fonts/
	@if [ -d figures ]; then mkdir -p $(BUILD)/web/figures && cp figures/*.svg $(BUILD)/web/figures/ 2>/dev/null || true; fi
	@echo "Multi-page site: $(BUILD)/web/index.html (TOC-sidebar style)"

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
sample: $(HTMLTEMPLATE) $(HTMLCSS) $(HTMLFONTS) figures | $(BUILD)
	pandoc $(BASE) -M title="1. A család digitális terve" \
	  --pdf-engine=$(PDFENGINE) -V documentclass=report -V fontsize=11pt \
	  -V mainfont="$(SERIF)" -V monofont="$(MONO)" -V lang=hu \
	  -o $(BUILD)/sample.pdf chapters/01-a-csalad-digitalis-terve.md
	pandoc $(BASE) -M title="1. A család digitális terve" \
	  --toc --toc-depth=2 --section-divs \
	  --template=$(HTMLTEMPLATE) --css=$(SIDEBAR_BOOT) --css=$(SIDEBAR_DASH) --css=$(SIDEBAR_IE) --css=$(OVERRIDES) --embed-resources \
	  -o $(BUILD)/sample.html chapters/01-a-csalad-digitalis-terve.md
	@echo "Proof: $(BUILD)/sample.pdf, $(BUILD)/sample.html"

check:
	@bash scripts/check.sh

clean:
	rm -rf $(BUILD)
	@echo "Build removed."
