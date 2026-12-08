-- callout-class.lua — give blockquote callouts a class from their leading label.
--
-- The manuscript writes callouts as blockquotes that start with a bold label:
--
--   > **Figyelem:** …   → .callout-figyelem
--   > **Szülőknek:** …  → .callout-szuloknek
--   > **Gyakori hiba:** … → .callout-gyakori-hiba
--   > **Tipp:** …       → .callout-tipp
--
-- CSS cannot select by text, so this filter tags the block instead;
-- templates/toc-sidebar/css/custom.css colours the boxes.

local labels = {
  { "figyelem",     "callout-figyelem" },
  { "szülőknek",    "callout-szuloknek" },
  { "gyakori hiba", "callout-gyakori-hiba" },
  { "tipp",         "callout-tipp" },
}

-- Lua's string.lower is byte-locale aware and corrupts UTF-8 in pandoc's
-- bundled interpreter, so lowercase ASCII letters only.
local function ascii_lower(s)
  return (s:gsub("[A-Z]", string.lower))
end

function BlockQuote(el)
  local cls = nil
  local first = el.content[1]
  if first and first.t == "Para" then
    local inline = first.content[1]
    if inline and inline.t == "Strong" then
      local text = ascii_lower(pandoc.utils.stringify(inline))
      for _, pair in ipairs(labels) do
        if text:find(pair[1], 1, true) then
          cls = pair[2]
          break
        end
      end
    end
  end
  if cls then
    -- the html writer exposes no attr on BlockQuote itself: wrap it in a classed Div
    return pandoc.Div(el, pandoc.Attr("", {cls}))
  end
  return el
end
