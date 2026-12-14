#!/usr/bin/env python3
"""Build a clean, kid-safe 2048-word modern everyday Hungarian wordlist
for the embedded passphrase generator.

Sources:
  - /Library/Spelling/hu_HU.dic (authoritative Hungarian base lemmas & spelling)
  - Frequency ranking from OpenSubtitles Hungarian (hu_50k.txt) so ONLY
    modern, everyday Hungarian words are selected (no archaic/obscure terms).

Guarantees:
  - Exactly 2048 unique words (11 bits of entropy per word).
  - Every word is 3..8 characters long, strictly Hungarian lowercase alphabet.
  - Collision-free after accent stripping (á->a, é->e, í->i, ó/ö/ő->o, ú/ü/ű->u),
    so disabling accented letters never reduces entropy.
  - Kid-safe: excludes profanity, violence, slurs, drugs, and sensitive stems.

Outputs:
  templates/toc-sidebar/js/hu-words.js
"""

import json
import re
import sys
from pathlib import Path

DIC_PATH = Path("/Library/Spelling/hu_HU.dic")
FREQ_PATH = Path("/private/var/folders/_5/sqxh3dl51k78nhf0jsn25z9r0000gn/T/opencode/hu_50k.txt")
OUT_PATH = Path(__file__).resolve().parent.parent / "templates/toc-sidebar/js/hu-words.js"
TARGET_COUNT = 2048

HU_LOWER_RE = re.compile(r"^[a-záéíóöőúüű]+$")
ACCENT_MAP = str.maketrans("áéíóöőúüű", "aeiooouuu")

# Stems/substrings excluded to keep the list kid-safe and pleasant.
BLOCKED_SUBSTRINGS = (
    "basz", "fasz", "pics", "pina", "geci", "kurv", "szar", "segg", "buzi",
    "ribanc", "kocsog", "köcsög", "cigány", "zsidó", "néger", "náci", "naci",
    "fegyver", "pisztoly", "puska", "bomba", "gyilk", "öngyilk", "halál",
    "hulla", "tetem", "vér", "kínz", "erőszak", "megerősz", "szex", "porn",
    "prost", "orgi", "heroin", "kokain", "drog", "kábít", "alkohol", "részeg",
    "vodka", "pálinka", "sör", "boros", "cigarett", "dohány", "pipa", "szivar",
    "rák", "daganat", "tumor", "pestis", "kolera", "szifil", "lepra", "vérbaj",
    "börtön", "fogly", "rabszolg", "kivégz", "akaszt", "méreg", "mérgez",
    "robban", "háború", "katona", "ágyú", "gránát", "tőr", "késel", "szúr",
    "ütleg", "verek", "csaló", "tolvaj", "rabló", "bűn", "sátán", "ördög",
    "pokol", "átok", "rém", "szörn", "pénisz", "vagina", "here", "mellbimb",
    "hugy", "húgy", "kaki", "kaka", "fing", "puki", "hány", "okád", "fos",
    "genny", "fekély", "seb", "vérz", "fullad", "fagyhal", "éhhal", "éhez",
    "ölelkez", "csókol", "szerető", "ágyas", "hárém", "szajha", "ringyó",
    "barom", "idióta", "hülye", "buta", "ostoba", "marha", "disznó", "dög",
    "rohad", "büdös", "undor", "ocsmány", "mocskos", "szemét", "trágya",
    "gané", "ganéj", "vécé", "bili", "csöcs", "cici", "farok", "fark",
    "nyomor", "béna", "nyavaly", "kórság", "bajos", "átkoz", "kórház",
    "temető", "koporsó", "sír", "gyász", "özvegy", "árva", "baleset",
    "megöl", "leöl", "ölés", "lövés", "lelő", "támad", "terror", "kommandó",
    "maffia", "banda", "kém", "ügynök", "rendőr", "bíró", "bíróság", "ítélet",
    "letartózt", "kihallgat", "vádlott", "gyanúsít", "áldozat", "tanú",
    "politika", "párt", "elnök", "miniszter", "kormány", "parlament",
    "szarvas",  # contains "szar" -> handled separately; keep blocked stems clean
    "abort", "terhes", "vetél", "meztelen", "pucér", "csábít", "flört",
    "kocsma", "bárpult", "whisky", "rum", "konyak", "pezsgő", "bor",
    "fű", "füves", "füst", "hamutart", "öngyújt",
    "fájdalom", "beteg", "láz", "köhög", "hánying", "hasmen", "kóma",
    "halott", "meghal", "elhuny", "boncol", "morg", "kripta",
    "pokoli", "átkos", "démon", "vámpír", "zombi", "kísértet", "szellem",
    "félel", "retteg", "pánik", "iszony", "borzal", "szörny", "brutál",
    "kegyetl", "gonosz", "aljas", "hitvány", "sunyi", "hazug", "csal",
    "lop", "rabol", "ver", "üt", "rúg", "tép", "vág", "szaggat",
    "kés", "balta", "fejsze", "kard", "lándzsa", "pajzs", "íj",
    "shit", "fuck", "ass", "dick", "bitch", "hell", "damn", "sex",
)

# Short function words / particles / pronouns that make dull passphrases
STOPWORDS = {
    "nem", "egy", "van", "meg", "még", "már", "sem", "aki", "ami", "hol",
    "így", "úgy", "ott", "itt", "fel", "alá", "föl", "elő", "túl", "hát",
    "míg", "bár", "hisz", "mert", "vagy", "hogy", "csak", "mint", "volt",
    "lesz", "kell", "lehet", "több", "más", "saját", "maga", "magam",
    "magad", "nekem", "neked", "neki", "velük", "velem", "veled", "vele",
    "erről", "arról", "ebből", "abból", "ebben", "abban", "ehhez", "ahhoz",
    "ezért", "azért", "amely", "amint", "ahogy", "akkor", "mikor", "amikor",
    "minden", "semmi", "valami", "valaki", "senki", "bármi", "bárki",
    "ilyen", "olyan", "milyen", "ennyi", "annyi", "mennyi", "hanem",
    "pedig", "viszont", "tehát", "aztán", "azután", "előtt", "után",
    "alatt", "fölött", "felett", "mellett", "között", "szerint", "miatt",
    "ellen", "nélkül", "helyett", "iránt", "felől", "felé", "közé",
    "mellé", "mögé", "mögött", "belül", "kívül", "át", "keresztül",
    "igen", "persze", "talán", "biztos", "tényleg", "szóval", "ugye",
    "nos", "na", "jaj", "hé", "óh", "ah", "oh", "oké", "oke", "helló",
    "szia", "csá", "köszi", "kérlek", "bocs", "pardon", "tessék",
    "mr", "mrs", "dr", "sir", "the", "and", "you", "for", "are", "not",
    "yes", "hey", "man", "god", "boy", "dad", "mom", "sir", "who", "why",
    "how", "now", "out", "off", "all", "one", "two", "can", "get", "got",
    "let", "see", "say", "way", "day", "new", "old", "big", "bad", "too",
    "use", "her", "him", "his", "she", "our", "but", "was", "has", "had",
    "did", "don", "won", "isn", "aren", "wasn", "weren", "haven", "hasn",
}

# Remove "szarvas" and "bor"/"ver"/"üt"/"csal"/"lop" false-positive stem blocks
# by using exact/tighter checks instead of overly broad 2-3 letter substrings.
BLOCKED_SUBSTRINGS_CLEAN = tuple(
    b for b in BLOCKED_SUBSTRINGS
    if b not in ("szarvas", "bor", "ver", "üt", "csal", "lop", "fű", "vág", "kés", "íj", "rum")
)
BLOCKED_EXACT = {
    "bor", "rum", "kés", "fű", "lop", "csal", "üt", "ver", "vág",
    "öl", "lő", "sír", "seb", "vér", "dög", "bűn", "rab", "hal",
    "bár", "pub", "gáz", "sok", "kis", "nagy", "jó", "rossz",
}

# Vivid concrete Hungarian seed words (all checked against hu_HU.dic)
PRIORITY_WORDS = [
    "alma", "ablak", "ajtó", "asztal", "autó", "állat", "árnyék",
    "baba", "bagoly", "bajnok", "bálna", "banán", "barack", "barát",
    "bárány", "bárka", "bánya", "béka", "bélyeg", "bicikli", "bika",
    "bimbó", "bivaly", "bodza", "bokor", "bolt", "borsó", "bőrönd",
    "búza", "búvár", "bükk", "bűvész",
    "cápa", "cédrus", "ceruza", "cica", "címke", "cipő", "cirkusz",
    "citrom", "cukor", "cserép", "csiga", "csikó", "csillag", "csizma",
    "csónak", "csúcs",
    "daru", "datolya", "delfin", "deszka", "dió", "dinnye", "doboz",
    "domb", "duda", "dunna", "dűne",
    "ecet", "ecset", "egér", "egres", "evező", "elefánt", "elem",
    "emlék", "eper", "erdő", "erkély", "ernyő", "eső", "este", "eszköz",
    "éjjel", "ékszer", "élet", "élmény", "ének", "épület", "érem", "észak",
    "fagyi", "fahéj", "fáklya", "falu", "fánk", "farsang", "fasor",
    "fazék", "fecske", "fedél", "fehér", "felhő", "fény", "fenyő",
    "fészek", "fésű", "fiatal", "fiók", "fióka", "fóka", "folyó",
    "fonál", "forrás", "fotel", "fűszer", "függöny", "fülke", "fürdő",
    "fűzfa",
    "galamb", "gally", "garázs", "gazda", "gerenda", "gerle", "gitár",
    "gólya", "gomba", "gombóc", "gondola", "gránit", "gumi", "gyalog",
    "gyanta", "gyapjú", "gyár", "gyep", "gyerek", "gyertya", "gyík",
    "gyopár", "gyöngy", "gyökér", "gyufa", "gyűrű",
    "hagyma", "hajnal", "hajó", "halász", "háló", "hamu", "hang",
    "hangya", "harang", "harcsa", "harmat", "hárfa", "hársfa", "határ",
    "hattyú", "havas", "hegedű", "hegy", "helyes", "henger", "herceg",
    "hernyó", "hétfő", "híd", "hinta", "hóember", "hógolyó", "hód",
    "hold", "holnap", "homok", "hónap", "hordó", "horgony", "horog",
    "hóvirág", "hullám", "huncut", "huszár", "hűtő", "hűvös",
    "ibolya", "iglu", "ikrek", "illat", "inda", "ing", "inga", "irány",
    "iroda", "iskola", "istálló", "ital", "izom",
    "jácint", "jaguár", "játék", "jávor", "jég", "jégcsap", "jéghegy",
    "jegy", "jelkép", "jelmez", "juhar", "juhász", "jutalom",
    "kabát", "kacsa", "kád", "kagyló", "kakas", "kakukk", "kalap",
    "kalász", "kalóz", "kamilla", "kamra", "kanál", "kandúr", "kanna",
    "kapa", "kapocs", "kapu", "karika", "karóra", "kártya", "kasza",
    "kastély", "kávé", "kavics", "kazán", "kecske", "kedd", "kedv",
    "kefe", "kék", "kemence", "kendő", "kenyér", "kerék", "kerítés",
    "kert", "kertész", "kesztyű", "ketrec", "kígyó", "kilincs", "kincs",
    "kifli", "király", "kivi", "kocka", "kocsi", "kókusz", "kolbász",
    "komp", "konyha", "korall", "korona", "korsó", "kosár", "kotta",
    "kovács", "köd", "köles", "könyv", "körte", "kötél", "kréta",
    "krumpli", "kukac", "kulacs", "kulcs", "kupola", "kút", "kutya",
    "küszöb", "kürt",
    "labda", "láda", "lajhár", "lakat", "lakás", "láma", "lámpa",
    "lánc", "láng", "lángos", "lány", "lapát", "lapos", "lassú",
    "látvány", "lavina", "lazac", "lecke", "lekvár", "léggömb", "lejtő",
    "lélek", "lencse", "lepke", "lépcső", "létra", "levél", "leves",
    "liba", "liget", "liliom", "lila", "lista", "liszt", "lóhere",
    "lomb", "lovag", "lovas", "lufi",
    "maci", "macska", "madár", "magas", "mágnes", "május", "majom",
    "makk", "malac", "malom", "málna", "mamut", "mandula", "mangó",
    "mappa", "marék", "márvány", "masni", "matróz", "medence", "medve",
    "meggy", "meleg", "mese", "mester", "metró", "mécses", "méh",
    "mély", "mérleg", "méz", "minta", "mókus", "móló", "mondat",
    "morzsa", "mosoly", "motor", "mozi", "múzeum", "muzsika", "műhely",
    "műsor", "művész",
    "nadrág", "nap", "napfény", "napló", "narancs", "nád", "nádas",
    "nárcisz", "négy", "népdal", "néző", "nyak", "nyár", "nyárfa",
    "nyél", "nyereg", "nyíl", "nyírfa", "nyom", "nyúl", "nyuszi",
    "oázis", "oboa", "odú", "okos", "október", "olaj", "oldal", "olló",
    "olvasó", "omlett", "opál", "opera", "óra", "orgona", "orom",
    "oroszlán", "orsó", "orvos", "oszlop", "osztály", "otthon", "óceán",
    "óvoda", "őrszem", "ősz", "őzike",
    "pad", "padlás", "padló", "pajta", "pakli", "palack", "palota",
    "pálma", "pálya", "panda", "papagáj", "papír", "paplan", "paprika",
    "papucs", "parázs", "paripa", "park", "párna", "part", "patak",
    "patika", "patkó", "páva", "pázsit", "pecsét", "pedál", "pék",
    "pékség", "példa", "pelikán", "péntek", "perec", "perem", "persely",
    "piac", "pici", "pihe", "pihenő", "pikkely", "pillangó", "pillér",
    "pince", "pingvin", "pipacs", "piramis", "piros", "pirítós",
    "pitypang", "plakát", "pléd", "plüss", "pocak", "pocok", "pogácsa",
    "pohár", "polc", "polip", "póni", "ponty", "por", "porcelán",
    "posta", "postás", "pókháló", "pötty", "prém", "próba", "puha",
    "pulcsi", "puli", "pulóver", "puma", "pumpa",
    "radar", "radír", "ragyog", "rajz", "rakéta", "rakpart", "rács",
    "rádió", "réce", "redőny", "reggel", "regény", "régi", "rejtély",
    "remény", "répa", "repülő", "rét", "rétes", "réz", "rigó",
    "rím", "ritmus", "rizs", "robot", "rokon", "roller", "rom",
    "róka", "rózsa", "rönk", "rövid", "rubin", "rúd", "ruha", "rugó",
    "sajt", "sakk", "sál", "saláta", "sámli", "sapka", "sár", "sárga",
    "sárkány", "sarok", "saru", "sas", "sátor", "savanyú", "sáv",
    "séta", "sétány", "sikló", "síp", "sirály", "sisak", "skála",
    "sólyom", "sonka", "sor", "sörény", "sötét", "spárga", "spenót",
    "sport", "srác", "stadion", "strand", "strucc", "sugár", "suli",
    "súly", "süni", "sütő", "süveg",
    "szabad", "szabó", "száj", "szakács", "szakáll", "szál", "szalma",
    "szalon", "szám", "szamár", "szamóca", "szán", "szánkó", "szárny",
    "szatyor", "száz", "század", "szegfű", "szék", "szekér", "szekrény",
    "szél", "szelíd", "szellő", "szem", "szemüveg", "széna", "szén",
    "szép", "szerep", "szerda", "sziget", "szikla", "szikra", "szilva",
    "szín", "színpad", "szív", "szivacs", "szoba", "szobor", "szóda",
    "szöcske", "szög", "szőke", "szőlő", "szőnyeg", "szöveg", "szúnyog",
    "szünet", "szüret", "szürke",
    "tábla", "tábor", "tál", "tálca", "talp", "tanár", "tánc", "tanuló",
    "tapasz", "taps", "taraj", "tarka", "táska", "tavaszi", "tavasz",
    "távcső", "taxi", "tea", "tehén", "tej", "tejföl", "tejszín",
    "teknő", "teknős", "tél", "télapó", "telefon", "telek", "templom",
    "tenger", "tenisz", "tenyér", "tepsi", "tér", "terasz", "terem",
    "térkép", "termés", "terv", "testvér", "tető", "teve", "tigris",
    "tilinkó", "tinta", "tipp", "tiszta", "titok", "tojás", "toll",
    "tolmács", "tompa", "torna", "tornác", "torony", "torta", "tópart",
    "tök", "tölgy", "tölcsér", "tömb", "törpe", "tövis", "traktor",
    "tréfa", "trikó", "trombita", "trón", "tudás", "tudós", "tuja",
    "tulipán", "turista", "túró", "tűz", "tűzhely", "tűzőgép", "tükör",
    "tündér", "türelem", "tüske", "tyúk",
    "uborka", "udvar", "ugrás", "ujj", "unoka", "uszoda", "utca",
    "utas", "útjelző", "útlevél", "újság", "úszó", "űrhajó", "üst",
    "üveg", "üzenet", "üzlet",
    "vacak", "vad", "vadász", "vágány", "vaj", "váll", "válasz",
    "vanília", "vár", "város", "varjú", "varázs", "vas", "vasárnap",
    "vasút", "vatta", "váza", "vázlat", "védő", "vékony", "vendég",
    "veranda", "veréb", "vers", "verseny", "vetés", "vezér", "viasz",
    "vidám", "vidék", "vidra", "vihar", "világ", "villa", "villám",
    "villamos", "viola", "virág", "virágos", "virsli", "vitorla", "víz",
    "vízesés", "víziló", "vödör", "völgy", "vörös", "vulkán",
    "zab", "zálog", "zár", "zápor", "zászló", "zebu", "zebra", "zene",
    "zenész", "zengő", "zerge", "zivatar", "zokni", "zongora", "zöld",
    "zöldség", "zömök", "zuzmó", "zsák", "zsámoly", "zseb", "zsemle",
    "zsiráf", "zsír", "zsúr",
]


def strip_accents(w: str) -> str:
    return w.translate(ACCENT_MAP)


def is_clean(w: str, min_len: int = 3) -> bool:
    if not (min_len <= len(w) <= 8):
        return False
    if not HU_LOWER_RE.match(w):
        return False
    if w in STOPWORDS or w in BLOCKED_EXACT:
        return False
    for bad in BLOCKED_SUBSTRINGS_CLEAN:
        if bad in w:
            return False
    return True


def main() -> int:
    if not DIC_PATH.exists():
        print(f"ERROR: {DIC_PATH} not found", file=sys.stderr)
        return 1
    if not FREQ_PATH.exists():
        print(f"ERROR: {FREQ_PATH} not found", file=sys.stderr)
        return 1

    # Load all valid lowercase base lemmas from hu_HU.dic
    dic_words: set[str] = set()
    with DIC_PATH.open("r", encoding="utf-8", errors="ignore") as f:
        next(f, None)
        for line in f:
            raw = line.strip().split("/")[0].split("\t")[0]
            if is_clean(raw, min_len=3):
                dic_words.add(raw)

    selected: list[str] = []
    seen_ascii: set[str] = set()

    def try_add(w: str, min_len: int = 3) -> bool:
        if not is_clean(w, min_len=min_len):
            return False
        if w not in dic_words:
            return False
        a = strip_accents(w)
        if a in seen_ascii:
            return False
        seen_ascii.add(a)
        selected.append(w)
        return True

    # 1) Add concrete vivid priority words first
    for w in PRIORITY_WORDS:
        if len(selected) >= TARGET_COUNT:
            break
        try_add(w, min_len=3)

    print(f"Priority words added: {len(selected)}")

    # 2) Fill remaining slots strictly from modern spoken Hungarian frequency list
    #    (hu_50k.txt) intersected with hu_HU.dic, highest frequency first.
    #    Require >= 4 chars here to avoid dull 3-letter particles.
    with FREQ_PATH.open("r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            if len(selected) >= TARGET_COUNT:
                break
            parts = line.strip().split()
            if not parts:
                continue
            w = parts[0]
            try_add(w, min_len=4)

    assert len(selected) == TARGET_COUNT, f"Only found {len(selected)} words, need {TARGET_COUNT}"
    selected.sort()

    # Final invariants
    assert len(set(selected)) == TARGET_COUNT
    assert len({strip_accents(w) for w in selected}) == TARGET_COUNT
    assert all(3 <= len(w) <= 8 and HU_LOWER_RE.match(w) for w in selected)

    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    payload = " ".join(selected)
    js = (
        "// Auto-generated by scripts/build-hu-wordlist.py (hu_HU.dic + modern Hungarian frequency list)\n"
        f"// {TARGET_COUNT} unique everyday Hungarian words (11 bits/word), min 3 chars, ASCII-collision-free.\n"
        f"window.NORMAKLUB_HU_WORDS = {json.dumps(payload, ensure_ascii=False)}.split(' ');\n"
    )
    OUT_PATH.write_text(js, encoding="utf-8")
    print(f"Wrote {TARGET_COUNT} modern everyday words to {OUT_PATH} ({len(js.encode('utf-8'))} bytes)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
