# DinoManager – Spielmechaniken

Dieses Dokument beschreibt die allgemeinen Spielregeln und Berechnungsmechaniken. Die konkreten Tier- und Pflanzenarten sowie ihre individuellen Forschungsanforderungen stehen ausschließlich in `Arten.md`.

## 1. Zeit und Offline-Fortschritt

### 1.1 Zeitumrechnung

Die Spielzeit läuft beschleunigt:

| Reale Zeit | Spielzeit |
|---|---:|
| 1 Minute | 1 Spielstunde |
| 1 Stunde | 60 Spielstunden |
| 24 Minuten | 1 Spieltag |
| 24 Stunden | 60 Spieltage |

Alle zeitabhängigen Berechnungen verwenden dieselbe Zeitumrechnung. Das betrifft insbesondere Forschung, Krankheit, Besucher, Einnahmen und Erfahrungspunkte.

### 1.2 Offline-Fortschritt

Das Spiel berechnet den Fortschritt auch dann, wenn es geschlossen ist.

- Offline-Fortschritt wird stundenweise nachberechnet.
- Die maximale Offline-Zeit beträgt 24 reale Stunden.
- Die Berechnung erfolgt in derselben logischen Reihenfolge wie während des aktiven Spiels.
- Zeitabhängige Ereignisse dürfen durch Offline-Berechnung keine anderen Ergebnisse erzeugen als bei entsprechend lange aktivem Spiel.

## 2. Mitarbeiter und Personalbindung

### 2.1 Grundregeln

- Alle Mitarbeiter beginnen mit denselben Grundwerten.
- Es gibt keine festen Mitarbeiterklassen.
- Fähigkeiten entstehen durch die tatsächlich ausgeführte Tätigkeit.
- Jeder Mitarbeiter ist entweder einem Gebäude zugewiesen oder nicht zugewiesen.
- Um einen Mitarbeiter einem anderen Gebäude zuzuweisen, muss er zunächst aus seinem bisherigen Gebäude freigegeben und anschließend dem anderen Gebäude zugewiesen werden.
- Kranke Mitarbeiter können weder freigegeben noch einem anderen Gebäude zugewiesen werden.

### 2.2 Tätigkeiten

Die spielende Person wählt für jeden Mitarbeiter innerhalb seines Gebäudes eine Tätigkeit aus.

- Ein Mitarbeiter führt jeweils eine ausgewählte Tätigkeit aus.
- Erfahrungspunkte erhält er ausschließlich für die Fähigkeit, die zu dieser Tätigkeit gehört.
- Es gibt keine automatische Aufgabenrotation.
- Das Spiel wählt nicht selbstständig anhand des Spielzustands eine Tätigkeit für den Mitarbeiter aus.
- Nach Abschluss einer Forschung bleibt der Mitarbeiter in der Forschungsstation. Er beginnt nicht automatisch ein neues Projekt.

### 2.3 Personalbindung

Jedes Gebäude mit Personal besitzt eine Personalbindung. Sie gibt an, wie viele gesunde Mitarbeiter mindestens diesem Gebäude zugewiesen sein müssen.

- Mitarbeiter, die zur Erfüllung der Personalbindung benötigt werden, können nicht freigegeben werden.
- Sind mehr gesunde Mitarbeiter zugewiesen als die Personalbindung verlangt, kann ein beliebiger gesunder Mitarbeiter freigegeben werden.
- Die Personalbindung ist eine reine Mindestanzahl. Es werden keine bestimmten Personen individuell gebunden.
- Kranke Mitarbeiter zählen nicht zur Erfüllung der Personalbindung.

### 2.4 Gebäudeausbau und Personalbindung

Für den Ausbau eines Gebäudes gilt die neue Personalbindung der Zielstufe.

Der Ausbau kann nur gestartet werden, wenn beim Drücken der Ausbauschaltfläche mindestens **N + 2 gesunde Mitarbeiter** diesem Gebäude zugewiesen sind. Dabei ist N die Personalbindung der neuen Gebäudestufe.

Diese zusätzliche Anforderung gilt nur beim Start des Ausbaus.

Nach erfolgreichem Ausbau gilt die normale Personalbindungsregel: Mindestens N gesunde Mitarbeiter müssen dem Gebäude zugewiesen sein. Sind N + 1 gesunde Mitarbeiter zugewiesen, kann einer freigegeben werden. Sind genau N gesunde Mitarbeiter zugewiesen, kann keiner freigegeben werden.

### 2.5 Mitarbeiter einstellen

Neue Mitarbeiter werden gegen eine einmalige Goldzahlung eingestellt.

- Es gibt keine laufenden Gehaltskosten.
- Mitarbeiter verursachen keine regelmäßigen Unterhaltskosten.
- Die Einstellungskosten und mögliche Einstellungslimits sind noch zu balancieren.
- Eine mögliche Kopplung der maximalen Mitarbeiterzahl an die Verwaltungsstufe ist noch zu prüfen.

## 3. Krankheit

### 3.1 Krankheitsprüfung

Die Krankheitsprüfung findet einmal pro vollständiger Spielstunde statt, also einmal pro realer Minute.

- Die parkweite Wahrscheinlichkeit für eine neue Erkrankung beträgt 3 % pro Prüfung.
- Pro Prüfung kann höchstens ein Mitarbeiter neu erkranken.
- Nur Mitarbeiter, die einem Gebäude zugewiesen sind, können erkranken.
- Nicht zugewiesene Mitarbeiter können nicht erkranken.

Wenn die Krankheitsprüfung eine Erkrankung auslöst, wird eine Liste geeigneter Mitarbeiter erstellt.

Ein Mitarbeiter kommt in diese Liste, wenn in seinem Gebäude mindestens **N + 3 gesunde Mitarbeiter** zugewiesen sind. N ist die Personalbindung des Gebäudes.

Aus dieser Liste wird ein Mitarbeiter zufällig ausgewählt. Alle Mitarbeiter auf der Liste haben dieselbe Auswahlwahrscheinlichkeit. Ist die Liste leer, erkrankt bei dieser Prüfung niemand.

### 3.2 Krankheitsdauer und Auswirkungen

- Eine Erkrankung dauert genau vier Spielstunden.
- Das entspricht bei der aktuellen Zeitumrechnung vier realen Minuten.
- Erkrankte Mitarbeiter erhalten die Kennzeichnung „Krank“.
- Ihre Darstellung wird ausgegraut.
- Sie können während der Erkrankung nicht arbeiten.
- Sie können nicht freigegeben oder einem anderen Gebäude zugewiesen werden.
- Erkrankte Forscher unterbrechen ihre Forschungsarbeit.

Nach Ablauf der vier Spielstunden wird der Mitarbeiter wieder gesund und kann seine Tätigkeit fortsetzen.

### 3.3 Krankheitsprävention

Die Pflegestation besitzt die Fähigkeit „Krankheitsprävention“.

Zielwert für die höchste Präventionsstufe:

Wenn alle Mitarbeiter, die der Pflegestation zugewiesen sind, sowohl Krankheitsprävention auf Level 10 als auch das maximale allgemeine Mitarbeiterlevel erreicht haben, sinkt die parkweite Krankheitswahrscheinlichkeit von 3 % auf 0,3 % pro Spielstunde.

Die genaue Berechnungsformel für die Zusammenfassung der Fähigkeiten und allgemeinen Level der Mitarbeiter ist noch festzulegen und zu testen.

## 4. Mitarbeiterlevel und Fähigkeiten

### 4.1 Allgemeines Mitarbeiterlevel

Jeder Mitarbeiter besitzt ein allgemeines Level.

Das allgemeine Level:

- bildet die übergreifende Entwicklung des Mitarbeiters ab,
- schaltet später besondere Fähigkeiten oder Tätigkeiten frei,
- ist unabhängig von den einzelnen tätigkeitsbezogenen Fähigkeiten.

### 4.2 Tätigkeitsbezogene Erfahrung

Für jede relevante Tätigkeit gibt es eine eigene Fähigkeit mit eigenem Erfahrungsfortschritt.

Beispiele für Fähigkeiten:

- DNA-Forschung
- Paläontologie
- Tierpflege
- Botanik
- Sauberkeit
- Buchhaltung
- Verwaltung
- Betriebswirtschaft
- Krankheitsprävention

Die endgültige Zuordnung zu Gebäuden und Tätigkeiten wird im weiteren Entwicklungsverlauf festgelegt.

### 4.3 Erfahrungspunkte

Erfahrungspunkte werden durch die tatsächlich ausgeführte Tätigkeit erworben.

- Es steigt nur die Fähigkeit, die zur ausgewählten Tätigkeit gehört.
- Ein Mitarbeiter erhält nicht automatisch Erfahrung in anderen Fähigkeiten.
- Die benötigten Erfahrungspunkte steigen mit jedem Level.
- Der Sprung von Level 9 auf Level 10 einer Fähigkeit soll bei durchgehender Tätigkeit ungefähr drei reale Tage dauern.
- Die ersten Level sollen deutlich schneller erreicht werden. Level 1 auf 2 und Level 2 auf 3 sollen jeweils nur wenige Minuten beanspruchen.

Die genaue XP-Tabelle ist ein Balance-Thema und muss im Prototyp überprüft werden.

### 4.4 Gebäudeeffekte

Fähigkeiten der Mitarbeiter können gemeinsam einen Effekt für das jeweilige Gebäude erzeugen.

Dafür werden die relevanten Fähigkeiten der zugewiesenen Mitarbeiter zusammengefasst. Die konkrete Aggregationsformel hängt von der jeweiligen Mechanik ab.

Bei der Krankheitsprävention wird beispielsweise der Entwicklungsstand der Mitarbeiter in der Pflegestation berücksichtigt.

## 5. Gebäude und Ausbaustufen

### 5.1 Gebäudetypen

Es gibt genau fünf Gebäudetypen:

1. Verwaltung
2. Pflegestation
3. Forschungsstation
4. Parkfläche
5. Gastronomie

Die ersten vier Gebäude sind von Beginn an vorhanden und starten auf Stufe 1. Die Gastronomie wird freigeschaltet, sobald alle anderen vier Gebäude mindestens Stufe 2 erreicht haben.

### 5.2 Ausbaustufen

- Jedes Gebäude besitzt bis zu zehn Ausbaustufen.
- Für die erste spielbare Version können zunächst weniger Stufen umgesetzt werden.
- Die technische Struktur muss jedoch zehn Stufen unterstützen.
- Stufe 2 und Stufe 10 sollen die sichtbare Gebäudefläche vergrößern.
- Weitere Stufen können ebenfalls kleinere sichtbare Erweiterungen erhalten.
- Nicht jede Stufe muss die Gebäudefläche vergrößern.

### 5.3 Parkfläche

Die Parkfläche besitzt keine Mitarbeiter und keine Personalbindung.

Sie schaltet mit höheren Stufen zusätzliche Gehege und Treibhäuser frei. Die konkrete Zuordnung der Arten zu den jeweiligen Gehegen und Treibhäusern steht in `Arten.md`.

Die Ausbauvoraussetzungen und Kosten der Parkfläche müssen separat festgelegt werden.

### 5.4 Gastronomie

Die Gastronomie wird freigeschaltet, wenn Verwaltung, Pflegestation, Forschungsstation und Parkfläche mindestens Stufe 2 erreicht haben.

Die Gastronomie erhöht den Eintrittspreis. Sie erzeugt keine separaten Einnahmen durch den Verkauf von Speisen oder Getränken.

Die Fähigkeiten der Gastronomie-Mitarbeiter wirken sich auf die Höhe des Eintrittspreisbonus aus. Die genaue Formel ist noch offen.

## 6. Pflegestation und Sauberkeit

### 6.1 Grundfunktion

Die Pflegestation ist für die Sauberkeit des Parks und weitere Pflegeaufgaben zuständig.

Die Mitarbeiter, die zur Erfüllung der Personalbindung der Pflegestation benötigt werden, arbeiten automatisch an der Parkreinigung.

Diese Mitarbeiter erhalten Erfahrung für die Fähigkeit Sauberkeit.

### 6.2 Zusätzliche Mitarbeiter

Mitarbeiter, die über die Personalbindung hinaus der Pflegestation zugewiesen sind, können durch die spielende Person anderen Tätigkeiten zugeteilt werden.

Mögliche Tätigkeiten sind:

- zusätzliche Parkreinigung,
- Tiergesundheit,
- Botanik,
- Krankheitsprävention.

Auch diese Mitarbeiter erhalten nur Erfahrung für die jeweils ausgewählte Tätigkeit.

### 6.3 Sauberkeitswert

- Die Sauberkeit ist ein unsichtbarer, abstrakter Wert.
- Sie wird nicht durch veränderte Grafiken, Animationen oder sichtbare Verschmutzung dargestellt.
- Der Wert liegt zwischen 0 % und 100 %.
- Der Startwert beträgt 50 %.
- Der kritische Wert beträgt 5 %.
- Bei unzureichender Reinigung sinkt die Sauberkeit langsam.
- Bei ausreichender Reinigung bleibt sie stabil oder steigt.
- Sinkt die Sauberkeit unter den kritischen Wert, kommen keine neuen Besucher mehr in den Park.

### 6.4 Vorläufiges Berechnungsmodell

Als Ausgangspunkt für den Prototyp gilt:

Leistung eines gesunden Reinigungsmitarbeiters:

`1 + 0,1 × (Reinigungslevel − 1)`

Beispiele:

| Reinigungslevel | Leistung |
|---:|---:|
| 1 | 1,0 |
| 5 | 1,4 |
| 10 | 1,9 |

Reinigungsbedarf:

`Personalbindung der Pflegestation + 0,5`

Wenn die Gesamtleistung unter dem Bedarf liegt, sinkt die Sauberkeit. Liegt sie darüber, steigt die Sauberkeit. Bei Gleichstand bleibt sie stabil.

Dieses Modell ist ein erster Balancevorschlag und muss mit unterschiedlichen Parkgrößen, Personalbindungen und Fähigkeitsstufen getestet werden.

## 7. Besucher und Eintrittspreis

### 7.1 Besuchereintritt

Besucher können nur eintreten, wenn mindestens ein gesunder Mitarbeiter der Verwaltung zugewiesen ist.

Mehr gesunde Mitarbeiter in der Verwaltung erhöhen die Zahl der neu eintretenden Besucher.

Der Park bleibt dauerhaft geöffnet. Es gibt keinen Tag-Nacht-Wechsel und keine Wetterbedingungen, die Besucher zum Verlassen des Parks zwingen.

### 7.2 Besucherdarstellung

Besucher werden nicht einzeln dargestellt.

Das Spiel zeigt ausschließlich Statistiken, zum Beispiel:

- Besucher in den letzten 24 Spielstunden,
- Gesamtzahl der Besucher,
- Gesamteinnahmen,
- aktueller Eintrittspreis.

Es gibt keine individuelle Aufenthaltsdauer. Alle Besucher gelten als im Park gewesen; alle Angebote werden für die Statistik als besucht betrachtet.

### 7.3 Eintrittspreis

Jeder Besucher bezahlt beim Eintritt den zu diesem Zeitpunkt geltenden Eintrittspreis.

Der Eintrittspreis gilt für den einzelnen Eintrittsvorgang. Er kann sich durch neue Angebote und Freischaltungen verändern.

- Jede freigeschaltete Dinosaurierart erhöht den Eintrittspreis um 1 Gold.
- Jede freigeschaltete Pflanzenart erhöht den Eintrittspreis um 1 Gold.
- Die Gastronomie kann den Eintrittspreis zusätzlich erhöhen.
- Forschung allein erhöht den Eintrittspreis nicht. Erst die freigeschaltete Art zählt.

### 7.4 Startwerte

- Ein gesunder Mitarbeiter in der Verwaltung erzeugt zu Beginn 100 Besucher pro Spielstunde.
- Die erste Forschung ist bereits bezahlt.
- Sie dauert eine Spielstunde und schaltet den ersten Pflanzenfresser frei.
- Mit der ersten freigeschalteten Art steigt der Eintrittspreis auf 1 Gold.
- Bei 100 Besuchern pro Spielstunde entstehen damit 100 Gold pro realer Minute.

## 8. Wirtschaft und Spielfortschritt

### 8.1 Startkapital und erste Einstellung

- Startkapital: 99.500 Gold.
- Einstellungskosten für einen Mitarbeiter: zunächst 100.000 Gold.
- Die erste Forschung ist bereits bezahlt.
- Der erste Mitarbeiter kann zunächst die Forschung durchführen und anschließend der Verwaltung zugewiesen werden.
- Mit den ersten Besuchereinnahmen wird die Einstellung eines weiteren Mitarbeiters ermöglicht.

Bei 100 Besuchern pro Spielstunde und einem Eintrittspreis von 1 Gold entstehen 100 Gold pro realer Minute. Der anfängliche Fehlbetrag von 500 Gold wird damit in etwa fünf Minuten erwirtschaftet. Zusammen mit der ersten Forschungsstunde ergibt sich ein erster Ablauf von ungefähr sechs realen Minuten.

### 8.2 Grundsatz des Fortschritts

Das Spiel soll immer einen Weg zum weiteren Fortschritt bieten.

Es gibt keine Game-Over-Situation und keine dauerhaften Rückschläge durch:

- Insolvenz,
- Unfälle,
- Verlust von Tieren,
- dauerhaften Verlust von Mitarbeitern,
- Kündigungen oder Ruhestand,
- Verlust bereits freigeschalteter Inhalte.

Ausgaben können nur getätigt werden, wenn sie bezahlt werden können. Kosten dürfen nicht zu einem Zustand führen, aus dem kein weiterer Fortschritt möglich ist.

## 9. Forschungsmechanik – allgemeine Regeln

### 9.1 Einzelne Forschungsprojekte

Jede Tier- und Pflanzenart ist ein eigenes Forschungsprojekt.

- Arten werden unabhängig voneinander erforscht.
- Es gibt keine verpflichtende Reihenfolge innerhalb eines Zeitabschnitts, sofern keine konkrete Voraussetzung festgelegt ist.
- Mehrere Forschungsprojekte können gleichzeitig laufen.
- Jedes Projekt benötigt genau einen Mitarbeiter.
- Ein Mitarbeiter kann immer nur an einem Forschungsprojekt gleichzeitig arbeiten.

### 9.2 Voraussetzungen

Die Voraussetzungen eines Forschungsprojekts müssen vollständig von dem Mitarbeiter erfüllt werden, der das Projekt durchführt.

Fähigkeiten mehrerer Mitarbeiter können nicht zusammengerechnet werden.

Je nach Art können Voraussetzungen sein:

- DNA-Forschung,
- Paläontologie,
- Tierpflege,
- Botanik,
- allgemeines Mitarbeiterlevel,
- Freischaltung der passenden Parkfläche,
- Forschungsdauer,
- Goldkosten.

Die konkreten Anforderungen jeder Art stehen in `Arten.md`.

### 9.3 Zuordnung der Mitarbeiter

Ein Mitarbeiter muss der Forschungsstation zugewiesen sein, um ein Forschungsprojekt durchzuführen.

Er muss gegebenenfalls zunächst aus seinem bisherigen Gebäude freigegeben und anschließend der Forschungsstation zugewiesen werden.

### 9.4 Abschluss einer Forschung

Nach Abschluss eines Forschungsprojekts bleibt der Mitarbeiter in der Forschungsstation. Er beginnt nicht automatisch mit dem nächsten Projekt.

Eine automatische Forschungswarteschlange ist für eine spätere Erweiterung denkbar, gehört aber nicht zur ersten Version.

## 10. Ereignis- und Berechnungsreihenfolge

Die stundenweise Spielberechnung muss im aktiven Spiel und während des Offline-Fortschritts dieselbe Reihenfolge verwenden.

Die derzeit vorgesehene Reihenfolge:

1. Abgelaufene Krankheiten beenden.
2. Parkweite Krankheitsprüfung durchführen.
3. Verfügbarkeit der Mitarbeiter aktualisieren.
4. Sauberkeit berechnen.
5. Neue Besucher berechnen.
6. Eintrittseinnahmen verbuchen.
7. Laufende Forschungsprojekte aktualisieren.
8. Erfahrungspunkte der Mitarbeiter aktualisieren.

Die Reihenfolge ist im Prototyp zu prüfen. Änderungen müssen für aktive und offline berechnete Spielzeit gleichermaßen gelten.
