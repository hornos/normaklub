-- kep-latex.lua — ábrák formátumra váltása.
--
-- Minden ábrából az SVG a forrás, a `kepek/` mappában, és a markdown is ezt
-- hivatkozza: ![Ábra: …](kepek/05-ketfaktoros-sema.svg)
--
-- Az SVG-t a laTeX nem tudja beolvasni, az e-könyv-olvasók egy része pedig nem
-- kezeli. Ez a szűrő a kimeneti formátumhoz illó fájlt adja meg a hivatkozásban,
-- a `make kep` pedig legenerálja ezeket a `build/kepek/` mappába:
--
--   kepek/05-ketfaktoros-sema.svg        ← forrás
--   build/kepek/05-ketfaktoros-sema.pdf  ← PDF-hez
--   build/kepek/05-ketfaktoros-sema.png  ← EPUB-hoz, Word-höz
--
-- A generált PDF és PNG nem kerül a verziókezelésbe.

local veg = {
  latex = '.pdf',
  beamer = '.pdf',
  docx = '.png',
  epub = '.png',
  epub3 = '.png',
}

function Image(el)
  local kiegeszito = veg[FORMAT:lower()]
  if kiegeszito and el.src:match('%.[sS][vV][gG]$') then
    el.src = el.src:gsub('%.[sS][vV][gG]$', kiegeszito)
  end
  return el
end
