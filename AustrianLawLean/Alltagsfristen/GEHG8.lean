import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GehG.UebergangBezuege

/-!
# Frist aus dem Gehaltsgesetz für die Übersicht (§ 113i Abs 7)

Die Zeile der Fristen-Seite für Beamtinnen und Beamte des Bundes: das Pendlerpauschale beim Arbeitgeber erklären oder den Einkommensteuerbescheid vorlegen, damit der
Fahrtkostenzuschuss rückwirkend gebührt (`GehG.UebergangBezuege.beginnRueckwirkend`). Zwischen dem 31. Dezember und dem nächsten Werktag bleibt es offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Fahrtkostenzuschuss rückwirkend (§ 113i Abs 7 GehG) | `gehg_uebersicht_fahrtkosten`

namespace AustrianLawLean.Alltagsfristen.GEHG8

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.GehG.UebergangBezuege (beginnRueckwirkend)

/-- Die Zeile dieses Pakets. -/
inductive Zeile where
  /-- Nachweis des Pendlerpauschales für den rückwirkenden Fahrtkostenzuschuss (§ 113i Abs 7). -/
  | beamteFahrtkostenRueckwirkend
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamteFahrtkostenRueckwirkend => .jahre 2

def beginn : Zeile → Beginn
  | .beamteFahrtkostenRueckwirkend => .jahresende

def frei : Zeile → Frei
  | .beamteFahrtkostenRueckwirkend => .offen

/-- Voraussetzungen ab März 2027: Bis 31. Dezember 2029 rückwirkend, danach erst ab der Abgabe. -/
theorem gehg_uebersicht_fahrtkosten :
    dauer .beamteFahrtkostenRueckwirkend = .jahre 2 ∧
    beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2029, 12, 31⟩ = some ⟨2027, 3, 1⟩ ∧
    beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2030, 1, 2⟩ = some ⟨2030, 1, 2⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.GEHG8
