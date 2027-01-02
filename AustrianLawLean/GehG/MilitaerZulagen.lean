import AustrianLawLean.GehG.MilitaerGehalt
import AustrianLawLean.GehG.Funktionszulage

/-!
# Bundesbeamte, Militärischer Dienst: Funktionszulage, Verwendungszulage und Abgeltungen (§§ 91, 92, 95 bis 97 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 91 (`NOR40274411`), § 92 (`NOR40274412`), § 95 (`NOR40189542`), § 96 (`NOR40189543`), § 97 (`NOR40010738`). Die Tabellen der §§ 91 und 92 gelten seit 1. Juli 2026.

Personenkreis: Beamtinnen und Beamte des Bundes des Militärischen Dienstes (Militärpersonen); nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 91 Abs 1 Satz 1 GehG:** „Militärpersonen gebührt eine ruhegenußfähige Funktionszulage, wenn sie dauernd mit einem Arbeitsplatz betraut sind, der nach § 147 BDG 1979 einer der nachstehend angeführten Funktionsgruppen zugeordnet ist.“
* **§ 91 Abs 2 GehG:** „Es gebührt die jeweils höchste Funktionsstufe, zumindest aber die Funktionsstufe 1.“
* **§ 92 Abs 1 Satz 2 GehG:** „In der Verwendungsgruppe M ZO 3 gilt ausschließlich die Verwendungsgruppe M ZO 1 als höhere Verwendungsgruppe.“
* **§ 95 Abs 1 GehG:** „Einer Militärperson, die vorübergehend, aber an mindestens 29 aufeinanderfolgenden Kalendertagen auf einem gegenüber ihrer Funktionsgruppe um mindestens zwei Funktionsgruppen höher zugeordneten Arbeitsplatz verwendet wird gebührt eine nicht ruhegenußfähige Funktionsabgeltung.“
* **§ 97 Abs 5 Satz 2 GehG:** „Der Anspruch besteht unabhängig davon, ob auch der Vertretene dem Militärischen Dienst angehört.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze „GehG 1956 §91“: 5 Treffer, die ersten vier angesehen).
* **VwGH Ra 2020/12/0067 (ECLI:AT:VWGH:2023:RA2020120067.L01):** »Für eine Auslegung in dem Sinn, dass ("im Sinne einer teleologischen Interpretation bei den höheren Verwendungsgruppen") die zu vergleichende Funktionszulage "jedenfalls um den Anteil, der den zeitlichen Mehrleistungen gewidmet sei, zu reduzieren" sei, bietet der eindeutige Wortlaut keinen Raum.« (Ra 2020/12/0067 zu § 91 Abs 5): `funktionszulageHoeher` vergleicht die vollen Beträge.
* **VwGH 2011/12/0159 (ECLI:AT:VWGH:2014:2011120159.X01):** ‚Dauernd ist eine Verwendung, wenn von vornherein keine zeitliche Begrenzung bestand‘ (Umschreibung); die Eingabe `betraut` meint die dauernde Betrauung in diesem Sinn.
* **VwGH Ra 2016/12/0044 (ECLI:AT:VWGH:2017:RA2016120044.L01):** ‚Bei einer nach § 40 Abs 4 Z 2 BDG bloß provisorischen Betrauung ist auch bei mehr als sechs Monaten keine Funktionszulage nach § 91 zu gewähren, allenfalls eine Ergänzungszulage nach § 94a‘ (Umschreibung); auch dafür ist `betraut` falsch.
* §§ 92, 95, 96 und 97 nicht abgefragt.

## Spannungen

### § 92 Abs 1a ohne M ZO 2
**Art:** Wortlaut.
**Wortlaut:** Die Tabelle des Abs 1 nennt die Spalte „M BO 2 und M ZO 2“, die des Abs 1a nur „M BO 2“.
**Rechtsprechung:** nicht abgefragt.
**Modell:** Für übergeleitete Personen der Gruppe M ZO 2 vor der Zielstufe gibt `verwendungszulage` kein Ergebnis.

**Bloße Wortlautfragen:**
* § 91 Abs 4 erfasst die Funktionsgruppen 8 und 9 von M BO 2 und M ZO 2; Abs 4a erlaubt den Ausschluss dieses Absatzes auch in M ZO 3. Gerechnet ist die Abgeltung für M ZO 3 nicht (`leitend`).
* Die Tabelle des § 95 Abs 5 hat in der Spalte M BUO weniger Zeilen als in den Spalten M BO; das Modell liest sie oben bündig (**Lesart**), wie bei § 37 Abs 4 für den Allgemeinen Verwaltungsdienst.

## Annahmen

* Besoldungsdienstalter und Zeiten auf Arbeitsplätzen in Monaten, Beträge in Cent je Monat, gerundet kaufmännisch.
* Für M ZCh nennt § 91 keine Funktionsgruppe und § 92 keinen Tabellenbetrag für M BO 1 und M ZO 1 als eigene Gruppe.
* Liegt der Arbeitsplatz mehr als eine Verwendungsgruppe höher, zählt § 92 Abs 3 für die dazwischenliegende Gruppe M BO 2 die Spalte „M BO 2 und M ZO 2“ (**Lesart**).

## Nicht modelliert

@nicht-modelliert p91/abs4a/satz1: die Erklärung selbst ist Eingabe; Zeitraum und Wirksamkeit rechnet `ausschlussZeitraum`
@nicht-modelliert p96/abs2: Fristbeginn mit dem ersten Tag der tatsächlichen Ausübung, als Eingabe `von`

## Mutationsprüfung

`tools/mutiere.py`, 2. Jänner 2027: 828 gültige Mutanten, 787 getötet, 41 überlebt. Die Lücken bei `istNaechsthoehere`, der Tabelle des § 95 Abs 5, `ausschlussZeitraum` und `verwendungszulage` sind danach mit Beispielen geschlossen (nicht neu mutiert); die übrigen geprüften sind gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 95 bis 97 GehG (Funktionszulage, Verwendungszulage, Abgeltungen) | `gehg_mil_funktion_tabellen`, `gehg_mil_verwendungszulage_zielstufe`

namespace AustrianLawLean.GehG.MilitaerZulagen

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (MGruppe)

/-! ## Funktionszulage (§ 91) -/

/-- Die Gruppe der Tabelle: M BO 1 und M ZO 1 (`bo1`), M BO 2, M ZO 2 und M ZO 3 (`bo2`), M BUO und M ZUO (`buo`). -/
inductive Klasse where
  | bo1
  | bo2
  | buo
  deriving DecidableEq, Repr

def klasse : MGruppe → Option Klasse
  | .mbo1 | .mzo1 => some .bo1
  | .mbo2 | .mzo2 | .mzo3 => some .bo2
  | .mbuo | .mzuo => some .buo
  | .mzch => none

/-- § 91 Abs 1 Satz 2: Die Funktionszulagen in Cent nach Funktionsgruppe 1, 2, … und Funktionsstufe 1 bis 4. -/
def funktionsTabelle : Klasse → List (List Nat)
  | .bo1 => [[7930, 23540, 43920, 50140], [39150, 62690, 140850, 234610], [42330, 77440, 169600, 280710], [45070, 98670, 184620, 296010], [103570, 181880, 324730, 442460], [124810, 210330, 355940, 470670]]
  | .bo2 => [[9400, 10980, 12550, 14150], [10980, 14150, 17180, 23540], [26730, 37700, 54750, 109520], [34510, 46950, 75120, 148670], [37700, 50140, 81330, 159640], [46950, 62690, 109520, 184620], [54750, 70490, 117320, 203400], [110370, 147190, 220740, 309010], [117720, 161950, 242840, 367810]]
  | .buo => [[9400, 10980, 12550, 14150], [10980, 14150, 17180, 20380], [15740, 23540, 31360, 54750], [23540, 31360, 39150, 62690], [31360, 39150, 62690, 95500], [39150, 46950, 78300, 101730], [46950, 62690, 93890, 125240]]

/-- Befund: Zeilenzahl und Spaltensummen stimmen mit einer getrennten Auslesung überein. -/
theorem gehg_mil_funktion_tabellen :
    [Klasse.bo1, .bo2, .buo].map (fun k => (funktionsTabelle k).length) = [6, 9, 7] ∧
    [Klasse.bo1, .bo2, .buo].map (fun k => [0, 1, 2, 3].map (fun i => (funktionsTabelle k).foldl (fun s z => s + z.getD i 0) 0)) =
      [[362860, 654550, 1219660, 1774600], [449110, 602240, 931350, 1520360], [177120, 228820, 335120, 474440]] := by decide

/-- § 91 Abs 1: Die Funktionszulage in Cent; `none`: für Gruppe, Funktionsgruppe oder Stufe ist nichts angeführt.
    @key p91/abs1/satz1 @key p91/abs1/satz2 -/
def zulageTabelle (g : MGruppe) (fg stufe : Nat) : Option Nat :=
  if fg = 0 ∨ stufe = 0 then none
  else (klasse g).bind (fun k => ((funktionsTabelle k)[fg - 1]?).bind (fun z => z[stufe - 1]?))

example : zulageTabelle .mbo1 1 1 = some 7930 ∧ zulageTabelle .mzo1 6 4 = some 470670 ∧ zulageTabelle .mbo2 9 4 = some 367810 ∧ zulageTabelle .mzo3 4 2 = some 46950 ∧
    zulageTabelle .mbuo 2 4 = some 20380 ∧ zulageTabelle .mzuo 7 3 = some 93890 ∧ zulageTabelle .mzch 1 1 = none ∧ zulageTabelle .mbo1 7 1 = none ∧
    zulageTabelle .mbo2 0 1 = none ∧ zulageTabelle .mbo2 1 0 = none ∧ zulageTabelle .mbuo 8 1 = none := by decide

/-- § 91 Abs 2: Die Funktionsstufe nach dem Besoldungsdienstalter in Monaten.
    @key p91/abs2/satz1 @key p91/abs2/z1/satz1 @key p91/abs2/z1/lita @key p91/abs2/z1/litb @key p91/abs2/z1/litc @key p91/abs2/z1/litd
    @key p91/abs2/z2/satz1 @key p91/abs2/z2/lita @key p91/abs2/z2/litb @key p91/abs2/z2/litc @key p91/abs2/z2/litd @key p91/abs2/z3/satz1
    @key p91/abs2/z3/lita @key p91/abs2/z3/litb @key p91/abs2/z3/litc @key p91/abs2/z3/litd @key p91/abs2/s1 -/
def stufeNachDienstalter (g : MGruppe) (bdaMonate : Nat) : Nat :=
  let (v, d, z) : Nat × Nat × Nat := match g with
    | .mbo1 | .mzo1 => (426, 282, 138)
    | .mbo2 | .mzo2 => (450, 306, 162)
    | .mzo3 => (486, 342, 198)
    | _ => (492, 348, 204)
  if v ≤ bdaMonate then 4 else if d ≤ bdaMonate then 3 else if z ≤ bdaMonate then 2 else 1

example : stufeNachDienstalter .mbo1 425 = 3 ∧ stufeNachDienstalter .mzo1 426 = 4 ∧ stufeNachDienstalter .mbo1 281 = 2 ∧ stufeNachDienstalter .mbo1 282 = 3 ∧
    stufeNachDienstalter .mbo1 137 = 1 ∧ stufeNachDienstalter .mbo1 138 = 2 ∧ stufeNachDienstalter .mbo2 449 = 3 ∧ stufeNachDienstalter .mzo2 450 = 4 ∧
    stufeNachDienstalter .mbo2 305 = 2 ∧ stufeNachDienstalter .mbo2 306 = 3 ∧ stufeNachDienstalter .mbo2 161 = 1 ∧ stufeNachDienstalter .mbo2 162 = 2 ∧
    stufeNachDienstalter .mzo3 485 = 3 ∧ stufeNachDienstalter .mzo3 486 = 4 ∧ stufeNachDienstalter .mzo3 341 = 2 ∧ stufeNachDienstalter .mzo3 342 = 3 ∧
    stufeNachDienstalter .mzo3 197 = 1 ∧ stufeNachDienstalter .mzo3 198 = 2 ∧ stufeNachDienstalter .mbuo 491 = 3 ∧ stufeNachDienstalter .mbuo 492 = 4 ∧
    stufeNachDienstalter .mzuo 347 = 2 ∧ stufeNachDienstalter .mzuo 348 = 3 ∧ stufeNachDienstalter .mzch 203 = 1 ∧ stufeNachDienstalter .mzch 204 = 2 := by decide

/-- § 91 Abs 3 Satz 1: Funktionsgruppen, in denen Stufe 4 eine vierjährige Dienstzeit braucht: M BO 1 Gruppen 5 und 6, M BO 2 Gruppen 8 und 9. -/
def braucht4Jahre (g : MGruppe) (fg : Nat) : Bool := (g == .mbo1 && (fg == 5 || fg == 6)) || (g == .mbo2 && (fg == 8 || fg == 9))

/-- § 91 Abs 2 und 3: Die gebührende Funktionsstufe. `monateImArbeitsplatz`: Monate auf Arbeitsplätzen der betreffenden Funktionsgruppe, samt Zeiten in höherer
    Funktionsgruppe oder gleichwertiger Funktion außerhalb des Militärischen Dienstes (Satz 2).
    @key p91/abs3/satz1 @key p91/abs3/satz2 @key p91/abs3/z1 @key p91/abs3/z2 -/
def funktionsstufe (g : MGruppe) (fg bdaMonate monateImArbeitsplatz : Nat) : Nat :=
  let s := stufeNachDienstalter g bdaMonate
  if s = 4 && braucht4Jahre g fg && monateImArbeitsplatz < 48 then 3 else s

example : funktionsstufe .mbo1 5 426 47 = 3 ∧ funktionsstufe .mbo1 5 426 48 = 4 ∧ funktionsstufe .mbo1 4 426 0 = 4 ∧ funktionsstufe .mbo2 8 450 47 = 3 ∧
    funktionsstufe .mbo2 9 450 48 = 4 ∧ funktionsstufe .mbo2 7 450 0 = 4 ∧ funktionsstufe .mzo1 5 426 0 = 4 ∧ funktionsstufe .mzo2 8 450 0 = 4 ∧
    funktionsstufe .mbo1 6 138 0 = 2 := by decide

/-- § 91 Abs 3a: Bei M BO 1 Gruppe 6 oder M BO 2 Gruppe 9 mit Stufe 3, die alle zeitlichen Voraussetzungen der Stufe 4 der nächstniedrigeren Gruppe erfüllt, gebührt die höhere
    Funktionszulage der Stufe 4 jener Gruppe. `monateNiedrigere`: Monate auf Arbeitsplätzen der nächstniedrigeren oder höheren Funktionsgruppe. `ausbildungsphaseGesperrt`: Ausbildungsphase ohne
    Ausnahme des § 97 Abs 2. `none`: kein Anspruch oder kein Betrag angeführt.
    @key p91/abs3a/satz1 @key p91/abs3a/z1 @key p91/abs3a/z2 @key p91/abs3a/s1 -/
def funktionszulage (betraut ausbildungsphaseGesperrt : Bool) (g : MGruppe) (fg bdaMonate monate monateNiedrigere : Nat) : Option Nat :=
  if !betraut || ausbildungsphaseGesperrt then none
  else
    let s := funktionsstufe g fg bdaMonate monate
    let voll := zulageTabelle g fg s
    if s == 3 && stufeNachDienstalter g bdaMonate == 4 && ((g == .mbo1 && fg == 6) || (g == .mbo2 && fg == 9)) && decide (48 ≤ monateNiedrigere) then
      match voll, zulageTabelle g (fg - 1) 4 with
      | some a, some b => some (max a b)
      | _, _ => voll
    else voll

example : funktionszulage true false .mbo1 6 426 48 0 = some 470670 ∧ funktionszulage true false .mbo1 6 426 47 48 = some 442460 ∧ funktionszulage true false .mbo1 6 426 47 47 = some 355940 ∧
    funktionszulage true false .mbo2 9 450 0 48 = some 309010 ∧ funktionszulage true false .mbo2 9 450 0 47 = some 242840 ∧ funktionszulage true false .mbo1 6 282 47 48 = some 355940 ∧
    funktionszulage true false .mzo1 6 426 0 48 = some 470670 ∧ funktionszulage false false .mbo1 6 426 48 0 = none ∧ funktionszulage true false .mzch 1 100 0 0 = none ∧
    funktionszulage true true .mbo1 6 426 48 0 = none := by decide

/-- § 91 Abs 4: Durch die Funktionszulage aller Mehrleistungen abgegolten: M BO 1, M ZO 1 Gruppen 5 und 6; M BO 2, M ZO 2 Gruppen 8 und 9. -/
def leitend (g : MGruppe) (fg : Nat) : Bool :=
  ((g == .mbo1 || g == .mzo1) && (fg == 5 || fg == 6)) || ((g == .mbo2 || g == .mzo2) && (fg == 8 || fg == 9))

/-- § 91 Abs 4 Satz 2 und Abs 4b Satz 1: 30,89 % für zeitliche Mehrleistungen; `none`: nicht in einer dieser Funktionsgruppen.
    @key p91/abs4/satz1 @key p91/abs4/satz2 -/
def zeitanteil (g : MGruppe) (fg zulage : Nat) : Option Nat := if leitend g fg then some (GehG.Funktionszulage.zeitlicheAbgeltung zulage) else none

example : zeitanteil .mbo1 5 470670 = some 145390 ∧ zeitanteil .mzo2 9 100000 = some 30890 ∧ zeitanteil .mzo3 9 100000 = none ∧ zeitanteil .mbo1 4 100000 = none ∧
    zeitanteil .mbo2 5 100000 = none ∧ zeitanteil .mbo2 8 100000 = some 30890 ∧ zeitanteil .mzo1 6 100000 = some 30890 := by decide

/-- § 91 Abs 4a: Zeitraum der Erklärung: Beginn frühestens der Monatserste des Abgabemonats, Dauer zwölf Monate; mit Bedingung oder ohne Schriftform unwirksam. Auch M ZO 3
    (Gruppen 8 und 9) kann nach dem Wortlaut erklären.
    @key p91/abs4a/satz2 @key p91/abs4a/satz3 @key p91/abs4a/satz4 -/
def ausschlussZeitraum (g : MGruppe) (fg : Nat) (schriftlich bedingt : Bool) (abgabe : Datum) (spaeterer : Option Datum) : Option (Datum × Datum) :=
  if leitend g fg || (g == .mzo3 && (fg == 8 || fg == 9)) then
    GehG.Funktionszulage.ausschlussZeitraum .a1 5 schriftlich bedingt abgabe spaeterer
  else none

example : ausschlussZeitraum .mbo1 5 true false ⟨2027, 3, 15⟩ none = some (⟨2027, 3, 1⟩, ⟨2028, 2, 29⟩) ∧ ausschlussZeitraum .mzo3 9 true false ⟨2027, 3, 15⟩ none ≠ none ∧
    ausschlussZeitraum .mbo1 5 true true ⟨2027, 3, 15⟩ none = none ∧ ausschlussZeitraum .mbo1 5 false false ⟨2027, 3, 15⟩ none = none ∧
    ausschlussZeitraum .mbo1 4 true false ⟨2027, 3, 15⟩ none = none := by decide +kernel

example : ausschlussZeitraum .mzo3 8 true false ⟨2027, 3, 15⟩ none ≠ none ∧ ausschlussZeitraum .mzo3 7 true false ⟨2027, 3, 15⟩ none = none ∧
    ausschlussZeitraum .mzo1 5 true false ⟨2027, 3, 15⟩ none ≠ none := by decide +kernel

/-- § 91 Abs 4a Satz 5: Die Abberufung beendet den Ausschluss mit Ablauf des Kalendermonats.
    @key p91/abs4a/satz5 -/
def ausschlussEnde (ende : Datum) (abberufung : Option Datum) : Datum := GehG.Funktionszulage.ausschlussEnde ende abberufung

/-- § 91 Abs 4b: Nach der Erklärung reduziert sich die Zulage um 30,89 %; Mehrdienstleistungen bis 40 Stunden im Monat (angeordnet/pauschaliert), der Rest 1:1 in Freizeit.
    @key p91/abs4b/satz1 @key p91/abs4b/satz2 @key p91/abs4b/satz3 -/
def nachErklaerung (zulage stunden : Nat) : Nat × Nat × Nat :=
  (GehG.Funktionszulage.reduzierteZulage zulage, GehG.Funktionszulage.mehrdienstAufteilung stunden)

example : nachErklaerung 470670 55 = (325280, 40, 15) := by decide

/-- § 91 Abs 5: Dauernd mit einer Funktion einer höheren Verwendungsgruppe betraut: die höhere der beiden Funktionszulagen (Funktionsstufe nach der eigenen Gruppe, Eingabe).
    @key p91/abs5/satz1 @key p91/abs5/satz2 @key p91/abs5/satz3 -/
def funktionszulageHoeher (eigene hoehere : Option Nat) : Option Nat := GehG.Funktionszulage.zulageBeiHoehererFunktion eigene hoehere

example : funktionszulageHoeher (some 200) (some 300) = some 300 ∧ funktionszulageHoeher (some 400) (some 300) = some 400 := by decide

/-! ## Verwendungszulage (§ 92) -/

/-- Rang der Verwendungsgruppe für „höher“: M ZCh 0, M BUO/ZUO 1, M BO 2/ZO 2/ZO 3 2, M BO 1/ZO 1 3. -/
def rang : MGruppe → Nat
  | .mzch => 0
  | .mbuo | .mzuo => 1
  | .mbo2 | .mzo2 | .mzo3 => 2
  | .mbo1 | .mzo1 => 3

/-- § 92 Abs 1 Satz 2: Die Verwendungszulage in Cent je Gehaltsstufe. -/
def verwendungsTabelle : MGruppe → List Nat
  | .mbo2 | .mzo2 => [17930, 22700, 25710, 30780, 36980, 43180, 48410, 50710, 54460, 62270, 67480, 71800, 79170, 85940, 92320, 97670, 98960]
  | .mzo3 => [19660, 17340, 20660, 23820, 28030, 33940, 40160, 46380, 49550, 51870, 58650, 65160]
  | .mbuo | .mzuo => [16460, 15590, 16050, 16320, 17050, 19800, 23820, 27310, 32640, 40010, 44340, 46520, 50990, 54040, 54890, 56020, 57500, 63860, 69480]
  | .mzch => [9540, 10260, 10840, 11570, 12130, 12860, 13740, 14580, 15320, 16200, 17050]
  | .mbo1 | .mzo1 => []

/-- § 92 Abs 1a: Die Beträge für nach § 169c Abs 1 Übergeleitete bis zur Zielstufe. M ZO 2 ist dort nicht angeführt. -/
def verwendungsTabelleUebergeleitet : MGruppe → List Nat
  | .mbo2 => [22090, 24410, 29320, 35400, 41750, 47820, 50140, 52440, 60680, 66730, 70070, 77440, 84350, 90730, 97220, 98960, 98960]
  | .mzo3 => [19660, 16460, 22090, 24410, 29320, 35400, 41750, 47820, 50140, 52440, 60680, 66730]
  | .mbuo | .mzuo => [15320, 16050, 16050, 16770, 17480, 22090, 25550, 28900, 36260, 43620, 45070, 48120, 53740, 54320, 55470, 56780, 58200, 69480, 69480]
  | .mzch => [9820, 10560, 11100, 11860, 12550, 13310, 14150, 15040, 15740, 16600, 17480, 17480]
  | _ => []

example : [MGruppe.mbo2, .mzo3, .mbuo, .mzch].map (fun g => ((verwendungsTabelle g).length, (verwendungsTabelle g).sum)) =
    [(17, 986470), (12, 455220), (19, 722690), (11, 144090)] ∧
    [MGruppe.mbo2, .mzo3, .mbuo, .mzch].map (fun g => ((verwendungsTabelleUebergeleitet g).length, (verwendungsTabelleUebergeleitet g).sum)) =
    [(17, 1048510), (12, 466900), (19, 748750), (12, 165690)] := by decide

def tabellenBetrag (uebergeleitet : Bool) (g : MGruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (if uebergeleitet then verwendungsTabelleUebergeleitet g else verwendungsTabelle g)[stufe - 1]?

/-- § 92 Abs 1 Satz 1 bis 3: Die nächsthöheren Verwendungsgruppen: M BUO/ZUO → M BO 2, M ZO 2; M ZO 3 → ausschließlich M ZO 1; M ZCh → M BUO, M ZUO; M BO 2/ZO 2 → M BO 1/ZO 1. -/
def istNaechsthoehere (eigene arbeitsplatz : MGruppe) : Bool :=
  match eigene with
  | .mzch => arbeitsplatz == .mbuo || arbeitsplatz == .mzuo
  | .mbuo | .mzuo => arbeitsplatz == .mbo2 || arbeitsplatz == .mzo2
  | .mzo3 => arbeitsplatz == .mzo1
  | .mbo2 | .mzo2 => arbeitsplatz == .mbo1 || arbeitsplatz == .mzo1
  | .mbo1 | .mzo1 => false

/-- Je eigene Gruppe die nächsthöheren, in der Reihenfolge M ZCh, M BUO, M ZUO, M BO 2, M ZO 2, M ZO 3, M BO 1, M ZO 1. -/
example : [MGruppe.mzch, .mbuo, .mzuo, .mbo2, .mzo2, .mzo3, .mbo1, .mzo1].map (fun e =>
    [MGruppe.mzch, .mbuo, .mzuo, .mbo2, .mzo2, .mzo3, .mbo1, .mzo1].filter (istNaechsthoehere e)) =
    [[.mbuo, .mzuo], [.mbo2, .mzo2], [.mbo2, .mzo2], [.mbo1, .mzo1], [.mbo1, .mzo1], [.mzo1], [], []] := by decide

/-- § 92 Abs 1, 1a und 3: Die dazwischenliegenden Gruppen bei noch höherem Arbeitsplatz (je eine Spalte je Rang: M BUO, dann M BO 2). -/
def zwischenbetraege (u : Bool) (eigene arbeitsplatz : MGruppe) (stufe : Nat) : Nat :=
  ([MGruppe.mbuo, .mbo2].filter (fun g => rang eigene < rang g && rang g < rang arbeitsplatz)).foldl
    (fun s g => s + (tabellenBetrag u g stufe).getD 0) 0

/-- Der Sachverhalt zur Verwendungszulage. -/
structure Verwendung where
  eigene : MGruppe
  arbeitsplatz : MGruppe
  /-- Dauernd auf dem höheren Arbeitsplatz verwendet, ohne ernannt zu sein. -/
  dauernd : Bool
  /-- Nach § 169c Abs 1 übergeleitet und Zielstufe noch nicht erreicht. -/
  uebergeleitetVorZielstufe : Bool
  /-- Gehaltsstufe. -/
  stufe : Nat
  /-- Funktionszulage der Militärperson und jene, die ihr bei Ernennung in die Gruppe des Arbeitsplatzes gebührte (dieselbe Funktionsstufe). -/
  eigeneFunktionszulage : Nat
  zulageBeiErnennung : Nat
  /-- Arbeitsplatz ist der Funktionsgruppe 7, 8 oder 9 der Verwendungsgruppe M BO 1 zugeordnet (Abs 4). -/
  fg7bis9 : Bool
  /-- Gehalt samt Funktionszulage und nach § 12b zu berücksichtigende Zulagen, und das höhere Fixgehalt (für Abs 4). -/
  gehaltMitZulagen : Nat
  fixgehalt : Nat
  /-- Fall des Abs 6 (`nachAbs6`): dann braucht es keine dauernde Verwendung. -/
  abs6 : Bool
  /-- Ausbildungsphase ohne Ausnahme des § 97 Abs 2. -/
  ausbildungsphaseGesperrt : Bool

def musterVerwendung : Verwendung := ⟨.mbuo, .mbo2, true, false, 1, 0, 0, false, 0, 0, false, false⟩

/-- § 92 Abs 6: Abweichend von Abs 1 bis 5 gebührt die Zulage auch bei befristeter Verwendung nach § 94a für mehr als sechs Monate oder bei Verwendung im Kabinett oder Büro
    eines Staatssekretärs oder obersten Organs, wenn diese Verwendung einer höheren Gruppe zugeordnet ist.
    @key p92/abs6/satz1 @key p92/abs6/z1/satz1 @key p92/abs6/z1/lita @key p92/abs6/z1/litb @key p92/abs6/z2 -/
def nachAbs6 (befristet94aUeberSechsMonate kabinett zugeordnetHoeher : Bool) : Bool := (befristet94aUeberSechsMonate || kabinett) && zugeordnetHoeher

example : nachAbs6 true false true = true ∧ nachAbs6 false true true = true ∧ nachAbs6 false false true = false ∧ nachAbs6 true true false = false := by decide

/-- § 92 Abs 1 bis 6 und § 97 Abs 2: Die Verwendungszulage in Cent; `none`: keine Zulage nach der Tabelle (weder dauernd noch Fall des Abs 6, Ausbildungsphase,
    keine höhere Gruppe, kein Betrag für die Stufe).
    Bei einem Arbeitsplatz der Funktionsgruppe 7 bis 9 (M BO 1): 50 % der Differenz zum Fixgehalt; sonst Tabellenbetrag samt dazwischenliegenden Gruppen, vermindert um
    die Hälfte eines Überschusses der eigenen Funktionszulage.
    @key p92/abs1/satz1 @key p92/abs1/satz2 @key p92/abs1/satz3 @key p92/abs1a @key p97/abs2 @key p92/abs2/satz1 @key p92/abs2/satz2 @key p92/abs3 @key p92/abs4 -/
def verwendungszulage (v : Verwendung) : Option Nat :=
  if !(v.dauernd || v.abs6) || v.ausbildungsphaseGesperrt || !(rang v.eigene < rang v.arbeitsplatz) then none
  else if v.eigene == .mzo3 && v.arbeitsplatz != .mzo1 then none
  else if v.fg7bis9 && (v.arbeitsplatz == .mbo1 || v.arbeitsplatz == .mzo1) then some (rundeKaufm (v.fixgehalt - v.gehaltMitZulagen) 2)
  else if (v.eigene == .mbuo || v.eigene == .mzuo) && v.arbeitsplatz == .mzo3 then none
  else
    (tabellenBetrag v.uebergeleitetVorZielstufe v.eigene v.stufe).map (fun basis =>
      let hoeher := if v.eigene == .mzo3 then 0 else zwischenbetraege v.uebergeleitetVorZielstufe v.eigene v.arbeitsplatz v.stufe
      (basis + hoeher) - rundeKaufm (v.eigeneFunktionszulage - v.zulageBeiErnennung) 2)

example : verwendungszulage { musterVerwendung with arbeitsplatz := .mzo2, fg7bis9 := true, fixgehalt := 900000 } = some 16460 ∧
    verwendungszulage { musterVerwendung with eigene := .mzch, arbeitsplatz := .mzo3 } = some (9540 + 16460) := by decide

/-- § 92 Abs 5: 30,89 % der Verwendungszulage nach Abs 4 für zeitliche Mehrleistungen.
    @key p92/abs5/satz1 @key p92/abs5/satz2 -/
def zeitanteilAbs4 (zulage : Nat) : Nat := GehG.Funktionszulage.zeitlicheAbgeltung zulage

example : verwendungszulage musterVerwendung = some 16460 ∧ verwendungszulage { musterVerwendung with arbeitsplatz := .mbo1 } = some (16460 + 17930) ∧
    verwendungszulage { musterVerwendung with eigene := .mzch, arbeitsplatz := .mbo1, stufe := 2 } = some (10260 + 15590 + 22700) ∧
    verwendungszulage { musterVerwendung with eigene := .mzch, arbeitsplatz := .mbuo, stufe := 2 } = some 10260 ∧
    verwendungszulage { musterVerwendung with dauernd := false } = none ∧
    verwendungszulage { musterVerwendung with dauernd := false, abs6 := true } = some 16460 ∧
    verwendungszulage { musterVerwendung with ausbildungsphaseGesperrt := true } = none ∧ verwendungszulage { musterVerwendung with arbeitsplatz := .mbuo } = none ∧
    verwendungszulage { musterVerwendung with eigene := .mzo3, arbeitsplatz := .mzo1 } = some 19660 ∧
    verwendungszulage { musterVerwendung with eigene := .mzo3, arbeitsplatz := .mbo1 } = none ∧
    verwendungszulage { musterVerwendung with eigene := .mzo3, arbeitsplatz := .mbo1, fg7bis9 := true, gehaltMitZulagen := 800000, fixgehalt := 1206250 } = none ∧
    verwendungszulage { musterVerwendung with arbeitsplatz := .mzo3 } = none ∧
    verwendungszulage { musterVerwendung with eigene := .mbo1, arbeitsplatz := .mbo1 } = none ∧
    verwendungszulage { musterVerwendung with eigeneFunktionszulage := 5000, zulageBeiErnennung := 2000 } = some 14960 ∧
    verwendungszulage { musterVerwendung with uebergeleitetVorZielstufe := true } = some 15320 ∧
    verwendungszulage { musterVerwendung with eigene := .mzo2, arbeitsplatz := .mzo1, uebergeleitetVorZielstufe := true } = none ∧
    verwendungszulage { musterVerwendung with stufe := 20 } = none ∧ verwendungszulage { musterVerwendung with stufe := 0 } = none ∧
    verwendungszulage { musterVerwendung with arbeitsplatz := .mbo1, fg7bis9 := true, gehaltMitZulagen := 800000, fixgehalt := 1206250 } = some 203125 := by decide

example : zeitanteilAbs4 203125 = 62745 := by decide

/-- Befund: Für Übergeleitete vor der Zielstufe gilt eine andere Tabelle; M ZO 2 fehlt darin. -/
theorem gehg_mil_verwendungszulage_zielstufe : tabellenBetrag true .mzo2 1 = none ∧ tabellenBetrag false .mzo2 1 = some 17930 := by decide

/-! ## Abgeltungen (§§ 95 bis 97) -/

/-- § 95 Abs 5: Die Zeilen der Tabelle: M ZCh, M BUO/ZUO, M BO 2/ZO 2/ZO 3 (Funktionsgruppen, 0 = Grundlaufbahn), M BO 1/ZO 1. -/
def tabelleAbs5 : List (List Nat × List Nat × List Nat × Nat) :=
  [([0], [0], [0], 0), ([], [1], [1], 0), ([], [2], [2], 1), ([], [3, 4, 5, 6], [3], 2), ([], [7], [4], 2), ([], [], [5, 6], 2), ([], [], [7], 3), ([], [], [8, 9], 5)]

/-- § 95 Abs 5: Welche Funktionsgruppe der höheren Verwendungsgruppe steht in derselben Zeile wie die eigene Einstufung (`fg`, 0 = Grundlaufbahn)? `none`: nichts angeführt.
    @key p95/abs5 -/
def zielFunktionsgruppe (eigene : MGruppe) (fg : Nat) (ziel : MGruppe) : Option Nat :=
  if rang ziel ≤ rang eigene then none
  else if fg = 0 then some 0
  else
    let spalte (z : List Nat × List Nat × List Nat × Nat) : List Nat := match klasse eigene with
      | some .buo => z.2.1
      | some .bo2 => z.2.2.1
      | _ => []
    (tabelleAbs5.find? (fun z => (spalte z).contains fg)).bind (fun z => match klasse ziel with
      | some .bo2 => z.2.2.1.head?
      | some .bo1 => some z.2.2.2
      | _ => z.2.1.head?)

example : zielFunktionsgruppe .mbuo 1 .mbo2 = some 1 ∧ zielFunktionsgruppe .mbuo 4 .mbo2 = some 3 ∧ zielFunktionsgruppe .mbuo 7 .mbo2 = some 4 ∧
    zielFunktionsgruppe .mbuo 6 .mbo1 = some 2 ∧ zielFunktionsgruppe .mbuo 1 .mbo1 = some 0 ∧ zielFunktionsgruppe .mbo2 2 .mbo1 = some 1 ∧
    zielFunktionsgruppe .mbo2 5 .mbo1 = some 2 ∧ zielFunktionsgruppe .mbo2 7 .mbo1 = some 3 ∧ zielFunktionsgruppe .mbo2 9 .mbo1 = some 5 ∧
    zielFunktionsgruppe .mzch 0 .mbo1 = some 0 ∧ zielFunktionsgruppe .mbuo 8 .mbo2 = none ∧ zielFunktionsgruppe .mbo1 1 .mbo2 = none ∧
    zielFunktionsgruppe .mbo2 1 .mzo3 = none := by decide

/-- Die Tabelle des Abs 5 Zeile für Zeile: von M BUO nach M BO 2 und M BO 1, von M BO 2 nach M BO 1. -/
example : [1, 2, 3, 4, 5, 6, 7].map (fun f => zielFunktionsgruppe .mbuo f .mbo2) = [some 1, some 2, some 3, some 3, some 3, some 3, some 4] ∧
    [1, 2, 3, 4, 5, 6, 7].map (fun f => zielFunktionsgruppe .mbuo f .mbo1) = [some 0, some 1, some 2, some 2, some 2, some 2, some 2] ∧
    [1, 2, 3, 4, 5, 6, 7, 8, 9].map (fun f => zielFunktionsgruppe .mbo2 f .mbo1) =
      [some 0, some 1, some 2, some 2, some 2, some 2, some 3, some 5, some 5] ∧
    zielFunktionsgruppe .mzch 0 .mbuo = some 0 ∧ zielFunktionsgruppe .mzch 0 .mbo2 = some 0 := by decide

/-- Der Sachverhalt zur Funktionsabgeltung. `eigene`/`fg`: Einstufung, bei ständiger Verwendung auf höher eingestuftem Arbeitsplatz oder bei Ergänzungs- oder Verwendungszulage
    die dieses Arbeitsplatzes (Abs 7 und 7a). -/
structure Funktionsfall where
  eigene : MGruppe
  fg : Nat
  arbeitsplatz : MGruppe
  arbeitsplatzFg : Nat
  voruebergehend : Bool
  von : Datum
  bis : Datum
  /-- Ergänzungszulage nach § 94a für diesen Arbeitsplatz (Abs 7a Satz 1). -/
  ergaenzung94a : Bool
  /-- Stellvertretung, die bei der Bewertung des Arbeitsplatzes berücksichtigt ist (Abs 11 Z 2). -/
  beruecksichtigteStellvertretung : Bool
  /-- Probeweise Verwendung in der Ausbildungsphase auf wechselnden Arbeitsplätzen (Abs 11 Z 3). -/
  probeweise : Bool
  /-- Ausbildungsphase ohne Ausnahme nach § 148 Abs 6 Z 1 oder 2 BDG (§ 97 Abs 2). -/
  ausbildungsphaseGesperrt : Bool
  /-- Der Arbeitsplatz ist dem Militärischen Dienst zugeordnet (§ 97 Abs 5). -/
  militaerischerArbeitsplatz : Bool

def musterFunktionsfall : Funktionsfall :=
  ⟨.mbo2, 2, .mbo2, 5, true, ⟨2027, 1, 1⟩, ⟨2027, 1, 31⟩, false, false, false, false, true⟩

/-- § 95 Abs 1 bis 3, 5, 7, 7a und 11, § 97 Abs 2 und 5: Die Zahl der halben Vorrückungsbeträge. `some 0`: kein Anspruch; `none`: Arbeitsplatz nicht dem Militärischen Dienst
    zugeordnet oder Tabelle des Abs 5 nennt nichts.
    @key p95/abs1/satz1 @key p95/abs1/satz2 @key p95/abs2 @key p95/abs3/satz1 @key p95/abs3/z1 @key p95/abs3/z2 @key p95/abs7 @key p95/abs7a/satz1
    @key p95/abs11/satz1 @key p95/abs11/z1 @key p95/abs11/z2 @key p95/abs11/z3 @key p97/abs5/satz1 @key p97/abs5/satz2 @key p97/abs5/satz3 -/
def abgeltungHalbe (f : Funktionsfall) : Option Nat :=
  if !f.militaerischerArbeitsplatz then none
  else if !f.voruebergehend || !GehG.Abgeltungen.mindestdauer f.von f.bis || f.ergaenzung94a || decide (rang f.arbeitsplatz < rang f.eigene)
      || f.beruecksichtigteStellvertretung || f.probeweise || f.ausbildungsphaseGesperrt then some 0
  else
    let start : Option Nat :=
      if rang f.arbeitsplatz = rang f.eigene then some f.fg else zielFunktionsgruppe f.eigene f.fg f.arbeitsplatz
    start.map (fun s => GehG.Abgeltungen.halbeVorrueckungsbetraege (f.arbeitsplatzFg - s))

example : abgeltungHalbe musterFunktionsfall = some 2 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 4 } = some 1 ∧
    abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 3 } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatz := .mbo1, arbeitsplatzFg := 4 } = some 2 ∧
    abgeltungHalbe { musterFunktionsfall with voruebergehend := false } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with bis := ⟨2027, 1, 28⟩ } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with ergaenzung94a := true } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatz := .mbuo } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with beruecksichtigteStellvertretung := true } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with probeweise := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with ausbildungsphaseGesperrt := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with militaerischerArbeitsplatz := false } = none ∧
    abgeltungHalbe { musterFunktionsfall with arbeitsplatz := .mzo3 } = some 2 := by decide +kernel

/-- § 95 Abs 3 und Abs 6: Die Abgeltung vor der Deckelung in Cent; `vorrueckungsbetrag` bei M BO 1 Gruppe 7 nach dem Gehalt M BO 1 (Abs 6).
    @key p95/abs6 -/
def abgeltungVorDeckel (halbe vorrueckungsbetrag : Nat) : Nat := GehG.Abgeltungen.abgeltungVorDeckel halbe vorrueckungsbetrag

/-- § 95 Abs 8, 8a und 8b: Abgeltung, Funktionszulage des ständigen Arbeitsplatzes und Ergänzungszulage nach § 94 (bei Abs 8a die fiktive) übersteigen die Funktionszulage des
    vorübergehenden Arbeitsplatzes nicht; `vergleichOhneMehrleistung`: Arbeitsplatz M BO 1/ZO 1 Gruppe 5 oder 6 bzw. M BO 2/ZO 2/ZO 3 Gruppe 8 oder 9 ohne Funktionszulage nach § 91 Abs 4.
    @key p95/abs8/satz1 @key p95/abs8/z1 @key p95/abs8/z2 @key p95/abs8/s1 @key p95/abs8a @key p95/abs8b -/
def deckelung (abgeltung zulageStaendig ergaenzung94 zulageVoruebergehend : Nat) (vergleichOhneMehrleistung : Bool) : Nat :=
  GehG.Abgeltungen.deckelung abgeltung zulageStaendig ergaenzung94 zulageVoruebergehend 0 0 vergleichOhneMehrleistung

example : deckelung 10000 30000 0 100000 false = 10000 ∧ deckelung 10000 95000 0 100000 false = 5000 ∧ deckelung 10000 60000 35000 100000 false = 5000 ∧
    deckelung 10000 60000 0 100000 true = 9110 ∧ abgeltungVorDeckel 3 1000 = 1500 := by decide

/-- § 95 Abs 7a Satz 2 und 3 und § 96 Abs 5a Satz 2: Von welcher Einstufung ist bei Anspruch auf Ergänzungszulage nach § 94a oder Verwendungszulage nach § 92 auszugehen?
    `verwendungszulageNach92Abs2`: dann ist bei der Funktionsabgeltung die tatsächliche Funktionszulage maßgebend.
    @key p95/abs7a/satz2 @key p95/abs7a/satz3 @key p96/abs5a/satz2 -/
def funktionszulageMassgebend (arbeitsplatzZulage eigeneZulage : Nat) (verwendungszulageNach92Abs2 : Bool) : Nat :=
  if verwendungszulageNach92Abs2 then eigeneZulage else arbeitsplatzZulage

example : funktionszulageMassgebend 900 500 true = 500 ∧ funktionszulageMassgebend 900 500 false = 900 := by decide

/-- § 95 Abs 9 und § 96 Abs 8: Anteil je Kalendertag bei nur einem Teil des Monats.
    @key p95/abs9 @key p96/abs8 -/
def anteilFuerTage (betrag tage tageDesMonats : Nat) : Nat := GehG.Abgeltungen.anteilFuerTage betrag tage tageDesMonats

/-- § 95 Abs 10 und § 96 Abs 7: Aufeinanderfolgende Vertretungen auf wechselnden Arbeitsplätzen zählen als eine; die 29 Tage gelten für die Summe. Die Höhe ist je Arbeitsplatz
    anteilsmäßig, arbeitsfreie Tage zählen zur vorher ausgeübten Tätigkeit.
    @key p95/abs10/satz1 @key p95/abs10/satz2 @key p95/abs10/satz3 @key p96/abs7/satz1 @key p96/abs7/satz2 @key p96/abs7/satz3 -/
def durchgehendeMindestdauer (abschnitte : List Nat) : Bool := GehG.Abgeltungen.durchgehendeMindestdauer abschnitte

example : anteilFuerTage 31000 15 31 = 15000 ∧ durchgehendeMindestdauer [10, 19] = true ∧ durchgehendeMindestdauer [10, 18] = false := by decide

/-- § 96 Abs 3 und 4: Die Zahl der halben Vorrückungsbeträge je Stufe: aus M BO 2, M ZO 2, M BUO, M ZUO eine Gruppe höher zwei (ein Vorrückungsbetrag), aus M ZO 3 nach M BO 1
    oder M ZO 1 zwei, aus M ZCh eine Gruppe höher einer; bei mehr Gruppen zusammengezählt. `none`: keine höhere Gruppe oder kein Fall der Tabelle.
    @key p96/abs3/satz1 @key p96/abs3/satz2 @key p96/abs3/z1 @key p96/abs3/z1a @key p96/abs3/z2 @key p96/abs4 -/
def halbeFuerGruppen (eigene arbeitsplatz : MGruppe) : Option Nat :=
  if rang arbeitsplatz ≤ rang eigene then none
  else match eigene with
    | .mzo3 => if arbeitsplatz == .mzo1 || arbeitsplatz == .mbo1 then some 2 else none
    | .mzch => some (1 + 2 * (rang arbeitsplatz - 1))
    | .mbuo | .mzuo | .mbo2 | .mzo2 => some (2 * (rang arbeitsplatz - rang eigene))
    | .mbo1 | .mzo1 => none

example : halbeFuerGruppen .mbuo .mbo2 = some 2 ∧ halbeFuerGruppen .mbuo .mbo1 = some 4 ∧ halbeFuerGruppen .mbo2 .mbo1 = some 2 ∧
    halbeFuerGruppen .mzo3 .mzo1 = some 2 ∧ halbeFuerGruppen .mzo3 .mbo1 = some 2 ∧ halbeFuerGruppen .mzo3 .mbo2 = none ∧
    halbeFuerGruppen .mzch .mbuo = some 1 ∧ halbeFuerGruppen .mzch .mbo2 = some 3 ∧ halbeFuerGruppen .mzch .mbo1 = some 5 ∧
    halbeFuerGruppen .mbo1 .mbo1 = none ∧ halbeFuerGruppen .mbo2 .mbuo = none := by decide

/-- § 96 Abs 1, 5, 5a Satz 1, 6 und 9 und § 97 Abs 2 und 5: Die Verwendungsabgeltung in Cent. `hoechstensVerwendungszulage`: die Verwendungszulage, die bei dauernder Verwendung
    gebührte (Abs 6). `some 0`: kein Anspruch; `none`: nicht dem Militärischen Dienst zugeordnet oder keine höhere Gruppe.
    @key p96/abs1/satz1 @key p96/abs1/satz2 @key p96/abs5 @key p96/abs5a/satz1 @key p96/abs6 @key p96/abs9 -/
def verwendungsabgeltung (f : Funktionsfall) (verwendungszulage92Abs6 : Bool)
    (vorrueckungsbetrag hoechstensVerwendungszulage : Nat) : Option Nat :=
  if !f.militaerischerArbeitsplatz then none
  else if !f.voruebergehend || !GehG.Abgeltungen.mindestdauer f.von f.bis || verwendungszulage92Abs6 || f.beruecksichtigteStellvertretung || f.ausbildungsphaseGesperrt then some 0
  else (halbeFuerGruppen f.eigene f.arbeitsplatz).map (fun h => min (abgeltungVorDeckel h vorrueckungsbetrag) hoechstensVerwendungszulage)

def musterVerwendungsfall : Funktionsfall := { musterFunktionsfall with eigene := .mbuo, arbeitsplatz := .mbo2 }

example : verwendungsabgeltung musterVerwendungsfall false 1000 5000 = some 1000 ∧ verwendungsabgeltung musterVerwendungsfall false 1000 700 = some 700 ∧
    verwendungsabgeltung musterVerwendungsfall true 1000 5000 = some 0 ∧ verwendungsabgeltung { musterVerwendungsfall with beruecksichtigteStellvertretung := true } false 1000 5000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with voruebergehend := false } false 1000 5000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with ausbildungsphaseGesperrt := true } false 1000 5000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with militaerischerArbeitsplatz := false } false 1000 5000 = none ∧
    verwendungsabgeltung { musterVerwendungsfall with arbeitsplatz := .mbuo } false 1000 5000 = none := by decide +kernel

/-- § 97 Abs 1: Bei vorübergehender Verwendung auf einem höherwertigen Arbeitsplatz des Allgemeinen Verwaltungsdienstes oder Exekutivdienstes sind Funktions- und Verwendungsabgeltung
    nach den Kriterien der §§ 95 und 96 zu ermitteln; `.offen` sonst.
    @key p97/abs1 -/
def sinngemaessAnderenDiensten (avdOderExekutivArbeitsplatz voruebergehendHoeherwertig : Bool) : Wertung :=
  if avdOderExekutivArbeitsplatz && voruebergehendHoeherwertig then .ja else .offen

/-- § 97 Abs 2: In der Ausbildungsphase gebührt eine Zulage oder Abgeltung nur, wenn § 148 Abs 6 Z 1 (Leitungsfunktion) oder Z 2 (Kabinett) BDG zutrifft.
    @key p97/abs2 -/
def nichtDurchAusbildungsphaseAusgeschlossen (inAusbildungsphase leitung kabinett : Bool) : Bool := !inAusbildungsphase || leitung || kabinett

/-- § 97 Abs 3: Für denselben Zeitraum wird nur eine Verwendung abgegolten, die mit dem höchsten Anspruch.
    @key p97/abs3/satz1 @key p97/abs3/satz2 -/
def hoechsteAbgeltung (betraege : List Nat) : Nat := GehG.Abgeltungen.hoechsteAbgeltung betraege

/-- § 97 Abs 4: Bei mehreren Vertretern gebührt sie nur dem, der überwiegend vertritt; dass er überwiegend vertritt, begründet den Anspruch allein noch nicht.
    @key p97/abs4/satz1 @key p97/abs4/satz2 -/
def anteilBeiMehrerenVertretern (ueberwiegend : Bool) : Wertung := GehG.Abgeltungen.anteilBeiMehrerenVertretern ueberwiegend

example : sinngemaessAnderenDiensten true true = .ja ∧ sinngemaessAnderenDiensten true false = .offen ∧ sinngemaessAnderenDiensten false true = .offen ∧
    nichtDurchAusbildungsphaseAusgeschlossen false false false = true ∧ nichtDurchAusbildungsphaseAusgeschlossen true false false = false ∧
    nichtDurchAusbildungsphaseAusgeschlossen true true false = true ∧ nichtDurchAusbildungsphaseAusgeschlossen true false true = true ∧
    hoechsteAbgeltung [3, 9, 4] = 9 ∧ anteilBeiMehrerenVertretern true = .offen ∧ anteilBeiMehrerenVertretern false = .nein := by decide

end AustrianLawLean.GehG.MilitaerZulagen
