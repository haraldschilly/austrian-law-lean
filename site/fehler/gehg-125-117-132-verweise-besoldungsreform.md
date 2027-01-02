---
titel: GehG §§ 117, 125 und 132 verweisen auf Stellen, die es seit der Besoldungsreform 2015 nicht mehr gibt
bestimmung: § 117 Satz 1, § 125 Z 4 und § 132 Z 3 Gehaltsgesetz 1956 (GehG), Fernmeldebehörde, Dienstklassensystem und Beamte in Unteroffiziersfunktion
art: Verweis ins Leere (Ziel aufgehoben, Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/GehG/Dienstklassen.lean
kurz: § 117 verweist auf § 107 und § 125 Z 4 auf § 128; beide Paragrafen sind 2015 entfallen. § 132 Z 3 nennt § 112 Abs 1 Z 1 und Z 2, doch § 112 Abs 1 besteht heute aus einer Tabelle ohne Ziffern.
---

## Wortlaut

§ 117 Satz 1 GehG (`NOR12111228`, Fassung vom 1. 1. 2027):

> „Wird ein Beamter gemäß § 249 BDG 1979 in die Besoldungsgruppe der Beamten des Post- und Fernmeldewesens übergeleitet, so gebührt ihm die besoldungsrechtliche Stellung, die sich aus der Anwendung des § 107 ergibt.“

§ 125 Z 4 GehG (`NOR40172429`):

> „Überstellung in eine höhere Verwendungsgruppe (§ 12a Abs. 1 bis 4 und § 128) und“

§ 132 Z 3 GehG (`NOR12109284`) lässt bei Beamten in Unteroffiziersfunktion die Vergütung nach § 112 „in der im § 112 Abs. 1 Z 1 angeführten Höhe“ und
bei höherer Einstufung „in der im § 112 Abs. 1 Z 2 angeführten Höhe“ gebühren.

§ 112 Abs 1 GehG (`NOR40274419`) nennt die beiden Beträge (231,20 € und 263 €) in einer Tabelle, ohne Ziffern.

## Was ungereimt ist

Die §§ 107 und 128 stehen nicht mehr im Gesetz, § 112 Abs 1 hat keine Ziffern. Die drei Verweise haben kein Ziel.

## Seit wann

BGBl. I Nr. 32/2015 (Besoldungsreform): Nach der Novellierungsanordnung 63 entfällt § 107, nach der Anordnung 81 entfällt § 128, jeweils samt
Überschrift; die Anordnung 67 gibt § 112 Abs 1 einen neuen zweiten Satz mit der Tabelle. Die verweisenden Stellen hat diese Novelle nicht angepasst.
BGBl. I Nr. 65/2015 hat § 125 noch im selben Jahr geändert (neue Wortfolge in Z 1, Entfall der Z 2), die Z 4 aber nicht.

## Folge

* § 125 Z 4: wohl keine; die Überstellung ist in § 12a Abs 1 bis 4 geregelt.
* § 117: Für eine Überleitung nach § 249 BDG fehlt die Regel, aus der sich die Einstufung ergibt. Für neue Fälle dürfte das kaum noch vorkommen.
* § 132 Z 3: Gemeint sind offenkundig der niedrigere Betrag für die Stufen 1 bis 7 der Dienstklasse III und der höhere für höhere Einstufungen.

## Aussage der Materialien

Nicht geprüft.

## Was das Modell tut

`GehG.Dienstklassen.wegZumHoeherenGehalt` rechnet die Überstellung weiter zu den Wegen zu einem höheren Gehalt. Die Stellung nach § 117 ist nicht
modelliert. `GehG.Unteroffiziersfunktion.verguetung112In132` nimmt den niedrigeren Betrag als Z 1 und den höheren als Z 2.
