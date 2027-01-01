# DinoManager - Codekonventionen

Diese Regeln gelten fuer den Quellcode und die technische Dokumentation des Projekts DinoManager.

## 1. Allgemeine Regeln

- Programmiersprache: GDScript fuer Godot 4.
- Bezeichner im Quellcode sind Englisch.
- Kommentare und technische Dokumentation sind Deutsch.
- Quelltexte, Kommentare und technische Dokumentation verwenden ausschliesslich ASCII-Zeichen.
- Umlaute werden in technischen Inhalten ausgeschrieben: ae, oe, ue, ss.
- Sichtbare Texte innerhalb des Spiels verwenden die korrekte deutsche Rechtschreibung einschliesslich Umlauten und des Zeichens fuer scharfes S.
- Das gilt auch fuer diese Texte in Skripten, Szenen und Ressourcen; dort sind Umlaute und scharfes S in den betreffenden Zeichenketten erlaubt.
- Dateien werden als UTF-8 ohne BOM gespeichert.
- Zeilenenden sind LF.
- Jede Datei endet mit einem Zeilenumbruch.
- Nachgestellte Leerzeichen werden entfernt.

## 2. Formatierung

- Einrueckung mit zwei Leerzeichen, keine Tabs.
- Maximale Zeilenlaenge: 100 Zeichen.
- Kuerzere Zeilen sind vorzuziehen, sofern die Lesbarkeit davon profitiert.
- Die Formatierungseinstellungen in `.editorconfig` sind verbindlich und sollen von Rider verwendet werden.
- Formatierungen sollen projektweit einheitlich bleiben.

## 3. Namenskonventionen

| Element | Schreibweise | Beispiel |
|---|---|---|
| Dateien | snake_case | `employee_manager.gd` |
| Klassen | PascalCase | `EmployeeManager` |
| Funktionen | snake_case | `assign_employee()` |
| Variablen | snake_case | `employee_count` |
| Konstanten | CONSTANT_CASE | `MAX_EMPLOYEES` |
| Signale | snake_case | `employee_assigned` |
| Enums | PascalCase | `EmployeeState` |
| Enum-Werte | CONSTANT_CASE | `ASSIGNED` |

Private Variablen und Funktionen beginnen mit einem Unterstrich.

## 4. GDScript

- Variablen und Funktionsparameter sollen nach Moeglichkeit explizit typisiert werden.
- Funktionen sollen nach Moeglichkeit einen expliziten Rueckgabetyp besitzen.
- Godot-Callbacks wie `_ready()` und `_process()` behalten ihre vorgeschriebenen Namen.
- Strings verwenden bevorzugt doppelte Anfuehrungszeichen.
- Exportierte Packed-Array-Variablen erhalten als Standardwert den passenden Konstruktor, z. B. `PackedStringArray()`, nicht `[]`. Sonst koennen die Werte beim Export verloren gehen.
- Bedingungen und Schleifen werden durch Einrueckung strukturiert.
- Lange Ausdruecke werden lesbar auf mehrere Zeilen verteilt.
- Die Reihenfolge von Deklarationen orientiert sich am offiziellen Godot-Styleguide.

## 5. Kommentare

- Kommentare werden auf Deutsch und in ASCII geschrieben.
- Kommentare sollen den Zweck oder die Begruendung erklaeren, nicht offensichtlichen Code wiederholen.
- Veraltete Kommentare werden zusammen mit dem zugehoerigen Code aktualisiert oder entfernt.

## 6. Commit-Nachrichten

- Commit-Nachrichten werden auf Deutsch und in ASCII geschrieben.
- Sie beschreiben knapp und eindeutig, was geaendert wurde.
- Die Formulierung soll den Inhalt des Commits wiedergeben.

Beispiele:

- `Projektstruktur angelegt`
- `Mitarbeiterverwaltung implementiert`
- `Forschungsmechanik erweitert`
- `Dokumentation aktualisiert`

## 7. Architektur und Wartbarkeit

- Verantwortlichkeiten sollen auf mehrere ueberschaubare Skripte verteilt werden.
- Szenen und Spiellogik werden sinnvoll voneinander getrennt.
- Spieldaten sollen nach Moeglichkeit getrennt von der Spiellogik gespeichert werden.
- Globale Autoloads werden nur eingesetzt, wenn ein zentraler Zugriff tatsaechlich erforderlich ist.
- Neue Funktionen sollen die bestehende Projektstruktur beruecksichtigen.
- Unnoetige Abhaengigkeiten und vorzeitige Verallgemeinerungen werden vermieden.
- Benutzeroberflaechen sollen sich flexibel an unterschiedliche Bildschirmgroessen und Seitenverhaeltnisse anpassen.
- Fuer flexible Layouts sollen Godot-Container, Anker und geeignete Layoutmechanismen verwendet werden.
- Feste Bildschirmkoordinaten und unnoetig starre Groessenangaben sind zu vermeiden.
- Die festgelegte Basisaufloesung darf als Layoutgrundlage dienen. Die Benutzeroberflaeche darf jedoch nicht ausschliesslich von dieser Aufloesung ausgehen.
- Pixelgrafiken sollen moeglichst scharf und ohne Verzerrungen dargestellt werden.
- PC- und Mobilansichten duerfen bei Bedarf unterschiedliche Layouts verwenden, sollen aber dieselben grundlegenden Spielfunktionen bereitstellen.

## 8. Tests

- Neue Spiellogik soll nach Moeglichkeit durch Tests abgesichert werden.
- Kritische Berechnungen und Fortschrittsmechaniken sollen reproduzierbar pruefbar sein.
- Fehlerbehebungen sollen nach Moeglichkeit durch einen passenden Test abgesichert werden.

## 9. Arbeitsweise mit KI-Unterstuetzung

- Vor groesseren Implementierungen wird der geplante Ansatz besprochen.
- Groessere Arbeiten werden in kleine, nachvollziehbare Schritte aufgeteilt.
- Vor Aenderungen werden die betroffenen Dateien und relevante Zusammenhaenge geprueft.
- Bestehende Entscheidungen und Projektdokumente sind zu beruecksichtigen.
- Unsicherheiten und Annahmen muessen kenntlich gemacht werden.
- Vorgeschlagene Aenderungen werden erst nach ausdruecklicher Freigabe durch den Projektinhaber umgesetzt.
- Codeaenderungen werden mit Dateipfad und Zweck beschrieben.
- Vollstaendige Dateien werden bereitgestellt, wenn dies fuer eine sichere Uebernahme sinnvoll ist.
- Der Projektinhaber fuehrt die Commits selbst aus.
