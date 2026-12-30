# Godot 4 (GDScript) unter Linux mit JetBrains Rider einrichten

Diese Anleitung beschreibt die Installation von Godot 4 als ZIP-Version und die Anbindung an JetBrains Rider über Toolbox.

Die Anleitung basiert auf der Entwicklungsumgebung unter Linux Mint 22.3.

## Voraussetzungen

- Linux (aktuell Linux Mint 22.3)
- JetBrains Rider, installiert über JetBrains Toolbox
- Keine Flatpak-Version von Godot (siehe Hinweis unten)

## 1. Godot herunterladen

1. Auf [godotengine.org](https://godotengine.org/download) die **Standard-Version** (ohne ".NET") für Linux als ZIP herunterladen.
2. Die Datei entpacken, z. B. nach `/home/DEIN_NUTZER/Apps/`.
3. Die Datei ausführbar machen:

   ```bash
   chmod +x /home/DEIN_NUTZER/Apps/Godot_v4.*_linux.x86_64
   ```

Die ausführbare Godot-Datei liegt auf dem aktuellen Entwicklungs-PC unter:

```text
/home/gerit/Apps/Godot_v4.8-stable_linux.x86_64
```

Installierte Version:

```text
Godot 4.8.stable.official.6b1d9928d
```

Godot wird derzeit direkt über diese Binärdatei gestartet. Die Befehle `godot` und `godot4` sind nicht im PATH verfügbar.

## 2. Rider-Pfad ermitteln

Rider über Toolbox startet über ein Skript. Prüfe, ob es vorhanden ist:

```bash
ls -l /home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/
```

Der Dateiname lautet `rider` (klein geschrieben). Vollständiger Pfad:

```text
/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider
```

Teste den Start im Terminal:

```bash
/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider
```

Rider sollte sich öffnen.

## 3. Godot mit Rider verbinden

1. Godot starten.
2. Menü **Editor -> Editor-Einstellungen** öffnen.
3. Unten links den Haken **Erweiterte Einstellungen** setzen. Ohne ihn fehlt das Feld "Ausführungspfad".
4. Zu **Text-Editor -> Extern** navigieren.
5. Folgende Werte eintragen:

   | Feld | Wert |
   |---|---|
   | Haken "Externen Editor nutzen" | Aktiviert |
   | Ausführungspfad | `/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider` |
   | Ausführungsparameter (Flags) | `{project} --line {line} {file}` |

   Hinweis: Den vollständigen Pfad verwenden, nicht `~`. Godot löst die Tilde oft nicht auf.

6. Godot komplett schließen und neu starten.

## 4. Testen

1. Im Dateisystem-Dock (links unten) eine `.gd`-Datei anlegen: Rechtsklick auf `res://` -> **Neue Ressource...** -> **GDScript**.
2. Doppelklick auf die Datei.
3. Rider öffnet sich mit der Datei.

Beim ersten Öffnen eines Projekts fragt Rider, ob er dem Ordner vertrauen soll. Mit **Yes** bestätigen.

## Hinweis: Flatpak-Version vermeiden

Die Flatpak-Version von Godot (`org.godotengine.Godot`) läuft in einer Sandbox und kann Rider nicht starten. Falls sie installiert ist, entferne sie:

```bash
flatpak uninstall org.godotengine.Godot
```

Prüfe mit `flatpak ps`, ob noch eine Instanz läuft, und beende sie vorher.

## Fehlerbehebung

| Problem | Lösung |
|---|---|
| Godot öffnet den eigenen Editor | Haken "Externen Editor nutzen" prüfen, Pfad mit vollem Namen eintragen, Godot neu starten |
| Feld "Ausführungspfad" fehlt | Haken "Erweiterte Einstellungen" setzen |
| Rider startet nicht | Im Terminal den Starter-Befehl testen, Dateirechte mit `chmod +x` prüfen |
| Datei heißt `Rider` statt `rider` | Linux unterscheidet Groß- und Kleinschreibung, Pfad korrigieren |

## 5. Android-Exportumgebung

Die folgenden Angaben dokumentieren den eingerichteten und überprüften Stand der Android-Entwicklungsumgebung auf dem Entwicklungs-PC. Stand: 30.12.2026.

### 5.1 Java Development Kit (JDK)

Installiert ist OpenJDK 21.

| Einstellung | Wert |
|---|---|
| Java-Version | OpenJDK 21.0.13.1 |
| Compiler-Version | javac 21.0.13.1 |
| Java-Pfad | `/usr/bin/java` |
| Compiler-Pfad | `/usr/bin/javac` |
| JAVA_HOME | `/usr/lib/jvm/java-21-openjdk-amd64` |

Godot 4.8 empfiehlt JDK 17. Höhere Versionen werden ebenfalls unterstützt. Die installierte Version OpenJDK 21 ist mit der verwendeten Godot-Version kompatibel. Ein Wechsel ist derzeit nicht erforderlich.

### 5.2 Android SDK

Das Android SDK befindet sich unter:

```text
/home/gerit/Android/Sdk
```

Die Umgebungsvariable `ANDROID_HOME` verweist auf dieses Verzeichnis.

Folgende SDK-Komponenten sind installiert:

| Komponente | Version |
|---|---|
| Android SDK Build Tools | 36.0.0 |
| Android SDK Build Tools | 36.1.0 |
| Android SDK Command-line Tools | 19.0 |
| Android SDK Command-line Tools | latest (24.0.0) |
| Android SDK Platform Tools | 36.0.0 |
| Android SDK Platform | Android 36, Revision 2 |
| Android NDK | 29.0.14206865 |
| CMake | 3.22.1 |

Die Android SDK Command-line Tools befinden sich unter anderem in:

```text
/home/gerit/Android/Sdk/cmdline-tools/19.0/bin/
```

Dort ist auch `sdkmanager` vorhanden.

Beim Aufruf von `sdkmanager --list_installed` erscheint ein Hinweis, dass das bisherige SDK-Manager-Kommando zugunsten der Android CLI abgelöst wird. Der Aufruf funktioniert jedoch weiterhin und die installierten Pakete werden korrekt angezeigt.

Für die Platform Tools ist eine neuere Version verfügbar. Ein Update ist derzeit nicht erforderlich.

### 5.3 Android Debug Bridge (ADB)

Auf dem Entwicklungs-PC sind zwei ADB-Installationen vorhanden.

| Einstellung | System-ADB | SDK-ADB |
|---|---|---|
| ADB-Version | 34.0.4-debian | 36.0.0 |
| Android Debug Bridge | 1.0.41 | 1.0.41 |
| Pfad | `/usr/bin/adb` | `/home/gerit/Android/Sdk/platform-tools/adb` |
| Installationsquelle | Linux-Systempaket | Android SDK |

Die System-ADB ist über den PATH erreichbar und wird bei der Eingabe von `adb` standardmäßig verwendet.

Die SDK-eigene ADB ist zusätzlich vorhanden, wird derzeit aber nicht standardmäßig über den PATH aufgerufen.

Die beiden Installationen bleiben unverändert bestehen. Eine Vereinheitlichung ist derzeit nicht vorgesehen.

Ein Samsung Galaxy S10 wurde bereits über ADB erkannt.

### 5.4 Debug-Keystore

Ein Debug-Keystore ist bereits vorhanden und wurde überprüft.

Pfad:

```text
/home/gerit/.local/share/Xamarin/Mono for Android/debug.keystore
```

Der erwartete Eintrag `androiddebugkey` ist vorhanden. Das zugehörige Zertifikat ist bis 2056 gültig.

Das Keystore-Passwort wird nicht in dieser Anleitung dokumentiert.

### 5.5 Godot-Exportprofil

Ein Android-Exportprofil wurde in Godot angelegt und konfiguriert.

Folgende App-Einstellungen sind eingetragen:

| Einstellung | Wert |
|---|---|
| App-Name | DinoManager |
| Paketname / eindeutiger Name | `de.dinomanager.app` |
| Versionsname | `0.1.0` |
| Versionscode | `1` |

Eine Debug-APK konnte bereits erstellt werden.

Speicherort der APK:

```text
/home/gerit/DEV/4_DinoManager/dino-manager/builds/DinoManager-debug.apk
```

### 5.6 Exportvorlagen

Die Godot-Exportvorlagen befinden sich unter:

```text
/home/gerit/.local/share/godot/export_templates/4.8.stable/
```

Folgende Vorlagen sind vorhanden:

- `android_release.apk`
- `android_debug.apk`
- `android_source.zip`
- Linux- und Windows-Exportvorlagen
- `icudt_godot.dat`

Die Exportvorlagen sind für die installierte Godot-Version 4.8.stable vorhanden und passend eingerichtet.

Die Erstellung einer Android-APK wurde erfolgreich durchgeführt.

### 5.7 Godot-Verbindung mit Java und Android SDK

Die Pfade wurden in Godot unter **Editor -> Editor-Einstellungen -> Exportieren -> Android** überprüft.

| Einstellung | Wert |
|---|---|
| Java SDK Path | `/usr/lib/jvm/java-21-openjdk-amd64` |
| Android SDK Path | `/home/gerit/Android/Sdk` |

Beide Pfade sind korrekt und stimmen mit den installierten Werkzeugen überein.

### 5.8 Bisheriger Android-Test und Fehlerdiagnose

Die erstellte Debug-APK wurde auf dem Samsung Galaxy S10 installiert.

| Test | Ergebnis |
|---|---|
| Erstellung der Debug-APK | Erfolgreich |
| Installation auf Galaxy S10 | Erfolgreich |
| Start der App auf Galaxy S10 | Fehlgeschlagen; Ursache gefunden |
| Test auf Galaxy S24 | Noch nicht durchgeführt |

Zur Untersuchung des fehlgeschlagenen Starts wurden die Android-Systemprotokolle mit `adb logcat` ausgelesen.

Dabei wurde folgende Fehlermeldung festgestellt:

```text
Error: Can't run project: no main scene defined in the project.
```

Die anschließenden Meldungen zeigen, dass die Initialisierung der Godot-Engine deshalb abgebrochen wurde.

Die Ursache ist somit eindeutig:

Im Godot-Projekt ist noch keine Hauptszene festgelegt.

Das Projekt befindet sich noch in einem frühen Entwicklungsstadium. Eine eigentliche Spielszene existiert bisher noch nicht. Die fehlende Hauptszene ist daher kein nachgewiesenes Android-Kompatibilitätsproblem.

Die Erstellung und Festlegung der ersten Hauptszene erfolgt im Rahmen der eigentlichen Spielentwicklung.

### 5.9 Android-Exportoptionen

Die folgenden Angaben dokumentieren die aktuell erfassten Einstellungen des Android-Exportprofils in Godot 4.8.

#### Exportformat und Build

| Einstellung | Wert |
|---|---|
| Exportformat | APK |
| Gradle-Build | Deaktiviert |
| Native Bibliotheken komprimieren | Deaktiviert |
| Minifizierung | Deaktiviert |
| Export With Debug | Aktiviert |

Der Haken bei **Export With Debug** ist aktiviert. Es ist nicht abschließend geklärt, ob dies dem Godot-Standardwert entspricht oder von einer vorherigen Konfiguration übernommen wurde.

#### Android-SDK-Anforderungen

| Einstellung | Wert |
|---|---|
| Minimum SDK | 24 |
| Default / Ziel-SDK | 36 |

Minimum SDK 24 entspricht Android 7.0. Der Ziel-SDK-Wert ist auf Default eingestellt und entspricht derzeit Version 36.

#### Unterstützte Architekturen

| Architektur | Einstellung |
|---|---|
| `arm64-v8a` | Aktiviert |
| `armeabi-v7a` | Deaktiviert |

Der Export ist derzeit ausschließlich für ARM64-Geräte konfiguriert.

#### Berechtigungen und Anwendungssymbol

| Einstellung | Wert |
|---|---|
| Android-Berechtigungen | Keine aktiviert |
| Eigenes Anwendungssymbol | Nicht festgelegt |
| Verwendetes Symbol | Godot-Standardsymbol |

#### Signierung

Für Debug-Exporte wird der vorhandene Debug-Keystore verwendet.

| Einstellung | Wert |
|---|---|
| Debug-Keystore | `/home/gerit/.local/share/Xamarin/Mono for Android/debug.keystore` |
| Debug-Nutzer / Alias | `androiddebugkey` |
| Debug-Passwort | Nicht dokumentiert |

Der Keystore stammt ursprünglich aus einem anderen Android-Projekt und wird für die Debug-Entwicklung von DinoManager wiederverwendet.

#### Bildschirmdarstellung

| Einstellung | Wert |
|---|---|
| Orientation | `Landscape` |
| Immersive Mode | Aktiviert |
| Edge to Edge | Deaktiviert |

Der Immersive Mode blendet die Android-Systemleisten während der Ausführung aus. Edge to Edge ist derzeit nicht aktiviert.

Hinweis: Die Option Immersive Mode wird im Android-Exportprofil erst angezeigt, wenn der Experten-Modus aktiviert ist.

## 6. Für später

Die Android-Entwicklungsumgebung und der APK-Export sind eingerichtet und überprüft.

Folgende Punkte bleiben für die weitere Entwicklung relevant:

- Erste Hauptszene erstellen und in den Projekteinstellungen als Hauptszene festlegen.
- Anschließend erneut eine Debug-APK exportieren und den App-Start auf dem Galaxy S10 testen.
- Android-Export und App-Start auf dem Galaxy S24 testen.
- Kompatibilität mit der festgelegten Android-Mindestversion überprüfen.
- Eigenes Anwendungssymbol zu einem späteren Zeitpunkt einrichten.
- Vor einem Release eine geeignete Release-Signierung einrichten.

Die technischen Voraussetzungen und die festgelegte Android-Mindestversion sind in `rahmenbedingungen.md` dokumentiert. Die noch offenen Arbeiten werden in `todo.md` festgehalten.
