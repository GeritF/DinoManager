# Godot 4 (GDScript) unter Linux mit JetBrains Rider einrichten

Diese Anleitung beschreibt die Installation von Godot 4 als ZIP-Version und die Anbindung an JetBrains Rider ueber Toolbox.

Die Anleitung basiert auf der Entwicklungsumgebung unter Linux Mint 22.3.

## Voraussetzungen

- Linux (aktuell Linux Mint 22.3)
- JetBrains Rider, installiert ueber JetBrains Toolbox
- Keine Flatpak-Version von Godot (siehe Hinweis unten)

## 1. Godot herunterladen

1. Auf [godotengine.org](https://godotengine.org/download) die **Standard-Version** (ohne ".NET") fuer Linux als ZIP herunterladen.
2. Die Datei entpacken, z. B. nach `/home/DEIN_NUTZER/Apps/`.
3. Die Datei ausfuehrbar machen:

   ```bash
   chmod +x /home/DEIN_NUTZER/Apps/Godot_v4.*_linux.x86_64
   ```

Die ausfuehrbare Godot-Datei liegt auf dem aktuellen Entwicklungs-PC unter:

```text
/home/gerit/Apps/Godot_v4.8-stable_linux.x86_64
```

Installierte Version:

```text
Godot 4.8.stable.official.6b1d9928d
```

Godot wird derzeit direkt ueber diese Binaerdatei gestartet. Die Befehle `godot` und `godot4` sind nicht im PATH verfuegbar.

## 2. Rider-Pfad ermitteln

Rider ueber Toolbox startet ueber ein Skript. Pruefe, ob es vorhanden ist:

```bash
ls -l /home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/
```

Der Dateiname lautet `rider` (klein geschrieben). Vollstaendiger Pfad:

```text
/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider
```

Teste den Start im Terminal:

```bash
/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider
```

Rider sollte sich oeffnen.

## 3. Godot mit Rider verbinden

1. Godot starten.
2. Menue **Editor -> Editor-Einstellungen** oeffnen.
3. Unten links den Haken **Erweiterte Einstellungen** setzen. Ohne ihn fehlt das Feld "Ausfuehrungspfad".
4. Zu **Text-Editor -> Extern** navigieren.
5. Folgende Werte eintragen:

   | Feld | Wert |
   |---|---|
   | Haken "Externen Editor nutzen" | Aktiviert |
   | Ausfuehrungspfad | `/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider` |
   | Ausfuehrungsparameter (Flags) | `{project} --line {line} {file}` |

   Hinweis: Den vollstaendigen Pfad verwenden, nicht `~`. Godot loest die Tilde oft nicht auf.

6. Godot komplett schliessen und neu starten.

## 4. Testen

1. Im Dateisystem-Dock (links unten) eine `.gd`-Datei anlegen: Rechtsklick auf `res://` -> **Neue Ressource...** -> **GDScript**.
2. Doppelklick auf die Datei.
3. Rider oeffnet sich mit der Datei.

Beim ersten Oeffnen eines Projekts fragt Rider, ob er dem Ordner vertrauen soll. Mit **Yes** bestaetigen.

## Hinweis: Flatpak-Version vermeiden

Die Flatpak-Version von Godot (`org.godotengine.Godot`) laeuft in einer Sandbox und kann dadurch den Zugriff auf Rider erschweren. Falls sie installiert ist, kann sie entfernt werden:

```bash
flatpak uninstall org.godotengine.Godot
```

Pruefe mit `flatpak ps`, ob noch eine Instanz laeuft, und beende sie vorher.

## Fehlerbehebung

| Problem | Loesung |
|---|---|
| Godot oeffnet den eigenen Editor | Haken "Externen Editor nutzen" pruefen, Pfad mit vollem Namen eintragen, Godot neu starten |
| Feld "Ausfuehrungspfad" fehlt | Haken "Erweiterte Einstellungen" setzen |
| Rider startet nicht | Im Terminal den Starter-Befehl testen, Dateirechte mit `chmod +x` pruefen |
| Datei heisst `Rider` statt `rider` | Linux unterscheidet Gross- und Kleinschreibung, Pfad korrigieren |

## 5. Android-Exportumgebung

Die folgenden Angaben dokumentieren den eingerichteten und ueberprueften Stand der Android-Entwicklungsumgebung auf dem Entwicklungs-PC.

Stand: 30.12.2026.

### 5.1 Java Development Kit (JDK)

Installiert ist OpenJDK 21.

| Einstellung | Wert |
|---|---|
| Java-Version | OpenJDK 21.0.13.1 |
| Compiler-Version | javac 21.0.13.1 |
| Java-Pfad | `/usr/bin/java` |
| Compiler-Pfad | `/usr/bin/javac` |
| JAVA_HOME | `/usr/lib/jvm/java-21-openjdk-amd64` |

Godot 4.8 empfiehlt JDK 17. Hoehere Versionen werden ebenfalls unterstuetzt. Die installierte Version OpenJDK 21 ist mit der verwendeten Godot-Version kompatibel. Ein Wechsel ist derzeit nicht erforderlich.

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

Beim Aufruf von `sdkmanager --list_installed` erscheint ein Hinweis, dass das bisherige SDK-Manager-Kommando zugunsten der Android CLI abgeloest wird. Der Aufruf funktioniert jedoch weiterhin und die installierten Pakete werden korrekt angezeigt.

Fuer die Platform Tools ist eine neuere Version verfuegbar. Ein Update ist derzeit nicht erforderlich.

### 5.3 Android Debug Bridge (ADB)

Auf dem Entwicklungs-PC sind zwei ADB-Installationen vorhanden.

| Einstellung | System-ADB | SDK-ADB |
|---|---|---|
| ADB-Version | 34.0.4-debian | 36.0.0 |
| Android Debug Bridge | 1.0.41 | 1.0.41 |
| Pfad | `/usr/bin/adb` | `/home/gerit/Android/Sdk/platform-tools/adb` |
| Installationsquelle | Linux-Systempaket | Android SDK |

Die System-ADB ist ueber den PATH erreichbar und wird bei der Eingabe von `adb` standardmaessig verwendet.

Die SDK-eigene ADB ist zusaetzlich vorhanden, wird derzeit aber nicht standardmaessig ueber den PATH aufgerufen.

Die beiden Installationen bleiben unveraendert bestehen. Eine Vereinheitlichung ist derzeit nicht vorgesehen.

Ein Samsung Galaxy S10 wurde bereits ueber ADB erkannt.

### 5.4 Debug-Keystore

Ein Debug-Keystore ist bereits vorhanden und wurde ueberprueft.

Pfad:

```text
/home/gerit/.local/share/Xamarin/Mono for Android/debug.keystore
```

Der erwartete Eintrag `androiddebugkey` ist vorhanden. Das zugehoerige Zertifikat ist bis 2056 gueltig.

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

Die Exportvorlagen sind fuer die installierte Godot-Version 4.8.stable vorhanden und passend eingerichtet.

Die Erstellung einer Android-APK wurde erfolgreich durchgefuehrt.

### 5.7 Godot-Verbindung mit Java und Android SDK

Die Pfade wurden in Godot unter **Editor -> Editor-Einstellungen -> Exportieren -> Android** ueberprueft.

| Einstellung | Wert |
|---|---|
| Java SDK Path | `/usr/lib/jvm/java-21-openjdk-amd64` |
| Android SDK Path | `/home/gerit/Android/Sdk` |

Beide Pfade sind korrekt und stimmen mit den installierten Werkzeugen ueberein.

### 5.8 Bisherige Android-Tests

Die erstellte Debug-APK wurde erfolgreich auf folgenden Android-Geraeten installiert und gestartet.

| Test | Galaxy S10 | Galaxy S24 |
|---|---|---|
| Installation der Debug-APK | Erfolgreich | Erfolgreich |
| Start der App | Erfolgreich | Erfolgreich |

Die Android-Entwicklungsumgebung und der grundlegende APK-Export wurden damit auf beiden Testgeraeten erfolgreich ueberprueft.

Der vorgesehene Testumfang fuer Android umfasst derzeit das Samsung Galaxy S10 und das Samsung Galaxy S24. Tests auf weiteren Geraeten oder mit anderen Android-Versionen sind aktuell nicht geplant. Bei konkretem Bedarf kann der Testumfang spaeter erweitert werden.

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

Der Haken bei **Export With Debug** ist aktiviert. Es ist nicht abschliessend geklaert, ob dies dem Godot-Standardwert entspricht oder von einer vorherigen Konfiguration uebernommen wurde.

#### Android-SDK-Anforderungen

| Einstellung | Wert |
|---|---|
| Minimum SDK | 24 |
| Default / Ziel-SDK | 36 |

Minimum SDK 24 entspricht Android 7.0.

Die durch die verwendete Gameengine bereits erzwungene, aber nicht durch Tests nachgewiesene Mindestanforderung an die Android-Version ist Android 7.0.

Diese Angabe ist keine Garantie dafuer, dass das Spiel auf jedem Geraet mit Android 7.0 laeuft. Zusaetzlich muss das Geraet OpenGL ES 3.0 unterstuetzen. Die tatsaechliche Kompatibilitaet haengt auch von der vorhandenen Hardware und deren Grafikunterstuetzung ab.

Der Ziel-SDK-Wert ist auf Default eingestellt und entspricht derzeit Version 36.

#### Unterstuetzte Architekturen

| Architektur | Einstellung |
|---|---|
| `arm64-v8a` | Aktiviert |
| `armeabi-v7a` | Deaktiviert |

Der Export ist derzeit ausschliesslich fuer ARM64-Geraete konfiguriert.

#### Berechtigungen und Anwendungssymbol

| Einstellung | Wert |
|---|---|
| Android-Berechtigungen | Keine aktiviert |
| Eigenes Anwendungssymbol | Nicht festgelegt |
| Verwendetes Symbol | Godot-Standardsymbol |

#### Signierung

Fuer Debug-Exporte wird der vorhandene Debug-Keystore verwendet.

| Einstellung | Wert |
|---|---|
| Debug-Keystore | `/home/gerit/.local/share/Xamarin/Mono for Android/debug.keystore` |
| Debug-Nutzer / Alias | `androiddebugkey` |
| Debug-Passwort | Nicht dokumentiert |

Der Keystore stammt urspruenglich aus einem anderen Android-Projekt und wird fuer die Debug-Entwicklung von DinoManager wiederverwendet.

#### Bildschirmdarstellung

| Einstellung | Wert |
|---|---|
| Orientation | `Landscape` |
| Immersive Mode | Aktiviert |
| Edge to Edge | Deaktiviert |

Der Immersive Mode blendet die Android-Systemleisten waehrend der Ausfuehrung aus. Edge to Edge ist derzeit nicht aktiviert.

Hinweis: Die Option Immersive Mode wird im Android-Exportprofil erst angezeigt, wenn der Experten-Modus aktiviert ist.

### 5.10 Fehlerbehebung: Daten fehlen in der exportierten App

Laeuft eine Funktion beim Start aus Godot, fehlen aber in der APK Werte aus `.tres`-Dateien, kann der Export-Cache veraltet sein. Nach der Aenderung eines Skripts wird er nicht zwingend neu erzeugt.

```bash
cd /home/gerit/DEV/4_DinoManager/dino-manager
rm -rf .godot/exported
```

Danach die APK neu exportieren und installieren.

Bekannter Fall: Eine exportierte `PackedStringArray`-Variable mit dem Standardwert `[]` war in der APK leer (siehe `code_konventionen.md`, Abschnitt 4).

Die Meldungen der App lassen sich bei angeschlossenem Geraet so ausgeben:

```bash
adb logcat -d -s godot
```

## 6. Fuer spaeter

Die Android-Entwicklungsumgebung und der APK-Export sind eingerichtet und auf dem Galaxy S10 sowie dem Galaxy S24 erfolgreich ueberprueft.

Folgende Punkte bleiben fuer die weitere Entwicklung relevant:

- Eigenes Anwendungssymbol zu einem spaeteren Zeitpunkt einrichten.
- Vor einem Release eine geeignete Release-Signierung einrichten.

Die technischen Voraussetzungen und die festgelegte Android-Mindestanforderung sind in `rahmenbedingungen.md` dokumentiert. Noch offene Entwicklungsarbeiten werden in `todo.md` festgehalten.
