# DinoManager – ToDo

Dieses Dokument enthält offene Entscheidungen, Implementierungsaufgaben und Balance-Tests. Bereits festgelegte Regeln werden nicht erneut als offene Designfragen behandelt.

## 1. Projektgrundlage und Technik

- [ ] Godot-4-Projektstruktur festlegen und dokumentieren.
- [ ] GDScript-Codekonventionen festlegen.
- [ ] GitHub-Repository und Grundstruktur vorbereiten.
- [ ] Renderer Compatibility auf den vorgesehenen Zielgeräten testen.
- [ ] Android-Export einrichten und testen.
- [ ] Windows-Build testen.
- [ ] Linux-Build testen.
- [ ] Godot-Exportvorlagen einrichten.
- [ ] JDK und Android-SDK für den Android-Export einrichten.
- [ ] Speichersystem über `user://` implementieren.
- [ ] Speichern und Laden auf allen Zielplattformen testen.

## 2. Parkübersicht und Gebäude

- [ ] Festes Parklayout als erste spielbare Übersicht entwerfen.
- [ ] Positionen der fünf Gebäudetypen festlegen.
- [ ] Positionen und Darstellung der Gehege festlegen.
- [ ] Wege und freie Flächen in die Parkübersicht integrieren.
- [ ] Klickbare Gebäudeoberflächen implementieren.
- [ ] Gebäudeverwaltung mit Mitarbeiterliste und Tätigkeitsauswahl umsetzen.
- [ ] Gebäudestufen technisch auf zehn Stufen auslegen.
- [ ] Sichtbare Vergrößerung bei Gebäudestufe 2 und 10 gestalten.
- [ ] Festlegen, welche weiteren Stufen sichtbare Erweiterungen erhalten.
- [ ] Ausbaukosten für jeden Gebäudetyp und jede Stufe festlegen.
- [ ] Ausbauvoraussetzungen der Parkfläche definieren.
- [ ] Gastronomie-Freischaltung testen: alle anderen vier Gebäude mindestens Stufe 2.
- [ ] Prüfen, ob die maximale Mitarbeiterzahl an die Verwaltungsstufe gekoppelt werden soll.

## 3. Mitarbeiterverwaltung

- [ ] Mitarbeiterdatenmodell implementieren.
- [ ] Allgemeines Mitarbeiterlevel implementieren.
- [ ] Tätigkeitsbezogene Fähigkeiten implementieren.
- [ ] Erfahrungspunkte und Levelaufstiege implementieren.
- [ ] Tätigkeitsauswahl innerhalb eines Gebäudes umsetzen.
- [ ] Sicherstellen, dass nur die Fähigkeit der ausgewählten Tätigkeit Erfahrung erhält.
- [ ] Mitarbeiterfreigabe implementieren.
- [ ] Zuweisung zu einem neuen Gebäude nach Freigabe implementieren.
- [ ] Personalbindung pro Gebäude implementieren.
- [ ] Freigabe beliebiger Mitarbeiter ermöglichen, solange die Personalbindung erfüllt bleibt.
- [ ] Kranke Mitarbeiter von Freigabe und Zuweisung ausschließen.
- [ ] Ausbaubedingung N + 2 gesunde Mitarbeiter beim Drücken der Ausbauschaltfläche implementieren.
- [ ] Nach erfolgreichem Ausbau die normale Personalbindung N anwenden.
- [ ] Einstellungskosten und mögliche Einstellungslimits balancieren.
- [ ] Sicherstellen, dass spätere Änderungen an Personalbindungen bestehende Spielstände nicht unspielbar machen.

## 4. Krankheit und Prävention

- [ ] Krankheitsprüfung einmal pro Spielstunde implementieren.
- [ ] Parkweite Grundwahrscheinlichkeit von 3 % implementieren.
- [ ] Geeignete Mitarbeiter anhand der Regel N + 3 gesunde Mitarbeiter im jeweiligen Gebäude ermitteln.
- [ ] Einen Mitarbeiter gleichverteilt aus der geeigneten Liste auswählen.
- [ ] Höchstens eine Neuerkrankung pro Spielstundenprüfung zulassen.
- [ ] Erkrankungsdauer von vier Spielstunden implementieren.
- [ ] Anzeige „Krank“ und ausgegraute Darstellung implementieren.
- [ ] Arbeitspausen während der Erkrankung umsetzen.
- [ ] Forschungsunterbrechung bei Erkrankung des Forschers umsetzen.
- [ ] Krankheitsprävention als Fähigkeit implementieren.
- [ ] Formel für den Einfluss der Krankheitsprävention und des allgemeinen Mitarbeiterlevels festlegen.
- [ ] Zielwert testen: 0,3 % parkweite Krankheitswahrscheinlichkeit bei maximal entwickelten Mitarbeitern der Pflegestation.
- [ ] Krankheit und Personalbindung bei mehreren Gebäuden gleichzeitig testen.

## 5. Fähigkeiten und Erfahrung

- [ ] Fähigkeiten den Gebäuden und Tätigkeiten zuordnen.
- [ ] Freischaltung besonderer Fähigkeiten über das allgemeine Mitarbeiterlevel festlegen.
- [ ] XP-Kurve für alle Fähigkeiten festlegen.
- [ ] Zielzeit für Level 1 auf 2 und Level 2 auf 3 testen: jeweils nur wenige Minuten.
- [ ] Zielzeit für Level 9 auf 10 testen: ungefähr drei reale Tage durchgehender Tätigkeit.
- [ ] Prüfen, ob die XP-Kurve für alle Fähigkeiten identisch sein soll.
- [ ] Aggregation von Mitarbeiterfähigkeiten pro Gebäude definieren.
- [ ] Sicherstellen, dass Mitarbeiter nur für ihre tatsächlich ausgeführte Tätigkeit Erfahrung erhalten.

## 6. Pflegestation und Sauberkeit

- [ ] Automatische Reinigungsarbeit der Mitarbeiter implementieren, die für die Personalbindung der Pflegestation benötigt werden.
- [ ] Erfahrung für diese automatische Reinigungsarbeit vergeben.
- [ ] Zusätzlichen Mitarbeitern der Pflegestation frei wählbare Tätigkeiten ermöglichen.
- [ ] Zusätzliche Reinigungsarbeit als auswählbare Tätigkeit implementieren.
- [ ] Sauberkeitswert zwischen 0 % und 100 % implementieren.
- [ ] Startwert 50 % setzen.
- [ ] Kritischen Wert 5 % setzen.
- [ ] Besucherblockade bei kritischer Sauberkeit implementieren.
- [ ] Vorläufige Reinigungsformel prototypisch umsetzen: `1 + 0,1 × (Reinigungslevel − 1)`.
- [ ] Vorläufigen Reinigungsbedarf `Personalbindung + 0,5` testen.
- [ ] Sauberkeitsverlauf bei unterschiedlichen Parkgrößen testen.
- [ ] Sauberkeitsverlauf bei unterschiedlichen Personalbindungen testen.
- [ ] Prüfen, wie sich unterschiedliche Reinigungslevel auf die Sauberkeit auswirken.
- [ ] Sicherstellen, dass N + 1 Mitarbeiter auf niedrigstem Reinigungslevel die Sauberkeit erhöhen.
- [ ] Prüfen, dass N Mitarbeiter mit maximalem Reinigungslevel die Sauberkeit erhöhen können.
- [ ] Kritische Situation ohne Besuchereinnahmen und Möglichkeiten zur Erholung untersuchen.

## 7. Besucher und Wirtschaft

- [ ] Besuchereintritt nur bei gesundem Mitarbeiter in der Verwaltung implementieren.
- [ ] Besucherzahl abhängig von der Anzahl gesunder Verwaltungsmitarbeiter berechnen.
- [ ] Sauberkeit als zweite Eintrittsvoraussetzung implementieren.
- [ ] Eintrittspreis als Wert pro Eintrittsvorgang umsetzen.
- [ ] Eintrittspreiserhöhung um 1 Gold je freigeschalteter Tierart implementieren.
- [ ] Eintrittspreiserhöhung um 1 Gold je freigeschalteter Pflanzenart implementieren.
- [ ] Gastronomiebonus auf den Eintrittspreis festlegen.
- [ ] Keine separaten Einnahmen aus Speisen oder Getränken implementieren.
- [ ] Besucherstatistik für die letzten 24 Spielstunden umsetzen.
- [ ] Gesamtbesucherzahl und Gesamteinnahmen anzeigen.
- [ ] Startwert von 100 Besuchern pro Spielstunde mit einem Verwaltungsmitarbeiter testen.
- [ ] Erste Spielminuten und den Zeitpunkt der zweiten Mitarbeitereinstellung testen.
- [ ] Wirtschaft so balancieren, dass keine dauerhafte Sackgasse durch Ausgaben entsteht.

## 8. Forschung und Arten

- [ ] Arten- und Forschungsdaten aus `Arten.md` als Datenstruktur umsetzen.
- [ ] Jede Art als eigenständiges Forschungsprojekt implementieren.
- [ ] Mehrere parallele Forschungsprojekte ermöglichen.
- [ ] Genau einen Mitarbeiter pro Forschungsprojekt voraussetzen.
- [ ] Alle Anforderungen eines Projekts beim selben Mitarbeiter prüfen.
- [ ] Parkstufenanforderung getrennt von Mitarbeiteranforderungen prüfen.
- [ ] Forschungsdauer und Goldkosten pro Art festlegen.
- [ ] Konkrete DNA-, Paläontologie-, Tierpflege-, Botanik- und Mitarbeiterlevel pro Art festlegen.
- [ ] Forschungsprojekt bei Krankheit des Forschers pausieren.
- [ ] Nach Abschluss einer Forschung keinen automatischen Folgeauftrag starten.
- [ ] Forschungsübersicht und laufende Projekte darstellen.
- [ ] Forschungswarteschlange als mögliche spätere Erweiterung dokumentieren.

## 9. Arten, Gehege und Treibhäuser

- [ ] Artenliste aus `Arten.md` fachlich überprüfen.
- [ ] Geologische Zuordnung der Tierarten überprüfen.
- [ ] Geologische Zuordnung der Pflanzenarten überprüfen.
- [ ] Prüfen, ob die doppelte Verwendung von Nilssonia beibehalten wird.
- [ ] Forschungsanforderungen für alle 60 Arten festlegen.
- [ ] Gehegekapazitäten festlegen.
- [ ] Treibhauskapazitäten festlegen.
- [ ] Pflanzenpräferenzen der Pflanzenfresser festlegen.
- [ ] Mindestens drei geeignete Pflanzen pro Pflanzenfresserart als Planungsziel überprüfen.
- [ ] Versorgung der ersten beiden Pflanzenfresser durch das integrierte Treibhaus der Pflegestation testen.
- [ ] Freischaltung der zehn Gehege und fünf regulären Treibhäuser anhand der Parkstufen testen.
- [ ] Sicherstellen, dass Arten nicht vor Freischaltung ihrer passenden Unterbringung erforscht werden können.

## 10. Erfolge und langfristiger Fortschritt

- [ ] Erfolge und Meilensteine als eigenes System implementieren.
- [ ] Erfolgsübersicht gestalten.
- [ ] Erfolge für erforschte Arten definieren.
- [ ] Erfolge für Pflanzenforschung definieren.
- [ ] Erfolge für Mitarbeiterlevel definieren.
- [ ] Erfolge für Besucherzahlen und Einnahmen definieren.
- [ ] Prüfen, welche späteren Belohnungen oder Freischaltungen durch Erfolge sinnvoll wären.
- [ ] Für die erste Version keine spielmechanischen Belohnungen durch Erfolge voraussetzen.

## 11. Benutzeroberfläche und Darstellung

- [ ] Parkübersicht gestalten.
- [ ] Gebäudeverwaltung gestalten.
- [ ] Mitarbeiterübersicht gestalten.
- [ ] Tätigkeitsauswahl gestalten.
- [ ] Forschungsübersicht gestalten.
- [ ] Artenübersicht gestalten.
- [ ] Erfolgsübersicht gestalten.
- [ ] Besucher- und Wirtschaftsstatistiken gestalten.
- [ ] Einheitliche Pixel-Art-Stilreferenz erstellen.
- [ ] Farbpalette, Perspektive und Beleuchtung verbindlich festlegen.
- [ ] Platzhaltergrafiken für den ersten Prototyp erstellen.
- [ ] Tier- und Pflanzensprites schrittweise durch finale Grafiken ersetzen.

## 12. Offline-Fortschritt und Tests

- [ ] Zeitberechnung zentral implementieren.
- [ ] Offline-Fortschritt bis maximal 24 reale Stunden implementieren.
- [ ] Aktive und offline berechnete Zeit mit identischer Ereignisreihenfolge verarbeiten.
- [ ] Krankheit während des Offline-Fortschritts testen.
- [ ] Forschung während des Offline-Fortschritts testen.
- [ ] Sauberkeit und Besucher während des Offline-Fortschritts testen.
- [ ] Mitarbeitererfahrung während des Offline-Fortschritts testen.
- [ ] Grenzfälle bei gleichzeitigem Krankheitsende, Forschung und Besucherberechnung testen.

## 13. Erster spielbarer Prototyp

- [ ] Parkübersicht mit den fünf Gebäudetypen als Platzhalter erstellen.
- [ ] Gebäude anklickbar machen.
- [ ] Mitarbeiter einstellen und zuweisen.
- [ ] Personalbindung und Freigabe implementieren.
- [ ] Erste Forschung implementieren.
- [ ] Plateosaurus als erste freischaltbare Art einbinden.
- [ ] Verwaltung und Besuchereintritt implementieren.
- [ ] Eintrittseinnahmen implementieren.
- [ ] Sauberkeitswert und Pflegestation implementieren.
- [ ] Speichern und Laden implementieren.
- [ ] Erste Offline-Berechnung implementieren.
- [ ] Den vollständigen ersten Spielfortschritt vom Start bis zur Einstellung des zweiten Mitarbeiters testen.
