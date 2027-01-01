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
- [x] GDScript-Codekonventionen in `docs/code_konventionen.md` dokumentieren.
- [ ] Zweier-Einrueckung in Rider und Godot anhand der ersten GDScript-Dateien testen.
- [ ] `.editorconfig` pruefen und an die festgelegten ASCII- und Formatierungsregeln anpassen.
- [ ] Pruefen, ob `.editorconfig` im Repository-Root liegen soll.
- [ ] GitHub-Standard-README durch eine aussagekraeftige Projekt-README ersetzen.
- [ ] Inhaltsstruktur und Inhalt der README festlegen.
- [x] Vorhandene Projektdokumente auf ASCII-Schreibweise pruefen und gegebenenfalls anpassen.
- [x] Renderer Compatibility auf den vorgesehenen Android-Testgeraeten ueberpruefen.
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

### Weitere Plattformen und Grundfunktionen

- [ ] Windows-Build testen.
- [ ] Linux-Build testen.
- [ ] Speichersystem ueber `user://` implementieren.
- [ ] Speichern und Laden auf allen Zielplattformen testen.

### Skalierung und Bildschirmdarstellung

- [x] Godot-Projekt entsprechend der festgelegten Skalierungsstrategie konfigurieren (TD-002):
  - Stretch-Modus `canvas_items`
  - Aspect-Einstellung `expand`
  - Nearest-Filterung
  - Basisaufloesung 1280 x 720
- [ ] Erste Spielszene mit unterschiedlichen Bildschirmgroessen und Seitenverhaeltnissen testen. Bisher wurde die Darstellung auf Samsung Galaxy S10 und S24 ohne schwarze Raender geprueft; weitere Formate sind offen.
- [ ] Responsive UI auf Desktop und Android testen. (HUD, Meldungen und Gebaeudeansicht auf Linux und S10 geprueft; S24 offen.)
- [ ] Lesbarkeit von Texten und Bedienbarkeit von UI-Elementen auf unterschiedlichen Bildschirmgroessen pruefen.
- [ ] Geeignete Schriftgroessen fuer unterschiedliche Bildschirmgroessen und Plattformen festlegen und testen. (Vorerst 28 in HUD, Meldungen und Gebaeudeansicht.)
- [x] Pruefen, ob die UI getrennt von der niedrig aufgeloesten Spielwelt dargestellt werden muss. (Siehe TD-006.)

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

- [x] Installierte Android-Version des Samsung Galaxy S24 dokumentieren.
- [x] Installierte Android-Version des Samsung Galaxy S10 dokumentieren.
- [x] Genaue Hardwarevariante des Samsung Galaxy S10 dokumentieren.
- [ ] Darstellung und Bedienbarkeit auf beiden Android-Testgeraeten pruefen.

## 2. Parkuebersicht und Gebaeude

- [x] Festes Parklayout als erste spielbare Uebersicht entwerfen.
- [x] Positionen der fuenf Gebaeudetypen festlegen (vorlaeufig fuer den Prototyp).
- [ ] Positionen und Darstellung der Gehege festlegen.
- [x] Wege und freie Flaechen in die Parkuebersicht integrieren.
- [x] Klickbare Gebaeudeoberflaechen implementieren.
- [x] Gebaeudeverwaltung mit Mitarbeiterliste und Taetigkeitsauswahl umsetzen. (Grundversion; Taetigkeiten bisher nur in der Pflegestation.)
- [ ] Taetigkeiten fuer Verwaltung und Gastronomie festlegen.
- [ ] Gebaeudespezifischen Bereich der Gebaeudeansicht fuellen.
- [ ] Ausbauschaltflaeche der Gebaeudeansicht anbinden.
- [ ] Eigene Ansicht fuer die Parkflaeche erstellen.
- [ ] Gebaeudestufen technisch auf zehn Stufen auslegen.
- [ ] Sichtbare Vergroesserung bei Gebaeudestufe 2 und 10 gestalten.
- [ ] Festlegen, welche weiteren Stufen sichtbare Erweiterungen erhalten.
- [ ] Ausbaukosten fuer jeden Gebaeudetyp und jede Stufe festlegen.
- [ ] Ausbauvoraussetzungen der Parkflaeche definieren.
- [ ] Gastronomie-Freischaltung testen: alle anderen vier Gebaeude mindestens Stufe 2.
- [ ] Pruefen, ob die maximale Mitarbeiterzahl an die Verwaltungsstufe gekoppelt werden soll.
- [ ] Temporaeren Platzhalter "Gastronomie Stufe 0" durch eine normale gruene Wiese ersetzen, sobald passende Grafiken vorliegen. Vor der Freischaltung soll das kuenftige Gebaeude nicht erkennbar sein.

## 3. Mitarbeiterverwaltung

- [x] Mitarbeiterdatenmodell implementieren. (Grundmodell: Name, Gebaeude, Taetigkeit.)
- [ ] Allgemeines Mitarbeiterlevel implementieren.
- [ ] Taetigkeitsbezogene Faehigkeiten implementieren.
- [ ] Erfahrungspunkte und Levelaufstiege implementieren.
- [x] Taetigkeitsauswahl innerhalb eines Gebaeudes umsetzen.
- [ ] Sicherstellen, dass nur die Faehigkeit der ausgewaehlten Taetigkeit Erfahrung erhaelt.
- [x] Mitarbeiterfreigabe implementieren.
- [x] Zuweisung zu einem neuen Gebaeude nach Freigabe implementieren.
- [x] Personalbindung pro Gebaeude implementieren. (Vorerst nur Stufe 1.)
- [x] Freigabe beliebiger Mitarbeiter ermoeglichen, solange die Personalbindung erfuellt bleibt.
- [ ] Kranke Mitarbeiter von Freigabe und Zuweisung ausschliessen.
- [ ] Ausbaubedingung N + 2 gesunde Mitarbeiter beim Druecken der Ausbauschaltflaeche implementieren.
- [ ] Nach erfolgreichem Ausbau die normale Personalbindung N anwenden.
- [ ] Einstellungskosten und moegliche Einstellungslimits balancieren.
- [ ] Sicherstellen, dass spaetere Aenderungen an Personalbindungen bestehende Spielstaende nicht unspielbar machen.
- [ ] Personalbindungswerte je Gebaeude und Stufe festlegen. Auf Stufe 1 darf der erste Mitarbeiter nicht dauerhaft gebunden werden.
- [ ] Testwerte ersetzen: 5 Mitarbeiter (`START_EMPLOYEE_COUNT`) und Personalbindung 3 in `care_station.tres`.
- [ ] Festlegen, wer reinigt, wenn nach einem Ausbau weniger Mitarbeiter reinigen als die neue Personalbindung verlangt.
- [ ] Testablage festlegen und Tests fuer die Regeln in `staff_manager.gd` anlegen.

## 4. Krankheit und Praevention

- [ ] Krankheitspruefung einmal pro Spielstunde implementieren.
- [ ] Parkweite Grundwahrscheinlichkeit von 3 % implementieren.
- [ ] Geeignete Mitarbeiter anhand der Regel N + 3 gesunde Mitarbeiter im jeweiligen Gebaeude ermitteln. (Gebundene Mitarbeiter ausschliessen.)
- [ ] Einen Mitarbeiter gleichverteilt aus der geeigneten Liste auswaehlen.
- [ ] Hoechstens eine Neuerkrankung pro Spielstundenpruefung zulassen.
- [ ] Erkrankungsdauer von vier Spielstunden implementieren.
- [ ] Anzeige "Krank" und ausgegraute Darstellung implementieren.
- [ ] Arbeitspausen waehrend der Erkrankung umsetzen.
- [ ] Forschungsunterbrechung bei Erkrankung des Forschers umsetzen.
- [ ] Krankheits-Praevention als Faehigkeit implementieren.
- [ ] Formel fuer den Einfluss der Krankheits-Praevention und des allgemeinen Mitarbeiterlevels festlegen.
- [ ] Zielwert testen: 0,3 % parkweite Krankheitswahrscheinlichkeit bei maximal entwickelten Mitarbeitern der Pflegestation.
- [ ] Krankheit und Personalbindung bei mehreren Gebaeuden gleichzeitig testen.

## 5. Faehigkeiten und Erfahrung

- [ ] Faehigkeiten den Gebaeuden und Taetigkeiten zuordnen.
- [ ] Freischaltung besonderer Faehigkeiten ueber das allgemeine Mitarbeiterlevel festlegen.
- [ ] XP-Kurve fuer alle Faehigkeiten festlegen.
- [ ] Zielzeit fuer Level 1 auf 2 und Level 2 auf 3 testen: jeweils nur wenige Minuten.
- [ ] Zielzeit fuer Level 9 auf 10 testen: ungefaehr drei reale Tage durchgehender Taetigkeit.
- [ ] Pruefen, ob die XP-Kurve fuer alle Faehigkeiten identisch sein soll.
- [ ] Aggregation von Mitarbeiterfaehigkeiten pro Gebaeude definieren.
- [ ] Sicherstellen, dass Mitarbeiter nur fuer ihre tatsaechlich ausgefuehrte Taetigkeit Erfahrung erhalten.

## 6. Pflegestation und Sauberkeit

- [ ] Automatische Reinigungsarbeit der Mitarbeiter implementieren, die fuer die Personalbindung der Pflegestation benoetigt werden. (Zuteilung umgesetzt, Wirkung auf die Sauberkeit offen.)
- [ ] Erfahrung fuer diese automatische Reinigungsarbeit vergeben.
- [x] Zusaetzlichen Mitarbeitern der Pflegestation frei waehlbare Taetigkeiten ermoeglichen.
- [x] Zusaetzliche Reinigungsarbeit als auswaehlbare Taetigkeit implementieren.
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
- [ ] Forschungsuebersicht und laufende Projekte darstellen.
- [ ] Forschungswarteschlange als moegliche spaetere Erweiterung dokumentieren.

## 9. Arten, Gehege und Treibhaeuser

- [ ] Artenliste aus `arten.md` fachlich ueberpruefen.
- [ ] Geologische Zuordnung der Tierarten ueberpruefen.
- [ ] Geologische Zuordnung der Pflanzenarten ueberpruefen.
- [ ] Pruefen, ob die doppelte Verwendung von Nilssonia beibehalten wird.
- [ ] Forschungsanforderungen fuer alle 60 Arten festlegen.
- [ ] Gehegekapazitaeten festlegen.
- [ ] Treibhauskapazitaeten festlegen.
- [ ] Pflanzenpraeferenzen der Pflanzenfresser festlegen.
- [ ] Mindestens drei geeignete Pflanzen pro Pflanzenfresserart als Planungsziel ueberpruefen.
- [ ] Versorgungskapazitaet der Pflegestation fuer bis zu zwei beliebige Pflanzenfresser definieren und testen.
- [ ] Eine langfristige Loesung fuer die Ausnahme des integrierten Treibhauses festlegen, sodass sie mit der allgemeinen Regel zur Pflanzenforschung und zum Anbau im passenden regulaeren Treibhaus vereinbar ist.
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
- [x] Fuer die erste Version keine spielmechanischen Belohnungen durch Erfolge voraussetzen.

## 11. Benutzeroberflaeche und Darstellung

- [ ] Parkuebersicht gestalten.
- [ ] Gebaeudeverwaltung gestalten.
- [ ] Mitarbeiteruebersicht gestalten.
- [ ] Taetigkeitsauswahl gestalten.
- [ ] Forschungsuebersicht gestalten.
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
- [ ] Eigenes Dokument `docs/bildressourcen.md` erstellen, das saemtliche benoetigten Grafiken des Spiels systematisch erfasst:
  - Gebaeude mit allen zehn Ausbaustufen, Parkflaeche, Gehege, Treibhaeuser, Wege, Vegetation und weitere Umgebungselemente
  - Umfangsorientierung: 5 Gebaeudetypen mit jeweils 10 unterschiedlichen Stufenabbildungen, insgesamt 50 Gebaeudeabbildungen
  - Auch die Parkflaeche benoetigt unterschiedliche Darstellungen fuer ihre Ausbaustufen
  - Konkrete Abmessungen, Gestaltungsdetails und technische Anforderungen sind noch offen
- [ ] Inhalte und Gestaltung des HUD festlegen (Gold und Zeit sind Platzhalter).
- [ ] Entscheiden, ob das Gold bei geoeffneter Gebaeudeansicht sichtbar bleibt.
- [ ] Spielereignisse an das Meldungs-Overlay anbinden (bisher nur die Begruessung).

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

- [x] Parkuebersicht mit den fuenf Gebaeudetypen als Platzhalter erstellen.
- [x] Gebaeude anklickbar machen.
- [ ] Mitarbeiter einstellen und zuweisen. (Zuweisen umgesetzt, Einstellen offen.)
- [x] Personalbindung und Freigabe implementieren.
- [ ] Erste Forschung implementieren.
- [ ] Plateosaurus als erste freischaltbare Art einbinden.
- [ ] Verwaltung und Besuchereintritt implementieren.
- [ ] Eintrittseinnahmen implementieren.
- [ ] Sauberkeitswert und Pflegestation implementieren.
- [ ] Speichern und Laden implementieren.
- [ ] Erste Offline-Berechnung implementieren.
- [ ] Den vollstaendigen ersten Spielfortschritt vom Start bis zur Einstellung des zweiten Mitarbeiters testen.
- [ ] Spielstart ohne erforschte Pflanzen und ohne regulaeres Treibhaus testen: Die Pflegestation versorgt Plateosaurus und eine weitere, vom Spieler frei waehlbare Pflanzenfresserart, sodass der erste Dinosaurier gehalten und der Park fuer Gaeste geoeffnet werden kann.
