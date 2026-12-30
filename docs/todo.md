# DinoManager - ToDo

Dieses Dokument enthaelt offene Entscheidungen, Implementierungsaufgaben und Balance-Tests. Bereits festgelegte Regeln werden nicht erneut als offene Designfragen behandelt.

## 1. Projektgrundlage und Technik

- [x] GitHub-Repository erstellen und lokal einrichten.
- [x] Repository-Grundstruktur mit `docs/` und `dino-manager/` anlegen.
- [x] Godot-Projekt im Unterverzeichnis `dino-manager/` ablegen.
- [x] Godot-Projektordnerstruktur anlegen.
- [x] Godot-spezifische `.gitignore` pruefen.
- [x] `.idea/` in der `.gitignore` des Repository-Roots ergaenzen.
- [x] Bereits versionierte Rider-Einstellungen aus dem Git-Index entfernen.
- [x] Bereinigung der Rider-Einstellungen committen.
- [x] Godot-Projektstruktur dokumentieren.
- [ ] GDScript-Codekonventionen finalisieren und in `docs/CODEKONVENTIONEN.md` dokumentieren.
- [ ] Zweier-Einrueckung in Rider und Godot anhand der ersten GDScript-Dateien testen.
- [ ] `.editorconfig` pruefen und vereinheitlichen.
- [ ] `.editorconfig` an die festgelegten ASCII- und Formatierungsregeln anpassen.
- [ ] Pruefen, ob `.editorconfig` im Repository-Root liegen soll.
- [ ] GitHub-Standard-README durch eine aussagekraeftige Projekt-README ersetzen.
- [ ] Inhaltsstruktur und Inhalt der README festlegen.
- [ ] Vorhandene Projektdokumente auf ASCII-Schreibweise umstellen.
- [ ] Renderer Compatibility auf den vorgesehenen Zielgeraeten testen.
- [x] `rahmenbedingungen.md` um den aktuellen Teststand (S24-Start, geaenderte Skalierung) ergaenzen.
- [ ] `dino-manager/builds/` in die `.gitignore` eintragen (Projektdokumentation ist bereits in `projektstruktur.md` ergaenzt).
- [ ] `test.gd` und `test.gd.uid` im Projektstamm entfernen, sobald das Projekt einen Grundstein hat.
- [ ] Jolt Physics in den Projekteinstellungen vorerst belassen (fuer 2D nicht benoetigt, spaeter pruefen).

### Android-Export und Entwicklungsumgebung

- [x] Godot 4.8 als ausfuehrbare Linux-Binaerdatei installieren.
- [x] OpenJDK 21 installieren und Java sowie javac ueberpruefen.
- [x] Android SDK einrichten.
- [x] Android SDK Platform 36 installieren.
- [x] Android SDK Build Tools 36.0.0 und 36.1.0 installieren.
- [x] Android SDK Command-line Tools installieren.
- [x] Android SDK Platform Tools installieren.
- [x] Android NDK 29.0.14206865 installieren.
- [x] CMake 3.22.1 installieren.
- [x] Android Debug Bridge (ADB) ueberpruefen.
- [x] Vorhandene ADB-Installationen und die ueber den PATH verwendete Version ermitteln.
- [x] Entscheidung treffen, die beiden ADB-Installationen unveraendert zu belassen.
- [x] Android-Debug-Keystore ueberpruefen.
- [x] Android-Exportprofil in Godot anlegen.
- [x] App-Name, Paketname und Versionsangaben im Exportprofil eintragen.
- [x] Erste Android-Debug-APK erstellen.
- [x] Samsung Galaxy S10 ueber ADB erkennen.
- [x] Android-Debug-APK auf dem Samsung Galaxy S10 installieren.
- [x] Godot-Exportvorlagen ueberpruefen und deren Einrichtung bestaetigen.
- [x] Android-Java-SDK- und Android-SDK-Pfade in Godot ueberpruefen.
- [x] Android-Exportprofil und grundlegende Exportfunktion ueberpruefen.
- [x] Fehlerursache beim Start der App auf dem Samsung Galaxy S10 ermitteln.
- [x] Hauptszene erstellen und in den Projekteinstellungen als Hauptszene festlegen.
- [x] Erneut eine Android-Debug-APK erstellen und den erfolgreichen App-Start auf dem Samsung Galaxy S10 ueberpruefen.
- [x] Android-Export und App-Start auf dem Samsung Galaxy S24 testen.
- [ ] Android-Mindestversion 7.0 und OpenGL-ES-3.0-Unterstuetzung bei Export und Tests beruecksichtigen.

### Weitere Plattformen und Grundfunktionen

- [ ] Windows-Build testen.
- [ ] Linux-Build testen.
- [ ] Speichersystem ueber `user://` implementieren.
- [ ] Speichern und Laden auf allen Zielplattformen testen.

### Skalierung und Bildschirmdarstellung

- [x] Godot-Projekt entsprechend der festgelegten Skalierungsstrategie konfigurieren (TD-002, ueberarbeitet):
  - Stretch-Modus `canvas_items`
  - Aspect-Einstellung `expand`
  - Nearest-Filterung
  - Basisaufloesung 1280 x 720
  - Ganzzahlige Skalierung entfaellt, da sie schwarze Raender erzeugt
- [ ] Erste Spielszene mit unterschiedlichen Bildschirmgroessen und Seitenverhaeltnissen testen (bisher auf Samsung Galaxy S10 und S24 ohne schwarze Raender geprueft; weitere Formate offen).
- [ ] Responsive UI auf Desktop und Android testen.
- [ ] Lesbarkeit von Texten und Bedienbarkeit von UI-Elementen auf unterschiedlichen Bildschirmgroessen pruefen.
- [ ] Schriftgroessen der Testszene auf weiteren Geraeten und Desktop pruefen (Begruessung aktuell Schriftgroesse 48).
- [ ] Pruefen, ob die UI getrennt von der niedrig aufgeloesten Spielwelt dargestellt werden muss.
- [ ] Geeignete interne Aufloesung anhand erster Prototypen festlegen.

### Debug-Export

- [ ] In einer fruehen Entwicklungsphase eine einfache Funktion zum Exportieren von Debuginformationen implementieren.
- [ ] Spielversion und Godot-Version exportieren.
- [ ] Betriebssystem und Betriebssystemversion erfassen.
- [ ] Geraetemodell und Geraetearchitektur erfassen, soweit verfuegbar.
- [ ] Verwendeten Renderer erfassen.
- [ ] Grafiktreiber- und Grafik-API-Informationen erfassen, soweit verfuegbar.
- [ ] Bildschirmaufloesung und Pixeldichte erfassen, soweit verfuegbar.
- [ ] Relevante Laufzeitfehler und Warnungen aufnehmen.
- [ ] Zeitstempel des Exports aufnehmen.
- [ ] Exportformat festlegen und implementieren (Textdatei oder JSON).
- [ ] Speicherort und Bedienung der Exportfunktion festlegen.
- [ ] Sicherstellen, dass keine vertraulichen oder personenbezogenen Daten exportiert werden.
- [ ] Sicherstellen, dass Spielstaende nicht automatisch Bestandteil des Debug-Exports sind.

### Android-Kompatibilitaet

- [ ] Installierte Android-Version des Samsung Galaxy S24 dokumentieren.
- [ ] Installierte Android-Version des Samsung Galaxy S10 dokumentieren.
- [ ] Genaue Hardwarevariante des Samsung Galaxy S10 dokumentieren.
- [x] Samsung Galaxy S10 ueber ADB erkennen.
- [x] Android-Debug-APK auf dem Samsung Galaxy S10 installieren.
- [x] Ursache fuer den fehlgeschlagenen App-Start auf dem Samsung Galaxy S10 ermitteln: Es ist noch keine Hauptszene festgelegt.
- [x] Hauptszene erstellen und festlegen.
- [x] App-Start auf dem Samsung Galaxy S10 erfolgreich testen.
- [x] Android-Export auf dem Samsung Galaxy S24 testen.
- [x] App-Start auf dem Samsung Galaxy S24 erfolgreich testen.
- [ ] Darstellung und Bedienbarkeit auf beiden Android-Testgeraeten pruefen.
- [ ] Kompatibilitaet mit Android 7.0 und OpenGL ES 3.0 ueberpruefen.

## 2. Parkuebersicht und Gebaeude

- [ ] Festes Parklayout als erste spielbare Uebersicht entwerfen.
- [ ] Positionen der fuenf Gebaeudetypen festlegen.
- [ ] Positionen und Darstellung der Gehege festlegen.
- [ ] Wege und freie Flaechen in die Parkuebersicht integrieren.
- [ ] Klickbare Gebaeudeoberflaechen implementieren.
- [ ] Gebaeudeverwaltung mit Mitarbeiterliste und Taetigkeitsauswahl umsetzen.
- [ ] Gebaeudestufen technisch auf zehn Stufen auslegen.
- [ ] Sichtbare Vergroesserung bei Gebaeudestufe 2 und 10 gestalten.
- [ ] Festlegen, welche weiteren Stufen sichtbare Erweiterungen erhalten.
- [ ] Ausbaukosten fuer jeden Gebaeudetyp und jede Stufe festlegen.
- [ ] Ausbauvoraussetzungen der Parkflaeche definieren.
- [ ] Gastronomie-Freischaltung testen: alle anderen vier Gebaeude mindestens Stufe 2.
- [ ] Pruefen, ob die maximale Mitarbeiterzahl an die Verwaltungsstufe gekoppelt werden soll.

## 3. Mitarbeiterverwaltung

- [ ] Mitarbeiterdatenmodell implementieren.
- [ ] Allgemeines Mitarbeiterlevel implementieren.
- [ ] Taetigkeitsbezogene Faehigkeiten implementieren.
- [ ] Erfahrungspunkte und Levelaufstiege implementieren.
- [ ] Taetigkeitsauswahl innerhalb eines Gebaeudes umsetzen.
- [ ] Sicherstellen, dass nur die Faehigkeit der ausgewaehlten Taetigkeit Erfahrung erhaelt.
- [ ] Mitarbeiterfreigabe implementieren.
- [ ] Zuweisung zu einem neuen Gebaeude nach Freigabe implementieren.
- [ ] Personalbindung pro Gebaeude implementieren.
- [ ] Freigabe beliebiger Mitarbeiter ermoeglichen, solange die Personalbindung erfuellt bleibt.
- [ ] Kranke Mitarbeiter von Freigabe und Zuweisung ausschliessen.
- [ ] Ausbaubedingung N + 2 gesunde Mitarbeiter beim Druecken der Ausbauschaltflaeche implementieren.
- [ ] Nach erfolgreichem Ausbau die normale Personalbindung N anwenden.
- [ ] Einstellungskosten und moegliche Einstellungslimits balancieren.
- [ ] Sicherstellen, dass spaetere Aenderungen an Personalbindungen bestehende Spielstaende nicht unspielbar machen.

## 4. Krankheit und Prävention

- [ ] Krankheitspruefung einmal pro Spielstunde implementieren.
- [ ] Parkweite Grundwahrscheinlichkeit von 3 % implementieren.
- [ ] Geeignete Mitarbeiter anhand der Regel N + 3 gesunde Mitarbeiter im jeweiligen Gebaeude ermitteln.
- [ ] Einen Mitarbeiter gleichverteilt aus der geeigneten Liste auswaehlen.
- [ ] Hoechstens eine Neuerkrankung pro Spielstundenpruefung zulassen.
- [ ] Erkrankungsdauer von vier Spielstunden implementieren.
- [ ] Anzeige "Krank" und ausgegraute Darstellung implementieren.
- [ ] Arbeitspausen waehrend der Erkrankung umsetzen.
- [ ] Forschungsunterbrechung bei Erkrankung des Forschers umsetzen.
- [ ] Krankheitsprävention als Faehigkeit implementieren.
- [ ] Formel fuer den Einfluss der Krankheitsprävention und des allgemeinen Mitarbeiterlevels festlegen.
- [ ] Zielwert testen: 0,3 % parkweite Krankheitswahrscheinlichkeit bei maximal entwickelten Mitarbeitern der Pflegestation.
- [ ] Krankheit und Personalbindung bei mehreren Gebaeuden gleichzeitig testen.

## 5. Fähigkeiten und Erfahrung

- [ ] Faehigkeiten den Gebaeuden und Taetigkeiten zuordnen.
- [ ] Freischaltung besonderer Faehigkeiten ueber das allgemeine Mitarbeiterlevel festlegen.
- [ ] XP-Kurve fuer alle Faehigkeiten festlegen.
- [ ] Zielzeit fuer Level 1 auf 2 und Level 2 auf 3 testen: jeweils nur wenige Minuten.
- [ ] Zielzeit fuer Level 9 auf 10 testen: ungefaehr drei reale Tage durchgehender Taetigkeit.
- [ ] Pruefen, ob die XP-Kurve fuer alle Faehigkeiten identisch sein soll.
- [ ] Aggregation von Mitarbeiterfaehigkeiten pro Gebaeude definieren.
- [ ] Sicherstellen, dass Mitarbeiter nur fuer ihre tatsaechlich ausgefuehrte Taetigkeit Erfahrung erhalten.

## 6. Pflegestation und Sauberkeit

- [ ] Automatische Reinigungsarbeit der Mitarbeiter implementieren, die fuer die Personalbindung der Pflegestation benoetigt werden.
- [ ] Erfahrung fuer diese automatische Reinigungsarbeit vergeben.
- [ ] Zusaetzlichen Mitarbeitern der Pflegestation frei waehlbare Taetigkeiten ermoeglichen.
- [ ] Zusaetzliche Reinigungsarbeit als auswaehlbare Taetigkeit implementieren.
- [ ] Sauberkeitswert zwischen 0 % und 100 % implementieren.
- [ ] Startwert 50 % setzen.
- [ ] Kritischen Wert 5 % setzen.
- [ ] Besucherblockade bei kritischer Sauberkeit implementieren.
- [ ] Vorlaeufige Reinigungsformel prototypisch umsetzen: `1 + 0,1 x (Reinigungslevel - 1)`.
- [ ] Vorlaeufigen Reinigungsbedarf `Personalbindung + 0,5` testen.
- [ ] Sauberkeitsverlauf bei unterschiedlichen Parkgroessen testen.
- [ ] Sauberkeitsverlauf bei unterschiedlichen Personalbindungen testen.
- [ ] Pruefen, wie sich unterschiedliche Reinigungslevel auf die Sauberkeit auswirken.
- [ ] Sicherstellen, dass N + 1 Mitarbeiter auf niedrigstem Reinigungslevel die Sauberkeit erhoehen.
- [ ] Pruefen, dass N Mitarbeiter mit maximalem Reinigungslevel die Sauberkeit erhoehen koennen.
- [ ] Kritische Situation ohne Besuchereinnahmen und Moeglichkeiten zur Erholung untersuchen.

## 7. Besucher und Wirtschaft

- [ ] Besuchereintritt nur bei gesundem Mitarbeiter in der Verwaltung implementieren.
- [ ] Besucherzahl abhaengig von der Anzahl gesunder Verwaltungsmitarbeiter berechnen.
- [ ] Sauberkeit als zweite Eintrittsvoraussetzung implementieren.
- [ ] Eintrittspreis als Wert pro Eintrittsvorgang umsetzen.
- [ ] Eintrittspreiserhoehung um 1 Gold je freigeschalteter Tierart implementieren.
- [ ] Eintrittspreiserhoehung um 1 Gold je freigeschalteter Pflanzenart implementieren.
- [ ] Gastronomiebonus auf den Eintrittspreis festlegen.
- [ ] Keine separaten Einnahmen aus Speisen oder Getraenken implementieren.
- [ ] Besucherstatistik fuer die letzten 24 Spielstunden umsetzen.
- [ ] Gesamtbesucherzahl und Gesamteinnahmen anzeigen.
- [ ] Startwert von 100 Besuchern pro Spielstunde mit einem Verwaltungsmitarbeiter testen.
- [ ] Erste Spielminuten und den Zeitpunkt der zweiten Mitarbeitereinstellung testen.
- [ ] Wirtschaft so balancieren, dass keine dauerhafte Sackgasse durch Ausgaben entsteht.

## 8. Forschung und Arten

- [ ] Arten- und Forschungsdaten aus `arten.md` als Datenstruktur umsetzen.
- [ ] Jede Art als eigenstaendiges Forschungsprojekt implementieren.
- [ ] Mehrere parallele Forschungsprojekte ermoeglichen.
- [ ] Genau einen Mitarbeiter pro Forschungsprojekt voraussetzen.
- [ ] Alle Anforderungen eines Projekts beim selben Mitarbeiter pruefen.
- [ ] Parkstufenanforderung getrennt von Mitarbeiteranforderungen pruefen.
- [ ] Forschungsdauer und Goldkosten pro Art festlegen.
- [ ] Konkrete DNA-, Palaeontologie-, Tierpflege-, Botanik- und Mitarbeiterlevel pro Art festlegen.
- [ ] Forschungsprojekt bei Krankheit des Forschers pausieren.
- [ ] Nach Abschluss einer Forschung keinen automatischen Folgeauftrag starten.
- [ ] Forschungssuebersicht und laufende Projekte darstellen.
- [ ] Forschungswarteschlange als moegliche spaetere Erweiterung dokumentieren.

## 9. Arten, Gehege und Treibhäuser

- [ ] Artenliste aus `arten.md` fachlich ueberpruefen.
- [ ] Geologische Zuordnung der Tierarten ueberpruefen.
- [ ] Geologische Zuordnung der Pflanzenarten ueberpruefen.
- [ ] Pruefen, ob die doppelte Verwendung von Nilssonia beibehalten wird.
- [ ] Forschungsanforderungen fuer alle 60 Arten festlegen.
- [ ] Gehegekapazitaeten festlegen.
- [ ] Treibhauskapazitaeten festlegen.
- [ ] Pflanzenpraeferenzen der Pflanzenfresser festlegen.
- [ ] Mindestens drei geeignete Pflanzen pro Pflanzenfresserart als Planungsziel ueberpruefen.
- [ ] Versorgungskapazitaet der Pflegestation fuer bis zu zwei Pflanzenfresser definieren und testen. Dabei handelt es sich um eine allgemeine Versorgungskapazitaet, nicht um zwei festgelegte Arten.
- [ ] Klaeren, wie die Startversorgung der Pflegestation ohne vorherige Pflanzenforschung und ohne regulaeres Treibhaus funktioniert.
- [ ] Die Startversorgung mit der Regel abstimmen, dass fuer die DNA-Freischaltung eines Pflanzenfressers zuvor dessen benoetigte Pflanzen erforscht und im passenden Treibhaus angebaut werden muessen.
- [ ] Sicherstellen, dass der Spieler zu Spielbeginn ohne Pflanzenforschung und regulaeres Treibhaus einen ersten Dinosaurier halten und Gaeste im Park empfangen kann.
- [ ] Freischaltung der zehn Gehege und fuenf regulaeren Treibhaeuser anhand der Parkstufen testen.
- [ ] Sicherstellen, dass Arten nicht vor Freischaltung ihrer passenden Unterbringung erforscht werden koennen.

## 10. Erfolge und langfristiger Fortschritt

- [ ] Erfolge und Meilensteine als eigenes System implementieren.
- [ ] Erfolgsuebersicht gestalten.
- [ ] Erfolge fuer erforschte Arten definieren.
- [ ] Erfolge fuer Pflanzenforschung definieren.
- [ ] Erfolge fuer Mitarbeiterlevel definieren.
- [ ] Erfolge fuer Besucherzahlen und Einnahmen definieren.
- [ ] Pruefen, welche spaeteren Belohnungen oder Freischaltungen durch Erfolge sinnvoll waeren.
- [ ] Fuer die erste Version keine spielmechanischen Belohnungen durch Erfolge voraussetzen.

## 11. Benutzeroberfläche und Darstellung

- [ ] Parkuebersicht gestalten.
- [ ] Gebaeudeverwaltung gestalten.
- [ ] Mitarbeiteruebersicht gestalten.
- [ ] Taetigkeitsauswahl gestalten.
- [ ] Forschungssuebersicht gestalten.
- [ ] Artenuebersicht gestalten.
- [ ] Erfolgsuebersicht gestalten.
- [ ] Besucher- und Wirtschaftsstatistiken gestalten.
- [ ] Einheitliche Pixel-Art-Stilreferenz erstellen.
- [ ] Farbpalette, Perspektive und Beleuchtung verbindlich festlegen.
- [ ] Platzhaltergrafiken fuer den ersten Prototyp erstellen.
- [ ] Tier- und Pflanzensprites schrittweise durch finale Grafiken ersetzen.
- [ ] Responsive Layouts fuer unterschiedliche Desktop-Aufloesungen und Seitenverhaeltnisse testen.
- [ ] Responsive Layouts fuer unterschiedliche Android-Aufloesungen und Seitenverhaeltnisse testen.
- [ ] Touchbedienbarkeit und ausreichende Groesse der UI-Elemente auf Android testen.
- [ ] Lesbarkeit der UI bei unterschiedlichen Darstellungs- und Skalierungsbedingungen pruefen.

## 12. Offline-Fortschritt und Tests

- [ ] Zeitberechnung zentral implementieren.
- [ ] Offline-Fortschritt bis maximal 24 reale Stunden implementieren.
- [ ] Aktive und offline berechnete Zeit mit identischer Ereignisreihenfolge verarbeiten.
- [ ] Krankheit waehrend des Offline-Fortschritts testen.
- [ ] Forschung waehrend des Offline-Fortschritts testen.
- [ ] Sauberkeit und Besucher waehrend des Offline-Fortschritts testen.
- [ ] Mitarbeitererfahrung waehrend des Offline-Fortschritts testen.
- [ ] Grenzfaelle bei gleichzeitigem Krankheitsende, Forschung und Besucherberechnung testen.

## 13. Erster spielbarer Prototyp

- [ ] Parkuebersicht mit den fuenf Gebaeudetypen als Platzhalter erstellen.
- [ ] Gebaeude anklickbar machen.
- [ ] Mitarbeiter einstellen und zuweisen.
- [ ] Personalbindung und Freigabe implementieren.
- [ ] Erste Forschung implementieren.
- [ ] Plateosaurus als erste freischaltbare Art einbinden.
- [ ] Verwaltung und Besuchereintritt implementieren.
- [ ] Eintrittseinnahmen implementieren.
- [ ] Sauberkeitswert und Pflegestation implementieren.
- [ ] Speichern und Laden implementieren.
- [ ] Erste Offline-Berechnung implementieren.
- [ ] Den vollstaendigen ersten Spielfortschritt vom Start bis zur Einstellung des zweiten Mitarbeiters testen.
- [ ] Spielstart ohne erforschte Pflanzen und ohne regulaeres Treibhaus testen: Pflegestation versorgt bis zu zwei Pflanzenfresser, sodass der erste Dinosaurier gehalten und der Park fuer Gaeste geoeffnet werden kann.
