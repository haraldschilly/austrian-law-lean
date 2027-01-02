import AustrianLawLean.BDG.ExekutivMilitaer
import AustrianLawLean.GehG.Funktionszulage

/-!
# Bundesbeamte, Exekutivdienst: Gehalt, Dienstalterszulage, Funktionszulage, Fixgehalt, Verwendungszulage (§§ 72 bis 75 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 72 (`NOR40274400`), § 73 (`NOR40274401`), § 74 (`NOR40274402`), § 74a (`NOR40274403`), § 75 (`NOR40274404`). Die Tabellen gelten seit 1. Juli 2026.

Personenkreis: Beamtinnen und Beamte des Bundes des Exekutivdienstes (Verwendungsgruppen E 1, E 2a, E 2b, E 2c). Nicht Vertragsbedienstete, nicht Wachebeamte der alten
Verwendungsgruppen W (dort § 142 ff), nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 73 Abs 1 GehG:** „Der Beamtin oder dem Beamten gebührt nach zwei Jahren, die sie oder er in der jeweils höchsten Gehaltsstufe verbracht hat, eine ruhegenussfähige
  Dienstalterszulage („kleine Daz“).“
* **§ 74 Abs 1 GehG:** „Dem Beamten der Verwendungsgruppe E 1 oder E 2a gebührt eine ruhegenußfähige Funktionszulage, wenn er dauernd mit einem Arbeitsplatz betraut ist, der
  nach § 143 BDG 1979 einer der nachstehend angeführten Funktionsgruppen zugeordnet ist.“
* **§ 74a Abs 2 GehG:** „Die Bestimmungen der §§ 81 bis 83 sind auf die Beamten des Exekutivdienstes der Funktionsgruppe 12 der Verwendungsgruppe E 1 nicht anzuwenden.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze unter „GehG §74“ 50, „GehG §75“ 48 Treffer, je Auszüge der ersten 10 gelesen; RIS Justiz: keine Treffer).
* **VwGH 2012/12/0141 (ECLI:AT:VWGH:2013:2012120141.X02):** Nach § 74 Abs 5 hängt die Höhe der Funktionszulage grundsätzlich nicht davon ab, ob die Person in die
  Verwendungsgruppe des Arbeitsplatzes ernannt ist; die Funktionsstufe bemisst sich nach der eigenen Verwendungsgruppe. Das entspricht `funktionszulageHoeher`.
* **VwGH Ro 2017/12/0015 (ECLI:AT:VWGH:2018:RO2017120015.J02):** § 75 Abs 3 erfasst auch die Verwendung auf einem Arbeitsplatz einer noch höheren Verwendungsgruppe.
* **VwGH Ro 2017/12/0015 (ECLI:AT:VWGH:2018:RO2017120015.J03):** Zur damaligen Fassung: bei Übergeleiteten ergibt sich der Betrag über mehrere Verwendungsgruppen
  nicht unmittelbar aus der Tabelle des Abs 1a. Der geltende Abs 3 nennt Abs 1a ausdrücklich; gerechnet ist nach diesem Wortlaut.

## Spannungen

**Bloße Wortlautfragen:**
* § 73 Abs 1 Satz 2 sagt, die Dienstalterszulage erhöhe sich nach vier Jahren; Abs 2 nennt für die große Daz einen eigenen Betrag. Gerechnet ist der Betrag der großen Daz als
  ganze Zulage, nicht zusätzlich zur kleinen.
* § 73 Abs 2 führt E 2c nicht an: für E 2c ergibt sich kein Betrag (`none`).

## Annahmen

* Die Monate in der höchsten Gehaltsstufe (§ 73) und in der Funktionsgruppe (§ 74 Abs 3) sind nach den §§ 8 und 10 gezählte Monate (Hemmung: `GehG.Einstufung.gehemmteMonate`).
* Das Besoldungsdienstalter ist in Monaten eingegeben.

## Nicht modelliert

* § 74 Abs 4a Satz 1 bis 4 (Erklärung): die Fristrechnung ist die des § 30 Abs 4a GehG (`GehG.Funktionszulage.ausschlussZeitraum`).
* § 74a Abs 3 Z 1: § 10 (Hemmung) ist in den eingegebenen Monaten berücksichtigt.

## Mutationsprüfung

796 Mutanten, 752 gültig, 740 getötet. Die 12 überlebenden sind gleichwertig: die Bedingungen und `getD` in der Abs-3a-Verzweigung von `funktionszulage`
ändern kein Ergebnis (außerhalb der Gruppen 9 bis 11 gibt es keine niedrigere Gruppe oder keinen Tabellenbetrag); `.a1 5` oder 6 in `ausschlussZeitraum`;
Vertauschen der Argumente von `funktionszulageHoeher` (Maximum); die Rangzahlen (nur die Reihenfolge zählt); die zwei Vergleiche in `verwendungszulage`
(bei gleicher Gruppe ist die Zulage ohnehin 0).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 73, 74, 74a, 75 GehG 1956 | `gehg_exek_funktion_stufe4_braucht_vier_jahre`, `gehg_exek_fixbezug_ohne_zulagen`

namespace AustrianLawLean.GehG.ExekutivGehalt

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (EGruppe)

/-! ## Gehalt (§ 72) -/

/-- § 72: Das Gehalt in Cent je Verwendungsgruppe nach Gehaltsstufe 1 bis 19; `none`: kein Betrag angeführt. -/
def gehaltstabelle : EGruppe → List (Option Nat)
  | .e1 => [none, none, none, some 312890, some 325520, some 338140, some 350730, some 363080, some 382860, some 409650, some 429880, some 446500, some 466410, some 483210, some 496800, some 510720, some 524620, some 547710, some 563600]
  | .e2a => [none, none, some 272160, some 277640, some 287190, some 296500, some 302010, some 307320, some 312890, some 318490, some 324790, some 338140, some 353160, some 363920, some 375090, some 386570, some 397900, some 407230, some 414420]
  | .e2b => [some 256060, some 256060, some 256060, some 262980, some 267450, some 272160, some 276600, some 281320, some 286160, some 294270, some 306430, some 318490, some 326790, some 335800, some 348440, some 361060, some 373540, some 383420, some 390470]
  | .e2c => [some 245680, some 245680, some 245680, some 245680, some 245680, some 249080, some 252650, some 254490]

/-- Spaltensummen als Abschriftkontrolle. -/
example : [EGruppe.e1, .e2a, .e2b, .e2c].map (fun g => (gehaltstabelle g).foldl (fun s x => s + x.getD 0) 0) = [6952320, 5735420, 5853560, 1984620] ∧
    [EGruppe.e1, .e2a, .e2b, .e2c].map (fun g => (gehaltstabelle g).length) = [19, 19, 19, 8] := by decide

/-- § 72: Das Gehalt in Cent; `none`: Gehaltsstufe nicht angeführt (etwa E 1 in den Stufen 1 bis 3).
    @key p72/t1 -/
def gehalt (g : EGruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else ((gehaltstabelle g)[stufe - 1]?).join

example : gehalt .e1 4 = some 312890 ∧ gehalt .e1 3 = none ∧ gehalt .e2a 3 = some 272160 ∧ gehalt .e2a 2 = none ∧ gehalt .e2b 1 = some 256060 ∧
    gehalt .e2b 19 = some 390470 ∧ gehalt .e2c 8 = some 254490 ∧ gehalt .e2c 9 = none ∧ gehalt .e1 0 = none ∧ gehalt .e1 20 = none := by decide

/-! ## Dienstalterszulage (§ 73) -/

/-- § 73 Abs 2: Die Beträge der kleinen und der großen Dienstalterszulage in Cent; `none`: E 2c ist nicht angeführt. -/
def dazBetraege : EGruppe → Option (Nat × Nat)
  | .e1 => some (24270, 48540)
  | .e2a => some (8950, 14320)
  | .e2b => some (8950, 14150)
  | .e2c => none

/-- § 73 Abs 1 bis 3: Die Dienstalterszulage in Cent nach den in der jeweils höchsten Gehaltsstufe verbrachten Monaten (Vorrückung und Hemmung nach §§ 8, 10 eingerechnet).
    `some 0`: noch keine zwei Jahre; `none`: für die Verwendungsgruppe ist kein Betrag angeführt.
    @key p73/abs1/satz1 @key p73/abs1/satz2 @key p73/abs2 @key p73/abs3 -/
def dienstalterszulage (g : EGruppe) (monateHoechsteStufe : Nat) : Option Nat :=
  (dazBetraege g).map (fun (klein, gross) => if monateHoechsteStufe < 24 then 0 else if monateHoechsteStufe < 48 then klein else gross)

example : dienstalterszulage .e1 23 = some 0 ∧ dienstalterszulage .e1 24 = some 24270 ∧ dienstalterszulage .e1 47 = some 24270 ∧ dienstalterszulage .e1 48 = some 48540 ∧
    dienstalterszulage .e2a 24 = some 8950 ∧ dienstalterszulage .e2b 24 = some 8950 ∧ dienstalterszulage .e2a 48 = some 14320 ∧ dienstalterszulage .e2b 48 = some 14150 ∧ dienstalterszulage .e2c 60 = none := by decide

/-! ## Funktionszulage (§ 74) -/

/-- § 74 Abs 1 Satz 2: Die Funktionszulage in Cent nach Funktionsgruppe 1 (erste Zeile) und Funktionsstufe 1 bis 4. -/
def funktionsTabelle : EGruppe → List (List Nat)
  | .e1 => [[9400, 10980, 12550, 14150], [10980, 14150, 17180, 23540], [26730, 37700, 54750, 109520], [34510, 46950, 75120, 148670], [37700, 50140, 81330, 159640],
      [46950, 62690, 109520, 184620], [54750, 70490, 117320, 203400], [110370, 147190, 220740, 309010], [117720, 161950, 242840, 367810], [139830, 176540, 264790, 456080],
      [176540, 205990, 294260, 500120]]
  | .e2a => [[9400, 10980, 12550, 14150], [10980, 14150, 17180, 20380], [15740, 23540, 31360, 54750], [23540, 31360, 39150, 62690], [31360, 39150, 62690, 95500],
      [39150, 46950, 78300, 101730], [46950, 62690, 93890, 125240]]
  | .e2b | .e2c => []

/-- Spaltensummen als Abschriftkontrolle. -/
example : (funktionsTabelle .e1).length = 11 ∧ (funktionsTabelle .e2a).length = 7 ∧
    [0, 1, 2, 3].map (fun i => (funktionsTabelle .e1).foldl (fun s z => s + z.getD i 0) 0) = [765480, 984770, 1490400, 2476560] ∧
    [0, 1, 2, 3].map (fun i => (funktionsTabelle .e2a).foldl (fun s z => s + z.getD i 0) 0) = [177120, 228820, 335120, 474440] := by decide

/-- § 74 Abs 1: Der Tabellenbetrag; `none`: für Gruppe, Funktionsgruppe oder Stufe ist nichts angeführt. -/
def zulageTabelle (g : EGruppe) (fg stufe : Nat) : Option Nat :=
  if fg = 0 ∨ stufe = 0 then none else ((funktionsTabelle g)[fg - 1]?).bind (fun z => z[stufe - 1]?)

/-- § 74 Abs 2: Die Funktionsstufe nach dem Besoldungsdienstalter in Monaten: ab 39 Jahren Stufe 4, ab 29 Jahren Stufe 3, ab 17 Jahren Stufe 2, sonst Stufe 1.
    @key p74/abs2/satz1 @key p74/abs2/z1 @key p74/abs2/z2 @key p74/abs2/z3 @key p74/abs2/s1 -/
def stufeNachDienstalter (bdaMonate : Nat) : Nat :=
  if 468 ≤ bdaMonate then 4 else if 348 ≤ bdaMonate then 3 else if 204 ≤ bdaMonate then 2 else 1

example : stufeNachDienstalter 203 = 1 ∧ stufeNachDienstalter 204 = 2 ∧ stufeNachDienstalter 347 = 2 ∧ stufeNachDienstalter 348 = 3 ∧ stufeNachDienstalter 467 = 3 ∧
    stufeNachDienstalter 468 = 4 ∧ stufeNachDienstalter 0 = 1 := by decide

/-- § 74 Abs 3 Satz 1: Die Funktionsgruppen 8 bis 11 der Verwendungsgruppe E 1, in denen Stufe 4 eine vierjährige Dienstzeit braucht und die Mehrleistungen abgegolten sind. -/
def leitend (g : EGruppe) (fg : Nat) : Bool := g == .e1 && decide (8 ≤ fg) && decide (fg ≤ 11)

/-- § 74 Abs 2 und 3: Die gebührende Funktionsstufe. `monateImArbeitsplatz`: Monate auf Arbeitsplätzen der betreffenden Funktionsgruppe, samt Zeiten in höherer
    Funktionsgruppe oder gleichwertiger Funktion außerhalb des Exekutivdienstes bei einer Gebietskörperschaft (Abs 3 Satz 2).
    @key p74/abs3/satz1 @key p74/abs3/satz2 @key p74/abs3/z1 @key p74/abs3/z2 -/
def funktionsstufe (g : EGruppe) (fg bdaMonate monateImArbeitsplatz : Nat) : Nat :=
  let s := stufeNachDienstalter bdaMonate
  if s = 4 && leitend g fg && monateImArbeitsplatz < 48 then 3 else s

example : funktionsstufe .e1 9 468 47 = 3 ∧ funktionsstufe .e1 9 468 48 = 4 ∧ funktionsstufe .e1 7 468 0 = 4 ∧ funktionsstufe .e1 8 468 47 = 3 ∧
    funktionsstufe .e1 11 468 47 = 3 ∧ funktionsstufe .e2a 7 468 0 = 4 ∧ funktionsstufe .e1 9 348 0 = 3 := by decide

/-- § 74 Abs 3a: Die niedrigeren der in Abs 3 genannten Funktionsgruppen (8 bis 10), in denen alle zeitlichen Voraussetzungen der Stufe 4 erfüllt sind, von oben nach unten.
    `monateAbFg k`: Monate auf Arbeitsplätzen der Funktionsgruppe k oder höher (wie in Abs 3). -/
def niedrigereMitStufe4 (fg bdaMonate : Nat) (monateAbFg : Nat → Nat) : List Nat :=
  [10, 9, 8].filter (fun k => decide (k < fg) && decide (468 ≤ bdaMonate) && decide (48 ≤ monateAbFg k))

/-- § 74 Abs 1 bis 3a: Die Funktionszulage in Cent eines dauernd mit einem Arbeitsplatz nach § 143 BDG betrauten Beamten. `exekutivdienst`: Beamtin oder Beamter des
    Exekutivdienstes; `betraut`: dauernd betraut. Abs 3a: Wer in Funktionsgruppe 9 bis 11 die Stufe 3 hat und alle Zeitvoraussetzungen für die Stufe 4 einer niedrigeren
    Gruppe erfüllt, erhält die höhere dieser Zulagen (bei mehreren niedrigeren die der höchsten Gruppe). `none`: nicht betraut, anderer Dienst, oder kein Betrag angeführt.
    @key p74/abs1/satz1 @key p74/abs1/satz2 @key p74/abs3a/satz1 @key p74/abs3a/satz2 -/
def funktionszulage (exekutivdienst betraut : Bool) (g : EGruppe) (fg bdaMonate : Nat) (monateAbFg : Nat → Nat) : Option Nat :=
  if !exekutivdienst || !betraut then none
  else
    let s := funktionsstufe g fg bdaMonate (monateAbFg fg)
    match zulageTabelle g fg s with
    | none => none
    | some eigen =>
      if g == .e1 && s = 3 && decide (9 ≤ fg) && decide (fg ≤ 11) then
        match niedrigereMitStufe4 fg bdaMonate monateAbFg with
        | [] => some eigen
        | k :: _ => some (max eigen ((zulageTabelle .e1 k 4).getD 0))
      else some eigen

example : niedrigereMitStufe4 11 468 (fun k => if k ≤ 10 then 48 else 0) = [10, 9, 8] ∧ niedrigereMitStufe4 9 468 (fun _ => 48) = [8] ∧
    niedrigereMitStufe4 8 468 (fun _ => 48) = [] ∧ niedrigereMitStufe4 11 467 (fun _ => 48) = [] ∧ niedrigereMitStufe4 11 468 (fun _ => 47) = [] := by decide

example : funktionszulage true true .e1 9 468 (fun k => if k ≤ 8 then 48 else 47) = some 309010 ∧
    funktionszulage true true .e1 11 468 (fun k => if k ≤ 10 then 48 else 0) = some 456080 ∧
    funktionszulage true true .e1 11 468 (fun k => if k ≤ 8 then 48 else 0) = some 309010 ∧
    funktionszulage true true .e1 10 468 (fun k => if k ≤ 9 then 48 else 0) = some 367810 ∧
    funktionszulage true true .e1 9 468 (fun k => if k ≤ 8 then 48 else 0) = some 309010 ∧
    funktionszulage true true .e1 9 468 (fun _ => 48) = some 367810 ∧ funktionszulage true true .e1 9 468 (fun _ => 47) = some 242840 ∧
    funktionszulage true true .e1 9 348 (fun _ => 48) = some 242840 ∧ funktionszulage true true .e2a 1 0 (fun _ => 0) = some 9400 ∧
    funktionszulage true true .e2a 7 468 (fun _ => 0) = some 125240 ∧ funktionszulage true true .e2a 8 0 (fun _ => 0) = none ∧
    funktionszulage true true .e2b 1 0 (fun _ => 0) = none ∧ funktionszulage false true .e1 1 0 (fun _ => 0) = none ∧
    funktionszulage true false .e1 1 0 (fun _ => 0) = none := by decide

/-- § 74 Abs 4 und 4a: 30,89 % der Funktionszulage der Gruppen 8 bis 11 als Abgeltung zeitlicher Mehrleistungen. `none`: die Gruppe gilt nicht alle Mehrleistungen ab.
    @key p74/abs4/satz1 @key p74/abs4/satz2 -/
def zeitanteil (g : EGruppe) (fg zulage : Nat) : Option Nat := if leitend g fg then some (GehG.Funktionszulage.zeitlicheAbgeltung zulage) else none

example : zeitanteil .e1 8 100000 = some 30890 ∧ zeitanteil .e1 7 100000 = none ∧ zeitanteil .e1 12 100000 = none ∧ zeitanteil .e2a 8 100000 = none := by decide

/-- § 74 Abs 4a: Die Erklärung, die die Abgeltung nach Abs 4 für zwölf Monate ausschließt. Nur Funktionsgruppen 8 bis 11 der Verwendungsgruppe E 1, schriftlich und ohne
    Bedingung. Zeiträume wie bei § 30 Abs 4a GehG. Ergebnis: (Beginn, letzter Tag); `none`: unwirksam.
    @key p74/abs4a/satz1 @key p74/abs4a/satz2 @key p74/abs4a/satz3 @key p74/abs4a/satz4 -/
def ausschlussZeitraum (g : EGruppe) (fg : Nat) (schriftlich bedingt : Bool) (abgabe : Datum) (spaeterer : Option Datum) : Option (Datum × Datum) :=
  if !leitend g fg then none
  else GehG.Funktionszulage.ausschlussZeitraum .a1 5 schriftlich bedingt abgabe spaeterer

example : ausschlussZeitraum .e1 8 true false ⟨2027, 3, 20⟩ none = some (⟨2027, 3, 1⟩, ⟨2028, 2, 29⟩) ∧ ausschlussZeitraum .e1 7 true false ⟨2027, 3, 20⟩ none = none ∧
    ausschlussZeitraum .e1 8 false false ⟨2027, 3, 20⟩ none = none ∧ ausschlussZeitraum .e1 8 true true ⟨2027, 3, 20⟩ none = none := by decide +kernel

/-- § 74 Abs 4a Satz 5: Der Ausschluss endet jedenfalls mit Ablauf des Kalendermonats der Abberufung oder Beendigung der Betrauung.
    @key p74/abs4a/satz5 -/
def ausschlussEnde (ende : Datum) (abberufung : Option Datum) : Datum := GehG.Funktionszulage.ausschlussEnde ende abberufung

/-- § 74 Abs 4b Satz 1: Nach der Erklärung reduziert sich die Funktionszulage um 30,89 %.
    @key p74/abs4b/satz1 -/
def zulageNachErklaerung (zulage : Nat) : Nat := GehG.Funktionszulage.reduzierteZulage zulage

/-- § 74 Abs 4b Satz 2 und 3: Während des Ausschlusses dürfen bis 40 Überstunden im Monat angeordnet und pauschaliert werden; darüber hinaus 1:1 Freizeit.
    Ergebnis: (Überstunden, Freizeitausgleich). @key p74/abs4b/satz2 @key p74/abs4b/satz3 -/
def mehrdienstAufteilung (stunden : Nat) : Nat × Nat := GehG.Funktionszulage.mehrdienstAufteilung stunden

example : zulageNachErklaerung 100000 = 69110 ∧ mehrdienstAufteilung 45 = (40, 5) ∧ ausschlussEnde ⟨2028, 2, 29⟩ (some ⟨2027, 6, 10⟩) = ⟨2027, 6, 30⟩ := by decide +kernel

/-- § 74 Abs 5: Wer als Beamter einer niedrigeren Verwendungsgruppe eine Funktion einer höheren ausübt, erhält die Zulage der höheren, außer die eigene ist höher; die
    Funktionsstufe bemisst sich stets nach der eigenen Verwendungsgruppe (beide Beträge sind entsprechend gerechnet einzugeben, `none`: dort keine).
    @key p74/abs5/satz1 @key p74/abs5/satz2 @key p74/abs5/satz3 -/
def funktionszulageHoeher (eigene hoehere : Option Nat) : Option Nat := GehG.Funktionszulage.zulageBeiHoehererFunktion eigene hoehere

example : funktionszulageHoeher (some 9400) (some 14150) = some 14150 ∧ funktionszulageHoeher (some 20000) (some 9400) = some 20000 ∧
    funktionszulageHoeher none (some 9400) = some 9400 := by decide

/-! ## Fixgehalt (§ 74a) -/

/-- § 74a Abs 1: Das Fixgehalt in Cent der Funktionsgruppe 12 der Verwendungsgruppe E 1 anstelle von Gehalt, Dienstalterszulage und Funktionszulage; die ersten fünf Jahre
    (unter 60 anrechenbaren Monaten) der niedrigere Betrag. `none`: nicht diese Gruppe.
    @key p74a/abs1/satz1 @key p74a/abs1/satz2 -/
def fixgehalt (g : EGruppe) (fg monate : Nat) : Option Nat :=
  if g == .e1 && fg = 12 then some (if monate < 60 then 1206250 else 1277920) else none

example : fixgehalt .e1 12 0 = some 1206250 ∧ fixgehalt .e1 12 59 = some 1206250 ∧ fixgehalt .e1 12 60 = some 1277920 ∧ fixgehalt .e1 11 60 = none ∧
    fixgehalt .e2a 12 60 = none := by decide

/-- § 74a Abs 2: Sind die §§ 81 bis 83 (Wachdienstzulage und Vergütungen) ausgeschlossen? Ja für die Funktionsgruppe 12 der Verwendungsgruppe E 1.
    @key p74a/abs2 -/
def zulagen81bis83Ausgeschlossen (g : EGruppe) (fg : Nat) : Bool := g == .e1 && fg = 12

/-- § 74a Abs 3: Zählt eine Zeit für die Vorrückung in das höhere Fixgehalt? Zeiten in einer Verwendung derselben Funktionsgruppe, oder im Bundesdienst außerhalb der
    Besoldungsgruppe in einer Verwendung, die der Funktionsgruppe oder einer höheren zuzuordnen wäre.
    @key p74a/abs3/satz1 @key p74a/abs3/z1 @key p74a/abs3/z2/satz1 @key p74a/abs3/z2/lita @key p74a/abs3/z2/litb -/
def zeitZaehlt74a (selbeFunktionsgruppe bundesdienstEntsprechendZuzuordnen : Bool) : Bool := selbeFunktionsgruppe || bundesdienstEntsprechendZuzuordnen

/-- § 74a Abs 4: 13,65 % des Fixgehalts gelten als Abgeltung zeitlicher Mehrleistungen. @key p74a/abs4/satz1 @key p74a/abs4/satz2 -/
def zeitanteilFix (fix : Nat) : Nat := GehG.Funktionszulage.zeitlicheAbgeltungFix fix

/-- § 74a Abs 5: Bei Ernennung oder Überleitung aus der Funktionsgruppe 12 gibt es keine Ergänzungszulage nach § 12b.
    @key p74a/abs5 -/
def ergaenzungszulage12bAusgeschlossen (bisherFunktionsgruppe12 : Bool) : Wertung := if bisherFunktionsgruppe12 then .ja else .offen

example : zulagen81bis83Ausgeschlossen .e1 12 = true ∧ zulagen81bis83Ausgeschlossen .e1 11 = false ∧ zulagen81bis83Ausgeschlossen .e2a 12 = false ∧
    zeitZaehlt74a true false = true ∧ zeitZaehlt74a false true = true ∧ zeitZaehlt74a false false = false ∧ zeitanteilFix 1277920 = 174436 ∧
    ergaenzungszulage12bAusgeschlossen true = .ja ∧ ergaenzungszulage12bAusgeschlossen false = .offen := by decide

/-- Befund: Wer in der Funktionsgruppe 12 ein Fixgehalt bekommt, erhält weder Wachdienstzulage noch die Vergütungen der §§ 82 bis 83, und sein Fixgehalt steigt
    nach fünf Jahren einmal. -/
theorem gehg_exek_fixbezug_ohne_zulagen :
    zulagen81bis83Ausgeschlossen .e1 12 = true ∧ fixgehalt .e1 12 59 = some 1206250 ∧ fixgehalt .e1 12 60 = some 1277920 := by decide

/-- Befund: In den Funktionsgruppen 8 bis 11 reicht das Besoldungsdienstalter von 39 Jahren allein nicht für die Funktionsstufe 4: es braucht auch vier Jahre auf dem Arbeitsplatz. -/
theorem gehg_exek_funktion_stufe4_braucht_vier_jahre :
    funktionsstufe .e1 8 468 47 = 3 ∧ funktionsstufe .e1 8 468 48 = 4 ∧ funktionsstufe .e1 7 468 47 = 4 := by decide

/-! ## Verwendungszulage (§ 75) -/

/-- § 75 Abs 1: Die Beträge je Verwendungsgruppe, in die ernannt ist (E 2a, E 2b, E 2c), nach Gehaltsstufe 1 bis 19; Cent. -/
def verwendungsTabelle : EGruppe → List Nat
  | .e2a => [14910, 14440, 15460, 18780, 19920, 21070, 24700, 28180, 35250, 45930, 53020, 54750, 57040, 60100, 61530, 62690, 63860, 70800, 76980]
  | .e2b => [5770, 7510, 8950, 8240, 10980, 13550, 13740, 14030, 14150, 12430, 9400, 9960, 13420, 14320, 13420, 12860, 12280, 12130, 12130]
  | .e2c => [7240, 7810, 9820, 11860, 12430, 12860, 13420, 13420]
  | .e1 => []

/-- § 75 Abs 1a: Die Tabelle für nach § 169c Abs 1 übergeleitete Beamte bis zum Erreichen der Zielstufe. -/
def verwendungsTabelleUebergeleitet : EGruppe → List Nat
  | .e2a => [14910, 13860, 17180, 20520, 19350, 22830, 26410, 29900, 40590, 51290, 54610, 54750, 59360, 60980, 62130, 63280, 64440, 76980, 76980]
  | .e2b => [5080, 9960, 7930, 8530, 13420, 13740, 13860, 14030, 14320, 10700, 7930, 11990, 14710, 13740, 13160, 12550, 12130, 12130, 12130]
  | .e2c => [7240, 8240, 11420, 12130, 12730, 13160, 13550, 13550]
  | .e1 => []

/-- Spaltensummen als Abschriftkontrolle. -/
example : [EGruppe.e2a, .e2b, .e2c].map (fun g => (verwendungsTabelle g).foldl (· + ·) 0) = [799410, 219270, 88860] ∧
    [EGruppe.e2a, .e2b, .e2c].map (fun g => (verwendungsTabelleUebergeleitet g).foldl (· + ·) 0) = [830350, 222040, 92020] ∧
    [EGruppe.e2a, .e2b, .e2c].map (fun g => ((verwendungsTabelle g).length, (verwendungsTabelleUebergeleitet g).length)) = [(19, 19), (19, 19), (8, 8)] := by decide

/-- Rang der Verwendungsgruppe (E 2c = 1 bis E 1 = 4). -/
def rang : EGruppe → Nat
  | .e2c => 1 | .e2b => 2 | .e2a => 3 | .e1 => 4

/-- § 75 Abs 1a und 3: Der Tabellenbetrag für die Gruppe `g` in der Gehaltsstufe. -/
def tabellenBetrag (uebergeleitetVorZielstufe : Bool) (g : EGruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none
  else (if uebergeleitetVorZielstufe then verwendungsTabelleUebergeleitet g else verwendungsTabelle g)[stufe - 1]?

/-- § 75 Abs 3: Für einen noch höheren Arbeitsplatz kommen zum Betrag der eigenen Gruppe die in derselben Gehaltsstufe angeführten Beträge der Zwischengruppen.
    `none`: für eine Zwischengruppe steht in der Gehaltsstufe kein Betrag. -/
def stufenbetraege (u : Bool) (ernannt arbeitsplatz : EGruppe) (stufe : Nat) : Option Nat :=
  [EGruppe.e2c, .e2b, .e2a].foldl (fun s g =>
    if rang ernannt ≤ rang g ∧ rang g < rang arbeitsplatz then s.bind (fun a => (tabellenBetrag u g stufe).map (a + ·)) else s) (some 0)

example : stufenbetraege false .e2c .e1 1 = some 27920 ∧ stufenbetraege false .e2b .e2a 1 = some 5770 ∧ stufenbetraege false .e2b .e1 1 = some 20680 ∧
    stufenbetraege true .e2a .e1 2 = some 13860 ∧ stufenbetraege false .e2c .e2b 9 = none ∧ stufenbetraege false .e2a .e1 20 = none ∧
    stufenbetraege false .e2a .e2a 1 = some 0 := by decide

/-- Der Sachverhalt zur Verwendungszulage. -/
structure Verwendung where
  exekutivdienst : Bool
  ernannt : EGruppe
  arbeitsplatz : EGruppe
  /-- Dauernd verwendet. -/
  dauernd : Bool
  /-- Fall des Abs 4: befristete Verwendung nach § 77a von mehr als sechs Monaten oder Kabinett/Büro eines obersten Organs. -/
  abs4 : Bool
  /-- Nach § 169c Abs 1 übergeleitet und Zielstufe noch nicht erreicht (Abs 1a). -/
  uebergeleitetVorZielstufe : Bool
  stufe : Nat
  /-- Funktionszulage der Person und die, die bei Ernennung in die Gruppe des Arbeitsplatzes bei gleicher Funktionsstufe gebührte (Abs 2). -/
  funktionszulage : Nat
  funktionszulageHoeher : Nat
  /-- Arbeitsplatz der Funktionsgruppe 12 der Verwendungsgruppe E 1 (Abs 5). -/
  arbeitsplatzFg12 : Bool
  /-- Gehalt samt Funktionszulage und Zulagen nach § 12b Abs 3 (Abs 5). -/
  bisherigeBezuege : Nat
  fixgehaltArbeitsplatz : Nat
  deriving DecidableEq, Repr

def musterVerwendung : Verwendung := ⟨true, .e2a, .e1, true, false, false, 1, 0, 0, false, 0, 0⟩

/-- § 75 Abs 1 bis 5: Die Verwendungszulage in Cent je Monat. `some 0`: kein Anspruch; `none`: anderer Dienst, kein Betrag angeführt oder
    offen. Offen ist ein Arbeitsplatz der Funktionsgruppe 12, der nicht „gemäß Abs. 1“ (dauernd, nächsthöhere Verwendungsgruppe) ausgeübt wird: Abs 5 nennt diesen Fall nicht.
    @key p75/abs1/satz1 @key p75/abs1/satz2 @key p75/abs1a @key p75/abs2/satz1 @key p75/abs2/satz2 @key p75/abs3 @key p75/abs4/satz1 @key p75/abs4/z1/satz1
    @key p75/abs4/z1/lita @key p75/abs4/z1/litb @key p75/abs4/z2 @key p75/abs5 -/
def verwendungszulage (v : Verwendung) : Option Nat :=
  if !v.exekutivdienst then none
  else if !(v.dauernd || GehG.Funktionszulage.nachAbs7 v.abs4 false (decide (rang v.ernannt < rang v.arbeitsplatz))) || rang v.arbeitsplatz ≤ rang v.ernannt then some 0
  else if v.arbeitsplatzFg12 && v.arbeitsplatz == .e1 then
    if v.ernannt == .e2a && v.dauernd then some (rundeKaufm (v.fixgehaltArbeitsplatz - v.bisherigeBezuege) 2) else none
  else (stufenbetraege v.uebergeleitetVorZielstufe v.ernannt v.arbeitsplatz v.stufe).map
    (fun b => b - rundeKaufm (v.funktionszulage - v.funktionszulageHoeher) 2)

example : verwendungszulage musterVerwendung = some 14910 ∧ verwendungszulage { musterVerwendung with uebergeleitetVorZielstufe := true, stufe := 2 } = some 13860 ∧
    verwendungszulage { musterVerwendung with ernannt := .e2c, stufe := 1 } = some 27920 ∧
    verwendungszulage { musterVerwendung with funktionszulage := 30000, funktionszulageHoeher := 10000 } = some 4910 ∧
    verwendungszulage { musterVerwendung with funktionszulage := 10000, funktionszulageHoeher := 30000 } = some 14910 ∧
    verwendungszulage { musterVerwendung with dauernd := false } = some 0 ∧ verwendungszulage { musterVerwendung with dauernd := false, abs4 := true } = some 14910 ∧
    verwendungszulage { musterVerwendung with arbeitsplatz := .e2a } = some 0 ∧ verwendungszulage { musterVerwendung with ernannt := .e1 } = some 0 ∧
    verwendungszulage { musterVerwendung with arbeitsplatzFg12 := true, bisherigeBezuege := 500000, fixgehaltArbeitsplatz := 1206250 } = some 353125 ∧
    verwendungszulage { musterVerwendung with ernannt := .e2b, arbeitsplatzFg12 := true, bisherigeBezuege := 500000, fixgehaltArbeitsplatz := 1206250 } = none ∧
    verwendungszulage { musterVerwendung with dauernd := false, abs4 := true, arbeitsplatzFg12 := true, bisherigeBezuege := 500000, fixgehaltArbeitsplatz := 1206250 } = none ∧
    verwendungszulage { musterVerwendung with ernannt := .e2b } = some 20680 ∧
    verwendungszulage { musterVerwendung with exekutivdienst := false } = none ∧ verwendungszulage { musterVerwendung with stufe := 20 } = none := by decide +kernel

/-- § 75 Abs 6: Eine Verwendungszulage nach Abs 5 gilt alle Mehrleistungen ab; 30,89 % als Abgeltung zeitlicher Mehrleistungen.
    @key p75/abs6/satz1 @key p75/abs6/satz2 -/
def zeitanteilAbs5 (zulage : Nat) : Nat := GehG.Funktionszulage.zeitlicheAbgeltung zulage

end AustrianLawLean.GehG.ExekutivGehalt
