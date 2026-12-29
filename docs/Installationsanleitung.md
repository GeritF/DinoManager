# Godot 4 (GDScript) unter Linux mit JetBrains Rider einrichten

Diese Anleitung beschreibt die Installation von Godot 4 als ZIP-Version und die Anbindung an JetBrains Rider ueber Toolbox.

## Voraussetzungen

- Linux (getestet unter Ubuntu, Toolbox-Installation von Rider)
- JetBrains Rider, installiert ueber JetBrains Toolbox
- Keine Flatpak-Version von Godot (siehe Hinweis unten)

## 1. Godot herunterladen

1. Auf [godotengine.org](https://godotengine.org/download) die **Standard-Version** (ohne ".NET") fuer Linux als ZIP herunterladen.
2. Die Datei entpacken, z. B. nach `/home/DEIN_NUTZER/Apps/`.
3. Die Datei ausfuehrbar machen:

   ```bash
   chmod +x /home/DEIN_NUTZER/Apps/Godot_v4.*_linux.x86_64
   ```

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
   | Haken "Externen Editor nutzen" | aktiviert |
   | Ausfuehrungspfad | `/home/DEIN_NUTZER/.local/share/JetBrains/Toolbox/scripts/rider` |
   | Ausfuehrungsparameter (Flags) | `{project} --line {line} {file}` |

   Hinweis: Den vollstaendigen Pfad verwenden, nicht `~`. Godot loest die Tilde oft nicht auf.

6. Godot komplett schliessen und neu starten.

## 4. Testen

1. Im Dateisystem-Dock (links unten) eine `.gd`-Datei anlegen:
   Rechtsklick auf `res://` -> **Neue Ressource...** -> **GDScript**.
2. Doppelklick auf die Datei.
3. Rider oeffnet sich mit der Datei.

Beim ersten Oeffnen eines Projekts fragt Rider, ob er dem Ordner vertrauen soll. Mit **Yes** bestaetigen.

## Hinweis: Flatpak-Version vermeiden

Die Flatpak-Version von Godot (`org.godotengine.Godot`) laeuft in einer Sandbox und kann Rider nicht starten. Falls sie installiert ist, entferne sie:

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

## Fuer spaeter (noch nicht noetig)

Der Android-Export benoetigt Java (JDK), das Android SDK und die Export-Templates. Dazu gibt es eine eigene Anleitung in der Godot-Dokumentation.
