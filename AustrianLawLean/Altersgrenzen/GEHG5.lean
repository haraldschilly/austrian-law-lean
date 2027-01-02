import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.GehG.LehrerMehrdienst

/-!
# Übersicht „Altersgrenzen“: Gehaltsgesetz 1956, Zeitkonto

Zeile der Seite `site/beitraege/altersgrenzen/GEHG-5.md`, gebunden an `GehG.LehrerMehrdienst.antragZulaessig`. Für beamtete Lehrpersonen
des Bundes.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Verbrauch des Zeitkontos ab 50 (§ 61 Abs 16 Z 1 GehG) | `gehg_zeitkonto_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.GEHG5

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | zeitkontoVerbrauch
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .zeitkontoVerbrauch => 50

def beginn : Zeile → Beginn
  | .zeitkontoVerbrauch => .geburtstag

def thema : Zeile → Thema
  | .zeitkontoVerbrauch => .arbeit

/-- § 61 Abs 16 Z 1: Bei Geburt am 1. September 1977 ist der Verbrauch ab 1. September 2027 zulässig, bei Geburt am 2. September 1977 noch nicht. -/
theorem gehg_zeitkonto_alter_zeile :
    alter .zeitkontoVerbrauch = 50 ∧
    AustrianLawLean.GehG.LehrerMehrdienst.antragZulaessig ⟨1977, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 3, 1⟩ 2027 = true ∧
    AustrianLawLean.GehG.LehrerMehrdienst.antragZulaessig ⟨1977, 9, 2⟩ ⟨2027, 9, 1⟩ ⟨2027, 3, 1⟩ 2027 = false := by decide +kernel

end AustrianLawLean.Altersgrenzen.GEHG5
