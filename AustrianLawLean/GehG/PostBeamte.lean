import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte, Post- und Fernmeldewesen: Gehalt, Vorrückungen, Dienst- und Verwendungszulagen (§§ 103 bis 106 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 103 (`NOR40185686`), § 104 (`NOR40172421`), § 105 (`NOR40172443`), § 105a (`NOR40047611`), § 106 (`NOR40185687`).

Personenkreis: Beamtinnen und Beamte des Bundes des Post- und Fernmeldewesens, die nach § 17 Abs. 1a Poststrukturgesetz der Österreichischen Post AG, der Österreichischen Postbus AG
oder der Telekom Austria AG zugewiesen sind; nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Die Gehalts- und Zulagenansätze der §§ 103 Abs 2 und 5, 105 Abs 1 und 4 und 106 Abs 1 und 1a werden nach § 17a Abs 3 Z 2 Poststrukturgesetz durch Verordnung der Vorstandsvorsitzenden
angepasst (für die Post: Post-Bezügeverordnung 2026, BGBl. II Nr. 174/2026, ab 15. September 2026). Die Beträge sind hier Eingaben; die Beträge des § 104 stehen im Gesetz.

Zitate:
* **§ 103 Abs 6 Satz 2 GehG:** „Für diese Beamten gelten 20% des Gehaltes als Abgeltung für zeitliche Mehrleistungen.“
* **§ 104 Abs 1 Satz 5 GehG:** „Die Dienstalterszulage gebührt jedenfalls ab dem neunten Jahr nach Erreichen der letzten Gehaltsstufe.“
* **§ 106 Abs 3 Satz 2 GehG:** „Die Verwendungsabgeltung vermindert sich um die Hälfte der Dienstzulage und einer allfällig gebührenden Verwendungszulage, die der Beamtin oder dem Beamten gebührt.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze „GehG 1956 §105“: 34 Treffer, „§106“: 31 Treffer). Nur der Rechtssatz zu 2011/12/0009 ist gelesen (Dienstzulage nach § 105 Abs 1 ungeachtet von
Zusagen); die übrigen Treffer sind nicht gelesen.

## Spannungen

### § 106 Abs 1b: „bei einer dauernden Verwendung in der Verwendungsgruppe PT 2“
**Art:** Wortlaut.
**Wortlaut:** Nach dem Wortsinn geht es um einen Arbeitsplatz in PT 2 (also Beamte aus PT 3 oder darunter). Man kann den Satz auch auf Beamte
beziehen, die in PT 2 ernannt sind und in PT 1 verwendet werden.
**Rechtsprechung:** nicht gesehen.
**Modell:** Bei einem Arbeitsplatz in PT 2 zieht `verwendungszulage` die halbe Differenz ab; bei Ernennung in PT 2 und einer Differenz ist das Ergebnis offen (`none`).

**Bloße Wortlautfragen:**
* § 104 Abs 2 Z 2 (Postbus): Die große Dienstalterszulage ist in PT 1 (251,5 Euro) kleiner als in PT 2 (282 Euro). Das ist kein Versehen: BGBl. I Nr. 65/2015
  senkte sie von 290 um 38,5 Euro; um denselben Betrag erhöht § 105 Abs 1 Z 2 die Dienstzulage in PT 1 nach acht Jahren in der höchsten Gehaltsstufe.
* § 105 Abs 2 nennt im Schlussteil „Funktionsstufe“, obwohl es um die Zulagenstufe geht.
* § 105 Abs 2 nennt keine Schwellen für PT 6 bis PT 9; gerechnet ist Stufe 1.

## Annahmen

* Besoldungsdienstalter und Zeiten in der höchsten Gehaltsstufe in vollendeten Monaten, Beträge in Cent.
* Vorrückung und Dienstalterszulage werden nebeneinander ausgegeben, nicht zusammengezählt.

## Nicht modelliert

@nicht-modelliert p103/abs2: die Gehaltstabellen sind durch Verordnung nach § 17a Abs 3 Z 2 Poststrukturgesetz ersetzt (für die Post BGBl. II Nr. 174/2026); der Betrag ist Eingabe
@nicht-modelliert p103/abs5/satz1: Ansatz durch Verordnung ersetzt; der Betrag ist Eingabe
@nicht-modelliert p103/abs5/z1: Ansatz durch Verordnung ersetzt; der Betrag ist Eingabe
@nicht-modelliert p103/abs5/z2: Ansatz durch Verordnung ersetzt; der Betrag ist Eingabe
@nicht-modelliert p103/abs3/satz3: bloße Anmerkung über den aufgehobenen Abs 4
@nicht-modelliert p104/abs3: Verweis auf die Vorrückungsregeln (§§ 8 und 10); die Zeit in der Gehaltsstufe ist Eingabe
@nicht-modelliert p105/abs1/satz2: die Dienstzulagentabellen sind durch Verordnung ersetzt; der Betrag ist Eingabe
@nicht-modelliert p105/abs1/z1: Tabelle durch Verordnung ersetzt
@nicht-modelliert p105/abs1/z2: Tabelle durch Verordnung ersetzt
@nicht-modelliert p105/abs1/z3: Tabelle durch Verordnung ersetzt
@nicht-modelliert p105/abs4/satz2: Beträge je Verwendung durch Verordnung ersetzt; nur die Regel zum Omnibuslenkerdienst ist gerechnet
@nicht-modelliert p106/abs1/z1: Tabelle durch Verordnung ersetzt
@nicht-modelliert p106/abs1/z2: Tabelle durch Verordnung ersetzt
@nicht-modelliert p106/abs1/z3: Tabelle durch Verordnung ersetzt
@nicht-modelliert p106/abs1a: die Übergangstabellen sind durch Verordnung ersetzt; der Betrag ist Eingabe

## Mutationsprüfung

`tools/mutiere.py`, 2. Jänner 2027: 429 gültige Mutanten, 426 getötet, 3 überlebt: zwei gleichwertig, für `zeitanteilDienstabgeltung` ist danach ein Beispiel ergänzt (nicht neu mutiert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 103 bis 106 GehG (Post- und Fernmeldewesen) | `gehg_post_tabelle104_monoton`, `gehg_post_zulagenstufe_monoton`

namespace AustrianLawLean.GehG.PostBeamte

open Grundlagen Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open GehG.Abgeltungen (anteilFuerTage durchgehendeMindestdauer)

inductive Unternehmen | post | postbus | telekom
  deriving DecidableEq, Repr

/-! ## Gehalt (§ 103) -/

/-- § 103 Abs 1: Ist der Abschnitt anzuwenden? Zuweisung nach § 17 Abs. 1a PTSG an eines der drei Unternehmen oder Weitergeltung für die zum Amt für Bundespensionen
    Zugewiesenen, solange sie überwiegend Pensionen bemessen, berechnen und zahlbar stellen.
    @key p103/abs1/satz1 @key p103/abs1/satz2 -/
def anwendbar (zugewiesenAnUnternehmen zum2017AmtZugewiesen ueberwiegendPensionsaufgaben : Bool) : Bool :=
  zugewiesenAnUnternehmen || (zum2017AmtZugewiesen && ueberwiegendPensionsaufgaben)

example : anwendbar true false false = true ∧ anwendbar false true true = true ∧ anwendbar false true false = false ∧ anwendbar false false true = false := by decide

/-- § 103 Abs 3: Ruhegenussfähige Ergänzungszulage während der innerbetrieblichen Ausbildung (Beamte des § 229 Abs. 4 BDG): 216,6 Euro, nach zweijähriger Verwendung 236,1 Euro.
    @key p103/abs3/satz1 @key p103/abs3/satz2 -/
def ausbildungsErgaenzung (nach229Abs4 inAusbildung : Bool) (monateVerwendung : Nat) : Nat :=
  if !nach229Abs4 || !inAusbildung then 0 else if 24 ≤ monateVerwendung then 23610 else 21660

example : ausbildungsErgaenzung true true 23 = 21660 ∧ ausbildungsErgaenzung true true 24 = 23610 ∧ ausbildungsErgaenzung false true 24 = 0 ∧ ausbildungsErgaenzung true false 24 = 0 := by decide

/-- § 103 Abs 5 und 6: Leiter: Gehalt aus der Verordnung (`verordnungsbetrag`) statt PT 1; alle Mehrleistungen abgegolten, 20 % davon für zeitliche. `none`: kein Leiter.
    @key p103/abs6/satz1 @key p103/abs6/satz2 -/
def zeitanteilLeiter (leiterNachAbs5 : Bool) (gehalt : Nat) : Option Nat := if leiterNachAbs5 then some (rundeKaufm (gehalt * 20) 100) else none

/-- § 103 Abs 6 Satz 3: Für Leiter gelten die §§ 104 bis 106 nicht.
    @key p103/abs6/satz3 -/
def zulagenAnwendbar (leiterNachAbs5 : Bool) : Bool := !leiterNachAbs5

/-- § 103 Abs 7: Wird ein Leiter auf eine andere Planstelle ernannt, kommt keine Ergänzungszulage nach § 12b in Betracht.
    @key p103/abs7 -/
def ergaenzungszulage12bMoeglich (leiterNachAbs5 : Bool) : Wertung := if leiterNachAbs5 then .nein else .offen

example : zeitanteilLeiter true 719400 = some 143880 ∧ zeitanteilLeiter false 719400 = none ∧ zulagenAnwendbar true = false ∧ zulagenAnwendbar false = true ∧
    ergaenzungszulage12bMoeglich true = .nein ∧ ergaenzungszulage12bMoeglich false = .offen := by decide

/-! ## Außerordentliche Vorrückung und Dienstalterszulage (§ 104) -/

/-- Die vier Zeilen der Tabellen des § 104 Abs 2, Spalten PT 9 bis PT 1, in Cent. Zeilen: kleine AVO, große AVO, kleine Daz, große Daz.
    @key p104/abs2/satz1 @key p104/abs2/z1 @key p104/abs2/z2 @key p104/abs2/z3 -/
def tabelle104 : Unternehmen → List (List Nat)
  | .post => [[1100, 2700, 2900, 5400, 7300, 10800, 12700, 14900, 5000], [2100, 5500, 5900, 10800, 14700, 14400, 16900, 19800, 20200],
      [1600, 4100, 4400, 8100, 11100, 16100, 19100, 22200, 7600], [3200, 8200, 8800, 16100, 22200, 21400, 25500, 29600, 30400]]
  | .postbus => [[1100, 2700, 2800, 5100, 7000, 10300, 12100, 14200, 4800], [2200, 5300, 5600, 10300, 14100, 13700, 16200, 18900, 19300],
      [1600, 4000, 4300, 7700, 10500, 15400, 18200, 21200, 7200], [3200, 8000, 8600, 15400, 21100, 20500, 24200, 28200, 25150]]
  | .telekom => [[1200, 2800, 3000, 5200, 7000, 10400, 12600, 14800, 5100], [2300, 5500, 6000, 10300, 14100, 13900, 16900, 19800, 20300],
      [1700, 4200, 4500, 7800, 10600, 15800, 18900, 22200, 7500], [3300, 8400, 9000, 15500, 21200, 21000, 25200, 29600, 30300]]

/-- Prüfsummen je Zeile der drei Tabellen. -/
example : (tabelle104 .post).map (·.sum) = [62800, 110300, 94300, 165400] ∧ (tabelle104 .postbus).map (·.sum) = [60100, 105600, 90100, 154350] ∧
    (tabelle104 .telekom).map (·.sum) = [62100, 109100, 93200, 163500] := by decide

/-- Der Betrag einer Zeile für die Verwendungsgruppe PT `pt` (1 bis 9). -/
def betrag104 (u : Unternehmen) (zeile pt : Nat) : Option Nat :=
  if 1 ≤ pt ∧ pt ≤ 9 then ((tabelle104 u).getD zeile [])[9 - pt]? else none

/-- § 104 Abs 1 Satz 1, 2: Die außerordentliche Vorrückung nach Monaten in der höchsten Gehaltsstufe: kleine ab zwei, große ab vier Jahren; `some 0`: noch keine oder Leiter.
    @key p104/abs1/satz1 @key p104/abs1/satz2 -/
def avo (u : Unternehmen) (pt monateHoechsteStufe : Nat) (leiterNachAbs5 : Bool) : Option Nat :=
  if !zulagenAnwendbar leiterNachAbs5 || monateHoechsteStufe < 24 then some 0 else betrag104 u (if 48 ≤ monateHoechsteStufe then 1 else 0) pt

/-- § 104 Abs 1 Satz 3 bis 5: Die Dienstalterszulage: kleine nach vier Jahren Anspruch auf die Vorrückung (72 Monate in der höchsten Stufe), große nach weiteren zwei Jahren (96 Monate),
    jedenfalls ab dem neunten Jahr.
    @key p104/abs1/satz3 @key p104/abs1/satz4 @key p104/abs1/satz5 -/
def daz (u : Unternehmen) (pt monateHoechsteStufe : Nat) (leiterNachAbs5 : Bool) : Option Nat :=
  if !zulagenAnwendbar leiterNachAbs5 || monateHoechsteStufe < 72 then some 0 else betrag104 u (if 96 ≤ monateHoechsteStufe then 3 else 2) pt

example : avo .post 9 23 false = some 0 ∧ avo .post 9 24 false = some 1100 ∧ avo .post 9 47 false = some 1100 ∧ avo .post 9 48 false = some 2100 ∧
    avo .postbus 1 48 false = some 19300 ∧ avo .telekom 5 48 false = some 14100 ∧ avo .post 9 48 true = some 0 ∧ avo .post 10 48 false = none ∧
    daz .post 5 71 false = some 0 ∧ daz .post 5 72 false = some 11100 ∧ daz .post 5 95 false = some 11100 ∧ daz .post 5 96 false = some 22200 ∧
    daz .postbus 1 96 false = some 25150 ∧ daz .postbus 2 96 false = some 28200 ∧ daz .telekom 4 72 false = some 15800 ∧ daz .post 5 96 true = some 0 := by decide

/-- Befund: Die Beträge steigen je Verwendungsgruppe von der kleinen zur großen Vorrückung und Zulage. -/
theorem gehg_post_tabelle104_monoton :
    (∀ u ∈ [Unternehmen.post, .postbus, .telekom], ∀ i ∈ List.range 9,
      ((tabelle104 u).getD 0 []).getD i 0 ≤ ((tabelle104 u).getD 1 []).getD i 0 ∧ ((tabelle104 u).getD 2 []).getD i 0 ≤ ((tabelle104 u).getD 3 []).getD i 0) := by
  decide

/-! ## Dienstzulage (§ 105) -/

/-- § 105 Abs 2 Z 1 und 2: Die Schwellen (Monate) für die Stufen 2 und 3.
    @key p105/abs2/z1/lita @key p105/abs2/z1/litb @key p105/abs2/z1/litc @key p105/abs2/z2/lita @key p105/abs2/z2/litb @key p105/abs2/z2/litc -/
def zulagenSchwellen : Nat → Option (Nat × Nat)
  | 1 => some (162, 258)
  | 2 | 3 | 4 => some (222, 318)
  | 5 => some (228, 324)
  | _ => none

/-- § 105 Abs 2: Die Zulagenstufe nach dem Besoldungsdienstalter in Monaten; PT 6 bis PT 9 sind nicht genannt (Stufe 1).
    @key p105/abs2/satz1 @key p105/abs2/z1/satz1 @key p105/abs2/z2/satz1 @key p105/abs2/s1 -/
def zulagenstufe (pt besoldungsdienstalterMonate : Nat) : Nat :=
  match zulagenSchwellen pt with
  | some (zwei, drei) => if drei ≤ besoldungsdienstalterMonate then 3 else if zwei ≤ besoldungsdienstalterMonate then 2 else 1
  | none => 1

example : zulagenstufe 1 161 = 1 ∧ zulagenstufe 1 162 = 2 ∧ zulagenstufe 1 257 = 2 ∧ zulagenstufe 1 258 = 3 ∧ zulagenstufe 2 221 = 1 ∧ zulagenstufe 2 222 = 2 ∧
    zulagenstufe 3 318 = 3 ∧ zulagenstufe 4 317 = 2 ∧ zulagenstufe 5 227 = 1 ∧ zulagenstufe 5 228 = 2 ∧ zulagenstufe 5 323 = 2 ∧ zulagenstufe 5 324 = 3 ∧ zulagenstufe 6 999 = 1 := by decide

/-- Befund: Die Zulagenstufe fällt nie mit dem Besoldungsdienstalter. -/
theorem gehg_post_zulagenstufe_monoton (pt m : Nat) : zulagenstufe pt m ≤ zulagenstufe pt (m + 1) := by
  unfold zulagenstufe
  cases zulagenSchwellen pt with
  | none => exact Nat.le_refl 1
  | some s =>
    obtain ⟨zwei, drei⟩ := s
    show (if drei ≤ m then 3 else if zwei ≤ m then 2 else 1) ≤ (if drei ≤ m + 1 then 3 else if zwei ≤ m + 1 then 2 else 1)
    repeat' split
    all_goals omega

/-- § 105 Abs 1 und 5: Die Dienstzulage bei dauernder Betrauung mit einer zugeordneten Verwendung; `verordnungsbetrag`: der Betrag der Verordnung für Unternehmen, Gruppe und Stufe.
    `some 0`: keine; `none`: Betrag nicht bekannt.
    @key p105/abs1/satz1 @key p105/abs5 -/
def dienstzulage (dauerndBetraut zugeordnet niedrigereVerwendungsgruppe leiterNachAbs5 : Bool) (verordnungsbetrag : Option Nat) : Option Nat :=
  if !dauerndBetraut || !zugeordnet || niedrigereVerwendungsgruppe || !zulagenAnwendbar leiterNachAbs5 then some 0 else verordnungsbetrag

example : dienstzulage true true false false (some 500) = some 500 ∧ dienstzulage false true false false (some 500) = some 0 ∧ dienstzulage true false false false (some 500) = some 0 ∧
    dienstzulage true true true false (some 500) = some 0 ∧ dienstzulage true true false true (some 500) = some 0 ∧ dienstzulage true true false false none = none := by decide

/-- § 105 Abs 3: In PT 1 und der Dienstzulagengruppe S von PT 2 sind alle Mehrleistungen abgegolten; 35 % der Zulage gelten für zeitliche.
    @key p105/abs3/satz1 @key p105/abs3/satz2 -/
def zeitanteilDienstzulage (pt : Nat) (gruppeS : Bool) (dienstzulage : Nat) : Option Nat :=
  if pt == 1 || (pt == 2 && gruppeS) then some (rundeKaufm (dienstzulage * 35) 100) else none

example : zeitanteilDienstzulage 1 false 100000 = some 35000 ∧ zeitanteilDienstzulage 2 true 100000 = some 35000 ∧ zeitanteilDienstzulage 2 false 100000 = none ∧
    zeitanteilDienstzulage 3 true 100000 = none := by decide

/-- § 105 Abs 4: Dienstzulage für bestimmte Verwendungen bei dauernder Betrauung; die Omnibuslenkerzulage bleibt nach einem dort erlittenen Dienstunfall.
    @key p105/abs4/satz1 -/
def dienstzulageVerwendung (dauerndBetraut omnibusDienstunfall niedrigereVerwendungsgruppe : Bool) (verordnungsbetrag : Option Nat) : Option Nat :=
  if (!dauerndBetraut && !omnibusDienstunfall) || niedrigereVerwendungsgruppe then some 0 else verordnungsbetrag

example : dienstzulageVerwendung true false false (some 100) = some 100 ∧ dienstzulageVerwendung false true false (some 100) = some 100 ∧
    dienstzulageVerwendung false false false (some 100) = some 0 ∧ dienstzulageVerwendung true false true (some 100) = some 0 := by decide

/-! ## Dienstabgeltung (§ 105a) -/

/-- § 105a Abs 1, 2, 3 Satz 1 und 4: Gebührt eine Dienstabgeltung? Eine zugeordnete Verwendung mindestens 29 aufeinanderfolgende Kalendertage ab tatsächlicher Ausübung
    (`tage`: Abschnitte, bei wechselnden Vertretungen zusammengezählt), ohne Ernennung in die Dienstzulagengruppe, nicht bei niedrigerer Verwendungsgruppe.
    @key p105a/abs1/satz1 @key p105a/abs2 @key p105a/abs3/satz1 @key p105a/abs4 -/
def dienstabgeltungBesteht (zugeordnet inDienstzulagengruppeErnannt niedrigereVerwendungsgruppe leiterNachAbs5 : Bool) (tage : List Nat) : Bool :=
  zugeordnet && !inDienstzulagengruppeErnannt && !niedrigereVerwendungsgruppe && zulagenAnwendbar leiterNachAbs5 && durchgehendeMindestdauer tage

/-- § 105a Abs 1 Satz 1 und 2: Die Höhe: Dienstzulage der ausgeübten Verwendung, vermindert um die eigene Dienstzulage.
    @key p105a/abs1/satz2 -/
def dienstabgeltung (besteht : Bool) (dienstzulageDerVerwendung eigene : Nat) : Nat := if besteht then dienstzulageDerVerwendung - eigene else 0

/-- § 105a Abs 1 Satz 3: § 105 Abs 3 gilt auch für die Dienstabgeltung.
    @key p105a/abs1/satz3 -/
def zeitanteilDienstabgeltung (pt : Nat) (gruppeS : Bool) (abgeltung : Nat) : Option Nat := zeitanteilDienstzulage pt gruppeS abgeltung

example : zeitanteilDienstabgeltung 2 false 1000 = none := by decide

/-- § 105a Abs 3 Satz 2, 3 und Abs 6: Anteilsmäßig je Kalendertag; arbeitsfreie Tage zählen zur zuvor ausgeübten Tätigkeit (`tage` enthält sie).
    @key p105a/abs3/satz2 @key p105a/abs3/satz3 @key p105a/abs6 -/
def abgeltungAnteil (betrag tage tageDesMonats : Nat) : Nat := anteilFuerTage betrag tage tageDesMonats

example : dienstabgeltungBesteht true false false false [29] = true ∧ dienstabgeltungBesteht true false false false [28] = false ∧ dienstabgeltungBesteht true false false false [15, 14] = true ∧
    dienstabgeltungBesteht false false false false [29] = false ∧ dienstabgeltungBesteht true true false false [29] = false ∧ dienstabgeltungBesteht true false true false [29] = false ∧
    dienstabgeltungBesteht true false false true [29] = false ∧ dienstabgeltung true 500 200 = 300 ∧ dienstabgeltung false 500 200 = 0 ∧ dienstabgeltung true 100 200 = 0 ∧
    zeitanteilDienstabgeltung 1 false 1000 = some 350 ∧ abgeltungAnteil 31000 15 31 = 15000 := by decide

/-- § 105a Abs 5: Vertretung eines Leiters nicht dauernd, mindestens 29 Tage: 50 % des Unterschieds zwischen Gehalt (samt Dienstzulage und § 12b-Zulagen) oder Fixgehalt und
    dem insgesamt höheren Fixgehalt der vertretenen Funktion.
    @key p105a/abs5/satz1 @key p105a/abs5/z1 @key p105a/abs5/z2 @key p105a/abs5/s1 -/
def leiterVertretung (dauernd : Bool) (tage : List Nat) (eigenesGehaltOderFix fixDerFunktion : Nat) : Nat :=
  if dauernd || !durchgehendeMindestdauer tage then 0 else rundeKaufm ((fixDerFunktion - eigenesGehaltOderFix) * 50) 100

example : leiterVertretung false [29] 600000 700000 = 50000 ∧ leiterVertretung true [29] 600000 700000 = 0 ∧ leiterVertretung false [28] 600000 700000 = 0 ∧
    leiterVertretung false [29] 700000 600000 = 0 := by decide

/-! ## Verwendungszulage, Verwendungsabgeltung und Ergänzungszulage (§ 106) -/

/-- § 106 Abs 1, 1a, 2 und 1b: Die Verwendungszulage bei dauernder Verwendung auf einem Arbeitsplatz der Verwendungsgruppe PT `arbeitsplatz` über der ernannten PT `ernannt`.
    `betrag k`: Verordnungsbetrag der Gruppe PT `k` in der eigenen Gehaltsstufe (bei Überleitung bis zur Zielstufe aus der Übergangstabelle); addiert werden die Beträge
    von der ernannten Gruppe bis unter die Gruppe des Arbeitsplatzes. `dzUeberschuss`: eigene Dienstzulage über der bei Ernennung in die Gruppe des Arbeitsplatzes gebührenden; bei
    Verwendung in PT 2 halb abgezogen (Abs 1b), bei Ernennung in PT 2 und Arbeitsplatz PT 1 offen (Spannung). `some 0`: keine; `none`: offen.
    @key p106/abs1/satz1 @key p106/abs1/satz2 @key p106/abs1b @key p106/abs2 -/
def verwendungszulage (dauernd inGruppeErnannt leiterNachAbs5 : Bool) (ernannt arbeitsplatz dzUeberschuss : Nat) (betrag : Nat → Nat) : Option Nat :=
  if !dauernd || inGruppeErnannt || !zulagenAnwendbar leiterNachAbs5 || ernannt ≤ arbeitsplatz then some 0
  else
    let summe := ((List.range (ernannt - arbeitsplatz)).map (fun i => betrag (ernannt - i))).sum
    if arbeitsplatz == 2 then some (summe - rundeKaufm dzUeberschuss 2)
    else if ernannt == 2 && dzUeberschuss != 0 then none else some summe

private def muster : Nat → Nat := fun k => k * 100

example : verwendungszulage true false false 6 5 0 muster = some 600 ∧ verwendungszulage true false false 6 3 0 muster = some 1500 ∧ verwendungszulage false false false 6 5 0 muster = some 0 ∧
    verwendungszulage true true false 6 5 0 muster = some 0 ∧ verwendungszulage true false true 6 5 0 muster = some 0 ∧ verwendungszulage true false false 5 5 0 muster = some 0 ∧
    verwendungszulage true false false 2 1 100 muster = none ∧ verwendungszulage true false false 2 1 0 muster = some 200 ∧ verwendungszulage true false false 3 2 100 muster = some 250 ∧ verwendungszulage true false false 3 1 100 muster = some 500 := by decide

/-- § 106 Abs 3: Statt der Verwendungszulage eine Verwendungsabgeltung in derselben Höhe für mindestens 29 aufeinanderfolgende Kalendertage, vermindert um die Hälfte der eigenen
    Dienstzulage und einer allfälligen Verwendungszulage.
    @key p106/abs3/satz1 @key p106/abs3/satz2 -/
def verwendungsabgeltung (tage : List Nat) (inDienstzulagengruppeErnannt : Bool) (inHoeheDerZulage eigeneDienstzulage eigeneVerwendungszulage : Nat) : Nat :=
  if inDienstzulagengruppeErnannt || !durchgehendeMindestdauer tage then 0
  else inHoeheDerZulage - rundeKaufm (eigeneDienstzulage + eigeneVerwendungszulage) 2

example : verwendungsabgeltung [29] false 10000 2000 1000 = 8500 ∧ verwendungsabgeltung [28] false 10000 0 0 = 0 ∧ verwendungsabgeltung [29] true 10000 0 0 = 0 ∧
    verwendungsabgeltung [29] false 100 1000 0 = 0 := by decide

/-- § 106 Abs 3a und 3b: Die Frist von 29 Tagen ab tatsächlicher Ausübung; anteilig je Kalendertag.
    @key p106/abs3a @key p106/abs3b -/
def verwendungsabgeltungAnteil (betrag tage tageDesMonats : Nat) : Nat := anteilFuerTage betrag tage tageDesMonats

/-- § 106 Abs 4: Wird nach vorübergehender Verwendung unmittelbar auf demselben Arbeitsplatz dauernd verwendet und wäre der neue Monatsbezug niedriger als der frühere samt
    Abgeltung: Ergänzungszulage in Höhe des Unterschieds (einzuziehen mit höherem Gehalt, ruhegenussfähig).
    @key p106/abs4 -/
def ergaenzungszulage (unmittelbarDauernd : Bool) (monatsbezugDauernd monatsbezugVorher abgeltungVorher : Nat) : Nat :=
  if unmittelbarDauernd then monatsbezugVorher + abgeltungVorher - monatsbezugDauernd else 0

example : verwendungsabgeltungAnteil 30000 10 30 = 10000 ∧ ergaenzungszulage true 200000 190000 20000 = 10000 ∧ ergaenzungszulage true 220000 190000 20000 = 0 ∧
    ergaenzungszulage false 200000 190000 20000 = 0 := by decide

end AustrianLawLean.GehG.PostBeamte
