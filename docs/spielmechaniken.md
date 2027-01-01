

# DinoManager - Spielmechaniken

Dieses Dokument beschreibt die allgemeinen Spielregeln und Berechnungsmechaniken. Die konkreten Tier- und Pflanzenarten sowie ihre individuellen Forschungsanforderungen stehen ausschliesslich in `arten.md`.

**Hinweis zur Dokumentstruktur und zu Balancingwerten:**

Allgemeine Spielregeln und Balancingwerte fuer Bereiche, fuer die noch kein eigenes Fachdokument existiert, werden vorlaeufig in diesem Dokument gesammelt. Sobald eigene Dokumente fuer diese Bereiche angelegt werden, sollen die dazugehoerigen Detailwerte dorthin uebertragen werden.

Die individuellen Forschungsanforderungen einzelner Tier- und Pflanzenarten sind davon ausgenommen. Sie gehoeren ausschliesslich in `arten.md`.

## 1. Zeit und Offline-Fortschritt

### 1.1 Zeitumrechnung

Die Spielzeit laeuft beschleunigt:

| Reale Zeit | Spielzeit |
|---|---:|
| 1 Minute | 1 Spielstunde |
| 1 Stunde | 60 Spielstunden |
| 24 Minuten | 1 Spieltag |
| 24 Stunden | 60 Spieltage |

Alle zeitabhaengigen Berechnungen verwenden dieselbe Zeitumrechnung. Das betrifft insbesondere Forschung, Krankheit, Besucher, Einnahmen und Erfahrungspunkte.

### 1.2 Offline-Fortschritt

Das Spiel berechnet den Fortschritt auch dann, wenn es geschlossen ist.

- Offline-Fortschritt wird stundenweise nachberechnet.
- Die maximale Offline-Zeit betraegt 24 reale Stunden.
- Die Berechnung erfolgt in derselben logischen Reihenfolge wie waehrend des aktiven Spiels.
- Zeitabhaengige Ereignisse duerfen durch Offline-Berechnung keine anderen Ergebnisse erzeugen als bei entsprechend lange aktivem Spiel.

## 2. Mitarbeiter und Personalbindung

### 2.1 Grundregeln

- Alle Mitarbeiter beginnen mit denselben Grundwerten.
- Es gibt keine festen Mitarbeiterklassen.
- Faehigkeiten entstehen durch die tatsaechlich ausgefuehrte Taetigkeit.
- Jeder Mitarbeiter ist entweder einem Gebaeude zugewiesen oder nicht zugewiesen.
- Um einen Mitarbeiter einem anderen Gebaeude zuzuweisen, muss er zunaechst aus seinem bisherigen Gebaeude freigegeben und anschliessend dem anderen Gebaeude zugewiesen werden.
- Kranke Mitarbeiter koennen weder freigegeben noch einem anderen Gebaeude zugewiesen werden.

### 2.2 Taetigkeiten

Die spielende Person waehlt fuer jeden Mitarbeiter innerhalb seines Gebaeudes eine Taetigkeit aus.

- Ein Mitarbeiter fuehrt jeweils eine ausgewaehlte Taetigkeit aus.
- Erfahrungspunkte erhaelt er ausschliesslich fuer die Faehigkeit, die zu dieser Taetigkeit gehoert.
- Es gibt keine automatische Aufgabenrotation.
- Das Spiel waehlt nicht selbststaendig anhand des Spielzustands eine Taetigkeit fuer den Mitarbeiter aus.
- Ausnahme mit Vorrang: Die Personalbindung der Pflegestation wird automatisch mit der Taetigkeit Reinigung erfuellt (Abschnitt 6.1).
- Nach Abschluss einer Forschung bleibt der Mitarbeiter in der Forschungsstation. Er beginnt nicht automatisch ein neues Projekt.

### 2.3 Personalbindung

Jedes Gebaeude mit Personal besitzt eine Personalbindung. Sie gibt an, wie viele gesunde Mitarbeiter mindestens diesem Gebaeude zugewiesen sein muessen.

- Mitarbeiter, die zur Erfuellung der Personalbindung benoetigt werden, koennen nicht freigegeben werden und nicht erkranken.
- Sind mehr gesunde Mitarbeiter zugewiesen als die Personalbindung verlangt, kann ein beliebiger gesunder Mitarbeiter freigegeben werden.
- Die Personalbindung ist eine reine Mindestanzahl. Es werden keine bestimmten Personen individuell gebunden. In der Pflegestation richtet sich die Bindung nach der Zahl der reinigenden Mitarbeiter (Abschnitt 6.1).
- Kranke Mitarbeiter zaehlen nicht zur Erfuellung der Personalbindung.

### 2.4 Gebaeudeausbau und Personalbindung

Fuer den Ausbau eines Gebaeudes gilt die neue Personalbindung der Zielstufe.

Der Ausbau kann nur gestartet werden, wenn beim Druecken der Ausbauschaltflaeche mindestens **N + 2 gesunde Mitarbeiter** diesem Gebaeude zugewiesen sind. Dabei ist N die Personalbindung der neuen Gebaeudestufe.

Diese zusaetzliche Anforderung gilt nur beim Start des Ausbaus.

Nach erfolgreichem Ausbau gilt die normale Personalbindungsregel: Mindestens N gesunde Mitarbeiter muessen dem Gebaeude zugewiesen sein. Sind N + 1 gesunde Mitarbeiter zugewiesen, kann einer freigegeben werden. Sind genau N gesunde Mitarbeiter zugewiesen, kann keiner freigegeben werden.

### 2.5 Mitarbeiter einstellen

Neue Mitarbeiter werden gegen eine einmalige Goldzahlung eingestellt.

- Es gibt keine laufenden Gehaltskosten.
- Mitarbeiter verursachen keine regelmaessigen Unterhaltskosten.
- Die Einstellungskosten und moegliche Einstellungslimits sind noch zu balancieren.
- Eine moegliche Kopplung der maximalen Mitarbeiterzahl an die Verwaltungsstufe ist noch zu pruefen.

## 3. Krankheit

### 3.1 Krankheitspruefung

Die Krankheitspruefung findet einmal pro vollstaendiger Spielstunde statt, also einmal pro realer Minute.

- Die parkweite Wahrscheinlichkeit fuer eine neue Erkrankung betraegt 3 % pro Pruefung.
- Pro Pruefung kann hoechstens ein Mitarbeiter neu erkranken.
- Nur Mitarbeiter, die einem Gebaeude zugewiesen sind, koennen erkranken.
- Nicht zugewiesene Mitarbeiter koennen nicht erkranken.

Wenn die Krankheitspruefung eine Erkrankung ausloest, wird eine Liste geeigneter Mitarbeiter erstellt.

Ein Mitarbeiter kommt in diese Liste, wenn in seinem Gebaeude mindestens **N + 3 gesunde Mitarbeiter** zugewiesen sind. N ist die Personalbindung des Gebaeudes.

Mitarbeiter, die zur Erfuellung der Personalbindung benoetigt werden, kommen nicht in die Liste. Das betrifft die reinigenden Mitarbeiter der Pflegestation, wenn dort hoechstens N reinigen (Abschnitt 6.1).

Aus dieser Liste wird ein Mitarbeiter zufaellig ausgewaehlt. Alle Mitarbeiter auf der Liste haben dieselbe Auswahlwahrscheinlichkeit. Ist die Liste leer, erkrankt bei dieser Pruefung niemand.

### 3.2 Krankheitsdauer und Auswirkungen

- Eine Erkrankung dauert genau vier Spielstunden.
- Das entspricht bei der aktuellen Zeitumrechnung vier realen Minuten.
- Erkrankte Mitarbeiter erhalten die Kennzeichnung "Krank".
- Ihre Darstellung wird ausgegraut.
- Sie koennen waehrend der Erkrankung nicht arbeiten.
- Sie koennen nicht freigegeben oder einem anderen Gebaeude zugewiesen werden.
- Erkrankte Forscher unterbrechen ihre Forschungsarbeit.

Nach Ablauf der vier Spielstunden wird der Mitarbeiter wieder gesund und kann seine Taetigkeit fortsetzen.

### 3.3 Krankheitspraevention

Die Pflegestation besitzt die Faehigkeit "Krankheitspraevention".

Zielwert fuer die hoechste Praeventionsstufe:

Wenn alle Mitarbeiter, die der Pflegestation zugewiesen sind, sowohl Krankheitspraevention auf Level 10 als auch das maximale allgemeine Mitarbeiterlevel erreicht haben, sinkt die parkweite Krankheitswahrscheinlichkeit von 3 % auf 0,3 % pro Spielstunde.

Die genaue Berechnungsformel fuer die Zusammenfassung der Faehigkeiten und allgemeinen Level der Mitarbeiter ist noch festzulegen und zu testen.

## 4. Mitarbeiterlevel und Faehigkeiten

### 4.1 Allgemeines Mitarbeiterlevel

Jeder Mitarbeiter besitzt ein allgemeines Level.

Das allgemeine Level:

- bildet die uebergreifende Entwicklung des Mitarbeiters ab,
- schaltet spaeter besondere Faehigkeiten oder Taetigkeiten frei,
- ist unabhaengig von den einzelnen taetigkeitsbezogenen Faehigkeiten.

### 4.2 Taetigkeitsbezogene Erfahrung

Fuer jede relevante Taetigkeit gibt es eine eigene Faehigkeit mit eigenem Erfahrungsfortschritt.

Beispiele fuer Faehigkeiten:

- DNA-Forschung
- Palaeontologie
- Tierpflege
- Botanik
- Sauberkeit
- Buchhaltung
- Verwaltung
- Betriebswirtschaft
- Krankheitspraevention

Die endgueltige Zuordnung zu Gebaeuden und Taetigkeiten wird im weiteren Entwicklungsverlauf festgelegt.

### 4.3 Erfahrungspunkte

Erfahrungspunkte werden durch die tatsaechlich ausgefuehrte Taetigkeit erworben.

- Es steigt nur die Faehigkeit, die zur ausgewaehlten Taetigkeit gehoert.
- Ein Mitarbeiter erhaelt nicht automatisch Erfahrung in anderen Faehigkeiten.
- Die benoetigten Erfahrungspunkte steigen mit jedem Level.
- Der Sprung von Level 9 auf Level 10 einer Faehigkeit soll bei durchgehender Taetigkeit ungefaehr drei reale Tage dauern.
- Die ersten Level sollen deutlich schneller erreicht werden. Level 1 auf 2 und Level 2 auf 3 sollen jeweils nur wenige Minuten beanspruchen.

Die genaue XP-Tabelle ist ein Balance-Thema und muss im Prototyp ueberprueft werden.

### 4.4 Gebaeudeeffekte

Faehigkeiten der Mitarbeiter koennen gemeinsam einen Effekt fuer das jeweilige Gebaeude erzeugen.

Dafuer werden die relevanten Faehigkeiten der zugewiesenen Mitarbeiter zusammengefasst. Die konkrete Aggregationsformel haengt von der jeweiligen Mechanik ab.

Bei der Krankheitspraevention wird beispielsweise der Entwicklungsstand der Mitarbeiter in der Pflegestation beruecksichtigt.

## 5. Gebaeude und Ausbaustufen

### 5.1 Gebaeudetypen

Es gibt genau fuenf Gebaeudetypen:

1. Verwaltung
2. Pflegestation
3. Forschungsstation
4. Parkflaeche
5. Gastronomie

Die ersten vier Gebaeude sind von Beginn an vorhanden und starten auf Stufe 1. Die Gastronomie wird freigeschaltet, sobald alle anderen vier Gebaeude mindestens Stufe 2 erreicht haben.

### 5.2 Ausbaustufen

- Jedes Gebaeude besitzt bis zu zehn Ausbaustufen.
- Fuer die erste spielbare Version koennen zunaechst weniger Stufen umgesetzt werden.
- Die technische Struktur muss jedoch zehn Stufen unterstuetzen.
- Stufe 2 und Stufe 10 sollen die sichtbare Gebaeudeflaeche vergroessern.
- Weitere Stufen koennen ebenfalls kleinere sichtbare Erweiterungen erhalten.
- Nicht jede Stufe muss die Gebaeudeflaeche vergroessern.

### 5.3 Parkflaeche

Die Parkflaeche besitzt keine Mitarbeiter und keine Personalbindung.

Sie schaltet mit hoeheren Stufen zusaetzliche Gehege und Treibhaeuser frei. Die konkrete Zuordnung der Arten zu den jeweiligen Gehegen und Treibhaeusern steht in `arten.md`.

Die Ausbauvoraussetzungen und Kosten der Parkflaeche muessen separat festgelegt werden.

Die Pflegestation besitzt ab Stufe 1 ein integriertes Treibhaus. Dieses kann Plateosaurus und eine weitere, noch nicht festgelegte Pflanzenfresserart versorgen. Die zweite Art ist vom Spieler frei waehlbar und nicht an eine bestimmte Position in der Artenliste oder an einen bestimmten geologischen Zeitabschnitt gebunden. Dadurch koennen diese beiden Arten bereits gehalten werden, bevor das erste regulaere Treibhaus durch die Parkflaeche freigeschaltet wird. Die genaueren Hintergruende dieser Ausnahme sind in `arten.md` beschrieben.

### 5.4 Gastronomie

Die Gastronomie wird freigeschaltet, wenn Verwaltung, Pflegestation, Forschungsstation und Parkflaeche mindestens Stufe 2 erreicht haben.

Die Gastronomie erhoeht den Eintrittspreis. Sie erzeugt keine separaten Einnahmen durch den Verkauf von Speisen oder Getraenken.

Die Faehigkeiten der Gastronomie-Mitarbeiter wirken sich auf die Hoehe des Eintrittspreisbonus aus. Die genaue Formel ist noch offen.

## 6. Pflegestation und Sauberkeit

### 6.1 Grundfunktion

Die Pflegestation ist fuer die Sauberkeit des Parks und weitere Pflegeaufgaben zustaendig.

Die Mitarbeiter, die zur Erfuellung der Personalbindung der Pflegestation benoetigt werden, arbeiten automatisch an der Parkreinigung. Diese Regel hat Vorrang vor der freien Taetigkeitswahl aus Abschnitt 2.2.

Die Personalbindung N wird durch die Zahl der reinigenden Mitarbeiter erfuellt, nicht durch bestimmte Personen:

- Wird ein Mitarbeiter der Pflegestation zugewiesen, waehrend weniger als N Mitarbeiter reinigen, erhaelt er automatisch die Taetigkeit Reinigung.
- Reinigen hoechstens N Mitarbeiter, sind diese gebunden: Ihre Taetigkeit kann weder entfernt noch getauscht werden, sie koennen nicht freigegeben werden und nicht erkranken.
- Reinigen mehr als N Mitarbeiter, kann jeder von ihnen die Taetigkeit wechseln oder freigegeben werden, solange danach mindestens N reinigen.

Beispiel bei N = 3: Wird einer vierten Person die Taetigkeit Reinigung zugewiesen, kann eine der anderen auf Botanik wechseln. Reinigen wieder nur drei, sind diese drei gebunden.

Reinigende Mitarbeiter erhalten Erfahrung fuer die Faehigkeit Sauberkeit.

### 6.2 Zusaetzliche Mitarbeiter

Mitarbeiter, die ueber die Personalbindung hinaus der Pflegestation zugewiesen sind, haben zunaechst keine Taetigkeit. Die spielende Person teilt ihnen eine Taetigkeit zu.

Moegliche Taetigkeiten sind:

- Reinigung (zusaetzlich zur Personalbindung),
- Tiergesundheit,
- Botanik,
- Krankheitspraevention.

Auch diese Mitarbeiter erhalten nur Erfahrung fuer die jeweils ausgewaehlte Taetigkeit.

### 6.3 Sauberkeitswert

- Die Sauberkeit ist ein unsichtbarer, abstrakter Wert.
- Sie wird nicht durch veraenderte Grafiken, Animationen oder sichtbare Verschmutzung dargestellt.
- Der Wert liegt zwischen 0 % und 100 %.
- Der Startwert betraegt 50 %.
- Der kritische Wert betraegt 5 %.
- Bei unzureichender Reinigung sinkt die Sauberkeit langsam.
- Bei ausreichender Reinigung bleibt sie stabil oder steigt.
- Sinkt die Sauberkeit unter den kritischen Wert, kommen keine neuen Besucher mehr in den Park.

### 6.4 Vorlaeufiges Berechnungsmodell

Als Ausgangspunkt fuer den Prototyp gilt:

Leistung eines gesunden Reinigungsmitarbeiters:

`1 + 0.1 * (Reinigungslevel - 1)`

Beispiele:

| Reinigungslevel | Leistung |
|---:|---:|
| 1 | 1.0 |
| 5 | 1.4 |
| 10 | 1.9 |

Reinigungsbedarf:

`Personalbindung der Pflegestation + 0.5`

Wenn die Gesamtleistung unter dem Bedarf liegt, sinkt die Sauberkeit. Liegt sie darueber, steigt sie. Bei Gleichstand bleibt sie stabil.

Dieses Modell ist ein erster Balancevorschlag und muss mit unterschiedlichen Parkgroessen, Personalbindungen und Faehigkeitsstufen getestet werden.

## 7. Besucher und Eintrittspreis

### 7.1 Besuchereintritt

Besucher koennen nur eintreten, wenn mindestens ein gesunder Mitarbeiter der Verwaltung zugewiesen ist.

Mehr gesunde Mitarbeiter in der Verwaltung erhoehen die Zahl der neu eintretenden Besucher.

Der Park bleibt dauerhaft geoeffnet. Es gibt keinen Tag-Nacht-Wechsel und keine Wetterbedingungen, die Besucher zum Verlassen des Parks zwingen.

### 7.2 Besucherdarstellung

Besucher werden nicht einzeln dargestellt.

Das Spiel zeigt ausschliesslich Statistiken, zum Beispiel:

- Besucher in den letzten 24 Spielstunden,
- Gesamtzahl der Besucher,
- Gesamteinnahmen,
- aktueller Eintrittspreis.

Es gibt keine individuelle Aufenthaltsdauer. Alle Besucher gelten als im Park gewesen; alle Angebote werden fuer die Statistik als besucht betrachtet.

### 7.3 Eintrittspreis

Jeder Besucher bezahlt beim Eintritt den zu diesem Zeitpunkt geltenden Eintrittspreis.

Der Eintrittspreis gilt fuer den einzelnen Eintrittsvorgang. Er kann sich durch neue Angebote und Freischaltungen veraendern.

- Jede freigeschaltete Dinosaurierart erhoeht den Eintrittspreis um 1 Gold.
- Jede freigeschaltete Pflanzenart erhoeht den Eintrittspreis um 1 Gold.
- Die Gastronomie kann den Eintrittspreis zusaetzlich erhoehen.
- Forschung allein erhoeht den Eintrittspreis nicht. Erst die freigeschaltete Art zaehlt.

### 7.4 Startwerte

- Ein gesunder Mitarbeiter in der Verwaltung erzeugt zu Beginn 100 Besucher pro Spielstunde.
- Die erste Forschung ist bereits bezahlt.
- Sie dauert eine Spielstunde und schaltet den ersten Pflanzenfresser frei.
- Mit der ersten freigeschalteten Art steigt der Eintrittspreis auf 1 Gold.
- Bei 100 Besuchern pro Spielstunde entstehen damit 100 Gold pro realer Minute.

## 8. Wirtschaft und Spielfortschritt

### 8.1 Startkapital und erste Einstellung

- Startkapital: 99.500 Gold.
- Einstellungskosten fuer einen Mitarbeiter: zunaechst 100.000 Gold.
- Die erste Forschung ist bereits bezahlt.
- Der erste Mitarbeiter kann zunaechst die Forschung durchfuehren und anschliessend der Verwaltung zugewiesen werden.
- Mit den ersten Besuchereinnahmen wird die Einstellung eines weiteren Mitarbeiters ermoeglicht.

Bei 100 Besuchern pro Spielstunde und einem Eintrittspreis von 1 Gold entstehen 100 Gold pro realer Minute. Der anfaengliche Fehlbetrag von 500 Gold wird damit in etwa fuenf Minuten erwirtschaftet. Zusammen mit der ersten Forschungsstunde ergibt sich ein erster Ablauf von ungefaehr sechs realen Minuten.

### 8.2 Grundsatz des Fortschritts

Das Spiel soll immer einen Weg zum weiteren Fortschritt bieten.

Es gibt keine Game-Over-Situation und keine dauerhaften Rueckschlaege durch:

- Insolvenz,
- Unfaelle,
- Verlust von Tieren,
- dauerhaften Verlust von Mitarbeitern,
- Kuendigungen oder Ruhestand,
- Verlust bereits freigeschalteter Inhalte.

Ausgaben koennen nur getaetigt werden, wenn sie bezahlt werden koennen. Kosten duerfen nicht zu einem Zustand fuehren, aus dem kein weiterer Fortschritt moeglich ist.

## 9. Forschungsmechanik - allgemeine Regeln

### 9.1 Einzelne Forschungsprojekte

Jede Tier- und Pflanzenart ist ein eigenes Forschungsprojekt.

- Arten werden unabhaengig voneinander erforscht.
- Es gibt keine verpflichtende Reihenfolge innerhalb eines Zeitabschnitts, sofern keine konkrete Voraussetzung festgelegt ist.
- Mehrere Forschungsprojekte koennen gleichzeitig laufen.
- Jedes Projekt benoetigt genau einen Mitarbeiter.
- Ein Mitarbeiter kann immer nur an einem Forschungsprojekt gleichzeitig arbeiten.

### 9.2 Voraussetzungen

Die Voraussetzungen eines Forschungsprojekts muessen vollstaendig von dem Mitarbeiter erfuellt werden, der das Projekt durchfuehrt.

Faehigkeiten mehrerer Mitarbeiter koennen nicht zusammengerechnet werden.

Je nach Art koennen Voraussetzungen sein:

- DNA-Forschung,
- Palaeontologie,
- Tierpflege,
- Botanik,
- allgemeines Mitarbeiterlevel,
- Freischaltung der passenden Parkflaeche,
- Forschungsdauer,
- Goldkosten.

Die konkreten Anforderungen jeder Art stehen in `arten.md`. Dieses Dokument ist die verbindliche Referenz fuer die individuellen Anforderungen der einzelnen Arten.

### 9.3 Zuordnung der Mitarbeiter

Ein Mitarbeiter muss der Forschungsstation zugewiesen sein, um ein Forschungsprojekt durchzufuehren.

Er muss gegebenenfalls zunaechst aus seinem bisherigen Gebaeude freigegeben und anschliessend der Forschungsstation zugewiesen werden.

### 9.4 Abschluss einer Forschung

Nach Abschluss eines Forschungsprojekts bleibt der Mitarbeiter in der Forschungsstation. Er beginnt nicht automatisch mit dem naechsten Projekt.

Eine automatische Forschungswarteschlange ist fuer eine spaetere Erweiterung denkbar, gehoert aber nicht zur ersten Version.

## 10. Ereignis- und Berechnungsreihenfolge

Die stundenweise Spielberechnung muss im aktiven Spiel und waehrend des Offline-Fortschritts dieselbe Reihenfolge verwenden.

Die derzeit vorgesehene Reihenfolge:

1. Abgelaufene Krankheiten beenden.
2. Parkweite Krankheitspruefung durchfuehren.
3. Verfuegbarkeit der Mitarbeiter aktualisieren.
4. Sauberkeit berechnen.
5. Neue Besucher berechnen.
6. Eintrittseinnahmen verbuchen.
7. Laufende Forschungsprojekte aktualisieren.
8. Erfahrungspunkte der Mitarbeiter aktualisieren.

Die Reihenfolge ist im Prototyp zu pruefen. Aenderungen muessen fuer aktive und offline berechnete Spielzeit gleichermassen gelten.


