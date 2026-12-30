# Technische Rahmenbedingungen - DinoManager

Dieses Dokument beschreibt die technischen Voraussetzungen und Rahmenbedingungen fuer die Entwicklung von DinoManager. Es ergaenzt den allgemeinen Projektkontext und dient als Grundlage fuer technische Entscheidungen.

## 1. Entwicklungsumgebung

| Bereich | Festlegung |
|---|---|
| Betriebssystem | Linux Mint 22.3 |
| Kernel | Linux 7.0.0-56-generic |
| Architektur | x86_64 |
| Entwicklungsumgebung | JetBrains Rider |
| Engine | Godot 4 |
| Programmiersprache | GDScript |

### 1.1 Hardware des Entwicklungs-PCs

| Komponente | Hardware |
|---|---|
| CPU | Intel Core i7-6700T @ 2,80 GHz |
| CPU-Kerne | 4 Kerne / 8 Threads |
| GPU | NVIDIA GeForce GTX 1070 |
| Grafiktreiber | NVIDIA 580.196.11 |
| Arbeitsspeicher | 32 GB |
| OpenGL | Version 4.6 |
| Vulkan-Instance-Version | 1.3.275 |
| Vulkan-API-Version der NVIDIA-GPU | 1.4.312 |

Die Hardware ist fuer die Entwicklung eines 2D-Spiels mit Godot 4 ausreichend.

Der Entwicklungs-PC unterstuetzt sowohl OpenGL als auch Vulkan. Die Auswahl des Renderers richtet sich daher primaer nach den Anforderungen der Zielplattformen und nicht nach einer Einschraenkung des Entwicklungsrechners.

Hinweis: Die tatsaechlich verfuegbare Grafikspeicherkapazitaet wurde noch nicht separat ermittelt.

### 1.2 Entwicklungszeit

Das Projekt wird von einer Einzelperson mit ungefaehr 5-10 Stunden verfuegbarer Entwicklungszeit pro Woche umgesetzt.

Technische Loesungen und Entwicklungsaufgaben sollten diesen zeitlichen Rahmen beruecksichtigen und moeglichst schrittweise umsetzbar sein.

## 2. Zielplattformen

DinoManager soll auf folgenden Plattformen veroeffentlicht werden:

- Linux
- Windows
- Android

Android ist eine vollwertige Zielplattform und wird von Beginn an bei technischen Entscheidungen beruecksichtigt.

Eine moeglichst breite Geraetekompatibilitaet ist ausdruecklich erwuenscht.

### 2.1 Android-Mindestanforderungen

Als Mindestversion fuer Android ist Android 7.0 festgelegt.

Diese Vorgabe basiert auf der Verwendung des Godot-Compatibility-Renderers. Das jeweilige Geraet muss ausserdem OpenGL ES 3.0 unterstuetzen.

Die Android-Version allein garantiert keine vollstaendige Kompatibilitaet. Die tatsaechliche Unterstuetzung muss durch Exporte und Tests auf realen Geraeten ueberprueft werden.

## 3. Android-Testgeraete

Fuer die Entwicklung und Kompatibilitaetstests stehen folgende Geraete zur Verfuegung:

| Geraet | Einsatzzweck |
|---|---|
| Samsung Galaxy S24 | Tests auf moderner Android-Hardware |
| Samsung Galaxy S10 | Tests auf aelterer Android-Hardware |

Das Galaxy S10 dient als wichtiger Referenzpunkt fuer die Kompatibilitaet mit aelteren Geraeten.

Die genaue Hardwarevariante des Galaxy S10 sowie die installierten Android-Versionen der Testgeraete muessen noch dokumentiert werden.

Die Testgeraete dienen zur Ueberpruefung der Kompatibilitaet. Erfolgreiche Tests auf diesen Geraeten sind keine Garantie fuer die Kompatibilitaet mit allen Android-Geraeten.

## 4. Grafik und Darstellung

- 2D-Pixel-Art
- Moeglichst scharfe und unverzerrte Darstellung der Pixelgrafiken
- Unterstuetzung unterschiedlicher Bildschirmaufloesungen und Seitenverhaeltnisse
- Responsive Benutzeroberflaechen fuer Desktop und Android
- Beruecksichtigung von Touchbedienung auf Mobilgeraeten

### 4.1 Skalierung der Spielgrafik

Fuer die Darstellung der Spielwelt ist folgende Skalierungsstrategie festgelegt:

- Godot-Stretch-Modus `viewport`
- Ganzzahlige Skalierung (`integer`)
- Nearest-Filterung fuer Pixelgrafiken
- Aspect-Einstellung `expand`

Die ganzzahlige Skalierung und Nearest-Filterung sollen eine moeglichst scharfe Darstellung der Pixelgrafiken sicherstellen.

Die Aspect-Einstellung `expand` soll unterschiedliche Bildschirmformate beruecksichtigen, ohne die Spielwelt zu verzerren.

Eine feste interne Aufloesung ist noch nicht festgelegt. Sie wird anhand erster Prototypen und Tests bestimmt.

### 4.2 Benutzeroberflaeche

Die Benutzeroberflaeche muss sich an unterschiedliche Bildschirmgroessen und Seitenverhaeltnisse anpassen.

Hierfuer sollen Godot-Control-Nodes, Container und Anker fuer ein responsives Layout verwendet werden.

Texte muessen lesbar und Bedienelemente ausreichend gross und gut bedienbar bleiben. Auf Android ist insbesondere die Touchbedienung zu beruecksichtigen.

Falls die Skalierung der Spielwelt die Darstellung der Benutzeroberflaeche unnoetig einschraenkt, soll die UI technisch getrennt von der niedrig aufgeloesten Spielwelt dargestellt werden.

Die konkrete Umsetzung und die Notwendigkeit einer solchen Trennung werden anhand erster Prototypen ueberprueft.

## 5. Technische Grundsaetze

Bei technischen Entscheidungen gelten folgende Prioritaeten:

1. Breite Kompatibilitaet mit den vorgesehenen Zielplattformen.
2. Stabilitaet und Wartbarkeit.
3. Moeglichst geringe technische Komplexitaet.
4. Beruecksichtigung aelterer Android-Geraete.
5. Vermeidung unnoetiger Hardwareanforderungen.
6. Schrittweise Erweiterbarkeit.

Technische Entscheidungen sollen sich an den tatsaechlichen Anforderungen des Spiels orientieren und keine unnoetigen Abhaengigkeiten von leistungsfaehiger Hardware oder speziellen Grafikfunktionen schaffen.
