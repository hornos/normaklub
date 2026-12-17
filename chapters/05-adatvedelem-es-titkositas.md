---
chapter-title: "Adatvédelem és titkosítás"
summary: "Mit és hogyan érdemes titkosítani az eszközökön és az interneten: teljes lemeztitkosítás, TPM és Secure Enclave, HTTPS, biztonságos chat és PGP, valamint a mesterséges intelligencia és a posztkvantum titkosítás új kihívásai."
chapter: 5
part: "I"
audience: [szulo, pedagogus, serdulo-15-18]
status: draft
reading-level: 8
sources:
  - url: https://ssd.eff.org/module/keeping-your-data-safe
    accessed: 2026-12-17
    claim: "nyugvó adatok védelme, teljes lemeztitkosítás, külön biztonságos eszköz, fizikai hozzáférés kockázatai"
  - url: https://ssd.eff.org/module/what-should-i-know-about-encryption
    accessed: 2026-12-17
    claim: "nyugvó vs. átviteli titkosítás, HTTPS/TLS, VPN, végponttól végpontig titkosítás, metaadatok, mélységi védelem"
  - url: https://ssd.eff.org/module/communicating-others
    accessed: 2026-12-17
    claim: "chatalkalmazások (Signal, WhatsApp, Telegram, iMessage), SMS/telefonhívás titkosítatlansága, PGP és metaadatok"
  - url: https://csrc.nist.gov/projects/post-quantum-cryptography
    accessed: 2026-12-17
    claim: "NIST posztkvantum titkosítási szabványok (FIPS 203 ML-KEM, FIPS 204 ML-DSA, FIPS 205 SLH-DSA) és átállás"
  - url: https://tomshardware.com/tech-industry/artificial-intelligence/openais-gpt-6-3-astra-model-can-guess-a-smartphone-password-by-watching-secret-video-input-successful-guess-achieved-in-four-out-of-five-tests-filmed-from-a-macbook-webcam
    accessed: 2026-12-17
    claim: "OpenAI GPT-6.3 Astra kísérlet: telefonos PIN kitalálása webkamerás videón látható kéz- és ujjmozdulatokból"
  - url: https://techtimes.co.uk/tests-challenge-gpt-63-astra-password-eye-reflections-1811161
    accessed: 2026-12-17
    claim: "GPT-6.3 Astra kísérletek a szemben tükröződő képernyő olvasásával"
figures:
  - figures/05-titkositas-retegei.svg
last-review: 2026-12-17
owner: "[TODO]"
reviewer: "[TODO]"
---

# Adatvédelem és titkosítás

Egy villamoson felejtett telefon, egy kávézóban használt nyilvános Wi-Fi, vagy egy privát családi üzenet – mindhárom helyzetben ugyanaz a kérdés: ki férhet hozzá az adataidhoz, ha útközben vagy fizikailag rossz kézbe kerülnek?

A **titkosítás** (*encryption*) röviden annyi, hogy egy matematikai eljárással olvashatatlanná tesszük az adatot mindenki számára, akinek nincs meg hozzá a megfelelő kulcsa.[^5-2] Ma már nem kell informatikusnak lenned ahhoz, hogy használd: a legtöbb telefonban és számítógépben eleve ott van – csak ellenőrizni kell, hogy valóban be van-e kapcsolva.

## Mit és hogyan érdemes védeni?

A telefonjainkon és gépeinken hatalmas mennyiségű személyes adat gyűlik össze: családi fotók, egészségügyi leletek, banki és adóügyi iratok, jelszavak, privát üzenetek.[^5-1]

A titkosítás két nagy területen véd:[^5-2]

- **Nyugvó adatok** (*data at rest*): minden, ami a telefonodon, laptopodon, külső merevlemezeden vagy felhőmentésedben tárolódik.
- **Átvitel alatti adatok** (*data in transit*): minden, ami éppen utazik a hálózaton – weboldalak, chatek, e-mailek, videóhívások.

![](figures/05-titkositas-retegei.svg)

A kettő együtt ad valódi védelmet (*mélységi védelem / defense in depth*).[^5-2] Hiába küldesz titkosított üzenetet, ha az ellopott telefonod háttértára nincs titkosítva; és hiába titkosított a laptopod, ha nyilvános Wi-Fi-n titkosítatlan csatornán küldöd el az adataidat.

## Eszközök védelme: teljes lemeztitkosítás és biztonsági chipek

Sokan azt hiszik, hogy a bejelentkezési jelszó vagy képernyőzár önmagában megvédi az adatokat. Ez nem mindig igaz: ha a háttértár nincs titkosítva, a lemezt kivéve és egy másik gépbe téve a fájlok jelszó nélkül is elolvashatók.[^5-2]

Erre való a **teljes lemeztitkosítás** (*full-disk encryption*), amely a gép teljes tartalmát – az operációs rendszertől a családi fotókig – titkosítva tárolja.[^5-1] [^5-2]

### Mit csinál a TPM és a Secure Enclave?

A modern számítógépekben és telefonokban külön hardveres biztonsági chip őrzi a titkosítási kulcsokat:

- **TPM (*Trusted Platform Module*):** a mai Windows és Linux PC-kben található biztonsági chip. Elzárva tárolja a lemeztitkosítás kulcsait, ellenőrzi, hogy nem módosították-e az induló rendszert, és megnehezíti a jelszó-találgatást.
- **Apple Secure Enclave:** az iPhone-okban, iPadekben és modern Macekben lévő elkülönített biztonsági processzor. A fő operációs rendszertől függetlenül kezeli a titkosítási kulcsokat, a *Touch ID* és *Face ID* adatait, és minden sikertelen PIN-próbálkozás után egyre hosszabb várakozást kényszerít ki.

### Hogyan ellenőrizd és kapcsold be?

- **Windows:** nyisd meg a **Gépház → Adatvédelem és biztonság → Eszköztitkosítás** (vagy Pro verziónál a **BitLocker**) menüt, és ellenőrizd, hogy be van-e kapcsolva.[^5-1] A TPM állapotát a **Windows biztonság → Eszközbiztonság → Biztonsági processzor** alatt (vagy a `tpm.msc` paranccsal) tudod megnézni. A BitLocker **helyreállító kulcsát** nyomtasd ki vagy mentsd el a jelszókezelődbe.
- **macOS:** **Rendszerbeállítások → Adatvédelem és biztonság → FileVault** – kapcsold be, és a helyreállító kulcsot őrizd meg biztonságos helyen.
- **iPhone és iPad:** amint erős jelkódot állítasz be, a készülék titkosítása (*Adatvédelem*) automatikusan bekapcsol. Ha az iCloud-mentéseidet is végponttól végpontig titkosítani szeretnéd, a fiókbeállításokban kapcsold be a **Speciális adatvédelmet** (*Advanced Data Protection*).[^5-1]
- **Android:** a modern Android telefonok alapértelmezésben titkosítva indulnak; a **Beállítások → Biztonság** menüben ellenőrizheted, hogy aktív-e, és állíts be legalább 6 számjegyű PIN-t vagy jelmondatot.[^5-1]
- **Linux és külső meghajtók:** Linux telepítésekor válaszd a **LUKS** lemeztitkosítást. Pendrive-okhoz, külső merevlemezekhez vagy külön érzékeny mappákhoz ingyenes, nyílt forráskódú megoldás a **VeraCrypt**.[^5-1]

> **Figyelem:** A lemeztitkosítás csak olyan erős, amilyen erős a feloldó jelmondatod – legalább 6 véletlen szó (lásd a 3. fejezetet). Mindig készíts **titkosított biztonsági mentést** is egy külön helyre: ha a gép elromlik és elveszik a kulcs, a titkosított adatokat senki nem tudja visszaállítani.[^5-1]

## Titkosítás átvitel közben: hogyan működik a HTTPS?

Amikor böngészel, a weboldal és a böngésződ közötti kapcsolatot a **HTTPS** (a háttérben a **TLS** protokoll) védi.[^5-2]

Mit véd a HTTPS, és mit nem?

- **Elrejti a tartalmat és a pontos aloldalt:** egy kávézói Wi-Fi-n figyelő támadó vagy az internetszolgáltató legfeljebb azt látja, hogy a `normaklub.hu` címet nyitottad meg, de azt nem, melyik cikket olvasod („minden a perjel után”), és a begépelt jelszavaidat vagy bankkártya-adataidat sem látja.[^5-2]
- **A weboldal szervere látja az adatot:** a HTTPS átviteli titkosítás (*transport-layer encryption*), tehát maga a meglátogatott oldal természetesen megkapja, amit beküldtél.
- **A lakat nem jelent megbízhatóságot:** ma már szinte minden adathalász oldal is HTTPS-t használ.[^5-2] A lakat csak azt igazolja, hogy a kapcsolat titkosított – azt nem, hogy az oldal tisztességes.

### Hogyan működik a tanúsítvány, és hogyan ellenőrizd?

A HTTPS mögött **digitális tanúsítványok** (*certificate*) állnak. Egy hitelesítésszolgáltató (*CA*) aláírásával igazolja a böngésződnek, hogy a szerver valóban az a domain, aminek kiadja magát – így senki nem tud észrevétlenül közbeékelődni.

A böngészőben két kattintással ellenőrizheted a kapcsolatot:

1. Kattints a címsor bal szélén lévő ikonra (lakat vagy a webhely beállításai ikon).
2. Válaszd a **A kapcsolat biztonságos** → **A tanúsítvány érvényes** pontot.
3. Itt láthatod, pontosan melyik webcímre állították ki a tanúsítványt, ki bocsátotta ki, és meddig érvényes.

> **Gyakori hiba:** Ha a böngésző piros vagy teljes képernyős figyelmeztetést mutat (*„A kapcsolat nem privát”* / *tanúsítványhiba*), **ne kattints a „Tovább a nem biztonságos oldalra” gombra** – különösen nyilvános Wi-Fi-n vagy banki belépésnél. Ilyenkor vagy lejárt az oldal tanúsítványa, vagy valaki megpróbál közbeékelődni.

Egy gyors szó a **VPN**-ről (*Virtual Private Network*): a VPN az egész eszközöd forgalmát egy titkosított csatornán át küldi el a VPN-szolgáltató szerveréig, így az internetszolgáltatód vagy a helyi Wi-Fi üzemeltetője nem látja, milyen oldalakat látogatsz. Cserébe viszont maga a VPN-szolgáltató látja a forgalmadat – a bizalmat tehát egyszerűen áthelyezed az internetszolgáltatóról a VPN-re.[^5-2]

## Biztonságos kommunikáció: chat és e-mail

A hagyományos mobilhívás és az **SMS egyáltalán nem végponttól végpontig titkosított** – a távközlési szolgáltató és bárki, aki hozzáfér a rendszeréhez, elolvashatja az SMS-eket.[^5-3]

Ha privát beszélgetést szeretnél, válassz **végponttól végpontig titkosított** (*end-to-end encrypted*, E2EE) alkalmazást. Itt az üzenetet a te készüléked zárja le, és kizárólag a címzett készüléke tudja kinyitni – még az alkalmazás üzemeltetője sem fér hozzá a tartalomhoz.[^5-3]

| Eszköz / alkalmazás | Titkosítás módja | Mire figyelj? |
|------------------------------|----------------------------------------------------------------------|----------------------------------------------------------------------|
| **Signal** | Alapértelmezett, nyílt forráskódú végponttól végpontig titkosítás (csoportos hang- és videóhívásoknál is). | Minimális metaadatot gyűjt; jó választás privát és családi beszélgetésekre, csoporthívásokra is.[^5-3] |
| **WhatsApp** | Alapértelmezett végponttól végpontig titkosítás (Signal-protokoll, csoporthívásoknál is). | A Meta sok metaadatot gyűjt. A beállításokban kapcsold be a **titkosított felhőmentést**, különben a mentett csevegések nincsenek E2EE-vel védve.[^5-2] [^5-3] |
| **Facebook Messenger** | 1-az-1 elleni és privát csoportos csevegéseknél, hívásoknál támogatja a végponttól végpontig titkosítást. | Sok metaadatot gyűjt; üzleti/Marketplace beszélgetések nem E2EE-k, a mentett előzmények védelméhez külön PIN-kód szükséges. |
| **Jitsi Meet** | Nyílt forráskódú, böngészős videóhívás; csoporthívásoknál is bekapcsolható végponttól végpontig titkosítás. | Fiók nélkül is használható, de az E2EE-t a szoba biztonsági menüjében kézzel kell bekapcsolni (közös jelszóval); ilyenkor a felvétel és a telefonos betárcsázás nem működik. |
| **iMessage / FaceTime** | Végponttól végpontig titkosított (a FaceTime csoporthívásoknál is). | Az iMessage csak Apple-eszközök között E2EE; Androidos féllel SMS-re vagy nem feltétlenül E2EE RCS-re esik vissza.[^5-3] |
| **Telegram** | Alapból csak átviteli titkosítás (a szerver látja). | Csak a külön elindított **Titkos csevegés** és az 1-az-1 hívás E2EE – a csoportos chatek és csoportos hívások nem.[^5-3] |
| **Google Chat** | Átviteli és szerveroldali titkosítás – lakossági fiókoknál **nincs** valódi E2EE. | A Google szerverei hozzáférnek az üzenetekhez (kliensoldali titkosítás csak fizetős nagyvállalati csomagban létezik). |
| **SMS, Discord, Slack** | Nincs végponttól végpontig titkosítás. | A szolgáltató látja és tárolhatja az üzeneteket; érzékeny adatot (pl. jelszót, igazolványfotót) ne küldj itt.[^5-3] |

**Melyik szolgáltatás tud végponttól végpontig titkosított csoporthívást?** Ha családi vagy baráti csoportos hang- és videóhívásnál is fontos az E2EE, a **Signal**, a **WhatsApp**, az Apple **FaceTime** és a **Facebook Messenger** alapból támogatja, böngészőből (regisztráció nélkül) pedig a **Jitsi Meet** képes rá, ha a szobában bekapcsoljátok a végponttól végpontig titkosítást. A **Telegram** csoportos hívásai és a lakossági **Google Chat** nem végponttól végpontig titkosítottak.

> **Szülőknek:** A titkosítás sem mindenható. Egyetlen alkalmazás sem véd meg attól, hogy a másik fél **képernyőképet** készítsen, vagy hogy egy feltört telefonon elolvassák a már megnyitott üzeneteket. Ráadásul a **metaadatok** – kivel, mikor és milyen gyakran beszéltél – a titkosított alkalmazások nagy részénél is keletkeznek.[^5-2] [^5-3]

## Nyilvános kulcsú titkosítás és PGP

Honnan tudja két ember az interneten titkosítani az üzeneteit anélkül, hogy korábban személyesen átadtak volna egymásnak egy közös kulcsot? Ezt oldja meg a **nyilvános kulcsú titkosítás** (*public-key cryptography*).[^5-3]

Képzeld el egy lakatként:

- Mindenkinek van egy **nyilvános kulcsa** (*public key*) – olyan, mint egy nyitott lakat, amelyet bárkinek odaadhatsz. Aki üzenetet akar küldeni neked, beleteszi egy dobozba, és rázárja a te lakatodat.
- És mindenkinek van egy **privát kulcsa** (*private key*) – ez a lakathoz tartozó egyetlen kulcs, amelyet soha nem adsz ki senkinek. Ha megérkezik a lezárt doboz, csak te tudod kinyitni.

Ugyanez fordítva is működik: ha a saját privát kulcsoddal „aláírsz” egy üzenetet (*digitális aláírás*), bárki ellenőrizheti a nyilvános kulcsoddal, hogy az üzenetet tényleg te küldted, és útközben senki nem módosította.

### PGP és az e-mailek titkosítása

A hagyományos e-mail (Gmail, Freemail, munkahelyi levelező) alapértelmezésben olyan, mint egy **képeslap**: a levelezőszerverek között legtöbbször TLS-sel utazik, de a szolgáltatók szerverein olvasható formában fekszik.

Ha valóban titkosított e-mailt szeretnél, két járható út van:

1. **PGP (*Pretty Good Privacy* / OpenPGP):** a klasszikus nyilvános kulcsú e-mail-titkosítás. Asztali gépen például az ingyenes **Thunderbird** levelezőprogram már beépítve kezeli az OpenPGP-t. Mindkét félnek létre kell hoznia a saját kulcspárját, és ki kell cserélniük a nyilvános kulcsokat. Fontos korlát: a PGP a levél szövegét és mellékleteit titkosítja, de a feladót, a címzettet és sokszor a **tárgy mezőt** nem.
2. **Végponttól végpontig titkosított levelezőszolgáltatók** (pl. *Proton Mail*, *Tuta*): egymás között automatikusan, kulcskezelés nélkül titkosítják a leveleket, és kívülállók felé is lehet jelszóval védett levelet küldeni.

A legtöbb hétköznapi helyzetben viszont egyszerűbb és biztonságosabb a levelezés helyett végponttól végpontig titkosított chatet (pl. Signalt) használni.[^5-3]

## Új kihívások: mesterséges intelligencia és posztkvantum titkosítás

A titkosítás világa nem állt meg: 2026-ban két új jelenségre érdemes külön odafigyelni.

### Mesterséges intelligencia: nem a matematikát, az embert töri fel

A korszerű titkosítási algoritmusokat (például az AES-256-ot) a mesterséges intelligencia nem tudja varázsütésre feltörni. Ahol viszont látványosan erősödött, az az **emberi és fizikai gyengeségek** kihasználása:

- **Gyorsabb jelszótalálgatás:** a nyelvi modellek sokkal pontosabban megjósolják az emberi szokásokból épülő jelszavakat, mint a régi szótáras támadások. Ezért kell valóban véletlenszerű jelmondat vagy jelszókezelő (3. fejezet).
- **Kézmozgásból és szemben tükröződő képből olvasott jelszavak:** 2026 végén nagy figyelmet kaptak azok a kísérletek (többek között az OpenAI **GPT-6.3 Astra** multimodális modelljével), amelyekben a modell egy webkamerás videón látható **kéz- és hüvelykujj-mozdulatokból** 5-ből 4 alkalommal kitalálta a lezárt képernyőn beütött telefonos PIN-kódot, más tesztekben pedig a **szemben tükröződő képernyőből** próbált szöveget visszaolvasni.[^5-5] [^5-6]

Ebből egy nagyon gyakorlati szabály következik: **videóhívás, kamera vagy nyilvános térfigyelő előtt ne gépeld be kézzel a PIN-kódodat vagy jelszavadat.** Ha jelszókezelőt (automatikus kitöltés), jelszókulcsot (*passkey*) vagy helyi biometriát használsz, egyszerűen nincs olyan kézmozdulat, amelyet egy kamera leolvashatna. A nem használt webkamerát pedig érdemes letakarni.

### Posztkvantum titkosítás: hogyan készüljünk fel?

A ma használt nyilvános kulcsú titkosítások (RSA, ECC) biztonsága olyan matematikai feladatokra épül, amelyeket a hagyományos számítógépek nem tudnak belátható időn belül megoldani – egy jövőbeli, nagy méretű **kvantumszámítógép** azonban igen.

Bár ilyen gép ma még nincs a gyakorlatban, létezik az úgynevezett **„gyűjtsd most, fejtsd vissza később”** (*harvest now, decrypt later*) kockázat: ha valaki ma lementi a titkosított forgalmat, évekkel később visszafejtheti.

A válasz erre a **posztkvantum titkosítás** (*Post-Quantum Cryptography*, PQC). A NIST 2024-ben véglegesítette az első posztkvantum szabványokat (**FIPS 203 / ML-KEM** a kulcscserére, **FIPS 204 / ML-DSA** és **FIPS 205 / SLH-DSA** a digitális aláírásra), és 2026-ra a nagy böngészők (Chrome, Firefox, Safari), a Signal, az iMessage és a modern hálózati protokollok is átálltak vagy átállnak hibrid (klasszikus + posztkvantum) kulcscserére.[^5-4]

**Mit kell tenned felhasználóként az átálláshoz?**

- **Tartsd naprakészen a rendszereidet.** A posztkvantum védelem a böngésző, az operációs rendszer és a chatalkalmazások frissítéseivel érkezik meg automatikusan.
- **Használj aktívan karbantartott, modern üzenetküldőt** (pl. Signal vagy iMessage), amely már támogatja a posztkvantum kulcscserét.
- **Hosszú távra elrakott, érzékeny fájloknál** (pl. családi iratok, mentések) használj erős szimmetrikus titkosítást (pl. **AES-256**, VeraCrypt), amely a kvantumszámítógépekkel szemben is ellenálló marad.

> **Tipp:** Ha egy régebbi eszköz vagy alkalmazás évek óta nem kap biztonsági frissítést, az nemcsak a mai támadásokkal szemben sebezhető, hanem a posztkvantum átállásból is kimarad.

## Mit tegyél?

Fél óra alatt megvan a legfontosabb adatvédelmi alap:

1. **Ellenőrizd a teljes lemeztitkosítást** a laptopodon (BitLocker / FileVault / LUKS) és a telefonodon, és mentsd el biztonságos helyre a helyreállító kulcsot.
2. **Készíts titkosított biztonsági mentést** a fontos családi fotókról és iratokról egy külön meghajtóra vagy titkosított felhőbe.
3. **Nézd meg a chatalkalmazásaidat:** privát beszélgetésekhez használj alapból végponttól végpontig titkosított appot (pl. Signal), WhatsAppon pedig kapcsold be a titkosított felhőmentést.
4. **Soha ne hagyj figyelmen kívül böngészős tanúsítvány-figyelmeztetést**, és ne küldj jelszót vagy iratfotót sima SMS-ben.
5. **Használj jelszókezelőt, jelszókulcsot vagy biometriát** nyilvános helyen és kamera előtt – ne gépeld be láthatóan a PIN-kódodat.
6. **Kapcsold be az automatikus frissítéseket** a böngészőben, a telefonon és a számítógépen, hogy a posztkvantum védelem is automatikusan megérkezzen.
7. **Érzékeny külső pendrive-okra** tegyél titkosítást (pl. BitLocker, FileVault vagy VeraCrypt), mielőtt adatot másolsz rájuk.

## Források

[^5-1]: Electronic Frontier Foundation, Surveillance Self-Defense: *Keeping Your Data
    Safe*, utolsó felülvizsgálat: 2024. július 22.,
    https://ssd.eff.org/module/keeping-your-data-safe (megtekintve: 2026. december 17.).

[^5-2]: Electronic Frontier Foundation, Surveillance Self-Defense: *What Should I Know
    About Encryption?*, utolsó felülvizsgálat: 2025. január 1.,
    https://ssd.eff.org/module/what-should-i-know-about-encryption (megtekintve:
    2026. december 17.).

[^5-3]: Electronic Frontier Foundation, Surveillance Self-Defense: *Communicating With
    Others*, utolsó felülvizsgálat: 2024. augusztus 6.,
    https://ssd.eff.org/module/communicating-others (megtekintve: 2026. december 17.).

[^5-4]: National Institute of Standards and Technology (NIST), *Post-Quantum Cryptography*
    (FIPS 203 ML-KEM, FIPS 204 ML-DSA, FIPS 205 SLH-DSA és átállási útmutatók):
    https://csrc.nist.gov/projects/post-quantum-cryptography (megtekintve:
    2026. december 17.).

[^5-5]: TomsHardware, *GPT-6.3 Astra model can guess a smartphone password by
    watching secret video input*:
    https://tomshardware.com/tech-industry/artificial-intelligence/openais-gpt-6-3-astra-model-can-guess-a-smartphone-password-by-watching-secret-video-input-successful-guess-achieved-in-four-out-of-five-tests-filmed-from-a-macbook-webcam
    (megtekintve: 2026. december 17.).

[^5-6]: TechTimes, *GPT-6.3 Astra Sparks Privacy Fears After Viral Experiment Suggests AI
    Can Read Passwords From Eye Reflections*:
    https://techtimes.co.uk/tests-challenge-gpt-63-astra-password-eye-reflections-1811161
    (megtekintve: 2026. december 17.).

<div class="chapter-attribution">

*A fejezet nyugvó és átviteli titkosításról, valamint a biztonságos kommunikációról szóló
részei az Electronic Frontier Foundation Surveillance Self-Defense útmutatójának „Keeping
Your Data Safe”, „What Should I Know About Encryption?” és „Communicating With Others”
moduljai alapján készültek, azok CC BY licence szerint átdolgozva, hardveres biztonsági
chipekkel, posztkvantum titkosítással és 2026-os MI-kockázatokkal kiegészítve.*

</div>
