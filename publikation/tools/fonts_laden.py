#!/usr/bin/env python3
"""Lädt die Grimoire-Schriften von der Google-Fonts-API.

Holt sich die TTF-URLs aus der CSS2-API (die github-Pfade im
google/fonts-Repo ändern sich öfter) und legt die Dateien in
~/Library/Fonts ab. Reine Standardbibliothek.

Schriften (alle OFL-lizenziert):
  Alegreya        400, 500, 700, 400i
  Alegreya SC     500, 700
  Grenze Gotisch  500, 700
"""

import re
import sys
import urllib.request
from pathlib import Path

ZIEL = Path.home() / "Library" / "Fonts"
# UA ohne Chrome/WebKit-Woff2-Ansatz → liefert Google statische TTF-Dateien
USER_AGENT = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"

QUERIES = [
    "Alegreya:ital,wght@0,400;0,500;0,700;1,400",
    "Alegreya+SC:wght@500;700",
    "Grenze+Gotisch:wght@500;700",
]

BLOCK_RE = re.compile(
    r"@font-face\s*{\s*"
    r"font-family:\s*'(?P<family>[^']+)';\s*"
    r"font-style:\s*(?P<style>\w+);\s*"
    r"font-weight:\s*(?P<weight>\d+);\s*"
    r"src:\s*url\((?P<url>[^)]+)\)",
    re.S,
)


def main():
    ZIEL.mkdir(parents=True, exist_ok=True)
    url = "https://fonts.googleapis.com/css2?family=" + "&family=".join(QUERIES)
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    css = urllib.request.urlopen(req, timeout=30).read().decode("utf-8")

    gefunden = 0
    for m in BLOCK_RE.finditer(css):
        familie = m["family"].strip()
        stil = m["style"]
        gewicht = m["weight"]
        datei = m["url"]
        name = f"{familie.replace(' ', '')}-{stil}-{gewicht}.ttf"
        ziel = ZIEL / name
        if ziel.exists():
            print(f"✓ vorhanden: {name}")
            gefunden += 1
            continue
        print(f"→ lade: {name}")
        req = urllib.request.Request(datei, headers={"User-Agent": USER_AGENT})
        daten = urllib.request.urlopen(req, timeout=60).read()
        if len(daten) < 10_000:
            print(f"  ! Datei verdächtig klein ({len(daten)} Byte), übersprungen", file=sys.stderr)
            continue
        ziel.write_bytes(daten)
        gefunden += 1

    if gefunden == 0:
        print("Keine Schriften geladen — bitte Netzwerk prüfen.", file=sys.stderr)
        sys.exit(1)
    print(f"Fertig: {gefunden} Schriftdateien in {ZIEL}")
    print("Falls Typst die Schriften noch nicht sieht:  atsutil databases -rebuild")


if __name__ == "__main__":
    main()
