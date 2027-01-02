import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.OoeLFSchG.Berufsschulpflicht

/-!
# Höchststrafe bei Verletzung der Berufsschulpflicht in der Land- und Forstwirtschaft in Oberösterreich für die Übersicht (§ 96 Abs 1 Oö. LFSchG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchststrafe zur Berufsschulpflicht in Oberösterreich (§ 96 Abs 1 Oö. LFSchG) | `zeileSchulpflichtOoe`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.OoeLFSchG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 96 Abs 1 Oö. LFSchG: Höchstbetrag der Geldstrafe in Cent, jeweils am 1. Jänner. -/
def schulpflichtOoe : Jahr → List Nat
  | .j2026 => match AustrianLawLean.OoeLFSchG.Berufsschulpflicht.strafeAm ⟨2026, 1, 1⟩ .abs1 with
    | some (.geldBis c) => [c]
    | _ => []
  | .j2027 => match AustrianLawLean.OoeLFSchG.Berufsschulpflicht.strafeAm ⟨2027, 1, 1⟩ .abs1 with
    | some (.geldBis c) => [c]
    | _ => []

theorem zeileSchulpflichtOoe : schulpflichtOoe .j2026 = [72000] ∧ schulpflichtOoe .j2027 = [72000] := by decide

end AustrianLawLean.Betraege.OoeLFSchG
