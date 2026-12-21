// ============================================================
//  Vorlagen: One-Shot · Weltdaten · Kampagne
//
//  Nutzung (main.typ):
//    #import "../vorlage.typ": *
//    #oneshot(titel: "Das blaue Wrack") { …inhalt… }
//
//  Kompilieren (vom publikation/-Ordner aus):
//    typst compile --root . beispiele/oneshot/main.typ
// ============================================================

// Import der Design-Bibliothek (Farben, Ornamente, Komponenten
// und die `styling()`-Funktion). Wichtig: set-/show-Regeln aus
// importierten Dateien gelten NICHT in der importierenden Datei
// (Typst-Semantik) — die Regeln werden deshalb von `styling()`
// auf das Dokument angewendet, das jede Vorlagen-Funktion umwickelt.
#import "design.typ": *

// ---------- Seiten-Marginalie ---------------------------------------
// Die `set page(...)`-Regel wird in den Vorlagen direkt im
// Code-Block aufgerufen (in Typst 0.15 dürfen set-Regeln keine
// let-Werte sein). Diese Funktion liefert die gemeinsamen Werte.
#let buch-seiten(titel, seite) = (
  paper: seite,
  margin: buch.seitenrandausmaße,
  fill: pergament,
  header: seitenkopf(titel),
  footer: seitenfuss(),
)

// ---------- Überschriften-Komponenten -----------------------------
// Verwenden statt "= Titel": sie erzeugen dieselben headings und
// werden automatisch gestylt (design.typ) und in die Gliederung
// aufgenommen.
#let kapitel(titel) = heading(level: 1, titel)
#let abschnitt(titel) = heading(level: 2, titel)
#let unterabschnitt(titel) = heading(level: 3, titel)
#let vierte(titel) = heading(level: 4, titel)

// ---------- One-Shot ------------------------------------------------
#let oneshot(
  titel,
  untertitel: none,
  autor: "Ardanos · Spielleitung",
  logo: none,
  seite: "a5",
  inhalt,
) = {
  set page(
    paper: seite,
    margin: buch.seitenrandausmaße,
    fill: pergament,
    numbering: "1",
    header: seitenkopf(titel),
    footer: seitenfuss(),
  )
  // Die Titelseite ist eine eigenständige `page(...)` — sie
  // unterbricht den Seitenfluss schon von selbst, daher KEIN
  // weiteres pagebreak dahinter (das würde eine Leerseite
  // erzeugen).
  styling([
    #titelseite(titel, untertitel: untertitel, art: "One-Shot", autor: autor, logo: logo, seite: seite)
    #verzeichniss()
    #inhalt
  ])
}

// ---------- Weltdaten ------------------------------------------------
#let welt(
  titel,
  untertitel: none,
  autor: "Ardanos · Spielleitung",
  logo: none,
  seite: "a5",
  kartebild: none,
  inhalt,
) = {
  set page(
    paper: seite,
    margin: buch.seitenrandausmaße,
    fill: pergament,
    numbering: "1",
    header: seitenkopf(titel),
    footer: seitenfuss(),
  )
  // Wie beim One-Shot: die eigenständige Titelseite-`page`
  // unterbricht den Fluss schon selbst.
  styling([
    #titelseite(titel, untertitel: untertitel, art: "Weltdaten", autor: autor, logo: logo, seite: seite)
    #if kartebild != none {
      set par(first-line-indent: 0em)
      abbildung(kartebild)
      pagebreak()
    }
    #verzeichniss()
    #inhalt
  ])
}

// ---------- Kampagne -------------------------------------------------
#let kampagne(
  titel,
  untertitel: none,
  autor: "Ardanos · Spielleitung",
  logo: none,
  seite: "a5",
  inhalt,
) = {
  set page(
    paper: seite,
    margin: buch.seitenrandausmaße,
    fill: pergament,
    numbering: "1",
    header: seitenkopf(titel),
    footer: seitenfuss(),
  )
  // Wie beim One-Shot: die eigenständige Titelseite-`page`
  // unterbricht den Fluss schon selbst.
  styling([
    #titelseite(titel, untertitel: untertitel, art: "Kampagne", autor: autor, logo: logo, seite: seite)
    #verzeichniss()
    #inhalt
  ])
}

// ---------- Bausteine für Kampagnen und Welten ----------------------
// Kampagnenprofil: kampagnenprofil({("Stufen", "4–6"), ("Region", "Drakmora"), …})
#let kampagnenprofil(eintraege) = folie(profil(eintraege), titel: "Kampagnenprofil")

// Ortsblatt: ortsblatt("Mariven", {("Region", "Küste")}, [ …inhalt… ])
#let ortsblatt(namens, fakten, inhalt) = {
  folie([
    #if fakten != none {
      [
        #profil(fakten)
        #v(0.3em)
        #box(width: 100%, height: 0.8pt, fill: rahmen-weich)
        #v(0.35em)
      ]
    }
    #inhalt
  ], titel: namens)
}

// Gottheiten-/Völkerkarte
#let glaubenskarte(namens, epitaph, inhalt) = {
  folie([
    #align(center, [
      #set text(size: 9pt, style: "italic", fill: tusch-3)
      #epitaph
    ])
    #v(0.4em)
    #fleuron()
    #v(0.5em)
    #inhalt
  ], titel: namens)
}
