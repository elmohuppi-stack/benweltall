# Benweltall – „Mein Planet“

Ein kleines 3D-Weltraumspiel im Browser. Ein kleiner Astronaut läuft über einen Spielzeug-Planeten. Eine Seite liegt in der Sonne, die andere im Dunkeln. Der Stil ist verspielt und warm, wie ein Weltraum aus einem Kinderbuch.

**Stand (7. Dezember 2026):** Heimatplanet (Radius 4 000) mit Startplatz, Kran und Rakete, Landebahn mit flugfähigem SSTO und sechs weitere Planeten im All: Mondkrümel, Glutball, Sandkorn, Eisperle, Lilawelt, Ozeana. Alles in einer HTML-Datei. Online unter <https://games.elmarhepp.de/games/benweltall/>. Wie es weitergeht, steht in [docs/ROADMAP.md](docs/ROADMAP.md).

## Starten

`index.html` im Browser öffnen, per Doppelklick. Es gibt keinen Build-Schritt und keinen Server. Three.js r128 und die Schrift Baloo 2 liegen in `vendor/`, das Spiel lädt nichts aus dem Netz.

Die Links „← Alle Spiele“ und „Datenschutz“ im Startbild zeigen auf die Spielesammlung und führen lokal ins Leere.

## Steuerung

**Zu Fuß**

| Taste | Wirkung |
|---|---|
| W / S | vorwärts / rückwärts laufen |
| A / D | nach links / rechts drehen |
| Shift | rennen |
| Leertaste | springen |
| E | am Kran: mit dem Aufzug in die Rakete · an der gelandeten Rakete oder am SSTO: einsteigen |
| V | Ansicht wechseln: dritte Person ⇄ erste Person |
| 1 – 4, + / − | Größe des Heimatplaneten: 10×, 30×, 100×, 200× |
| M | Ton an/aus |
| Mausrad | Abstand der Kamera |

**Rakete**

| Taste | Wirkung |
|---|---|
| Shift | Plasma-Schub |
| W / S | Nase runter / hoch |
| A / D | nach links / rechts |
| E | aussteigen (nur gelandet) |
| N | Notruf: zurück zum Startplatz |

Sanft landen heißt: Tempo unter 12 und nicht schief. Sonst explodiert die Rakete, und man steht kurz darauf wieder neben einer neuen Rakete auf dem Startplatz.

**SSTO (Raumflugzeug)**

| Taste | Wirkung |
|---|---|
| Shift | Schub |
| A / D | am Boden lenken, in der Luft links / rechts |
| S | ab Tempo 45 hochziehen und abheben |
| W / S | in der Luft Nase runter / hoch |
| E | aussteigen (wenn es steht) |
| N | Notruf: zurück auf die Landebahn |

Landen: flach und langsam sinken (weniger als 8 m/s nach unten). Lava ist tödlich, zu Fuß und beim Landen.

## Was im Spiel steckt

- **Planet aus Rauschen:** Die Höhe kommt aus 3D-Value-Noise mit sechs Oktaven (fBm). Daraus entstehen Meer, Strand, Wiese, Fels und Schnee. Der Zufall hat einen festen Seed (7), deshalb sieht der Planet bei jedem Start gleich aus.
- **Bäume und Steine:** Nadel- und Laubbäume sowie Steine werden als `InstancedMesh` gezeichnet, je nach Größe bis zu 12 000 Bäume.
- **Laufen auf der Kugel:** Position und Blickrichtung sind Einheitsvektoren auf der Kugel. Laufen dreht beide um die gemeinsame Achse. Es gibt keine Schwerkraft-Simulation. Die Figur folgt der Bodenhöhe, der Sprung ist eine einfache Wurfparabel.
- **Licht:** Die Sonne ist ein gerichtetes Licht mit fester Richtung. Der Schattenbereich (90 × 90 Einheiten) folgt der Figur. Sterne und Sonne hängen an einer Gruppe, die mit der Kamera wandert, damit sie immer weit weg wirken.
- **Figur:** Der Astronaut ist aus Grundformen gebaut, mit Lauf-Animation, Wippen beim Gehen und Blinzeln.

## Dateien

```
.
├── index.html           das ganze Spiel: Seite, HUD, Three.js-Code (rund 1 300 Zeilen)
├── vendor/              Three.js r128 (three.min.js aus npm three@0.128.0), Schrift Baloo 2
├── icons/benweltall.svg Favicon
├── scripts/to-games.sh  Kopie in die Spielesammlung ../games
├── README.md            diese Datei
└── docs/
    ├── ANALYSE.md       Code-Analyse: Aufbau, Stärken, Probleme, Messwerte
    ├── DEPLOYMENT.md    Weg in die Spielesammlung games.elmarhepp.de
    └── ROADMAP.md       Ausbaustufen: Raketen, zehn Planeten, Reisen, Umbau
```

## Online stellen

Das Spiel läuft in der Spielesammlung `games.elmarhepp.de` als Kachel „Mein Planet“ neben Oliversum. Ein Update:

```bash
./scripts/to-games.sh                     # kopiert nach ../games/games/benweltall/
cd ../games && git add -A games && git commit -m "Mein Planet: … (benweltall <hash>)" && git push
./deploy.sh main elmarhepp
```

Details stehen in [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md).

## Verwandte Projekte

- `../games`: die Spielesammlung, in der das Spiel ausgeliefert wird.
- `../oliversum`: ein größeres 3D-Weltraumspiel mit Three.js, TypeScript und Vite. Es hat Bahnmechanik wie in KSP, ein Raumschiff und einen Astronauten zu Fuß. Für den späteren Umbau ist es die Vorlage, siehe [docs/ROADMAP.md](docs/ROADMAP.md).
- `../home`: die Startseite `elmarhepp.de`. Sie verlinkt die Spielesammlung schon.

## Lizenzen

- Three.js: MIT License
- Baloo 2: SIL Open Font License
