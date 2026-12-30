# Technische Rahmenbedingungen – DinoManager

Dieses Dokument beschreibt die technischen Voraussetzungen und Rahmenbedingungen für die Entwicklung von DinoManager. Es ergänzt den allgemeinen Projektkontext und dient als Grundlage für technische Entscheidungen.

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

Die Hardware ist für die Entwicklung eines 2D-Spiels mit Godot 4 ausreichend.

Der Entwicklungs-PC unterstützt sowohl OpenGL als auch Vulkan. Die Auswahl des Renderers richtet sich daher primär nach den Anforderungen der Zielplattformen und nicht nach einer Einschränkung des Entwicklungsrechners.

Hinweis: Die tatsächlich verfügbare Grafikspeicherkapazität wurde noch nicht separat ermittelt.

### 1.2 Entwicklungszeit

Das Projekt wird von einer Einzelperson mit ungefähr 5–10 Stunden verfügbarer Entwicklungszeit pro Woche umgesetzt.

Technische Lösungen und Entwicklungsaufgaben sollten diesen zeitlichen Rahmen berücksichtigen und möglichst schrittweise umsetzbar sein.

## 2. Zielplattformen

DinoManager soll auf folgenden Plattformen veröffentlicht werden:

- Linux
- Windows
- Android

Android ist eine vollwertige Zielplattform und wird von Beginn an bei technischen Entscheidungen berücksichtigt.

Eine möglichst breite Gerätekompatibilität ist ausdrücklich erwünscht.

### 2.1 Android-Mindestanforderungen

Als Mindestversion für Android ist Android 7.0 festgelegt.

Diese Vorgabe basiert auf der Verwendung des Godot-Compatibility-Renderers. Das jeweilige Gerät muss außerdem OpenGL ES 3.0 unterstützen.

Die Android-Version allein garantiert keine vollständige Kompatibilität. Die tatsächliche Unterstützung muss durch Exporte und Tests auf realen Geräten überprüft werden.

Die konkreten Hardwareanforderungen werden im Verlauf der Entwicklung anhand der verfügbaren Testgeräte und weiterer Kompatibilitätstests überprüft.

## 3. Android-Testgeräte

Für die Entwicklung und Kompatibilitätstests stehen folgende Geräte zur Verfügung:

| Gerät | Einsatzzweck |
|---|---|
| Samsung Galaxy S24 | Tests auf moderner Android-Hardware |
| Samsung Galaxy S10 | Tests auf älterer Android-Hardware |

Das Galaxy S10 dient als wichtiger Referenzpunkt für die Kompatibilität mit älteren Geräten.

Die genaue Hardwarevariante des Galaxy S10 sowie die installierten Android-Versionen der Testgeräte müssen noch dokumentiert werden.

Die Testgeräte dienen zur Überprüfung der Kompatibilität. Erfolgreiche Tests auf diesen Geräten sind keine Garantie für die Kompatibilität mit allen Android-Geräten.

## 4. Grafik und Darstellung

Für die grafische Umsetzung gelten folgende Anforderungen:

- 2D-Pixel-Art
- Möglichst scharfe und unverzerrte Darstellung der Pixelgrafiken
- Unterstützung unterschiedlicher Bildschirmauflösungen und Seitenverhältnisse
- Responsive Benutzeroberflächen für Desktop und Android
- Berücksichtigung von Touchbedienung auf Mobilgeräten

### 4.1 Skalierung der Spielgrafik

Für die Darstellung der Spielwelt ist folgende Skalierungsstrategie festgelegt:

- Godot-Stretch-Modus `viewport`
- Ganzzahlige Skalierung (`integer`)
- Nearest-Filterung für Pixelgrafiken
- Aspect-Einstellung `expand`

Die ganzzahlige Skalierung und Nearest-Filterung sollen eine möglichst scharfe Darstellung der Pixelgrafiken sicherstellen.

Die Aspect-Einstellung `expand` soll unterschiedliche Bildschirmformate berücksichtigen, ohne die Spielwelt zu verzerren.

Eine feste interne Auflösung ist noch nicht festgelegt. Sie wird anhand erster Prototypen und Tests bestimmt.

### 4.2 Benutzeroberfläche

Die Benutzeroberfläche muss sich an unterschiedliche Bildschirmgrößen und Seitenverhältnisse anpassen.

Hierfür sollen Godot-Control-Nodes, Container und Anker für ein responsives Layout verwendet werden.

Texte müssen lesbar und Bedienelemente ausreichend groß und gut bedienbar bleiben. Auf Android ist insbesondere die Touchbedienung zu berücksichtigen.

Die Skalierungsstrategie für Spielgrafik und Benutzeroberfläche muss so gestaltet werden, dass beide Bereiche ihren jeweiligen Darstellungsanforderungen gerecht werden.

Falls die Skalierung der Spielwelt die Darstellung der Benutzeroberfläche unnötig einschränkt, soll die UI technisch getrennt von der niedrig aufgelösten Spielwelt dargestellt werden.

Die konkrete Umsetzung und die Notwendigkeit einer solchen Trennung werden anhand erster Prototypen überprüft.

## 5. Technische Grundsätze

Bei technischen Entscheidungen gelten folgende Prioritäten:

1. Breite Kompatibilität mit den vorgesehenen Zielplattformen.
2. Stabilität und Wartbarkeit.
3. Möglichst geringe technische Komplexität.
4. Berücksichtigung älterer Android-Geräte.
5. Vermeidung unnötiger Hardwareanforderungen.
6. Schrittweise Erweiterbarkeit.

Technische Entscheidungen sollen sich an den tatsächlichen Anforderungen des Spiels orientieren und keine unnötigen Abhängigkeiten von leistungsfähiger Hardware oder speziellen Grafikfunktionen schaffen.
