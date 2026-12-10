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

## Phase 2c – Realistischere Optik von Planeten, Rakete und SSTO ✅

Umgesetzt am 8. Dezember 2026. Der Auftrag war „realistischer“, bewusst **nur in der Grafik**: Flugmodell, Treibstoff und Landung bleiben arcade (kein Delta-v, keine Massen, keine Aerodynamik).

| Bereich | Vorher | Jetzt |
|---|---|---|
| Farben | lineare Ausgabe, kein Tonemapping | sRGB-Ausgabe + ACES-Tonkurve, alle Farben von sRGB nach linear umgerechnet (Materialien, Figur, Planeten-Vertexfarben) |
| Materialien | Lambert/Standard ohne Umgebung | PBR mit Rauheit/Metallanteil, kleines gemaltes Umgebungsbild über PMREM (Reflexe auf Metall und Glas), Himmelslicht statt Ambient |
| Planeten | facettierte Kugel, Atmosphäre in einer Lage | weiche Normalen, Polkappen über den Breitengrad, Wolken aus Rauschen (von der echten Sonne beleuchtet, drehend), zweilagige Atmosphäre mit Vorwärtsstreuung |
| Wasser | flache Farbe | Glanzlicht (Blinn-Phong im eigenen Sonnen-Shader) und Fresnel-Aufhellung, Lava und Eis ohne Reflex |
| Rakete | Zylinder und Kegel aus Grundformen | Drehteile (Lathe) mit gerundeten Übergängen, Blechtextur mit Nähten und Nieten, Triebwerksglocke mit Pumpe und Leitungen, Zwischenstufe, RCS-Düsen, Luke mit Griff und Leiter, Decal „MP-1“, Flossen mit Beizung |
| SSTO | Zylinder mit aufgesetzter Nase | runder Rumpf als Drehteil, Cockpitkanzel mit Rahmen, Deltaflügel mit Winglets, Triebwerksgondeln mit Düsen, Fahrwerk mit Rädern und Klappen, Hitzekacheln, Decal „MP-SSTO“ |

Maße, Kollisionspunkte, Kameraanker, Türhöhe und Düsenpositionen wurden **nicht** verändert, damit Kran, Einsteigen, Landung und Autopilot unverändert funktionieren.

Nächste sinnvolle Schritte in dieser Richtung: weiche Schatten mit größerem Radius, Boden mit Normalen-Textur, Wolkenschatten, Nachthimmel mit Milchstraße, Umgebungsverdeckung (AO) an Fahrzeugen.

**Nachtrag (Schattenflimmern):** Der Schattenbereich folgte der Figur ohne Raster-Einrastung, deshalb wanderte die Schattenkarte bei jeder Bewegung um Bruchteile eines Texels (Kanten kriechen), und die großen Bias-Werte lösten den Schatten bei flacher Sonne vom Fahrzeug ab. Jetzt rastet `placeSun()` Ziel und Licht auf das Texel-Raster ein (104 m / 2048 = 5,1 cm), Bias 0,0002/0,025, Nah-/Fernbereich 90…340, Bereich 104 × 104 m.

## Phase 2d – Montagehalle (VAB) auf Basis der realistischen Teile ✅

Umgesetzt am 8. Dezember 2026. Die Halle war schon einmal da (Phase 2b), wurde zurückgenommen und jetzt neu gebaut – diesmal mit den realistischen Formen aus Phase 2c:

- **Taste B** öffnet und schließt die Halle (zu Fuß auf Mein Planet); „Fertig“ setzt den Stapel auf die Rampe.
- **Elf Teile** als Baukasten: 2 Triebwerke (Glocke, Pumpe, Leitungen), 3 Tanks (gerundete Blechrümpfe mit Nähten und Kabelkanal), Trenner (mit Zwischenstufe, die das nächste Triebwerk verdeckt), Flossen (Standfüße), Landebeine, 2 Kapseln (Fenster, Tür, Leiter, Steuerdüsen) und eine Spitze.
- **Flugmodell daran angepasst:** `RK.sect` statt fester Stufen, `stage()` trennt beliebig oft, abgetrennte Stufen fallen als Liste, Kollisionshöhe, Kamera, HUD und der Fußabdruck für die Kollision zu Fuß kommen aus dem Bauplan.
- **Kran folgt der Kapsel:** Brücke und Aufzug fahren auf die Türhöhe des Bauplans (`rocket.doorY`), der Turm bleibt 9,6 hoch.
- **Prüfung vor dem Start:** ohne Triebwerk, Tank und Kapsel im untersten Abschnitt bleibt „Fertig“ gesperrt.
- **Breite je Teil:** ⌀ 1,0 / 1,4 / 1,8 – beim Einbau über die Leiste oben in der Palette gewählt, im Stapel pro Zeile umschaltbar. Schub und Tankinhalt wachsen mit der Breite² (breitere Düse = mehr Schub, breiterer Tank = mehr Treibstoff), Triebwerke werden auch etwas höher; Trenner, Flossen und Landebeine skalieren mit, damit der Stapel zusammenpasst. Kapseln und Spitze bleiben schmal, sonst reicht die Kranbrücke nicht bis zur Tür; der Fußabdruck für die Kollision zu Fuß kommt aus der breitesten Stelle.
- **Länge je Tank:** ↑ 1,0 / 1,5 / 2,0 – die Länge steckt in der Geometrie (`ctx.hEff`, runde Enden bleiben rund), der Treibstoff wächst mit Breite² × Länge. Im Stapel schaltet ein zweiter Knopf je Tank-Zeile die Länge weiter.
- **Streben wie in KSP:** Werkzeug „Strebe setzen“ in der Palette, dann zwei Klicks in die 3D-Vorschau (Raycast gegen das Vorschau-Modell, Punkte in Raketenkoordinaten in `designStruts`). Die **geklickte Strebe sitzt genau an ihrem Platz**, die Symmetrie 1×/2×/4× legt nur **Kopien** um die Raketenachse (`k·2π/N` in `pushStruts()`; der frühere 45°-Versatz verschob die geklickten Punkte und ließ 2×/4× ins Leere laufen). Sie hängt an der Stufe ihres unteren Endes und fällt mit ihr ab. Reine Optik – das Modell ist starr.
- **Radialer Trenner:** `rsep` in der Seitenkette (wird per `rank()` ganz unten einsortiert) markiert die Kette als abwerfbar. `stage()` wirft zuerst alle Seitenketten mit Trenner ab (eigene `droppedList`-Einträge, Schub und Tank der Stufe werden abgezogen, Flammen entfernt), erst der nächste Druck trennt die Kernstufe.
- **Navball unten links, immer sichtbar:** Canvas-Kurskugel im KSP-Stil. Die Kugel wird als 110×110-Bild aus der Lage gefüllt (Himmel blau / Boden braun, **weißer Horizont**, **Leiter alle 10°** über `pitch = asin(d·up)`), Kurszahlen N/O/S/W liegen am Horizont (Norden = Drehachse `ON` in die örtliche Ebene gelegt, Osten im rechten Winkel), oben ein Zeiger für „oben“, unten `HDG …°`, oben die Steigung. Kugel-Achsen wie bei einer Kamera (`c = r × f`), sonst ist das Bild spiegelverkehrt. Zeigt im Flug das Fahrzeug, sonst die Figur (`navBasis()`); das Tastenfeld sitzt fest darüber (`#keys{bottom:186px}`).
- **Seitliche Teile (Strap-on):** Zeile im Stapel anklicken, Symmetrie 1× / 2× / 4× wählen, dann unter „Seitlich“ **Seitentriebwerk**, **Seitentank**, **Seitenspitze** oder **Seitlicher Trenner** anklicken. Die Teile hängen als Kette neben dem Kern dieser Zeile (`design[i].side = [{id,n}]`) und sortieren sich selbst: Trenner (0) unten, Triebwerk (1), Tanks (2), **Spitze (3) oben** (`rank` in `buildStack()`); Basiswinkel 45° bei 2×/4×, damit Kran und Fenster frei bleiben. Schub und Tankinhalt zählen zur Stufe, die Flammen der Seitentriebwerke laufen mit (`sec.flames`), der Kollisions-Fußabdruck wächst mit.
- **Seitenbooster als eigene Stufen:** Jede Seitenkette mit Trenner ist eine eigene Stufe. `stage()` wirft pro Tastendruck **eine** Kette ab (`sec.side.find(s=>s.sep&&!s.dropped)`, Schub/Tank werden von der Stufe abgezogen, die Gruppen fliegen seitlich weg), erst wenn keine mehr hängt, kommt die Kernstufe. Ein ✂️ in der Stapel-Liste markiert solche Zeilen.
- **Teile frei verschieben (Drag & Drop):** Palette-Teile und Stapel-Zeilen reagieren auf `pointerdown` (nur Maus); `vabDragStart/vabDragOn/vabDragOff` zeichnen eine gelbe Linie an die Einfügestelle (`vabDropIndexAt` rechnet aus den Zeilen-Rechtecken um, weil die Liste oben mit dem letzten Teil beginnt). Beim Loslassen wird per `splice` an dieser Stelle eingesetzt (`vabDragOff`), seitliche Teile hängen sich an die Zeile unter der Linie. Ohne Ziehen greift weiter der Klick-Pfad, Touch bleibt beim Antippen (Palette muss scrollbar bleiben).
- **Maße stufenlos:** Jedes Teil hat ⌀ (Breite 0,6–2,0) und ↑ (Länge 0,5–3,0); `entryOf` klemmt die Zahlen (`dimW`/`dimL`). Teile mit `varH` bauen ihre Geometrie mit `hEff`, alle anderen werden über den Maßstab gestreckt (Düsen, Flossen, Beine). Links zwei Regler für neue Teile, in den Zeilen und Booster-Unterzeilen `sizeChip`: ziehen = stufenlos, klicken = Raster; live baut `vabLiveRefresh()` nur Vorschau und Kennzahlen.
- **Gebaute Teile in 3D packen und verschieben:** Klick auf ein Teil wählt die Zeile (`selRow`), Ziehen über 6 px ruft `beginMove()` – das Teil verschwindet aus dem Bauplan und hängt als Geist an der Maus, `moveOrigin` merkt sich den alten Platz; Loslassen setzt es (`placeHeld`), Esc/Rechtsklick/ohne Ziel legt es zurück (`clearHold`). `vabPickAt` liefert dafür `si` (Kette) über `userData.si` an den Booster-Gruppen.
- **Radialer Trenner wie im Vorbild:** dunkle Montageplatte am Kern mit eingelassener Front, gelben Sprengkeilen (auch außen sichtbar), grauen Anschlussösen, Klemmblöcken und vier Streben mit Endstücken zum Booster; Seitenketten bekommen mit Trenner 0,2 statt 0,07 Luft (`gap`), damit Platte und Streben sichtbar sind.
- **Vorschau-Bedienung:** Mausrad zoomt (`vabZoom`), rechte/mittlere Maustaste dreht wie die linke, damit man auch bei bildfüllender Rakete drehen kann.
- **Teil in der Hand wie in KSP:** Klick in der Palette nimmt das Teil auf (`heldId`, `holdPart()`): es wird einmal als halb durchsichtiger Geist aus eigenen Materialklonen gebaut und in die Vorschau-Szene gehängt. `updateHold()` wirft pro Mausbewegung einen Strahl durch die Vorschau (`vabRayAt`), `vabPickAt()` liefert den **Bauplan-Index** des getroffenen Teils – dafür setzt `buildStack()` an jedes Teil `userData.di` (auch an die Booster-Halter) und gibt `spans` (y0/y1/r je Teil) zurück. Aus Trefferhöhe und `spans` folgt das Einrasten: obere Hälfte = **darüber** (`idx=di+1`), untere = **darunter** (`idx=di`, Geist auf `y0−h`), seitliche Teile an die Zeile mit Position aus `sideGeom()` (gleiche Sortierung wie der Stapel: Trenner, Triebwerk, Tanks, Spitze; Basiswinkel 45° bei 2×/4×). Ein grüner Ring (`heldMark`, Torus, skaliert auf `p.r*1.4`) zeigt die Stelle, ohne Treffer schwebt das Teil am Mauszeiger (`ray.origin + ray.direction*dist`) – so sieht man es mitwandern. `placeHeld()` setzt per `splice`/`side.push` und räumt den Geist ab; Esc, Rechtsklick oder ein zweiter Klick auf dasselbe Teil rufen `clearHold()`. Gesetzt wird immer das, was eingerastet **sichtbar** war (kein zweites, abweichendes Pick beim Loslassen). Unsichtbare Objekte (Flammenkegel) werden beim Strahl übersprungen, sonst rastet das Teil an der Düse ein.

Offen für später: Teile per Drag & Drop umsortieren, Seitenbooster, Baupläne speichern (`localStorage` müsste in `datenschutz.html` eingetragen werden), Teile mit Gewicht und Delta-v.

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
