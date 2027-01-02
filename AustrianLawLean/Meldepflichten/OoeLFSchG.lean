import AustrianLawLean.OoeLFSchG.Berufsschulpflicht

/-!
# Meldung des Lehrberechtigten an die Schulbehörde für die Übersicht (§ 8 Abs 3 Oö. LFSchG, `LOO40023584`)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Beginn und Ende der Lehre in der Land- und Forstwirtschaft in Oberösterreich (§ 8 Abs 3) | `ooelfschg_zeile_meldung`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.OoeLFSchG

/-- Beschäftigung beginnt am Mittwoch, 10. März 2027: Am 24. März ist die Meldung rechtzeitig, am 25. März nicht mehr. -/
theorem ooelfschg_zeile_meldung :
    AustrianLawLean.OoeLFSchG.Berufsschulpflicht.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 24⟩ = some .ja ∧
    AustrianLawLean.OoeLFSchG.Berufsschulpflicht.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 25⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.OoeLFSchG
