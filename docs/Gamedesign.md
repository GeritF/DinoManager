# DinoManager – Gamedesign

## 1. Spielkonzept

**DinoManager** ist eine 2D-Parkmanagement-Simulation mit Idle-, Incremental- und RPG-Elementen. Im Mittelpunkt stehen die Erforschung und Haltung prähistorischer Tiere sowie der Aufbau einer wissenschaftlich orientierten Pflanzen- und Tierwelt.

Der Park ist neu eröffnet. Die spielende Person wurde mit seiner Verwaltung und Weiterentwicklung beauftragt. Die grundlegende Infrastruktur und die ersten Gebäude sind bereits vorhanden; der Park steht jedoch noch am Anfang seiner Entwicklung.

Das Spiel ist offline spielbar und bietet Fortschritt während des aktiven Spiels sowie Offline-Fortschritt.

## 2. Zielgruppe und Tonalität

- Zielgruppe: junge Erwachsene.
- Die Darstellung prähistorischer Tiere und Pflanzen orientiert sich an wissenschaftlich plausiblen Rekonstruktionen.
- Tiere werden als Tiere dargestellt, nicht als vermenschlichte oder komödiantische Figuren.
- Humor kommt gelegentlich in internen Mitteilungen, Personalnachrichten und Unternehmenskommunikation vor.
- Der Humor ist trocken und richtet sich an menschliche Mitarbeiter oder organisatorische Abläufe.
- Die Spielwelt und ihre Präsentation werden eigenständig entwickelt. Es werden keine erkennbaren Handlungs-, Design- oder Präsentationsmuster bekannter Dinosaurier-Franchises übernommen.

## 3. Grafik und Darstellung

- 2D-Pixel-Art mit realistischer, wissenschaftlich orientierter Bildsprache.
- Einheitliche Perspektive, Beleuchtung, Farbpalette und Proportionen.
- Die Grafik soll performant und mit überschaubarem Produktionsaufwand umsetzbar sein.
- Für den ersten Prototyp sind einfache Platzhaltergrafiken ausreichend.
- Hochwertigere Tier-, Pflanzen- und Gebäudesprites können schrittweise ergänzt werden.
- Die Tiere sollen sich in Körperform, Größe und Silhouette klar unterscheiden.

## 4. Parkübersicht und Gebäude

Der Park wird als zentrale, feste Übersicht dargestellt. Gebäude und Gehege haben vorgegebene Positionen. Es gibt keine freie Platzierung von Gebäuden.

Ein Klick auf ein Gebäude öffnet dessen Verwaltungsoberfläche. Dort werden unter anderem die zugewiesenen Mitarbeiter, ihre Tätigkeiten und die gebäudespezifischen Werte angezeigt.

Es gibt genau fünf Gebäudetypen:

1. Verwaltung
2. Pflegestation
3. Forschungsstation
4. Parkfläche
5. Gastronomie

Die ersten vier Gebäude sind von Spielbeginn an vorhanden und starten auf Stufe 1. Die Gastronomie wird erst freigeschaltet, wenn alle anderen vier Gebäude mindestens Stufe 2 erreicht haben.

Die Parkfläche umfasst die Gehege und Treibhäuser. Treibhäuser sind keine eigenen Gebäude, sondern Bestandteile der Parkfläche. Die Pflegestation besitzt zusätzlich ein kleines integriertes Treibhaus für die anfängliche Versorgung der ersten Pflanzenfresser.

Die Parkfläche nimmt den größten Teil der sichtbaren Parkübersicht ein. Wege und freie Flächen bleiben Bestandteil des festen Layouts.

## 5. Spielschleife und Fortschritt

Der grundlegende Spielfortschritt entsteht durch das Zusammenspiel aus:

- Mitarbeiter einstellen und entwickeln,
- Mitarbeiter Gebäuden und Tätigkeiten zuweisen,
- Arten erforschen,
- passende Gehege und Treibhäuser freischalten,
- Tiere und Pflanzen in den Park aufnehmen,
- Besucher anziehen und Eintrittseinnahmen erzielen,
- Gebäude ausbauen,
- weitere Forschungs- und Entwicklungsziele erreichen.

Jede Tier- und Pflanzenart ist ein eigenes Forschungsprojekt. Mehrere Arten können gleichzeitig erforscht werden, wenn jeweils ein geeigneter Mitarbeiter für das Projekt verfügbar ist.

Der Park wächst über zehn Ausbaustufen. Die zehnte Stufe stellt einen bedeutenden langfristigen Fortschritt dar.

## 6. Mitarbeiter als Entwicklungssystem

Alle Mitarbeiter beginnen mit denselben grundlegenden Voraussetzungen. Es gibt keine fest zugewiesenen Mitarbeiterklassen.

Fähigkeiten entwickeln sich durch die tatsächlich ausgeführte Arbeit. Mitarbeiter besitzen sowohl ein allgemeines Level als auch tätigkeitsbezogene Fähigkeiten.

Die spielende Person entscheidet, welche Tätigkeit ein Mitarbeiter innerhalb seines Gebäudes ausführt. Erfahrungspunkte erhält er ausschließlich für die Fähigkeit, die zu dieser Tätigkeit gehört.

Mitarbeiter können krank werden und dadurch zeitweise ausfallen. Sie verlassen den Park jedoch nicht dauerhaft. Es gibt weder Kündigungen noch Ruhestand oder endgültigen Personalverlust.

Die konkreten Regeln für Personalbindung, Tätigkeiten, Erfahrung und Krankheit stehen in `Spielmechaniken.md`.

## 7. Besucher und Parkwirtschaft

Besucher werden abstrakt dargestellt. Es gibt keine einzeln sichtbaren Besucherfiguren und keine individuelle Aufenthaltsdauer.

Besucher zahlen beim Betreten des Parks den zu diesem Zeitpunkt geltenden Eintrittspreis. Der Eintrittspreis kann sich durch neue Tier- und Pflanzenarten sowie durch die Gastronomie erhöhen.

Die Verwaltung ist für den Besuchereintritt erforderlich. Die Sauberkeit des Parks ist eine weitere Voraussetzung für den kontinuierlichen Besucherstrom.

Die Gastronomie erhöht den Eintrittspreis. Sie erzeugt keine separaten Einnahmen aus dem Verkauf von Speisen oder Getränken.

Die genauen Berechnungen für Besucher, Sauberkeit und Einnahmen stehen in `Spielmechaniken.md`.

## 8. Langfristige Motivation

Erfolge und Meilensteine bilden ein wichtiges langfristiges Fortschrittssystem.

Beispiele:

- eine bestimmte Anzahl von Arten erforschen,
- bestimmte Artengruppen vervollständigen,
- eine bestimmte Anzahl von Pflanzen erforschen,
- Mitarbeiter auf hohe Level entwickeln,
- bestimmte Einnahmen oder Besucherzahlen erreichen.

Erfolge werden zunächst auf einer eigenen Übersichtsseite angezeigt. Freischaltungen oder Belohnungen durch Erfolge sind für die erste Version nicht vorgesehen.

## 9. Erzählweise

Die Geschichte wird überwiegend über kurze Texte vermittelt, beispielsweise:

- interne Mitteilungen,
- Forschungsberichte,
- Personalnachrichten,
- organisatorische Hinweise,
- Nachrichten zu erreichten Meilensteinen.

Lange Zwischensequenzen und umfangreiche Dialoge sind nicht vorgesehen. Die Texte sollen die Spielwelt ergänzen, ohne den Spielfluss zu unterbrechen.

## 10. Technische Grundlage

- Engine: Godot 4
- Programmiersprache: GDScript
- Zielplattformen: Linux, Windows und Android
- Renderer: Compatibility, vorbehaltlich abschließender Prüfung auf den Zielgeräten
- Spielstände werden über Godots `user://`-Pfad gespeichert, damit die plattformgerechte Speicherung auf den jeweiligen Systemen erfolgt.
- Das Projekt soll quelloffen auf GitHub veröffentlicht werden.
- Die Entwicklung soll ohne kostenpflichtige Werkzeuge oder Dienste möglich sein.
