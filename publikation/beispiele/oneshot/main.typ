// ============================================================
//  Beispiel: One-Shot · „Das blaue Wrack“
//  Kompilieren (vom Repo-Root):
//    typst compile --root . publikation/beispiele/oneshot/main.typ
// ============================================================

#import "../../vorlage.typ": *

#oneshot(
  "Das blaue Wrack",
  untertitel: "Ein One-Shot für 3–5 Helden der Stufen 3–5",
  logo: "../World/Images/dnd_logo.svg",
  [

  = Prolog: Salz und Asche

  #initiale("B", [
    ereits drei Tage zieht der Geruch von verbranntem Teer über die
    Salzsandbänke. Fischboote bleiben am Steg, die Wette auf die
    nächste Mondflut ist seit Stunden tot. Irgendwo vor der Küste
    liegt etwas, das da nicht hingehört: ein Wrack, dessen Planken
    im Morgengrauen *blau* schimmern.
  ])

  Die Helden werden von der Hafenmeisterin *Dessa Krügel* um Hilfe
  gebeten — sie zahlt #strong([15 Goldstücke]) und das Versprechen,
  dass der Wachturm ihre Schuld tilgt. Wer ablehnt, findet am
  nächsten Morgen eine Muschel mit einer blauen Ader in der Tonne.
  Die Muschel flüstert nachts.

  #glosse(
    [Lasst die Spieler zuerst die Inschrift an der Reling lesen,
    bevor das Wrack gesichtet wird. Die Inschrift:
    „#verweis([Azure Rune])“ — wer sie laut ausspricht, macht sich
    für den Rest des Abends spürbar *wahrnehmbar* für alles,
    was unter der Wasseroberfläche lauert.],
    titel: "Spielleitung · Eröffnung",
    variant: "info",
  )

  = Szene 1: Die Küste der Gezeiten

  Die Helden erreichen das Wrack zur Ebbe. Das Schiff hängt
  schräg in den Sandbänken, der Mast fehlt, die Segel sind zu
  einem bläulichen Tuch vernäht.

  #abschnitt("Die Reling")

  An der Reling ist in runischer Schrift die Bezeichnung der
  #verweis([Azure Rune]) eingeritzt. Die Rune pulsiert alle
  #strong([2 Runden]) schwach — *Int-Prüfung, Schwierigkeitsgrad 12*:
  Wer sie entschlüsselt, erkennt, dass sie ein Bann gegen
  „das Erwachte“ legt, nicht ein Ruf.

  #abschnitt("Das Verdeck")

  Auf dem Verdeck liegen drei Kisten. Zweie sind
  vermoddertes Fischgut. Die dritte ist versiegelt — ein Wachssiegel
  in der Form eines #verweis([Ankers mit gebrochenem Steg]).

  #geheimnis(
    [Die versiegelte Kiste enthält die #strong([Tagebuchseite
    von Kapitän Oren]) und eine #strong([blau gelaufene Karte]).
    Das Tagebuch benennt den „Zeitdieb“ beim Namen. Die Karte
    führt zu einem Punkt unterhalb der #verweis([Schattenopal]) —
    ein möglicher Anknüpfungspunkt an #verweis([Schatten der Zeit]).],
  )

  = Begegnung: Goldhaar

  Bevor das Wrack geplündert wird, stellt sich eine Piratin in den
  Weg: #verweis([Goldhaar]), Mannschaft der #verweis([Schattenopal]).
  Sie behauptet, die Azure Rune gehörte dem #emph([Gespann
  Gnodomir]). Im Zweifel zieht sie das Rapier.

  #statblock("Goldhaar", meta: "Mensch, Pirat · chaotisch neutral · Stufe 1 (200 EP)", [
    #statfuehler((
      ("STR", "11 (+0)"), ("GES", "16 (+3)"), ("KON", "14 (+2)"),
      ("INT", "11 (+0)"), ("WEI", "12 (+1)"), ("CHA", "13 (+1)"),
    ))
    #statabschnitt("Eigenschaften")
    #statzeile("Rüstungsklasse", "14 (Lederrüstung)")
    #statzeile("Trefferpunkte", "39 (6W8 + 12)")
    #statzeile("Bewegung", "9 m")
    #statzeile("Initiative", "+3")
    #statzeile("Passive Wahrnehmung", "13")
    #statzeile("Fertigkeiten", "Akrobatik +5, Heimlichkeit +5, Wahrnehmung +3, Täuschung +3")
    #statabschnitt("Aktionen")
    #vierte("Rapier")
    #statzeile("Treffwurf", "+5, Reichweite 1,8 m")
    #statzeile("Schaden", "1W8 + 3 (stechen)")
    #vierte("Wurfdolche")
    #statzeile("Treffwurf", "+5, Reichweite 6 m / 18 m")
    #statzeile("Schaden", "1W4 + 3 (stoßend)")
  ])

  #glosse(
    [Goldhaar schlägt nicht zuerst zu. Sie will einen
    #strong([Anteilsschein]) an der Beute — wer den verweigert,
    verliert das Duell an der Reling (Fertigkeitswette:
    Athletik vs. Athletik, Schwierigkeitsgrad 12).],
    titel: "Spielleitung · Vermeidung",
    variant: "warnung",
  )

  = Der Schatz

  #tabelle((
    ("Gegenstand", "Wert", "Anmerkung"),
    ("Rapier (versilbert)", "250 GS", "Blauer Film nach dem Waschen"),
    ("Karte der Gezeiten", "–", "Markiert ein Wrack unter der Schattenopal"),
    ("3 × Blauer Trank", "90 GS", "Heilt 1W4 + 1 TP, riecht nach Teer"),
    ("Versiegeltes Tagebuch", "–", "Siehe geheime Notiz"),
  ))

  #v(1em)
  #fleuron()
  #v(1em)

  #align(center, [
    #set text(size: 8.5pt, style: "italic", fill: tusch-3)
    Ardanos · One-Shot · Version 1.0 · November 2026
  ])

  ],
)
