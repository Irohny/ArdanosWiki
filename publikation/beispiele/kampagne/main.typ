// ============================================================
//  Beispiel: Kampagne · „Schatten der Zeit“
//  Kompilieren (vom Repo-Root):
//    typst compile --root . publikation/beispiele/kampagne/main.typ
// ============================================================

#import "../../vorlage.typ": *

#kampagne(
  "Schatten der Zeit",
  untertitel: "Kampagne · Stufe 1 bis 10 · Kaiserreich Ardanos",
  logo: "../World/Images/dnd_logo.svg",
  [

  #kampagnenprofil((
    ("Stufen", "1 – 10"),
    ("Spieler:innen", "3 – 5"),
    ("Region", "Kaiserreich Ardanos, Schwerpunkt Luminara und Drakmora"),
    ("Ton", "Verschwörung, Zeitmagie, Höfepolitik"),
    ("Zeitraum", "Jahr 2160 n.d.D. bis 2162 n.d.D."),
  ))

  = Prämisse

  #initiale("I", [
    Im Jahre #strong([2160 n.d.D.]) entsandte Kaiser
    #verweis([Elyander Goldschild]) fünf seiner treuesten Paladine,
    um den alten Mythen um die fünf
    #verweis([Artefakten der Urzeit]) nachzugehen. Keiner von ihnen
    kehrte zurück.
  ])

  Hinter allem steht der #verweis([Zeitdieb]):
  #verweis([Reodemus]), der mit der Zeitmagie des Urdämons
  #verweis([Ephazul]) das Schicksal der fünf Helden manipulierte,
  um die Artefakte unter seine Kontrolle zu bringen und das
  #verweis([Ritual des letzten Krieges]) zu vollenden.

  Was der Zeitdieb nicht weiß: An den Orten, an denen die
  Artefakte ruhen, liegen auch die
  #verweis([Siegel der Ewigkeit]). Brechen diese Siegel, ist der
  Dämon wieder frei.

  #glosse(
    [Die Kampagne lebt von den #strong([fünf Siegeln]) als
    Hauptstruktur. Jedes Siegel ist ein eigener Bogen — aber
    nur, solange es noch intakt ist. Ein gebrochenes Siegel
    verändert den Rest der Kampagne dauerhaft.],
    titel: "Struktur",
    variant: "info",
  )

  = Auslöser

  #abschnitt("Die Vision")

  #verweis([Selene Drachenruf]), Erzmagierin der Vorhersehung,
  sieht eine Heldengruppe, die das Schicksal des Kaiserreichs
  entscheidet. Sie beauftragt #verweis([Varian Schattentänzer]),
  die Helden in #verweis([Luminara]) zu versammeln und sie auf
  die Gerüchte um das Attentat auf den
  #strong([Fürstenball]) anzusetzen.

  #abschnitt("Selvian Korth")

  Parallel zieht #verweis([Selvian Korth]) unter dem Alias
  #verweis([Shien Valtrok]) durchs Netz. Er plant,
  #verweis([Reodemus]) zu töten — und damit das Chaos zu
  entfachen, in dem er die Organisation zerschlagen will.

  #geheimnis(
    [#verweis([Selvian Korth]) geht ein Bündnis mit
    #verweis([Elaena Silberhand]) ein. Gemeinsam finden sie
    Informationen über das Verschwinden von
    #verweis([Candamir Silberhand]) und
    #verweis([Edran Tiefstrom]) — der Hebel, der die Geschichte
    ins Rollen bringt.],
  )

  = Bogen I: Das Attentat auf dem Fürstenball

  #abschnitt("Sitzung 1 · Der Ball")

  Luminara, Hofstaat, Abendlicht. Die Helden werden als
  Ehrengäste vorgestellt. Drei Fäden laufen parallel:

  #tabelle((
    ("Faden", "Ziel", "Akteure"),
    ("Aufklärung", "Attentäter identifizieren", "Selvian Korth, Stadtwache"),
    ("Schutz", "Den Kaiser durch die Nacht bringen", "Paladine, Helden"),
    ("Spur", "Zeitspur am Saal finden", "Selene Drachenruf"),
  ))

  #abschnitt("Begegnung: Lady Seress")

  #verweis([Lady Seress]) stellt sich den Helden als Hofdame
  vor — Reodemus hat sie angesetzt, #verweis([Elaena
  Silberhand]) zu finden — und die Helden zu testen.

  #statblock("Lady Seress", meta: "Mensch, Hofattentäterin · neutral böse · Stufe 4 (1.100 EP)", [
    #statfuehler((
      ("STR", "12 (+1)"), ("GES", "16 (+3)"), ("KON", "13 (+1)"),
      ("INT", "15 (+2)"), ("WEI", "14 (+2)"), ("CHA", "17 (+3)"),
    ))
    #statabschnitt("Eigenschaften")
    #statzeile("Rüstungsklasse", "13 (Hemdweste + Schild)")
    #statzeile("Trefferpunkte", "41 (8W8 + 8)")
    #statzeile("Bewegung", "9 m")
    #statabschnitt("Fähigkeiten")
    #vierte("Flüstergift")
    #statzeile("Vorteil", "Malus −4 auf Rettungswürfe gegen Gift, falls unvorbereitet")
  ])

  #glosse(
    [Lady Seress ist kein endgültiger Gegner. Wer ihre Spur
    sauber verfolgt, findet in #strong([Sitzung 3]) die erste
    Zeitfalle — und damit den Beweis, dass der Zeitdieb bereits
    in Luminara war.],
    titel: "Spätere Nutzung",
    variant: "warnung",
  )

  = Die fünf Siegel

  Jedes Siegel liegt neben einem Artefakt der Urzeit und
  bewacht es.

  #tabelle((
    ("Siegel", "Artefakt", "Region", "Status"),
    ("Siegel des Lebens", "Samen der Sonne", "Dämmerwald", "intakt"),
    ("Siegel der Natur", "–", "–", "unbekannt"),
    ("Siegel der Ordnung", "–", "Drakmora", "beobachtet"),
    ("Siegel der Schöpfung", "Maske der ersten Täuschung", "Luminara", "bedroht"),
    ("Siegel des Todes", "–", "Schwarzklamm", "verschlossen"),
  ))

  #v(1.5em)
  #fleuron()
  #v(1em)

  #align(center, [
    #set text(size: 8.5pt, style: "italic", fill: tusch-3)
    Ardanos · Kampagne · Spielleiterfassung · Version 0.3 · Dezember 2026
  ])

  ],
)
