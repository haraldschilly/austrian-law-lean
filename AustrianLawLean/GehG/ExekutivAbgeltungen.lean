import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.GehG.ExekutivGehalt

/-!
# Bundesbeamte, Exekutivdienst: Funktions- und Verwendungsabgeltung (§§ 78 bis 80 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 78 (`NOR40115357`), § 79 (`NOR40115358`), § 80 (`NOR40010726`).

Personenkreis: Beamtinnen und Beamte des Bundes des Exekutivdienstes. Nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 78 Abs 1 GehG:** „Einem Beamten des Exekutivdienstes, der vorübergehend, aber an mindestens 29 aufeinanderfolgenden Kalendertagen auf einem gegenüber seiner
  Funktionsgruppe um mindestens zwei Funktionsgruppen höher zugeordneten Arbeitsplatz verwendet wird, gebührt eine nicht ruhegenußfähige Funktionsabgeltung.“
* **§ 79 Abs 6 GehG:** „Die Verwendungsabgeltung darf die Höhe einer Verwendungszulage nach § 75 nicht übersteigen, die dem Beamten des Exekutivdienstes im Fall einer
  dauernden Verwendung auf dem betreffenden Arbeitsplatz gebührte.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze unter „GehG §78“: 32 Treffer, nur Kopfdaten der ersten 10; §§ 79, 80 nicht abgefragt).

## Spannungen

**Bloße Wortlautfragen:**
* § 79 Abs 3 nennt Beträge für den Unterschied E 2a auf E 1 und E 2b auf E 2a; für E 2c nichts. Für E 2c ergibt sich `none`.
* § 78 Abs 7 und § 79 Abs 8 verlangen den „verhältnismäßigen Teil“ je Kalendertag; gerechnet sind die Tage des Monats.

## Annahmen

* Vorrückungsbetrag (§§ 78, 79) ist Eingabe in Cent. Bei Funktionsgruppe 12 der Verwendungsgruppe E 1 ist nach § 78 Abs 4a der Vorrückungsbetrag des Gehalts E 1 einzugeben.
* „Mindestens 29 aufeinanderfolgende Kalendertage“ zählt Beginn und Ende mit.

## Nicht modelliert

* § 78 Abs 6a: die neu gerechnete Ergänzungszulage ist als Betrag einzugeben.

@nicht-modelliert p78/abs4a: bei Funktionsgruppe 12 der Verwendungsgruppe E 1 ist der Vorrückungsbetrag des Gehalts E 1 einzugeben; Folge: die Funktion rechnet ihn nicht selbst
@nicht-modelliert p78/abs5a/satz3: bei Verwendungszulage nach § 75 Abs 2 ist die tatsächlich gebührende Funktionszulage statt der Einstufungszulage einzugeben; Folge: die Deckelung rechnet mit dem eingegebenen Wert
@nicht-modelliert p80/abs4/satz3: Redaktionsvermerk zur Aufhebung

## Mutationsprüfung

99 Mutanten, 84 gültig, 79 getötet. Die 5 überlebenden sind gleichwertig: Funktionsgruppe 2 ist vor dem Bereich 3 bis 5 abgefangen, gleiche
Verwendungsgruppe vor dem Vergleich in `abgeltungHalbe`, und drei Vertauschungen von Argumenten symmetrischer Funktionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78 bis 80 GehG 1956 | `gehg_exek_abgeltung_erst_ab_zwei_gruppen`

namespace AustrianLawLean.GehG.ExekutivAbgeltungen

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (EGruppe)
open GehG.ExekutivGehalt (rang)

/-! ## Funktionsabgeltung (§ 78) -/

/-- § 78 Abs 4: Welche Funktionsgruppe (0 = Grundlaufbahn) der höheren Verwendungsgruppe `ziel` steht in derselben Zeile wie die eigene Einstufung? `none`: die
    Tabelle nennt nichts (E 2c, oder keine höhere Gruppe).
    @key p78/abs4 -/
def zielFunktionsgruppe (eigene : EGruppe) (fg : Nat) (ziel : EGruppe) : Option Nat :=
  if rang ziel ≤ rang eigene ∨ eigene == .e2c then none
  else if fg = 0 then some 0
  else if eigene == .e2a && ziel == .e1 then
    (if fg = 1 then some 1 else if fg = 2 then some 2 else if 3 ≤ fg ∧ fg ≤ 5 then some 3 else if fg = 6 then some 4 else if fg = 7 then some 5 else none)
  else none

example : [1, 2, 3, 4, 5, 6, 7].map (fun f => zielFunktionsgruppe .e2a f .e1) = [some 1, some 2, some 3, some 3, some 3, some 4, some 5] ∧
    zielFunktionsgruppe .e2a 8 .e1 = none ∧ zielFunktionsgruppe .e2a 0 .e1 = some 0 ∧ zielFunktionsgruppe .e2b 0 .e2a = some 0 ∧ zielFunktionsgruppe .e2b 0 .e1 = some 0 ∧
    zielFunktionsgruppe .e2b 1 .e2a = none ∧ zielFunktionsgruppe .e2c 0 .e2b = none ∧ zielFunktionsgruppe .e1 3 .e2a = none ∧
    zielFunktionsgruppe .e2a 0 .e2a = none ∧ zielFunktionsgruppe .e2b 1 .e1 = none := by decide

/-- Der Sachverhalt zur Funktionsabgeltung. `eigene`/`fg`: Einstufung, bei ständiger Verwendung auf höher eingestuftem Arbeitsplatz (Abs 5) oder bei Ergänzungs- oder
    Verwendungszulage nach § 77a bzw. § 75 Abs 4 (Abs 5a Satz 2) die Einstufung jenes Arbeitsplatzes. -/
structure Funktionsfall where
  exekutivdienst : Bool
  vorübergehend : Bool
  von : Datum
  bis : Datum
  eigene : EGruppe
  fg : Nat
  arbeitsplatz : EGruppe
  arbeitsplatzFg : Nat
  /-- Abs 5a Satz 1: Anspruch auf Ergänzungszulage nach § 77a für denselben Arbeitsplatz. -/
  ergaenzung77aFuerArbeitsplatz : Bool
  /-- Abs 9 Z 1. -/
  niedrigereVerwendungsgruppe : Bool
  /-- Abs 9 Z 2. -/
  beruecksichtigteStellvertretung : Bool
  deriving DecidableEq, Repr

def musterFunktionsfall : Funktionsfall := ⟨true, true, ⟨2027, 1, 1⟩, ⟨2027, 1, 31⟩, .e1, 1, .e1, 4, false, false, false⟩

/-- § 78 Abs 1 bis 5a und 9: Die Zahl der halben Vorrückungsbeträge. `some 0`: kein Anspruch; `none`: nicht Exekutivdienst oder die Tabelle des Abs 4 nennt nichts.
    @key p78/abs1/satz1 @key p78/abs1/satz2 @key p78/abs2 @key p78/abs5 @key p78/abs5a/satz1 @key p78/abs5a/satz2 @key p78/abs9/satz1 @key p78/abs9/z1 @key p78/abs9/z2 -/
def abgeltungHalbe (f : Funktionsfall) : Option Nat :=
  if !f.exekutivdienst then none
  else if !f.vorübergehend || !GehG.Abgeltungen.mindestdauer f.von f.bis || f.ergaenzung77aFuerArbeitsplatz || f.niedrigereVerwendungsgruppe
      || f.beruecksichtigteStellvertretung then some 0
  else
    let start : Option Nat :=
      if rang f.arbeitsplatz = rang f.eigene then some f.fg
      else if rang f.eigene < rang f.arbeitsplatz then zielFunktionsgruppe f.eigene f.fg f.arbeitsplatz
      else none
    start.map (fun s => GehG.Abgeltungen.halbeVorrueckungsbetraege (f.arbeitsplatzFg - s))

example : abgeltungHalbe musterFunktionsfall = some 2 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 3 } = some 1 ∧
    abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 2 } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with eigene := .e2a, fg := 6, arbeitsplatzFg := 7 } = some 2 ∧
    abgeltungHalbe { musterFunktionsfall with vorübergehend := false } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with bis := ⟨2027, 1, 28⟩ } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with ergaenzung77aFuerArbeitsplatz := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with niedrigereVerwendungsgruppe := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with beruecksichtigteStellvertretung := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with arbeitsplatz := .e2a } = none ∧ abgeltungHalbe { musterFunktionsfall with exekutivdienst := false } = none := by decide +kernel

/-- § 78 Abs 3: Die Abgeltung vor der Deckelung in Cent.
    @key p78/abs3/satz1 @key p78/abs3/z1 @key p78/abs3/z2 -/
def abgeltungVorDeckel (halbe vorrueckungsbetrag : Nat) : Nat := GehG.Abgeltungen.abgeltungVorDeckel halbe vorrueckungsbetrag

/-- § 78 Abs 6, 6a und 6b: Die Abgeltung wird so gekürzt, dass sie zusammen mit der Funktionszulage des ständigen Arbeitsplatzes und der Ergänzungszulage nach § 77
    (Abs 6a: der neu gerechneten) die Funktionszulage des vorübergehenden Arbeitsplatzes nicht übersteigt. `vergleichOhneMehrleistung` (Abs 6b): Funktionsgruppe 8 bis 11 ohne
    Funktionszulage nach § 74 Abs 4.
    @key p78/abs6/satz1 @key p78/abs6/z1 @key p78/abs6/z2 @key p78/abs6/s1 @key p78/abs6a @key p78/abs6b -/
def deckelung (abgeltung zulageStaendig ergaenzung77 zulageVoruebergehend : Nat) (vergleichOhneMehrleistung : Bool) : Nat :=
  GehG.Abgeltungen.deckelung abgeltung zulageStaendig ergaenzung77 zulageVoruebergehend 0 0 vergleichOhneMehrleistung

example : deckelung 10000 30000 0 100000 false = 10000 ∧ deckelung 10000 95000 0 100000 false = 5000 ∧ deckelung 10000 60000 35000 100000 false = 5000 ∧
    deckelung 10000 120000 0 100000 false = 0 ∧ deckelung 10000 60000 0 100000 true = 9110 ∧ abgeltungVorDeckel 1 5001 = 2501 := by decide

/-- § 78 Abs 7: Der Anteil je Kalendertag bei nur einem Teil des Monats. § 79 Abs 8 ebenso.
    @key p78/abs7 @key p79/abs8 -/
def anteilFuerTage (betrag tage tageDesMonats : Nat) : Nat := GehG.Abgeltungen.anteilFuerTage betrag tage tageDesMonats

/-- § 78 Abs 8 und § 79 Abs 7: Aufeinanderfolgende Vertretungen auf wechselnden Arbeitsplätzen werden wie eine durchgehende gewertet; die 29 Tage gelten für die Summe.
    @key p78/abs8/satz1 @key p78/abs8/satz2 @key p78/abs8/satz3 @key p79/abs7/satz1 @key p79/abs7/satz2 @key p79/abs7/satz3 -/
def durchgehendeMindestdauer (abschnitte : List Nat) : Bool := GehG.Abgeltungen.durchgehendeMindestdauer abschnitte

example : anteilFuerTage 31000 15 31 = 15000 ∧ durchgehendeMindestdauer [15, 14] = true ∧ durchgehendeMindestdauer [15, 13] = false := by decide

/-- Befund: Die Abgeltung entsteht erst bei zwei Funktionsgruppen Unterschied. -/
theorem gehg_exek_abgeltung_erst_ab_zwei_gruppen :
    abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 2 } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 3 } = some 1 := by
  decide +kernel

/-! ## Verwendungsabgeltung (§ 79) -/

/-- § 79 Abs 3 und 4: Die halben Vorrückungsbeträge für den Unterschied der Verwendungsgruppen: E 2a auf E 1 zwei (ein ganzer), E 2b auf E 2a einer, zusammengezählt.
    `none`: nach Abs 3 nichts genannt (E 2c, oder kein höherer Arbeitsplatz).
    @key p79/abs3/satz1 @key p79/abs3/satz2 @key p79/abs3/z1 @key p79/abs3/z2 @key p79/abs4 -/
def halbeFuerGruppen (eigene arbeitsplatz : EGruppe) : Option Nat :=
  match eigene, arbeitsplatz with
  | .e2a, .e1 => some 2
  | .e2b, .e2a => some 1
  | .e2b, .e1 => some 3
  | _, _ => none

example : halbeFuerGruppen .e2a .e1 = some 2 ∧ halbeFuerGruppen .e2b .e2a = some 1 ∧ halbeFuerGruppen .e2b .e1 = some 3 ∧ halbeFuerGruppen .e2c .e2b = none ∧
    halbeFuerGruppen .e2c .e2a = none ∧ halbeFuerGruppen .e1 .e2a = none ∧ halbeFuerGruppen .e2a .e2a = none := by decide

/-- Der Sachverhalt zur Verwendungsabgeltung. `eigene`: bei ständig höher eingestuftem Arbeitsplatz oder Verwendungszulage nach § 75 Abs 4 dessen Verwendungsgruppe
    (Abs 5 und 5a). -/
structure Verwendungsfall where
  exekutivdienst : Bool
  vorübergehend : Bool
  von : Datum
  bis : Datum
  eigene : EGruppe
  arbeitsplatz : EGruppe
  /-- Abs 5a Satz 1: Anspruch auf Verwendungszulage nach § 75 Abs 4 für denselben Arbeitsplatz. -/
  verwendungszulage75Abs4FuerArbeitsplatz : Bool
  /-- Abs 9. -/
  beruecksichtigteStellvertretung : Bool
  deriving DecidableEq, Repr

def musterVerwendungsfall : Verwendungsfall := ⟨true, true, ⟨2027, 1, 1⟩, ⟨2027, 1, 31⟩, .e2a, .e1, false, false⟩

/-- § 79 Abs 1 bis 6 und 9: Die Verwendungsabgeltung in Cent, gedeckelt durch die Verwendungszulage, die bei dauernder Verwendung gebührte. `none`: nicht Exekutivdienst
    oder nach Abs 3 kein Betrag genannt.
    @key p79/abs1/satz1 @key p79/abs1/satz2 @key p79/abs2 @key p79/abs5 @key p79/abs5a/satz1 @key p79/abs5a/satz2 @key p79/abs6 @key p79/abs9 -/
def verwendungsabgeltung (f : Verwendungsfall) (vorrueckungsbetrag verwendungszulageBeiDauer : Nat) : Option Nat :=
  if !f.exekutivdienst then none
  else if !f.vorübergehend || !GehG.Abgeltungen.mindestdauer f.von f.bis || f.verwendungszulage75Abs4FuerArbeitsplatz || f.beruecksichtigteStellvertretung then some 0
  else (halbeFuerGruppen f.eigene f.arbeitsplatz).map (fun h => min (rundeKaufm (h * vorrueckungsbetrag) 2) verwendungszulageBeiDauer)

example : verwendungsabgeltung musterVerwendungsfall 10000 100000 = some 10000 ∧ verwendungsabgeltung musterVerwendungsfall 10000 5000 = some 5000 ∧
    verwendungsabgeltung { musterVerwendungsfall with eigene := .e2b, arbeitsplatz := .e2a } 10000 100000 = some 5000 ∧
    verwendungsabgeltung { musterVerwendungsfall with vorübergehend := false } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with bis := ⟨2027, 1, 28⟩ } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with verwendungszulage75Abs4FuerArbeitsplatz := true } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with beruecksichtigteStellvertretung := true } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with eigene := .e2c, arbeitsplatz := .e2b } 10000 100000 = none ∧
    verwendungsabgeltung { musterVerwendungsfall with exekutivdienst := false } 10000 100000 = none := by decide +kernel

/-! ## Gemeinsame Bestimmungen (§ 80) -/

/-- § 80 Abs 1: Wird eine Beamtin oder ein Beamter des Exekutivdienstes vorübergehend auf einem höherwertigen Arbeitsplatz des Allgemeinen Verwaltungs- oder des
    Militärischen Dienstes verwendet, richtet sich die Höhe nach den Kriterien der §§ 78 und 79. `ja`: sinngemäß anzuwenden.
    @key p80/abs1 -/
def sinngemaessAnderenDiensten (avdOderMilitaerArbeitsplatz voruebergehendHoeherwertig : Bool) : Wertung :=
  GehG.Abgeltungen.sinngemaessBeiExekutivOderMilitaer avdOderMilitaerArbeitsplatz voruebergehendHoeherwertig

/-- § 80 Abs 2: Für denselben Zeitraum nur eine der anspruchsbegründenden Verwendungen, die mit dem höchsten Anspruch (Beträge in Cent).
    @key p80/abs2/satz1 @key p80/abs2/satz2 -/
def hoechsteAbgeltung (betraege : List Nat) : Nat := GehG.Abgeltungen.hoechsteAbgeltung betraege

/-- § 80 Abs 3: Für einen Arbeitsplatz je Zeitraum nur eine Person; bei gemeinsamer Vertretung nur, wer überwiegend vertritt.
    @key p80/abs3/satz1 @key p80/abs3/satz2 -/
def anteilBeiMehrerenVertretern (ueberwiegend : Bool) : Wertung := GehG.Abgeltungen.anteilBeiMehrerenVertretern ueberwiegend

/-- § 80 Abs 4: Maßgebend ist, dass der Arbeitsplatz dem Exekutivdienst zugeordnet ist, unabhängig davon, wer vertreten wird; Arbeitsplätze anderer Dienste erfasst Abs 1.
    @key p80/abs4/satz1 @key p80/abs4/satz2 -/
def arbeitsplatzAnspruchsbegruendend (zumExekutivdienst avdOderMilitaer : Bool) : Wertung :=
  GehG.Abgeltungen.arbeitsplatzAnspruchsbegruendend zumExekutivdienst avdOderMilitaer

example : sinngemaessAnderenDiensten true true = .ja ∧ sinngemaessAnderenDiensten false true = .offen ∧ hoechsteAbgeltung [100, 300, 200] = 300 ∧
    anteilBeiMehrerenVertretern false = .nein ∧ arbeitsplatzAnspruchsbegruendend true false = .ja ∧ arbeitsplatzAnspruchsbegruendend false false = .nein := by decide

end AustrianLawLean.GehG.ExekutivAbgeltungen
