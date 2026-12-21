#!/bin/zsh
# ============================================================
#  Einrichtung des Publikations-Tools
#  - installiert Typst (via Homebrew)
#  - lädt die Schriften (Alegreya, Alegreya SC, Grenze Gotisch)
#    aus dem Google-Fonts-Repo (OFL-Lizenz) in ~/Library/Fonts
#  - erzeugt die Ornament-PNGs
# ============================================================
set -euo pipefail

cd "$(dirname "$0")"

# --- Typst ----------------------------------------------------
if ! command -v typst >/dev/null 2>&1; then
  echo "→ Typst wird installiert …"
  brew install typst
else
  echo "✓ Typst vorhanden: $(typst --version)"
fi

# --- Schriften (Alegreya, Alegreya SC, Grenze Gotisch; OFL) -----
echo "→ Schriften werden eingerichtet (Ziel: ~/Library/Fonts) …"
python3 tools/fonts_laden.py

# --- Ornament-PNGs --------------------------------------------
echo "→ Ornamente werden erzeugt …"
python3 tools/assets_erzeugen.py

echo
echo "Fertig. So wird ein Dokument kompiliert:"
echo "  typst compile beispiele/oneshot/main.typ beispiele/oneshot/main.pdf"
echo
echo "Hinweis: Falls die Schriften beim Kompilieren noch nicht"
echo "gefunden werden, einmal das Terminal neu öffnen oder"
echo "  atsutil databases -rebuild"
echo "ausführen."
