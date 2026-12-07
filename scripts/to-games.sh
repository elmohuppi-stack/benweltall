#!/bin/bash
# Legt „Mein Planet“ in die Spielesammlung (../games). Kein Build-Schritt.
#
#   index.html            → ../games/games/benweltall/index.html (Pfade umgeschrieben)
#   vendor/three-r128…    → ../games/games/vendor/   (gemeinsam für alle Spiele)
#   icons/benweltall.svg  → ../games/games/icons/
#
# Lokal liegen vendor/ und icons/ neben index.html, damit der Doppelklick funktioniert.
# In der Sammlung liegen sie eine Ebene höher (games/vendor, games/icons).
# Baloo 2 liegt dort schon in games/vendor/ und wird nicht kopiert.
#
# Danach in ../games committen (Commit von benweltall nennen) und dort
# ./deploy.sh main elmarhepp ausführen.
set -euo pipefail
cd "$(dirname "$0")/.."

GAMES="../games/games"
TARGET="$GAMES/benweltall"
test -d "$GAMES/vendor" || { echo "❌ $GAMES/vendor fehlt – Abbruch." >&2; exit 1; }

mkdir -p "$TARGET"
sed -e 's#"vendor/#"../vendor/#g' -e 's#"icons/#"../icons/#g' index.html > "$TARGET/index.html"
cp vendor/three-r128.min.js "$GAMES/vendor/"
cp icons/benweltall.svg "$GAMES/icons/"

# Keine fremden Server (Regel der Spielesammlung): nur Impressum ist absolut verlinkt.
if grep -nE '(src|href)="https?://' "$TARGET/index.html" | grep -v 'elmarhepp.de/impressum'; then
  echo "❌ index.html lädt etwas von fremden Servern – Abbruch." >&2
  exit 1
fi

echo "✅ Mein Planet nach $TARGET kopiert ($(git rev-parse --short HEAD 2>/dev/null || echo 'ohne Commit'))"
