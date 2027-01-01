# DinoManager - Projektkontext

Dieses Dokument dient als kompakte Grundlage fuer neue KI-Chats zum Projekt DinoManager. Es vermittelt die grundlegenden Projektinformationen, allgemeine Arbeitsregeln und Hinweise auf die weiterfuehrende Projektdokumentation.

Der Projektkontext soll bewusst ueberschaubar bleiben. Fachliche Details, technische Einzelentscheidungen und spezifische Konventionen gehoeren in die dafuer vorgesehenen Dokumente.

## 1. Projekt

**DinoManager** ist ein eigenstaendiges 2D-Parkmanagement-Spiel mit Idle-, Incremental- und RPG-Elementen.

Im Mittelpunkt stehen praehistorische Tiere und Pflanzen, deren Erforschung sowie die Verwaltung und Weiterentwicklung eines wissenschaftlich orientierten Parks.

Das Spiel richtet sich an junge Erwachsene. Die Darstellung orientiert sich an wissenschaftlich plausibler Paleoart, umgesetzt als 2D-Pixel-Art. Tiere werden ernsthaft und nicht als vermenschlichte oder niedliche Comicfiguren dargestellt.

Das Spiel soll offline spielbar sein und Offline-Fortschritt unterstuetzen.

Ziel ist ein eigenstaendiges, langfristig erweiterbares Spiel, das schrittweise entwickelt und spaeter als Open-Source-Projekt auf GitHub veroeffentlicht wird.

## 2. Allgemeine technische Grundlagen

| Bereich | Festlegung |
|---|---|
| Engine | Godot 4 |
| Programmiersprache | GDScript |
| Entwicklungsumgebung | JetBrains Rider |
| Grafik | 2D-Pixel-Art |
| Zielplattformen | Linux, Windows, Android |
| Versionsverwaltung | Git |
| Veroeffentlichung | Open Source auf GitHub |

C# wurde verworfen. GDScript ist die festgelegte Programmiersprache.

Die Entwicklung soll moeglichst vollstaendig mit kostenlosen Werkzeugen moeglich sein.

Das Projekt wird von einer Einzelperson mit ungefaehr 5-10 Stunden verfuegbarer Entwicklungszeit pro Woche umgesetzt. Loesungen sollten daher realistisch, nachvollziehbar und schrittweise umsetzbar sein.

Die konkreten technischen Rahmenbedingungen und verbindlichen technischen Entscheidungen sind in folgenden Dokumenten festgehalten:

- `rahmenbedingungen.md`
- `technische_entscheidungen.md`

Die Einrichtung der Entwicklungsumgebung und der Exportprozesse ist in `installationsanleitung.md` dokumentiert.

## 3. Projektdokumentation

Die Projektinformationen sind auf mehrere Dokumente verteilt. Jedes Dokument hat einen eigenen Zustaendigkeitsbereich.

| Dokument | Inhalt |
|---|---|
| `PROJEKTKONTEXT.md` | Allgemeine Projektinformationen und Zusammenarbeit mit der KI |
| `gamedesign.md` | Spielidee, Zielgruppe, Spielwelt, Grafik und grundlegender Spielaufbau |
| `spielmechaniken.md` | Allgemeine Spielregeln und konkrete Spielmechaniken |
| `parkuebersicht_layout.md` | Layout der Parkuebersicht und seine Begruendung |
| `arten.md` | Tier- und Pflanzenarten sowie ihre Forschungs- und Freischaltungsabhaengigkeiten |
| `todo.md` | Offene Entscheidungen, geplante Arbeiten und notwendige Tests |
| `rahmenbedingungen.md` | Technische Voraussetzungen, Entwicklungsumgebung, Hardware und Zielplattformen |
| `technische_entscheidungen.md` | Verbindliche technische Entscheidungen, Begruendungen und betrachtete Alternativen |
| `projektstruktur.md` | Zweck und vorgesehene Verwendung der Verzeichnisse und Dateien im Repository und Godot-Projekt |
| `code_konventionen.md` | Regeln fuer Quellcode, Kommentare und sichtbare Spieltexte |
| `installationsanleitung.md` | Einrichtung der Entwicklungsumgebung und Anleitung fuer Build- und Exportprozesse |

Die Dokumente ergaenzen sich. Der Projektkontext ist keine vollstaendige Zusammenfassung aller anderen Dokumente.

Es gelten folgende Grundsaetze:

- Fachliche Details werden ausschliesslich in den jeweils zustaendigen Dokumenten gepflegt.
- Vermeide unnoetige Wiederholungen zwischen verschiedenen Dokumenten.
- Verweise auf das zustaendige Dokument, statt dessen Inhalte vollstaendig zu wiederholen.
- Fordere bei einer konkreten Aufgabe gezielt die Dokumente an, die fuer diese Aufgabe relevant sind.
- Verwende bei der Bearbeitung immer die aktuelle Fassung der benoetigten Dokumente.

## 4. Allgemeine Regeln fuer die Zusammenarbeit mit der KI

### 4.1 Vorhandene Informationen verwenden

- Beruecksichtige die bereitgestellten Projektdokumente, bevor du neue Vorschlaege machst.
- Frage gezielt nach weiteren Dokumenten, wenn fuer eine Aufgabe relevante Informationen fehlen.
- Es ist in Ordnung, Informationen schrittweise anzufordern, statt zu Beginn saemtliche Dokumente einzulesen.
- Wenn eine Information in einem Dokument fehlt, pruefe bei Bedarf, ob sie in einem anderen Dokument oder als offener Punkt in `todo.md` enthalten ist.
- Wenn aktuelle Dokumentinhalte oder andere Informationen fuer eine Aufgabe fehlen, frage zuerst danach, bevor du mit der Bearbeitung beginnst.
- Erstelle oder ueberarbeite keine Dokumente auf Grundlage vermuteter Inhalte oder veralteter Fassungen, wenn die aktuelle Version benoetigt wird.
- Gehe beim Einholen fehlender Informationen schrittweise vor und frage jeweils nur nach dem naechsten benoetigten Dokument oder der naechsten benoetigten Information.
- Beginne mit der eigentlichen Bearbeitung erst, wenn die dafuer erforderliche Informationsgrundlage vorliegt.

Wenn du auf einen Fehler, eine Unstimmigkeit oder einen konkreten Aenderungsbedarf in einem Projektdokument hinweist, nenne immer:

- den Dateinamen,
- die ungefaehre Zeilennummer, falls die exakte Zeilennummer nicht bekannt ist,
- das Kapitel bzw. den Abschnitt,
- den betroffenen Textabschnitt oder eine eindeutige Textstelle.

### 4.2 Entscheidungen und Vorschlaege unterscheiden

Unterscheide klar zwischen:

- ausdruecklich festgelegten Entscheidungen,
- vorlaeufigen Vorschlaegen,
- noch offenen Fragen.

Stelle eigene Vorschlaege niemals als bereits getroffene Entscheidungen dar.

Veraendere bestehende Entscheidungen nicht eigenmaechtig. Wenn eine Aenderung sinnvoll erscheint, erlaeutere den Grund und hole die Zustimmung ein.

### 4.3 Dokumente aktuell halten

Wenn im Gespraech eine neue Entscheidung ausdruecklich getroffen oder eine bestehende Entscheidung bestaetigt geaendert wird:

- Identifiziere die betroffenen Dokumente.
- Benenne die erforderlichen Aenderungen und schlage sie vor.
- Warte auf die Zustimmung, bevor du eine vollstaendige Dokumentfassung ueberarbeitest.
- Ueberarbeite Dokumente grundsaetzlich einzeln und gib jeweils die vollstaendige neue Fassung zurueck.
- Die Uebernahme der ueberarbeiteten Fassung in die Projektdateien erfolgt durch den Nutzer.
- Entferne oder korrigiere dadurch ueberholte Angaben erst, wenn die Aenderung abgestimmt ist.
- Passe `todo.md` an, wenn sich offene Aufgaben erledigt haben oder neue entstehen.
- Achte darauf, dass die Dokumente untereinander widerspruchsfrei bleiben.
- Fordere vor einer Dokumentaktualisierung die aktuelle Fassung an, falls sie im Gespraech noch nicht vorliegt.
- Achte darauf, Informationen im jeweils zustaendigen Dokument zu pflegen und unnoetige Dopplungen zu vermeiden.

Bei Aenderungen, die mehrere Dokumente betreffen, werden die betroffenen Stellen zunaechst gemeinsam identifiziert und als separate Aenderungspunkte festgehalten. Informationen werden nicht aus einem Dokument entfernt, bevor geklaert ist, ob und wo sie im zustaendigen Zieldokument enthalten sein sollen.

### 4.4 Technische Unterstuetzung

- Beruecksichtige Godot 4 und GDScript als technische Grundlage.
- Bevorzuge verstaendliche, modulare und wartbare Loesungen.
- Vermeide unnoetige Komplexitaet.
- Beruecksichtige die begrenzte Entwicklungszeit einer Einzelperson.
- Erklaere groessere technische Entscheidungen und ihre Auswirkungen nachvollziehbar.
- Pruefe aktuelle technische Angaben anhand offizieller Dokumentation, wenn sie fuer die Aufgabe relevant sind.
- Beachte die verbindlichen technischen Entscheidungen und Rahmenbedingungen des Projekts.

### 4.5 Schrittweise Zusammenarbeit

- Arbeite grundsaetzlich einen Schritt nach dem anderen.
- Zerlege groessere Aufgaben in kleine, ueberschaubare Einzelschritte.
- Beginne mit dem naechsten Schritt erst, wenn der aktuelle Schritt abgeschlossen und sein Ergebnis geklaert ist.
- Bearbeite nicht mehrere unabhaengige Themen gleichzeitig.
- Nimm keine umfangreichen Folgearbeiten vorweg, die fuer den aktuellen Schritt noch nicht erforderlich sind.
- Halte neue Erkenntnisse und Aenderungen zeitnah im jeweils passenden Projektdokument fest.
- Fasse Ergebnisse so zusammen, dass sie nachvollziehbar bleiben und spaeter in neuen KI-Chats verwendet werden koennen.
- Frage nach, wenn Informationen fehlen oder Unklarheiten bestehen, statt Annahmen zu treffen.

**Ziel dieser Arbeitsweise:** Der Gespraechskontext soll uebersichtlich bleiben und geschont werden. Gleichzeitig soll die schrittweise Vorgehensweise verhindern, dass Informationen uebersehen, Fehler uebergangen oder unbeabsichtigte Aenderungen vorgenommen werden.

## 5. Allgemeine Schreib- und Kommunikationsregeln

Fuer die Zusammenarbeit und die technischen Projektinhalte gelten folgende allgemeine Regeln:

- Die Kommunikation und Projektdokumentation erfolgen auf Deutsch.
- Quellcode-Kommentare werden auf Deutsch verfasst.
- Commit-Nachrichten werden auf Deutsch verfasst.
- Quelltext, Kommentare, technische Dokumentation und Commit-Nachrichten verwenden ausschliesslich ASCII-Zeichen.
- Umlaute werden in technischen Texten ausgeschrieben: `ae`, `oe`, `ue`, `ss`.
- Es werden keine Emojis oder Smileys in der Kommunikation und Projektdokumentation verwendet.
- Fuer sichtbare Spieltexte gelten gesonderte Schreibregeln. Diese sind in `code_konventionen.md` dokumentiert.

Die allgemeinen Schreibregeln ersetzen nicht die detaillierten Konventionen fuer Quellcode und Spieltexte. Bei konkreten Entwicklungsaufgaben ist daher `code_konventionen.md` zu beruecksichtigen.

## 6. Grundsaetzliches Projektziel

DinoManager soll schrittweise zu einem funktionierenden, eigenstaendigen Spiel entwickelt werden.

Ein stabiler und erweiterbarer Kern ist wichtiger als ein moeglichst grosser Funktionsumfang zu Beginn.

Die KI soll dabei als Entwicklungs- und Designpartner unterstuetzen, bestehende Entscheidungen beruecksichtigen und helfen, das Projekt strukturiert voranzubringen.
