-- unnumbered-headings.lua -- keep the preface and the annexes out of the numbering.
--
-- The `{-}` marker removes one heading from the numbering, but its sub-headings
-- would still come out as “0.1, 0.2”. This filter propagates the exclusion: after an
-- unnumbered heading, every deeper heading stays unnumbered until the next numbered
-- heading of the same or a shallower level.

local blocked = 0

function Header(el)
  if el.classes:includes('unnumbered') then
    blocked = el.level
    return el
  end
  if blocked > 0 then
    if el.level <= blocked then
      blocked = 0
    else
      el.classes:insert('unnumbered')
    end
  end
  return el
end
