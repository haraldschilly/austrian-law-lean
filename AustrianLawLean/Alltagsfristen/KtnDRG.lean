import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnDRG.Erholungsurlaub
import AustrianLawLean.KtnDRG.Freistellungen
import AustrianLawLean.KtnDRG.Jubilaeum

/-!
# Fristen zu Urlaub, Freistellungen und Verjährung der Kärntner Landesbeamten (§§ 74, 79c, 82, 149 K-DRG 1994)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Urlaub, Sabbatical und Frühkarenz, Verjährung der Ansprüche der Kärntner Landesbeamten (§§ 74, 79c, 82, 149) | `ktn_urlaub_ein_jahr`, `ktnDrg_fristen_anspruch`

namespace AustrianLawLean.Alltagsfristen.KtnDRG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erholungsurlaub verbrauchen (§ 74 Abs 1). -/
  | urlaubVerbrauchen
  /-- Sabbatical beantragen (§ 82 Abs 2). -/
  | sabbaticalAntrag
  /-- Frühkarenz melden (§ 79c Abs 4). -/
  | fruehkarenzMelden
  /-- Karenzurlaub zur Pflege eines behinderten Kindes über drei Monate (§ 79a Abs 5). -/
  | pflegeKarenzAntrag
  /-- Verjährung eines Anspruchs auf Leistungen (§ 149 Abs 1). -/
  | anspruchVerjaehrung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urlaubVerbrauchen => .jahre 1
  | .sabbaticalAntrag => .monate 3
  | .fruehkarenzMelden => .wochen 4
  | .pflegeKarenzAntrag => .monate 2
  | .anspruchVerjaehrung => .jahre 3

def beginn : Zeile → Beginn
  | .urlaubVerbrauchen => .urlaubsjahrEnde
  | .sabbaticalAntrag => .rueckwaertsGewollterBeginn
  | .fruehkarenzMelden => .rueckwaertsGewollterBeginn
  | .pflegeKarenzAntrag => .rueckwaertsGewollterBeginn
  | .anspruchVerjaehrung => .leistungOderAufwand

def frei : Zeile → Frei
  | .urlaubVerbrauchen => .offen
  | .sabbaticalAntrag => .offen
  | .fruehkarenzMelden => .offen
  | .pflegeKarenzAntrag => .offen
  | .anspruchVerjaehrung => .offen

/-- Urlaub 2026: am 31. Dezember 2027 noch nicht verfallen, am 1. Jänner 2028 verfallen (mit Hinwirken der Vorgesetzten). -/
theorem ktn_urlaub_ein_jahr :
    dauer .urlaubVerbrauchen = .jahre 1 ∧
    AustrianLawLean.KtnDRG.Erholungsurlaub.verfallen 2026 false 0 .ja ⟨2027, 12, 31⟩ = .nein ∧
    AustrianLawLean.KtnDRG.Erholungsurlaub.verfallen 2026 false 0 .ja ⟨2028, 1, 1⟩ = .ja := by decide +kernel

/-- Rahmenzeit ab 1. Juli 2027: Antrag am 1. April 2027 rechtzeitig, am 2. April nicht (ein Donnerstag, ein Freitag); in der
    Übergangsgruppe genügt ein Monat. -/
theorem ktn_sabbatical_drei_monate :
    dauer .sabbaticalAntrag = .monate 3 ∧
    AustrianLawLean.KtnDRG.Freistellungen.sabbaticalAntrag ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ false = .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.sabbaticalAntrag ⟨2027, 4, 2⟩ ⟨2027, 7, 1⟩ false = .nein ∧
    AustrianLawLean.KtnDRG.Freistellungen.sabbaticalAntrag ⟨2027, 5, 3⟩ ⟨2027, 7, 1⟩ true = .ja := by decide +kernel

/-- Antritt am 1. Juli 2027: Meldung am 3. Juni rechtzeitig, am 4. Juni nicht; bei Annahme eines Kindes am 1. Juli genügt die
    Meldung an diesem Tag. -/
theorem ktn_fruehkarenz_vier_wochen :
    dauer .fruehkarenzMelden = .wochen 4 ∧
    AustrianLawLean.KtnDRG.Freistellungen.meldungRechtzeitig ⟨2027, 6, 3⟩ ⟨2027, 7, 1⟩ false = some .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.meldungRechtzeitig ⟨2027, 6, 4⟩ ⟨2027, 7, 1⟩ false = some .nein ∧
    AustrianLawLean.KtnDRG.Freistellungen.meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ true = some .ja := by decide +kernel

/-- Beginn am 1. Juni 2027, vier Monate Karenzurlaub: Antrag am 1. April rechtzeitig, am 2. April nicht. -/
theorem ktn_pflegekarenz_zwei_monate :
    dauer .pflegeKarenzAntrag = .monate 2 ∧
    AustrianLawLean.KtnDRG.Freistellungen.antragPflegeKindRechtzeitig 4 0 ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.antragPflegeKindRechtzeitig 4 0 ⟨2027, 4, 2⟩ ⟨2027, 6, 1⟩ = .nein := by decide +kernel

/-- Drei Jahre ab der Leistung: am gleichbenannten Tag noch nicht verjährt, vier Tage später schon, wenn nichts die Frist hemmt. -/
theorem ktnDrg_fristen_anspruch :
    dauer .anspruchVerjaehrung = .jahre 3 ∧
    AustrianLawLean.KtnDRG.Jubilaeum.verjaehrt ⟨2027, 3, 15⟩ ⟨2030, 3, 15⟩ .nein = .nein ∧
    AustrianLawLean.KtnDRG.Jubilaeum.verjaehrt ⟨2027, 3, 15⟩ ⟨2030, 3, 19⟩ .nein = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.KtnDRG
