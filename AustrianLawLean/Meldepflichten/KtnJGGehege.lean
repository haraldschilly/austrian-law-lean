import AustrianLawLean.KtnJG.Gehege

/-!
# Wildgehege in Kärnten für die Übersicht der Meldepflichten (§ 8 K-JG)

Die Zeile der Seite „Meldepflichten“ zu § 8 Abs 3 und 6 (`LKT40015326`). Abgerufen am 31. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wildgehege in Kärnten vorher anzeigen, Baubeginn (§ 8 K-JG) | `ktnjg_zeile_gehege`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnJGGehege

open AustrianLawLean.KtnJG.Gehege

/-- Anzeige am 4. Jänner 2027 vollständig eingelangt: Am 1. März darf noch nicht gebaut werden, am 2. März schon. -/
theorem ktnjg_zeile_gehege :
    baubeginn musterVerfahren ⟨2027, 3, 1⟩ = some .nein ∧ baubeginn musterVerfahren ⟨2027, 3, 2⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Meldepflichten.KtnJGGehege
