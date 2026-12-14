---
chapter-title: "Jelszavak és biztonságos bejelentkezés"
summary: "Hogyan készíts erős jelszót és jelmondatot, mire jó a jelszókezelő, a kétfaktoros bejelentkezés, a jelszókulcs és a biometria – és hol vannak a korlátaik."
chapter: 3
part: "I"
audience: [szulo, pedagogus, gyerek-11-14, serdulo-15-18]
status: draft
reading-level: 8
sources:
  - url: https://ssd.eff.org/module/creating-strong-passwords
    accessed: 2026-12-14
    claim: "a fejezet gerince: jelszó-újrahasználat veszélye, jelszókezelők, dobókockás jelmondat (Diceware), biztonsági kérdések, kétfaktoros bejelentkezés, helyreállító kódok, kényszerített feloldás"
  - url: https://www.eff.org/dice
    accessed: 2026-12-14
    claim: "EFF szójegyzék és dobókockás jelmondatkészítés"
  - url: https://fidoalliance.org/passkeys/
    accessed: 2026-12-14
    claim: "jelszókulcsok (passkey) működése: nyilvános kulcsú hitelesítés, adathalászat elleni védelem"
  - url: https://pages.nist.gov/800-63-4/sp800-63b.html
    accessed: 2026-12-14
    claim: "korszerű jelszó- és hitelesítési ajánlások: hosszúság a bonyolult szabályok helyett, nem kötelező időszakos jelszócsere"
  - url: https://correcthorse.pw
    accessed: 2026-12-14
    claim: "nyílt forráskódú, böngészőben futó véletlen jelmondat-generátor (window.crypto.getRandomValues, 2048–8192 szavas lista, 5–6 szó ajánlás) és xkcd #936 magyarázat"
figures:
  - figures/03-jelszo-erosseg.svg
last-review: 2026-12-14
owner: "[TODO]"
reviewer: "[TODO]"
---

# Jelszavak és biztonságos bejelentkezés

Sokan évek óta ugyanazt a jelszót használják a levélfiókjukhoz, a webáruházakhoz és a közösségi oldalakhoz – legfeljebb a végére tesznek egy számot vagy felkiáltójelet. Kényelmes, amíg egyetlen kisebb weboldalról ki nem szivárognak az adatok. Onnantól a támadók automatikusan kipróbálják ugyanazt az e-mail-cím és jelszó párost a bankodnál, a leveleződnél és minden más fiókodnál.[^3-1]

A megoldás nem az, hogy fejből megjegyzel ötven bonyolult jelszót. Hanem az, hogy rendszert építesz: külön jelszót minden fiókhoz, a legfontosabbaknál pedig még egy védelmi réteget.

## Miért veszélyes ugyanazt a jelszót használni?

Ha egy weboldalt feltörnek, a kiszivárgott belépési adatok gyakran nyilvános adatbázisokba kerülnek. Egy támadónak nem kell kitalálnia a jelszavadat: elég, ha egy programmal végigpróbálja a régi szivárgásokból származó jelszavaidat a nagyobb szolgáltatásoknál.[^3-1]

Ezért két szabály mindennél fontosabb:

1. **Minden fiókhoz külön jelszó tartozzon.** Ha az egyik oldal sérül, a többi fiókod biztonságban marad.
2. **A hosszúság többet számít, mint a trükkös karakterek.** Egy hosszú, véletlenszerű jelszót vagy jelmondatot sokkal nehezebb feltörni, mint egy rövidet, amelyben az `a` betűt `@`-ra cserélted.[^3-1] [^3-4]

> **Gyakori hiba:** A rendszeres, „háromhavonta kötelező” jelszócsere. Ha túl gyakran kell új jelszót kitalálnod, könnyen gyengébb, kiszámítható változatokat választasz (`Tavaszi2026!`, `Nyari2026!`). Jelszót akkor érdemes cserélni, ha gyanús belépést látsz, adatszivárgásról kapsz hírt, vagy korábban több helyen használtad ugyanazt.[^3-4]

## Jelszókezelő: az egyetlen reális megoldás

Az emberi memória nem arra való, hogy több tucat véletlenszerű jelszót tároljon. Erre való a **jelszókezelő** (*password manager*): egy program, amely erős, egyedi jelszavakat készít helyetted, biztonságosan tárolja őket, és egyetlen **mesterjelszóval** (*master password*) nyitható.[^3-1]

Mit tud egy jó jelszókezelő?

- Olyan véletlenszerű jelszavakat generál, amelyeket sem ember, sem program nem talál ki könnyen.
- Megjegyzi a belépési adataidat és a biztonsági kérdésekre adott válaszaidat is.
- Szinkronizálja a fiókjaidat a telefonod és a számítógéped között.
- Figyelmeztet, ha ugyanazt a jelszót több helyen használod, és sok esetben csak a valódi weboldalon tölti ki automatikusan az adatokat – ez az adathalászat ellen is véd.

Nem kell fizetős szolgáltatással kezdeni. Az Apple eszközök beépített **Jelszavak** alkalmazása, a Google jelszókezelője, vagy a nyílt forráskódú, ingyenesen is használható **Bitwarden** és **KeePassXC** a legtöbb családnak bőven elég. Több jelszókezelőben családi megosztás is van, így a közös fiókok (például a streaming vagy a router belépője) egy helyen, biztonságosan megoszthatók.

Fontos ugyanakkor látni a korlátait is:[^3-1]

- **Egyetlen kulcs nyit mindent.** Ezért a mesterjelszónak különösen erősnek kell lennie, és érdemes kétfaktoros bejelentkezéssel is védeni.
- **Az eszköz tisztasága továbbra is számít.** Ha egy kártevő program (*malware*) vagy kémprogram kerül a gépedre, az figyelheti, mit gépelsz be – ezért a rendszerfrissítéseket ne halogasd.

> **Tipp:** Ha egy családtag – például egy nagyszülő – idegenkedik a jelszókezelőtől, egy egyszerű, papír alapú jelszófüzet is működhet, ha biztonságos helyen tartja otthon. Még mindig sokkal jobb különböző, erős jelszavakat füzetbe írni, mint mindenhol ugyanazt a gyenge jelszót használni.[^3-1]

## Hogyan készíts erős jelmondatot?

Akkor is marad néhány jelszó, amelyet fejből kell tudnod:[^3-1]

- a telefonod és a számítógéped feloldó kódja vagy jelszava;
- a teljes lemeztitkosítás jelszava (ha be van kapcsolva);
- a jelszókezelőd mesterjelszava;
- az elsődleges e-mail-fiókod jelszava (mert ide érkeznek a jelszó-visszaállító levelek).

Az emberek rosszak abban, hogy valóban véletlenszerű dolgokat találjanak ki: akaratlanul is születési dátumokat, kedvenc szavakat, megszokott mintákat használunk.[^3-1]

Erre találták ki a **jelmondatot** (*passphrase*): négy–hat teljesen véletlenszerű, egymáshoz nem kapcsolódó szó egymás után, például szóközökkel vagy kötőjelekkel elválasztva. Az EFF ajánlása szerint a mesterjelszóhoz és a lemeztitkosításhoz legalább **hat véletlen szó** érdemes.[^3-1]

![](figures/03-jelszo-erosseg.svg)

A szavakat nem fejből kell kitalálni, mert úgy megint könnyen kiszámítható lesz. A legtöbb jelszókezelő tud véletlen jelmondatot generálni, de akár dobókockával és szójegyzékkel (*Diceware*) is készíthetsz egyet otthon – gyerekekkel kifejezetten jó közös játék, amelyből egyből érthető, miért erős a véletlenszerűség.[^3-2] Ha online eszközt próbálnál ki, a nyílt forráskódú **correcthorse.pw** jó példa: reklám és követés nélkül, helyben a böngésződben, kriptográfiailag biztonságos véletlenszám-generátorral válogat 2 048–8 192 szavas listából (ott is 5–6 szót érdemes választani).[^3-5] A legfontosabb mesterjelszavadat viszont a biztonság kedvéért inkább offline (jelszókezelővel vagy dobókockával) készítsd el.

Például: `bicikli-kandalló-térkép-cseresznye-híd-lámpa` sokkal erősebb és könnyebben megjegyezhető, mint a `M@ci2015!`.

Próbáld ki itt helyben – a generátor a böngésződben, internetkapcsolat nélkül működik:

<div id="passphrase-generator"></div>

## A „biztonsági kérdések” csapdája

Több weboldal még mindig kér „biztonsági kérdéseket” a fiók helyreállításához: *Mi volt az első háziállatod neve? Melyik általános iskolába jártál? Mi édesanyád leánykori neve?*

Ezekkel az a gond, hogy az őszinte válaszok nagy része nyilvánosan kideríthető – közösségi oldalakról, családi posztokból vagy régi osztályképekből.[^3-1]

A megoldás egyszerű: **ne adj valódi választ.** Írj be egy véletlenszerű, kitalált szót vagy jelszókezelővel generált karaktersort, és mentsd el a jelszókezelődbe az adott fiókhoz.[^3-1] Az sem baj, ha az „első háziállatod neve” egy értelmetlen szópár – a lényeg, hogy ne legyen kitalálható, és sehol máshol ne használd ugyanazt.

## Kétfaktoros bejelentkezés (2FA)

Egy erős, egyedi jelszó sokat ér, de a legfontosabb fiókoknál – e-mail, bank, Apple- vagy Google-fiók, közösségi oldalak, jelszókezelő – érdemes bekapcsolni a **kétfaktoros bejelentkezést** (*two-factor authentication*, röviden 2FA).[^3-1]

Ez azt jelenti, hogy a belépéshez két dolog kell: valami, amit **tudsz** (a jelszavad), és valami, ami **nálad van** (például a telefonodon futó hitelesítő alkalmazás vagy egy fizikai biztonsági kulcs). Ha valaki megszerzi a jelszavadat, a második tényező nélkül nem tud belépni.

| Módszer | Hogyan működik? | Mire figyelj? |
|------------------------------|----------------------------------------------------------------------|----------------------------------------------------------------------|
| **SMS-kód** | Belépéskor szöveges üzenetben kapsz egy egyszeri kódot. | Jobb, mint a semmi, de támadók átirányíthatják vagy megszerezhetik a telefonszámot (SIM-csere). Ha van más opció, válassz erősebbet.[^3-1] |
| **Hitelesítő alkalmazás** | Egy app (pl. a jelszókezelődbe építve, vagy külön app, mint az Aegis, Ente Auth, Google Authenticator) 30 másodpercenként új kódot generál, internet nélkül is. | Jó, megbízható választás a mindennapokban. Nézd meg, van-e végponttól végpontig titkosított biztonsági mentése.[^3-1] |
| **Hardveres biztonsági kulcs** | Külön USB-s vagy NFC-s kis eszköz (pl. YubiKey), amelyet megérintesz belépéskor. | A legerősebb védelem, adathalászat ellen is véd. Érdemes belőle kettőt tartani (egy tartalékot otthon).[^3-1] |
| **Egyszer használatos helyreállító kódok** | A szolgáltatás előre ad egy listát 6–10 egyszeri kódról, amelyeket kinyomtathatsz és eltehetsz. | Akkor ment meg, ha elveszik vagy elromlik a telefonod. Minden kód csak egyszer működik.[^3-1] |

> **Figyelem:** Ha elveszíted a telefonodat, és nincs sem biztonsági mentésed a hitelesítő alkalmazásról, sem elmentett helyreállító kódod, végleg kizárhatod magad a saját fiókodból.[^3-1] A helyreállító kódokat nyomtasd ki és tedd biztonságos helyre otthon, vagy ellenőrizd, hogy a hitelesítő appod biztonsági mentése jelszóval védett, végponttól végpontig titkosított-e.

## Jelszókulcsok (*passkey*)

A **jelszókulcs** (*passkey*) a jelszavak modernebb utódja. Egyre több nagy szolgáltatás – Google, Apple, Microsoft, Amazon, TikTok, több bank és webshop – már támogatja.[^3-3]

Lényege, hogy nincs mit megjegyezni, begépelni vagy elrontani. A készüléked (vagy a jelszókezelőd) egy titkos kulcspárt hoz létre: a nyilvános rész a weboldalnál van, a privát kulcs pedig nálad marad. Belépéskor a telefonod vagy a számítógéped helyben igazolja, hogy te vagy az (ujjlenyomattal, arcfelismeréssel vagy PIN-kóddal), és titkosítva válaszol a weboldalnak.[^3-3]

Miért erősebb a hagyományos jelszónál?

- **Ellenáll az adathalászatnak.** A jelszókulcs csak a valódi webcímhez kötődik: ha egy hamis, megtévesztő oldalra kattintasz, a rendszer egyszerűen nem ajánlja fel a belépést.[^3-3]
- **Nincs újrahasználat.** Minden oldalhoz automatikusan külön kulcs készül.
- **Nem szivárog ki a titkod.** Ha a weboldalt feltörik, ott csak a nyilvános rész van meg, amivel a támadó önmagában nem tud belépni.

Mire figyelj jelszókulcs használatakor?

- **Ne csak egyetlen eszközön legyen meg.** Ha a jelszókulcs szinkronizált (pl. Apple-, Google-fiókban vagy jelszókezelőben), egy elveszett telefon után új eszközről is visszakapod. Ha csak egy helyi eszközön tárolod, mindig legyen tartalék belépési módod (második eszköz, hardveres kulcs vagy helyreállító kód).
- **Végezd el a jelszókezelőd vagy fiókod védelmét előbb.** A szinkronizált jelszókulcsok annyira biztonságosak, amennyire a mögöttük lévő fiókod (erős mesterjelszó + 2FA).

## Biometria: ujjlenyomat és arcfelismerés

Az ujjlenyomat-olvasó és az arcfelismerés (*Face ID*, *Touch ID*, Android biometria) ma már szinte minden telefonon és sok laptopon alapfunkció. Kényelmesek és gyorsak – és megfelelően használva növelik is a biztonságot, mert nem kell nyilvános helyen beütnöd a PIN-kódodat, ahol mások kifigyelhetik.

Jó tudni, hogyan működik: a modern telefonokon az ujjlenyomatod vagy az arcod lenyomata **nem hagyja el a készüléket**. Egy külön biztonsági chipben tárolódik, és a weboldalak vagy alkalmazások csak egy „igen/nem” választ kapnak arról, hogy sikeres volt-e a helyi azonosítás.

A biometriának azonban van három fontos korlátja, amelyről ritkán esik szó:

1. **Nem tudod megváltoztatni.** Ha egy jelszó kiszivárog, lecseréled. Az ujjlenyomatodat nem tudod. Ezért ne adj meg biometrikus adatot olyan ismeretlen appnak vagy szolgáltatásnak, amely magát a mintát akarja feltölteni a saját szerverére.
2. **A mögötte lévő PIN-kód számít.** Újraindítás után, több sikertelen próbálkozásnál vagy néhány naponta a telefon mindig kéri a feloldó kódot. Ha a PIN-ed `1234` vagy a születési éved, a biometria nem véd meg attól, aki megszerzi a készüléket. Használj legalább 6 számjegyű (vagy betűs-számos) feloldó kódot.
3. **Kényszerhelyzetben könnyebb feloldani.** Egyes helyzetekben – például határátlépéskor, lopásnál vagy kényszerítésnél – valaki könnyebben odanyomhatja az ujjadat az érzékelőhöz vagy az arcod elé tarthatja a telefont, mint hogy kiszedjen belőled egy fejből tudott jelmondatot.[^3-1] Mind az iPhone-on, mind az Androidon van gyors mód arra, hogy egy gombkombinációval vagy a lezárási menüből (*Zárolás / Lockdown*) azonnal kikapcsold a biometriát, és csak a jelszóval lehessen belépni.

> **Szülőknek:** Ha a gyerek ujjlenyomatát vagy arcát is felveszed a saját telefonodra, azzal nemcsak a kijelzőt tudja feloldani, hanem sokszor a jelszókezelőt, a vásárlásokat és a banki alkalmazást is. Ha közös a tablet, inkább külön profilt vagy külön PIN-kódot használjatok a fizetésekhez és a szülői beállításokhoz.

## Mit tegyél?

Nem kell egyetlen este minden fiókodat átalakítani – kezdj a legfontosabbakkal:

1. **Válassz jelszókezelőt** (akár a telefonod beépített megoldását vagy egy ingyenes, nyílt forráskódú appot), és készíts hozzá egy hat véletlen szóból álló mesterjelmondatot.
2. **Kezdd a három legfontosabb fiókkal:** elsődleges e-mail, bank, valamint az Apple- vagy Google-fiókod. Ezekhez legyen egyedi, hosszú jelszó.
3. **Kapcsold be a kétfaktoros bejelentkezést** ugyanennél a három fióknál – lehetőleg hitelesítő alkalmazással, ne SMS-sel.
4. **Mentsd el vagy nyomtasd ki a helyreállító kódokat**, és tedd őket biztonságos helyre otthon.
5. **Ahol már elérhető, állíts be jelszókulcsot** (*passkey*), és ellenőrizd, hogy legyen tartalék belépési módod.
6. **Erősítsd meg a telefonod feloldó kódját** (legalább 6 számjegyű PIN vagy jelmondat), és nézd meg, kinek az ujjlenyomata vagy arca van felvéve a készülékre.
7. **Cseréld le a régi, őszinte biztonsági kérdéseket** véletlen válaszokra, és mentsd el őket a jelszókezelőbe.

## Források

[^3-1]: Electronic Frontier Foundation, Surveillance Self-Defense: *Creating Strong
    Passwords*, utolsó felülvizsgálat: 2023. augusztus 18.,
    https://ssd.eff.org/module/creating-strong-passwords (megtekintve: 2026. december 14.).
    A fejezet szerkezete és a jelszókezelőkről, dobókockás jelmondatokról, biztonsági
    kérdésekről, kétfaktoros bejelentkezésről és kényszerített feloldásról szóló részek
    ebből a modulból származnak, az EFF CC BY engedélye alapján átdolgozva.

[^3-2]: Electronic Frontier Foundation, *New Wordlists for Random Passphrases* és
    dobókockás útmutató: https://www.eff.org/dice (megtekintve: 2026. december 14.).

[^3-3]: FIDO Alliance, *Passkeys (Passkey Authentication)*:
    https://fidoalliance.org/passkeys/ (megtekintve: 2026. december 14.).

[^3-4]: National Institute of Standards and Technology (NIST), *Digital Identity
    Guidelines – Authentication and Lifecycle Management (SP 800-63B)*:
    https://pages.nist.gov/800-63-4/sp800-63b.html (megtekintve: 2026. december 14.).

[^3-5]: Correct Horse Battery Staple jelmondat-generátor (GNU AGPLv3):
    https://correcthorse.pw (megtekintve: 2026. december 14.), valamint Randall Munroe:
    *xkcd #936 – Password Strength*, https://xkcd.com/936/ (CC BY-NC 2.5).

<div class="chapter-attribution">

*A fejezet jelszavakról és kétfaktoros bejelentkezésről szóló részei az Electronic Frontier
Foundation Surveillance Self-Defense útmutatójának „Creating Strong Passwords” modulja
alapján készültek, annak CC BY licence szerint átdolgozva, jelszókulcsokkal és biometriai
gyakorlatokkal kiegészítve.*

</div>
