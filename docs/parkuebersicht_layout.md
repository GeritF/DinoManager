# Parkuebersicht - Layout und Begruendung

## Einordnung

Zweck dieses Arbeitsschritts war eine erste Parkuebersicht mit einfachen Platzhaltern. Die dabei
entstandenen Koordinaten und Groessenangaben sind nuetzliche Ergebnisse, aber nicht das
eigentliche Ziel und noch keine vollstaendige Bauplanung.

## Begruendung Welt-Variante

Die Parkuebersicht wird als Welt mit Kamera umgesetzt. Mit `canvas_items` und `expand`
variiert die sichtbare Flaeche je nach Seitenverhaeltnis. Gebaeude stehen deshalb an festen
Positionen in der Welt, die Kamera zeigt den Ausschnitt. Die Benutzeroberflaeche liegt
getrennt in eigenen CanvasLayern (technische_entscheidungen.md, TD-006).
Die aktuelle Welt (1280 x 704) passt in die Basisaufloesung;
Wischen wird erst bei groesserer Welt oder Zoom benoetigt.

## Lage der Oberflaeche

- Statusfeld oben links, Infofeld unten links, Meldungen unten rechts.
- Es gibt keine durchgehende Leiste am oberen Rand, weil die Parkflaeche auf Stufe 10 bis dorthin
  reicht.
- Mehrere Meldungen koennen kurzzeitig einen Teil der Gastronomie verdecken. Klicks auf Gebaeude
  bleiben dabei moeglich.

## Raster

Die Angaben im Abschnitt "Raster" sind massgeblich fuer Positionen und Groessen. Die
ASCII-Darstellung dient ausschliesslich der Veranschaulichung fuer menschliche Leser und ist
keine eigenstaendige Datenquelle.

40 x 22 Zellen zu je 32 Einheiten. Angaben als (x, y, Breite, Hoehe) in Zellen.
Weg: (0, 10, 40, 2) und (19, 12, 2, 10). Eingang: (19, 21, 2, 1).

| Gebaeude | Start | Stufe 10 |
|---|---|---|
| Verwaltung | (21, 18, 4, 4) | (21, 15, 7, 7) |
| Pflegestation | (5, 6, 4, 4) | (2, 3, 7, 7) |
| Forschungsstation | (7, 12, 4, 4) | (4, 12, 7, 7) |
| Parkflaeche | (9, 2, 12, 8) | (9, 0, 28, 10) |
| Gastronomie | (30, 12, 4, 4) | (30, 12, 7, 7) |

## Bedeutung der Gebaeudegroessen

- Die Angaben zu Stufe 1 und Stufe 10 geben eine grobe Planungsrichtung vor.
- Gebaeude sollen im Laufe ihrer Ausbaustufen sichtbar wachsen.
- Stufe 2 und Stufe 10 sollen besonders deutliche Erweiterungen darstellen.
- Nicht jede Zwischenstufe muss eine vergroesserte Grundflaeche erhalten.
- Die konkreten Groessen und Erscheinungsbilder aller zehn Stufen werden spaeter festgelegt.
- Die aktuellen Angaben sind keine vollstaendige oder verbindliche Spezifikation aller
  Ausbaustufen.

## Gastronomie vor der Freischaltung

Die ausgegraute Flaeche "Gastronomie Stufe 0" ist eine temporaere Platzhalterdarstellung. Sie
dient nur der Orientierung im fruehen Prototyp, solange noch keine passenden Grafiken
existieren. Spaeter befindet sich dort eine normale gruene Wiese. Vor der Freischaltung soll
nicht offensichtlich erkennbar sein, dass an dieser Stelle ein Gastronomiegebaeude entsteht.

## Zielaufteilung Stufe 10 (nur Dokumentation)

X Parkflaeche, = Pflegestation, + Verwaltung, ~ Forschungsstation, # Gastronomie,
O Weg, E Eingang. Zwei Zeichen entsprechen einer Zelle.

```
..................XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
..................XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
..................XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
....==============XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX......
OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO
OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO
........~~~~~~~~~~~~~~................OOOO..................##############......
........~~~~~~~~~~~~~~................OOOO..................##############......
........~~~~~~~~~~~~~~................OOOO..................##############......
........~~~~~~~~~~~~~~................OOOO++++++++++++++....##############......
........~~~~~~~~~~~~~~................OOOO++++++++++++++....##############......
........~~~~~~~~~~~~~~................OOOO++++++++++++++....##############......
........~~~~~~~~~~~~~~................OOOO++++++++++++++....##############......
......................................OOOO++++++++++++++........................
......................................OOOO++++++++++++++........................
......................................EEEE++++++++++++++........................
```
