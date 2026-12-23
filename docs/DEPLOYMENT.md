# Deployment in die Spielesammlung

Das Spiel bekommt keinen eigenen Server und keine eigene Domain. Es ist Teil der Spielesammlung `games.elmarhepp.de`, genauso wie Oliversum.

**Stand 7. Dezember 2026: umgesetzt.** Adresse: <https://games.elmarhepp.de/games/benweltall/>. Die Schritte in Abschnitt 3 sind erledigt und bleiben als Nachweis stehen. Für Updates reicht Abschnitt 4.

## 1. Wie die Spielesammlung funktioniert

Quelle: `../games/README.md`.

| | |
|---|---|
| Repo | `../games`, GitHub `elmohuppi-stack/games` |
| Server | nuernberg-16gb, SSH-Alias `elmarhepp`, Verzeichnis `/var/www/games` (Git-Checkout) |
| Container | `games-web`, `nginx:alpine`, Port `127.0.0.1:3151` |
| Build | keiner. Das `Dockerfile` kopiert `index.html`, `datenschutz.html`, `favicon.svg` und den ganzen Ordner `games/`. |
| Deploy | `./deploy.sh main elmarhepp`: `git pull` auf dem Server, dann `docker compose up -d --build` |
| Übersicht | Liste `GAMES` in `../games/index.html` erzeugt die Kacheln |

Regeln der Spielesammlung:

1. Nichts von fremden Servern laden. Bibliotheken und Schriften liegen in `games/vendor/`. Dafür setzt nginx schon einen Cache von 30 Tagen.
2. Auf Start- und Game-Over-Bildschirm: „← Alle Spiele“, Impressum (absolut `https://elmarhepp.de/impressum`) und Datenschutz (`datenschutz.html` der Sammlung).
3. `localStorage`-Schlüssel in `datenschutz.html` eintragen. Benweltall speichert `benweltall.keys` (große Tasten ein/aus).
4. Spiel in die Tabelle der `README.md` der Sammlung eintragen.

`../home` braucht **keine** Änderung. Die Startseite `elmarhepp.de` verlinkt die Spielesammlung schon als ein Projekt (`projects.json`, „Spielesammlung“), einzelne Spiele stehen dort nicht. Oliversum hat dort auch keinen eigenen Eintrag.

## 2. Wie Benweltall dort hinkommt

Vorbild ist Oliversum. Das Spiel wird **hier** entwickelt, und eine fertige Kopie liegt in der Sammlung:

```
benweltall/  (hier: Quelle, Doku)          games/  (Auslieferung)
  index.html        ──── scripts/to-games.sh ───▶  games/benweltall/index.html
                                                   games/vendor/three-r128.min.js   (neu)
                                                   games/vendor/baloo2.css          (vorhanden)
                                                   games/icons/benweltall.svg       (neu)
```

Solange das Spiel aus einer Datei besteht, kopiert das Skript nur. Nach dem Umbau auf Vite baut es vorher, genau wie `oliversum/scripts/to-games.sh`.

### Namen und Pfade

| | Festgelegt |
|---|---|
| Ordner in der Sammlung | `games/benweltall/` (wie das Repo, wie bei Oliversum) |
| Adresse | `https://games.elmarhepp.de/games/benweltall/` |
| Titel der Kachel | „Mein Planet“, später ggf. ein neuer Name, wenn es mehr Planeten gibt |
| Symbol | 🌍 auf der Kachel, eigenes SVG `games/icons/benweltall.svg` als Favicon |
| Tags | `Weltraum`, `3D`, `Tastatur` |

## 3. Schritte

### Einmalig in diesem Ordner

1. Git-Repo: GitHub `elmohuppi-stack/benweltall`, damit Commits in der Sammlung auf einen Stand hier verweisen können.
2. `Mein Planet.html` in `index.html` umbenennen und so ändern, dass es in beiden Umgebungen läuft:
   - Three.js lokal statt cdnjs: `<script src="../vendor/three-r128.min.js">` (Pfad relativ zu `games/benweltall/`). Die Datei ist `build/three.min.js` aus dem npm-Paket `three@0.128.0`.
   - Schrift: `<link rel="stylesheet" href="../vendor/baloo2.css">` statt Google Fonts.
   - Startbild ergänzen:
     ```html
     <a href="../../index.html">← Alle Spiele</a>
     <a href="https://elmarhepp.de/impressum">Impressum</a> · <a href="../../datenschutz.html">Datenschutz</a>
     ```
   - Favicon: `<link rel="icon" href="../icons/benweltall.svg" type="image/svg+xml">`.

   Damit lokal per Doppelklick weiter alles geht, liegen `vendor/` und `icons/` hier neben `index.html`. Im Quelltext stehen deshalb `vendor/…` und `icons/…`. Das Skript schreibt sie beim Kopieren in `../vendor/…` und `../icons/…` um.
3. `scripts/to-games.sh`: prüft `../games/games/vendor`, kopiert nach `../games/games/benweltall/`, legt `three-r128.min.js` nach `../games/games/vendor/` und das Favicon nach `../games/games/icons/`. Bricht ab, wenn die Seite etwas von fremden Servern lädt.

### In `../games`

4. Eintrag in `GAMES` in `index.html`:
   ```js
   {
     title: 'Mein Planet',
     file: 'games/benweltall/index.html',
     icon: '🌍',
     color: 'linear-gradient(135deg, #0b1a3a, #c9a227)',
     description: 'Lauf mit dem kleinen Astronauten einmal um deinen Planeten – von der Sonne bis in die Nacht. 3D.',
     tags: ['Weltraum', '3D', 'Tastatur'],
   },
   ```
5. `README.md` der Sammlung: Zeile in der Spieletabelle, Ordner in der Struktur, `three-r128.min.js` unter `vendor/`.
6. Lokal prüfen: `../games/index.html` öffnen, Kachel anklicken, Spiel startet ohne Netzwerkzugriffe (Entwicklertools → Netzwerk: nur eigene Dateien).
7. Commit in `../games`, z. B. „Mein Planet: 3D-Planet zum Herumlaufen (benweltall abc1234)“, dann `git push`.

### Auf den Server

8. `cd ../games && ./deploy.sh main elmarhepp`
9. Prüfen:
   ```bash
   curl -sI https://games.elmarhepp.de/games/benweltall/ | head -1                 # 200
   curl -sI https://games.elmarhepp.de/games/vendor/three-r128.min.js | head -1    # 200
   curl -sI https://games.elmarhepp.de/README.md | head -1                         # 404
   ```
   Danach im Browser die Kachel öffnen und einmal um den Planeten laufen.

## 4. Spätere Updates

```bash
./scripts/to-games.sh          # hier
cd ../games && git add games/benweltall && git commit -m "Mein Planet: … (benweltall <hash>)" && git push
./deploy.sh main elmarhepp
```

## 5. Offene Fragen

- Ein neuer Name für das größere Spiel mit zehn Planeten? Dann Titel der Kachel ändern. Der Ordner `benweltall` bleibt, damit Links gültig bleiben.
- Später auf Three.js 0.187 umsteigen? Dann gibt es zwei Three.js-Versionen in `vendor/`. Oliversum bringt seine eigene im Build mit, das ist also kein Konflikt.
