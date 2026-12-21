# Publikation · Ardanos-Typst-Vorlagen

Designte PDFs für die D&D-Welt **Ardanos** im Grimoire-Look (Pergament,
Gold, Rubrik-Rot, Grenze-Gotisch/Alegreya). Drei Dokumenttypen:

| Typ        | Vorlagen-Funktion | Beispiel                              |
|------------|-------------------|---------------------------------------|
| One-Shot   | `oneshot(…)`      | `beispiele/oneshot/main.typ`          |
| Weltdaten  | `welt(…)`         | `beispiele/welt/main.typ`             |
| Kampagne   | `kampagne(…)`     | `beispiele/kampagne/main.typ`         |

## Voraussetzungen & Einrichtung

```sh
cd publikation
./setup.sh
```

Das Skript installiert Typst (via Homebrew, falls fehlen), lädt die
Schriften **Alegreya**, **Alegreya SC** und **Grenze Gotisch**
(OFL-Lizenz) nach `~/Library/Fonts` und erzeugt die Ornament-PNGs
(Ecken, Siegel) in `assets/`.

Geprüfte Version: **Typst 0.15.1**.

## Kompilieren

Immer **vom Repo-Root** aus, damit die Pfade (`../World/Images/…`)
auflösen:

```sh
typst compile --root . publikation/beispiele/oneshot/main.typ
typst compile --root . publikation/beispiele/welt/main.typ
typst compile --root . publikation/beispiele/kampagne/main.typ
```

Das Ergebnis liegt neben der Quelle als `main.pdf`.

## Aufbau

```
publikation/
├── design.typ          # Design-Bibliothek: Farben, Ornamente, Komponenten
├── vorlage.typ         # Die drei Vorlagen (oneshot/welt/kampagne) + Bausteine
├── beispiele/
│   ├── oneshot/main.typ
│   ├── welt/main.typ
│   └── kampagne/main.typ
├── assets/             # Eck-Ornamente, Siegel (via tools/ erzeugt)
├── tools/
│   ├── assets_erzeugen.py   # zeichnet die Ornament-PNGs
│   └── fonts_laden.py       # lädt die OFL-Schriften
└── setup.sh
```

### design.typ — die Bausteine

- **`styling(inhalt)`** – wickelt das Dokument ein und wendet alle
  set-/show-Regeln an (Schrift, Überschriften, Gliederung, Tabellen).
  Wichtig: set-/show-Regeln aus einer importierten Datei gelten *nicht*
  in der importierenden Datei (Typst-Semantik) — deshalb laufen alle
  Regeln über diese Funktion.
- **`titelseite(…)`** – eigenständige Vollseite (dunkler „Ledereinband“
  mit Gold-Rahmen, Ecken-Ornamenten, Kicker, Logo, gotischem Titel).
- **`verzeichniss()`** – „Inhalt“ mit Fleuron + Gliederung.
- **`kapitel-stil` / `abschnitt-stil` / …** – die Heading-Stile
  (Kapitel beginnen auf einer neuen Seite, Kicker „Kapitel n“ mit
  eigenem Counter, gotischer Titel, Fleuron).
- **`folie(…, titel:)`** – gerahmte Karte mit Doppelrahmen + Ecken.
- **`ortsblatt(name, fakten, inhalt)`** / **`glaubenskarte(…)`** /
  **`kampagnenprofil(eintraege)`** – Folie-Varianten.
- **`statblock(titel, meta:, inhalt)`** mit **`statfuehler(werte)`**
  (Attribut-Grid), **`statabschnitt(titel)`**, **`statzeile(etikett, wert)`**.
- **`tabelle(zeilen)`** – 2D-Array von Strings, erste Zeile = Kopfzeile.
- **`profil(eintraege)`** – Schlüssel-Wert-Liste (auto, auto).
- **`chronik(eintraege)`** – Zeitleiste mit Jahren und Gold-Rhomben.
- **`glosse(inhalt, titel:, variant:)`** – Randbemerkung mit Farb-Akzent
  (`info`, `warnung`, `gefahr`, `geheim`).
- **`geheimnis(inhalt)`** – versiegelte Notiz (Siegel + Goldrahmen).
- **`initiale(buchstabe, rest)`** – gotische Initiale am Absatzanfang.
- **`verweis(ziel)`** – Wiki-Link-Stil (Rhomb + rot gepunktet unterstrichen).
- **`abzeichen(inhalt)`**, **`abbildung(datei, caption:)`**, **`fleuron()`**.

## Neues Dokument anlegen

```typst
#import "../vorlage.typ": *

#oneshot(
  "Mein Abenteuer",
  untertitel: "…",
  logo: "../World/Images/dnd_logo.svg",
  [
    = Erstes Kapitel
    Text mit #verweis([Wiki-Link]) …
    #glosse([Randbemerkung.], titel: "Hinweis")
    #statblock("Gegner", meta: "…", [
      #statfuehler(("STR", "12 (+1)"), ("GES", "16 (+3)"),
                   ("KON", "13 (+1)"), ("INT", "15 (+2)"),
                   ("WEI", "14 (+2)"), ("CHA", "17 (+3)"))
      #statabschnitt("Eigenschaften")
      #statzeile("Rüstungsklasse", "13 (Hemdweste + Schild)")
    ])
  ]
)
```

`welt(…)` zusätzliches Argument: `kartebild: "../World/Images/Maps/Ardanos.jpg"`
(wird als Vollseite nach der Titelseite gesetzt).

## Typst-0.15-Sonderfälle (bereits beachtet)

Diese Quirks sind in `design.typ`/`vorlage.typ` schon eingebaut —
bei Änderungen daran bitte nicht „zurückmodernisieren“:

- **Tabellen-/Grid-Zellen aus Daten** ausschließlich per Spread
  (`..array.map(…).flatten()`). For-Loops im Tabellen-/Grid-Body
  erzeugen kaputtes Zell-Layout.
- **Tabellen immer `stroke:` setzen** — in 0.15 haben Tabellen einen
  sichtbaren Default-Rahmen; `stroke: none` oder expliziter Wert.
- **Stroke-Funktion** `(x, y) => (bottom: …)` zeichnet nur die
  angegebenen Seiten; ein partielles Dict füllt fehlende Seiten mit
  Default-Rahmen.
- **`rotate(…)` ist block-stufig** → Rhomben immer in `box(…)` wrappen.
- **`pagebreak`** darf nicht in einem Container stehen →
  Content-Verkettung `pagebreak(weak: true) + block(…)`.
- **Eigenständige `page(…)`** (Titelseite) bricht den Fluss schon selbst —
  kein `pagebreak` dahinter (würde eine Leerseite erzeugen).
- **`#expr + rest` in Markup** rendert den Rest wörtlich — Verkettungen
  rein in Code. `#text(…)[ … ]` direkt dahinter wird als Slice-Access
  geparst.

## Troubleshooting

- **Schrift fehlt / „unknown font“:** `atsutil databases -rebuild`,
  Terminal neu öffnen.
- **Ornamente fehlen:** `python3 tools/assets_erzeugen.py`.
- **Relative Pfade nach `../World/…` nicht auffindbar:** vom
  Repo-Root kompilieren (`--root .`), nicht aus `publikation/`.
