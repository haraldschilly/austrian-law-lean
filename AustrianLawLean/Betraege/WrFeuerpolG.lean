import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.WrFeuerpolG.Kehrpflicht

/-!
# Höchststrafe nach dem Wiener Feuerpolizeigesetz 2015 für die Übersicht (§ 23 Abs 3 WFPolG 2015)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchststrafe nach dem Wiener Feuerpolizeigesetz (§ 23 Abs 3) | `zeileWrFeuerpolizei`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.WrFeuerpolG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 23 Abs 3: Höchstbetrag der Geldstrafe in Cent, jeweils am 1. Jänner. -/
def wrFeuerpolizei : Jahr → List Nat
  | .j2026 => (AustrianLawLean.WrFeuerpolG.Kehrpflicht.geldstrafeHoechstCent ⟨2026, 1, 1⟩).toList
  | .j2027 => (AustrianLawLean.WrFeuerpolG.Kehrpflicht.geldstrafeHoechstCent ⟨2027, 1, 1⟩).toList

theorem zeileWrFeuerpolizei : wrFeuerpolizei .j2026 = [2100000] ∧ wrFeuerpolizei .j2027 = [2100000] := by decide

end AustrianLawLean.Betraege.WrFeuerpolG
