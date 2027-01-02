import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.GehG.ExekutivVerguetungen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Überstellung aus der Zollwache in den Allgemeinen Verwaltungsdienst (§ 113g GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 113g (`NOR40133977`).

Personenkreis: Beamtinnen und Beamte des Bundes, die wegen einer Organisationsänderung im Bereich der Zollwache aus dem Exekutivdienst oder der Besoldungsgruppe der
Wachebeamten in den Allgemeinen Verwaltungsdienst überstellt wurden.

Zitate:
* **§ 113g Abs 5 Satz 1 GehG:** „Übersteigt der sich aus Abs. 3 Z 2 ergebende Betrag den sich aus Abs. 3 Z 1 ergebenden Betrag, vermindert sich eine allfällige Ergänzungszulage nach Abs. 2 um 6/7 der Differenz zwischen den Beträgen, die sich aus Abs. 3 Z 1 und 2 ergeben.“
* **§ 113g Abs 5 Satz 2 GehG:** „Übersteigt der sich aus Abs. 2 Z 2 ergebende Betrag den sich aus Abs. 2 Z 1 ergebenden Betrag, vermindert sich ein allfälliger Differenzausgleich nach Abs. 3 um 7/6 der Differenz zwischen den Beträgen, die sich aus Abs. 2 Z 1 und 2 ergeben.“

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Bloße Wortlautfragen:**
* § 113g Abs 6 lässt den Anspruch erlöschen, wenn die neue Summe die alte „erreicht“; ob er bei späterem Absinken wieder auflebt, sagt der Text nicht. Das Modell nimmt ihn nach dem Erreichen als erloschen an (Wort „erlischt“).

## Annahmen

* Beträge in Cent je Monat, Teilbeträge (6/7, 7/6) kaufmännisch gerundet.
* Die Nebengebühren und Vergütungen sind je Seite eine Summe; bei monatlich verschiedener Höhe vor der Überstellung ihr Durchschnitt der letzten sechs Monate.

## Nicht modelliert

* § 113g Abs 4 (§ 15 Abs 4, 5 und § 15a Abs 2 auf den Differenzausgleich).
* Die Zählung der Monate im Exekutivdienst bis zum Ende nach § 113g Abs 7 (Eingabe).

@nicht-modelliert 10008163/p113g/abs4/satz1: Einleitung der beiden Verweise des Abs 4
@nicht-modelliert 10008163/p113g/abs4/z1: Anwendung von § 15 Abs 4 und 5 auf den Differenzausgleich
@nicht-modelliert 10008163/p113g/abs4/z2: Anwendung von § 15a Abs 2 auf den Differenzausgleich

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`. Der eine Überlebende vertauscht in `kuerzungWeiter83a` zwei Bedingungen, die beide vorliegen müssen (gleichwertig).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 113g GehG (Zollwache: Ergänzungszulage und Differenzausgleich) | `gehg_uebergang_zoll_erloschen_beides_null`

namespace AustrianLawLean.GehG.UebergangZollwache

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)

/-- § 113g Abs 1: Gebühren die Ergänzungszulage und der Differenzausgleich an Stelle der Ergänzungszulage nach § 12b dem Grunde nach?
    @key 10008163/p113g/abs1 -/
def erfasst (organisationsaenderungZollwache ausExekutiveOderWache inVerwaltungsdienst : Bool) : Bool :=
  organisationsaenderungZollwache && ausExekutiveOderWache && inVerwaltungsdienst

example : erfasst true true true = true ∧ erfasst false true true = false ∧ erfasst true false true = false ∧ erfasst true true false = false := by decide

/-- Die vier Beträge: alter und neuer Monatsbezug (Abs 2 Z 1, Z 2), alte Vergütungen (§§ 82, 82a, 83; Abs 3 Z 1) und neue Nebengebühren, Vergütungen, Abgeltungen
    (Abs 3 Z 2). -/
structure Betraege where
  bezugAlt : Nat
  bezugNeu : Nat
  verguetungenAlt : Nat
  nebengebuehrenNeu : Nat
  deriving DecidableEq, Repr

/-- § 113g Abs 3 letzter Satz: Bei monatlich unterschiedlich gebührenden Nebengebühren zählt der Durchschnitt der letzten sechs Monate vor der Überstellung.
    @key 10008163/p113g/abs3/s1/satz2 -/
def durchschnittSechsMonate (summeSechsMonate : Nat) : Nat := rundeKaufm summeSechsMonate 6

example : durchschnittSechsMonate 60000 = 10000 ∧ durchschnittSechsMonate 3 = 1 := by decide

/-- § 113g Abs 6: Hat die Summe aus neuem Bezug und Nebengebühren die alte Summe erreicht? @key 10008163/p113g/abs6 -/
def summeErreicht (b : Betraege) : Bool := decide (b.bezugAlt + b.verguetungenAlt ≤ b.bezugNeu + b.nebengebuehrenNeu)

example : summeErreicht ⟨300000, 250000, 50000, 100000⟩ = true ∧ summeErreicht ⟨300000, 250000, 50000, 99999⟩ = false := by decide

/-- § 113g Abs 2 und 5 Satz 1: Ergänzungszulage: Überschuss des alten über den neuen Monatsbezug; übersteigen die neuen Nebengebühren die alten Vergütungen, vermindert um
    6/7 dieser Differenz. Erloschen (Abs 6) oder früher schon einmal erreicht: keine. @key 10008163/p113g/abs2/satz1 @key 10008163/p113g/abs2/z1 @key 10008163/p113g/abs2/z2
    @key 10008163/p113g/abs2/s1 @key 10008163/p113g/abs5/satz1 -/
def ergaenzungszulage (b : Betraege) (frueherErreicht : Bool) : Nat :=
  if frueherErreicht || summeErreicht b then 0
  else (b.bezugAlt - b.bezugNeu) - rundeKaufm ((b.nebengebuehrenNeu - b.verguetungenAlt) * 6) 7

/-- § 113g Abs 3 und 5 Satz 2: Differenzausgleich: Überschuss der alten Vergütungen über die neuen Nebengebühren; übersteigt der neue Monatsbezug den alten, vermindert um
    7/6 dieser Differenz. @key 10008163/p113g/abs3/satz1 @key 10008163/p113g/abs3/z1 @key 10008163/p113g/abs3/z2 @key 10008163/p113g/abs3/s1/satz1 @key 10008163/p113g/abs5/satz2 -/
def differenzausgleich (b : Betraege) (frueherErreicht : Bool) : Nat :=
  if frueherErreicht || summeErreicht b then 0
  else (b.verguetungenAlt - b.nebengebuehrenNeu) - rundeKaufm ((b.bezugNeu - b.bezugAlt) * 7) 6

example : ergaenzungszulage ⟨300000, 250000, 60000, 40000⟩ false = 50000 ∧ differenzausgleich ⟨300000, 250000, 60000, 40000⟩ false = 20000 ∧
    ergaenzungszulage ⟨300000, 220000, 60000, 74000⟩ false = 68000 ∧ differenzausgleich ⟨300000, 220000, 60000, 74000⟩ false = 0 ∧
    differenzausgleich ⟨250000, 256000, 60000, 40000⟩ false = 13000 ∧ ergaenzungszulage ⟨250000, 256000, 60000, 40000⟩ false = 0 ∧
    ergaenzungszulage ⟨300000, 250000, 60000, 40000⟩ true = 0 ∧ differenzausgleich ⟨300000, 250000, 60000, 40000⟩ true = 0 ∧
    ergaenzungszulage ⟨300000, 299000, 20000, 20500⟩ false = 571 ∧ differenzausgleich ⟨300000, 300100, 20000, 10000⟩ false = 9883 := by decide

/-- Befund: Ist die alte Summe erreicht, gebührt weder das eine noch das andere (Beispiel mit Gleichstand). -/
theorem gehg_uebergang_zoll_erloschen_beides_null :
    ergaenzungszulage ⟨300000, 250000, 50000, 100000⟩ false = 0 ∧ differenzausgleich ⟨300000, 250000, 50000, 100000⟩ false = 0 := by decide

/-- § 113g Abs 7: Wird § 83a bei einer Versetzung in den Ruhestand wegen dauernder Dienstunfähigkeit weiter angewendet, endet die im Exekutivdienst zurückgelegte Zeit
    spätestens am Tag vor der Wirksamkeit der Überstellung. `none`: kein solcher Ruhestand (der Absatz greift nicht). @key 10008163/p113g/abs7 -/
def exekutivzeitEndet (ruhestandWegenDienstunfaehigkeit : Bool) (ueberstellung : Datum) : Option Datum :=
  if ruhestandWegenDienstunfaehigkeit then some (Datum.vortag ueberstellung) else none

example : exekutivzeitEndet true ⟨2004, 5, 1⟩ = some ⟨2004, 4, 30⟩ ∧ exekutivzeitEndet false ⟨2004, 5, 1⟩ = none := by decide +kernel

/-- § 113g Abs 7: § 83a ist weiter anzuwenden: die Kürzung bei Versetzung in den Ruhestand wegen dauernder Dienstunfähigkeit (`GehG.ExekutivVerguetungen.kuerzung`), mit den
    Monaten im Exekutivdienst, die spätestens am Tag vor der Überstellung enden (`exekutivzeitEndet`). `none`: nicht nach Abs 1 überstellt, kein solcher Ruhestand oder weniger
    als 15 Jahre. @key 10008163/p113g/abs7 -/
def kuerzungWeiter83a (ueberstelltNachAbs1 wegenDienstunfaehigkeit entfaellt : Bool) (dienstmonateBisVortag : Nat) (geburt wirksamkeit : Datum) : Option Nat :=
  GehG.ExekutivVerguetungen.kuerzung ueberstelltNachAbs1 wegenDienstunfaehigkeit entfaellt dienstmonateBisVortag geburt wirksamkeit

example : kuerzungWeiter83a true true false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = some 70560 ∧ kuerzungWeiter83a false true false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = none ∧
    kuerzungWeiter83a true false false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = none ∧ kuerzungWeiter83a true true true 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = some 0 ∧
    kuerzungWeiter83a true true false 179 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.GehG.UebergangZollwache
