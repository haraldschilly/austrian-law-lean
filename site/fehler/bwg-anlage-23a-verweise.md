---
titel: Anlage zu § 23a BWG verweist auf Stellen, die es nicht gibt
bestimmung: Anlage zu § 23a Bankwesengesetz, Z 2, 3 und 7
art: Verweis ins Leere
modul: AustrianLawLean/BWG/Kapitalpuffer.lean
issue: keines
kurz: Die Anlage zum antizyklischen Kapitalpuffer nennt Absätze und Buchstaben, die es nicht gibt, und „§ 136“ statt eines Richtlinienartikels.
---

## Wortlaut

Geltende Fassung am 2. Jänner 2027 (`NOR40239169`):

> Z 2: „Setzt die FMA gemäß § 23 Abs. 9 für die Kapitalpufferanforderung […] eine Quote von über 2,5 vH […] fest […]“

> Z 3: „Überschreitet die von einer benannten Behörde gemäß § 136 Abs. 1 der Richtlinie 2013/36/EU für den betreffenden
> Mitgliedstaat festgesetzte Pufferquote 2,5 vH […] für die wesentlichen Kreditrisikopositionen in diesem Drittland“

> Z 7 lit. a: „[…] ab dem Datum, das in der gemäß § 23a Abs. 4 lit. e oder § 23 Abs. 5 veröffentlichten Information angegeben ist […]“

## Was ungereimt ist

§ 23 hat keinen Abs 9; die höhere Quote regelt § 23a Abs 9. § 23a Abs 4 hat Ziffern, keine Buchstaben; der Tag der Anhebung steht in
Z 5. § 23 Abs 5 gibt es nicht; das Datum für Drittländer regelt § 23b Abs 5. Statt „§ 136“ ist offenbar Art. 136 der Richtlinie gemeint.
Außerdem spricht Z 3 von der Quote „für den betreffenden Mitgliedstaat“ und wendet sie auf Risikopositionen „in diesem Drittland“ an.

## Seit wann

So steht die Anlage im BGBl. I Nr. 98/2021.

## Aussage der Materialien

Nicht durchgesehen.

## Was das Modell tut

`BWG.Kapitalpuffer` rechnet mit der gemeinten Stelle; `anzuwendendeQuote` wendet die Grenze von 2,5 vH bei jedem Rechtsraum außerhalb
Österreichs an.
