import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BWG.JugendWertstellung

/-!
# Fristen aus dem Bankwesengesetz für die Übersicht (§ 37a Abs 5 BWG)

Die Zeile der Fristen-Seite: entgeltfreie Abhebung oder Übertragung nach einer Verschmelzung
(`BWG.JugendWertstellung.abhebungRechtzeitig`, drei Monate ab Mitteilung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Abhebung nach Bankenfusion (§ 37a Abs 5 BWG) | `bwg_abhebung_nach_fusion_drei_monate`

namespace AustrianLawLean.Alltagsfristen.BWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Entgeltfrei abheben oder übertragen, was über der Deckungssumme liegt (§ 37a Abs 5). -/
  | fusionAbhebung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fusionAbhebung => .monate 3

def beginn : Zeile → Beginn
  | .fusionAbhebung => .bekanntgabe

def frei : Zeile → Frei
  | .fusionAbhebung => .offen

/-- Drei Monate ab der Mitteilung: am letzten Tag noch rechtzeitig, danach nicht; ein letzter Tag am Wochenende bleibt offen. -/
theorem bwg_abhebung_nach_fusion_drei_monate :
    dauer .fusionAbhebung = .monate 3 ∧
    AustrianLawLean.BWG.JugendWertstellung.abhebungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.BWG.JugendWertstellung.abhebungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BWG
