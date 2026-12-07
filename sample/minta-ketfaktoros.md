---
chapter-title: "Kétfaktoros bejelentkezés (mintafejezet)"
summary: "Stílusminta: ahogy egy kész fejezet hangnemet, szerkezetet és jelöléseket kap."
chapter: 5
part: II
audience: [serdulo-15-18, szulo]
status: peldany
sources: []
figures:
  - figures/05-ketfaktoros-sema.svg
last-review: 2026-12-04
owner: "mintafejezet — a specifikáció 20. pontjának M1 lépése"
reviewer: "[TODO]"
---

# Kétfaktoros bejelentkezés

Egy tizennégy éves lánynál hétfő reggel azt írta ki a telefonja, hogy „sikeres
bejelentkezés” történt a fiókjába. Akkor épp aludt. A jelszava nem volt gyenge:
hosszú, véletlen, és sehol máshol nem használta. Csak épp egy másik oldalon is ez
állt, és azt az oldalt feltörték.

Erre való a kétfaktoros bejelentkezés. A jelszó mellé kell valami második is. Ha azt
valaki nem tudja megszerezni, megáll az ajtó előtt.

## Mi történhet?

A jelszavak kifelé szivárognak. Egy-egy nagyobb oldalon pár tízezer fiók adata kerül
ki évek alatt, és ezek a listák megjárják a világot.[^1] Aki egy ilyet a keze ügyébe
kap, az nem a te fiókodat próbálgatja először, hanem az összes többit: hátha valaki
ott is ugyanazt a jelszót használta.

> **Gyakori hiba:** „Nekem nincs mit elrejtenem.” A fiók nem a titokról szól,
> hanem arról, hogy ki van a nevedben.

A második faktornak három fajta van, különböző erősséggel.

![Ábra: a bejelentkezéshez két dolog kell — amit tudsz, és amit birtokolsz](figures/05-ketfaktoros-sema.svg)

| Második faktor | Mennyire jó | Miért |
|---|---|---|
| App, ami kódot mutat | jó | a telefonodon van, internet nélkül is működik |
| Fém kulcs | legjobb | nem lehet letelefonálni, nem tudod elgépelni |
| SMS-ben küldött kód | meglesz | de a számod átírásával ellopható |

[^1]: [TODO] Forrás: egy magyar nyelvű, ellenőrzött összefoglaló az adatszivárgásokról.
A specifikáció 11. pontja szerint évet és dátumot is fel kell tüntetni.

## Mit tegyél?

> **Mit tegyél:** öt perc, és a legfontosabb fiókjaid megvannak.

1. Kezdd a levéllel. Ha azt birtokolja valaki, minden mást is megszerez.
2. Kapcsold be a kétfaktoros bejelentkezést ott, ahol van: levél, bank, közösségi
   oldal, játékszolgáltató.
3. Válassz appot vagy fém kulcsot, ne SMS-t, ha van választás.
4. A tartalék kódokat írd papírra, és tedd valahová, ahol nem veszik el. Ne a
   telefonodra mentse a rendszer, ahová a jelszavaid is vannak.
5. Nézd meg, ki van bejelentkezve a fiókodban. Idegen készüléket jelez a legtöbb
   oldal.

## Gondolkodj előre

Egy kérdés, amit érdemes most megválaszolni: ki fér hozzá a telefonodhoz? Ha valaki
más — a testvéred, egy osztálytárs — fel tudja oldani a képernyőd, a második faktor
nem sokat ér.

## Szülőknek

Tizennégy éves kor körül már van annyi fiókja egy gyereknek, hogy egyedül nehéz
átlátni. Ilyenkor nem az a jó, ha belepiszkálsz a beállításaiba, hanem ha egyszer
végigmentek együtt, a saját telefonján. Tizenkét perc az egész.

> **Tipp:** a beállítást ne kapcsold be helyette. Az a lépés maradjon az övé, mert
> különben nem jegyzi meg, hol van.

## Hova fordulhatsz?

- Ha a fiókod már nem a tiéd: az adott oldal súgója, majd a rendőrség.
- Ha emiatt zaklatás is van: Kék Vonal, 116 000.

---

*Ez a szöveg stílusminta. A tartalmi lépéseket a végleges fejezetben forrásokkal és
képekkel kell alátámasztani: specifikáció, 11. pont.*
