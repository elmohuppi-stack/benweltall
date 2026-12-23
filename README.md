# Benweltall – „Mein Planet“

Ein kleines 3D-Weltraumspiel im Browser. Ein kleiner Astronaut läuft über einen Spielzeug-Planeten. Eine Seite liegt in der Sonne, die andere im Dunkeln. Der Stil ist verspielt und warm, wie ein Weltraum aus einem Kinderbuch.

**Stand (8. Dezember 2026):** Heimatplanet (Radius 600 km, 1200 km Durchmesser) mit Atmosphäre, Wolken und blauem Himmel, Startplatz, Kran, **Montagehalle (VAB) mit modularen Raketenteilen**, Landebahn mit flugfähigem SSTO (mit VTOL-Schwebemodus), begrenzter Treibstoff und ein Sonnensystem: Sonne in der Mitte, fünf weitere, gleich große Planeten auf Umlaufbahnen und der kleinere Mond Mondkrümel; Flaggen setzen, Helm auf fremden Planeten: Mondkrümel, Glutball, Sandkorn, Eisperle, Lilawelt, Ozeana. Rakete, SSTO und Planeten sind detaillierter und realistischer gezeichnet (siehe „Was im Spiel steckt“). Alles in einer HTML-Datei. Online unter <https://games.elmarhepp.de/games/benweltall/>. Wie es weitergeht, steht in [docs/ROADMAP.md](docs/ROADMAP.md).

## Starten

`index.html` im Browser öffnen, per Doppelklick. Es gibt keinen Build-Schritt und keinen Server. Three.js r128 und die Schrift Baloo 2 liegen in `vendor/`, das Spiel lädt nichts aus dem Netz.

Die Links „← Alle Spiele“ und „Datenschutz“ im Startbild zeigen auf die Spielesammlung und führen lokal ins Leere.

## Steuerung

**Maus:** Ein Klick ins Spiel fängt die Maus ein; links/rechts bewegen dreht dann wie A/D (zu Fuß und im Flug). Mit gedrückter Taste dreht die Bewegung die Kamera. **Esc** gibt die Maus frei.

Im Spiel zeigt **Esc** oder **H** (oder der Knopf „H Hilfe“ oben rechts) die Tastenbelegung passend zu Figur, Rakete, SSTO oder VTOL. Solange das Panel offen ist, steht das Spiel still; **Esc** oder **H** schließt es. Dort lassen sich auch die großen Tasten unten links ausblenden (bleibt im Browser gespeichert), und ein Knopf führt zur Spieleübersicht.

**Zu Fuß**

| Taste | Wirkung |
|---|---|
| W / S | vorwärts / rückwärts laufen |
| A / D | nach links / rechts drehen |
| Shift | rennen |
| Leertaste | springen |
| F | Flagge setzen (nur auf fremden Planeten) |
| B | Montagehalle öffnen (Rakete bauen) |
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
| A / D oder Q / E | nach links / rechts drehen |
| Leertaste | erst die Seitenbooster (je Druck einer), dann die Kernstufe abwerfen |
| L | Landeautomatik an/aus |
| C | Kamera wechseln: Auto / Folgen / Ziel / Seite |
| E | aussteigen (nur gelandet) |
| N | Notruf: zurück zum Startplatz, Tank voll |

## Montagehalle (VAB)

**B** öffnet und schließt die Montagehalle (nur zu Fuß auf „Mein Planet“). Links stehen die Teile nach Kategorie, in der Mitte dreht sich die Rakete als 3D-Vorschau (Ziehen dreht sie), rechts der Stapel von unten nach oben.

**Bauen wie in KSP:** Ein Klick auf ein Teil nimmt es **in die Hand** – es hängt halb durchsichtig an der Maus und schwebt mit, solange du nicht über der Rakete bist. Fährst du über die Rakete, **rastet** es ein: ein **grüner Ring** zeigt die Stelle, und das Teil sitzt schon an seinem Platz (über der oberen Hälfte eines Teils = **darüber**, unter der unteren = **darunter**). Ein **Klick in die Vorschau** setzt es fest, **Esc** oder Rechtsklick legt es zurück, ein zweiter Klick auf dasselbe Paletten-Teil ebenfalls. **Seitliche Teile** (Triebwerk, Tank, Spitze, Trenner) hängen sich neben die Zeile, über der du klickst – die Kette sortiert sich selbst (Trenner unten, Spitze oben). Zusätzlich lässt sich jedes Teil auch aus der Palette **in die Liste rechts ziehen** (gelbe Linie = Einfügestelle) und eine vorhandene Zeile dort **umsortieren**; auf Touch-Geräten tippst du das Teil an und dann auf die Rakete. Das ✕ nimmt ein Teil weg, „Standard“ holt die zweistufige Rakete zurück. Ein **Trenner** beginnt eine neue Stufe; seine Zwischenstufe verdeckt das Triebwerk der nächsten Stufe, bis sie zündet. „🚀 Fertig – zur Startrampe“ baut die Rakete auf den Startplatz – die Brücke des Krans fährt dabei auf die Türhöhe deiner Kapsel.

**Maße für jedes Teil:** Jedes Teil hat **⌀ Breite** (0,6–2,0) und **↑ Länge** (0,5–3,0), 1,0 = Normalmaß. Links stellst du die Maße für die Teile ein, die du als Nächstes nimmst; in der Liste rechts ziehst du an den Chips der Zeile (stufenlos) oder klickst sie an (nächstes Raster) – das gilt auch für die Unterzeilen der Seitenbooster. Breiter heißt mehr Schub (Schub ~ ⌀²) und mehr Treibstoff (Volumen ~ ⌀² · Länge), länger heißt mehr Tankvolumen. Kapseln, Spitzen und Düsen wachsen mit.

**Umbauen in 3D:** Ein **Klick auf ein gebautes Teil** wählt es aus (die Zeile rechts leuchtet), **Ziehen** nimmt es auf: es verschwindet aus der Rakete, hängt halb durchsichtig an der Maus und rastet wieder ein – beim Loslassen sitzt es an der neuen Stelle, samt mitgenommener Seitenbooster. **Esc**, Rechtsklick oder Loslassen ins Leere legt es an seinen alten Platz zurück. Drehen: linke Maustaste auf freier Fläche ziehen – oder **rechte/mittlere** Taste überall; das **Mausrad zoomt**.

| Teil | Höhe | Wirkung |
|---|---|---|
| Triebwerk „Plasma“ | 1,0 | Schub 26, große Glocke |
| Triebwerk „Funke“ | 0,55 | Schub 12, kleine Glocke |
| Tank groß / mittel / klein | 3,0 / 1,5 / 0,9 | 70 / 40 / 20 Sekunden Vollgas bei Normalmaß |
| Seitentank klein / groß | 0,9 / 2,4 | seitlich, 20 / 60 s |
| Seitentriebwerk | 0,5 | seitlich, Schub 12 |
| Seitenspitze | 0,7 | seitlich, schließt den Booster oben ab |
| Seitlicher Trenner | 0,28 | Montageplatte mit Sprengschnur und Streben; macht Seitenbooster abwerfbar (jeder Booster = eigene Stufe) |
| Trenner | 0,35 | beginnt eine Stufe, mit Zwischenstufe |
| Flossen | 0,25 | stabilisieren, sind zugleich Standfüße |
| Landebeine | 0,25 | klappen nach der Trennung aus |
| Kapsel / Große Kapsel | 2,2 / 2,9 | Fenster und Tür zum Einsteigen |
| Spitze | 1,4 | leichter Abschluss |

Die Standardrakete ist 9,1 hoch, hat zwei Stufen, Schub 38 und 110 Sekunden Treibstoff: unten Plasma-Triebwerk mit großem Tank (26, 70 s), nach dem Trenner Funke-Triebwerk mit mittlerem Tank (12, 40 s) und die Kapsel oben. Treibstoffsekunden gelten bei Vollgas und wachsen mit der Planetengröße (× Größenfaktor, bei 15000× etwa 231-fach); jeder Tank zählt für die Stufe, in der er steckt. Die Fluganzeige zeigt Stufe und Tankbalken. Vor dem Start prüft die Halle: ohne Triebwerk, Tank oder Kapsel im untersten Abschnitt geht es nicht auf die Rampe.

**Breite (Durchmesser):** Oben in der Palette stehen **⌀ 1,0 / 1,4 / 1,8** – die gewählte Breite gilt für die Teile, die du als Nächstes anklickst. Im Stapel rechts zeigt jede Zeile ihre Breite als Knopf; ein Klick darauf schaltet sie weiter (1,0 → 1,4 → 1,8 → 1,0), so lässt sich auch ein schon gesetztes Teil verbreitern. **Tanks** halten mit der Breite mehr Treibstoff, **Triebwerke** werden größer, breiter und stärker (beides wächst mit der Breite im Quadrat: 1,4× Breite ≈ 2× Schub/Treibstoff, 1,8× ≈ 3,2×). Trenner, Flossen und Landebeine wachsen mit, damit der Stapel zusammenpasst; Kapseln und Spitze bleiben schmal. Der Fußabdruck für die Kollision zu Fuß kommt aus der breitesten Stelle.

**Länge (höher bauen):** Die Leiste **↑ 1,0 / 1,5 / 2,0** macht Tanks länger – gleiche Form (runde Enden bleiben), mehr Höhe und mehr Treibstoff (Treibstoff ~ Breite² × Länge). Im Stapel hat jede Tank-Zeile dafür einen zweiten Knopf **↑ 1,5**, der beim Anklicken weiterschaltet. Auch nachträglich, also am schon gebauten Stapel.

**Seitliche Triebwerke, Tanks und Spitzen (Strap-on):** Unter „Seitlich“ gibt es **Seitentriebwerk** (Schub 12), **Seitentank klein** (20 s), **Seitentank groß** (60 s) und die **Seitenspitze** (0,7 hoch, roter Ring, schließt den Booster oben ab). Erst die Zeile im Stapel anklicken (sie wird gelb umrandet), dann die Leiste **Seiten 1× / 2× / 4×** wählen und das Teil anklicken – es sitzt dann neben dem Kern dieser Zeile, und zwar als Kette, die sich selbst sortiert: **Trenner unten, Triebwerke darüber, Tanks, ganz oben die Spitze**, egal in welcher Reihenfolge du klickst. Alternativ ein seitliches Teil einfach **auf die richtige Zeile ziehen** – es hängt sich dann dort an. Sie zählen mit Schub und Treibstoff zur Stufe, zünden mit ihr, fallen mit ihr ab und vergrößern den Fußabdruck für die Kollision. Mit **Streben** verbindest du sie mit dem Kern – die Streben halten, was sie versprechen: Sie sind am Modell fest und fallen mit ihrer Stufe.

**Streben (wie in KSP):** Links unten „🔗 Strebe setzen“ anklicken, dann **zwei Punkte an der Rakete** in der Vorschau anklicken – zwischen ihnen entsteht ein Strebenbalken (der erste Punkt wird gelb markiert). Die eingestellte **Symmetrie (Seiten 1× / 2× / 4×)** gilt auch hier: die geklickte Strebe bleibt genau da, wo du geklickt hast, und wird für die anderen Seiten um 90° bzw. 180° um die Raketenachse **kopiert** – 2× ergibt also rechts und links je einen Balken, 4× vier Stück im Kreuz. Weitere Paare sind möglich, „Letztes weg“ nimmt im Streben-Modus die letzte Strebe zurück. Jede Strebe hängt an der Stufe, in der ihr unteres Ende sitzt, und fällt mit ihr ab. Streben sind Optik: Das Modell ist starr, es gibt kein Wackeln, das sie verhindern müssten.

**Seitlichen Trenner benutzen:** Setz unter „Seitlich“ einen **Seitlichen Trenner** an die Zeile, an der der Booster hängen soll – er wird automatisch ganz unten in der Seitenkette einsortiert (darüber Triebwerk, Tank, Spitze). **Jeder Booster mit Trenner ist seine eigene Stufe:** Im Flug wirft die **Leertaste** sie nacheinander ab – erst alle seitlichen Booster (der erste Druck den einen, der nächste den anderen, jeweils mit Schub und Tank; die Anzeige sagt, wie viele noch hängen), danach die Kernstufe. Ohne Trenner bleibt der Booster für immer an seiner Stufe. In der Stapel-Liste markiert ein ✂️ die Zeilen mit abwerfbaren Boostern.

**Navball (Kurskugel, unten links – immer sichtbar):** Blauer Himmel, brauner Boden, **weißer Horizont** und eine **Leiter alle 10°**, dazu die **Kurszahlen N / O / S / W** (bzw. 30, 60, …) am Horizont und oben ein gelber Zeiger für „oben“. Das gelbe Kreuz in der Mitte ist die Nase, unten steht der Kurs (**HDG 000°**), oben die Steigung. Marken: **prograd** (grüner Kreis mit Punkt), **retrograde** (Kreis mit Kreuz), **radial** (blauer Punkt) und das **Ziel** (lila Raute). Im Flug zeigt die Kugel das Fahrzeug, zu Fuß die Blickrichtung der Figur. Das Tastenfeld sitzt darüber (im Hilfe-Panel ausblendbar).

**Karte (Taste M, wie in KSP):** Die Kamera fliegt weit hinaus. Die orange Linie zeigt, wohin das Fahrzeug ohne Schub fliegt. **Ap** ist der höchste und **Pe** der tiefste Punkt der Umlaufbahn, 💥 zeigt eine Einschlagstelle. Mit einem Ziel (🎯 oder Autopilot) zeigt die Karte die nächste Annäherung und wo der Zielplanet dann steht. **Tab** wechselt die Mitte: Fahrzeug, die Planeten, die Sonne. Ziehen dreht, das Mausrad zoomt, Doppelklick stellt zurück. Steuern geht in der Karte weiter.

Kamera im Flug (Taste C): **Folgen** hängt hinter dem Triebwerk und schaut in Richtung der Nase. **Ziel** schaut über die Rakete hinweg auf den Zielplaneten, bei der Landung von oben auf den Landeplatz. **Seite** ist die Ansicht schräg von der Seite, wie am Boden. **Auto** (Standard) nimmt „Folgen“ und mit Autopilot „Ziel“, denn beim Bremsen zeigt die Nase vom Planeten weg.

**Ziel anvisieren und Landeautomatik** (Rakete und SSTO): Ein grüner Kreis zeigt, wohin die Nase zeigt. Der Planet darin wird mit 🎯 als Ziel markiert. **L** schaltet den Autopiloten ein. Er fliegt zum Ziel oder, ohne Ziel, zum nächsten Planeten, sucht einen Landeplatz ohne Wasser und Lava, bremst rechtzeitig und setzt senkrecht auf. Die Rakete trennt dabei Stufe 1 selbst ab, das SSTO fliegt mit den VTOL-Düsen. Reicht der Treibstoff nicht, nimmt der Autopilot einen Reservetank. Auf langen Strecken läuft der Autopilot im Zeitraffer (bis 100×, Anzeige ⏩); ein Flug zu einem anderen Planeten dauert je nach Lage etwa zwei bis vier Minuten.

Sanft landen heißt: Tempo unter 12 und nicht schief. Sonst explodiert die Rakete, und man steht kurz darauf wieder neben einer neuen Rakete auf dem Startplatz.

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
- **Hindernisse zu Fuß:** Kran, Rakete und SSTO halten die Figur auf. Die Rakete hat einen runden Fußabdruck über Triebwerk, Steuerflossen und Standfüßen; beim SSTO sind Rumpf und beide Deltaflügel mit passenden Kreisen abgedeckt (Flügelwurzel groß, Flügelspitze klein). Solange ein Fahrzeug fliegt, blockiert es nicht.
- **Detailstufen:** Um Figur oder Fahrzeug liegt ein feines Geländestück mit Bäumen. Darum folgen drei immer gröbere Ringe (bei 15000× etwa 3 km, 18 km und 100 km groß), danach die grobe Planetenkugel. Jede gröbere Stufe wird im Shader unter die feinere gedrückt, damit nichts durchscheint. Wasser wird in allen Stufen flach gebaut.
- **Triebwerke:** Der Schub ist als Flamme direkt an den Düsen zu sehen, ohne Abgas-Teilchen.
- **Karte:** Die Flugbahn wird alle 0,15 Sekunden vorausberechnet (Velocity-Verlet). Dabei wandern die Planeten weiter, und das Fahrzeug wird genauso mit ihnen mitgenommen wie im Spiel. Gezeichnet wird die Bahn relativ zum nächsten Planeten.
- **Laufen auf der Kugel:** Position und Blickrichtung sind Einheitsvektoren auf der Kugel. Laufen dreht beide um die gemeinsame Achse. Es gibt keine Schwerkraft-Simulation. Die Figur folgt der Bodenhöhe, der Sprung ist eine einfache Wurfparabel.
- **Licht:** Die Sonne ist ein gerichtetes Licht mit fester Richtung. Der Schattenbereich (90 × 90 Einheiten) folgt der Figur. Sterne und Sonne hängen an einer Gruppe, die mit der Kamera wandert, damit sie immer weit weg wirken.
- **Figur:** Der Astronaut ist aus Grundformen gebaut, mit Lauf-Animation, Wippen beim Gehen und Blinzeln.
- **Licht und Materialien (realistischer Look):** Der Renderer gibt in sRGB aus und nutzt die filmische Tonkurve ACES; alle Farben werden dafür von sRGB nach linear umgerechnet. Rakete, SSTO und Startplatz bestehen aus PBR-Materialien mit Rauheit und Metallanteil und spiegeln ein kleines gemaltes Umgebungsbild (PMREM), dazu kommt Himmelslicht (Hemisphere) statt flächigem Ambient.
- **Schatten ohne Flimmern:** Sonne, Schattenbereich und Materialien folgen der Figur bzw. dem Fahrzeug. Das Ziel der Schattenkamera wird auf das Texel-Raster der Schattenkarte eingerastet – sonst verschiebt sich die Karte bei jeder Bewegung um Bruchteile eines Texels und alle Kanten kriechen. Kleine Bias-Werte (0,0002/0,025 statt 0,0006/0,06) halten den Schatten am Objekt, ein enger Nah-/Fernbereich (90…340) verhindert Streifen bei flacher Sonne.
- **Planeten realistischer:** Runde Normalen statt Facetten, Polkappen über den Breitengrad, Wolken aus Rauschen (von der echten Sonne beleuchtet und langsam drehend), eine zweilagige Atmosphäre mit Vorwärtsstreuung und ein Wasser mit Glanzlicht und Fresnel-Aufhellung. Die Beleuchtung kommt weiterhin aus der echten Sonnenrichtung.
- **Rakete und SSTO realistischer:** Rümpfe sind Drehteile mit gerundeten Übergängen, dazu Blech-Textur (Nähte, Nieten, Alterung), Triebwerksglocken, Zwischenstufe, RCS-Düsen, Luke mit Griff und Leiter, Decals („MP‑1“, „MP‑SSTO“), beim SSTO Cockpitkanzel, Deltaflügel mit Winglets, Triebwerksgondeln, Fahrwerk mit Rädern und Hitzekacheln. Die Maße bleiben gleich, damit Kamera, Kran, Kollision und Flugmodell unverändert passen.
- **Montagehalle (VAB):** Jedes Teil ist eine eigene Gruppe, Unterkante bei y = 0, mit einer Höhe; `buildStack()` setzt daraus den Stapel zusammen, teilt ihn am Trenner in Stufen und rechnet Schub, Treibstoff, Türhöhe für den Kran und den Fußabdruck für die Kollision aus. Die Vorschau in der Halle ist eine zweite kleine Three.js-Szene mit eigenem Renderer; die Rakete am Startplatz wird aus demselben Bauplan gebaut. Die Teile selbst nutzen die realistischen Formen (Drehteile, Glocken, Blechtextur, Kapsel mit Fenster und Tür). **Frei verschieben:** Die Palette-Teile und die Stapel-Zeilen hören auf `pointerdown`; `vabDragStart/On/Off` ziehen eine gelbe Linie (`#vabDrop`) an die Einfügestelle, gerechnet aus den Zeilen-Rechtecken (`vabDropIndexAt`). Fallen gelassen wird per `splice` an dieser Stelle, seitliche Teile hängen sich an die Zeile unter der Linie (`addPart`). Ohne Ziehen bleibt der Klick-Pfad (anhängen/auswählen); auf Touch ist Ziehen aus, damit die Palette scrollbar bleibt. **Teil in der Hand:** `holdPart()` baut das Teil einmal als halb durchsichtigen Geist (`heldGhost`, eigene Materialklone) in die Vorschau-Szene, `updateHold()` strahlt bei jeder Mausbewegung durch die Vorschau (`vabRayAt`/`vabPickAt`), und `buildStack()` hängt dafür an jedes Teil `userData.di` (Bauplan-Index) und liefert `spans` (y0/y1 je Teil) zurück. Über der oberen Hälfte eines Teils wird darüber eingesetzt, unter der unteren darunter (`idx`), seitliche Teile bekommen ihre Position aus `sideGeom()` (gleiche Sortierung wie der Stapel); ein grüner Ring (`heldMark`) markiert die Stelle. `placeHeld()` setzt per `splice` bzw. `side.push` fest, Esc/Rechtsklick rufen `clearHold()`.
- **Maße stufenlos (⌀ und ↑ für alle Teile):** Ein Bauplan-Eintrag ist `{id,w,l,side:[{id,n,w,l}]}`; `dimW/dimL` klemmen auf 0,6–2,0 bzw. 0,5–3,0 (1 = Normalmaß). Teile mit `varH` (Tanks, Kapsel, Spitzen, Trenner, Seitenteile) bauen ihre Geometrie mit `hEff = p.h · growY · l`, die Länge steckt also im Körper; Teile ohne `varH` (Düsen, Flossen, Beine) werden über `pg.scale.y = growY · l` gestreckt, die Breite ist immer `pg.scale.x/z = w` (das frühere `noWidth`/`lenScale` ist weg). Schub ~ w², Treibstoff ~ w² · l. Die Regler links (`buildWidthBar`) setzen die Maße für neue Teile, die Chips in den Zeilen (`sizeChip`) ändern eine vorhandene Zeile: Ziehen = stufenlos (0,05 je 4 px), Klick = nächstes Raster aus `WIDTHS`/`LENGTHS` – auch in den Unterzeilen der Booster. Während des Ziehens baut `vabLiveRefresh()` nur Vorschau und Kennzahlen neu (`vabRefresh()` baut die ganze Liste und würde den Chip unter dem Finger ersetzen).
- **Gebaute Teile in 3D umbauen:** `vabPickAt()` liefert neben `di` (Zeile) auch `si` (Platz in der Boosterkette) – dafür stempelt `buildStack()` `userData.di` an jedes Teil und `userData.si` an die Booster-Gruppe `bp`. Ein Klick auf die Rakete setzt `selRow` und merkt den Klick in `pickPending`; zieht man weiter als 6 px, holt `beginMove()` das Teil aus dem Bauplan (samt Seitenboostern, bzw. aus der Kette) und übergibt es dem normalen Geist – `moveOrigin` merkt sich den alten Platz. `placeHeld()` setzt an der neuen Stelle ein, `clearHold()` legt bei Esc/Rechtsklick/ohne Ziel zurück. Seitenketten teilen sich jetzt eine Achse (`off = coreR + chainR + gap`); `gap` wächst mit einem radialen Trenner auf 0,2, damit Montageplatte und Streben Platz haben. Die Vorschau zoomt per Mausrad (`vabZoom`), rechte/mittlere Maustaste dreht wie die linke.
- **Physik bleibt arcade:** Schub, Tank und Landung sind bewusst einfach (kein Delta‑v, keine Massen); „realistisch“ ist hier die Optik, nicht die Bahnmechanik.

## Dateien

```
.
├── index.html           das ganze Spiel: Seite, HUD, Three.js-Code (rund 2 900 Zeilen)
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
