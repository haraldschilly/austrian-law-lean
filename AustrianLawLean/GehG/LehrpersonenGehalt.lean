import AustrianLawLean.VBG.LehramtAltEntgelt
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# GehG 1956 §§ 55, 55a, 56, 58 Abs 4 bis 9: Gehalt, Überstellung, Dienstalterszulage und Dienstzulagen der Lehrpersonen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 55 (`NOR40274375`),
§ 55a (`NOR40206492`), § 56 (`NOR40274376`), § 58 (`NOR40274378`).

Zitate:
* **§ 55 Abs 3 GehG:** „§ 10 Abs. 1 Z 1 und § 10 Abs. 3 sind auf Lehrer mit der Abweichung anzuwenden, daß an die Stelle des Kalenderjahres das Schuljahr tritt.
  Als Schuljahr gilt der Zeitraum vom 1. September bis zum 31. August.“
* **§ 55a Abs 1 GehG:** „ist abweichend von den Bestimmungen über den Vorbildungsausgleich nach § 12a zusätzlich zu einem allenfalls bereits in Abzug
  gebrachten Vorbildungsausgleich folgender Vorbildungsausgleich in Abzug zu bringen“
* **§ 56 Satz 1 und 2 GehG:** „Der Lehrperson gebührt nach zwei Jahren, die sie in der jeweils höchsten Gehaltsstufe verbracht hat, eine
  ruhegenussfähige Dienstalterszulage („kleine Daz“). Die Dienstalterszulage erhöht sich nach vier in der jeweils höchsten Gehaltsstufe verbrachten
  Jahren („große Daz“).“
* **§ 58 Abs 6 Satz 2 GehG:** „In der Verwendungsgruppe L 3 erhöht sich die erforderliche Verweildauer in der jeweiligen Gehaltsstufe um sechs Monate.“
* **§ 58 Abs 7 GehG:** „gebührt die jeweilige Dienstzulage nur im Verhältnis des Beschäftigungsausmaßes in der den Anspruch begründenden
  Verwendung zur vollen Lehrverpflichtung in dieser Verwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Lehrerinnen und Lehrer als Bundesbeamtinnen und Bundesbeamte (Besoldungsgruppe Lehrer, Verwendungsgruppen L). Nicht
Vertragslehrpersonen (`VBG.LehramtAltEntgelt`), nicht Landeslehrpersonen: für sie gilt das GehG nur mit den Maßgaben des § 106 LDG, die hier nicht
gerechnet sind. Beträge in Cent je Monat.

## Rechtsprechung

Abgefragt (VwGH, Norm, erste Seite, nur Rechtssätze): §§ 55 (8 Treffer), 56 (1), 58 (22 Treffer, 10 gesehen). Die Rechtssätze zu § 55 und § 56 betreffen
einen Übergenuss (VwGH 2005/12/0269); keiner ändert die Rechnung. Justiz und VfGH: nicht abgefragt.

## Spannungen

**Wortlaut:** § 58 Abs 6 Satz 1 nennt die Verweildauer („7. Monat“) nur für L 2b 1; Satz 2 erhöht sie für L 3 um sechs Monate. Das Modell
rechnet für L 3 den 13. Monat in denselben Gehaltsstufen (**Lesart**).

## Befunde

* Die große Dienstalterszulage ersetzt die kleine, sie kommt nicht dazu: die Dienstalterszulage „erhöht sich“ (`gehg_daz_lehrperson_erhoeht`).

## Annahmen

* Die Gehaltsstufe ist nach § 8 GehG ermittelt; Hemmungen (§ 10) sind in den Monaten in der höchsten Stufe schon abgezogen (§ 56 Satz 3 letzter Teil).
* Bei der Überstellung nach § 55a Abs 1 rechnen die Beträge wie bei den Vertragslehrpersonen (gleicher Wortlaut, `VBG.LehramtAltEntgelt`).

## Nicht modelliert

* Der Verweis „§§ 8 und 10 sind sinngemäß anzuwenden“ ist nur insofern gerechnet, als die Monate ohne gehemmte Zeit einzugeben sind.
* § 58 Abs 1 und 2 rechnet `GehG.Leiterzulage`, Abs 3 ist aufgehoben.
@nicht-modelliert p55/abs3/satz1: die Abweichung von § 10 Abs 1 Z 1 und Abs 3 betrifft nur, welcher Zeitraum als Jahr zählt; die Rechnung der Hemmung steht in `GehG.Einstufung`, das Schuljahr selbst ist gerechnet
@nicht-modelliert p55a/abs3/satz3: Anmerkung zum aufgehobenen Abs 4, kein Normtext

Mutation (`tools/mutiere.py`): 356 gültige Mutanten, alle getötet; `hoechsteStufe` hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 55a, 56, 58 GehG 1956 | `gehg_daz_lehrperson_erhoeht`, `gehg_gehalt_lehrperson_stufen`

namespace AustrianLawLean.GehG.LehrpersonenGehalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)

/-! ## Gehalt (§ 55) -/

/-- § 55 Abs 1: Gehalt in Cent je Gehaltsstufe 1, 2, … der Lehrperson (Beamtin, Beamter) der Verwendungsgruppe. Beträge aus dem RIS-Text, Fassung
    2027. @key p55/abs1 -/
def gehaltstabelle : LGruppe → List Nat
  | .l3 => [239140, 242030, 244820, 247950, 251730, 258160, 266000, 274250, 283010, 292050, 301550, 311460, 321350, 333380, 347020, 360780, 367680]
  | .l2b1 => [260520, 264430, 268500, 272680, 282370, 293990, 306430, 319480, 332230, 345280, 361790, 379420, 397040, 414670, 431030, 447070, 451220]
  | .l2a1 => [286030, 293220, 300850, 310900, 327090, 343870, 361060, 380140, 399330, 418250, 437340, 456390, 475610, 494230, 511440, 524780]
  | .l2a2 => [303880, 312460, 321070, 331700, 349880, 370530, 392020, 415950, 439780, 463710, 487630, 511730, 535960, 559330, 581110, 597890]
  | .l1 => [340560, 352760, 371120, 397330, 423700, 450210, 476600, 503110, 529770, 556460, 582960, 609490, 636160, 662680, 692070, 719590]
  | .lph => [354040, 361350, 390160, 419130, 448060, 477170, 506440, 535660, 564900, 594040, 623410, 652490, 681730, 713410, 752130, 791110, 820370]

/-- Die höchste Gehaltsstufe mit Betrag. -/
def hoechsteStufe (g : LGruppe) : Nat := (gehaltstabelle g).length

/-- § 55 Abs 1: Gehalt in der Stufe `stufe` (ab 1); `none`: für die Stufe ist kein Betrag angeführt. -/
def gehalt (g : LGruppe) (stufe : Nat) : Option Nat := if stufe = 0 then none else (gehaltstabelle g)[stufe - 1]?

/-- Befund: L 3, L 2b 1 und L PH haben 17 Stufen, die übrigen Gruppen 16; darüber steht kein Betrag. -/
theorem gehg_gehalt_lehrperson_stufen :
    hoechsteStufe .l3 = 17 ∧ hoechsteStufe .l2b1 = 17 ∧ hoechsteStufe .l2a1 = 16 ∧ hoechsteStufe .l2a2 = 16 ∧ hoechsteStufe .l1 = 16 ∧
    hoechsteStufe .lph = 17 ∧ gehalt .l1 16 = some 719590 ∧ gehalt .l1 17 = none ∧ gehalt .lph 17 = some 820370 ∧ gehalt .l3 0 = none := by
  decide

example : gehalt .l1 1 = some 340560 ∧ gehalt .l2a2 10 = some 463710 ∧ gehalt .l2a1 5 = some 327090 ∧ gehalt .l2b1 3 = some 268500 ∧
    gehalt .l3 17 = some 367680 ∧ gehalt .lph 2 = some 361350 := by decide

example : (gehaltstabelle .l3).sum = 4942360 ∧ (gehaltstabelle .l2b1).sum = 5828150 ∧ (gehaltstabelle .l2a1).sum = 6320530 ∧
    (gehaltstabelle .l2a2).sum = 6974630 ∧ (gehaltstabelle .l1).sum = 8304570 ∧ (gehaltstabelle .lph).sum = 9685600 := by decide

/-- § 55 Abs 3 Satz 2: Das Schuljahr, in dem `d` liegt, nach dem Kalenderjahr seines Beginns: es läuft vom 1. September bis zum 31. August.
    @key p55/abs3/satz2 -/
def schuljahr (d : Datum) : Nat := if 9 ≤ d.monat then d.jahr else d.jahr - 1

example : schuljahr ⟨2027, 8, 31⟩ = 2026 ∧ schuljahr ⟨2027, 9, 1⟩ = 2027 ∧ schuljahr ⟨2027, 1, 1⟩ = 2026 := by decide

/-! ## Überstellung (§ 55a) -/

/-- § 55a Abs 1: Zusätzlicher Vorbildungsausgleich in Monaten bei der Überstellung einer Lehrperson aus L 2a 2 oder L 2a 1 nach L 1: 48, wenn das
    Ernennungserfordernis nur durch Z 23.3 Abs 2 lit a oder Z 23.6 Abs 2 der Anlage 1 BDG oder Z 23.2 nur durch zwei Bachelorgrade erfüllt wird
    (`nurDaDurch`), sonst 24; er kommt zu einem schon abgezogenen dazu. Andere Überstellungen: `none`. @key p55a/abs1/satz1 @key p55a/abs1/z1
    @key p55a/abs1/z2 -/
def zusatzVorbildungsausgleich (von nach : LGruppe) (nurDaDurch : Bool) : Option Nat :=
  VBG.LehramtAltEntgelt.zusatzVorbildungsausgleich von nach nurDaDurch

/-- § 55a Abs 2: Gilt die Lehrperson bei der erstmaligen Ernennung in L 2a 2 oder der Überstellung dorthin bei § 12a als Beamtin mit
    Hochschulbildung nach Z 1.12a? Ja mit Bachelor of Education (180 ECTS), Akademiendiplom oder den Erfordernissen der Z 24; sonst offen.
    @key p55a/abs2/satz1 @key p55a/abs2/z1 @key p55a/abs2/z2 @key p55a/abs2/z3 @key p55a/abs2/s1 -/
def giltAlsHochschulbildung (nach : LGruppe) (bachelorOfEducation180 akademieDiplom voraussetzungenZ24 : Bool) : Wertung :=
  VBG.LehramtAltEntgelt.giltAlsHochschulbildung112a nach bachelorOfEducation180 akademieDiplom voraussetzungenZ24

/-- § 55a Abs 3: Vorbildungsausgleich in Monaten bei der erstmaligen Ernennung in L 2a 1 oder der Überstellung dorthin: 0 mit dem Erfordernis der
    Z 25.1 Abs 3 oder 4 der Anlage 1 BDG, sonst 36. Andere Zielgruppen: `none`. @key p55a/abs3/satz1 @key p55a/abs3/satz2 -/
def vorbildungsausgleichL2a1 (nach : LGruppe) (z251Abs3oder4 : Bool) : Option Nat :=
  VBG.LehramtAltEntgelt.vorbildungsausgleichL2a1 nach z251Abs3oder4

example : zusatzVorbildungsausgleich .l2a2 .l1 true = some 48 ∧ zusatzVorbildungsausgleich .l2a1 .l1 false = some 24 ∧
    zusatzVorbildungsausgleich .l2b1 .l1 false = none ∧ giltAlsHochschulbildung .l2a2 false false true = .ja ∧
    giltAlsHochschulbildung .l2a2 false false false = .offen ∧ vorbildungsausgleichL2a1 .l2a1 true = some 0 ∧
    vorbildungsausgleichL2a1 .l2a1 false = some 36 ∧ vorbildungsausgleichL2a1 .l1 true = none := by decide

/-! ## Dienstalterszulage (§ 56) -/

/-- § 56 Satz 3: Kleine und große Dienstalterszulage in Cent je Verwendungsgruppe. @key p56/t1/satz3 -/
def dazBetraege : LGruppe → Nat × Nat
  | .l3 => (10400, 20800) | .l2b1 => (18640, 24700) | .l2a1 => (6630, 26860) | .l2a2 => (8530, 33940) | .l1 => (14030, 55910)
  | .lph => (14710, 58930)

/-- § 56 Satz 1 und 2: Dienstalterszulage in Cent nach `monate` in der höchsten Gehaltsstufe (gehemmte Zeit schon abgezogen): 0 unter zwei
    Jahren, ab 24 Monaten die kleine, ab 48 die große. @key p56/t1/satz1 @key p56/t1/satz2 -/
def dienstalterszulage (g : LGruppe) (monate : Nat) : Nat :=
  if 48 ≤ monate then (dazBetraege g).2 else if 24 ≤ monate then (dazBetraege g).1 else 0

/-- Befund: Die große Dienstalterszulage tritt an die Stelle der kleinen und ist höher; vor 24 Monaten gibt es keine. -/
theorem gehg_daz_lehrperson_erhoeht :
    (∀ g, (dazBetraege g).1 < (dazBetraege g).2) ∧ dienstalterszulage .l1 23 = 0 ∧ dienstalterszulage .l1 24 = 14030 ∧
    dienstalterszulage .l1 47 = 14030 ∧ dienstalterszulage .l1 48 = 55910 := by
  refine ⟨fun g => by cases g <;> decide, by decide, by decide, by decide, by decide⟩

example : dienstalterszulage .l3 24 = 10400 ∧ dienstalterszulage .l3 48 = 20800 ∧ dienstalterszulage .l2b1 48 = 24700 ∧
    dienstalterszulage .l2b1 24 = 18640 ∧ dienstalterszulage .l2a1 24 = 6630 ∧ dienstalterszulage .l2a1 48 = 26860 ∧
    dienstalterszulage .l2a2 24 = 8530 ∧ dienstalterszulage .l2a2 48 = 33940 ∧ dienstalterszulage .lph 24 = 14710 ∧
    dienstalterszulage .lph 48 = 58930 := by decide

/-! ## Dienstzulagen (§ 58 Abs 4 bis 9) -/

/-- § 58 Abs 4: Dienstzulage einer Lehrperson der Gruppe L 2b 1, die Fremdsprachen unterrichtet, an Mittelschulen 114,2 €, an Polytechnischen Schulen
    208 €. Andere Gruppen oder Schularten: 0 nach diesem Absatz. @key p58/abs4/satz1 @key p58/abs4/satz2 -/
def fremdsprachenzulageL2b1 (g : LGruppe) (fremdsprachen mittelschule polytechnisch : Bool) : Nat :=
  if g ≠ .l2b1 || !fremdsprachen then 0 else if polytechnisch then 20800 else if mittelschule then 11420 else 0

example : fremdsprachenzulageL2b1 .l2b1 true true false = 11420 ∧ fremdsprachenzulageL2b1 .l2b1 true false true = 20800 ∧
    fremdsprachenzulageL2b1 .l2b1 false true false = 0 ∧ fremdsprachenzulageL2b1 .l2a1 true true false = 0 ∧
    fremdsprachenzulageL2b1 .l2b1 true false false = 0 := by decide

/-- Die Lehrpersonen des § 58 Abs 5 Z 1 bis 4: Fremdsprachen (Z 1), Musik mit Lehrbefähigungsprüfung aus Gesang (Z 2), Werkerziehung mit
    Befähigung für Werkerziehung und Hauswirtschaft (Z 3), Werkerziehung oder Hauswirtschaft an mittleren und höheren Schulen mit derselben
    Befähigung (Z 4). -/
inductive Lehrfach
  | fremdsprachen | musikGesang | werkerziehung | werkerziehungHoehereSchule
  deriving DecidableEq, Repr

/-- § 58 Abs 5: Gebührt die Dienstzulage dem Grunde nach? `verwendung`: Arbeitsplatz und Befähigung nach der Ziffer des `fach`es liegen vor (für
    Fremdsprachen an Mittelschule oder Polytechnischer Schule, für Musik an mittlerer oder höherer Schule oder verwandter Anstalt). L 3 bei allen
    vier; L 2b 1 nur bei Z 3 und 4 (Schlussteil). Andere Gruppen: nein. @key p58/abs5/satz1 @key p58/abs5/z1 @key p58/abs5/z2 @key p58/abs5/z3
    @key p58/abs5/z4 @key p58/abs5/s1 -/
def zulageAbs5 (g : LGruppe) (fach : Lehrfach) (verwendung : Bool) : Bool :=
  verwendung && (g = .l3 || (g = .l2b1 && (fach = .werkerziehung || fach = .werkerziehungHoehereSchule)))

example : zulageAbs5 .l3 .fremdsprachen true = true ∧ zulageAbs5 .l3 .musikGesang true = true ∧ zulageAbs5 .l2b1 .fremdsprachen true = false ∧
    zulageAbs5 .l2b1 .werkerziehung true = true ∧ zulageAbs5 .l2b1 .werkerziehungHoehereSchule true = true ∧
    zulageAbs5 .l3 .werkerziehung false = false ∧ zulageAbs5 .l1 .werkerziehung true = false := by decide

/-- § 58 Abs 6 Satz 1 und 2: Zulagenstufe 1, 2 oder 3: Stufe 2 ab der Gehaltsstufe 5, Stufe 3 ab der Gehaltsstufe 11, in der L 2b 1 jeweils im
    7. Monat (also nach sechs vollen Monaten in der Stufe), in L 3 sechs Monate später. `monateInStufe`: volle Monate in der Gehaltsstufe.
    @key p58/abs6/satz1 @key p58/abs6/satz2 -/
def zulagenstufe (g : LGruppe) (gehaltsstufe monateInStufe : Nat) : Nat :=
  let schwelle := if g = .l3 then 12 else 6
  if 11 < gehaltsstufe || (gehaltsstufe = 11 && schwelle ≤ monateInStufe) then 3
  else if 5 < gehaltsstufe || (gehaltsstufe = 5 && schwelle ≤ monateInStufe) then 2
  else 1

example : zulagenstufe .l2b1 4 20 = 1 ∧ zulagenstufe .l2b1 5 5 = 1 ∧ zulagenstufe .l2b1 5 6 = 2 ∧ zulagenstufe .l3 5 11 = 1 ∧
    zulagenstufe .l3 5 12 = 2 ∧ zulagenstufe .l2b1 10 0 = 2 ∧ zulagenstufe .l2b1 11 5 = 2 ∧ zulagenstufe .l2b1 11 6 = 3 ∧
    zulagenstufe .l3 11 11 = 2 ∧ zulagenstufe .l3 11 12 = 3 ∧ zulagenstufe .l2b1 12 0 = 3 ∧ zulagenstufe .l3 6 0 = 2 := by decide

/-- § 58 Abs 6 Satz 1 bis 4: Höhe der Dienstzulage nach Abs 5 in Cent samt den Erhöhungen für Polytechnische Schulen: in L 3 63,70 € für
    Fremdsprachen und Werkerziehung (Z 1 und 3), in L 2b 1 18,80 € für Werkerziehung (Z 3). `none`, wenn sie nach Abs 5 nicht gebührt.
    @key p58/abs6/satz1 @key p58/abs6/satz3 @key p58/abs6/satz4 -/
def betragAbs6 (g : LGruppe) (fach : Lehrfach) (verwendung polytechnisch : Bool) (stufe : Nat) : Option Nat :=
  if !zulageAbs5 g fach verwendung then none
  else
    let satz := if g = .l3 then [12550, 17770, 25130] else [3920, 5350, 7650]
    let zuschlag :=
      if !polytechnisch then 0
      else if g = .l3 && (fach = .fremdsprachen || fach = .werkerziehung) then 6370
      else if g = .l2b1 && fach = .werkerziehung then 1880
      else 0
    if stufe = 0 then none else (satz[stufe - 1]?).map (· + zuschlag)

example : betragAbs6 .l3 .fremdsprachen true false 1 = some 12550 ∧ betragAbs6 .l3 .fremdsprachen true true 2 = some 24140 ∧
    betragAbs6 .l3 .musikGesang true true 3 = some 25130 ∧ betragAbs6 .l3 .werkerziehung true true 1 = some 18920 ∧
    betragAbs6 .l2b1 .werkerziehung true false 2 = some 5350 ∧ betragAbs6 .l2b1 .werkerziehung true true 3 = some 9530 ∧
    betragAbs6 .l2b1 .werkerziehungHoehereSchule true true 1 = some 3920 ∧ betragAbs6 .l2b1 .fremdsprachen true false 1 = none ∧
    betragAbs6 .l3 .fremdsprachen true false 4 = none ∧ betragAbs6 .l3 .fremdsprachen true false 0 = none := by decide

/-- § 58 Abs 7: Wird die Lehrperson nur teils in der anspruchsbegründenden Verwendung beschäftigt, gebührt die Zulage im Verhältnis des Ausmaßes in
    ihr (`teil`) zur vollen Lehrverpflichtung in dieser Verwendung (`voll`), ab- und aufgerundet. `none`: `voll` ist 0 oder kleiner als `teil`.
    @key p58/abs7 -/
def anteiligeZulage (zulage teil voll : Nat) : Option (Nat × Nat) :=
  if voll = 0 || voll < teil then none else some (zulage * teil / voll, (zulage * teil + voll - 1) / voll)

example : anteiligeZulage 11420 1 2 = some (5710, 5710) ∧ anteiligeZulage 10001 2 3 = some (6667, 6668) ∧ anteiligeZulage 10000 3 3 = some (10000, 10000) ∧
    anteiligeZulage 10000 4 3 = none ∧ anteiligeZulage 10000 0 0 = none := by decide

/-- § 58 Abs 8: Ergänzungszulage der L-1-Lehrpersonen (auch Religionslehrpersonen) an Praxisschulen der Pädagogischen Hochschulen: Unterschied
    zwischen dem Bezug, der in der früheren Verwendungsgruppe als Lehrkraft an der Praxisschule gebührte (`alsFruehere`, nach § 59a Abs 4 Z 3 lit b),
    und dem Bezug als L-1-Lehrperson. `none`: keine solche Lehrperson. @key p58/abs8 -/
def ergaenzungszulagePraxisschule (l1AnPraxisschule : Bool) (alsFruehere alsL1 : Nat) : Option Nat :=
  if l1AnPraxisschule then some (alsFruehere - alsL1) else none

example : ergaenzungszulagePraxisschule true 500000 480000 = some 20000 ∧ ergaenzungszulagePraxisschule true 480000 500000 = some 0 ∧
    ergaenzungszulagePraxisschule false 500000 480000 = none := by decide

/-- § 58 Abs 9: Dienstzulage der Koordinatorin oder des Koordinators im Fachbereich Inklusiv- und Sonderpädagogik an einer Bildungsdirektion; für
    andere `none`. @key p58/abs9 -/
def koordinatorZulage (koordinatorInklusion : Bool) : Option Nat := if koordinatorInklusion then some 124510 else none

example : koordinatorZulage true = some 124510 ∧ koordinatorZulage false = none := by decide

end AustrianLawLean.GehG.LehrpersonenGehalt
