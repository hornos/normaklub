---
chapter-title: "A család digitális terve"
summary: "Hat kérdés, amelyekkel egy család eldöntheti, milyen eszközt és beállítást kapjon a gyerek – és miért nem elég önmagában a szülői felügyelet."
chapter: 1
part: "I"
audience: [szulo, pedagogus, serdulo-15-18]
status: copy
reading-level: 8
sources:
  - url: https://ssd.eff.org/module/online-privacy-for-parents-and-youth
    accessed: 2026-12-04
    claim: "a fejezet szerkezete: biztonsági tervezés, a szülői felügyelet szintjei, apró technikai beállítások, iskolai eszközök"
  - url: https://www.naih.hu/gyermekjogok
    accessed: 2026-12-04
    claim: "az internetre feltöltött tartalom végleges eltüntetése nehéz; a Kék Vonal elérhetőségei"
  - url: https://digital-strategy.ec.europa.eu/en/policies/protecting-young-people-online
    accessed: 2026-12-04
    claim: "DSA: profilalkotáson alapuló hirdetés tiltása kiskorúaknak; a KIDS Act 2026. szeptemberi javaslat; az AI Act"
  - url: https://www.biztonsagosinternet.hu/
    accessed: 2026-12-04
    claim: "a Nemzetközi Gyermekmentő Szolgálat online bejelentőfelülete"
figures:
  - figures/01-csaladi-terv.svg
last-review: 2026-12-04
owner: "[TODO]"
reviewer: "[TODO]"
---

# A család digitális terve

Egy tizenéves gyerek saját telefont kér a szüleitől. Az osztálytársai este tíz után
is a játékok chatjén beszélgetnek. A szülő tanácstalan, mert nem akarja kizárni a gyereket a
társaságból, de azt sem szeretné, hogy idegenek írogassanak neki.

Erre nincs egyetlen jó válasz. Módszer viszont van – ezzel kezdődik ez a tudásbázis.

## Előbb a kérdés, aztán a beállítás

Az internetes biztonságról szóló tanácsok legtöbbször egy alkalmazásról szólnak: ezt
kapcsold ki, azt tiltsd le. Aztán három hónap múlva megjelenik egy új verzió és
kezdhetjük elölről.

Most másfelől közelítjük meg ezt a kérdést. Előbb döntsd el, **mit** akarsz megvédeni, **kitől vagy mitől**, és csak utána válassz eszközt. Ez a módszer nem csak a jelszavaknál és
az online fiókoknál működik. Akár családi szinten is beválhat, és megvan egy közös vacsora alatt.

> **Figyelem:** Nem lehet mindenkit minden helyzetben megvédeni. Aki ilyet ígér, az vagy
> nem ért hozzá, vagy el akar adni valamit.

## Hat kérdés

Ez a hat kérdés az informatikai biztonsági tervezésből (*threat modeling*) származik,[^1]
de egy családban ugyanúgy használható.

![](figures/01-csaladi-terv.svg)

Válassz egy konkrét helyzetet, és menj végig rajtuk:

| Kérdés | Példa egy tinédzsernél (13–14 éves) |
|------------------------------|----------------------------------------------------------------------|
| **Mit védünk?** | A gyerek nyugalmát, magánéletét és alvását: este pihenjen, ne költsön el pénzt feleslegesen, és ne beszélgessen idegenekkel. |
| **Kitől vagy mitől?** | Ismeretlen játékosoktól a chaten, a játékon belüli bolttól, az adatgyűjtő reklámcégektől, és magának a játéknak a felépítésétől, amely minél tovább bent akarja tartani. |
| **Mekkora a kár, ha baj történik?** | A pár száz forintos, felesleges játékbeli vásárlástól egészen addig, hogy valaki hónapokig épít ki bizalmat a gyerekkel rossz szándékkal. |
| **Mennyire valószínű?** | Bizonyos játékokban gyakoriak az idegenek üzenetei. Nem kell találgatni: kérdezd meg a gyereket és a barátait, mi szokott történni. |
| **Mennyit ér meg?** | Annyit mindenképp, hogy egy este leülj, kipróbáld a játékot, és átnézd a beállításait. |
| **Kik a szövetségesek?** | A párod, a nagyszülők, a többi szülő az osztályból, az osztályfőnök, vagy egy idősebb testvér, aki már ismeri a játékot. |

Ezt a hat kérdést nem elég egyszer megválaszolni, aztán eltenni a fiókba. Ami működik egy
hatévesnél, az tízévesen már kevés, tizenöt évesen pedig már inkább árt. Érdemes időről időre
újra elővenni – már csak azért is, mert közben kialakul a bizalom, és a gyerek hamarabb
szól, ha valami furcsával találkozik.

> **Tipp:** Saját okoseszközt addig érdemes kitolni, ameddig csak lehet – ideális esetben
> 13–14 éves korig –, és a technikai beállításokat mindig előzze meg a felkészítés. A
> digitális biztonság nem az első saját telefonnál kezdődik: már alsó tagozatban
> (legkésőbb 3. osztálytól, a digitális kultúra tantárgy megjelenésekor, de akár 1.
> osztálytól is) el lehet kezdeni közösen, életkornak megfelelően beszélgetni az online
> világról.

## Mire jó a szülői felügyelet, és mire nem

A szülői felügyelet nem egyetlen kapcsoló. Három szinten működik:[^1]

**A router szintje.** Itt az otthoni hálózaton szűrsz. Letilthatsz bizonyos
kategóriákat – például felnőttoldalakat vagy szerencsejátékot –, és blokkolhatsz
reklámokat. Két komoly korlátja van. Egyrészt a mobilnetre nem hat, mert ott már nem a te
hálózatodon van a telefon. Másrészt a modern készülékek véletlenszerű hálózati címet
(MAC-címet) használnak, ezért a router sokszor nem tudja megkülönböztetni, melyik eszköz
kié. Ráadásul sok router ezt csak havi díjas előfizetéssel adja.

**Az eszköz szintje.** Az iPhone, az Android, a Windows és a játékkonzolok beépített
családi beállításai. Itt szabályozhatod a képernyőidőt, az alkalmazásboltot, a vásárlások
tiltását, és azt is, ki hívhatja vagy keresheti a gyereket. Ide tartozik a
helymeghatározás is.

> **Szülőknek:** A helyzetkövetés nem pusztán technikai kérdés. Beszéljétek meg, miért
> kéred, és azt is, mikor kapcsoljátok ki. Tizenhat évesen sok fiatal ezt már nem
> biztonságnak, hanem megfigyelésnek éli meg.

**Az alkalmazás szintje.** Az eszközszintű korlátozás nem lát bele az alkalmazások
belsejébe. A játékoknak és közösségi oldalaknak saját beállításaik vannak, pl.: ki írhat a
gyereknek, ki láthatja a profilját, milyen szűrők futnak a chaten. Minden fontosabb
felületen külön érdemes végignézni ezeket.

Egy dolog azonban egyik szinten sem változik: a gyerekek gyorsan megtanulják megkerülni a
korlátokat, a trükköket pedig tovább is adják egymásnak. A tartalomszűrők akár túl erősen is korlátozhatnak: egy szigorú kategóriatiltás sokszor olyan hasznos oldalakat is letilt, ahol pl. egy
kamasz egészségről, testi változásokról vagy lelki segítségről olvasna.

A felügyelet ezért nem helyettesíti a tájékozottságot. Aki érti, hogyan működik egy eszköz vagy egy online felület, az védekezni is tud rajta. Akit csak tiltással próbálnak megóvni, az előbb-utóbb
egy barátja telefonján vagy az iskolában találkozik ugyanazzal – csak épp
felkészületlenül.

> **Gyakori hiba:** A fizetős, külső „gyerekfigyelő” alkalmazások, amelyek minden
> üzenetet, keresést és billentyűleütést naplóznak. Független vizsgálatok szerint ezek
> gyakran több személyes adathoz férnek hozzá, mint a szülő gondolná, miközben a saját
> adatbiztonságuk sokszor gyenge.[^1]

## Mi marad rólunk az interneten

Személyes adat nemcsak az, amit egy űrlapon kérnek el tőlünk. Az is az, amit a családról
megosztotok: egy fotó az iskolaudvarról, egy videó, amelyen felismerhető a házatok, vagy
egy nyaralós poszt, amelyből kiderül, mikor nincs otthon senki.

A magyar adatvédelmi hatóság is erre figyelmeztet: ami egyszer felkerült a netre, azt
nagyon nehéz végleg eltüntetni.[^3] Az oldal talán törli. Azt viszont senki nem tudja
visszavonni, ha valaki közben már lementette.

Ugyanez fordítva is igaz: a gyerekéről posztoló szülő is személyes adatot kezel. Ha a
gyerek később megbánja, ami róla kikerült, kérheti a törlését – a GDPR pedig kifejezetten
erős törlési jogot ad azoknál az adatoknál, amelyeket gyerekként használt online
szolgáltatások gyűjtöttek.[^2]

## Apró beállítások, amelyek sokat számítanak

Mindegyik megvan két-három perc alatt, és már ott van az eszközökön – csak ritkán nyitjuk
ki ezeket a menüket.

1. **Reklámazonosító kikapcsolása** a telefon beállításaiban. A 13 év alatti
   gyerekfiókokban jellemzően nincs ilyen azonosító, de 13 és 17 év között már igen –
   érdemes kikapcsolni.[^1]
2. **Alkalmazás-engedélyek átnézése.** Fényképek, mikrofon, kamera, helyadatok. A legtöbb
   alkalmazásnak nincs szüksége rájuk a működéshez, a helyadatokra pedig szinte sosem.
3. **Követésblokkoló a böngészőbe** (egy ingyenes böngésző-kiegészítő, amely megakadályozza,
   hogy a hirdetők és külső cégek észrevétlenül megfigyeljék, milyen oldalakat látogatsz –
   például az EFF *Privacy Badger* kiegészítője).[^1]
4. **Automatikus lejátszás kikapcsolása** a videós oldalakon. Ez nem biztonsági, hanem
   alvásvédelmi lépés: tíz percnek indult, egy óra lett belőle.
5. **Értesítések ritkítása**, este pedig „Ne zavarjanak” (csendes) mód beállítása.
6. **Családi jelszókezelő.** Minden fiókhoz külön jelszó, és egy közös hely a családi
   belépőknek.

## Ami nem a te kezedben van

Az iskolai tablet vagy laptop, illetve a tantermi rendszer (például a KRÉTA, a Google
Classroom vagy a Microsoft Teams) nem a ti választásotok. Ezeknél egyetlen alapelv a
legfontosabb: **azt az eszközt vagy fiókot más is láthatja.** A gyerek ne lépjen be rajta
a saját privát e-mail-fiókjába, és ne tároljon rajta személyes fotókat.

Ha nem világos, milyen figyelő- vagy felügyeleti szoftver fut az iskolai eszközön,
kérdezzetek rá. Szülőként teljes joggal érdeklődhettek. Ha több szülő kérdez egyszerre,
az iskola is komolyabban veszi.

## Mit mond a jog?

- **Tizenhat év.** Magyarországon 16 éves kortól dönthet egy fiatal önállóan arról, hogy
  egy online szolgáltatás kezelje a személyes adatait. Ez alatt szülői hozzájárulás
  kell.[^2] Sok közösségi oldal 13 évnél húzza meg a határt – ez amerikai szabály, nem a
  magyar.
- **Digitális szolgáltatásokról szóló rendelet (DSA).** Az uniós rendelet megtiltja, hogy
  kiskorúak adatainak profilalkotása alapján célzott hirdetéseket mutassanak, és előírja,
  hogy a gyerekek számára is elérhető platform alapértelmezésben magas szintű adatvédelmet
  és biztonságot nyújtson.[^4]
- **A Bizottság 2025. októberi iránymutatása** a kiskorúak DSA szerinti védelméről:
  életkor-ellenőrzést, biztonságos alapbeállításokat és olyan ajánlórendszereket vár el,
  amelyek nem függőségre építenek.
- **KIDS Act.** Az Európai Bizottság 2026 szeptemberében új jogszabály-javaslattal állt
  elő: alsó korhatár a közösségi médiához, beépített gyermekbiztonság, egységes európai
  életkor-ellenőrzés. Ez egyelőre javaslat, nem hatályos törvény, de világosan mutatja az
  irányt.[^4]
- **Mesterséges intelligenciáról szóló rendelet (AI Act).** Tiltja azokat a rendszereket,
  amelyek sebezhető csoportokat – köztük gyerekeket – káros módon manipulálnak. 2026.
  december 2-tól kifejezetten vonatkozik azokra a képgenerálókra is, amelyek engedély
  nélküli intim felvételeket készítenek, valamint a gyermekek szexuális kizsákmányolását
  ábrázoló tartalmakra.[^4]
- **Magyar jogi háttér.** Az Alaptörvény VI. cikke és az Infotv. (2011. évi CXII.
  törvény) az információs önrendelkezést, az 1997. évi XXXI. törvény pedig a
  gyermekvédelmet szabályozza. Az ENSZ Gyermekjogi Egyezménye külön is kimondja, hogy a
  gyereket megilleti a magánélet védelme, és a véleményét figyelembe kell venni.[^5]

> **Tipp:** A jog nem azt dönti el, milyen alkalmazást érdemes használni. Azt viszont
> megmondja, kitől és mit lehet számonkérni, ha baj történik.

## Beszélgetés, nem kihallgatás

Egyetlen beállítás sem pótolja azt, hogy tudjátok, mi történik a gyerek online életében.
A legjobb indítás nem a faggatás, hanem a közös élmény: kérd meg, hogy nézhesd, hogyan
játszik, vagy játsszatok együtt egy este.[^1] Mesélj te is egy online tévedésedről vagy
egy gyanús üzenetről, amire nem válaszoltál – és mondd el, miért.

Ha közvetlenül akarsz beszélgetést indítani, ezek a kérdések általában jól működnek:[^1]

- Mi a legjobb abban, amit az interneten csinálsz?
- Miből lehet észrevenni, ha valaki nem az, akinek kiadja magát?
- Ha valami balul sül el online, kinek szólnál először?
- Mi segítene abban, hogy bátran kérj segítséget, ha valami kellemetlen történik?
- Honnan tudod eldönteni, hogy ami az interneten szembejön, az igaz-e?

Kisebbekkel (6–12 éves korban) sokszor könnyebb közös olvasmányon keresztül beszélgetést
indítani, mint direkt kérdésekkel. Jó alap ehhez például Jantek Gyöngyvér *Pisztrángok,
szevasztok!* című könyve (akár könyvtárból is kikölcsönözve), amelynek történetei és
beszélgetésindító kérdései segítenek abban, hogy később, kamaszkorban is nyíltan tudjatok
beszélni az online élményekről.

> **Szülőknek:** Az a gyerek, akit nem ellenőriznek, hanem aki mellett ott vannak, sokkal
> hamarabb szól, ha baj van. Ha ebből a fejezetből csak egy mondat marad meg, ez legyen az.

## Mit tegyél?

Egy este alatt megvan a család első digitális terve.

1. Üljetek le, és válaszoljátok meg a hat kérdést egy konkrét eszközre, játékra vagy szolgáltatásra.
2. Döntsétek el, mit védtek először – ne akarjatok mindent egyszerre megoldani.
3. Nézzétek át a három szintet: router, eszköz, alkalmazás. Csak ott állítsatok, ahol
   tényleg szükséges.
4. Végezzétek el a fenti apró beállításokat.
5. Beszéljétek át a hat kérdést a gyerekkel együtt, ne a feje fölött.
6. Írjátok össze, kik a szövetségesek: melyik szülő, tanár vagy rokon tud segíteni.
7. Jegyezzetek fel egy dátumot a naptárba: három hónap múlva nézzétek át újra a
   beállításokat.

## Gondolkodj előre

Két kérdés, amelyet már ma este átgondolhattok:

- Melyik az az egyetlen beállítás, amelyet ma este el tudtok végezni?
- Ki az a felnőtt, akit a gyerek először megkeresne, ha valami furcsa történik vele? Ha
  nem te vagy az, az nem baj – de jó tudni, kihez fordulna.

> **Tipp:** Soknak és átláthatatlannak tűnik ez az egész? Úgy érzed, ezzel nem fogsz tudni
> megbirkózni? Van egy jó hírünk: minél tovább sikerül kitolni a saját okoseszköz
> használatát, annál több időd marad felkészülni – és a gyereket is felkészíteni. Arról
> nem is beszélve, hogy az óriási digitális zajban addig is teremthetsz neki egy kis
> csöndet, mielőtt aktívan belép ebbe a világba.

## Hova fordulhatsz?

- **Kék Vonal, 116 111** – gyerekeknek és 24 év alatti fiataloknak. Ingyenes, névtelen,
  éjjel-nappal hívható; a honlapon chat és írásbeli segítség is elérhető.[^3]
- **Kék Vonal, 116 000** – felnőtteknek, akik egy gyerekért aggódnak, valamint eltűnt vagy
  bántalmazott gyerekek ügyében.[^3]
- **112** – ha valaki azonnali veszélyben van.
- **Biztonságosinternet.hu** – jogsértő, káros vagy gyerekekre veszélyes online tartalmak
  bejelentése, névtelenül is.[^6]
- **NMHH Internet Hotline** – kilenc kategóriában fogad bejelentést, köztük a kiskorúakra
  veszélyes tartalmakról.[^7]
- **NAIH (Nemzeti Adatvédelmi és Információszabadság Hatóság)** – adatvédelmi panasz
  esetén; a honlapjukon külön gyermekjogi oldal is található.[^3]
- **Az iskola:** osztályfőnök, iskolai védőnő, iskolapszichológus.

## Források

[^1]: Electronic Frontier Foundation, Surveillance Self-Defense: *Online Privacy for
    Parents and Youth*, utolsó felülvizsgálat: 2026. október 21.,
    https://ssd.eff.org/module/online-privacy-for-parents-and-youth (megtekintve:
    2026. december 4.). A fejezet szerkezete és több gondolata ebből a modulból származik,
    az EFF CC BY engedélye alapján átdolgozva. A magyar jogi és segélyvonal-részek saját
    kiegészítések.

[^2]: A GDPR 8. cikke szerint 16 éves kor alatt a szülői felügyeletet gyakorló személy
    hozzájárulása vagy engedélye kell a közvetlenül gyermekeknek kínált online
    szolgáltatásokhoz, és a szolgáltatónak észszerű erőfeszítést kell tennie ennek
    ellenőrzésére. A tagállamok 13 évig csökkenthetik a korhatárt; Magyarország nem élt
    ezzel. Magyar szöveg: https://gdpr-text.com/hu/read/article-8/ (megtekintve:
    2026. december 4.). A gyermektől gyűjtött adatok törléséről a 17. cikk (1) bekezdés f)
    pontja szól.

[^3]: Nemzeti Adatvédelmi és Információszabadság Hatóság, *Gyermekjogok* oldal:
    https://www.naih.hu/gyermekjogok (megtekintve: 2026. december 4.). A Kék Vonal adatai:
    https://kek-vonal.hu, illetve a Kék Vonal Gyermekkrízis Alapítvány 2025-ös szakmai
    beszámolója: https://kek-vonal.hu/wp-content/uploads/2026/03/2025-szakmai-beszamolo-Kek-Vonal-Gyermekkrizis-Alapitvany.pdf
    (megtekintve: 2026. december 4.).

[^4]: Európai Bizottság, *Protecting and empowering young people online*:
    https://digital-strategy.ec.europa.eu/en/policies/protecting-young-people-online
    (megtekintve: 2026. december 4.).

[^5]: ENSZ Gyermekjogi Egyezmény 12. és 16. cikk; 1997. évi XXXI. törvény a gyermekek
    védelméről és a gyámügyi igazgatásról; 2011. évi CXII. törvény az információs
    önrendelkezési jogról és az információszabadságról. A hatályos szöveg a Nemzeti
    Jogszabálytárban: https://njt.hu (megtekintve: 2026. december 4.). [TODO] A pontos
    szakaszok egyeztetése jogásszal.

[^6]: Nemzetközi Gyermekmentő Szolgálat, Biztonságosinternet.hu hotline:
    https://www.biztonsagosinternet.hu/ (megtekintve: 2026. december 4.).

[^7]: Nemzeti Média- és Hírközlési Hatóság, Internet Hotline:
    https://nmhh.hu/internethotline/ (megtekintve: 2026. december 4.).

## Hasznos eszközök és dokumentumok

- **Családi digitális terv – egy oldalas kalauz** ([PDF, nyomtatható](csaladi-digitalis-terv.pdf)): a
  hat kérdés ábrája és a teendőlista, pipálós formában. Nyomtasd ki, és tedd ki
  a hűtőre – ez vezessen végig az első estén.
- **Beépített felügyeleti eszközök** – mind ingyenesek: Android *Family Link*,
  iPhone *Képernyőidő / Szülői felügyelet*, a router szűrői. A 2. fejezet
  lépésről lépésre bemutatja a beállításukat.
- **Jelszókezelő** – a telefon beépített jelszókezelője vagy egy ingyenes, nyílt
  forráskódú app (Bitwarden, KeePassXC). Részletek a 3. fejezetben.
- **Követésblokkoló a böngészőbe** – az EFF ingyenes *Privacy Badger* kiegészítője,
  amely megakadályozza, hogy a hirdetők észrevétlenül kövessék a böngészésedet.
- **Közös olvasmány kisebbeknek (6–12 év)** – például Jantek Gyöngyvér *Pisztrángok,
  szevasztok!* című könyve, beszélgetésindító történetekkel és kérdésekkel.
- **Családi médiaszabályok lapja** – írjatok le egy A4-et arról, mi szabad és mi
  nem (eszközönként, életkoronként), és írjátok alá együtt.
- **Naptár** – a három hónap múlva esedékes felülvizsgálat időpontját jegyezzétek be ma,
  még az este folyamán.

<div class="chapter-attribution">

*A fejezet az Electronic Frontier Foundation Surveillance Self-Defense útmutatójának
„Online Privacy for Parents and Youth” modulja alapján készült, annak CC BY licence szerint
átdolgozva, magyar és uniós jogi háttérrel kiegészítve.*

</div>
