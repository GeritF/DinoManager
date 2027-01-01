# Projektstruktur - DinoManager

Dieses Dokument beschreibt die Verzeichnisorganisation des Godot-Projekts DinoManager. Es legt fest, welche Aufgaben die vorhandenen Verzeichnisse haben und wo neue Dateien abgelegt werden. Die Beschreibung bezieht sich auf die am 01.01.2027 vorliegende Projektstruktur.

## 1. Aufbau des Repositorys

Das Repository und das eigentliche Godot-Projekt sind getrennt:

- `docs/` enthaelt die Projekt- und technische Dokumentation.
- `dino-manager/` ist das Godot-Projektverzeichnis. Die Datei `project.godot` liegt direkt darin.
- Dateien wie `README.md`, `LICENSE`, `.gitignore` und `.editorconfig` liegen auf Repository-Ebene und gehoeren nicht zum Godot-Projektverzeichnis.

Godot-Dateipfade und Ressourcenpfade beziehen sich auf `dino-manager/`.

## 2. Verzeichnisse des Godot-Projekts

### `addons/`

Enthaelt Erweiterungen und Plugins fuer Godot, die projektweit verwendet werden. Eigene Spielmechaniken und normale Spielfunktionen gehoeren nicht hierher.

Das Verzeichnis ist derzeit vorhanden, aber leer. Plugins werden erst dort abgelegt, wenn das Projekt sie tatsaechlich verwendet.

### `assets/`

Enthaelt die eigentlichen Mediendateien des Spiels, insbesondere importierbare Grafik-, Audio- und Schriftdateien. Diese Dateien sind Ausgangsmaterial fuer die Darstellung und enthalten grundsaetzlich keine spielmechanischen Daten.

Vorhandene Unterverzeichnisse:

- `audio/`: Musik und Soundeffekte.
- `fonts/`: Schriftdateien fuer die Benutzeroberflaeche und andere Texte.
- `sprites/`: 2D-Grafiken.
  - `animals/`: Grafiken von Tieren.
  - `buildings/`: Grafiken von Gebaeuden.
  - `plants/`: Grafiken von Pflanzen.
  - `ui/`: Grafiken fuer Bedienelemente und Benutzeroberflaechen.

Neue Mediendateien werden nach Medientyp und, soweit sinnvoll, nach ihrem fachlichen Thema abgelegt. Godot-Ressourcen, die diese Dateien verwenden oder Spielinhalte beschreiben, gehoeren nach `resources/` beziehungsweise `scenes/`.

### `builds/`

Enthaelt exportierte Spielversionen, derzeit die Debug-APK fuer Android (`DinoManager-debug.apk`) und die zugehoerige `.idsig`-Datei.

Der Ordner liegt bewusst im Godot-Projektverzeichnis, damit die Exportziele direkt auffindbar sind. Er gehoert nicht zu den Quelldateien. Er soll in die `.gitignore` aufgenommen werden, damit exportierte Dateien nicht versioniert werden. Dies ist noch nicht umgesetzt.

### `resources/`

Enthaelt wiederverwendbare Godot-Ressourcen und datenorientierte Definitionen von Spielinhalten. Dazu gehoeren insbesondere Ressourcen auf Basis von `Resource`, die als `.tres` oder bei Bedarf als `.res` gespeichert werden koennen.

Diese Dateien beschreiben Daten und Konfigurationen, nicht die laufende Darstellung oder den Ablauf einer Spielszene. Beispiele sind Definitionen von Arten, Gebaeuden oder Mitarbeitern.

Vorhandene Unterverzeichnisse:

- `buildings/`: Daten und Definitionen von Gebaeuden.
- `employees/`: Daten und Definitionen von Mitarbeitern.
- `species/`: Daten und Definitionen von Arten.
  - `animals/`: Tierarten.
  - `plants/`: Pflanzenarten.

Neue Spieldaten werden nach ihrem fachlichen Bereich abgelegt. Rohgrafiken und Audiodateien gehoeren dagegen nach `assets/`. Skripte, die Ressourcenklassen definieren oder Daten verarbeiten, gehoeren nach `scripts/`.

### `scenes/`

Enthaelt Godot-Szenen (`.tscn` und bei Bedarf `.scn`), aus denen die sichtbaren und strukturellen Bestandteile des Spiels aufgebaut werden.

Szenen legen Node-Hierarchien, Verbindungen und die Zusammensetzung von Spielobjekten oder Benutzeroberflaechen fest. Sie duerfen passende Skripte und Ressourcen verwenden. Umfangreiche Spielregeln und fachliche Berechnungen sollen jedoch nicht ausschliesslich in Szenen oder eng an die Darstellung gebundenen Skripten implementiert werden.

Vorhandene Unterverzeichnisse:

- `buildings/`: Szenen fuer Gebaeude und ihre Darstellung.
- `employees/`: Szenen fuer Mitarbeiter und ihre Darstellung.
- `main/`: Einstiegsszenen und uebergeordnete Szenen des Spiels.
- `park/`: Szenen fuer Parkbereiche und deren Darstellung.
- `ui/`: Szenen fuer Benutzeroberflaechen und Bedienelemente.

Aktuell vorhandene Szenen:

- `park/park_overview.tscn`: Parkuebersicht und Hauptszene des Projekts (in `project.godot` als `run/main_scene` eingetragen). Sie bindet die Gebaeude und die UI-Szenen ein.
- `buildings/park_building.tscn`: Anklickbarer Platzhalter fuer ein Gebaeude.
- `ui/hud.tscn`: Statusfeld und Infofeld.
- `ui/building_view.tscn`: Gemeinsame Gebaeudeansicht.
- `ui/message_overlay.tscn`: Einblendung von Spielmeldungen.
- `main/main.tscn`: Fruehere Testszene mit gruenem Hintergrund und zentrierter Begruessung. Sie enthaelt kein eigenes Skript und ist nicht mehr die Hauptszene.

Neue Szenen werden nach ihrem fachlichen Bereich abgelegt. Szenen, die den Spielstart oder den uebergeordneten Szenenaufbau bilden, gehoeren nach `main/`.

### `scripts/`

Enthaelt GDScript-Dateien (`.gd`) fuer Spiellogik, Zustandsverwaltung, Berechnungen und die Steuerung von Szenen und Benutzeroberflaechen.

Skripte sollen eine klar erkennbare Verantwortung haben. Darstellungsskripte duerfen die zugehoerigen Nodes und UI-Elemente steuern; fachliche Spielregeln und Berechnungen sollen moeglichst unabhaengig von konkreten Szenen bleiben.

Vorhandene Unterverzeichnisse:

- `autoload/`: Skripte fuer globale Autoloads, die in den Projekteinstellungen registriert werden.
- `buildings/`: Logik fuer Gebaeude.
- `economy/`: Wirtschafts- und Ressourcenberechnungen.
- `employees/`: Logik fuer Mitarbeiter.
- `park/`: Logik fuer Parkverwaltung und Parksysteme.
- `research/`: Forschungs- und Freischaltungslogik.
- `ui/`: Steuerungslogik fuer Benutzeroberflaechen.

Aktuell vorhandene Skripte:

- `buildings/building_definition.gd`: Datenklasse eines Gebaeudes.
- `buildings/park_building.gd`: Darstellung und Klick eines Gebaeudes.
- `employees/employee.gd`: Daten eines Mitarbeiters.
- `employees/staff_manager.gd`: Regeln fuer Zuweisung, Freigabe, Taetigkeiten und Personalbindung.
- `park/park_overview.gd`: Parkuebersicht; verbindet Gebaeude, Mitarbeiter und Oberflaeche.
- `ui/hud.gd`, `ui/building_view.gd`, `ui/message_overlay.gd`: Steuerung der jeweiligen UI-Szenen.
- `ui/safe_area_container.gd`: Randabstaende einschliesslich Kameraaussparung unter Android.

Neue Skripte werden nach ihrer fachlichen Verantwortung abgelegt. Ein Skript wird nicht allein deshalb in `ui/` abgelegt, weil es von einer Benutzeroberflaeche aus aufgerufen wird: Entscheidend ist seine eigentliche Verantwortung.

Globale Autoloads sind auf tatsaechlich benoetigte, zentral verfuegbare Funktionen oder Zustandsdienste zu beschraenken.

## 3. Szenen, Skripte, Ressourcen und Assets zusammen verwenden

Die Verzeichnisse trennen unterschiedliche Arten von Projektbestandteilen:

- `assets/` enthaelt Medien und Quelldateien.
- `resources/` enthaelt wiederverwendbare, datenorientierte Godot-Ressourcen.
- `scenes/` enthaelt Node-Hierarchien und die Zusammensetzung von Spielobjekten und Benutzeroberflaechen.
- `scripts/` enthaelt Programmcode und fachliche Logik.

Ein Spielobjekt kann daher aus mehreren Dateien in unterschiedlichen Verzeichnissen bestehen. Beispielsweise kann eine Gebaeudedefinition in `resources/buildings/`, die zugehoerige Szene in `scenes/buildings/`, das Verhalten in `scripts/buildings/` und die Grafik in `assets/sprites/buildings/` liegen.

Diese Trennung ist eine Organisationsregel und keine Pflicht, fuer jedes Objekt jeweils eine Datei in allen vier Bereichen anzulegen. Dateien sollen nur entstehen, wenn sie tatsaechlich benoetigt werden.

## 4. Regeln fuer neue Dateien und Verzeichnisse

1. Neue Dateien werden im bestehenden Verzeichnis abgelegt, dessen Aufgabe am besten zur Verantwortung der Datei passt.
2. Fachliche Unterverzeichnisse werden in den entsprechenden Bereichen konsistent benannt. Beispielsweise soll ein neuer fachlicher Bereich bei Bedarf in `scenes/`, `scripts/`, `resources/` und `assets/` gleichartig benannt werden, sofern dort tatsaechlich Dateien dieses Bereichs entstehen.
3. Es werden keine leeren Verzeichnisse vorsorglich fuer nur denkbare Funktionen angelegt.
4. Neue Hauptverzeichnisse oder eine grundlegende Aenderung der Aufteilung werden vor der Umsetzung abgestimmt und anschliessend in dieser Dokumentation ergaenzt.
5. Dateinamen und GDScript-Bezeichner folgen `code_konventionen.md`.
6. Die Trennung von Spiellogik, Darstellung und Daten soll gewahrt bleiben. Die konkreten Regeln fuer Codeaufbau und Architektur stehen in `code_konventionen.md`.

## 5. Godot-spezifische Dateien

### `project.godot`

`project.godot` liegt im Stammverzeichnis von `dino-manager/` und enthaelt die Projektkonfiguration von Godot. Sie wird bewusst gepflegt und gehoert zur Versionsverwaltung.

### UID-Dateien (`.uid`)

Godot verwendet Resource-UIDs, um Ressourcen unabhaengiger von ihrem Dateipfad referenzieren zu koennen. Zu einer Ressource oder einem Skript kann Godot eine separate `.uid`-Datei anlegen.

Bei Szenen (`.tscn`) wird die UID direkt im Kopf der Szenendatei gespeichert, zum Beispiel `[gd_scene format=3 uid="uid://..."]`. Dafuer entsteht keine separate `.uid`-Datei.

Vorhandene `.uid`-Dateien duerfen nicht als temporaere Dateien behandelt oder willkuerlich geloescht werden. Sie sollen zusammen mit den zugehoerigen Projektdateien in der Versionsverwaltung erhalten bleiben, soweit Godot sie im Projekt erzeugt.

### Import-Metadaten (`.import`)

Godot legt fuer importierte Dateien Importinformationen ab. Dazu gehoert beispielsweise eine `.import`-Datei neben einer Quelldatei wie `icon.svg`.

Diese Importinformationen werden von Godot verwaltet. Sie sollen nicht manuell bearbeitet oder als eigene Quelldateien behandelt werden. Vorhandene Import-Metadaten werden zusammen mit den Quelldateien versioniert, sofern Godot sie im Projektverzeichnis ablegt.

### `.godot/`

`.godot/` ist ein von Godot verwendetes Verzeichnis fuer projektbezogene Cache-, Import- und Editorinformationen. Es wird nicht als Ablage fuer eigene Quelldateien verwendet und soll nicht in die Versionsverwaltung aufgenommen werden.

### Weitere automatisch erzeugte Dateien

Von Godot erzeugte Cache- und Importdateien werden nicht manuell gepflegt. Ob eine Datei versioniert werden soll, richtet sich nach ihrer Funktion: Quelldateien, Projektkonfigurationen und fuer stabile Ressourcenreferenzen benoetigte Metadaten bleiben erhalten; regenerierbare lokale Cache-Daten nicht.

## 6. Dateien im Projektstamm

Dateien, die unmittelbar zur Godot-Projektkonfiguration oder zu dessen Startsymbol gehoeren, koennen im Stammverzeichnis von `dino-manager/` liegen. Dazu gehoeren insbesondere `project.godot` und `icon.svg`.

Allgemeine Projektdokumentation gehoert nach `docs/` auf Repository-Ebene. Spielinhalte, Szenen, Skripte und Medien gehoeren in die dafuer vorgesehenen Verzeichnisse innerhalb von `dino-manager/`.

Temporaere Testdateien gehoeren nicht dauerhaft unkommentiert in den Projektstamm. Dauerhafte Tests sollen spaeter in einer bewusst festgelegten Testorganisation abgelegt werden. Eine solche Teststruktur ist in der aktuellen Verzeichnisstruktur noch nicht vorhanden und wird hiermit nicht vorweggenommen.

Derzeit liegt im Projektstamm die temporaere Datei `test.gd` mit der zugehoerigen `test.gd.uid`. Es handelt sich um einen Test des Projektinhabers ohne Funktion fuer das Spiel. Sie wird entfernt, sobald das Projekt einen Grundstein hat (siehe `todo.md`).

## 7. Abgrenzung zu anderen Dokumenten

- `PROJEKTKONTEXT.md` beschreibt das Projekt und die Zusammenarbeit.
- `rahmenbedingungen.md` beschreibt technische Voraussetzungen und Zielplattformen.
- `technische_entscheidungen.md` dokumentiert begruendete technische Entscheidungen.
- `code_konventionen.md` beschreibt Formatierung, Benennung und allgemeine Architekturregeln.
- `parkuebersicht_layout.md` beschreibt das Layout der Parkuebersicht.
- `projektstruktur.md` beschreibt die Verzeichnisse und die Ablage von Dateien.
- `installationsanleitung.md` beschreibt Einrichtung und Start des Projekts.

Bei Widerspruechen haben ausdruecklich beschlossene technische Entscheidungen und die jeweils aktuellen Projektdokumente Vorrang. Aenderungen an der tatsaechlichen Verzeichnisstruktur muessen anschliessend in diesem Dokument nachvollzogen werden.
