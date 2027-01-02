import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.GehG.Nebengebuehren

/-!
# Bundesbeamte: Schulqualitätsmanagement und Schulevaluation (§§ 67 bis 69 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 67 (`NOR40212342`), § 68 (`NOR40212343`), § 69 (`NOR40220244`).

Personenkreis: Beamtinnen und Beamte des Bundes des Schulqualitätsmanagements (§ 67), mit dieser Funktion betraute Lehrpersonen (§ 68) und Beamtinnen und Beamte in der
Schulevaluation (§ 69). Nicht Vertragsbedienstete und nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 67 Abs 1 GehG:** „Der Beamtin oder dem Beamten des Schulqualitätsmanagements gebührt eine nicht ruhegenussfähige monatliche Vergütung in der Höhe von 3,5% ihres oder
  seines Gehaltes.“
* **§ 68 Abs 2 GehG:** „Die Höhe der Dienstzulage ist gleich dem Unterschiedsbetrag zwischen dem Gehalt der Lehrperson (einschließlich der für die Bemessung des Ruhegenusses
  anrechenbaren Zulagen) und dem Fixgehalt, auf das sie Anspruch hätte, wenn sie zur Beamtin oder zum Beamten des Schulqualitätsmanagements ernannt worden wäre.“
* **§ 69 GehG:** „Für Beamtinnen und Beamte in der Schulevaluation sind die §§ 65 und 67 anzuwenden.“

## Rechtsprechung

RIS Justiz unter „GehG §67“ bis „GehG §69“ abgefragt am 2. Jänner 2027: keine Treffer. VwGH nicht abgefragt.

## Annahmen

* Beträge in Cent, kaufmännisch gerundet; der Text regelt keine Rundung.
* Gehalt und Fixgehalt sind Eingaben. Das Fixgehalt des Schulqualitätsmanagements regelt § 65 (hier nicht gerechnet); mit einer Wiedereinbindung eines
  Gehalts bei Teilzeit ist das gebührende Gehalt einzugeben.
* § 67 Abs 2 verweist auf § 15 Abs 1 letzter Satz (Anspruch nur bei Gehaltsanspruch), § 15 Abs 4 (Auszahlung), § 15 Abs 5 (Ruhen) und § 15a Abs 2
  (Teilbeschäftigung); gerechnet sind die ersten drei über `GehG.Nebengebuehren`, § 15a Abs 2 wirkt über das eingegebene Gehalt.

## Nicht modelliert

* § 67 Abs 3 Satz 4: Kürzung und Entfall der Bezüge rechnet `GehG.Kuerzungen`.
* § 69 zum § 65: das Fixgehalt selbst.

@nicht-modelliert p67/abs3/satz4: Kürzung und Entfall (§§ 12c bis 13) bleiben unberührt; Folge: die Vergütungsfunktion rechnet sie nicht, ein Entfall ist über den fehlenden Gehaltsanspruch einzugeben

## Mutationsprüfung

34 Mutanten, 26 gültig, 25 getötet. Der überlebende ist gleichwertig: in `verguetung68` liefert der Kreis Schulevaluation denselben Betrag wie das
Schulqualitätsmanagement (beide fallen nach § 69 unter § 67).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67 bis 69 GehG 1956 | `gehg_sqm_vergütung_stufen`

namespace AustrianLawLean.GehG.SchulqualitaetsManagement

open Grundlagen Grundlagen.Datum
open GehG.Bezuege (rundeKaufm)

/-- § 67 Abs 1 und § 69: Wer unter die Vergütung fällt. -/
inductive Kreis where
  | schulqualitaetsmanagement
  | schulevaluation
  | andere
  deriving DecidableEq, Repr

/-- § 67 Abs 1, § 69: Die monatliche Vergütung in Cent, 3,5 % des Gehalts. `besteht` (§ 67 Abs 2 mit § 15 Abs 1 letzter Satz und Abs 5): Gehalt gebührt und die
    Vergütung ruht nicht. `none`: nicht dieser Kreis (§ 69 verweist für die Schulevaluation auf § 67).
    @key p67/abs1 @key p69/t1 @key p67/abs2/satz1 @key p67/abs2/z1 -/
def verguetung (k : Kreis) (gehalt : Nat) (gehaltsanspruch ruht : Bool) : Option Nat :=
  if k == .andere then none
  else some (if GehG.Abgeltungen.verguetungBesteht gehaltsanspruch ruht then rundeKaufm (gehalt * 35) 1000 else 0)

example : verguetung .schulqualitaetsmanagement 500000 true false = some 17500 ∧ verguetung .schulevaluation 500000 true false = some 17500 ∧
    verguetung .schulqualitaetsmanagement 500001 true false = some 17500 ∧ verguetung .schulqualitaetsmanagement 500015 true false = some 17501 ∧
    verguetung .schulqualitaetsmanagement 500000 false false = some 0 ∧ verguetung .schulqualitaetsmanagement 500000 true true = some 0 ∧
    verguetung .andere 500000 true false = none := by decide

/-- § 67 Abs 2 Z 2 mit § 15 Abs 4: Die Vergütung ist mit dem Monatsbezug im Voraus auszuzahlen.
    @key p67/abs2/z2 -/
def auszahlung (arbeitstag : Datum → Bool) (jahr monat : Nat) : Datum := GehG.Nebengebuehren.auszahlung arbeitstag jahr monat

/-- § 67 Abs 2 Z 2 mit § 15 Abs 5: Ruhen bei mehr als einmonatiger Abwesenheit.
    @key p67/abs2/z2 @key p67/abs2/z3 -/
def ruhen (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) := GehG.Nebengebuehren.ruhenszeitraum beginn letzterTag ausgenommeneTage

example : ruhen ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) ∧
    auszahlung (fun _ => true) 2027 3 = ⟨2027, 3, 1⟩ := by decide +kernel

/-- § 67 Abs 3: Anfall, Änderung und Einstellung der Vergütung mit dem auf den maßgebenden Tag folgenden Monatsersten; am Monatsersten mit diesem; auch dann mit dem
    Monatsersten, wenn der Tag nicht nach dem ersten Arbeitstag liegt. Maßgebend ist der Tag des Ereignisses.
    @key p67/abs3/satz1 @key p67/abs3/satz2 @key p67/abs3/satz3 -/
def wirksam (ereignis : Datum) (ersterArbeitstag : Bool) : Datum := GehG.Abgeltungen.verguetungWirksam ereignis ersterArbeitstag

example : wirksam ⟨2027, 1, 4⟩ true = ⟨2027, 1, 1⟩ ∧ wirksam ⟨2027, 1, 4⟩ false = ⟨2027, 2, 1⟩ ∧ wirksam ⟨2027, 3, 1⟩ false = ⟨2027, 3, 1⟩ := by decide

/-! ## Betraute Lehrpersonen (§ 68) -/

/-- § 68 Abs 1 und 2: Die ruhegenussfähige Dienstzulage der betrauten Lehrperson in Cent: Fixgehalt, das sie als Beamtin des Schulqualitätsmanagements hätte, abzüglich
    ihres Gehalts samt ruhegenussfähiger Zulagen. `none`: nicht betraut, oder das Gehalt übersteigt das Fixgehalt (der Text nennt nur den Unterschiedsbetrag).
    @key p68/abs1 @key p68/abs2 -/
def dienstzulage68 (betraut : Bool) (fixgehalt gehaltSamtZulagen : Nat) : Option Nat :=
  if !betraut || gehaltSamtZulagen > fixgehalt then none else some (fixgehalt - gehaltSamtZulagen)

/-- § 68 Abs 3: Die Vergütung der betrauten Lehrperson, 3,5 % des Fixgehalts, das sie als Beamtin des Schulqualitätsmanagements hätte; § 67 Abs 2 und 3 gelten.
    @key p68/abs3/satz1 @key p68/abs3/satz2 -/
def verguetung68 (betraut : Bool) (fixgehalt : Nat) (gehaltsanspruch ruht : Bool) : Option Nat :=
  if !betraut then none else verguetung .schulqualitaetsmanagement fixgehalt gehaltsanspruch ruht

example : dienstzulage68 true 600000 450000 = some 150000 ∧ dienstzulage68 true 600000 600000 = some 0 ∧ dienstzulage68 true 600000 600001 = none ∧
    dienstzulage68 false 600000 450000 = none ∧ verguetung68 true 600000 true false = some 21000 ∧ verguetung68 true 600000 true true = some 0 ∧
    verguetung68 false 600000 true false = none := by decide

/-- § 68 Abs 4: Dienstzulage und Vergütung gelten alle Mehrleistungen auf Grund der Betrauung ab; 30,89 % der Dienstzulage gelten als Abgeltung zeitlicher
    Mehrleistungen. @key p68/abs4/satz1 @key p68/abs4/satz2 -/
def zeitlicheAbgeltung (dienstzulage : Nat) : Nat := GehG.Funktionszulage.zeitlicheAbgeltung dienstzulage

example : zeitlicheAbgeltung 150000 = 46335 ∧ zeitlicheAbgeltung 0 = 0 := by decide

/-- Befund: Die Vergütung der betrauten Lehrperson richtet sich nach dem Fixgehalt der Funktion, nicht nach ihrem eigenen Gehalt, und die Dienstzulage füllt nur bis zum
    Fixgehalt auf: bei 6 000 Euro Fixgehalt 210 Euro Vergütung und Dienstzulage bis 6 000 Euro. -/
theorem gehg_sqm_vergütung_stufen :
    verguetung68 true 600000 true false = some 21000 ∧ dienstzulage68 true 600000 450000 = some 150000 ∧ dienstzulage68 true 600000 500000 = some 100000 := by
  decide

end AustrianLawLean.GehG.SchulqualitaetsManagement
