# Elegant bootstrap sablon

A HTML kimenet ezt a sablont használja — a `make html`, a `make onehtml` és a
`make mintajat` is. A parancs: `--template=sablonok/elegant-bootstrap/template.html`.

## Eredet

| Fájl | Honnan | Licenc |
|---|---|---|
| `template.html` | [ryangrose/easy-pandoc-templates](https://github.com/ryangrose/easy-pandoc-templates), `html/elegant_bootstrap_menu.html`, `948e28e5` | **GPL-3.0** |
| `css/elegant_bootstrap.css` | ugyanaz a repository, `948e28e5` | **GPL-3.0** |
| `adaptive/` (template.css, script.js, jquery.sticky-kit.js, menu/) | [diversen/pandoc-bootstrap-adaptive-template](https://github.com/diversen/pandoc-bootstrap-adaptive-template), `959c3622` | Apache-2.0 |
| `js/jquery-2.2.1.min.js` | code.jquery.com | MIT |
| `kiegeszito.css` | helyi | a könyv licencével együtt |

A két LICENSE fájlt megtettük ide a fájlba.

## Mi változott az eredeti sablonhoz képest

1. A CDN hivatkozások (jsdelivr, code.jquery.com) **helyi** fájlokat töltenek be, így a
   build internet nélkül is lefut, és az `--embed-resources` be tudja ágyazni őket az
   egyoldalas HTML-be.
2. Kivettem a video.js és a MathJax hivatkozásait. A `$math$` blokk megmaradt: ha kell
   képlet, a `--mathjax` kapcsoló úgyis behozza.

## Licencfigyelem

A sablon GPL-3.0, külön kivétel nélkül. A sablon csak megjelenítő: a pandoc és az upstream gyakorlata szerint a generált
dokumentumra nem terjed ki a GPL, de ez a kérdés nem mindenki számára világos, és a
könyv licencét (specifikáció 15. és 17. pont) még nem döntöttük el. Amíg ez nincs
letisztázva:

- a HTML a **nézegetés és az egyeztetés** formátuma,
- a kiadási útvonal a PDF és az EPUB (pandoc saját, GPL-mentes sablonjai),
- ha a webes hely lesz a fő szándék, váltsunk Apache/MIT licencű HTML sablonra, vagy
  kérjünk engedélyt. A `make` többi célja érintetlen marad.

## Frissítés

```sh
git clone --depth 1 https://github.com/ryangrose/easy-pandoc-templates /tmp/ept
git clone --depth 1 https://github.com/diversen/pandoc-bootstrap-adaptive-template /tmp/pbat
cp /tmp/ept/css/elegant_bootstrap.css css/
rm -rf adaptive && mkdir adaptive
cp /tmp/pbat/template.css /tmp/pbat/script.js /tmp/pbat/jquery.sticky-kit.js adaptive/
cp -R /tmp/pbat/menu adaptive/
```

A `template.html` fenti módosításai után az újabb upstream verziót kézzel kell
egyeztetni. Jegyezd fel a commit dátumát a specifikáció 21. pontjában.
