// ============================================================
//  Grimoire-Design · basierend auf dem „frei (Grimoire)“-Theme
//  der dndiety-App (~/Intern/dndiety, docs/design/mockups)
//
//  Pergament, Gold, Rubrik-Rot · Grenze Gotisch + Alegreya
//  Für Typst 0.15 (native Gradienten, neue Show-Regel-Syntax)
// ============================================================

// ---------- Farben ------------------------------------------------
#let pergament = rgb("#efe3c6")
#let pergament-tief = rgb("#d9c59c")
#let folio = rgb("#f8f0dc")
#let folio-2 = rgb("#f1e5c8")
#let folio-3 = rgb("#e7d6b1")
#let rahmen = rgb("#b49a6a")
#let rahmen-weich = rgb("#d6c39b")
#let tusch = rgb("#23180f")
#let tusch-2 = rgb("#4e3d2a")
#let tusch-3 = rgb("#85704f")
#let rubrik = rgb("#9b2614")
#let rubrik-tief = rgb("#741a0c")
#let auf-rubrik = rgb("#fff4dc")
#let gold = rgb("#a87a22")
#let gold-hell = rgb("#e7c46d")
#let gold-wasch = rgb("#f3e1b0")
#let lapis = rgb("#27477a")
#let patina = rgb("#3d7a63")
#let bernstein = rgb("#b5701a")

// Statblock
#let statgrund = rgb("#f4e7c4")
#let stattitel = rgb("#8a1f0f")
#let stattext = rgb("#2a1d10")

// ---------- Schriften --------------------------------------------
#let f-gotisch = "Grenze Gotisch"
#let f-buch = "Alegreya"
#let f-klein = "Alegreya SC"

// ---------- Buchdaten (von den Vorlagen befüllt) ------------------
#let buch = (
  titel: "Ardanos",
  seite: "a5",
  seitenrandausmaße: (top: 2.5cm, bottom: 2.4cm, left: 2.1cm, right: 2.1cm),
)

// ---------- Gradienten (dndiety-Optik) ---------------------------
#let kanten-gradient = gradient.linear(
  rgb("#6e3a0c"), rgb("#e2b45a"), rgb("#6e3a0c"),
  angle: 0deg, relative: "self",
)

#let rubrik-gradient = gradient.linear(
  rgb("#8a1f0f"), rgb("#8a1f0f00"),
  angle: 0deg, relative: "self",
)

#let rahmen-gradient = gradient.linear(
  rgb("#b49a6a00"), rgb("#b49a6a"),
  angle: 0deg, relative: "self",
)

#let gold-gradient = gradient.linear(
  rgb("#a87a2200"), rgb("#a87a22"),
  angle: 0deg, relative: "self",
)

// ---------- Ornamente --------------------------------------------
// Kleine Rhomben (das Diamant-Motiv des Designs)
#let rhombus-mini(farbe: gold) = rotate(45deg, box(width: 4.5pt, height: 4.5pt, fill: farbe))

// Verlaufs-Kante (braun → gold → braun) für Statblocks
#let kante() = box(width: 100%, height: 5pt, fill: kanten-gradient)

// Trennlinie mit Rhomb in der Mitte.
// Tabelle mit 1fr-Spalten: Die 100%-Boxen in den fr-Zellen
// zwingen die Tabelle auf die volle Textbreite (0.15-Quirk:
// Grids/Tabellen sind sonst nur naturschmal).
#let fleuron() = table(
  columns: (1fr, auto, 1fr),
  column-gutter: 12pt,
  align: center,
  stroke: none,
  [
    #box(width: 100%, height: 1pt, fill: rahmen-gradient)
  ],
  [
    #rhombus-mini()
  ],
  [
    #box(width: 100%, height: 1pt, fill: gradient.linear(
      rgb("#b49a6a"), rgb("#b49a6a00"),
      angle: 0deg, relative: "self",
    ))
  ],
)

// Eckornament (doppelte L-Linie mit Punkt)
#let ecke(pos: "links-oben") = {
  let name = if pos == "links-oben" { "links_oben" }
    else if pos == "rechts-oben" { "rechts_oben" }
    else if pos == "links-unten" { "links_unten" }
    else { "rechts_unten" }
  image("assets/ecke_" + name + ".png", width: 26pt)
}

// Wachssiegel
#let siegel(durchmesser: 26pt) = image("assets/siegel.png", width: durchmesser)

// ---------- Seitenlayout -----------------------------------------
#let seitenkopf(titel) = place(
  center,
  text(size: 8.5pt, font: (f-klein,), tracking: 0.14em, fill: tusch-3, titel),
)

// Hinweis: `rotate` ist in 0.15 block-stufig und würde im Fließtext
// Zeilenumbrüche erzwingen — deshalb hier in einer inline-Box.
#let seitenfuss() = context place(
  center,
  [
    #box(rotate(45deg, box(width: 4.5pt, height: 4.5pt, fill: gold)))
    #h(7pt)
    #text(size: 9pt, fill: tusch-3, counter(page).display())
    #h(7pt)
    #box(rotate(45deg, box(width: 4.5pt, height: 4.5pt, fill: gold)))
  ],
)

// ---------- Basis-Typografie ---------------------------------------
// ACHTUNG: set-/show-Regeln aus importierten Dateien gelten NIE in
// der importierenden Datei (Typst-Semantik). Deshalb stehen alle
// Regeln unten in der `styling()`-Funktion, mit der die Vorlagen
// das gesamte Dokument umwickeln (offizielles Template-Muster).

// ---------- Überschriften -----------------------------------------
// Eigener Counter: die heading-Counter von 0.15 zählen nur
// nummerierte Headings und kennen kein `level`-Argument.
#let kapitel-counter = counter("kapitel")
#let kapitel-stil = it => {
  kapitel-counter.step()
  // pagebreak(weak) darf in 0.15 nicht IN einem Container stehen —
  // deshalb vor dem Block per Content-Verkettung.
  pagebreak(weak: true) + block([
    #set par(first-line-indent: 0em, spacing: 0.55em)
    #v(0.8cm)
    #set text(size: 9pt, font: (f-klein), tracking: 0.16em, fill: rubrik)
    Kapitel #context kapitel-counter.display()
    #v(0.4em)
    #set text(font: (f-gotisch), size: 22pt, fill: tusch)
    #it.body
    #v(0.35em)
    #fleuron()
    #v(0.9em)
  ])
}

#let abschnitt-stil = it => block([
  #v(1.6em)
  #set par(first-line-indent: 0em)
  #set text(font: (f-gotisch), size: 15pt, fill: tusch)
  #it.body
  #v(0.25em)
  #box(width: 2.4cm, height: 1.2pt, fill: gold)
  #v(0.6em)
])

#let unterabschnitt-stil = it => block([
  #v(1.2em)
  #set text(size: 11pt, weight: "bold", fill: tusch-2)
  #it.body
  #v(0.4em)
])

#let vierte-stil = it => block([
  #v(1em)
  #set text(size: 8.5pt, font: (f-klein), weight: "bold", tracking: 0.08em, fill: rubrik)
  #it.body
  #v(0.3em)
])

#let verzeichniss(titel: "Inhalt") = [
  #set par(first-line-indent: 0em)
  #align(center, text(size: 18pt, font: (f-gotisch), fill: tusch, titel))
  #v(0.3em)
  #fleuron()
  #v(0.7em)
  #outline(title: none, depth: 2, indent: 0.3cm)
]

// ---------- Titelseite --------------------------------------------
#let titelseite(
  titel,
  untertitel: none,
  art: "One-Shot",
  autor: "Ardanos · Spielleitung",
  logo: none,
  seite: "a5",
) = {
  // Eine einzige Vollseiten-Box (gestapelte 100%-Boxen würden die
  // Seite überlaufen und den Inhalt nach „Seite 2“ drücken).
  // Doppellinie = Rahmen der äußeren + Rahmen der inneren Box.
  // Ecken und Inhalt sind place-Kinder der inneren Box; die
  // Vertikalzentrierung läuft über dy (Prozent) statt height:100%.
  page(
    paper: seite,
    margin: 0pt,
    fill: tusch,
    header: none,
    footer: none,
    numbering: none,
    box(width: 100%, height: 100%, stroke: (thickness: 1.5pt, paint: gold), [
      #pad(5pt, box(width: 100%, height: 100%, stroke: (thickness: 0.6pt, paint: gold-hell), [
        #place(top + left, ecke(pos: "links-oben"))
        #place(top + right, ecke(pos: "rechts-oben"))
        #place(bottom + left, ecke(pos: "links-unten"))
        #place(bottom + right, ecke(pos: "rechts-unten"))
        #place(top + center, dy: 34%, [
          #set par(first-line-indent: 0em, spacing: 0.4em)
          #set text(fill: gold-wasch)
          // Art-Kicker: Tabelle in 9-cm-Box (volle Breite der Box)
          #box(width: 9cm, table(
            columns: (1fr, auto, 1fr),
            column-gutter: 10pt,
            align: center,
            stroke: none,
            [
              #box(width: 100%, height: 1pt, fill: gradient.linear(
                rgb("#a87a22"), rgb("#a87a2200"),
                angle: 0deg, relative: "self",
              ))
            ],
            [
              #align(center, [
                #set text(size: 9pt, font: (f-klein), weight: "bold", tracking: 0.3em, fill: gold-hell)
                #upper(art)
              ])
            ],
            [
              #box(width: 100%, height: 1pt, fill: gradient.linear(
                rgb("#a87a2200"), rgb("#a87a22"),
                angle: 0deg, relative: "self",
              ))
            ],
          ))
          #v(1.2em)
          #if logo != none {
            [
              #align(center, image(logo, width: 3.6cm))
              #v(1em)
            ]
          }
          #align(center, [
            #set text(font: (f-gotisch), size: 26pt, fill: gold-wasch)
            #titel
          ])
          #v(0.5em)
          #box(width: 9cm, fleuron())
          #if untertitel != none {
            [
              #v(1em)
              #align(center, [
                #set text(size: 10.5pt, style: "italic", fill: pergament-tief)
                #untertitel
              ])
            ]
          }
          #v(2.4em)
          #align(center, [
            #set text(size: 8.5pt, font: (f-klein), tracking: 0.2em, fill: rahmen)
            #autor
          ])
        ])
      ]))
    ]),
  )
  pagebreak()
}

// ---------- Folie (Karte mit Doppellinie) --------------------------
// Doppellinie: Rahmen der äußeren Box + Rahmen der inneren Box.
// Die Ecken sind place-Kinder der inneren Box (Position relativ
// zu deren Kante) — nicht gestapelte Boxen danach.
#let folie(inhalt, titel: none, ecken: false) = {
  box(width: 100%, fill: folio, stroke: (thickness: 1pt, paint: rahmen), [
    #pad(3pt, box(width: 100%, stroke: (thickness: 0.6pt, paint: rahmen-weich), [
      #pad(top: 0.22cm, bottom: 0.22cm, left: 0.26cm, right: 0.26cm, [
        #if titel != none {
          [
            #set text(font: (f-gotisch), size: 12.5pt, fill: tusch)
            #titel
            #v(3pt)
            #box(width: 100%, height: 0.8pt, fill: rahmen-weich)
            #v(0.14cm)
          ]
        }
        #inhalt
      ])
      #if ecken {
        place(top + left, ecke(pos: "links-oben"))
        place(top + right, ecke(pos: "rechts-oben"))
        place(bottom + left, ecke(pos: "links-unten"))
        place(bottom + right, ecke(pos: "rechts-unten"))
      }
    ]))
  ])
}

// ---------- Abzeichen ----------------------------------------------
#let abzeichen(inhalt, farbe: tusch-2) = {
  box(
    fill: rgb("#85704f1a"),
    stroke: (thickness: 0.8pt, paint: farbe),
    [
      #set text(size: 7.5pt, font: (f-klein), weight: "bold", tracking: 0.07em, fill: farbe)
      #pad(top: 1pt, bottom: 1pt, left: 6pt, right: 6pt, inhalt)
    ],
  )
}

// ---------- Statblock ----------------------------------------------
#let statblock(titel, meta: none, inhalt) = {
  box(width: 100%, fill: statgrund, [
    #place(top + center, kante())
    #place(bottom + center, kante())
    #pad(top: 0.3cm, bottom: 0.28cm, left: 0.34cm, right: 0.34cm, [
      #set text(font: (f-buch), size: 9.5pt, fill: stattext)
      #set par(first-line-indent: 0em, spacing: 0.3em)
      #text(size: 11.5pt, font: (f-klein), weight: "bold", tracking: 0.03em, fill: stattitel, titel)
      #if meta != none {
        [
          #v(2pt)
          #text(size: 8.5pt, style: "italic", fill: tusch-2, meta)
        ]
      }
      #v(4pt)
      #box(width: 100%, height: 2pt, fill: rubrik-gradient)
      #v(5pt)
      #inhalt
    ])
  ])
}

// Sechs Attribut-Werte: statfuehler(("STR", "11 (+0)"), ("GES", "16 (+3)"), ...)
#let statfuehler(werte) = grid(
  columns: 6,
  column-gutter: 4pt,
  align: center,
  // For-Loops in Grid-Body erzeugen in 0.15 kein korrektes
  // Zell-Layout — Zellen per Spread (`..`) aus einem
  // Content-Array (wie bei `tabelle`).
  ..werte.map(p => [
    #text(size: 7pt, font: (f-klein), weight: "bold", tracking: 0.08em, fill: stattitel, p.at(0))
    #v(1.5pt)
    #text(size: 8.5pt, fill: stattext, p.at(1))
  ]),
)

#let statabschnitt(titel) = [
  #v(5pt)
  #set text(size: 9.5pt, font: (f-klein), weight: "bold", tracking: 0.04em, fill: stattitel)
  #titel
  #box(width: 100%, height: 0.7pt, fill: stattitel)
]

// Rein als Code (KEIN Markup-Block): `#expr + rest` würde den
// Rest als Fließtext wörtlich rendern. `text(...)[:]` wiederum
// würde als Slice-Access geparst.
#let statzeile(etikett, wert) = text(fill: stattitel, weight: "bold", etikett) + text(" : ") + wert

// ---------- Glosse (Randbemerkung) ---------------------------------
// Einzelne 1fr-Spalte: die Absatz-Zelle streckt die Tabelle auf
// die volle Textbreite. Akzentlinie = linke Stroke-Kante.
// Der Inhalt sitzt in EINER Box, damit es genau eine Zelle bleibt
// (jede Absatzzeile in einer Tabellen-Body würde eine Zelle sein).
#let glosse(inhalt, variant: "info", titel: none) = {
  let farben = (
    info: (lapis, rgb("#27477a14")),
    warnung: (bernstein, rgb("#b5701a14")),
    gefahr: (rubrik, rgb("#9b261414")),
    geheim: (patina, rgb("#3d7a6314")),
  )
  let (f, f-weich) = farben.at(variant)
  table(
    columns: (1fr,),
    fill: f-weich,
    // Stroke-Funktion: Ein wörtliches partielles Dict füllt die
    // fehlenden Seiten mit dem 0.15er-Default (sichtbarer Rahmen);
    // eine Funktion zeichnet nur die angegebenen Seiten.
    stroke: (x, y) => (left: (paint: f, thickness: 4pt)),
    inset: (x: 0.24cm, y: 0.14cm),
    [
      #box(width: 100%, [
        #set text(size: 9pt, style: "italic", fill: tusch-2)
        #set par(first-line-indent: 0em, spacing: 0.35em)
        #if titel != none {
          [
            #set text(size: 8pt, font: (f-klein), weight: "bold", tracking: 0.08em, fill: f, style: "normal")
            #titel
            #v(3pt)
            #set text(fill: tusch-2, style: "italic")
          ]
        }
        #inhalt
      ])
    ],
  )
}

// ---------- Versiegelte Notiz (Geheimnis) --------------------------
// Box + Grid statt Tabelle: In 0.15 zeichnen Tabellen mit
// (auto, 1fr) Fill/Stroke nur um den Inhaltsbereich der Zelle,
// nicht um die volle Spaltenbreite — das ließ am rechten Rand
// eine abgeschnittene Linie zurück. Die Box liefert den
// sauberen Vollbreiten-Rahmen, das Grid die Siegel-/Text-Anordnung.
#let geheimnis(inhalt, beschriftung: "Versiegelt · nur für die Spielleitung") = {
  box(width: 100%, fill: gold-wasch, stroke: (paint: gold, thickness: 0.8pt), [
    #grid(
      columns: (auto, 1fr),
      column-gutter: 12pt,
      ..(
        pad(top: 0.18cm, bottom: 0.18cm, left: 0.24cm, right: 0cm, siegel(durchmesser: 24pt)),
        pad(top: 0.18cm, bottom: 0.18cm, left: 0cm, right: 0.24cm, [
          #set par(first-line-indent: 0em, spacing: 0.35em)
          #text(size: 8pt, font: (f-klein), weight: "bold", tracking: 0.08em, fill: rubrik, upper(beschriftung))
          #v(4pt)
          #set text(size: 9pt, style: "italic", fill: tusch-2)
          #inhalt
        ]),
      ),
    )
  ])
}

// ---------- Tabelle ------------------------------------------------
// tabelle(zeilen) — 2D-Array von Strings, erste Zeile = Kopfzeile.
// Zellen werden per Loop aus dem geflachten Array erzeugt
// (2D-Arrays dürfen nicht direkt als Table-Body stehen).
// 1fr-Spalten mit Absatz-Zellen → volle Textbreite.
#let tabelle(zeilen) = {
  let n = zeilen.at(0).len()
  let kol = (1fr, 1fr, 1fr, 1fr, 1fr, 1fr).slice(0, n)
  let kopf = zeilen.at(0).map(
    z => text(size: 8.5pt, font: (f-klein), weight: "bold", tracking: 0.06em, fill: rubrik, z),
  )
  let daten = zeilen
    .slice(1)
    .map(zeile => zeile.map(z => text(size: 9.5pt, fill: tusch, z)))
  // Zellen per Spread (`..`) aus Content-Arrays — For-Loops in der
  // Tabellen-Body erzeugen in 0.15 kaputtes Zell-Layout.
  table(
    columns: kol,
    // Dickes Rubrik-Linial unter der Kopfzeile (y == 0),
    // darüber weiche Trennlinien.
    stroke: (x, y) => if y == 0 {
      (bottom: (paint: rubrik, thickness: 1.6pt))
    } else {
      (bottom: (paint: rahmen-weich, thickness: 0.7pt))
    },
    inset: (x: 9pt, y: 5pt),
    ..kopf,
    ..daten.flatten(),
  )
}

// ---------- Schlüssel-Wert-Profil ----------------------------------
// profil(("Spieler:innen", "3–5"), ("Stufen", "4–6"), ...)
// (auto, auto): Block in Inhaltsbreite, Werte umschreiben sich
// bis zur Textbreite. (3.4-cm-Festspalte ließ Grid/Tabellen
// in 0.15 kollabieren.)
#let profil(eintraege) = {
  table(
    columns: (auto, auto),
    row-gutter: 6pt,
    column-gutter: 12pt,
    stroke: none,
    ..eintraege.map(eintrag => (
      text(size: 8pt, font: (f-klein), weight: "bold", tracking: 0.08em, fill: tusch-3, eintrag.at(0)),
      text(size: 9.5pt, fill: tusch, eintrag.at(1)),
    )).flatten(),
  )
}

// ---------- Chronik (Zeitleiste) ------------------------------------
// chronik(("2160 n.d.D.", "Der Kaiser entsendet fünf Paladine …"), ...)
// (auto, auto, 1fr): Jahrszahl + Rhomb naturschmal, das Ereignis
// als Absatz in der 1fr-Spalte streckt die Zeile auf Textbreite.
#let chronik(eintraege) = {
  table(
    columns: (auto, auto, 1fr),
    column-gutter: 10pt,
    row-gutter: 8pt,
    stroke: none,
    ..eintraege.map(eintrag => (
      text(size: 9pt, font: (f-gotisch), fill: rubrik, eintrag.at(0)),
      text(size: 8pt, fill: gold, "◆"),
      text(size: 9.5pt, fill: tusch-2, eintrag.at(1)),
    )).flatten(),
  )
}

// ---------- Abbildung -----------------------------------------------
#let abbildung(pfad, caption: none, breite: 100%) = {
  box(width: 100%, fill: folio, stroke: (thickness: 0.8pt, paint: rahmen), [
    #pad(5pt, [
      #pad(0.14cm, image(pfad, width: breite))
      #if caption != none {
        [
          #v(6pt)
          #align(center, text(size: 8.5pt, style: "italic", fill: tusch-3, caption))
          #v(4pt)
        ]
      }
    ])
  ])
}

// ---------- Verweis (Wiki-Link-Stil) --------------------------------
#let verweis(ziel) = underline(
  stroke: (paint: rubrik, dash: "dotted"),
  [
    // rotate ist in 0.15 block-stufig — in eine inline-Box
    // setzen, damit der Rhomb im Fließtext nicht umbricht.
    #box(rotate(45deg, box(width: 4pt, height: 4pt, fill: gold)))
    #h(3pt)
    #text(fill: rubrik, weight: "medium", ziel)
  ],
)

// ---------- Initiale (verschnörkelter Absatzanfang) -----------------
// Der große Buchstabe ist ein Inline-Element am Absatzanfang:
// die Zeile bricht automatisch drumherum (kein Grid — das wäre
// naturschmal und riss die Absatzflöße). Die
// first-line-indent-Regel bleibt per block-Parameter eingezäunt.
#let initiale(buchstabe, rest) = block([
  #show par: set par(first-line-indent: 0em)
  #text(size: 2.9em, font: (f-gotisch), fill: rubrik, buchstabe)
  #h(0.12em)
  #rest
])

// ============================================================
//  Styling: wickelt das ganze Dokument ein
//
//  set-/show-Regeln aus einer importierten Datei gelten nicht in
//  der importierenden Datei (Typst-Semantik). Deshalb bündeln wir
//  hier alle Regeln in einer Funktion und wenden sie über eine
//  "everything"-Show-Regel an:  #show: styling
//
//  Die Vorlagen (oneshot/welt/kampagne) machen genau das.
// ============================================================
#let styling(inhalt) = {
  // Basis-Typografie
  set text(font: (f-buch,), size: 10pt, fill: tusch)
  set par(justify: true, spacing: 0.5em, first-line-indent: 0.6em)

  // Links
  show link: set text(fill: rubrik)

  // Tabellenzellen: linksbündig — justierte schmale Spalten
  // erzeugen große Wortlücken. (Gilt für alle Tabellen, auch
  // Glosse und Geheimnis; dort ist es optisch unschädlich.)
  show table.cell: set par(justify: false)

  // Überschriften
  show heading.where(level: 1): kapitel-stil
  show heading.where(level: 2): abschnitt-stil
  show heading.where(level: 3): unterabschnitt-stil
  show heading.where(level: 4): vierte-stil

  // Gliederung
  show outline.entry.where(level: 1): set text(size: 10.5pt, font: (f-gotisch), fill: tusch)
  show outline.entry.where(level: 2): set text(size: 9.5pt, fill: tusch-2)
  show outline.entry.where(level: 3): set text(size: 9pt, fill: tusch-3)

  inhalt
}
