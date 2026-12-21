// ============================================================
//  Beispiel: Weltdaten · „Ardanos — Kompendium der Welt“
//  Kompilieren (vom Repo-Root):
//    typst compile --root . publikation/beispiele/welt/main.typ
// ============================================================

#import "../../vorlage.typ": *

#welt(
  "Ardanos",
  untertitel: "Kompendium der Welt — Regionen, Völker und Zeit",
  logo: "../World/Images/dnd_logo.svg",
  kartebild: "../World/Images/Maps/Ardanos.jpg",
  [

  = Regionen

  #ortsblatt("Mariven", (
    ("Region", "Küste der Gezeiten"),
    ("Volk", "Menschen, Gischtgeborene"),
    ("Bekannt für", "Schildmühlen, Salzhandel, Piratenflotten"),
  ), [
    #initiale("M", [
      Mariven liegt am Mündungsdelta des Großen Flusses, wo das
      Land in Salzsandbänken zerfällt. Die Stadt atmet mit der
      Gezeit: zur Flut öffnen sich die Schleusentore, zur Ebbe
      stinken die Schildmühlen.
    ])

    Die Macht gehört der #verweis([Stadtwache]) und, darunter, dem
    Piratenkommandanten der #verweis([Schattenopal]). Wer in Mariven
    handelt, zahlt Hafenabgabe an beides.

    #tabelle((
      ("Ortsteil", "Charakter", "Gefahr"),
      ("Salzmarkt", "Lärm, Preis, Gerüchte", "Kleinkriminelle"),
      ("Schleusenviertel", "Armut, Schmuggel", "Stadtwache, Schleichhändler"),
      ("Turmpromenade", "Adel, Aussicht", "Späher der Flotte"),
    ))
  ])

  #ortsblatt("Drakmora", (
    ("Region", "Nördliches Felsland"),
    ("Volk", "Menschen, Reitervölker"),
    ("Bekannt für", "Eisenzinnen, Reiterkriege"),
  ), [
    Das Fürstentum #verweis([Drakmora]) ist Stein und Wind. Seine
    #verweis([Eisenzinnen]) sind so alt wie die Erinnerung an
    ihren Bau. Seit #verweis([Lord Vareth Nocthollow]) die
    Nachfolge strittig antritt, ziehen die
    #verweis([Reitervölker der Aschenweite]) immer näher.
  ])

  = Völker und Götter

  #glaubenskarte("Volgrin", "Gott des Krieges · der zu Fesseln gesuchte", [
    Volgrin ist der Gott, den der #verweis([Zeitdieb]) zu töten
    gedenkt. Seine Priester meiden das Wort „Krieg“ — sie sagen
    „Ordnung“ und meinen dasselbe. Sein Symbol ist ein
    gekreuztes Schwert in einer Ringmauer.

    #glosse(
      [Wo in der Kampagne ein Siegel bricht, flüstern
      Volgrin-Priester von „dem ersten Knacken“. Das ist ein
      Omen, kein Versprechen.],
      titel: "Omen",
      variant: "warnung",
    )
  ])

  #glaubenskarte("Ephazul", "Urdämon · der Niemalsgeborene", [
    #set text(style: "italic")
    Niemand hat Ephazul je geboren — und doch ist er älter als
    die Siegel. Die fünf #verweis([Siegel der Ewigkeit]) hielten
    ihn gefangen; jede der fünf #verweis([Artefakten der Urzeit])
    liegt neben einem Siegel.
  ])

  = Zeitmessung

  Ardanos zählt die Jahre #strong([nach dem Datum (n.d.D.])) — dem
  Tag, an dem die Siegel gesetzt wurden. Ein Jahr umfasst vier
  Jahreszeiten; der Kalender der Küstenstädte beginnt mit dem
  ersten Flutwechsel des Frühjahrs.

  #chronik((
    ("— n.d.D.", "Die Götter setzen die fünf Siegel der Ewigkeit."),
    ("Jahr 812", "Gründung der Kaiserstadt und der Paladinenordnung."),
    ("Jahr 1540", "Der Schwarze Schrecken: die Flotte brennt, Mariven verliert sein Hafenviertel."),
    ("Jahr 2160", "Kaiser Elyander Goldschild entsendet fünf Paladine zu den Artefakten der Urzeit. keiner kehrt zurück."),
  ))

  #glosse(
    [Alle Zeitangaben in den Abenteuerordnern sind
    #strong([nach dem Datum]), es sei denn, ein anderes Datum ist
    ausdrücklich angegeben.],
    titel: "Konvention",
    variant: "info",
  )

  ],
)
