---
chapter-title: "A digitális lábnyom és a biztonságos böngészés"
summary: "Hogyan csökkentsd a rólad és a családodról elérhető online adatokat, milyen böngészőt válassz családi szemszögből, és mely beállítások és kiegészítők védenek a követéstől."
chapter: 6
part: "I"
audience: [szulo, pedagogus, serdulo-15-18]
status: draft
reading-level: 8
sources:
  - url: https://ssd.eff.org/module/how-to-manage-your-digital-footprint
    accessed: 2026-12-18
    claim: "digitális lábnyom forrásai, kockázatai (doxxolás, célzott adathalászat, zaklatás, személyazonosság-lopás), önellenőrzés, közösségi fiókok átnézése, Google Results about you"
  - url: https://privacybadger.org/
    accessed: 2026-12-18
    claim: "EFF Privacy Badger: automatikus követésblokkoló böngésző-kiegészítő és Global Privacy Control jelzés"
  - url: https://myactivity.google.com/results-about-you
    accessed: 2026-12-18
    claim: "Google Rólad szóló találatok értesítő és eltávolítási kérelem"
  - url: https://www.naih.hu/gyermekjogok
    accessed: 2026-12-18
    claim: "GDPR törlési jog (elfeledtetéshez való jog) és magyar adatvédelmi jogorvoslat"
figures:
  - figures/06-bongeszo-retegek.svg
last-review: 2026-12-18
owner: "[TODO]"
reviewer: "[TODO]"
---

# A digitális lábnyom és a biztonságos böngészés

Üsd be a saját nevedet egy keresőbe egy olyan ablakban, ahol nem vagy bejelentkezve sehová. Sokszor meglepő dolgok kerülnek elő: egy régi iskolai versenyeredmény, egy évekkel ezelőtti apróhirdetés telefonszámmal, egy nyilvános Facebook-hozzászólás vagy egy elfelejtett fórumprofil. Önmagában egyik sem tűnik vészesnek – együtt viszont meglepően pontos képet adnak rólad és a családodról.[^6-1]

Ezt nevezzük **digitális lábnyomnak**. Nem lehet teljesen eltüntetni, de néhány tudatos lépéssel és egy jól beállított böngészővel a töredékére csökkenthető.

## Mi alkotja a digitális lábnyomodat?

A rólad elérhető online adatok alapvetően három helyről származnak:[^6-1]

1. **Amit önként megosztasz:** közösségi posztok, fotók, értékelések, kommentek, apróhirdetések, iskolai vagy egyesületi listák.
2. **Amit mások gyűjtenek össze rólad (*adatbrókerek / data brokers*):** olyan cégek, amelyek nyilvános nyilvántartásokból, webáruházakból és hirdetési rendszerekből vásárolnak össze profilokat. Az Egyesült Államokban ez külön iparág; az Európai Unióban a GDPR szigorúbban korlátozza, de a reklámhálózatokon keresztül itthon is rengeteg adat gyűlik össze.
3. **A láthatatlan böngészési nyomok:** a weboldalakba ágyazott követőkódok (*trackerek*), harmadik feles sütik és ujjlenyomat-gyűjtő szkriptek, amelyek oldalról oldalra követik, mit nézel és mire keresel.

Miért számít ez egy átlagos családnak?[^6-1]

- **Célzott adathalászat (*spearphishing*):** minél több nyilvános részletet ismer egy csaló (a gyerek neve, iskolája, kedvenc játéka), annál hihetőbb átverő üzenetet tud írni.
- **Zaklatás és adatok nyilvánosságra hozatala (*doxxing*):** ha valaki össze tudja szedni a lakcímedet, telefonszámodat és a családtagjaid nevét, könnyebben tud online vagy offline zaklatni.
- **Személyazonosság-lopás és csalás:** a közösségi oldalakon megosztott részletekből (születési dátum, háziállat neve, régi iskola) sokszor a régi biztonsági kérdések is kitalálhatók.

## Húszperces ellenőrzés: mit talál rólad az internet?

A legjobb első lépés, ha megnézed, mit lát belőled egy idegen.[^6-1]

1. Nyiss egy **privát (inkognitó) ablakot** vagy egy másik böngészőt, ahol nem vagy bejelentkezve a Google-fiókodba.
2. Keress rá idézőjelben a teljes nevedre, a becenevedre, az e-mail-címedre és a telefonszámodra (pl. `"Kovács Anna"`). Nézd meg a **Képek** fület is.
3. Ha a gyerek már használ online felületeket, csináljátok meg ugyanezt az ő felhasználónevével is – együtt, nem a háta mögött.
4. Írd össze, mi az, aminek nem kellene kint lennie (régi profilok, nyilvános telefonszám, lakcím).

> **Tipp:** Ne ijedj meg, ha több találatot látsz, mint amire számítottál. Ez teljesen természetes – a cél nem a nulla találat, hanem hogy a valóban érzékeny adatok (lakcím, telefonszám, privát családi fotók) lekerüljenek.

## Adattakarítás a gyakorlatban

Az összegyűjtött listával három irányban érdemes elindulni:

- **Régi és felesleges fiókok törlése:** nézd végig a jelszókezelődet vagy a leveleződet, hol regisztráltál az elmúlt években. Amit már nem használsz, azt töröld; amit megtartasz (pl. közösségi profil), ott állítsd a láthatóságot privátra (2. fejezet).[^6-1]
- **Google „Rólad szóló találatok” (*Results about you*):** a `myactivity.google.com/results-about-you` oldalon beállíthatsz értesítést, ha a telefonszámod, e-mail-címed vagy lakcímed megjelenik a Google-keresőben, és közvetlenül kérheted a találat eltávolítását.[^6-3] Fontos tudni: ez csak a Google találati listájáról tünteti el a linket, magát az eredeti oldalt nem törli – ahhoz az oldal üzemeltetőjének kell írni.
- **GDPR törlési jog Magyarországon:** az uniós adatvédelmi rendelet (GDPR 17. cikk) alapján bármelyik európai vagy ide szolgáltató weboldaltól kérheted a személyes adataid törlését, különösen, ha gyerekről van szó (1. fejezet). Ha nem reagálnak, a NAIH-hoz fordulhatsz.[^6-4]

## A böngésző: a legfontosabb védvonalad

A legtöbb online tevékenység – keresés, tanulás, videózás, vásárlás, ügyintézés – a böngészőben történik. Ezért a böngésző megválasztása és beállítása az egyik leghatékonyabb módja a digitális lábnyom csökkentésének.

![](figures/06-bongeszo-retegek.svg)

### Böngészők összehasonlítása családi szemszögből

*(Az alábbi táblázat nem márkaajánlás, hanem tájékoztató összehasonlítás a leggyakoribb böngészőkről, családi adatvédelmi szempontból.)*

| Böngésző | Alapértelmezett követésvédelem | Családi és gyerekszempont | Kiegészítők és megjegyzések |
|------------------------------|--------------------------------------------------|--------------------------------------------------|--------------------------------------------------|
| **Firefox** (Mozilla) | Erős (*Enhanced Tracking Protection*), alapból blokkolja a legtöbb követőt és sütit. | Nonprofit háttér, nem reklámcég fejleszti; magyar nyelvű, külön profilok kezelhetők. | Továbbra is támogatja a teljes értékű **uBlock Origin** és **Privacy Badger** kiegészítőket; a telemetria kikapcsolható. |
| **Brave** (Brave Software) | Nagyon erős (*Shields*): beépített reklám-, követő- és ujjlenyomat-blokkolás. | Nincs kötelező fiók, a szinkronizáció végponttól végpontig titkosított; kevés beállítással is erős. | Chrome-bővítményeket használ; az opcionális kriptovalutás/jutalom funkciók (*Brave Rewards*) egy kattintással kikapcsolhatók. |
| **Vivaldi** (Vivaldi Tech.) | Beépített reklám- és követőblokkoló (alapból érdemes szigorúbbra állítani). | Európai (norvég) független fejlesztő, nem készít felhasználói profilt; sok beállítási lehetőség. | Chrome-bővítmények futnak rajta; kezdőknek elsőre zsúfolt lehet, de jól testre szabható. |
| **Edge** (Microsoft) | Beépített követésmegelőzés (*Kiegyensúlyozott* vagy *Szigorú* mód) és SmartScreen kártevőszűrés. | Windows alatt a *Microsoft Family Safety* szülői felügyelettel jól együttműködik. | Chrome-bővítményekkel kompatibilis; Microsoft-fiókhoz kötve adatokat gyűjt, érdemes átnézni az adatvédelmi menüt. |
| **Chrome** (Google) | Alapvető kártevő- és adathalászat-védelem (*Safe Browsing*), de gyengébb beépített követésvédelem. | Androidon és *Family Linkkel* a legkényelmesebb, de a Google reklámökoszisztémájának része. | A Manifest V3 váltás miatt a klasszikus *uBlock Origin* már nem fut rajta (helyette *uBlock Origin Lite* vagy *Privacy Badger* használható). |
| **Opera** (Opera Software) | Beépített reklám- és követőblokkoló, plusz „ingyenes VPN” funkció. | Könnyen kezelhető, de a „VPN” valójában csak böngészős proxy, nem valódi rendszerszintű VPN. | Norvég székhelyű, de kínai többségi tulajdonú vállalat; adatvédelmi szempontból a Firefox vagy a Brave átláthatóbb választás. |

**Gyakorlati tanulság:** ha a lehető legkevesebb állítgatással szeretnél erős adatvédelmet, a **Firefox** vagy a **Brave** a legjobb kiindulópont. Ha a család a *Family Link* miatt **Chrome**-ot vagy Windows miatt **Edge**-et használ, nem kell pánikolni: néhány alapbeállítással és egy követésblokkolóval azok is sokkal biztonságosabbá tehetők.

### Alapvető biztonsági beállítások minden böngészőben

Bármelyik böngészőt használod, ezt a hat pontot érdemes egyszer végignézni:

1. **Automatikus frissítés:** a böngésző a legfontosabb támadási felület – hagyd bekapcsolva a frissítéseket, és ne halogasd az újraindítást, ha kéri.
2. **Harmadik feles sütik és követésvédelem:** tiltsd le a harmadik féltől származó sütiket (*third-party cookies*), és állítsd a követésvédelmet szigorúbb fokozatra (Firefoxban *Szigorú*, Edge-ben *Szigorú*, Brave-ben *Shields* bekapcsolva).
3. **Csak HTTPS mód (*HTTPS-Only*):** kapcsold be, hogy a böngésző figyelmeztessen, ha egy oldal titkosítatlanul próbál megnyílni (5. fejezet).
4. **Titkosított DNS (*DNS over HTTPS*):** kapcsold be a böngésző biztonsági menüjében, és válassz szűrt DNS-t (pl. Quad9 vagy Cloudflare for Families – 4. fejezet).
5. **Keresőmotor:** ha kevesebb keresési profilozást szeretnél, a fő profilban átválthatsz adatvédelmi keresőre (pl. *DuckDuckGo*, *Startpage* vagy *Qwant*); gyerekeknél pedig a *SafeSearch* rögzítése a fontos (2. fejezet).
6. **Jelszavak mentése:** dönts el egyetlen helyet (jelszókezelő *vagy* böngésző), ne mentsd ugyanazokat a belépőket három különböző helyre.

### Követésvédelem és biztonsági kiegészítők

A böngésző-kiegészítők (*bővítmények / pluginok*) sokat segítenek, de csak akkor, ha keveset és megbízhatót telepítesz.

- **EFF Privacy Badger:** az Electronic Frontier Foundation ingyenes, nyílt forráskódú kiegészítője. Nem kézi listákból dolgozik, hanem automatikusan felismeri és blokkolja a láthatatlan követőket, ráadásul elküldi a *Global Privacy Control* (GPC) jelzést is, amely jelzi a weboldalaknak, hogy nem járulsz hozzá az adataid továbbadásához.[^6-1] [^6-2]
- **uBlock Origin** (Firefoxon) / **uBlock Origin Lite** (Chrome-on, Edge-en): hatékony, nyílt forráskódú reklám- és kártevő-hirdetés blokkoló. Különösen gyerekeknél hasznos, mert a hamis „Letöltés!” gombok és átverős felugró ablakok nagy részét eltünteti. *(A Brave böngészőben ez beépítve működik, oda külön nem szükséges.)*
- **A jelszókezelőd bővítménye** (ha külön jelszókezelőt használsz – 3. fejezet).

> **Figyelem:** Ne telepíts tízféle „biztonsági” vagy „kuponkereső” kiegészítőt. Minden bővítmény látja a meglátogatott oldalakat, a rosszindulatú vagy felvásárolt kiegészítők pedig maguk is adatot lophatnak. Maradj 2–3 ismert, nyílt forráskódú bővítménynél, és félévente töröld, amit nem használsz.

## Külön profilok és az inkognitó mód tévhite

Ha egy számítógépet több családtag használ, **hozz létre külön böngészőprofilt** a szülőknek és a gyerekeknek (még jobb, ha külön operációs rendszeres felhasználói fiókjuk is van). Így a gyerek nem fér hozzá véletlenül a szülő bejelentkezett banki, munkahelyi vagy levelezőfiókjához, és a böngészési előzmények sem keverednek össze.

> **Gyakori hiba:** Sokan azt hiszik, az **inkognitó (privát) ablak** láthatatlanná tesz az interneten. Valójában csak annyit csinál, hogy bezárás után nem menti el az előzményeket és a sütiket a saját gépedre. Az internetszolgáltató, az iskolai vagy munkahelyi hálózat, illetve a meglátogatott weboldal ugyanúgy látja a forgalmat.

## Hosszú távú szokások a kisebb lábnyomért

- **Külön e-mail-cím a regisztrációknak:** használj egy elsődleges e-mailt a banknak, hivataloknak és családnak, és egy másodikat (vagy **e-mail-aliasokat**, pl. Apple *E-mail-cím elrejtése*, Proton Pass / SimpleLogin) a webshopoknak és hírleveleknek. Ha egy bolt feltörése után spam érkezik, pontosan tudni fogod, honnan szivárgott ki.
- **Kevesebb nyilvános adat a profilokban:** ne add meg a pontos születési dátumodat, lakcímedet vagy telefonszámodat ott, ahol nem kötelező.
- **Alapbiztonság előbb:** a lábnyom-csökkentés csak akkor ér igazán sokat, ha a fontos fiókjaid egyedi jelszóval és kétfaktoros bejelentkezéssel védettek (3. fejezet).[^6-1]

## Mit tegyél?

Egy délután alatt látványosan csökkentheted a család digitális lábnyomát:

1. **Keress rá a saját nevedre** (és a gyerek felhasználónevére) egy privát böngészőablakban, és írd össze, mit érdemes eltávolítani.
2. **Állítsd be a Google „Rólad szóló találatok” értesítőjét**, és kérj eltávolítást, ha lakcím vagy telefonszám bukkan fel.
3. **Törölj legalább három régi, nem használt fiókot**, a megmaradt közösségi profilokat pedig állítsd privátra.
4. **Válassz tudatosan böngészőt** (pl. Firefox vagy Brave, vagy állítsd be szigorúbbra a meglévő Chrome-ot/Edge-et).
5. **Kapcsold be a böngésző alapvédelmeit:** automatikus frissítés, harmadik feles sütik tiltása, Csak HTTPS mód és titkosított DNS.
6. **Telepíts 1–2 megbízható kiegészítőt** (pl. EFF *Privacy Badger* és/vagy *uBlock Origin / Lite*), a felesleges bővítményeket pedig töröld.
7. **Válaszd szét a profilokat** a közös családi számítógépen, hogy a gyerek ne a szülői fiókban böngésszen.

## Források

[^6-1]: Electronic Frontier Foundation, Surveillance Self-Defense: *How to: Manage Your
    Digital Footprint*, utolsó felülvizsgálat: 2025. május 16.,
    https://ssd.eff.org/module/how-to-manage-your-digital-footprint (megtekintve:
    2026. december 18.). A fejezet digitális lábnyomról, önellenőrzésről, adatbrókerekről
    és fióktakarításról szóló részei ebből a modulból származnak, az EFF CC BY engedélye
    alapján átdolgozva.

[^6-2]: Electronic Frontier Foundation, *Privacy Badger*: https://privacybadger.org/
    (megtekintve: 2026. december 18.).

[^6-3]: Google, *Results about you (Rólad szóló találatok)*:
    https://myactivity.google.com/results-about-you (megtekintve: 2026. december 18.).

[^6-4]: Nemzeti Adatvédelmi és Információszabadság Hatóság (NAIH), *Gyermekjogok* és
    GDPR 17. cikk (törléshez való jog): https://www.naih.hu/gyermekjogok (megtekintve:
    2026. december 18.).

<div class="chapter-attribution">

*A fejezet digitális lábnyommal foglalkozó részei az Electronic Frontier Foundation
Surveillance Self-Defense útmutatójának „How to: Manage Your Digital Footprint” modulja
alapján készültek, annak CC BY licence szerint átdolgozva, családi böngésző-összehasonlítással
és magyar/uniós adatvédelmi gyakorlattal kiegészítve.*

</div>
