import AustrianLawLean.VBG.Unteroffiziere
import AustrianLawLean.GehG.Grundsaetze

/-!
# GehG 1956 §§ 123, 124, 131 bis 132a: Pflegedienstzulagen und Beamte in Unteroffiziersfunktion

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 123 (`NOR40274428`), § 124 (`NOR40274429`), § 131 (`NOR40274431`), § 132 (`NOR12109284`), § 132a (`NOR40089014`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956, ergänzend gelesen: § 98 (`NOR40274413`), § 112 (`NOR40274419`).

Personenkreis: Beamtinnen und Beamte des Bundes; §§ 123 und 124 mit Berechtigung zu den genannten Pflege- und medizinisch-technischen Tätigkeiten, §§ 131 bis 132a Beamtinnen und Beamte in Unteroffiziersfunktion (§ 132a auch Militärpersonen, für sie hier nicht gerechnet). Nicht Vertragsbedienstete (für sie `VBG.Unteroffiziere`), nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 123 Abs 2 GehG** (`p123/abs2/z3`): „für Beamte des Krankenpflegefachdienstes und für Hebammen bis zur Gehaltsstufe 9 der Dienstklasse III 210,7 €, ab der Gehaltsstufe 10 der Dienstklasse III 252,9 €.“
* **§ 131 Abs 4 GehG** (`p131/abs4`): „§ 13 ist auf die im Abs. 1 angeführten Beamten mit der Abweichung anzuwenden, daß im Anwendungsbereich der §§ 79 bis 82 HDG 2014 an die Stelle der in der Z 2 genannten Disziplinarstrafen die Disziplinarstrafen des Disziplinararrestes und der Degradierung treten.“
* **§ 132a GehG** (`p132a/s1`): „ausgeübt werden und die Militärperson oder der Beamte in Unteroffiziersfunktion die zur Ausübung erforderliche Berufsberechtigung bis zum Ablauf des 31. Dezember 2007 nachweist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Für § 132 außerdem gelesen: § 100 GehG (Militärpersonen im Krankenpflegedienst; Modul eines anderen Pakets).

## Rechtsprechung

Abgefragt: VwGH (Rechtssätze) zu § 123 (7 Treffer), § 131 (3 Treffer) und § 132a (4 Treffer), alle mit Text gelesen, soweit in den ersten zehn. § 124 und § 132 nicht abgefragt.

* **VwGH 2004/12/0185 (ECLI:AT:VWGH:2005:2004120185.X01)**: »wonach die Höhe der Pflegedienstzulage von der Art der Verwendung - nach Abs. 2 Z. 3 leg. cit. etwa im Rahmen des KrankenpflegeFACHdienstes - abhängt« (ein Krankenrevier genügt nach dieser Rechtsprechung nicht).
* **VwGH 2004/12/0185 (ECLI:AT:VWGH:2005:2004120185.X02)** zu § 132a GehG: nur Ergänzungszulage und Vergütung, nicht die Pflegedienstzulage.

## Spannungen

* **§ 123 Abs 2 Z 3, Dienstklassen ab IV.** Die Schwellen sind nur für die Dienstklasse III genannt; für höhere Dienstklassen bleibt die Höhe offen.
* **§ 123 Abs 1 und § 132a Z 1, ‚MTD-Gesetz, BGBl. Nr. 460/1992‘.** Seit dem MTD-Gesetz 2024 (BGBl. I Nr. 100/2024) führt das RIS das Gesetz von 1992 nur noch mit zwei Bestimmungen; der Verweis ist nicht angepasst.
* **§ 132 Z 3, „§ 112 Abs. 1 Z 1“ und „Z 2“.** § 112 Abs 1 in der geltenden Fassung ist eine Tabelle ohne Ziffern. Gerechnet ist die niedrigere
  Höhe (231,20 €) als Z 1 und die höhere (263 €) als Z 2, wie in der Fassung 2012, die noch Ziffern hatte.
* **§ 131 Abs 3, Chargenzulage.** § 124 Abs 1 verlangt eine Berechtigung nach § 1 Z 1 GuKG; ob die Sanitätsprüfung sie ersetzt, sagt der Text nicht.

## Annahmen

* Die Dienstzulage der Hebammen ist in der Gruppe des Krankenpflegefachdienstes enthalten.
* § 132 Z 1 bis 3: Der Vergleich nach § 100 Abs 4 und 5 ist mit den Summen gerechnet; in die eigene Summe gehört die Heeresdienstzulage statt der Funktionszulage.
* Der verminderte Betrag wird kaufmännisch auf ganze Cent gerundet.

## Nicht modelliert

Keine weiteren Stellen dieser Paragrafen; die Höhe des Gehalts beim Vergleich ist Eingabe.

## Mutationsprüfung

Lauf mit `tools/mutiere.py`: alle gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 123, 124, 131 bis 132a GehG 1956 (Pflegedienstzulagen, Unteroffiziersfunktion) | `gehg_unteroffizier_zulagen_wie_vbg`, `gehg_ergaenzung132_hoechstens_unterschied`

namespace AustrianLawLean.GehG.Unteroffiziersfunktion

open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open GehG.Bezuege (rundeKaufm)
open VBG.Unteroffiziere (Pflegekategorie Pflegegrundlage pflegekategorie Charge)

/-! ## Pflegedienstzulagen (§§ 123, 124) -/

/-- § 123: Pflegedienstzulage in Cent je Monat für Beamtinnen und Beamte mit Berechtigung (`berechtigt`) während der einschlägigen Verwendung
    (`verwendung`). Krankenpflegefachdienst und Hebammen: Dienstklasse III bis Gehaltsstufe 9 210,70 €, ab Stufe 10 252,90 €; andere Dienstklasse oder
    keine Stufe: `none`.
    @key p123/abs1 @key p123/abs2/satz1 @key p123/abs2/z3 -/
def pflegedienstzulage123 (berechtigt verwendung : Bool) (k : Pflegekategorie) (dk stufe : Nat) : Option Nat :=
  if !(berechtigt && verwendung) then some 0
  else match k with
    | .sanitaetshilfsdienst => some 8070
    | .medizinischTechnisch => some 21070
    | .krankenpflegefachdienst => if dk ≠ 3 || stufe = 0 then none else if stufe ≤ 9 then some 21070 else some 25290

example : pflegedienstzulage123 true true .krankenpflegefachdienst 3 9 = some 21070 ∧ pflegedienstzulage123 true true .krankenpflegefachdienst 3 10 = some 25290 ∧
    pflegedienstzulage123 true true .krankenpflegefachdienst 3 0 = none ∧ pflegedienstzulage123 true true .krankenpflegefachdienst 4 10 = none ∧
    pflegedienstzulage123 true true .sanitaetshilfsdienst 4 1 = some 8070 ∧ pflegedienstzulage123 true true .medizinischTechnisch 3 1 = some 21070 ∧
    pflegedienstzulage123 false true .medizinischTechnisch 3 1 = some 0 ∧ pflegedienstzulage123 true false .medizinischTechnisch 3 1 = some 0 := by decide

/-- § 124: Pflegedienst-Chargenzulage in Cent je Monat mit Berechtigung nach § 1 Z 1 GuKG während der Funktion, zusätzlich zur Pflegedienstzulage.
    Beträge wie `VBG.Unteroffiziere.chargenzulage85`.
    @key p124/abs1 @key p124/abs2 -/
def chargenzulage124 (gukBerechtigt : Bool) (funktion : Option Charge) : Option Nat :=
  VBG.Unteroffiziere.chargenzulage85 true gukBerechtigt false funktion

example : chargenzulage124 true (some .station) = some 31360 ∧ chargenzulage124 true (some .ober) = some 40430 ∧
    chargenzulage124 true (some .vorsteher) = some 49270 ∧ chargenzulage124 true none = some 0 ∧ chargenzulage124 false (some .station) = some 0 := by decide

/-! ## Unteroffiziersfunktion (§ 131) -/

/-- § 131 Abs 1 und 2 mit § 98: (Heeresdienstzulage, Truppendienstzulage) in Cent je Monat. Die Truppendienstzulage (76,50 €) nur, solange im
    Truppendienst verwendet oder nach einem dort erlittenen Dienstunfall nicht mehr darin verwendbar (§ 98 Abs 1), für Militärpiloten (befähigt und
    verwendet) um das Fünffache von 149,10 € erhöht. `none`: nicht nach § 61 Abs 15 WG 2001 herangezogen.
    @key p131/abs1 @key p131/abs2/satz1 @key p131/abs2/z1 @key p131/abs2/z2 -/
def zulagen131 (unteroffiziersfunktion truppendienst dienstunfallNichtMehrVerwendbar pilot : Bool) : Option (Nat × Nat) :=
  if !unteroffiziersfunktion then none
  else some (33670, if truppendienst || dienstunfallNichtMehrVerwendbar then 7650 + (if pilot then 5 * 14910 else 0) else 0)

example : zulagen131 true true false false = some (33670, 7650) ∧ zulagen131 true false true true = some (33670, 82200) ∧
    zulagen131 true false false true = some (33670, 0) ∧ zulagen131 false true false false = none := by decide

/-- Befund: Für die im Truppendienst Verwendeten sind die Beträge dieselben wie für Vertragsbedienstete nach § 85 VBG. -/
theorem gehg_unteroffizier_zulagen_wie_vbg (pilot : Bool) : zulagen131 true true false pilot = VBG.Unteroffiziere.zulagen85 true pilot := by
  cases pilot <;> rfl

/-- § 131 Abs 3 mit §§ 123 und 124: Pflegedienstzulage der Unteroffiziersfunktion in Cent. `grundlage`: Berufsberechtigung, Sanitätsprüfung oder
    Sanitätsausbildung im Bundesheer; `verwendung`: einschlägige Verwendung. `none`: nicht in Unteroffiziersfunktion oder Höhe offen.
    @key p131/abs3/satz1 @key p131/abs3/z1/satz1 @key p131/abs3/z1/lita @key p131/abs3/z1/litb @key p131/abs3/z2/satz1 @key p131/abs3/z2/lita
    @key p131/abs3/z2/litb @key p131/abs3/z2/s1 @key p131/abs3/s1 -/
def pflegedienstzulage131 (unteroffiziersfunktion verwendung : Bool) (grundlage : Pflegegrundlage) (dk stufe : Nat) : Option Nat :=
  if !unteroffiziersfunktion then none
  else match pflegekategorie grundlage with
    | none => some 0
    | some k => pflegedienstzulage123 true verwendung k dk stufe

example : pflegedienstzulage131 true true .sanitaetsunteroffizierPruefung 3 10 = some 25290 ∧
    pflegedienstzulage131 true true .sanitaetsausbildungBundesheer 3 10 = some 8070 ∧
    pflegedienstzulage131 true true (.berufsrecht .krankenpflegefachdienst) 3 9 = some 21070 ∧
    pflegedienstzulage131 true false .sanitaetsunteroffizierPruefung 3 9 = some 0 ∧ pflegedienstzulage131 true true .keine 3 9 = some 0 ∧
    pflegedienstzulage131 false true .keine 3 9 = none := by decide

/-- § 131 Abs 3 mit § 124: Chargenzulage in Cent; statt der GuKG-Berechtigung nur die Sanitätsprüfung: `none` (offen).
    @key p131/abs3/satz1 -/
def chargenzulage131 (unteroffiziersfunktion gukBerechtigt pruefung : Bool) (funktion : Option Charge) : Option Nat :=
  VBG.Unteroffiziere.chargenzulage85 unteroffiziersfunktion gukBerechtigt pruefung funktion

example : chargenzulage131 true false true (some .station) = none ∧ chargenzulage131 true true true (some .station) = some 31360 ∧
    chargenzulage131 false true true (some .station) = none := by decide

/-- Befund: Mit der Sanitätsprüfung statt der GuKG-Berechtigung ist die Chargenzulage für jede Funktion offen. -/
theorem gehg_chargenzulage_nur_pruefung_offen (f : Charge) : chargenzulage131 true false true (some f) = none := by
  cases f <;> rfl

/-- § 131 Abs 4 mit § 13: Bleibt die Kürzung bei Suspendierung endgültig? Im Anwendungsbereich der §§ 79 bis 82 HDG 2014 (`einsatzrecht`) treten an
    die Stelle von Geldstrafe und Entlassung (Z 2) Disziplinararrest und Degradierung.
    @key p131/abs4 -/
def kuerzungEndgueltig131 (einsatzrecht arrestOderDegradierung : Bool) (f : Grundsaetze.Suspendierungsfall) : Option Bool :=
  Grundsaetze.kuerzungEndgueltig
    { f with geldstrafeOderEntlassung := if einsatzrecht then arrestOderDegradierung else f.geldstrafeOderEntlassung }

example : kuerzungEndgueltig131 true true Grundsaetze.musterSuspendierung = some true ∧
    kuerzungEndgueltig131 true false { Grundsaetze.musterSuspendierung with geldstrafeOderEntlassung := true } = some false ∧
    kuerzungEndgueltig131 false true Grundsaetze.musterSuspendierung = some false ∧
    kuerzungEndgueltig131 false false { Grundsaetze.musterSuspendierung with geldstrafeOderEntlassung := true } = some true := by decide

/-! ## Krankenpflegedienst in Unteroffiziersfunktion (§§ 132, 132a) -/

/-- Die ausgeübte Tätigkeit nach § 100 Abs 3 und § 132a. -/
inductive Taetigkeit132 where
  /-- § 100 Abs 3 Z 1: gehobener medizinisch-technischer Dienst oder medizinisch-technischer Fachdienst. -/
  | medizinischTechnisch
  /-- Z 2: Heeresspital, Militärspital, Sanitätsanstalt, Feldambulanz, Sanitätsschule, Sanitätszug der Stabskompanie eines Bataillons, Stellungskommission. -/
  | inSanitaetseinrichtung
  /-- § 132a: Tätigkeiten des gehobenen MTD, der Gesundheits- und Krankenpflege, des medizinisch-technischen Fachdienstes oder der Sanitätshilfsdienste in
      einschlägiger Verwendung nach MTD-Gesetz, GuKG, Sanitätergesetz oder MTF-SHD-G. -/
  | einschlaegigNach132a
  | andere
  deriving DecidableEq, Repr

/-- § 100 Abs 3 mit § 132a: Begründet die Tätigkeit den Anspruch? `nachweis`: Tag, an dem die Berufsberechtigung nachgewiesen wurde (nur § 132a, bis 31.
    Dezember 2007).
    @key p132a/t1/satz1 @key p132a/z1 @key p132a/z2 @key p132a/z3 @key p132a/z4 @key p132a/s1 -/
def taetigkeit132 (t : Taetigkeit132) (nachweis : Option Datum) : Bool :=
  match t with
  | .medizinischTechnisch | .inSanitaetseinrichtung => true
  | .einschlaegigNach132a => match nachweis with
    | none => false
    | some n => le n ⟨2007, 12, 31⟩
  | .andere => false

example : taetigkeit132 .medizinischTechnisch none = true ∧ taetigkeit132 .inSanitaetseinrichtung none = true ∧
    taetigkeit132 .einschlaegigNach132a (some ⟨2007, 12, 31⟩) = true ∧ taetigkeit132 .einschlaegigNach132a (some ⟨2008, 1, 1⟩) = false ∧
    taetigkeit132 .einschlaegigNach132a none = false ∧ taetigkeit132 .andere (some ⟨2007, 1, 1⟩) = false := by decide

/-- § 132 mit § 100 Abs 1 und 4: Anspruchsvoraussetzungen: Unteroffiziersfunktion, Ernennungserfordernisse des § 231a Abs 1 Z 1 und 2 BDG und
    anspruchsbegründende Tätigkeit.
    @key p132/t1/satz1 @key p132/z1 -/
def grund132 (unteroffiziersfunktion ernennung231a : Bool) (t : Taetigkeit132) (nachweis : Option Datum) : Bool :=
  unteroffiziersfunktion && ernennung231a && taetigkeit132 t nachweis

example : grund132 true true .medizinischTechnisch none = true ∧ grund132 false true .medizinischTechnisch none = false ∧
    grund132 true false .medizinischTechnisch none = false ∧ grund132 true true .andere none = false := by decide

/-- § 132 Z 2 mit § 100 Abs 4 und 5: Ergänzungszulage in Cent auf den Vergleichsbezug des Krankenpflegedienstes. `eigen`: Gehalt samt
    Dienstalterszulage, Pflegedienst-, Chargen-, Verwendungs-, Heeresdienst-, Truppendienst- und Teuerungszulagen; `vergleich`: Gehalt samt
    Dienstalterszulage, Chargenzulage und Teuerungszulagen eines Beamten des Krankenpflegedienstes mit gleich langer Dienstzeit. `none`: kein
    Anspruchsgrund.
    @key p132/z2 -/
def ergaenzungszulage132 (grund : Bool) (eigen vergleich : Nat) : Option Nat :=
  if grund then some (vergleich - eigen) else none

example : ergaenzungszulage132 true 343750 360000 = some 16250 ∧ ergaenzungszulage132 true 360000 343750 = some 0 ∧
    ergaenzungszulage132 false 343750 360000 = none := by decide

/-- Befund: Die Ergänzungszulage hebt den eigenen Bezug höchstens auf den Vergleichsbezug. -/
theorem gehg_ergaenzung132_hoechstens_unterschied (g : Bool) (e v z : Nat) (h : ergaenzungszulage132 g e v = some z) (he : e ≤ v) : e + z = v := by
  unfold ergaenzungszulage132 at h
  split at h
  · simp at h; omega
  · simp at h

/-- § 132 Z 3: Die Vergütung nach § 112 vor der Kürzung: 231,20 € in den Gehaltsstufen 1 bis 7 der Dienstklasse III, 263 € in höherer Einstufung; `none`:
    Stufe fehlt.
    @key p132/z3/satz1 @key p132/z3/lita @key p132/z3/litb @key p132/z3/s1 -/
def verguetung112In132 (dk stufe : Nat) : Option Nat :=
  if dk < 3 || stufe = 0 then none else if dk = 3 && stufe ≤ 7 then some 23120 else some 26300

example : verguetung112In132 3 1 = some 23120 ∧ verguetung112In132 3 7 = some 23120 ∧ verguetung112In132 3 8 = some 26300 ∧
    verguetung112In132 4 1 = some 26300 ∧ verguetung112In132 3 0 = none ∧ verguetung112In132 2 5 = none := by decide

/-- § 132 mit § 100 Abs 6 und 7: Vergütung in Cent: der Betrag nach § 112, vermindert um 116,7 % des Betrags, um den der eigene Bezug den
    Vergleichsbezug übersteigt. `none`: kein Anspruchsgrund oder Stufe fehlt. -/
def verguetung132 (grund : Bool) (dk stufe eigen vergleich : Nat) : Option Nat :=
  if !grund then none
  else (verguetung112In132 dk stufe).map (fun voll => rundeKaufm (voll * 1000 - (eigen - vergleich) * 1167) 1000)

example : verguetung132 true 3 8 360000 360000 = some 26300 ∧ verguetung132 true 3 8 370000 360000 = some 14630 ∧
    verguetung132 true 3 1 360100 360000 = some 23003 ∧ verguetung132 true 3 1 660000 360000 = some 0 ∧
    verguetung132 false 3 8 0 0 = none ∧ verguetung132 true 3 0 0 0 = none := by decide

end AustrianLawLean.GehG.Unteroffiziersfunktion
