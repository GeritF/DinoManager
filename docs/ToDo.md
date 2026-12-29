# DinoManager – ToDo

Dieses Dokument enthält offene Entscheidungen, Implementierungsaufgaben und Balance-Tests. Bereits festgelegte Regeln werden nicht erneut als offene Designfragen behandelt.

## 1. Projektgrundlage und Technik

- [x] GitHub-Repository erstellen und lokal einrichten.
- [x] Repository-Grundstruktur mit `docs/` und `dino-manager/` anlegen.
- [x] Godot-Projekt im Unterverzeichnis `dino-manager/` ablegen.
- [x] Godot-Projektordnerstruktur anlegen.
- [x] Godot-spezifische `.gitignore` prüfen.
- [x] `.idea/` in der `.gitignore` des Repository-Roots ergänzen.
- [x] Bereits versionierte Rider-Einstellungen aus dem Git-Index entfernen.
- [x] Bereinigung der Rider-Einstellungen committen.
- [ ] Godot-Projektstruktur dokumentieren.
- [ ] GDScript-Codekonventionen finalisieren und in `docs/CODEKONVENTIONEN.md` dokumentieren.
- [ ] Zweier-Einrueckung in Rider und Godot anhand der ersten GDScript-Dateien testen.
- [ ] `.editorconfig` pruefen und vereinheitlichen.
- [ ] `.editorconfig` an die festgelegten ASCII- und Formatierungsregeln anpassen.
- [ ] Pruefen, ob `.editorconfig` im Repository-Root liegen soll.
- [ ] GitHub-Standard-README durch eine aussagekraeftige Projekt-README ersetzen.
- [ ] Inhaltsstruktur und Inhalt der README festlegen.
- [ ] Vorhandene Projektdokumente auf ASCII-Schreibweise umstellen.
- [ ] Renderer Compatibility auf den vorgesehenen Zielgeraeten testen.
- [ ] Android-Export einrichten und testen.
- [ ] Windows-Build testen.
- [ ] Linux-Build testen.
- [ ] Godot-Exportvorlagen einrichten.
- [ ] JDK und Android-SDK fuer den Android-Export einrichten.
- [ ] Speichersystem ueber `user://` implementieren.
- [ ] Speichern und Laden auf allen Zielplattformen testen.

## 2. Parkübersicht und Gebäude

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
- [ ] Anzeige „Krank“ und ausgegraute Darstellung implementieren.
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
- [ ] Vorlaeufige Reinigungsformel prototypisch umsetzen: `1 + 0,1 × (Reinigungslevel − 1)`.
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

- [ ] Arten- und Forschungsdaten aus `Arten.md` als Datenstruktur umsetzen.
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

- [ ] Artenliste aus `Arten.md` fachlich ueberpruefen.
- [ ] Geologische Zuordnung der Tierarten ueberpruefen.
- [ ] Geologische Zuordnung der Pflanzenarten ueberpruefen.
- [ ] Pruefen, ob die doppelte Verwendung von Nilssonia beibehalten wird.
- [ ] Forschungsanforderungen fuer alle 60 Arten festlegen.
- [ ] Gehegekapazitaeten festlegen.
- [ ] Treibhauskapazitaeten festlegen.
- [ ] Pflanzenpraeferenzen der Pflanzenfresser festlegen.
- [ ] Mindestens drei geeignete Pflanzen pro Pflanzenfresserart als Planungsziel ueberpruefen.
- [ ] Versorgung der ersten beiden Pflanzenfresser durch das integrierte Treibhaus der Pflegestation testen.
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
