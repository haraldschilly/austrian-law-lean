import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.KtnDRG.Freistellungen
import AustrianLawLean.KtnDRG.Ruhestand

/-!
# Übersicht „Altersgrenzen“: Pflegefreistellung und Ruhestand der Kärntner Landesbeamten (§§ 13, 80 K-DRG 1994)

Zeilen der Seite `site/beitraege/altersgrenzen/KtnDRG.md`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersichtsseite Altersgrenzen: Kärnten, Pflegefreistellung bis zum 12. Geburtstag und Übertritt in den Ruhestand (§§ 13, 80 K-DRG) | `ktn_drg_pflege_bis_12`, `ktnDrg_uebertritt_wirkt_ab`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.KtnDRG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | pflegefreistellungKind
  | uebertrittRuhestand
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .pflegefreistellungKind => 12
  | .uebertrittRuhestand => 65

def beginn : Zeile → Beginn
  | .pflegefreistellungKind => .geburtstag
  | .uebertrittRuhestand => .monatsende

def thema : Zeile → Thema
  | .pflegefreistellungKind => .arbeit
  | .uebertrittRuhestand => .arbeit

/-- § 80 Abs 1 lit c und Abs 2a: vor dem 12. Geburtstag ja; am 12. Geburtstag die Spitalsbegleitung offen, die zweite Woche
    bis zum 13. offen und danach nein. -/
theorem ktn_drg_pflege_bis_12 :
    AustrianLawLean.KtnDRG.Freistellungen.begleitungAlter ⟨2016, 5, 10⟩ ⟨2016 + alter .pflegefreistellungKind, 5, 9⟩ = .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.begleitungAlter ⟨2016, 5, 10⟩ ⟨2016 + alter .pflegefreistellungKind, 5, 11⟩ = .nein ∧
    AustrianLawLean.KtnDRG.Freistellungen.alterZweiteWoche ⟨2016, 5, 10⟩ ⟨2028, 5, 9⟩ = .ja ∧
    AustrianLawLean.KtnDRG.Freistellungen.alterZweiteWoche ⟨2016, 5, 10⟩ ⟨2029, 5, 10⟩ = .nein := by decide +kernel

/-- § 13 Abs 1: Wer am 15. März 1970 geboren ist, tritt mit Ablauf des März 2035 in den Ruhestand. -/
theorem ktnDrg_uebertritt_wirkt_ab :
    AustrianLawLean.KtnDRG.Ruhestand.uebertrittMonat ⟨1970, 3, 15⟩ =
      some ((1970 + alter .uebertrittRuhestand) * 12 + 2) := by decide +kernel

end AustrianLawLean.Altersgrenzen.KtnDRG
