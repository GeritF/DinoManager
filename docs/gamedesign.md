

# DinoManager - Gamedesign

## 1. Spielkonzept

**DinoManager** ist eine 2D-Parkmanagement-Simulation mit Idle-, Incremental- und RPG-Elementen. Im Mittelpunkt stehen die Erforschung und Haltung praehistorischer Tiere sowie der Aufbau einer wissenschaftlich orientierten Pflanzen- und Tierwelt.

Der Park ist neu eroeffnet. Die spielende Person wurde mit seiner Verwaltung und Weiterentwicklung beauftragt. Die grundlegende Infrastruktur und die ersten Gebaeude sind bereits vorhanden; der Park steht jedoch noch am Anfang seiner Entwicklung.

Das Spiel ist offline spielbar und bietet Fortschritt waehrend des aktiven Spiels sowie Offline-Fortschritt.

## 2. Zielgruppe und Tonalitaet

- Zielgruppe: junge Erwachsene.
- Die Darstellung praehistorischer Tiere und Pflanzen orientiert sich an wissenschaftlich plausiblen Rekonstruktionen.
- Tiere werden als Tiere dargestellt, nicht als vermenschlichte oder komoediantische Figuren.
- Humor kommt gelegentlich in internen Mitteilungen, Personalnachrichten und der Unternehmenskommunikation vor.
- Der Humor ist trocken und richtet sich an menschliche Mitarbeiter oder organisatorische Ablaeufe.
- Die Spielwelt und ihre Praesentation werden eigenstaendig entwickelt. Es werden keine erkennbaren Handlungs-, Design- oder Praesentationsmuster bekannter Dinosaurier-Franchises uebernommen.

## 3. Grafik und Darstellung

- 2D-Pixel-Art mit realistischer, wissenschaftlich orientierter Bildsprache.
- Einheitliche Perspektive, Beleuchtung, Farbpalette und Proportionen.
- Die Grafik soll performant und mit ueberschaubarem Produktionsaufwand umsetzbar sein.
- Fuer den ersten Prototyp sind einfache Platzhaltergrafiken ausreichend.
- Hochwertigere Tier-, Pflanzen- und Gebaeudesprites koennen schrittweise ergaenzt werden.
- Die Tiere sollen sich in Koerperform, Groesse und Silhouette klar unterscheiden.

### 3.1 Bildschirm- und Fensterdarstellung

DinoManager soll auf Desktop-PCs und Android-Geraeten mit unterschiedlichen Bildschirmgroessen, Fenstergroessen und Seitenverhaeltnissen spielbar sein.

- Auf Desktop-PCs soll das Spiel in einem grosszuegigen Fenster dargestellt werden. Unterschiedliche Fenster- und Bildschirmgroessen muessen flexibel unterstuetzt werden.
- Auf Android-Geraeten muss sich die Darstellung an die jeweils verfuegbare Bildschirmflaeche anpassen.
- Die Benutzeroberflaeche soll auf unterschiedlichen Bildschirmgroessen sinnvoll angeordnet und bedienbar bleiben.
- Auf groesseren Bildschirmen koennen mehr Informationen gleichzeitig angezeigt werden. Auf kleineren Bildschirmen duerfen Informationen kompakter angeordnet oder ueber zusaetzliche Menues erreichbar sein.
- Die Parkuebersicht soll sich an die verfuegbare Bildschirmflaeche anpassen, ohne dass wichtige Inhalte abgeschnitten oder verzerrt werden.
- Pixelgrafiken sollen moeglichst scharf und ohne Verzerrungen dargestellt werden.

Die Entwicklung und die ersten Tests erfolgen mit einer Basisaufloesung von 1280 x 720. Diese Aufloesung dient als Ausgangspunkt fuer die Gestaltung und Entwicklung. Sie ist keine feste interne Aufloesung und keine Mindestanforderung fuer das fertige Spiel.

Das fertige Spiel muss auf unterschiedlichen Bildschirmaufloesungen, Fenstergroessen und Seitenverhaeltnissen funktionieren. Die Darstellung und insbesondere die Benutzeroberflaeche muessen sich flexibel an die jeweils verfuegbare Bildschirmflaeche anpassen.

Die konkreten Bildschirm- und Layoutregeln werden im Verlauf der Entwicklung anhand der tatsaechlichen Spielszenen und Zielgeraete festgelegt und auf unterschiedlichen Aufloesungen getestet.

## 4. Parkuebersicht und Gebaeude

Der Park wird als zentrale, feste Uebersicht dargestellt. Gebaeude und Gehege haben vorgegebene Positionen. Es gibt keine freie Platzierung von Gebaeuden.

Ein Klick auf ein Gebaeude oeffnet dessen Verwaltungsoberflaeche. Dort werden unter anderem die zugewiesenen Mitarbeiter, ihre Taetigkeiten und die gebaeudespezifischen Werte angezeigt.

Es gibt genau fuenf Gebaeudetypen:

1. Verwaltung
2. Pflegestation
3. Forschungsstation
4. Parkflaeche
5. Gastronomie

Die ersten vier Gebaeude sind von Spielbeginn an vorhanden und starten auf Stufe 1. Die Gastronomie wird erst freigeschaltet, wenn alle anderen vier Gebaeude mindestens Stufe 2 erreicht haben.

Die Parkflaeche umfasst die Gehege und Treibhaeuser. Treibhaeuser sind keine eigenen Gebaeude, sondern Bestandteile der Parkflaeche. Die Pflegestation besitzt zusaetzlich ein kleines integriertes Treibhaus fuer die anfaengliche Versorgung der ersten Pflanzenfresser.

Die Parkflaeche nimmt den groessten Teil der sichtbaren Parkuebersicht ein. Wege und freie Flaechen bleiben Bestandteil des festen Layouts.

## 5. Spielschleife und Fortschritt

Der grundlegende Spielfortschritt entsteht durch das Zusammenspiel aus:

- Mitarbeiter einstellen und entwickeln,
- Mitarbeiter Gebaeuden und Taetigkeiten zuweisen,
- Arten erforschen,
- passende Gehege und Treibhaeuser freischalten,
- Tiere und Pflanzen in den Park aufnehmen,
- Besucher anziehen und Eintrittseinnahmen erzielen,
- Gebaeude ausbauen,
- weitere Forschungs- und Entwicklungsziele erreichen.

Jede Tier- und Pflanzenart ist ein eigenes Forschungsprojekt. Mehrere Arten koennen gleichzeitig erforscht werden, wenn jeweils ein geeigneter Mitarbeiter fuer das Projekt verfuegbar ist.

Jede Art besitzt individuelle Forschungsanforderungen. Die vollstaendigen Voraussetzungen einschliesslich Mitarbeiterqualifikation, Gebaeudeanforderungen, Forschungsdauer und Goldkosten sind in `arten.md` dokumentiert.

Der Park waechst ueber zehn Ausbaustufen. Die zehnte Stufe stellt einen bedeutenden langfristigen Fortschritt dar.

## 6. Mitarbeiter als Entwicklungssystem

Alle Mitarbeiter beginnen mit denselben grundlegenden Voraussetzungen. Es gibt keine fest zugewiesenen Mitarbeiterklassen.

Faehigkeiten entwickeln sich durch die tatsaechlich ausgefuehrte Arbeit. Mitarbeiter besitzen sowohl ein allgemeines Level als auch taetigkeitsbezogene Faehigkeiten.

Die spielende Person entscheidet, welche Taetigkeit ein Mitarbeiter innerhalb seines Gebaeudes ausfuehrt. Erfahrungspunkte erhaelt er ausschliesslich fuer die Faehigkeit, die zu dieser Taetigkeit gehoert.

Mitarbeiter koennen krank werden und dadurch zeitweise ausfallen. Sie verlassen den Park jedoch nicht dauerhaft. Es gibt weder Kuendigungen noch Ruhestand oder endgueltigen Personalverlust.

Die konkreten Regeln fuer Personalbindung, Taetigkeiten, Erfahrung und Krankheit stehen in `spielmechaniken.md`.

## 7. Besucher und Parkwirtschaft

Besucher werden abstrakt dargestellt. Es gibt keine einzeln sichtbaren Besucherfiguren und keine individuelle Aufenthaltsdauer.

Besucher zahlen beim Betreten des Parks den zu diesem Zeitpunkt geltenden Eintrittspreis. Der Eintrittspreis kann sich durch neue Tier- und Pflanzenarten sowie durch die Gastronomie erhoehen.

Die Verwaltung ist fuer den Besuchereintritt erforderlich. Die Sauberkeit des Parks ist eine weitere Voraussetzung fuer den kontinuierlichen Besucherstrom.

Die Gastronomie erhoeht den Eintrittspreis. Sie erzeugt keine separaten Einnahmen aus dem Verkauf von Speisen oder Getraenken.

Die genauen Berechnungen fuer Besucher, Sauberkeit und Einnahmen stehen in `spielmechaniken.md`.

## 8. Langfristige Motivation

Erfolge und Meilensteine bilden ein wichtiges langfristiges Fortschrittssystem.

Beispiele:

- eine bestimmte Anzahl von Arten erforschen,
- bestimmte Artengruppen vervollstaendigen,
- eine bestimmte Anzahl von Pflanzen erforschen,
- Mitarbeiter auf hohe Level entwickeln,
- bestimmte Einnahmen oder Besucherzahlen erreichen.

Erfolge werden zunaechst auf einer eigenen Uebersichtsseite angezeigt. Freischaltungen oder Belohnungen durch Erfolge sind fuer die erste Version nicht vorgesehen.

## 9. Erzaehlweise

Die Geschichte wird ueberwiegend ueber kurze Texte vermittelt, beispielsweise:

- interne Mitteilungen,
- Forschungsberichte,
- Personalnachrichten,
- organisatorische Hinweise,
- Nachrichten zu erreichten Meilensteinen.

Lange Zwischensequenzen und umfangreiche Dialoge sind nicht vorgesehen. Die Texte sollen die Spielwelt ergaenzen, ohne den Spielfluss zu unterbrechen.

## 10. Technische Grundlage

- Engine: Godot 4
- Programmiersprache: GDScript
- Zielplattformen: Linux, Windows und Android
- Android-Mindestversion: Android 7.0
- Grafikvoraussetzung fuer Android: OpenGL ES 3.0
- Renderer: Compatibility
- Spielstaende werden ueber Godots `user://`-Pfad gespeichert, damit die plattformgerechte Speicherung auf den jeweiligen Systemen erfolgt.
- Das Projekt soll quelloffen auf GitHub veroeffentlicht werden.
- Die Entwicklung soll ohne kostenpflichtige Werkzeuge oder Dienste moeglich sein.


