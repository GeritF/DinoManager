# Technische Rahmenbedingungen - DinoManager

## 1. Entwicklungsumgebung

### 1.1 Betriebssystem und Entwicklungswerkzeuge

- Betriebssystem: Linux Mint 22.3
- Kernel: Linux 7.0.0-56-generic
- Architektur: x86_64
- IDE: JetBrains Rider
- Game Engine: Godot 4.8
- Programmiersprache: GDScript

### 1.2 Hardware des Entwicklungsrechners

- Prozessor: Intel Core i7-6700T @ 2.80 GHz
- Prozessorkerne: 4 Kerne / 8 Threads
- Grafikkarte: NVIDIA GeForce GTX 1070
- Grafiktreiber: 580.196.11
- Arbeitsspeicher: 32 GB
- OpenGL-Version: 4.6
- Vulkan-Instanzversion: 1.3.275
- Vulkan-API-Version der NVIDIA-GPU: 1.4.312
- Der separat verfuegbare Grafikspeicher wurde noch nicht ermittelt.

### 1.3 Entwicklungsumfang

Das Projekt wird von einer Person entwickelt.

- Verfuegbare Entwicklungszeit: ungefaehr 5 bis 10 Stunden pro Woche.

### 1.4 Godot-Installation

- Godot-Version: 4.8.stable.official.6b1d9928d
- Installationspfad: `~/Apps/Godot_v4.8-stable_linux.x86_64`
- Godot ist nicht in der PATH-Umgebungsvariable eingetragen.
- Die Export-Templates fuer Godot 4.8 sind installiert.

### 1.5 Java und Android-SDK

- OpenJDK-Version: 21.0.13.1
- Godot empfiehlt fuer Android-Exporte JDK 17. Die verwendete Version 21 wird ebenfalls unterstuetzt.
- Android-SDK-Pfad: `/home/gerit/Android/Sdk`
- `ANDROID_HOME` verweist auf diesen SDK-Pfad.

Installierte Android-Komponenten:

- Android Build Tools: 36.0.0 und 36.1.0
- Android Command-line Tools: 19.0 und 24.0
- Android Platform Tools: 36.0.0
- Android Platform: 36, Revision 2
- Android NDK: 29.0.14206865
- CMake: 3.22.1

Es sind zwei ADB-Installationen vorhanden:

- System-ADB: Version 34.0.4-debian unter `/usr/bin/adb`
- SDK-ADB: `~/Android/Sdk/platform-tools/adb`, Version 36.0.0

Der System-ADB ist in der PATH-Umgebungsvariable eingetragen. Beide Installationen bleiben vorerst erhalten.

In Godot sind folgende Pfade fuer den Android-Export hinterlegt:

- Java SDK Path: verwendete OpenJDK-Installation
- Android SDK Path: `/home/gerit/Android/Sdk`

### 1.6 Android-Signierung

- Verwendet wird der Android-Debug-Keystore.
- Keystore-Pfad: der in der Godot-Exportkonfiguration hinterlegte Debug-Keystore.
- Schluesselname: `androiddebugkey`
- Das Zertifikat ist bis 2056 gueltig.
- Passwoerter werden nicht in der Projektdokumentation gespeichert.

### 1.7 Android-Exportprofil

Aktuelle Einstellungen des Android-Exportprofils:

- App-Name: DinoManager
- Paketname: `de.dinomanager.app`
- Versionsname: 0.1.0
- Versionscode: 1
- Exportformat: APK
- Gradle-Build: deaktiviert
- Komprimierung nativer Bibliotheken: deaktiviert
- Minifizierung: deaktiviert
- Minimum SDK: 24 (Android 7.0)
- Target SDK: Standardwert 36
- Architektur: arm64-v8a
- Signierung: Debug-Keystore
- Export With Debug: aktiviert
- Ausrichtung: Landscape
- Immersive Mode: aktiviert
- Edge-to-Edge: deaktiviert
- Zusaetzliche Berechtigungen: keine
- Eigenes App-Symbol: noch nicht eingerichtet

Die APK-Dateien werden im Projektverzeichnis `builds/` abgelegt. Das Verzeichnis muss noch in die `.gitignore` aufgenommen werden.

Aktueller APK-Pfad:

`/home/gerit/DEV/4_DinoManager/dino-manager/builds/DinoManager-debug.apk`

## 2. Zielplattformen

DinoManager soll auf folgenden Plattformen laufen:

- Linux
- Windows
- Android

Android wird von Beginn an als vollwertige Zielplattform beruecksichtigt. Eine breite Kompatibilitaet mit Android-Geraeten ist ein Entwicklungsziel.

### 2.1 Android-Mindestanforderungen

Die durch die verwendete Gameengine bereits erzwungene Mindestanforderung an die Android-Version ist **Android 7.0**.

Diese Angabe beschreibt die technische Untergrenze der Engine beziehungsweise der Exportkonfiguration. Sie ist **nicht durch einen praktischen Test auf Android 7.0 nachgewiesen** und darf nicht als Garantie verstanden werden, dass das Spiel auf jedem Geraet mit Android 7.0 laeuft.

Fuer Android wird ausserdem Unterstuetzung fuer **OpenGL ES 3.0** vorausgesetzt. Ein Geraet muss daher sowohl eine geeignete Android-Version als auch die erforderliche Grafik-API unterstuetzen.

Die tatsaechliche Kompatibilitaet wird im Rahmen der festgelegten Tests auf den vorhandenen Testgeraeten beurteilt.

Ein Testgeraet mit Android 7.0 ist nicht vorgesehen. Die Mindestversion wird daher als durch die Engine vorgegebene technische Anforderung dokumentiert, nicht als praktisch getestete Mindestversion.

## 3. Testgeraete und Testumfang

### 3.1 Festgelegte Android-Testgeraete

Fuer die Android-Tests werden ausschliesslich die folgenden vorhandenen Geraete eingeplant:

| Angabe | Samsung Galaxy S10 | Samsung Galaxy S24 |
|---|---|---|
| Produktname | Galaxy S10 | Galaxy S24 |
| Modellnummer | SM-G973F/DS | SM-S921B/DS |
| Android-Version | 12 | 17 |
| Einordnung | Aelteres Referenzgeraet | Neueres Referenzgeraet |

Das Galaxy S10 dient als Referenz fuer aeltere Android-Hardware. Das Galaxy S24 dient als Referenz fuer ein neueres Geraet.

### 3.2 Entwicklungs- und Testplattformen

Die vorgesehenen Testplattformen sind:

- Linux auf dem Entwicklungsrechner
- Samsung Galaxy S10
- Samsung Galaxy S24

Weitere Geraete oder Android-Versionen sind derzeit nicht Teil des geplanten Testumfangs. Falls sich im Verlauf der Entwicklung konkrete Kompatibilitaetsprobleme oder zusaetzliche Anforderungen ergeben, kann der Testumfang spaeter erweitert werden.

Es ist nicht vorgesehen, vorsorglich eine umfangreiche Testmatrix mit zahlreichen Geraeten und Android-Versionen aufzubauen.

### 3.3 Dokumentation von Testergebnissen

In der Projektdokumentation werden durchgefuehrte und erfolgreiche Tests festgehalten. Dabei wird beschrieben, was konkret getestet wurde und welches Ergebnis erzielt wurde.

Eine vollstaendige Auflistung aller nicht getesteten Faelle wird bewusst nicht gefuehrt. Eine solche Liste waere grundsaetzlich beliebig erweiterbar und wuerde keinen angemessenen Informationsgewinn bieten.

Aus einem dokumentierten erfolgreichen Test darf nur auf das geschlossen werden, was tatsaechlich getestet wurde. Beispielsweise belegen erfolgreiche Tests auf dem Galaxy S10 und S24 die Funktion auf diesen beiden Geraeten, nicht automatisch die Kompatibilitaet mit allen Android-Geraeten.

Die Tests erfolgen im normalen Entwicklungsablauf anhand der jeweils entwickelten Funktionen. Es ist nicht vorgesehen, nach jeder noch so kleinen Aenderung eine umfangreiche, vollstaendige Testreihe zu wiederholen. Zum Abschluss der Entwicklung koennen die wesentlichen Funktionen nochmals zusammenhaengend und ausfuehrlicher getestet werden.

### 3.4 Bisherige erfolgreiche Android-Tests

Folgende Tests wurden bereits erfolgreich durchgefuehrt:

| Test | Galaxy S10 | Galaxy S24 |
|---|---|---|
| APK erstellt | erfolgreich | erfolgreich |
| APK installiert | erfolgreich | erfolgreich |
| App gestartet | erfolgreich | erfolgreich |
| Einfache Testszenenanzeige | erfolgreich | erfolgreich |
| Vollbilddarstellung ohne schwarze Balken | erfolgreich | erfolgreich |
| Lesbarkeit der Begruessungsanzeige | erfolgreich | erfolgreich |

Bei den bisherigen Tests wurde eine einfache Testszenenanzeige mit gruenem Hintergrund und Begruessungstext verwendet.

Beim ersten Start auf dem Galaxy S10 trat zunaechst ein Fehler auf, weil keine Hauptszene festgelegt war. Nach dem Eintragen von `res://scenes/main/main.tscn` als Hauptszene konnte die App erfolgreich gestartet werden. Inzwischen ist `res://scenes/park/park_overview.tscn` die Hauptszene.

Stand 01.01.2027 wurden zusaetzlich folgende Tests erfolgreich durchgefuehrt (Linux: Start aus Godot):

| Test | Linux | Galaxy S10 |
|---|---|---|
| HUD und Begruessungsmeldung | erfolgreich | erfolgreich |
| Gebaeudeansicht oeffnen | erfolgreich | erfolgreich |
| Taetigkeitsauswahl in der Pflegestation | erfolgreich | erfolgreich |

Die Android-Exportumgebung gilt als eingerichtet. APK-Erstellung, Installation und Start wurden auf beiden genannten Geraeten erfolgreich durchgefuehrt.

## 4. Grafik- und Darstellungsanforderungen

### 4.1 Grundsaetzliche Anforderungen

DinoManager verwendet eine Pixel-Art-Darstellung.

Daraus ergeben sich folgende Anforderungen:

- Pixelgrafiken sollen moeglichst scharf und unverzerrt dargestellt werden.
- Die Darstellung soll auf unterschiedlichen Bildschirmaufloesungen funktionieren.
- Unterschiedliche Seitenverhaeltnisse muessen beruecksichtigt werden.
- Die Benutzeroberflaeche muss sich an die verfuegbare Bildschirmflaeche anpassen.
- Die Darstellung muss sowohl auf Desktop-Systemen als auch auf Android-Geraeten funktionieren.
- Die Bedienung auf Android muss fuer Touch-Eingaben geeignet sein.
- Die Vollbilddarstellung soll den verfuegbaren Bildschirm ausfuellen und keine ungewollten schwarzen Balken erzeugen.

### 4.2 Aufloesung und Skalierung

Die Entwicklung und die ersten Tests erfolgen mit einer Basisaufloesung von **1280 x 720**.

Diese Aufloesung dient als Ausgangspunkt fuer die Gestaltung und Entwicklung. Sie ist keine feste interne Aufloesung und keine Mindestanforderung fuer das fertige Spiel.

Das fertige Spiel muss auf unterschiedlichen Bildschirmaufloesungen, Fenstergroessen und Seitenverhaeltnissen funktionieren. Die Darstellung und insbesondere die Benutzeroberflaeche muessen sich flexibel an die jeweils verfuegbare Bildschirmflaeche anpassen.

Die konkrete Darstellung kann je nach Seitenverhaeltnis unterschiedlich viel von der Spielwelt zeigen. Die Benutzeroberflaeche muss dabei weiterhin sinnvoll angeordnet und bedienbar bleiben.

Die konkreten Bildschirm- und Layoutregeln werden im Verlauf der Entwicklung anhand der tatsaechlichen Spielszenen und Zielgeraete festgelegt und auf unterschiedlichen Aufloesungen getestet.

### 4.3 Benutzeroberflaeche

Die Benutzeroberflaeche muss sich flexibel an unterschiedliche Bildschirmgroessen und Seitenverhaeltnisse anpassen.

Dabei sind insbesondere folgende Punkte zu beachten:

- Verwendung geeigneter Container, Anker und Layoutmechanismen in Godot.
- Bedienelemente muessen auf unterschiedlichen Bildschirmgroessen sinnvoll positioniert bleiben.
- Texte und Symbole muessen lesbar bleiben.
- Touch-Bedienelemente muessen auf Android ausreichend gross und gut erreichbar sein.
- Die Benutzeroberflaeche darf durch abweichende Aufloesungen oder Seitenverhaeltnisse nicht unbrauchbar werden.

## 5. Technische Grundsaetze

Bei der Entwicklung gelten folgende uebergeordnete Grundsaetze:

### 5.1 Plattformkompatibilitaet

- Die vorgesehenen Zielplattformen sollen von Beginn an beruecksichtigt werden.
- Android-Kompatibilitaet ist ein wichtiges Entwicklungsziel.
- Unnoetig hohe Hardwareanforderungen sollen vermieden werden.
- Aeltere Android-Geraete sollen im Rahmen der technischen Voraussetzungen beruecksichtigt werden.

### 5.2 Stabilitaet und Wartbarkeit

- Die Anwendung soll stabil und nachvollziehbar aufgebaut sein.
- Technische Entscheidungen sollen langfristig wartbar bleiben.
- Komplexitaet soll nur dort entstehen, wo sie fuer die gewuenschte Funktion erforderlich ist.

### 5.3 Schrittweise Erweiterbarkeit

- Das Projekt soll so aufgebaut sein, dass weitere Funktionen spaeter ergaenzt werden koennen.
- Technische Grundlagen sollen Erweiterungen nicht unnoetig erschweren.
- Die Entwicklung erfolgt schrittweise und die wesentlichen Funktionen werden im jeweiligen Entwicklungsstand getestet.
