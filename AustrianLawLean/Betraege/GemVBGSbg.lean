import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SbgGVBG.Reisegebuehren

/-!
# Kilometergeld im Salzburger Gemeindedienst für die Übersicht der Beträge (§ 105 Abs 6 Gem-VBG)

## Geltungsbeginn

Der Satz für Personenkraftwagen steht seit 1. Jänner 2025 bei 0,50 Euro (§ 105 Abs 6 in der Fassung LGBl Nr 15/2025, § 130 Abs 28). Die Tabelle
hat nur die Spalten 2026 und 2027; das Jahr ist das Datum der Funktion.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kilometergeld für das eigene Auto im Salzburger Gemeindedienst (§ 105 Gem-VBG) | `zeileKilometergeldGemeindeSbg`

namespace AustrianLawLean.Betraege.GemVBGSbg

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.SbgGVBG.Reisegebuehren

/-- § 105 Abs 6: der Satz für Personenkraftwagen in Cent je Kilometer, jeweils am 1. Jänner. -/
def kilometergeldPkw : Jahr → List Nat
  | .j2026 => (kmSatzCent ⟨2026, 1, 1⟩ .pkw).toList
  | .j2027 => (kmSatzCent ⟨2027, 1, 1⟩ .pkw).toList

theorem zeileKilometergeldGemeindeSbg : kilometergeldPkw .j2026 = [50] ∧ kilometergeldPkw .j2027 = [50] := by decide

end AustrianLawLean.Betraege.GemVBGSbg
