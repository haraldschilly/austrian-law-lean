import AustrianLawLean.GehG.UebergangBezuege

/-!
# Meldepflicht zum alten Fahrtkostenzuschuss für die Übersicht (§ 113i Abs 3 GehG)

Die Zeile der Seite „Meldepflichten“: Tatsachen, die den seit 2007 weiterlaufenden Fahrtkostenzuschuss ändern oder beenden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: alter Fahrtkostenzuschuss der Beamtinnen und Beamten (§ 113i Abs 3 GehG) | `gehg_uebersicht_alter_fahrtkostenzuschuss`

namespace AustrianLawLean.Meldepflichten.GEHG8

/-- § 113i Abs 3: binnen einem Monat gemeldet ist rechtzeitig, einen Tag später nicht. -/
theorem gehg_uebersicht_alter_fahrtkostenzuschuss :
    AustrianLawLean.GehG.UebergangBezuege.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .ja ∧
    AustrianLawLean.GehG.UebergangBezuege.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.GEHG8
