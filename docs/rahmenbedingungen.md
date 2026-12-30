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

### 1.3 Installierte Android-Entwicklungswerkzeuge

Die folgenden Werkzeuge sind auf dem Entwicklungs-PC installiert. Der dokumentierte Stand ist vom 30.12.2026.

**Godot**

| Bereich | Installierter Stand |
|---|---|
| Version | Godot 4.8.stable.official.6b1d9928d |
| Installationspfad | `~/Apps/Godot_v4.8-stable_linux.x86_64` |
| Ausführbarkeit | Binärdatei ist ausführbar |
| PATH | `godot` und `godot4` sind nicht im PATH verfügbar |

Godot wird derzeit direkt über die ausführbare Binärdatei gestartet.

**Java Development Kit**

| Bereich | Installierter Stand |
|---|---|
| Java | OpenJDK 21.0.13.1 |
| Java-Compiler | javac 21.0.13.1 |
| Java-Pfad | `/usr/bin/java` |
| Compiler-Pfad | `/usr/bin/javac` |
| JAVA_HOME | `/usr/lib/jvm/java-21-openjdk-amd64` |

Godot 4.8 empfiehlt JDK 17. Höhere Versionen werden ebenfalls unterstützt. Die installierte Version OpenJDK 21 ist mit der verwendeten Godot-Version kompatibel. Ein Wechsel ist derzeit nicht erforderlich.

**Android SDK**

Das Android SDK befindet sich unter:

`/home/gerit/Android/Sdk`

Folgende Komponenten sind installiert:

| Komponente | Installierte Version |
|---|---|
| Android SDK Build Tools | 36.0.0 |
| Android SDK Build Tools | 36.1.0 |
| Android SDK Command-line Tools | 19.0 |
| Android SDK Command-line Tools | latest (24.0.0) |
| Android SDK Platform Tools | 36.0.0 |
| Android SDK Platform | Android 36, Revision 2 |
| Android NDK | 29.0.14206865 |
| CMake | 3.22.1 |

Die Umgebungsvariable `ANDROID_HOME` verweist auf:

`/home/gerit/Android/Sdk`

Die installierten Komponenten entsprechen den von Godot 4.8 empfohlenen Versionen. Für die Platform Tools ist eine neuere Version verfügbar, ein Update ist derzeit jedoch nicht erforderlich.

**Android Debug Bridge (ADB)**

Auf dem Entwicklungs-PC sind zwei ADB-Installationen vorhanden:

| Bereich | System-ADB | SDK-ADB |
|---|---|---|
| Version | 34.0.4-debian | 36.0.0 |
| Pfad | `/usr/bin/adb` | `~/Android/Sdk/platform-tools/adb` |
| Installationsquelle | Linux-Systempaket | Android SDK |

Die System-ADB ist über den PATH erreichbar und wird bei der Eingabe von `adb` standardmäßig verwendet.

Die SDK-eigene ADB ist zusätzlich vorhanden, wird derzeit aber nicht standardmäßig über den PATH aufgerufen.

Die beiden Installationen bleiben vorerst unverändert bestehen. Eine Vereinheitlichung ist derzeit nicht vorgesehen.

**Godot-Verbindung mit Java und Android SDK**

Die Pfade wurden in Godot unter `Editor → Editor-Einstellungen → Exportieren → Android` überprüft.

| Einstellung | Eingetragener Pfad |
|---|---|
| Java SDK Path | `/usr/lib/jvm/java-21-openjdk-amd64` |
| Android SDK Path | `/home/gerit/Android/Sdk` |

Beide Pfade sind korrekt und stimmen mit den installierten Werkzeugen überein.

**Debug-Keystore**

Ein Android-Debug-Keystore ist vorhanden und wurde erfolgreich mit `keytool` überprüft.

Pfad:

`/home/gerit/.local/share/Xamarin/Mono for Android/debug.keystore`

Der Keystore enthält den erwarteten Eintrag `androiddebugkey`. Das Zertifikat ist bis 2056 gültig.

Passwörter werden nicht in diesem Dokument gespeichert.

**Godot-Exportvorlagen**

Die Godot-Exportvorlagen befinden sich unter:

`~/.local/share/godot/export_templates/4.8.stable/`

Folgende Vorlagen sind vorhanden:

- `android_release.apk`
- `android_debug.apk`
- `android_source.zip`
- Linux- und Windows-Exportvorlagen
- `icudt_godot.dat`

Die Exportvorlagen sind für die installierte Godot-Version 4.8.stable vorhanden und passend eingerichtet.

Die Erstellung einer Android-APK wurde damit erfolgreich durchgeführt.

### 1.4 Aktueller Stand des Android-Exports

Das Android-Exportprofil wurde in Godot angelegt und konfiguriert.

Folgende App-Einstellungen sind festgelegt:

| Einstellung | Wert |
|---|---|
| App-Name | DinoManager |
| Paketname / eindeutiger Name | `de.dinomanager.app` |
| Versionsname | `0.1.0` |
| Versionscode | `1` |

**Exportkonfiguration**

| Einstellung | Wert |
|---|---|
| Exportformat | APK |
| Gradle Build | Deaktiviert |
| Native Bibliotheken komprimieren | Deaktiviert |
| Minifizierung | Deaktiviert |
| Minimum SDK | 24 (Android 7.0) |
| Target SDK | Default 36 |
| Architektur | Nur `arm64-v8a` |
| Signierung | Android-Debug-Keystore |
| Export With Debug | Aktiviert |
| Ausrichtung | Landscape |
| Immersive Mode | Aktiviert |
| Edge to Edge | Deaktiviert |
| Berechtigungen | Keine zusätzlichen Berechtigungen |
| Eigenes App-Icon | Noch nicht eingerichtet |

Die Debug-APK wird im Projektordner unter `builds/` abgelegt. Der Ordner soll in die Dokumentation aufgenommen und in die `.gitignore` eingetragen werden (siehe ToDo).

Pfad der aktuell erstellten APK:

`/home/gerit/DEV/4_DinoManager/dino-manager/builds/DinoManager-debug.apk`

**Teststand**

| Test | Ergebnis |
|---|---|
| APK-Erstellung | Erfolgreich |
| Installation auf Samsung Galaxy S10 | Erfolgreich |
| Start der App auf Samsung Galaxy S10 | Erfolgreich (Testszene mit grünem Hintergrund und Begrüßung) |
| Installation auf Samsung Galaxy S24 | Erfolgreich |
| Start der App auf Samsung Galaxy S24 | Erfolgreich (Testszene mit grünem Hintergrund und Begrüßung) |

Auf beiden Geräten wurden ohne schwarze Ränder im Vollbild dargestellt. Die Schriftgröße der Begrüßung wurde auf dem S10 als gut lesbar bewertet.

**Historie: Fehlerursache beim ersten Start auf dem Galaxy S10**

Die Android-Systemprotokolle wurden zunächst mit `adb logcat` untersucht.

Dabei wurde folgende Fehlermeldung festgestellt:

`Error: Can't run project: no main scene defined in the project.`

Die Ursache war eindeutig: Im Godot-Projekt war noch keine Hauptszene festgelegt. Das war kein Android-Kompatibilitätsproblem. Die Hauptszene `res://scenes/main/main.tscn` ist inzwischen festgelegt, der Start auf beiden Testgeräten war erfolgreich.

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
- Vollbilddarstellung ohne schwarze Ränder

### 4.1 Skalierung der Spielgrafik

Für die Darstellung der Spielwelt ist folgende Skalierungsstrategie festgelegt (siehe TD-002):

- Godot-Stretch-Modus `canvas_items`
- Aspect-Einstellung `expand`
- Nearest-Filterung für Pixelgrafiken als Standard-Texturfilter
- Basisauflösung 1280 x 720

Das Spiel läuft im Vollbild. Die Spielfläche füllt das Display vollständig aus. Je nach Seitenverhältnis sieht der Spieler einen größeren oder kleineren Ausschnitt und muss gegebenenfalls wischen, um weitere Bereiche zu erreichen.

Die ganzzahlige Skalierung (`integer`) mit dem Stretch-Modus `viewport` wurde verworfen, weil sie bei nicht passenden Fenstergrößen schwarze Ränder erzeugt.

Nearest-Filterung sorgt weiterhin für eine unverschwommene Darstellung der Pixelgrafiken. Pixelgrößen können dadurch bei nicht ganzzahliger Skalierung minimal ungleichmäßig wirken. Dies wird bei der Pixel-Art-Darstellung gesondert geprüft.

Die Basisauflösung gilt für die Testszene. Ob sie für das Spiel übernommen wird, entscheidet sich anhand erster Prototypen.

### 4.2 Benutzeroberfläche

Die Benutzeroberfläche muss sich an unterschiedliche Bildschirmgrößen und Seitenverhältnisse anpassen.

Hierfür sollen Godot-Control-Nodes, Container und Anker für ein responsives Layout verwendet werden.

Texte müssen lesbar und Bedienelemente ausreichend groß und gut bedienbar bleiben. Auf Android ist insbesondere die Touchbedienung zu berücksichtigen.

Die Skalierungsstrategie für Spielgrafik und Benutzeroberfläche muss so gestaltet werden, dass beide Bereiche ihren jeweiligen Darstellungsanforderungen gerecht werden.

Schriftgrößen werden in den jeweiligen Szenen festgelegt und auf den Testgeräten geprüft. Die Begrüßung der Testszene verwendet die Schriftgröße 48.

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
