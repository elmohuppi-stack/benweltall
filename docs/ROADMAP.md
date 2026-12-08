# Roadmap

Stand: 7. Dezember 2026. Vorbilder für das Spielgefühl: Outer Wilds (kleines, handgemachtes System, Erkunden aus Neugier) und freundliche Browser-Weltraumspiele. Wir übernehmen nur Spielideen. Planeten, Namen, Figuren und Grafik sind eigene Entwürfe.

**Seele des Spiels (Vorschlag):** Ein Kinderbuch-Weltall. Kleine, bunte Planeten, jeder mit eigenem Charakter und einem Geheimnis. Man fliegt mit einer Spielzeugrakete von einem zum nächsten, ohne Zahlen, ohne Scheitern durch Mathematik. Das unterscheidet Benweltall von Oliversum, das Bahnmechanik wie in KSP lehrt.

## Phase 0 – Analyse und Doku ✅

README, [ANALYSE.md](ANALYSE.md), [DEPLOYMENT.md](DEPLOYMENT.md), diese Roadmap.

## Phase 1 – Online in der Spielesammlung ✅

Seit 7. Dezember 2026 unter <https://games.elmarhepp.de/games/benweltall/>. Siehe [DEPLOYMENT.md](DEPLOYMENT.md): Three.js und Schrift lokal, Rücklinks und Rechtslinks, Favicon, Kachel, Deploy. Am Spiel selbst ändert sich nichts.

## Phase 2 – Rakete auf dem Heimatplaneten ✅

Umgesetzt am 7. Dezember 2026, dazu schon Teile aus Phase 3 und 4: Heimatplanet 10× größer mit mitwanderndem Detail-Gebiet, Landebahn mit flugfähigem SSTO, sechs weitere Planeten mit eigener Schwerkraft (stehen still, keine Bahnen), Namen am Himmel. Alles noch in einer Datei; der Umbau auf Vite und TypeScript steht weiter aus.


Noch in der einen Datei, um das Spielgefühl schnell zu testen.

- Rakete steht an einem Startplatz. Hingehen, Taste E: einsteigen.
- Abheben, im Orbit um den Planeten fliegen, wieder landen. Einfache Steuerung: Schub, drehen, keine Bahnmechanik.
- Einfache Schwerkraft zum Planetenmittelpunkt, sanftes Landen. Eine zu harte Landung ist lustig (Hüpfen, Rauch), aber kein Game Over.
- Aussteigen an der Landestelle.
- Vorher den Planetenbau beschleunigen (siehe Phase 3), sonst wird der Flug vom Boden in den Orbit ruckelig.

## Phase 2b – Montagehalle (VAB) mit modularen Teilen ✅

Umgesetzt am 8. Dezember 2026. Vorbild ist der Vehicle Assembly Building aus KSP, aber ohne Delta-v und ohne ziehen und fallen lassen:

- **Baukasten statt fester Rakete.** Elf Teile: zwei Triebwerke, drei Tanks, Trenner, Flossen, Landebeine, zwei Kapseln und eine Spitze. Jedes Teil ist eine eigene Gruppe mit Höhe, Schub, Treibstoff oder Sonderaufgabe.
- **Stapel statt Baum:** Teil anklicken legt es oben auf, ✕ entfernt es, „Standard“ holt die alte zweistufige Rakete zurück. Ein Trenner beginnt eine neue Stufe – so viele Trenner, so viele Stufen.
- **Halle mit 3D-Vorschau:** eigener kleiner Renderer, Ziehen dreht, dazu Höhe/Schub/Treibstoff/Stufenzahl und Warnungen (Triebwerk, Tank und Kapsel müssen sein).
- **Flugmodell daran angepasst:** Schub und Tank gehören jetzt zur Stufe, `stage()` trennt beliebig oft, die abgetrennten Stufen fallen als Liste herunter, Kollisionshöhe, Kamera und HUD rechnen mit der gebauten Höhe.
- **Kran folgt der Kapsel:** Die Brücke des Krans und der Aufzug fahren auf die Türhöhe der gebauten Kapsel; der Turm ist dafür höher.

Was noch fehlt und später kommen kann:

| Idee | Warum noch nicht |
|---|---|
| Teile mit der Maus greifen und umsortieren | Klicken ist für Kinder einfacher und auf dem Tablet ohnehin nötig |
| Seitenbooster und Radialteile | braucht eine zweite Achse im Bauplan (neben dem Stapel) |
| Baupläne speichern | `localStorage` müsste in `datenschutz.html` eingetragen werden |
| Teile mit eigenem Gewicht, Delta-v und Schwerpunkt | das Spiel soll arcade bleiben, kein Rechnen |
| Startrampe/Halle als 3D-Gebäude auf dem Planeten | die Halle ist bisher eine Bildschirmseite über dem Spiel |

## Phase 3 – Umbau der Technik

Spätestens vor dem zweiten Planeten. Der Aufbau orientiert sich an Oliversum.

| Thema | Heute | Nach dem Umbau |
|---|---|---|
| Projekt | eine HTML-Datei | Vite und TypeScript, Module, Tests mit Vitest |
| Three.js | r128 per Script | aktuelle Version aus npm, Licht und Farben einmal neu abstimmen |
| Planeten | Code in `buildPlanet` | **Planeten als Daten**: Seed, Radius, Farben, Höhenfunktion, Bewuchs, Wasser, Atmosphäre |
| Geometrie | ein Ikosaeder mit bis zu 2 Mio. Vertices | Cube-Sphere mit Kacheln und Detailstufen (LOD): nah fein, fern grob, ganz fern nur eine Kugel oder ein Punkt |
| Bauen | blockiert den Browser | im Web Worker, Kachel für Kachel |
| Koordinaten | ein Planet im Ursprung | **schwebender Ursprung**: die Welt wird um die Spielfigur verschoben, damit es in großer Entfernung nicht zittert |
| Zustände | nur Laufen | Zustandsautomat: zu Fuß, in der Rakete, im Flug, Landen |

Mögliche Struktur:

```
src/
  main.ts              Start, Spielschleife
  world/               Planeten als Daten, Rauschen, Cube-Sphere, LOD, Worker
  player/              Astronaut, Laufen auf der Kugel
  rocket/              Rakete, Flugmodell, Landen
  system/              Sonne, Bahnen der Planeten, schwebender Ursprung
  ui/                  HUD, Startbild, Karte
scripts/to-games.sh    bauen und nach ../games/games/benweltall/ kopieren
```

**Code aus Oliversum übernehmen oder neu schreiben?** Oliversum hat Cube-Sphere, Rauschen mit Seed, Planeten als Daten, Spielstände und den Astronauten zu Fuß schon gebaut und getestet. Empfehlung: diese Teile als Vorlage kopieren und vereinfachen. Gemeinsame Pakete lohnen sich erst, wenn beide Spiele lange parallel wachsen.

## Phase 4 – Zehn Planeten und die Reise

- **Neun weitere Planeten**, jeder mit eigenem Thema und eigener Hürde, zum Beispiel: Wüstenplanet mit Sandfällen, Eisplanet, Pilzwald, Vulkanmond, Wasserwelt mit Inseln, Gasriese mit schwebenden Inseln, winziger Asteroid mit wenig Schwerkraft, Ringplanet, Kristallplanet. Namen und Entwürfe sind eigene.
- **Reise:** Planeten kreisen auf festen Bahnen um die Sonne. Die Rakete fliegt frei, Schwerkraft zieht vom nächsten Planeten. Ein Autopilot oder „Kurs setzen“ hilft Kindern, die Steuerung ist aber nicht nötig zum Ankommen.
- **Karte** des Systems mit allen Planeten, besuchte Planeten markiert.
- **Lockrufe statt Aufträge** (wie in Oliversum geplant): Orte, die man von Weitem sieht, z. B. ein Leuchtturm auf dem Eisplaneten oder ein Wrack im Ring.
- **Sammelbuch:** pro Planet Dinge zum Entdecken (Pflanzen, Tiere, Steine). Gespeichert im `localStorage`, dann den Schlüssel in `../games/datenschutz.html` eintragen.

## Phase 5 – Feinschliff

- Ton: Schritte, Raketentriebwerk, ruhige Musik pro Planet (Web Audio, ohne Dateien wie bei Funke)
- Tag/Nacht durch Eigendrehung der Planeten
- Kollision mit Bäumen und Steinen
- Gamepad, vielleicht Touch-Steuerung für Tablets
- Einstellungen: Grafikqualität, Tasten, Ton

## Offene Entscheidungen

| Frage | Optionen |
|---|---|
| Wie realistisch wird die Reise? | arcade (gerade hinfliegen, Schwerkraft nur nahe am Planeten) ⇄ einfache Bahnen ⇄ KSP wie Oliversum. Empfehlung: arcade mit sichtbarer Schwerkraft nahe der Planeten |
| Maßstab | Planeten in „Spielzeuggröße“ (Umrundung zu Fuß in 1–3 Minuten) und dicht beieinander, damit Reisen Sekunden statt Minuten dauern |
| Benweltall und Oliversum | zwei getrennte Spiele mit unterschiedlicher Zielgruppe (Empfehlung) oder Benweltall als „Kindermodus“ von Oliversum |
| Name des Spiels | „Mein Planet“ passt zu einem Planeten. Für zehn Planeten vielleicht „Benweltall“ oder ein neuer Name |
