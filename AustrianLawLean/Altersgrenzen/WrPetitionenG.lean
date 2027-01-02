import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.WrPetitionen.Voraussetzungen

/-!
# Übersicht „Altersgrenzen“: Unterschrift unter eine Wiener Petition (Art. I § 1 Abs 1 Z 1 Wiener Petitionsgesetz)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Wien, Petition unterschreiben ab 16 | `wr_petition_ab_16`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.WrPetitionenG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | petition
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .petition => 16

def beginn : Zeile → Beginn
  | .petition => .geburtstag

def thema : Zeile → Thema
  | .petition => .waehlenStaat

/-- Am Tag vor dem 16. Geburtstag zählt die Unterschrift nicht, am Geburtstag zählt sie (Hauptwohnsitz in Wien). -/
theorem wr_petition_ab_16 :
    WrPetitionen.Voraussetzungen.unterzeichnerGueltig ⟨2011, 5, 10⟩ ⟨2011 + alter .petition, 5, 9⟩ true = .nein ∧
    WrPetitionen.Voraussetzungen.unterzeichnerGueltig ⟨2011, 5, 10⟩ ⟨2011 + alter .petition, 5, 10⟩ true = .ja := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.WrPetitionenG
