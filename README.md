# Benweltall – „Mein Planet“

Ein kleines 3D-Weltraumspiel im Browser. Ein kleiner Astronaut läuft über einen Spielzeug-Planeten. Eine Seite liegt in der Sonne, die andere im Dunkeln. Der Stil ist verspielt und warm, wie ein Weltraum aus einem Kinderbuch.

**Stand (7. Dezember 2026):** Prototyp mit einem Planeten, alles in einer HTML-Datei. Online in der Spielesammlung unter <https://games.elmarhepp.de/games/benweltall/>. Geplant sind Raketen, neun weitere Planeten und Reisen zwischen den Planeten, siehe [docs/ROADMAP.md](docs/ROADMAP.md).

## Starten

`index.html` im Browser öffnen, per Doppelklick. Es gibt keinen Build-Schritt und keinen Server. Three.js r128 und die Schrift Baloo 2 liegen in `vendor/`, das Spiel lädt nichts aus dem Netz.

Die Links „← Alle Spiele“ und „Datenschutz“ im Startbild zeigen auf die Spielesammlung und führen lokal ins Leere.

## Steuerung

| Taste | Wirkung |
|---|---|
| W / ↑ | vorwärts laufen |
| S / ↓ | rückwärts laufen |
| A / ← und D / → | nach links und rechts drehen |
| Shift | rennen |
| Leertaste | springen |
| V | Ansicht wechseln: dritte Person ⇄ erste Person |
| Mausrad | Abstand der Kamera (nur dritte Person) |
| + / − | Planet eine Stufe größer oder kleiner |
| 1 – 4 | Planetengröße 1×, 3×, 10×, 20× direkt wählen |

Im Wasser läuft man langsamer. Auf der Nachtseite leuchtet eine Stirnlampe. Oben rechts steht, ob man auf der Tagseite, in der Dämmerung oder auf der Nachtseite ist. Touch-Steuerung gibt es nicht.

## Was im Spiel steckt

- **Planet aus Rauschen:** Die Höhe kommt aus 3D-Value-Noise mit sechs Oktaven (fBm). Daraus entstehen Meer, Strand, Wiese, Fels und Schnee. Der Zufall hat einen festen Seed (7), deshalb sieht der Planet bei jedem Start gleich aus.
- **Bäume und Steine:** Nadel- und Laubbäume sowie Steine werden als `InstancedMesh` gezeichnet, je nach Größe bis zu 12 000 Bäume.
- **Laufen auf der Kugel:** Position und Blickrichtung sind Einheitsvektoren auf der Kugel. Laufen dreht beide um die gemeinsame Achse. Es gibt keine Schwerkraft-Simulation. Die Figur folgt der Bodenhöhe, der Sprung ist eine einfache Wurfparabel.
- **Licht:** Die Sonne ist ein gerichtetes Licht mit fester Richtung. Der Schattenbereich (90 × 90 Einheiten) folgt der Figur. Sterne und Sonne hängen an einer Gruppe, die mit der Kamera wandert, damit sie immer weit weg wirken.
- **Figur:** Der Astronaut ist aus Grundformen gebaut, mit Lauf-Animation, Wippen beim Gehen und Blinzeln.

## Dateien

```
.
├── index.html           das ganze Spiel: Seite, HUD, Three.js-Code (rund 390 Zeilen)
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
