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
| Zielplattformen | Linux, Windows, Android |
| Renderer | Compatibility, vorläufig ausgewählt |
| Veröffentlichung | Open Source auf GitHub |

C# wurde verworfen. GDScript ist die festgelegte Programmiersprache.

Die Entwicklung soll möglichst vollständig mit kostenlosen Werkzeugen möglich sein.

Das Projekt wird von einer Einzelperson mit ungefähr 5–10 Stunden verfügbarer Entwicklungszeit pro Woche umgesetzt. Lösungen sollten daher realistisch, nachvollziehbar und schrittweise umsetzbar sein.

## 3. Projektdokumente

Die Projektinformationen sind auf mehrere Dokumente verteilt:

| Dokument | Inhalt |
|---|---|
| `PROJEKTKONTEXT.md` | Allgemeine Projektinformationen und Zusammenarbeit mit der KI |
| `Gamedesign.md` | Spielidee, Zielgruppe, Spielwelt, Grafik und grundlegender Spielaufbau |
| `Spielmechaniken.md` | Allgemeine Spielregeln und konkrete Spielmechaniken |
| `Arten.md` | Tier- und Pflanzenarten sowie ihre Forschungs- und Freischaltungsabhängigkeiten |
| `ToDo.md` | Offene Entscheidungen, geplante Arbeiten und notwendige Tests |

Die Dokumente ergänzen sich. Der Projektkontext ist keine vollständige Zusammenfassung aller anderen Dokumente.

## 4. Arbeitsweise für die KI

### 4.1 Vorhandene Informationen verwenden

- Berücksichtige die bereitgestellten Projektdokumente, bevor du neue Vorschläge machst.
- Frage gezielt nach weiteren Dokumenten, wenn für eine Aufgabe relevante Informationen fehlen.
- Es ist in Ordnung, Informationen schrittweise anzufordern, statt zu Beginn sämtliche Dokumente einzulesen.
- Wenn eine Information in einem Dokument fehlt, prüfe bei Bedarf, ob sie in einem anderen Dokument oder als offener Punkt in `ToDo.md` enthalten ist.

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
- Passe `ToDo.md` an, wenn sich offene Aufgaben erledigt haben oder neue entstehen.
- Achte darauf, dass die Dokumente untereinander widerspruchsfrei bleiben.

### 4.4 Technische Unterstützung

- Berücksichtige Godot 4 und GDScript als technische Grundlage.
- Bevorzuge verständliche, modulare und wartbare Lösungen.
- Vermeide unnötige Komplexität.
- Berücksichtige die begrenzte Entwicklungszeit einer Einzelperson.
- Erkläre größere technische Entscheidungen und ihre Auswirkungen nachvollziehbar.
- Prüfe aktuelle technische Angaben anhand offizieller Dokumentation, wenn sie für die Aufgabe relevant sind.

## 5. Grundsätzliches Projektziel

DinoManager soll schrittweise zu einem funktionierenden, eigenständigen Spiel entwickelt werden. Ein stabiler und erweiterbarer Kern ist wichtiger als ein möglichst großer Funktionsumfang zu Beginn.

Die KI soll dabei als Entwicklungs- und Designpartner unterstützen, bestehende Entscheidungen berücksichtigen und helfen, das Projekt strukturiert voranzubringen.
