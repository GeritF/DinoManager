# Technische Entscheidungen - DinoManager

Dieses Dokument haelt wichtige technische Entscheidungen des Projekts fest.

Es dokumentiert die gewaehlte Loesung, die beruecksichtigten Alternativen, die Entscheidungsgruende und moegliche Auswirkungen auf die spaetere Entwicklung.

Neue Entscheidungen werden chronologisch ergaenzt.

---

## TD-001: Auswahl des Godot-Renderers

**Status:** Beschlossen

**Bereich:** Grafik / Rendering

**Engine:** Godot 4

### 1. Entscheidung

DinoManager verwendet den Compatibility-Renderer von Godot 4.

### 2. Anforderungen

Bei der Auswahl wurden folgende Projektanforderungen beruecksichtigt:

- 2D-Pixel-Art als grundlegende Grafikdarstellung.
- Linux, Windows und Android als Zielplattformen.
- Android als vollwertige Zielplattform von Beginn an.
- Moeglichst breite Hardwarekompatibilitaet.
- Unterstuetzung aelterer Android-Geraete.
- Responsive Benutzeroberflaechen fuer Desktop und Android.
- Scharfe und unverzerrte Darstellung der Pixelgrafiken.

### 3. Betrachtete Alternativen

**Forward+**

Leistungsfaehigster Renderer mit umfangreichen modernen Rendering-Funktionen.

Aufgrund der Ausrichtung auf Desktop-Systeme, der hoeheren Hardwareanforderungen und der fehlenden Optimierung fuer mobile Geraete nicht geeignet fuer die Projektziele.

**Mobile**

Renderer fuer moderne Mobilgeraete und Desktop-Systeme.

Bietet mehr grafische Funktionen als Compatibility, benoetigt jedoch moderne Grafik-APIs und schraenkt dadurch die Kompatibilitaet mit aelteren Geraeten ein.

**Compatibility**

Renderer mit OpenGL-Unterstuetzung fuer Desktop-Systeme und OpenGL ES 3.0 fuer Android.

Unterstuetzt die benoetigten grundlegenden 2D-Funktionen und bietet die breiteste Hardwarekompatibilitaet der drei Renderer.

### 4. Begruendung

Compatibility erfuellt die gegenwaertigen grafischen Anforderungen von DinoManager vollstaendig.

Die geplante 2D-Pixelgrafik benoetigt keine fortgeschrittenen Rendering-Funktionen, die ausschliesslich mit Forward+ oder Mobile verfuegbar waeren.

Die Unterstuetzung aelterer Android-Geraete ist ein ausdrueckliches Projektziel. Compatibility ermoeglicht eine niedrigere Hardware- und Betriebssystem-Einstiegshuerde als die RenderingDevice-basierten Alternativen.

Die zusaetzlichen Funktionen von Forward+ und Mobile bieten fuer den geplanten Funktionsumfang keinen ausreichenden Mehrwert, um die hoeheren Anforderungen zu rechtfertigen.

### 5. Nachteile und Einschraenkungen

- Eingeschraenkte Unterstuetzung fortgeschrittener Rendering-Funktionen.
- Keine Compute-Shader-Unterstuetzung ueber den Compatibility-Renderer.
- Bestimmte moderne Shader- und Beleuchtungstechniken stehen nicht zur Verfuegung.
- Ein spaeterer Wechsel zu Mobile oder Forward+ kann Anpassungen an Shadern, Materialien und Szenen erfordern.

### 6. Auswirkungen auf die Entwicklung

- Grafische Funktionen sollen moeglichst rendererunabhaengig umgesetzt werden.
- Es sollen keine unnoetigen Abhaengigkeiten von RenderingDevice oder Vulkan entstehen.
- Die Darstellung und Performance muessen regelmaessig auf Android-Testgeraeten ueberprueft werden.
- Die Pixel-Art-Skalierung und das responsive UI werden unabhaengig von der Renderer-Entscheidung entwickelt.

### 7. Testgeraete

- Samsung Galaxy S10: Referenzgeraet fuer aeltere Android-Hardware.
- Samsung Galaxy S24: Referenzgeraet fuer moderne Android-Hardware.

Die tatsaechliche Kompatibilitaet muss durch regelmaessige Tests ueberprueft werden.

### 8. Voraussetzungen fuer eine Neubewertung

Die Renderer-Entscheidung kann erneut geprueft werden, falls:

- umfangreiche 3D-Funktionen eingefuehrt werden,
- fortgeschrittene Rendering-Techniken zwingend erforderlich werden,
- wesentliche neue Anforderungen entstehen, die Compatibility nicht erfuellen kann.

Eine Neubewertung bedeutet nicht automatisch einen Rendererwechsel.

### 9. Quellen

- Godot-Dokumentation: Overview of renderers
- Godot-Dokumentation: System requirements
- Godot-Dokumentation: List of features

Offizielle Dokumentation:

https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html

https://docs.godotengine.org/en/stable/about/system_requirements.html

---

## TD-002: Skalierungsstrategie fuer Pixelgrafik und Benutzeroberflaeche

**Status:** Beschlossen (ueberarbeitet; zuvor Stretch-Modus `viewport` mit ganzzahliger Skalierung)

**Bereich:** Grafik / Darstellung / Benutzeroberflaeche

**Engine:** Godot 4

### 1. Entscheidung

Fuer die Darstellung der Spielwelt wird folgende Skalierungsstrategie verwendet:

- Stretch-Modus `canvas_items`
- Aspect-Einstellung `expand`
- Nearest-Filterung als Standard-Texturfilter (`textures/canvas_textures/default_texture_filter=0`)
- Basisaufloesung 1280 x 720 (`window/size/viewport_width` und `window/size/viewport_height`)

Das Spiel laeuft immer im Vollbild. Das Fenster wird vollstaendig ausgefuellt, schwarze Raender treten nicht auf. Je nach Seitenverhaeltnis des Displays sieht der Spieler einen groesseren oder kleineren Ausschnitt der Spielflaeche und muss gegebenenfalls nach links, rechts, oben oder unten wischen, um weitere Bereiche zu erreichen.

Die Begruessung und der Hintergrund der Testszene fuellen die gesamte Flaeche aus. Die Benutzeroberflaeche wird responsiv mit Godot-Control-Nodes, Containern und Ankern aufgebaut.

### 2. Anforderungen

Bei der Auswahl wurden folgende Projektanforderungen beruecksichtigt:

- Scharfe Darstellung der 2D-Pixelgrafiken.
- Moeglichst gleichmaessige Pixelgroessen.
- Keine Verzerrung der Spielwelt.
- Vollbilddarstellung ohne schwarze Raender auf den Zielgeraeten.
- Unterstuetzung unterschiedlicher Bildschirmgroessen und Seitenverhaeltnisse.
- Responsive Benutzeroberflaechen auf Desktop und Android.
- Gute Lesbarkeit von Texten.
- Ausreichend grosse und gut bedienbare Elemente, insbesondere bei Touchbedienung.

### 3. Betrachtete Moeglichkeiten

**Stretch-Modus `viewport` mit ganzzahliger Skalierung (`integer`)**

Die Spielwelt wird in einer festgelegten internen Aufloesung gerendert und ganzzahlig auf die Bildschirmflaeche skaliert.

Dadurch bleiben die Pixelgroessen gleichmaessiger. Bei Fenstergroessen, die kein Vielfaches der Basisaufloesung sind, entstehen jedoch schwarze Raender. Diese Moeglichkeit wurde deshalb verworfen.

**Stretch-Modus `canvas_items`**

Die Spielflaeche wird auf die verfuegbare Bildschirmflaeche gestreckt. In Kombination mit Aspect `expand` fuellt sie das gesamte Fenster aus und zeigt bei abweichendem Seitenverhaeltnis mehr oder weniger Spielflaeche.

Diese Moeglichkeit wurde gewaehlt.

**Nearest-Filterung**

Die Texturen werden ohne glaettende Interpolation dargestellt.

Dadurch bleiben die einzelnen Pixel und ihre Kanten moeglichst klar erkennbar.

**Aspect-Einstellung `expand`**

Bei unterschiedlichen Seitenverhaeltnissen kann mehr Spielflaeche sichtbar werden, statt die Spielwelt zu verzerren.

### 4. Begruendung

Das Spiel soll ohne schwarze Raender im Vollbild laufen. Die Spielflaeche darf je nach Seitenverhaeltnis einen groesseren oder kleineren Ausschnitt zeigen. Dafuer eignet sich die Kombination aus `canvas_items` und `expand`.

Die Nearest-Filterung sorgt weiterhin fuer eine unverschwommene Darstellung der Pixelgrafiken.

Die Entscheidung wurde auf dem Samsung Galaxy S10 und dem Samsung Galaxy S24 mit einer Testszene ueberprueft. Der Hintergrund fuellte das Display aus, es traten keine schwarzen Raender auf.

### 5. Noch offene Details

- Bei nicht ganzzahliger Skalierung koennen Pixel minimal ungleichmaessig wirken. Dies muss bei der Pixel-Art-Darstellung spaeter gesondert geprueft und gegebenenfalls geloest werden.
- Die Basisaufloesung 1280 x 720 gilt fuer die Testszene. Ob sie fuer das Spiel uebernommen wird, entscheidet sich anhand der ersten Spielprototypen.
- Die konkrete Anordnung und Anpassung der UI fuer unterschiedliche Bildschirmformate muss anhand von Prototypen entwickelt werden.
- Es muss praktisch ueberprueft werden, ob eine getrennte Darstellung von Spielwelt und UI erforderlich ist.

### 6. Auswirkungen auf die Entwicklung

- Die Godot-Skalierungskonfiguration ist in `project.godot` umgesetzt.
- Pixelgrafiken werden mit Nearest-Filterung dargestellt.
- Schriftgroessen werden in den jeweiligen Szenen festgelegt und auf den Testgeraeten geprueft. Die Begruessung der Testszene verwendet eine Schriftgroesse von 48.
- Die UI muss mit responsiven Layouts aufgebaut werden.
- Die Darstellung muss auf unterschiedlichen Desktop- und Android-Bildschirmgroessen getestet werden.

---

## TD-003: Android-Mindestversion

**Status:** Beschlossen

**Bereich:** Zielplattformen / Kompatibilitaet

**Engine:** Godot 4

### 1. Entscheidung

Die festgelegte Mindestversion fuer Android ist Android 7.0.

### 2. Begruendung

DinoManager verwendet den Compatibility-Renderer von Godot 4.

Fuer den Android-Einsatz dieses Renderers wird OpenGL ES 3.0 vorausgesetzt. Die vorgesehene Android-Mindestversion ist Android 7.0.

Damit soll eine moeglichst breite Kompatibilitaet mit Android-Geraeten erreicht werden.

### 3. Voraussetzungen und Einschraenkungen

- Das Geraet muss Android 7.0 oder neuer verwenden.
- Das Geraet muss OpenGL ES 3.0 unterstuetzen.
- Die Android-Version allein garantiert keine vollstaendige Kompatibilitaet.
- Die tatsaechliche Unterstuetzung muss durch Exporte und Tests auf realen Geraeten ueberprueft werden.

### 4. Testgeraete

- Samsung Galaxy S10: Referenzgeraet fuer aeltere Android-Hardware.
- Samsung Galaxy S24: Referenzgeraet fuer moderne Android-Hardware.

Die installierten Android-Versionen und die genaue Hardwarevariante des Galaxy S10 muessen noch dokumentiert werden.

### 5. Auswirkungen auf die Entwicklung

- Android 7.0 wird als Mindestversion fuer die Android-Zielplattform beruecksichtigt.
- Android-Exporte und die Ausfuehrung auf realen Geraeten muessen fruehzeitig getestet werden.
- Bei technischen Abhaengigkeiten ist auf die Unterstuetzung der festgelegten Mindestversion zu achten.

---

## TD-004: Export von Debuginformationen

**Status:** Fuer eine fruehe Entwicklungsphase vorgesehen

**Bereich:** Entwicklung / Fehleranalyse / Kompatibilitaet

**Engine:** Godot 4

### 1. Vorhaben

In einer fruehen Entwicklungsphase soll eine einfache Funktion zum Exportieren von Debuginformationen implementiert werden.

Der Export soll die Fehlersuche und die Analyse von Problemen auf unterschiedlichen Zielgeraeten erleichtern.

### 2. Vorgesehene Informationen

Der Export soll nach Moeglichkeit folgende Informationen enthalten:

- Spielversion und Godot-Version.
- Betriebssystem und Betriebssystemversion.
- Geraetemodell und Geraetearchitektur.
- Verwendeter Renderer.
- Grafiktreiber- und Grafik-API-Informationen, soweit verfuegbar.
- Bildschirmaufloesung und Pixeldichte, soweit verfuegbar.
- Relevante Laufzeitfehler und Warnungen.
- Zeitstempel des Exports.

### 3. Format und Datenschutz

Als Exportformat ist eine leicht lesbare Textdatei oder JSON-Datei vorgesehen.

Persoenliche Daten, Zugangsdaten und andere vertrauliche Informationen duerfen nicht exportiert werden.

Spielstaende sollen nicht automatisch Bestandteil des Debug-Exports sein.

### 4. Noch offene Details

- Konkretes Exportformat.
- Umfang und technische Erfassung der einzelnen Informationen.
- Speicherort und Bedienung der Exportfunktion.
- Umgang mit groesseren Logdateien.

Diese Details werden bei der Implementierung festgelegt.

### 5. Auswirkungen auf die Entwicklung

Die Funktion soll frueh genug verfuegbar sein, um waehrend der Entwicklung und bei Kompatibilitaetstests auf unterschiedlichen Geraeten aussagekraeftige Informationen sammeln zu koennen.

---

## TD-005: Beibehaltung der parallelen ADB-Installationen

**Status:** Beschlossen

**Bereich:** Entwicklungsumgebung / Android-Entwicklung

**System:** Linux Mint 22.3

### 1. Entscheidung

Die beiden auf dem Entwicklungs-PC vorhandenen ADB-Installationen bleiben unveraendert bestehen.

Die Debian-Systemversion bleibt ueber den PATH die standardmaessig aufgerufene ADB-Version.

Die Android-SDK-eigene ADB bleibt zusaetzlich installiert und kann bei Bedarf ueber ihren vollstaendigen Pfad aufgerufen werden.

### 2. Vorhandene Installationen

| Bereich | System-ADB | SDK-ADB |
|---|---|---|
| Version | 34.0.4-debian | 36.0.0 |
| Pfad | `/usr/bin/adb` | `/home/gerit/Android/Sdk/platform-tools/adb` |
| Installationsquelle | Linux-Systempaket | Android SDK |

### 3. Begruendung

Beide ADB-Installationen sind vorhanden und funktionsfaehig.

Die System-ADB wurde bereits fuer die Erkennung des Samsung Galaxy S10, die Installation der Debug-APK und die Auswertung der Android-Systemprotokolle verwendet.

Es besteht derzeit kein nachgewiesenes Problem, das eine Umstellung des PATH oder die Entfernung einer der Installationen erforderlich macht.

Eine Aenderung der bestehenden Konfiguration wuerde zusaetzliche Eingriffe in die Entwicklungsumgebung bedeuten, ohne dass aktuell ein ausreichender Nutzen erkennbar ist.

### 4. Auswirkungen auf die Entwicklung

- Der Aufruf `adb` verwendet weiterhin standardmaessig `/usr/bin/adb`.
- Die SDK-eigene ADB kann bei Bedarf direkt ueber `/home/gerit/Android/Sdk/platform-tools/adb` aufgerufen werden.
- Bei moeglichen ADB-Problemen muessen die verwendeten Versionen und Pfade beruecksichtigt werden.
- Eine spaetere Vereinheitlichung kann bei konkretem Bedarf erneut geprueft werden.

### 5. Voraussetzungen fuer eine Neubewertung

Eine Aenderung der ADB-Konfiguration wird nur dann in Betracht gezogen, wenn:

- Kompatibilitaetsprobleme zwischen den beiden Versionen auftreten,
- die Android-Entwicklungswerkzeuge eine bestimmte ADB-Version voraussetzen,
- oder die parallele Installation zu konkreten Problemen bei der Entwicklung fuehrt.
