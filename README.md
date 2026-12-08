# Benweltall – „Mein Planet“

Ein kleines 3D-Weltraumspiel im Browser. Ein kleiner Astronaut läuft über einen Spielzeug-Planeten. Eine Seite liegt in der Sonne, die andere im Dunkeln. Der Stil ist verspielt und warm, wie ein Weltraum aus einem Kinderbuch.

**Stand (8. Dezember 2026):** Heimatplanet (Radius 600 km, 1200 km Durchmesser) mit Atmosphäre und blauem Himmel, Startplatz, Kran, **Montagehalle (VAB) mit modularen Raketenteilen**, Landebahn mit flugfähigem SSTO (mit VTOL-Schwebemodus), begrenzter Treibstoff und ein Sonnensystem: Sonne in der Mitte, fünf weitere, gleich große Planeten auf Umlaufbahnen und der kleinere Mond Mondkrümel; Flaggen setzen, Helm auf fremden Planeten: Mondkrümel, Glutball, Sandkorn, Eisperle, Lilawelt, Ozeana. Alles in einer HTML-Datei. Online unter <https://games.elmarhepp.de/games/benweltall/>. Wie es weitergeht, steht in [docs/ROADMAP.md](docs/ROADMAP.md).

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
| F | Flagge setzen (nur auf fremden Planeten) |
| B | Montagehalle öffnen (Rakete selbst bauen) |
| E | am Kran: mit dem Aufzug in die Rakete · an der gelandeten Rakete oder am SSTO: einsteigen |
| V | Ansicht wechseln: dritte Person → erste Person (durch die Augen) → zweite Person (Kamera vor der Figur, schaut sie an) |
| 1 – 6, + / − | Größe aller Planeten: 10×, 30×, 100×, 200×, 500×, 15000× (Start: 15000×, Radius 600 km) |
| M | Karte wie in KSP (Tab: andere Mitte) |
| T | Ton an/aus |
| Ziehen / Touchpad mit 2 Fingern wischen | Kamera drehen (Doppelklick: zurück; nach kurzer Pause schwenkt sie von selbst zurück, auch im Flug) |
| Mausrad / Touchpad-Pinch | Abstand der Kamera |

**Rakete**

| Taste | Wirkung |
|---|---|
| Shift | Plasma-Schub |
| Caps Lock | Dauerschub: Triebwerk bleibt an, bis man Caps Lock wieder drückt |
| M | Karte mit Flugbahn |
| W / S | Nase runter / hoch |
| A / D | nach links / rechts |
| Leertaste | Stufe abtrennen |
| L | Landeautomatik an/aus |
| C | Kamera wechseln: Auto / Folgen / Ziel / Seite |
| E | aussteigen (nur gelandet) |
| N | Notruf: zurück zum Startplatz, Tank voll |

**Karte (Taste M, wie in KSP):** Die Kamera fliegt weit hinaus. Die orange Linie zeigt, wohin das Fahrzeug ohne Schub fliegt. **Ap** ist der höchste und **Pe** der tiefste Punkt der Umlaufbahn, 💥 zeigt eine Einschlagstelle. Mit einem Ziel (🎯 oder Autopilot) zeigt die Karte die nächste Annäherung und wo der Zielplanet dann steht. **Tab** wechselt die Mitte: Fahrzeug, die Planeten, die Sonne. Ziehen dreht, das Mausrad zoomt, Doppelklick stellt zurück. Steuern geht in der Karte weiter.

Kamera im Flug (Taste C): **Folgen** hängt hinter dem Triebwerk und schaut in Richtung der Nase. **Ziel** schaut über die Rakete hinweg auf den Zielplaneten, bei der Landung von oben auf den Landeplatz. **Seite** ist die Ansicht schräg von der Seite, wie am Boden. **Auto** (Standard) nimmt „Folgen“ und mit Autopilot „Ziel“, denn beim Bremsen zeigt die Nase vom Planeten weg.

**Ziel anvisieren und Landeautomatik** (Rakete und SSTO): Ein grüner Kreis zeigt, wohin die Nase zeigt. Der Planet darin wird mit 🎯 als Ziel markiert. **L** schaltet den Autopiloten ein. Er fliegt zum Ziel oder, ohne Ziel, zum nächsten Planeten, sucht einen Landeplatz ohne Wasser und Lava, bremst rechtzeitig und setzt senkrecht auf. Die Rakete trennt dabei Stufe 1 selbst ab, das SSTO fliegt mit den VTOL-Düsen. Reicht der Treibstoff nicht, nimmt der Autopilot einen Reservetank. Auf langen Strecken läuft der Autopilot im Zeitraffer (bis 100×, Anzeige ⏩); ein Flug zu einem anderen Planeten dauert je nach Lage etwa zwei bis vier Minuten.

Sanft landen heißt: Tempo unter 12 und nicht schief. Sonst explodiert die Rakete, und man steht kurz darauf wieder neben einer neuen Rakete auf dem Startplatz.

## Montagehalle (VAB)

Mit **B** – oder dem Knopf „🛠️ Rakete selbst bauen“ im Startbild – öffnet sich die Montagehalle. Links stehen die Teile nach Kategorie, in der Mitte dreht sich die Rakete als Vorschau (Ziehen dreht sie), rechts der Stapel von unten nach oben. Ein Klick auf ein Teil legt es **oben auf den Stapel**, das ✕ nimmt es wieder weg, „Standard“ holt die zweistufige Rakete zurück. Ein **Trenner** beendet eine Stufe – daraus entstehen beim Fliegen die Stufen. „🚀 Fertig – zur Startrampe“ baut die Rakete auf den Startplatz; der Kran fährt auf die Türhöhe der Kapsel.

| Teil | Höhe | Wirkung |
|---|---|---|
| Triebwerk „Funke“ | 1,0 | Schub 12 |
| Triebwerk „Plasma“ | 1,3 | Schub 26 |
| Tank klein / mittel / groß | 1,2 / 2,0 / 3,2 | 20 / 40 / 70 Sekunden Vollgas |
| Trenner | 0,4 | beginnt eine neue Stufe |
| Flossen | 0,35 | stabilisieren, sehen gut aus |
| Landebeine | 0,35 | klappen nach der Trennung aus |
| Kapsel / Große Kapsel | 2,2 / 2,9 | Fenster und Tür zum Einsteigen |
| Spitze | 1,7 | leichter Abschluss |

Die Rakete hat so viele Stufen, wie Trenner im Stapel sind. Stufe 1 hat viel Schub (26) und Treibstoff für 70 Sekunden × Größenfaktor (bei 15000×: etwa 4½ Stunden). Ist sie leer, trennt man sie mit der Leertaste ab; sie fällt herunter und zerschellt. Danach fliegt die nächste Stufe mit ihrem eigenen Triebwerk (Schub 12, 60 Sekunden aus zwei Tanks) und klappt ihre Landebeine aus. Fenster und Tür sitzen in der Kapsel oben. Die Fluganzeige zeigt Stufe, Tankbalken und wie viele Stufen noch übrig sind. Vor dem Start prüft die Halle: ohne Triebwerk, Tank oder Kapsel im untersten Abschnitt geht es nicht auf die Rampe.

**SSTO (Raumflugzeug)**

| Taste | Wirkung |
|---|---|
| Shift | Schub |
| Caps Lock | Dauerschub an/aus |
| M | Karte mit Flugbahn |
| A / D | nach links / rechts fliegen (am Boden: lenken) |
| Q / E | nach links / rechts rollen |
| S | ab Tempo 45 hochziehen und abheben |
| W / S | in der Luft Nase runter / hoch |
| Leertaste | VTOL an/aus |
| L | Landeautomatik an/aus |
| C | Kamera wechseln: Auto / Folgen / Ziel |
| F | aussteigen (wenn es steht) |
| N | Notruf: zurück auf die Landebahn, Tank voll |

**VTOL-Modus** (Leertaste): Das SSTO richtet sich waagerecht aus und bleibt über dem nächsten Planeten stehen. Hubdüsen unter Flügeln und Nase halten es in der Luft.

| Taste | Wirkung im VTOL-Modus |
|---|---|
| Shift / X | steigen / sinken (dicht am Boden sanft) |
| W / S | vor / zurück |
| A / D | zur Seite |
| Q / E | drehen |

So kann das SSTO senkrecht starten und landen.

Treibstoff: Der Tank reicht für 150 Sekunden × Größenfaktor Vollgas im All (bei 15000×: etwa 9½ Stunden; der Faktor ist Radius / 2,6 km und wächst mit den Planeten, damit man auch auf riesigen Planeten weit kommt). In der Luft atmen die Triebwerke Luft und brauchen nur ein Viertel. Schweben kostet je nach Schub. Auf der Landebahn oder am Startplatz zu Hause wird im Stand aufgetankt.

Landen: flach und langsam sinken (weniger als 8 m/s nach unten). Lava ist tödlich, zu Fuß und beim Landen. Die Kamera hängt fest hinter dem SSTO und dreht bei Loopings mit.

## Sonnensystem

Die Sonne steht in der Mitte. Glutball (5 250 km), Sandkorn (8 700 km), Mein Planet (15 000 km), Ozeana (21 000 km), Lilawelt (26 250 km) und Eisperle (31 500 km) kreisen um sie; Mondkrümel kreist in 3 300 km Abstand um den Heimatplaneten. Alle Planeten haben 600 km Radius (1200 km Durchmesser, so groß wie Kerbin aus KSP). Nur Mondkrümel ist dreimal kleiner (200 km Radius) und hat dreimal weniger Schwerkraft (0,8 statt 2,4): Dort springt und landet man besonders leicht. Abstände und Sonne wachsen genau wie die Planeten: Mit 1 – 5 kleiner oder größer gemacht, bleibt das Verhältnis gleich. Die Bahnen sind im All als feine Linien zu sehen. Alle Planeten drehen sich außerdem um sich selbst: der Heimatplanet in 20 Minuten, Glutball in 5, Sandkorn in 8, Lilawelt in 10, Ozeana in 12, Eisperle in 15 Minuten. Mondkrümel dreht sich genau so schnell, wie er um den Heimatplaneten kreist, und zeigt ihm deshalb immer dieselbe Seite. Ein Tag auf dem Heimatplanet (Drehung plus Umlauf von 40 Minuten) dauert 40 Minuten: Der Startplatz liegt mal in der Sonne, mal in der Nacht.

Gerechnet wird vom Heimatplaneten aus: Er bleibt im Ursprung und steht still, Sonne, Bahnen und andere Planeten wandern und drehen sich um ihn herum – von unten sieht das aus, als drehe er sich. Was auf einem anderen Planeten steht oder in seiner Nähe fliegt, wird mit ihm mitbewegt und mitgedreht; deshalb kann man auf einem fahrenden Planeten ganz normal landen. Jeder Planet wird von der echten Sonnenposition aus beleuchtet. Wer zu nah an die Sonne fliegt, verglüht.

Auf fremden Planeten trägt die Figur einen Astronautenhelm. Mit **F** setzt sie eine Flagge; die Anzeige zählt, auf wie vielen der sechs Planeten schon eine Flagge weht.

## Was im Spiel steckt

- **Planet aus Rauschen:** Die Höhe kommt aus 3D-Value-Noise mit sechs Oktaven (fBm). Daraus entstehen Meer, Strand, Wiese, Fels und Schnee. Der Zufall hat einen festen Seed (7), deshalb sieht der Planet bei jedem Start gleich aus.
- **Bäume und Steine:** Nadel- und Laubbäume sowie Steine werden als `InstancedMesh` gezeichnet, je nach Größe bis zu 12 000 Bäume. Bäume sind fest: Zu Fuß bleibt man an ihnen hängen, und wer mit Rakete oder SSTO in einen Baum fliegt, explodiert. Die Landeautomatik räumt sich ihren Landeplatz frei.
- **Detailstufen:** Um Figur oder Fahrzeug liegt ein feines Geländestück mit Bäumen. Darum folgen drei immer gröbere Ringe (bei 15000× etwa 3 km, 18 km und 100 km groß), danach die grobe Planetenkugel. Jede gröbere Stufe wird im Shader unter die feinere gedrückt, damit nichts durchscheint. Wasser wird in allen Stufen flach gebaut.
- **Triebwerke:** Der Schub ist als Flamme direkt an den Düsen zu sehen, ohne Abgas-Teilchen.
- **Karte:** Die Flugbahn wird alle 0,15 Sekunden vorausberechnet (Velocity-Verlet). Dabei wandern die Planeten weiter, und das Fahrzeug wird genauso mit ihnen mitgenommen wie im Spiel. Gezeichnet wird die Bahn relativ zum nächsten Planeten.
- **Laufen auf der Kugel:** Position und Blickrichtung sind Einheitsvektoren auf der Kugel. Laufen dreht beide um die gemeinsame Achse. Es gibt keine Schwerkraft-Simulation. Die Figur folgt der Bodenhöhe, der Sprung ist eine einfache Wurfparabel.
- **Licht:** Die Sonne ist ein gerichtetes Licht mit fester Richtung. Der Schattenbereich (90 × 90 Einheiten) folgt der Figur. Sterne und Sonne hängen an einer Gruppe, die mit der Kamera wandert, damit sie immer weit weg wirken.
- **Figur:** Der Astronaut ist aus Grundformen gebaut, mit Lauf-Animation, Wippen beim Gehen und Blinzeln.
- **Montagehalle:** Jedes Teil ist eine eigene Gruppe, Unterkante bei y = 0, mit einer Höhe. `buildStack()` setzt daraus den Stapel zusammen, teilt ihn an den Trennern in Stufen und rechnet Schub, Treibstoff, Türhöhe für den Kran und die Landebeine aus. Die Vorschau in der Halle ist eine zweite kleine Three.js-Szene mit eigenem Renderer; die Rakete am Startplatz wird aus demselben Bauplan gebaut.

## Dateien

```
.
├── index.html           das ganze Spiel: Seite, HUD, Three.js-Code (rund 2 600 Zeilen)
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
