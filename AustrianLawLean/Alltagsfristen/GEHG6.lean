import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GehG.ExekutivVerguetungen

/-!
# Fristen aus dem Gehaltsgesetz für die Übersicht (§ 82b Abs 3)

Die Zeile der Fristen-Seite für Beamtinnen und Beamte des Bundes im Exekutivdienst: Zeitguthaben aus Nachtdiensten bis zum Ablauf von neun Monaten nach dem
Entstehen verbrauchen (`GehG.ExekutivVerguetungen.verbrauchBis`). Bloßer Zeitablauf ohne Handlung gegenüber der Behörde, daher ohne Verschiebung (Lesart, siehe
dort).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Zeitguthaben aus Nachtdiensten (§ 82b GehG) | `gehg_uebersicht_zeitguthaben`

namespace AustrianLawLean.Alltagsfristen.GEHG6

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.GehG.ExekutivVerguetungen (verbrauchBis abgeltungJeNachtdienst)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zeitguthaben aus Nachtdiensten verbrauchen (§ 82b Abs 3). -/
  | beamteNachtdienstGuthaben
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamteNachtdienstGuthaben => .monate 9

def beginn : Zeile → Beginn
  | .beamteNachtdienstGuthaben => .voraussetzungErfuellt

def frei : Zeile → Frei
  | .beamteNachtdienstGuthaben => .keine

/-- Entstehen am 1. April 2027: verbraucht werden kann bis 31. Dezember 2027, ab dem 1. Jänner 2028 wird abgegolten. Das Ende eines Wochenendes verschiebt sich
    nicht: Entstehen am 1. März 2027 ergibt den 30. November 2027. -/
theorem gehg_uebersicht_zeitguthaben :
    dauer .beamteNachtdienstGuthaben = .monate 9 ∧ verbrauchBis ⟨2027, 4, 1⟩ = ⟨2027, 12, 31⟩ ∧ verbrauchBis ⟨2027, 3, 1⟩ = ⟨2027, 11, 30⟩ ∧
    abgeltungJeNachtdienst 352235 false false (verbrauchBis ⟨2027, 4, 1⟩) ⟨2027, 12, 31⟩ = 0 ∧
    abgeltungJeNachtdienst 352235 false false (verbrauchBis ⟨2027, 4, 1⟩) ⟨2028, 1, 1⟩ = 2598 := by decide +kernel

end AustrianLawLean.Alltagsfristen.GEHG6
