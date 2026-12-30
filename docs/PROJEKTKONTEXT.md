# DinoManager - Projektkontext

Dieses Dokument dient als kompakte Grundlage fuer neue KI-Chats zum
Projekt DinoManager. Es vermittelt die wichtigsten Informationen zum
Projekt und erklaert, wie die weiteren Projektdokumente zu verwenden
sind.

Die konkreten Spielmechaniken und Detailentscheidungen gehoeren nicht
hierher, sondern in die dafuer vorgesehenen Dokumente.

## 1. Projekt

**DinoManager** ist ein eigenstaendiges 2D-Parkmanagement-Spiel mit
Idle-, Incremental- und RPG-Elementen.

Im Mittelpunkt stehen prae-historische Tiere und Pflanzen, deren
Erforschung sowie die Verwaltung und Weiterentwicklung eines
wissenschaftlich orientierten Parks.

Das Spiel richtet sich an junge Erwachsene. Die Darstellung orientiert
sich an wissenschaftlich plausibler Paleoart, umgesetzt als
2D-Pixel-Art. Tiere werden ernsthaft und nicht als vermenschlichte oder
niedliche Comicfiguren dargestellt.

Das Spiel soll offline spielbar sein und Offline-Fortschritt
unterstuetzen.

Ziel ist ein eigenstaendiges, langfristig erweiterbares Spiel, das
schrittweise entwickelt und spaeter als Open-Source-Projekt auf GitHub
veroeffentlicht wird.

## 2. Technische Rahmenbedingungen

  -----------------------------------------------------------------------
  Bereich                             Festlegung
  ----------------------------------- -----------------------------------
  Engine                              Godot 4

  Programmiersprache                  GDScript

  Entwicklungsumgebung                JetBrains Rider

  Grafik                              2D-Pixel-Art

  Renderer                            Compatibility, festgelegt

  Zielplattformen                     Linux, Windows, Android

  Bildschirmdarstellung               Responsives Layout fuer
                                      unterschiedliche Bildschirm- und
                                      Fenstergroessen sowie
                                      Seitenverhaeltnisse; keine fest
                                      vorgeschriebene interne Aufloesung

  Veroeffentlichung                   Open Source auf GitHub
  -----------------------------------------------------------------------

C# wurde verworfen. GDScript ist die festgelegte Programmiersprache.

Die Entwicklung soll moeglichst vollstaendig mit kostenlosen Werkzeugen
moeglich sein.

Das Projekt wird von einer Einzelperson mit ungefaehr 5-10 Stunden
verfuegbarer Entwicklungszeit pro Woche umgesetzt. Loesungen sollten
daher realistisch, nachvollziehbar und schrittweise umsetzbar sein.

Die Benutzeroberflaeche und Darstellung muessen sich an unterschiedliche
Bildschirmgroessen und Seitenverhaeltnisse auf Desktop-PCs und
Android-Geraeten anpassen. Die konkreten Layouts und Darstellungsregeln
werden im Verlauf der Entwicklung festgelegt. Pixelgrafiken sollen
moeglichst scharf und unverzerrt dargestellt werden.

Weitere technische Voraussetzungen und Rahmenbedingungen sind in
`rahmenbedingungen.md` dokumentiert. Die Begruendung wichtiger
technischer Entscheidungen ist in `technische_entscheidungen.md`
festgehalten.

## 3. Projektdokumente

Die Projektinformationen sind auf mehrere Dokumente verteilt:

  -----------------------------------------------------------------------
  Dokument                            Inhalt
  ----------------------------------- -----------------------------------
  `PROJEKTKONTEXT.md`                 Allgemeine Projektinformationen und
                                      Zusammenarbeit mit der KI

  `gamedesign.md`                     Spielidee, Zielgruppe, Spielwelt,
                                      Grafik und grundlegender
                                      Spielaufbau

  `spielmechaniken.md`                Allgemeine Spielregeln und konkrete
                                      Spielmechaniken

  `arten.md`                          Tier- und Pflanzenarten sowie ihre
                                      Forschungs- und
                                      Freischaltungsabhaengigkeiten

  `todo.md`                           Offene Entscheidungen, geplante
                                      Arbeiten und notwendige Tests

  `rahmenbedingungen.md`              Technische Voraussetzungen,
                                      Entwicklungsumgebung, Hardware und
                                      Zielplattformen

  `technische_entscheidungen.md`      Begruendete technische
                                      Entscheidungen und betrachtete
                                      Alternativen

  `projektstruktur.md`                Zweck und vorgesehene Verwendung
                                      der Verzeichnisse und Dateien im
                                      Repository und Godot-Projekt
  -----------------------------------------------------------------------

Die Dokumente ergaenzen sich. Der Projektkontext ist keine vollstaendige
Zusammenfassung aller anderen Dokumente.

## 4. Arbeitsweise fuer die KI

### 4.1 Vorhandene Informationen verwenden

-   Beruecksichtige die bereitgestellten Projektdokumente, bevor du neue
    Vorschlaege machst.
-   Frage gezielt nach weiteren Dokumenten, wenn fuer eine Aufgabe
    relevante Informationen fehlen.
-   Es ist in Ordnung, Informationen schrittweise anzufordern, statt zu
    Beginn saemtliche Dokumente einzulesen.
-   Wenn eine Information in einem Dokument fehlt, pruefe bei Bedarf, ob
    sie in einem anderen Dokument oder als offener Punkt in `todo.md`
    enthalten ist.
-   Wenn aktuelle Dokumentinhalte oder andere Informationen fuer eine
    Aufgabe fehlen, frage zuerst danach, bevor du mit der Bearbeitung
    beginnst.
-   Erstelle oder ueberarbeite keine Dokumente auf Grundlage vermuteter
    Inhalte oder veralteter Fassungen, wenn die aktuelle Version
    benoetigt wird.
-   Gehe beim Einholen fehlender Informationen schrittweise vor und
    frage jeweils nur nach dem naechsten benoetigten Dokument oder der
    naechsten benoetigten Information.
-   Beginne mit der eigentlichen Bearbeitung erst, wenn die dafuer
    erforderliche Informationsgrundlage vorliegt.
-   Wenn du auf einen Fehler, eine Unstimmigkeit oder einen konkreten
    Aenderungsbedarf in einem Projektdokument hinweist, nenne immer:
    -   den Dateinamen,
    -   die ungefaehre Zeilennummer (falls die exakte Zeilennummer nicht
        bekannt ist),
    -   das Kapitel bzw. den Abschnitt,
    -   den betroffenen Textabschnitt oder eine eindeutige Textstelle.

### 4.2 Entscheidungen und Vorschlaege unterscheiden

Unterscheide klar zwischen: - ausdruecklich festgelegten
Entscheidungen, - vorlaeufigen Vorschlaegen, - noch offenen Fragen.

Stelle eigene Vorschlaege niemals als bereits getroffene Entscheidungen
dar.

Veraendere bestehende Entscheidungen nicht eigenmaechtig. Wenn eine
Aenderung sinnvoll erscheint, erlaeutere den Grund und hole die
Zustimmung ein.

### 4.3 Dokumente aktuell halten

Wenn im Gespraech eine neue Entscheidung getroffen oder eine bestehende
geaendert wird:

-   Identifiziere die betroffenen Dokumente.
-   Aktualisiere die vollstaendigen betroffenen Dokumente.
-   Entferne oder korrigiere dadurch ueberholte Angaben.
-   Passe `todo.md` an, wenn sich offene Aufgaben erledigt haben oder
    neue entstehen.
-   Achte darauf, dass die Dokumente untereinander widerspruchsfrei
    bleiben.
-   Fordere vor einer Dokumentaktualisierung die aktuelle Fassung an,
    falls sie im Gespraech noch nicht vorliegt.

### 4.4 Technische Unterstuetzung

-   Beruecksichtige Godot 4 und GDScript als technische Grundlage.
-   Bevorzuge verstaendliche, modulare und wartbare Loesungen.
-   Vermeide unnoetige Komplexitaet.
-   Beruecksichtige die begrenzte Entwicklungszeit einer Einzelperson.
-   Erklaere groessere technische Entscheidungen und ihre Auswirkungen
    nachvollziehbar.
-   Pruefe aktuelle technische Angaben anhand offizieller Dokumentation,
    wenn sie fuer die Aufgabe relevant sind.

## 5. Grundsaetzliches Projektziel

DinoManager soll schrittweise zu einem funktionierenden, eigenstaendigen
Spiel entwickelt werden. Ein stabiler und erweiterbarer Kern ist
wichtiger als ein moeglichst grosser Funktionsumfang zu Beginn.

Die KI soll dabei als Entwicklungs- und Designpartner unterstuetzen,
bestehende Entscheidungen beruecksichtigen und helfen, das Projekt
strukturiert voranzubringen.
