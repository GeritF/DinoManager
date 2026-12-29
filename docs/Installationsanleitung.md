# Godot 4 (GDScript) unter Linux mit JetBrains Rider einrichten

Diese Anleitung beschreibt die Installation von Godot 4 als ZIP-Version und die Anbindung an JetBrains Rider über Toolbox.

## Voraussetzungen

- Linux (getestet unter Ubuntu, Toolbox-Installation von Rider)
- JetBrains Rider, installiert über JetBrains Toolbox
- Keine Flatpak-Version von Godot (siehe Hinweis unten)

## 1. Godot herunterladen

1. Auf [godotengine.org](https://godotengine.org/download) die **Standard-Version** (ohne „.NET“) für Linux als ZIP herunterladen.
2. Die Datei entpacken, z. B. nach `/home/DEIN_NUTZER/Apps/`.
3. Die Datei ausführbar machen:

   ```bash
   chmod +x /home/DEIN_NUTZER/Apps/Godot_v4.*_linux.x86_64
   ```

## 2. Rider-Pfad ermitteln

Rider über Toolbox startet über ein Skript. Prüfe, ob es vorhanden ist:

```bash
ls -l /home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/
```

Der Dateiname lautet `rider` (klein geschrieben). Vollständiger Pfad:

```
/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider
```

Teste den Start im Terminal:

```bash
/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider
```

Rider sollte sich öffnen.

## 3. Godot mit Rider verbinden

1. Godot starten.
2. Menü **Editor → Editor-Einstellungen** öffnen.
3. Unten links den Haken **Erweiterte Einstellungen** setzen. Ohne ihn fehlt das Feld „Ausführungspfad“.
4. Zu **Text-Editor → Extern** navigieren.
5. Folgende Werte eintragen:

   | Feld | Wert |
   |---|---|
   | Haken „Externen Editor nutzen“ | aktiviert |
   | Ausführungspfad | `/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider` |
   | Ausführungsparameter (Flags) | `{project} --line {line} {file}` |

   Hinweis: Den vollständigen Pfad verwenden, nicht `~`. Godot löst die Tilde oft nicht auf.

6. Godot komplett schließen und neu starten.

## 4. Testen

1. Im Dateisystem-Dock (links unten) eine `.gd`-Datei anlegen:
   Rechtsklick auf `res://` → **Neue Ressource…** → **GDScript**.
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
| Godot öffnet den eigenen Editor | Haken „Externen Editor nutzen“ prüfen, Pfad mit vollem Namen eintragen, Godot neu starten |
| Feld „Ausführungspfad“ fehlt | Haken „Erweiterte Einstellungen“ setzen |
| Rider startet nicht | Im Terminal den Starter-Befehl testen, Dateirechte mit `chmod +x` prüfen |
| Datei heißt `Rider` statt `rider` | Linux unterscheidet Groß- und Kleinschreibung, Pfad korrigieren |

## Für später (noch nicht nötig)

Der Android-Export benötigt Java (JDK), das Android SDK und die Export-Templates. Dazu gibt es eine eigene Anleitung in der Godot-Dokumentation.
