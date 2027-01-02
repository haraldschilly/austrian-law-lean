import AustrianLawLean.Grundlagen.Wertung

/-!
# Für welche Kreditinstitute die §§ 10 bis 21b nicht oder nur teilweise gelten (§ 3 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 3 (`NOR40278033`).

Zitate:
* **§ 3 Abs 1 Z 11 lit b:** „auf solche Kreditinstitute finden die folgenden Bestimmungen dieses Bundesgesetzes Anwendung: § 5 Abs. 1
  Z 1 bis 4a und Z 6 bis 14, §§ 38 bis 39b mit Ausnahme des § 39 Abs. 2d in Verbindung mit § 69 Abs. 3, §§ 41 bis 42, § 65, §§ 69 bis
  70a, §§ 71 bis 73a und §§ 98 bis 99e“
* **§ 3 Abs 4:** „Auf Kreditinstitute, die zum Betrieb des Investmentgeschäftes berechtigt sind, sind die §§ 4 und 5 sowie die übrigen
  Bestimmungen dieses Bundesgesetzes nur soweit anzuwenden, wie das InvFG 2011 dies anordnet“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 3 in dieser Fassung bis 31. Dezember 2027.

## Rechtsprechung

Keine.

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Die übrigen Ausnahmen des § 3 (etwa reine Wechselstuben Abs 1 Z 9, Förderkreditinstitute nach Abs 1 Z 6, Post Z 3, Immobilienfonds Abs 4a,
Vorsorgekassen Abs 7)
betreffen keine der Bestimmungen der §§ 10 bis 21b oder keine Kreditinstitute; sie bleiben außer Ansatz. Die Oesterreichische
Nationalbank als Erwerberin (Abs 1 Z 1) ist nicht modelliert. Welche §§ 10 bis 21b das InvFG 2011 anordnet, ist nicht gelesen.

## Nicht modelliert

Keine eigenen Stellen: § 3 ist in `BWG/Ausnahmen` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 BWG als Eingang der §§ 10 bis 21b: Förder-Kreditinstitute, Investmentgeschäft | `bwg_sonderstellung`

namespace AustrianLawLean.BWG.Geltungsausnahme

open Grundlagen.Wertung

/-- Die Stellung des betroffenen Kreditinstituts nach § 3. -/
inductive Sonderstellung where
  /-- Keine der beiden Sonderstellungen. -/
  | keine
  /-- Förder-Kreditinstitut nach § 3 Abs 1 Z 11 (lit a erfüllt). -/
  | foerderKreditinstitut
  /-- Zum Investmentgeschäft berechtigt (§ 3 Abs 4). -/
  | investmentgeschaeft
  deriving DecidableEq, Repr

/-- Sind die §§ 10 bis 21b anwendbar? -/
def anwendbar : Sonderstellung → Wertung
  | .keine => .ja
  | .foerderKreditinstitut => .nein
  | .investmentgeschaeft => .offen

/-- Eine Rechtsfolge der §§ 10 bis 21b unter diesem Vorbehalt. -/
def unter (s : Sonderstellung) (folge : Wertung) : Wertung := (anwendbar s).und folge

/-- **Vorbehalt:** Beim Förder-Kreditinstitut nie, beim Investmentgeschäft nie `ja`, sonst unverändert. -/
theorem bwg_sonderstellung (w : Wertung) :
    unter .keine w = w ∧ unter .foerderKreditinstitut w = .nein ∧ unter .investmentgeschaeft w ≠ .ja := by
  cases w <;> decide

end AustrianLawLean.BWG.Geltungsausnahme
