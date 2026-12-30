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
| Vulkan | Version 1.4 laut Systemabfrage |

Die Hardware ist für die Entwicklung eines 2D-Spiels mit Godot 4 ausreichend.

Der Entwicklungs-PC unterstützt sowohl OpenGL als auch Vulkan. Die Auswahl des Renderers richtet sich daher primär nach den Anforderungen der Zielplattformen und nicht nach einer Einschränkung des Entwicklungsrechners.

Hinweis: Die tatsächlich verfügbare Grafikspeicherkapazität wurde noch nicht separat ermittelt.

## 2. Zielplattformen

DinoManager soll auf folgenden Plattformen veröffentlicht werden:

- Linux
- Windows
- Android

Android ist eine vollwertige Zielplattform und wird von Beginn an bei technischen Entscheidungen berücksichtigt.

Eine möglichst breite Gerätekompatibilität ist ausdrücklich erwünscht.

## 3. Android-Testgeräte

Für die Entwicklung und Kompatibilitätstests stehen folgende Geräte zur Verfügung:

| Gerät | Einsatzzweck |
|---|---|
| Samsung Galaxy S24 | Tests auf moderner Android-Hardware |
| Samsung Galaxy S10 | Tests auf älterer Android-Hardware |

Das Galaxy S10 dient als wichtiger Referenzpunkt für die Kompatibilität mit älteren Geräten.

Die tatsächlichen Mindestanforderungen an Android-Version und Hardware sind im Verlauf der Entwicklung festzulegen und durch Tests zu überprüfen.

## 4. Grafik und Darstellung

- 2D-Pixel-Art
- Möglichst scharfe und unverzerrte Darstellung der Pixelgrafiken
- Unterstützung unterschiedlicher Bildschirmauflösungen und Seitenverhältnisse
- Responsive Benutzeroberflächen für Desktop und Android
- Berücksichtigung von Touchbedienung auf Mobilgeräten

Die Skalierungsstrategie für Spielgrafik und Benutzeroberfläche muss so gestaltet werden, dass beide Bereiche ihren jeweiligen Darstellungsanforderungen gerecht werden.

## 5. Technische Grundsätze

Bei technischen Entscheidungen gelten folgende Prioritäten:

1. Breite Kompatibilität mit den vorgesehenen Zielplattformen.
2. Stabilität und Wartbarkeit.
3. Möglichst geringe technische Komplexität.
4. Berücksichtigung älterer Android-Geräte.
5. Vermeidung unnötiger Hardwareanforderungen.
6. Schrittweise Erweiterbarkeit.

Technische Entscheidungen sollen sich an den tatsächlichen Anforderungen des Spiels orientieren und keine unnötigen Abhängigkeiten von leistungsfähiger Hardware oder speziellen Grafikfunktionen schaffen.
