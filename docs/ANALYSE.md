# Analyse von „Mein Planet“

Stand: 7. Dezember 2026, Datei `Mein Planet.html` (20 KB, rund 380 Zeilen).

## 1. Aufbau

Eine einzige HTML-Datei mit drei Teilen:

| Teil | Inhalt |
|---|---|
| CSS | Vollbild-Canvas, halbtransparente Tafeln in den Ecken (Titel, Tag/Nacht, WASD-Tasten, Hilfe), Startbild |
| HTML | Tafeln und Startbild, kein Menü |
| Script | ein einziger Block `{ … }` mit allem: Rauschen, Szene, Planet, Figur, Eingabe, Spielschleife |

Abschnitte im Script:

1. **Zufall und Rauschen:** `mulberry` (Zufall mit Seed), `hash`, `vnoise` (Value-Noise), `fbm` (sechs Oktaven), `heightAt(d)` (Höhe für eine Richtung).
2. **Szene:** Renderer mit logarithmischem Tiefenpuffer und weichen Schatten, Kamera, Sonne als `DirectionalLight`, Himmel aus 3 000 Sternen und einer Sonnenkugel mit Glow-Sprite.
3. **Planet:** `buildPlanet(k)` baut Boden (Ikosaeder, Höhe und Farbe pro Vertex), Wasserkugel, Bäume und Steine als `InstancedMesh`.
4. **Figur:** `makeHero()` baut den Astronauten aus Grundformen.
5. **Zustand:** Objekt `P` (Position `p` und Blickrichtung `f` als Einheitsvektoren, Höhe, Sprung, Animationsphase).
6. **Eingabe:** Tastatur über eine Tabelle `map`, Mausrad für den Kameraabstand.
7. **Spielschleife** `frame()`: Bewegung auf der Kugel, Animation, Licht und Schatten nachführen, Kamera, Tag/Nacht-Anzeige, Rendern.

## 2. Stärken

- **Klein und lesbar.** Alles steht an einer Stelle und startet per Doppelklick.
- **Bewegung auf der Kugel ist sauber gelöst.** Position und Richtung als Einheitsvektoren, Drehung um `p × f`, danach Re-Orthogonalisierung. Das funktioniert an den Polen ohne Sonderfälle.
- **Kamera kollidiert nicht mit dem Boden.** In der dritten Person wird die Kamera über das Gelände gehoben.
- **Instancing** für Bäume und Steine hält die Zahl der Draw-Calls klein (vier statt Tausende).
- **Fester Seed:** Der Planet ist reproduzierbar. Das ist eine gute Grundlage für mehrere Planeten mit eigenem Seed.
- **Eigene Optik:** Kinderbuch-Weltraum, Baloo 2, Sonnengelb. Das unterscheidet das Spiel klar von Oliversum (halbrealistisch, technisches HUD).

## 3. Probleme und Lücken

### Muss vor dem Deployment behoben werden (erledigt am 7. Dezember 2026)

| # | Problem | Folge | Lösung |
|---|---|---|---|
| 1 | Three.js r128 kommt von `cdnjs.cloudflare.com` | Verstößt gegen die Regel der Spielesammlung „nichts von fremden Servern“. Jeder Aufruf schickt die IP an Dritte. | `three.min.js` r128 nach `games/vendor/` legen und relativ einbinden |
| 2 | Schrift von Google Fonts | wie 1 | `../../vendor/baloo2.css` der Spielesammlung nutzen |
| 3 | Kein Link „← Alle Spiele“, kein Impressum, kein Datenschutz | Pflicht auf dem Startbildschirm jedes Spiels | ins Startbild einbauen |
| 4 | Dateiname mit Leerzeichen | URL wird zu `Mein%20Planet.html` | Ordner mit `index.html` |
| 5 | Kein Favicon | Kachel und Tab ohne Symbol | eigenes SVG in `games/icons/` |

### Bekannte Schwächen im Spiel

- **Planetenbau blockiert den Browser.** Der Boden ist ein nicht-indizierter Ikosaeder mit sehr vielen Vertices, und für jeden wird `fbm` gerechnet. Gemessen in Node (nur das Rauschen, ohne GPU-Upload und Bäume):

  | Größe | Detail | Vertices | Bäume | Rauschen |
  |---|---|---|---|---|
  | 1× | 48 | 0,14 Mio. | 320 | ~100 ms |
  | 3× | 83 | 0,42 Mio. | 1 663 | ~200 ms |
  | 10× (Start) | 152 | 1,40 Mio. | 10 119 | ~720 ms |
  | 20× | 180 | 1,97 Mio. | 12 000 | ~980 ms |

  Dazu kommen Normalen, Baumplatzierung und das Hochladen auf die GPU. Auf schwachen Geräten dauert der Start mehrere Sekunden. Für **zehn Planeten** geht das so nicht: 10 × 1,4 Mio. Vertices wären rund 500 MB Geometrie. Nötig sind Detailstufen (LOD), indizierte Geometrie und Bau im Web Worker, siehe ROADMAP.
- **Wasserkugel** mit bis zu 320 × 200 Segmenten, die ganz durchsichtig gezeichnet wird. Das kostet viel Füllrate.
- **Kein Tag/Nacht-Wechsel.** Die Sonne steht fest, der Planet dreht sich nicht. Die Nacht erreicht man nur durch Laufen.
- **Keine Schwerkraft.** Für Raketen und Reisen braucht es echte Physik oder mindestens eine Flugbahn.
- **Steuerung nur per Tastatur.** Kein Touch und kein Gamepad. Auf dem Handy ist das Spiel nicht spielbar, die Hilfe-Tafel wird dort ausgeblendet.
- **Keine Kollision** mit Bäumen und Steinen, man läuft hindurch.
- **Kein Ton.**
- **Kein Speichern**, also auch keine `localStorage`-Schlüssel. Für die Datenschutzseite ändert sich deshalb nichts.
- **Three.js r128 ist alt** (2021). Oliversum nutzt 0.187. Ein Wechsel ändert Licht und Farben, weil ab r152 die Farbverwaltung (sRGB) und ab r155 physikalisch korrekte Lichtstärken gelten. Das lohnt sich erst beim Umbau, nicht vor dem ersten Deployment.

### Kleinigkeiten

- A und D drehen die Figur, die Tafel schreibt aber „links“ und „rechts“. „drehen“ wäre genauer.
- `prefers-reduced-motion` schaltet nur CSS-Animationen ab, nicht das Wippen der Kamera im 3D-Bild.
- Alles liegt in einem Block ohne Module. Das ist für einen Prototyp gut, wird aber ab etwa 1 000 Zeilen unübersichtlich.

## 4. Vergleich mit Oliversum

| | Mein Planet | Oliversum |
|---|---|---|
| Stil | Kinderbuch, verspielt | halbrealistisch, technisch |
| Technik | eine HTML-Datei, Three.js r128 per Script | TypeScript, Vite, Vitest, Three.js 0.187 |
| Planeten | einer, beliebig skalierbar | Heimatplanet und drei weitere, mit Bahnen um die Sonne |
| Bewegung | Laufen auf der Kugel | Schiff (VTOL), Bahnmechanik mit Einflusssphären, Astronaut mit Jetpack |
| Zielgruppe | Kinder, Gelegenheitsspieler | Spieler, die Bahnmechanik lernen wollen |
| Ausgeliefert | noch nicht | `games/oliversum/` als fertiger Build |

Oliversum hat viele Probleme, die hier noch anstehen, schon gelöst: Planeten als Daten, Bahnen, Karte, Spielstände, Generator mit Seed. Benweltall sollte daraus **Ideen und Code-Struktur** übernehmen, aber **einfacher und freundlicher** bleiben: keine Manöverknoten, kein Delta-v, eher Outer Wilds als KSP.
