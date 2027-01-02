import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GehG.Abfertigung

/-!
# Fristen aus dem Gehaltsgesetz für die Übersicht (§ 26 Abs 3)

Die Zeile der Fristen-Seite für Beamtinnen und Beamte des Bundes: Austritt innerhalb von sechs Monaten nach Eheschließung oder Geburt, damit eine
Abfertigung gebührt (`GehG.Abfertigung.innerhalbSechsMonate`). Zwischen dem rechnerischen Ende und dem nächsten Werktag bleibt das Ergebnis offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Austritt mit Abfertigung (§ 26 Abs 3 GehG) | `gehg_uebersicht_austritt_abfertigung`

namespace AustrianLawLean.Alltagsfristen.GEHG3

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.GehG.Abfertigung (innerhalbSechsMonate)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Austritt aus Anlass der Eheschließung oder Geburt (§ 26 Abs 3 Z 1 und 2). -/
  | beamteAustrittAbfertigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamteAustrittAbfertigung => .monate 6

def beginn : Zeile → Beginn
  | .beamteAustrittAbfertigung => .eintrittEreignis

def frei : Zeile → Frei
  | .beamteAustrittAbfertigung => .offen

/-- Eheschließung am 15. Jänner 2027: Austritt am 15. Juli ist rechtzeitig, am 16. Juli nicht mehr. Fällt das Ende auf einen Sonntag (13. Dezember 2026 plus
    sechs Monate), bleibt der nächste Werktag offen. -/
theorem gehg_uebersicht_austritt_abfertigung :
    dauer .beamteAustrittAbfertigung = .monate 6 ∧ innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧
    innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = .nein ∧ innerhalbSechsMonate ⟨2026, 12, 13⟩ ⟨2027, 6, 14⟩ = .offen ∧
    innerhalbSechsMonate ⟨2026, 12, 13⟩ ⟨2027, 6, 15⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GEHG3
