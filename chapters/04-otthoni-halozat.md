---
chapter-title: "Az otthoni hálózat biztonsága"
summary: "A routertől a vendéghálózatig: hogyan állítsd be biztonságosan a Wi-Fi-t, az okoseszközöket, a DNS-szűrést és a gyerekek otthoni hálózatát."
chapter: 4
part: "I"
audience: [szulo, pedagogus, serdulo-15-18]
status: draft
reading-level: 8
sources:
  - url: https://www.cisa.gov/resources-tools/resources/securing-your-home-network
    accessed: 2026-12-16
    claim: "otthoni hálózat biztonsági alapelvei: router admin jelszó, firmware-frissítés, WPA2/WPA3, vendéghálózat, IoT-elkülönítés"
  - url: https://www.quad9.net/
    accessed: 2026-12-16
    claim: "ingyenes, kártevőket és adathalász oldalakat blokkoló nyilvános DNS-szolgáltatás"
  - url: https://developers.cloudflare.com/1.1.1.1/setup/
    accessed: 2026-12-16
    claim: "Cloudflare 1.1.1.1 for Families: kártevő- és felnőtt-tartalom-szűrő DNS-címek"
  - url: https://ssd.eff.org/module/online-privacy-for-parents-and-youth
    accessed: 2026-12-16
    claim: "a router-szintű szűrés korlátai (mobilnet, véletlen MAC-címek) és a beszélgetés elsődlegessége"
figures:
  - figures/04-otthoni-halozat.svg
last-review: 2026-12-16
owner: "[TODO]"
reviewer: "[TODO]"
---

# Az otthoni hálózat biztonsága

Egy átlagos lakásban ma már nem csak két telefon és egy laptop lóg az interneten. Ugyanarra a Wi-Fi-re csatlakozik az okostévé, a robotporszívó, a játékkonzol, néhány okosizzó, a kamerás kapucsengő – és hétvégén a vendégek telefonjai is. Ha mindez egyetlen közös hálózaton van, egyetlen elavult, sosem frissített kütyü is kockázatot jelenthet a családi gépekre.

Nem kell hálózati mérnöknek lenned ahhoz, hogy rendet tegyél. Egy óra alatt megvan a legtöbb alapbeállítás, és onnantól sokkal nyugodtabban működik minden.

## Hogyan épül fel az otthoni hálózat?

Mielőtt belépsz a router menüjébe, érdemes tisztázni hat alapfogalmat – ezekkel fogsz találkozni a beállításokban.

| Fogalom | Rövid leírás |
|------------------------------|----------------------------------------------------------------------|
| **Router** | Az otthoni hálózat kapuőre: összeköti a lakás eszközeit az internettel, és szabályozza, mi mehet be és ki. |
| **Switch (hálózati elosztó)** | Egyszerű doboz, amely egyetlen hálózati kábelből több vezetékes csatlakozót csinál – például a tévéhez és az asztali géphez. |
| **Wi-Fi (SSID)** | A vezeték nélküli hálózat és annak látható neve (SSID). Egy modern router több külön Wi-Fi nevet is tud sugározni. |
| **IP-cím** | Az egyes eszközök „házszáma” a hálózaton, amely alapján a router tudja, kinek küldje az adatokat. |
| **DNS (névfeloldó)** | Az internet telefonkönyve: a webcímeket (pl. `normaklub.hu`) alakítja át számokká. Itt lehet a legkönnyebben kártékony vagy nem kívánt oldalakat szűrni. |
| **IoT (okoseszközök)** | Minden internetre kötött „kütyü” a telefonokon és számítógépeken kívül: okostévé, érzékelők, kamerák, okoskonnektor, robotporszívó. |

![](figures/04-otthoni-halozat.svg)

A cél az, hogy ne egyetlen nagy „közös szobába” engedj be minden eszközt, hanem válaszd szét, aminek nem kell egymást látnia.[^4-1]

## A router: az otthon kapuőre

A router a hálózat legfontosabb darabja. Ha ezt jól állítod be, az egész lakás védettebb lesz.[^4-1]

- **Cseréld le a gyári admin jelszót.** A router alján lévő matricán sokszor gyári belépési adat szerepel (vagy a hírhedt `admin / admin`). Használj erős, egyedi jelmondatot (lásd a 3. fejezetet), és mentsd el a jelszókezelőbe.
- **Kapcsold be a firmware-frissítést.** A router belső szoftvere (*firmware*) ugyanúgy kap biztonsági javításokat, mint a telefonod. Ha van automatikus frissítés, kapcsold be; ha nincs, negyedévente nézz rá.
- **Kapcsold ki a felesleges kiskapukat:**
  - **Távoli kezelés** (*Remote Management*): kívülről, az internet felől ne lehessen belépni a routeredbe.
  - **WPS:** a gombnyomásos csatlakozás kényelmes, de régóta ismert gyenge pont – érdemes kikapcsolni.
  - **UPnP:** lehetővé teszi, hogy bármelyik belső eszköz önállóan nyisson portokat az internet felé. Ha egy játékkonzol kifejezetten nem igényli, jobb kikapcsolva tartani.
- **Tűzfal (*firewall*):** a legtöbb routerben alapból be van kapcsolva – ellenőrizd, hogy így is maradt-e.

> **Gyakori hiba:** A szolgáltatótól kapott routerhez sokan sosem nyúlnak hozzá, mert „működik”. Ha a szolgáltatói eszköz menüje túlságosan korlátozott vagy elavult, érdemes megkérdezni a szolgáltatót, van-e újabb modell, vagy saját routert kötni mögé (a szolgáltatói dobozt *bridge* módba állítva).

### Milyen routert érdemes választani?

Ha a szolgáltatótól kapott router elavult, vagy nem tud külön vendég- és IoT-hálózatot kezelni, már egy középkategóriás, 20–40 ezer forintos saját router is látványos előrelépés. Nem kell a legdrágább csúcsmodell – ezekre az alapfunkciókra figyelj vásárláskor:

- **WPA3 és legalább Wi-Fi 6 támogatás.** Ez ma a biztonságos és időtálló alap.
- **Beépített vendég- és IoT-hálózat.** Sok modern otthoni routerben már két külön kapcsolóval létrehozható a vendéghálózat és egy elszigetelt, 2,4 GHz-es IoT-hálózat – nem kell hozzá kézzel *VLAN*-t állítgatni.
- **Rendszeres, automatikus firmware-frissítés.** Olyan, Magyarországon is elterjedt, hazai támogatással rendelkező gyártót válassz, amely több éven át ad biztonsági javításokat (például **TP-Link**, **ASUS** vagy **Netgear** – a lényeg nem a márka, hanem az aktív frissítési támogatás).
- **Alapfunkciók havi díj nélkül.** Vásárlás előtt nézd meg, hogy a vendéghálózat, az eszközlista és az egyszerű Wi-Fi-időzítés előfizetés nélkül is működik-e. Több gyártó a szülői felügyelet egy részét fizetős csomagba teszi.
- **Nagyobb lakáshoz vagy több szinthez: mesh rendszer.** Egy két-három egységből álló *mesh* szett megbízhatóbb, mint az olcsó fali jelerősítők, és az egész lakásban egyetlen felületen kezeli a külön hálózatokat.

**Érdemes telefonos alkalmazással kezelhető routert venni?**

A legtöbb családnak **igen.** Egy jól átlátható telefonos alkalmazásban sokkal valószínűbb, hogy tényleg ránézel a csatlakoztatott eszközökre, elindítod a frissítést, vagy egy érintéssel ki- és bekapcsolod a vendéghálózatot, mint egy bonyolult böngészős menüben.

Egy dologra viszont figyelj: a telefonos alkalmazás általában gyártói felhőfiókon keresztül működik. Ezért ahhoz a fiókhoz **mindenképp állíts be egyedi, erős jelszót és kétfaktoros bejelentkezést** (lásd a 3. fejezetet). Ha pedig egyáltalán nem szeretnél felhős elérést, sok routerben a telefonos felhőkapcsolat kikapcsolható, és a készülék kizárólag otthonról, böngészőből is kezelhető.

## A Wi-Fi beállításai

A vezeték nélküli hálózatot a szomszédok és az utcáról elhaladók is látják, ezért itt a titkosítás és a jelszó a legfontosabb.[^4-1]

- **Titkosítás:** állítsd **WPA3** vagy **WPA2/WPA3 vegyes** módra. A régi WEP és sima WPA már feltörhető, azokat ne használd.
- **Erős Wi-Fi-jelszó:** a gyári, matricáról leolvasható jelszó helyett adj meg egy hosszú, legalább 16–20 karakteres jelmondatot (például négy–öt véletlen szóból).
- **Hálózatnév (SSID):** ne szerepeljen benne a családneved, a lakcímed vagy a router pontos típusa (tehát ne `KovacsCsalad_TPLink_3em` legyen, hanem valami semleges).
- **Frekvenciasávok:** a 2,4 GHz messzebbre elér (az okosizzók és érzékelők általában ezt kérik), az 5 GHz gyorsabb és kevésbé zsúfolt. A legtöbb mai router automatikusan kezeli mindkettőt.

### Elhelyezés és Wi-Fi-csatornák társasházban

A legjobb router is gyengén teljesít, ha rossz helyre kerül:

- **Hová tedd a routert?** Lehetőleg a lakás közepére, **szabadon és magasabbra** (például egy polc tetejére). Ne zárd be szekrénybe, ne tedd a padlóra, a tévé mögé vagy a fém elektromos elosztódobozba. A vasbeton fal, a nagy tükör, a mikrohullámú sütő és az akvárium erősen gyengíti a jelet.
- **Társasházban sok a szomszédos Wi-Fi:** a 2,4 GHz-es sávban csak három egymást nem átfedő csatorna létezik: az **1-es, a 6-os és a 11-es**. Ha kézzel állítod, kizárólag ezek közül válaszd a legkevésbé zsúfoltat – a köztes csatornákon mindkét szomszédos sáv zavarni fog.
- **Gyors mérés:** az automatikus csatornaválasztás (*Auto*) sokszor elég, de ha akadozik a net, egy ingyenes telefonos Wi-Fi-elemző alkalmazással (pl. *WiFiman* vagy Androidon *WiFi Analyzer*) két perc alatt látható, melyik csatorna szabadabb.
- **Használd az 5 GHz-et:** a telefonok és laptopok számára az 5 GHz-es (vagy 6 GHz-es) sáv társasházban sokkal tisztább, mert több benne a csatorna, és a falak jobban megfogják a szomszédok jelét.

## Vezetékes hálózat és switch

Amit nem viszel magaddal szobáról szobára – asztali számítógép, munkalaptop dokkolóval, okostévé, játékkonzol –, azt érdemes hálózati kábellel (*Ethernet*) bekötni.

Miért jó ez?

- **Gyorsabb és stabilabb**, nem szakad meg a videóhívás vagy a letöltés.
- **Tehermentesíti a Wi-Fi-t** a telefonok és tabletek számára.
- **Kevésbé támadható rádiós úton**, hiszen a kábelhez fizikai hozzáférés kell.

Ha kevés a csatlakozó a router hátulján, egy olcsó, nem menedzselt **switch** (*hálózati elosztó*) bőven elég egy átlagos családnak: csak bedugod a routerből jövő kábelt, és máris van 5–8 új csatlakozód, külön beállítás nélkül. A fejlettebb, menedzselt switchek és a *VLAN*-ok (virtuális alhálózatok) csak akkor kellenek, ha kifejezetten sok hálózati szegmenst akarsz finoman elválasztani.

## Okoseszközök (IoT), okostévék és játékkonzolok

Az okoseszközök (érzékelők, okosizzók, robotporszívó, kamerák, okosóra-bázisok) közös gyenge pontja, hogy a gyártók sokszor csak 1–2 évig frissítik őket, utána pedig védtelenül maradnak a hálózaton.[^4-1]

Négy alapszabály, amely szinte minden kütyüre igaz:

1. **Tedd őket külön hálózatra.** Ha a routered támogatja a vendéghálózatot vagy külön IoT Wi-Fi-t, az érzékelőket, okosizzókat és kamerákat oda kösd. Így ha egy olcsó eszköz megsérül, nem fér hozzá a családi laptopokhoz.
2. **Gyártói fiók és kétfaktoros bejelentkezés.** Ha egy kamera vagy okosotthon-központ saját alkalmazást használ, adj neki egyedi jelszót, és kapcsold be a kétfaktoros bejelentkezést (lásd a 3. fejezetet).
3. **Adatgyűjtés és mikrofonok.** Az okostévék alapértelmezetten sokszor figyelik, mit nézel (*ACR – automatikus tartalomfelismerés*). A tévé adatvédelmi menüjében kapcsold ki a nézési szokások megosztását és a célzott hirdetéseket. A kamerák és okoshangszórók mikrofonját pedig ott tartsd bekapcsolva, ahol tényleg használod.
4. **Játékkonzolok (PlayStation, Xbox, Nintendo Switch).** Mindhárom rendszerben van beépített családi és gyerekfiók. Kapcsold ki a vásárlást jelszó/PIN nélkül, korlátozd az idegenekkel való hangchatet, és a böngészőt se hagyd nyitva felügyelet nélkül.

> **Figyelem:** Ha egy ismeretlen márkájú, nagyon olcsó beltéri kamera csak akkor működik, ha külföldi felhőbe tölti a képet, és nem ad biztonsági frissítéseket, inkább ne tedd hálószobába vagy gyerekszobába.

## Biztonságos DNS beállítása

Amikor beírsz egy webcímet, az eszközöd először egy DNS-szervertől kérdezi meg, hol található az oldal. Alapértelmezésben ez az internetszolgáltatód szervere – de egyetlen beállítással átválthatsz biztonságosabb, szűrt DNS-re a routerben, így **az otthoni hálózat minden eszköze automatikusan védett lesz**.

Milyen ingyenes, megbízható megoldások léteznek? *(Az alábbiak nem márkaajánlások, csak elterjedt, ingyenesen is használható példák.)*

- **Kártevők és adathalászat ellen:**
  - **Quad9** (`9.9.9.9` és `149.112.112.112`) – nonprofit, svájci hátterű szolgáltatás, blokkolja az ismert kártevőket és adathalász oldalakat, nem tárol felhasználói profilt.[^4-2]
- **Kártevők + felnőtteknek szóló tartalmak szűrése (családoknak):**
  - **Cloudflare for Families** (`1.1.1.3` és `1.0.0.3`) – a kártevők mellett a felnőtteknek szóló oldalakat is szűri.[^4-3]
  - **Testre szabható szűrők (pl. NextDNS, AdGuard DNS):** ingyenes csomagban is finoman állíthatók (reklámblokkolás, közösségi média időzítés, SafeSearch kikényszerítése).

A telefonokon és böngészőkben külön is bekapcsolható a **titkosított DNS** (*DNS over HTTPS – DoH* vagy *Private DNS* Androidon). Ez azért hasznos, mert akkor is működik, amikor a gyerek elmegy otthonról, és mobilnetre vagy nyilvános Wi-Fi-re csatlakozik.

## Vendéghálózat: biztonságos hozzáférés vendégeknek

Amikor rokonok, barátok vagy a gyerek osztálytársai átjönnek, természetes, hogy kérik a Wi-Fi-jelszót. Nem kell megadni a fő hálózat jelszavát: erre való a **vendéghálózat** (*Guest Wi-Fi*).[^4-1]

- **Elkülönítés (*client isolation*):** a vendéghálózatra csatlakozó eszközök csak az internetet érik el – nem látják a családi számítógépeket, a megosztott mappákat, a nyomtatót és a router admin felületét sem.
- **Külön, egyszerűbb jelszó:** nyomtathatsz belőle egy kis **QR-kódot** a nappaliba vagy az előszobába, így nem kell betűzni, és néhány havonta egy mozdulattal lecserélheted.
- Ha a vendéghálózatot csak alkalomszerűen használjátok, a router alkalmazásából egy érintéssel ki- és bekapcsolható.

## Hálózat beállítása gyerekeknek

A gyerekek eszközeit általában a fő hálózaton érdemes tartani (vagy ha a routered támogat külön gyerekprofilt, abban a csoportban), és két egyszerű réteget adni hozzá:

1. **Szűrt DNS** a routeren (vagy kifejezetten a gyerek eszközén, *Private DNS* beállítással), amely megfogja a kártevőket és a felnőtteknek szóló oldalak nagy részét.
2. **Időbeosztás (esti szünet):** sok modern router alkalmazásában eszközönként beállítható, hogy este (például 21:00 vagy 22:00 után) szüneteljen a Wi-Fi a gyerek telefonján vagy konzolján. Ez különösen hasznos alvásvédelmi lépés – de mindig beszéljétek meg előre, ne meglepetésként kapcsoljon ki a net.

> **Szülőknek:** A hálózati szűrésnek két komoly korlátja van, amelyet már az 1. fejezetben is említettünk: a mobilnetre nem hat, és a telefonok véletlenszerű hálózati címe (*MAC-cím*) miatt a router időnként elveszíti, melyik eszköz kié.[^4-4] Ezért a router nem helyettesíti az eszközszintű beállításokat (Family Link, Képernyőidő) és a közös megállapodást.

## Ha valami gyanús: gyors ellenőrzés

Negyedévente egyszer szánj öt percet a router alkalmazására:

- **Nézd meg a csatlakoztatott eszközök listáját.** Minden eszközt felismersz? Érdemes a családi készülékeket átnevezni a listában (pl. `Apa telefon`, `Nappali TV`), így rögtön feltűnik, ha ismeretlen eszköz jelenik meg.
- **Ellenőrizd a firmware-t:** van-e új biztonsági frissítés?
- Ha ismeretlen eszközt látsz, tiltsd le a routerben, és **cseréld le a Wi-Fi-jelszót**.

## Mit tegyél?

Egy óra alatt rendbe teheted az otthoni hálózatot:

1. **Lépj be a routerbe**, és cseréld le a gyári admin jelszót egy erős, egyedi jelmondatra.
2. **Frissítsd a router firmware-jét**, és kapcsold be az automatikus frissítést, ha elérhető.
3. **Kapcsold ki a távoli kezelést, a WPS-t és a felesleges UPnP-t.**
4. **Állítsd a Wi-Fi-t WPA2/WPA3 titkosításra**, adj neki semleges nevet és erős jelmondatot.
5. **Kapcsold be a vendéghálózatot**, és költöztesd át oda a vendégek eszközeit, valamint az okosotthon-kütyüket (érzékelők, okosizzók, kamerák).
6. **Állíts be biztonságos DNS-t** a routeren (például Quad9 vagy Cloudflare for Families).
7. **Nézd át a csatlakoztatott eszközök listáját**, és az okostévé, illetve a játékkonzol adatvédelmi és gyerekfiók-beállításait.

## Források

[^4-1]: Cybersecurity and Infrastructure Security Agency (CISA), *Securing Your Home
    Network*: https://www.cisa.gov/resources-tools/resources/securing-your-home-network
    (megtekintve: 2026. december 16.).

[^4-2]: Quad9, *Security and Privacy DNS*: https://www.quad9.net/ (megtekintve:
    2026. december 16.).

[^4-3]: Cloudflare Docs, *1.1.1.1 for Families – Setup*:
    https://developers.cloudflare.com/1.1.1.1/setup/ (megtekintve: 2026. december 16.).

[^4-4]: Electronic Frontier Foundation, Surveillance Self-Defense: *Online Privacy for
    Parents and Youth*, utolsó felülvizsgálat: 2026. október 21.,
    https://ssd.eff.org/module/online-privacy-for-parents-and-youth (megtekintve:
    2026. december 16.).
