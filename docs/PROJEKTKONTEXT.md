# DinoManager – Projektkontext

Dieses Dokument dient als kompakte Grundlage für neue KI-Chats zum Projekt DinoManager. Es vermittelt die wichtigsten Informationen zum Projekt und erklärt, wie die weiteren Projektdokumente zu verwenden sind.

Die konkreten Spielmechaniken und Detailentscheidungen gehören nicht hierher, sondern in die dafür vorgesehenen Dokumente.

## 1. Projekt

**DinoManager** ist ein eigenständiges 2D-Parkmanagement-Spiel mit Idle-, Incremental- und RPG-Elementen.

Im Mittelpunkt stehen prähistorische Tiere und Pflanzen, deren Erforschung sowie die Verwaltung und Weiterentwicklung eines wissenschaftlich orientierten Parks.

Das Spiel richtet sich an junge Erwachsene. Die Darstellung orientiert sich an wissenschaftlich plausibler Paleoart, umgesetzt als 2D-Pixel-Art. Tiere werden ernsthaft und nicht als vermenschlichte oder niedliche Comicfiguren dargestellt.

Das Spiel soll offline spielbar sein und Offline-Fortschritt unterstützen.

Ziel ist ein eigenständiges, langfristig erweiterbares Spiel, das schrittweise entwickelt und später als Open-Source-Projekt auf GitHub veröffentlicht wird.

## 2. Technische Rahmenbedingungen

| Bereich | Festlegung |
|---|---|
| Engine | Godot 4 |
| Programmiersprache | GDScript |
| Entwicklungsumgebung | JetBrains Rider |
| Grafik | 2D-Pixel-Art |
| Renderer | Compatibility, festgelegt |
| Zielplattformen | Linux, Windows, Android |
| Android-Mindestversion | Android 7.0 (API 24) |
| Android-Grafik-API | OpenGL ES 3.0 |
| Bildschirmdarstellung | Vollbild ohne schwarze Ränder über den Stretch-Modus `canvas_items` mit Aspect `expand`. Basisauflösung der Testszene 1280 x 720. Die endgültige interne Auflösung wird anhand von Prototypen festgelegt. |
| Veröffentlichung | Open Source auf GitHub |

C# wurde verworfen. GDScript ist die festgelegte Programmiersprache.

Die Entwicklung soll möglichst vollständig mit kostenlosen Werkzeugen möglich sein.

Das Projekt wird von einer Einzelperson mit ungefähr 5–10 Stunden verfügbarer Entwicklungszeit pro Woche umgesetzt. Lösungen sollten daher realistisch, nachvollziehbar und schrittweise umsetzbar sein.

Die Benutzeroberfläche und Darstellung müssen sich an unterschiedliche Bildschirmgrößen und Seitenverhältnisse auf Desktop-PCs und Android-Geräten anpassen. Die konkreten Layouts und Darstellungsregeln werden im Verlauf der Entwicklung festgelegt. Pixelgrafiken sollen möglichst scharf und unverzerrt dargestellt werden.

Die Android-Exportumgebung ist eingerichtet. Die Debug-APK wurde erfolgreich erstellt und auf dem Samsung Galaxy S10 und dem Samsung Galaxy S24 installiert und gestartet. Der erste Start auf dem S10 scheiterte zunächst, weil im Godot-Projekt noch keine Hauptszene festgelegt war. Nach Festlegung der Hauptszene (`scenes/main/main.tscn`) startet die Testszene auf beiden Geräten ohne Fehler im Vollbild. Ein Android-Kompatibilitätsproblem wurde nicht festgestellt.

Weitere technische Voraussetzungen und Rahmenbedingungen sind in `rahmenbedingungen.md` dokumentiert. Die Begründung wichtiger technischer Entscheidungen ist in `technische_entscheidungen.md` festgehalten.

## 3. Projektdokumente

Die Projektinformationen sind auf mehrere Dokumente verteilt:

| Dokument | Inhalt |
|---|---|
| `PROJEKTKONTEXT.md` | Allgemeine Projektinformationen und Zusammenarbeit mit der KI |
| `gamedesign.md` | Spielidee, Zielgruppe, Spielwelt, Grafik und grundlegender Spielaufbau |
| `spielmechaniken.md` | Allgemeine Spielregeln und konkrete Spielmechaniken |
| `arten.md` | Tier- und Pflanzenarten sowie ihre Forschungs- und Freischaltungsabhängigkeiten |
| `todo.md` | Offene Entscheidungen, geplante Arbeiten und notwendige Tests |
| `rahmenbedingungen.md` | Technische Voraussetzungen, Entwicklungsumgebung, Hardware und Zielplattformen |
| `technische_entscheidungen.md` | Begründete technische Entscheidungen und betrachtete Alternativen |
| `projektstruktur.md` | Zweck und vorgesehene Verwendung der Verzeichnisse und Dateien im Repository und Godot-Projekt |

Die Dokumente ergänzen sich. Der Projektkontext ist keine vollständige Zusammenfassung aller anderen Dokumente.

## 4. Arbeitsweise für die KI

### 4.1 Vorhandene Informationen verwenden

- Berücksichtige die bereitgestellten Projektdokumente, bevor du neue Vorschläge machst.
- Frage gezielt nach weiteren Dokumenten, wenn für eine Aufgabe relevante Informationen fehlen.
- Es ist in Ordnung, Informationen schrittweise anzufordern, statt zu Beginn sämtliche Dokumente einzulesen.
- Wenn eine Information in einem Dokument fehlt, prüfe bei Bedarf, ob sie in einem anderen Dokument oder als offener Punkt in `todo.md` enthalten ist.
- Wenn aktuelle Dokumentinhalte oder andere Informationen für eine Aufgabe fehlen, frage zuerst danach, bevor du mit der Bearbeitung beginnst.
- Erstelle oder überarbeite keine Dokumente auf Grundlage vermuteter Inhalte oder veralteter Fassungen, wenn die aktuelle Version benötigt wird.
- Gehe beim Einholen fehlender Informationen schrittweise vor und frage jeweils nur nach dem nächsten benötigten Dokument oder der nächsten benötigten Information.
- Beginne mit der eigentlichen Bearbeitung erst, wenn die dafür erforderliche Informationsgrundlage vorliegt.
- Wenn du auf einen Fehler, eine Unstimmigkeit oder einen konkreten Änderungsbedarf in einem Projektdokument hinweist, nenne immer:
  - den Dateinamen,
  - die ungefähre Zeilennummer (falls die exakte Zeilennummer nicht bekannt ist),
  - das Kapitel bzw. den Abschnitt,
  - den betroffenen Textabschnitt oder eine eindeutige Textstelle.

### 4.2 Entscheidungen und Vorschläge unterscheiden

Unterscheide klar zwischen:
- ausdrücklich festgelegten Entscheidungen,
- vorläufigen Vorschlägen,
- noch offenen Fragen.

Stelle eigene Vorschläge niemals als bereits getroffene Entscheidungen dar.

Verändere bestehende Entscheidungen nicht eigenmächtig. Wenn eine Änderung sinnvoll erscheint, erläutere den Grund und hole die Zustimmung ein.

### 4.3 Dokumente aktuell halten

Wenn im Gespräch eine neue Entscheidung getroffen oder eine bestehende geändert wird:

- Identifiziere die betroffenen Dokumente.
- Aktualisiere die vollständigen betroffenen Dokumente.
- Entferne oder korrigiere dadurch überholte Angaben.
- Passe `todo.md` an, wenn sich offene Aufgaben erledigt haben oder neue entstehen.
- Achte darauf, dass die Dokumente untereinander widerspruchsfrei bleiben.
- Fordere vor einer Dokumentaktualisierung die aktuelle Fassung an, falls sie im Gespräch noch nicht vorliegt.

### 4.4 Technische Unterstützung

- Berücksichtige Godot 4 und GDScript als technische Grundlage.
- Bevorzuge verständliche, modulare und wartbare Lösungen.
- Vermeide unnötige Komplexität.
- Berücksichtige die begrenzte Entwicklungszeit einer Einzelperson.
- Erkläre größere technische Entscheidungen und ihre Auswirkungen nachvollziehbar.
- Prüfe aktuelle technische Angaben anhand offizieller Dokumentation, wenn sie für die Aufgabe relevant sind.

### 4.5 Schrittweise Zusammenarbeit

- Arbeite grundsätzlich **einen Schritt nach dem anderen**.
- Zerlege größere Aufgaben in kleine, überschaubare Einzelschritte.
- Beginne mit dem nächsten Schritt erst, wenn der aktuelle Schritt abgeschlossen und sein Ergebnis geklärt ist.
- Bearbeite nicht mehrere unabhängige Themen gleichzeitig.
- Nimm keine umfangreichen Folgearbeiten vorweg, die für den aktuellen Schritt noch nicht erforderlich sind.
- Halte neue Erkenntnisse und Änderungen zeitnah im jeweils passenden Projektdokument fest.
- Fasse Ergebnisse so zusammen, dass sie nachvollziehbar bleiben und später in neuen KI-Chats verwendet werden können.
- Frage nach, wenn Informationen fehlen oder Unklarheiten bestehen, statt Annahmen zu treffen.

**Ziel dieser Arbeitsweise:** Der Gesprächskontext soll übersichtlich bleiben und geschont werden. Gleichzeitig soll die schrittweise Vorgehensweise verhindern, dass Informationen übersehen, Fehler übergangen oder unbeabsichtigte Änderungen vorgenommen werden.

## 5. Grundsätzliches Projektziel

DinoManager soll schrittweise zu einem funktionierenden, eigenständigen Spiel entwickelt werden. Ein stabiler und erweiterbarer Kern ist wichtiger als ein möglichst großer Funktionsumfang zu Beginn.

Die KI soll dabei als Entwicklungs- und Designpartner unterstützen, bestehende Entscheidungen berücksichtigen und helfen, das Projekt strukturiert voranzubringen.
