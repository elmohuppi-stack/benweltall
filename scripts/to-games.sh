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
# Der umami-Zähler (eigene Instanz) gehört nur in die Sammlung, nicht in die lokale Datei.
UMAMI='  <script defer src="https://umami.elmarhepp.de/script.js" data-website-id="7c20d2bb-6988-409a-9a8d-e24ab888f55d"></script>'
sed -e 's#"vendor/#"../vendor/#g' -e 's#"icons/#"../icons/#g' index.html |
  awk -v umami="$UMAMI" '$0=="</head>"{print umami; print "  </head>"; n++; next} {print} END{exit n!=1}' > "$TARGET/index.html"
cp vendor/three-r128.min.js "$GAMES/vendor/"
cp icons/benweltall.svg "$GAMES/icons/"

# Keine fremden Server (Regel der Spielesammlung): absolut sind nur Impressum und der eigene Zähler.
if grep -nE '(src|href)="https?://' "$TARGET/index.html" | grep -vE 'https://(elmarhepp\.de/impressum|umami\.elmarhepp\.de/)'; then
  echo "❌ index.html lädt etwas von fremden Servern – Abbruch." >&2
  exit 1
fi

echo "✅ Mein Planet nach $TARGET kopiert ($(git rev-parse --short HEAD 2>/dev/null || echo 'ohne Commit'))"
