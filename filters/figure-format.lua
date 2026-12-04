-- figure-format.lua — pick the figure file that suits the output format.
--
-- Every figure is authored as SVG in figures/, and the markdown links to that SVG:
-- ![Ábra: …](figures/01-csaladi-terv.svg)
--
-- LaTeX cannot read SVG, and many e-book readers do not either, so this filter
-- rewrites the link to a format-specific file. `make figures` generates those
-- derivatives into build/figures/:
--
--   figures/01-csaladi-terv.svg   ← source, referenced from the markdown
--   build/figures/01-csaladi-terv.pdf  ← for the PDF
--   build/figures/01-csaladi-terv.png  ← for EPUB and Word
--
-- The generated PDF and PNG are not version controlled.

local suffix = {
  latex = '.pdf',
  beamer = '.pdf',
  docx = '.png',
  epub = '.png',
  epub3 = '.png',
}

function Image(el)
  local target = suffix[FORMAT:lower()]
  if target and el.src:match('%.[sS][vV][gG]$') then
    el.src = el.src:gsub('%.[sS][vV][gG]$', target)
  end
  return el
end
