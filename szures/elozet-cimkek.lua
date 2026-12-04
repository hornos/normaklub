-- elozet-cimkek.lua — az előszó és a függelékek alcímei is számozás nélkül maradjanak.
--
-- Az `{-}` jelölés az adott címet veszi ki a számozásból, de az alatta lévő
-- alcímek „0.1, 0.2” alakban maradnak. Ez a szűrő továbbadja a kizárást: egy
-- számozatlan címet követően minden mélyebb szintű cím számozatlan lesz, egészen
-- a következő, számozott, ugyanolyan vagy sekélyebb szintű cízig.

local kizaras = 0

function Header(el)
  if el.classes:includes('unnumbered') then
    kizaras = el.level
    return el
  end
  if kizaras > 0 then
    if el.level <= kizaras then
      kizaras = 0
    else
      el.classes:insert('unnumbered')
    end
  end
  return el
end
