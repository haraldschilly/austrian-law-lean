import AustrianLawLean.Grundlagen.Meldefrist

/-!
# BAO: Anzeige einer selbständigen Erwerbstätigkeit beim Finanzamt (§§ 120 Abs 2, 121)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. BAO § 120 (`NOR40145156`), § 121 (`NOR40104655`). Gesetzesnummer `10003940`.

Zitate:
* **§ 120 Abs 2 BAO** (`NOR40145156`): „Wer einen land- und forstwirtschaftlichen Betrieb, einen gewerblichen Betrieb oder
  eine sonstige selbständige Erwerbstätigkeit begründet oder aufgibt, hat dies dem für die Erhebung der Umsatzsteuer
  zuständigen Finanzamt anzuzeigen.“
* **§ 121 BAO** (`NOR40104655`): „Die Anzeigen gemäß den §§ 120 und 120a sind binnen einem Monat, gerechnet vom Eintritt des
  anmeldungspflichtigen Ereignisses, zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt; das Modul setzt den Wortlaut um.

## Befunde

* **Befund:** Wer selbständig wird oder aufhört, zeigt das binnen einem Monat beim Finanzamt an (`anzeige_selbstaendig_beispiele`).

## Nicht modelliert

* Die weiteren Anzeigen (§§ 120 Abs 1 und 3, 120a) und die Verschiebung eines Fristendes an freien Tagen (§ 108 Abs 3 BAO):
  Beides steht in `BAO.Pflichten120`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120 Abs 2, 121 BAO | `anzeige_selbstaendig_beispiele`

namespace AustrianLawLean.BAO.Anzeigen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- §§ 120 Abs 2, 121: Frist der Anzeige beim Finanzamt; `none`, wenn keine selbständige Tätigkeit begründet oder aufgegeben
    wird.
    @key p120/abs2, p121 -/
def anzeigeFrist (begruendet aufgibt : Bool) : Option Meldefrist :=
  if begruendet || aufgibt then some (.monate 1) else none

theorem anzeige_selbstaendig_beispiele :
    anzeigeFrist true false = some (.monate 1) ∧ anzeigeFrist false true = some (.monate 1) ∧ anzeigeFrist false false = none := by
  decide

end AustrianLawLean.BAO.Anzeigen
