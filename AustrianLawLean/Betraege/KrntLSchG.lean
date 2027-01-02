import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.KrntLSchG.Berufsschulpflicht

/-!
# Höchststrafe bei Verletzung der Berufsschulpflicht in der Land- und Forstwirtschaft in Kärnten für die Übersicht (§ 110 Abs 1 K-LSchG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchststrafe zur Berufsschulpflicht in Kärnten (§ 110 Abs 1 K-LSchG) | `zeileSchulpflichtKrnt`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.KrntLSchG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 110 Abs 1 K-LSchG: Höchstbetrag der Geldstrafe in Cent, jeweils am 1. Jänner. -/
def schulpflichtKrnt : Jahr → List Nat
  | .j2026 => match AustrianLawLean.KrntLSchG.Berufsschulpflicht.strafeAm ⟨2026, 1, 1⟩ .ja with
    | some (.geldBis c) => [c]
    | _ => []
  | .j2027 => match AustrianLawLean.KrntLSchG.Berufsschulpflicht.strafeAm ⟨2027, 1, 1⟩ .ja with
    | some (.geldBis c) => [c]
    | _ => []

theorem zeileSchulpflichtKrnt : schulpflichtKrnt .j2026 = [100000] ∧ schulpflichtKrnt .j2027 = [100000] := by decide

end AustrianLawLean.Betraege.KrntLSchG
