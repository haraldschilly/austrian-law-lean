import AustrianLawLean.GehG.Gehaltsschema

/-!
# Bundesbeamte, Allgemeiner Verwaltungsdienst: Funktionszulage, Fixgehalt und Verwendungszulage (§§ 30, 31 und 34 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 30 (`NOR40274361`), § 31 (`NOR40274362`), § 34 (`NOR40274363`). Die Beträge sind die seit 1. Juli 2026 geltenden; ein Gehaltsabschluss für 2027 ist im RIS nicht kundgemacht.

Personenkreis: Beamtinnen und Beamte des Bundes im Allgemeinen Verwaltungsdienst, nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 30 Abs 1 GehG:** „Dem Beamten des Allgemeinen Verwaltungsdienstes gebührt eine ruhegenußfähige Funktionszulage, wenn er dauernd mit einem Arbeitsplatz betraut ist,
  der nach § 137 BDG 1979 einer der nachstehend angeführten Funktionsgruppen zugeordnet ist.“
* **§ 30 Abs 2 GehG:** „Es gebührt die jeweils höchste Funktionsstufe, zumindest aber die Funktionsstufe 1.“
* **§ 31 Abs 1 GehG:** „Dem Beamten der Funktionsgruppe 7, 8 oder 9 der Verwendungsgruppe A 1 gebührt anstelle des Gehaltes nach § 28, einer allfälligen Dienstalterszulage
  nach § 29 und einer Funktionszulage ein Gehalt (Fixgehalt) nach Abs. 2.“
* **§ 34 Abs 1 GehG:** „Der Beamtin oder dem Beamten des Allgemeinen Verwaltungsdienstes gebührt eine ruhegenussfähige Verwendungszulage, wenn sie oder er dauernd auf
  einem Arbeitsplatz der nächsthöheren Verwendungsgruppe verwendet wird, ohne in diese Verwendungsgruppe ernannt zu sein.“

## Rechtsprechung

Abgefragt (VwGH, nur Rechtssätze): § 30 (70 Treffer) und § 34 (63 Treffer), je die ersten 10 mit Text gelesen.
* **VwGH 2013/12/0245 (ECLI:AT:VWGH:2016:2013120245.X01):** ‚Maßgeblich ist, mit welchen Aufgaben der Beamte nach der Weisungslage betraut ist, nicht der organisatorisch eingerichtete Arbeitsplatz‘ (Umschreibung); die Eingaben
  `betraut` und `arbeitsplatz` meinen diese Aufgaben.
* **VwGH Ro 2014/12/0035 (ECLI:AT:VWGH:2015:RO2014120035.J02):** ‚Mit einem Karenzurlaub von mehr als sechs Monaten endet die dauernde Betrauung und damit die Funktionszulage‘ (Umschreibung); dann `betraut := false`.

## Spannungen

**Bloße Wortlautfragen:**
* § 34 Abs 4 spricht vom Arbeitsplatz „gemäß Abs. 1“, also der nächsthöheren Verwendungsgruppe; für eine noch höhere Einstufung auf einem Arbeitsplatz der Funktionsgruppe 7, 8 oder 9 (Abs 3 oder Abs 4) gibt das Modell keine Zahl.

## Annahmen

* Besoldungsdienstalter in Monaten; „nach 35 Jahren und sechs Monaten“ sind 426 vollendete Monate (der Wirksamkeitstag richtet sich nach § 8 Abs 2, siehe `GehG.Gehaltsschema`).
* Die Funktionsstufe nach § 30 Abs 2 mit Abs 3 fällt bei Nichterfüllung der vier Jahre auf die nächstniedrigere (3) zurück.
* Beträge in Cent, je Monat, gerundet kaufmännisch.

## Nicht modelliert

* § 30 Abs 6 und § 34 Abs 6 verlangen die Bestätigung der Dienstbehörde, dass der Zeitraum ein Jahr übersteigen soll; sie ist Eingabe.

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`: 1001 Mutanten, 964 gültig, 953 getötet, 11 überlebt. Zehn betreffen `rang` und `gruppeZumRang`, dafür stehen seither
vollständige Beispiele (ohne neuen Mutationslauf); einer (`getD 1` in `zwischenbetraege`) ist gleichwertig, weil die Stufe dort immer in der Tabelle liegt.
`gehg_funktion_stufe_steigt` hat keinen brechenden Mutanten, weil Schwellenverschiebungen um eins die Monotonie erhalten; die Schwellen selbst prüfen die Beispiele.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31 und 34 GehG (Funktionszulage, Fixgehalt, Verwendungszulage) | `gehg_funktion_tabellen_vollstaendig`, `gehg_funktion_stufe_steigt`, `gehg_funktion_verwendungszulage_zielstufe`

namespace AustrianLawLean.GehG.Funktionszulage

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm monatserster)
open GehG.Gehaltsschema (Verwendungsgruppe)

/-! ## Funktionszulage (§ 30) -/

/-- § 30 Abs 1: Die Funktionszulagen in Cent je Verwendungsgruppe: Liste nach Funktionsgruppe 1, 2, …, je Funktionsstufe 1 bis 4. A 6 und A 7 sind nicht genannt. -/
def funktionsTabelle : Verwendungsgruppe → List (List Nat)
  | .a1 | .a1Bachelor => [[7930, 23540, 43920, 50140], [39150, 62690, 140850, 234610], [42330, 77440, 169600, 280710], [45070, 98670, 184620, 296010], [103570, 181880, 324730, 442460], [124810, 210330, 355940, 470670]]
  | .a2 => [[4760, 7930, 10980, 14150], [7930, 12550, 15740, 23540], [26730, 37700, 54750, 109520], [34510, 46950, 78300, 140850], [42330, 54750, 93890, 164270], [46950, 62690, 109520, 184620], [54750, 78300, 125240, 203400], [110370, 147190, 220740, 309010]]
  | .a3 => [[4760, 6370, 7930, 9400], [7930, 10260, 12550, 15740], [12550, 18780, 31360, 54750], [17180, 23540, 39150, 62690], [23540, 31360, 46950, 70490], [31360, 39150, 54750, 78300], [39150, 46950, 65730, 86080], [46950, 62690, 78300, 93890]]
  | .a4 => [[3920, 4760, 5620, 6370], [7930, 12550, 18780, 31360]]
  | .a5 => [[3920, 4760, 5620, 6370], [5620, 7060, 8670, 10260]]
  | .a6 | .a7 => []

/-- § 30 Abs 1: Die Funktionszulage in Cent; `none`: für die Gruppe, Funktionsgruppe oder Funktionsstufe ist kein Betrag angeführt.
    @key p30/abs1/satz2 -/
def zulageTabelle (g : Verwendungsgruppe) (fg stufe : Nat) : Option Nat :=
  if fg = 0 || stufe = 0 then none
  else ((funktionsTabelle g)[fg - 1]?).bind (fun z => z[stufe - 1]?)

/-- Befund: Jede Zeile hat vier Funktionsstufen; A 1 hat sechs, A 2 und A 3 acht, A 4 und A 5 zwei Funktionsgruppen; die Beträge sinken mit der Funktionsstufe nicht. -/
theorem gehg_funktion_tabellen_vollstaendig :
    [Verwendungsgruppe.a1, .a2, .a3, .a4, .a5].map (fun g => (funktionsTabelle g).length) = [6, 8, 8, 2, 2] ∧
    ([Verwendungsgruppe.a1, .a2, .a3, .a4, .a5].all (fun g => (funktionsTabelle g).all (fun z => z.length == 4 && (z.zip z.tail).all (fun p => p.1 ≤ p.2)))) = true := by decide

/-- Spaltensummen als Abschriftkontrolle. -/
example : ([Verwendungsgruppe.a1, .a2, .a3, .a4, .a5].map (fun g => (funktionsTabelle g).foldl (fun s z => s + z.foldl (· + ·) 0) 0))
    = [4011670, 2634910, 1230580, 91290, 52280] := by decide

example : zulageTabelle .a1 1 1 = some 7930 ∧ zulageTabelle .a1 6 4 = some 470670 ∧ zulageTabelle .a2 8 3 = some 220740 ∧ zulageTabelle .a3 4 2 = some 23540 ∧
    zulageTabelle .a4 2 4 = some 31360 ∧ zulageTabelle .a5 2 1 = some 5620 ∧ zulageTabelle .a1Bachelor 2 1 = some 39150 ∧ zulageTabelle .a1 7 1 = none ∧
    zulageTabelle .a6 1 1 = none ∧ zulageTabelle .a2 1 5 = none ∧ zulageTabelle .a2 0 1 = none ∧ zulageTabelle .a2 1 0 = none := by decide

/-- § 30 Abs 2: Die Funktionsstufe nach dem Besoldungsdienstalter in Monaten. Für A 1 mit ausschließlich Z 1.12a (`.a1Bachelor`) ist je zwei Jahre mehr nötig.
    @key p30/abs2/satz1 @key p30/abs2/z1/satz1 @key p30/abs2/z1/lita @key p30/abs2/z1/litb @key p30/abs2/z1/litc @key p30/abs2/z2/satz1
    @key p30/abs2/z2/lita @key p30/abs2/z2/litb @key p30/abs2/z2/litc @key p30/abs2/z3/satz1 @key p30/abs2/z3/lita @key p30/abs2/z3/litb
    @key p30/abs2/z3/litc @key p30/abs2/s1 -/
def stufeNachDienstalter (g : Verwendungsgruppe) (bdaMonate : Nat) : Nat :=
  let (v, d, z) : Nat × Nat × Nat := match g with
    | .a1 => (426, 282, 138)
    | .a1Bachelor => (450, 306, 162)
    | .a2 => (486, 342, 198)
    | _ => (492, 348, 204)
  if v ≤ bdaMonate then 4 else if d ≤ bdaMonate then 3 else if z ≤ bdaMonate then 2 else 1

example : stufeNachDienstalter .a1 425 = 3 ∧ stufeNachDienstalter .a1 426 = 4 ∧ stufeNachDienstalter .a1 281 = 2 ∧ stufeNachDienstalter .a1 282 = 3 ∧
    stufeNachDienstalter .a1 137 = 1 ∧ stufeNachDienstalter .a1 138 = 2 ∧ stufeNachDienstalter .a1Bachelor 449 = 3 ∧ stufeNachDienstalter .a1Bachelor 450 = 4 ∧
    stufeNachDienstalter .a1Bachelor 161 = 1 ∧ stufeNachDienstalter .a1Bachelor 162 = 2 ∧ stufeNachDienstalter .a1Bachelor 305 = 2 ∧ stufeNachDienstalter .a1Bachelor 306 = 3 ∧
    stufeNachDienstalter .a2 485 = 3 ∧ stufeNachDienstalter .a2 486 = 4 ∧ stufeNachDienstalter .a2 197 = 1 ∧ stufeNachDienstalter .a2 198 = 2 ∧
    stufeNachDienstalter .a2 341 = 2 ∧ stufeNachDienstalter .a2 342 = 3 ∧ stufeNachDienstalter .a3 491 = 3 ∧ stufeNachDienstalter .a3 492 = 4 ∧
    stufeNachDienstalter .a4 203 = 1 ∧ stufeNachDienstalter .a4 204 = 2 ∧ stufeNachDienstalter .a4 347 = 2 ∧ stufeNachDienstalter .a4 348 = 3 := by decide

/-- § 30 Abs 3 und Abs 4a: Die Funktionsgruppen mit Abgeltung aller Mehrleistungen und Vierjahresfrist (A 1: 5 und 6, A 2: 8). -/
def leitendeFunktionsgruppe (g : Verwendungsgruppe) (fg : Nat) : Bool :=
  match g with
  | .a1 | .a1Bachelor => fg = 5 || fg = 6
  | .a2 => fg = 8
  | _ => false

example : leitendeFunktionsgruppe .a1 5 = true ∧ leitendeFunktionsgruppe .a1Bachelor 6 = true ∧ leitendeFunktionsgruppe .a1 4 = false ∧
    leitendeFunktionsgruppe .a2 8 = true ∧ leitendeFunktionsgruppe .a2 7 = false ∧ leitendeFunktionsgruppe .a3 8 = false := by decide

/-- § 30 Abs 2 und 3: Die gebührende Funktionsstufe. `monateImArbeitsplatz`: Monate auf Arbeitsplätzen der betreffenden Funktionsgruppe, samt Zeiten in höherer
    Funktionsgruppe oder gleichwertiger Funktion außerhalb des Allgemeinen Verwaltungsdienstes bei einer Gebietskörperschaft (Abs 3 Satz 2).
    @key p30/abs3/satz1 @key p30/abs3/satz2 @key p30/abs3/z1 @key p30/abs3/z2 -/
def funktionsstufe (g : Verwendungsgruppe) (fg bdaMonate monateImArbeitsplatz : Nat) : Nat :=
  let s := stufeNachDienstalter g bdaMonate
  if s = 4 && leitendeFunktionsgruppe g fg && monateImArbeitsplatz < 48 then 3 else s

example : funktionsstufe .a1 5 426 47 = 3 ∧ funktionsstufe .a1 5 426 48 = 4 ∧ funktionsstufe .a1 4 426 0 = 4 ∧ funktionsstufe .a2 8 486 47 = 3 ∧
    funktionsstufe .a1 6 138 0 = 2 := by decide

/-- § 30 Abs 4 und 4b, § 36a: 30,89 % als Abgeltung zeitlicher Mehrleistungen in Cent.
    @key p30/abs4/satz1 @key p30/abs4/satz2 -/
def zeitlicheAbgeltung (zulage : Nat) : Nat := rundeKaufm (zulage * 3089) 10000

/-- § 30 Abs 4b Satz 1: Nach der Erklärung reduziert sich die Funktionszulage um 30,89 %. -/
def reduzierteZulage (zulage : Nat) : Nat := zulage - zeitlicheAbgeltung zulage

/-- Beispiel: 30,89 % und der verbleibende Betrag von 4 706,70 Euro. -/
example : zeitlicheAbgeltung 470670 = 145390 ∧ reduzierteZulage 470670 = 325280 ∧ zeitlicheAbgeltung 0 = 0 := by decide

/-- § 30 Abs 1 bis 4b und § 39 Abs 2: Die Funktionszulage in Cent eines dauernd betrauten Beamten (nach der Weisungslage; bei Karenzurlaub über sechs Monate nicht betraut, VwGH Ro 2014/12/0035). `avd`: Allgemeiner Verwaltungsdienst; `betraut`: dauernde Betrauung, bei
    Rotationsdiensten eine Übertragung, die nach Bestätigung ein Jahr übersteigen soll (Abs 6). `monate`: siehe `funktionsstufe`; `monateFg5`: Monate in der
    Funktionsgruppe 5 oder höher (für Abs 3a). `ausbildungsphaseGesperrt`: in der Ausbildungsphase ohne Ausnahme nach § 39 Abs 2
    (`GehG.Abgeltungen.nichtDurchAusbildungsphaseAusgeschlossen`); `ausschlussErklaert`: wirksame Erklärung nach Abs 4a (Kürzung um 30,89 %, nur in leitenden Gruppen). `none`: nicht betraut, anderer Dienstzweig oder kein Betrag.
    @key p30/abs1/satz1 @key p30/abs3a @key p30/abs4b/satz1 @key p30/abs6 -/
def funktionszulage (avd betraut ausbildungsphaseGesperrt ausschlussErklaert : Bool) (g : Verwendungsgruppe) (fg bdaMonate monate monateFg5 : Nat) : Option Nat :=
  if !avd || !betraut then none
  else if ausbildungsphaseGesperrt then some 0
  else
    let s := funktionsstufe g fg bdaMonate monate
    let basis := zulageTabelle g fg s
    let voll :=
      if (g = .a1 || g = .a1Bachelor) && fg = 6 && s = 3 && stufeNachDienstalter g bdaMonate = 4 && 48 ≤ monateFg5 then
        match basis, zulageTabelle g 5 4 with
        | some a, some b => some (max a b)
        | x, _ => x
      else basis
    if ausschlussErklaert && leitendeFunktionsgruppe g fg then voll.map reduzierteZulage else voll

example : funktionszulage true true false false .a1 6 426 47 48 = some 442460 ∧ funktionszulage true true false false .a1 6 426 47 47 = some 355940 ∧
    funktionszulage true true false false .a1 6 426 48 48 = some 470670 ∧ funktionszulage true true false false .a1 6 425 0 48 = some 355940 ∧
    funktionszulage true true false false .a1Bachelor 6 450 0 48 = some 442460 ∧ funktionszulage true true false false .a1 5 426 0 48 = some 324730 ∧
    funktionszulage false true false false .a1 1 0 0 0 = none ∧ funktionszulage true false false false .a1 1 0 0 0 = none ∧
    funktionszulage true true false false .a2 1 0 0 0 = some 4760 ∧ funktionszulage true true true false .a2 1 0 0 0 = some 0 ∧
    funktionszulage true true false true .a1 6 426 48 48 = some 325280 ∧ funktionszulage true true false true .a2 1 0 0 0 = some 4760 := by decide

/-- § 30 Abs 5: Ein Beamter einer niedrigeren Verwendungsgruppe in Funktion einer höheren erhält die Zulage der höheren, außer die eigene ist höher; die
    Funktionsstufe bemisst sich nach der eigenen Verwendungsgruppe (Eingabe beider Beträge, `none`: dort keine).
    @key p30/abs5/satz1 @key p30/abs5/satz2 @key p30/abs5/satz3 -/
def zulageBeiHoehererFunktion (eigene hoehere : Option Nat) : Option Nat :=
  match eigene, hoehere with
  | some a, some b => some (max a b)
  | none, h => h
  | e, none => e

example : zulageBeiHoehererFunktion (some 5) (some 9) = some 9 ∧ zulageBeiHoehererFunktion (some 9) (some 5) = some 9 ∧
    zulageBeiHoehererFunktion none (some 5) = some 5 ∧ zulageBeiHoehererFunktion (some 5) none = some 5 := by decide

/-- § 30 Abs 4a: Wann wirkt die Ausschlusserklärung? Nur für leitende Funktionsgruppen, schriftlich und ohne Bedingung. Sie wirkt frühestens ab dem Ersten des
    Abgabemonats, mit späterem Zeitpunkt ab dessen Monatsersten, für zwölf Monate. Ergebnis: (Beginn, letzter Tag); `none`: unwirksam.
    @key p30/abs4a/satz1 @key p30/abs4a/satz2 @key p30/abs4a/satz3 @key p30/abs4a/satz4 -/
def ausschlussZeitraum (g : Verwendungsgruppe) (fg : Nat) (schriftlich bedingt : Bool) (abgabe : Datum) (spaeterer : Option Datum) : Option (Datum × Datum) :=
  if !leitendeFunktionsgruppe g fg || !schriftlich || bedingt then none
  else
    let b := match spaeterer with
      | some s => if le (monatserster abgabe) (monatserster s) then monatserster s else monatserster abgabe
      | none => monatserster abgabe
    some (b, vortag (plusMonate b 12))

example : ausschlussZeitraum .a1 5 true false ⟨2027, 3, 20⟩ none = some (⟨2027, 3, 1⟩, ⟨2028, 2, 29⟩) ∧
    ausschlussZeitraum .a1 5 true false ⟨2027, 3, 20⟩ (some ⟨2027, 5, 15⟩) = some (⟨2027, 5, 1⟩, ⟨2028, 4, 30⟩) ∧
    ausschlussZeitraum .a1 5 true false ⟨2027, 3, 20⟩ (some ⟨2027, 1, 15⟩) = some (⟨2027, 3, 1⟩, ⟨2028, 2, 29⟩) ∧
    ausschlussZeitraum .a1 4 true false ⟨2027, 3, 20⟩ none = none ∧ ausschlussZeitraum .a1 5 false false ⟨2027, 3, 20⟩ none = none ∧
    ausschlussZeitraum .a1 5 true true ⟨2027, 3, 20⟩ none = none := by decide +kernel

/-- § 30 Abs 4a Satz 5: Der Ausschluss endet jedenfalls mit Ablauf des Kalendermonats der Abberufung oder Beendigung der Betrauung.
    @key p30/abs4a/satz5 -/
def ausschlussEnde (ende : Datum) (abberufung : Option Datum) : Datum :=
  match abberufung with
  | none => ende
  | some a => let m : Datum := ⟨a.jahr, a.monat, tageImMonat a.jahr a.monat⟩; if le m ende then m else ende

example : ausschlussEnde ⟨2028, 2, 29⟩ none = ⟨2028, 2, 29⟩ ∧ ausschlussEnde ⟨2028, 2, 29⟩ (some ⟨2027, 6, 10⟩) = ⟨2027, 6, 30⟩ ∧
    ausschlussEnde ⟨2028, 2, 29⟩ (some ⟨2028, 5, 10⟩) = ⟨2028, 2, 29⟩ := by decide +kernel

/-- § 30 Abs 4b Satz 2 und 3: Während des Ausschlusses dürfen bis 40 Mehrdienststunden im Monat angeordnet und pauschaliert werden; darüber hinaus sind die
    Stunden 1:1 in Freizeit auszugleichen. Ergebnis: (Überstunden, Freizeitausgleich).
    @key p30/abs4b/satz2 @key p30/abs4b/satz3 -/
def mehrdienstAufteilung (stunden : Nat) : Nat × Nat := (min stunden 40, stunden - 40)

example : mehrdienstAufteilung 40 = (40, 0) ∧ mehrdienstAufteilung 41 = (40, 1) ∧ mehrdienstAufteilung 10 = (10, 0) := by decide

/-! ## Fixgehalt (§ 31) -/

/-- § 31 Abs 1 und 2: Das Fixgehalt in Cent für die Funktionsgruppe 7, 8 oder 9 der Verwendungsgruppe A 1; `monate` sind die nach Abs 3 anrechenbaren Monate, ab dem
    sechsten Jahr (ab 60 vollendeten Monaten) der höhere Betrag. `generalsekretaerin`: Generalsekretär oder Sprecher der Bundesregierung in Funktionsgruppe 9:
    immer der höhere Betrag. `none`: keine dieser Funktionsgruppen.
    @key p31/abs1 @key p31/abs2/satz1 @key p31/abs2/z1 @key p31/abs2/z2 @key p31/abs2/z3 -/
def fixgehalt (fg monate : Nat) (generalsekretaerin : Bool) : Option Nat :=
  let spaet := 60 ≤ monate
  match fg with
  | 7 => some (if spaet then 1277920 else 1206250)
  | 8 => some (if spaet then 1362230 else 1291260)
  | 9 => some (if spaet || generalsekretaerin then 1458630 else 1362230)
  | _ => none

example : fixgehalt 7 59 false = some 1206250 ∧ fixgehalt 7 60 false = some 1277920 ∧ fixgehalt 8 59 false = some 1291260 ∧ fixgehalt 8 60 true = some 1362230 ∧
    fixgehalt 9 59 false = some 1362230 ∧ fixgehalt 9 60 false = some 1458630 ∧ fixgehalt 9 0 true = some 1458630 ∧ fixgehalt 6 99 false = none := by decide

/-- § 31 Abs 3: Zählt eine Zeit für die Vorrückung in das höhere Fixgehalt? Zeiten in derselben oder höheren Funktionsgruppe, oder im Bundesdienst außerhalb
    der Besoldungsgruppe in entsprechend zuordenbarer Verwendung; die Hemmung nach § 10 gilt (`GehG.Einstufung.gehemmteMonate`).
    @key p31/abs3/satz1 @key p31/abs3/z1 @key p31/abs3/z2/satz1 @key p31/abs3/z2/lita @key p31/abs3/z2/litb -/
def zeitZaehlt (gleicheOderHoehereFunktionsgruppe bundesdienstEntsprechendZuzuordnen : Bool) : Bool :=
  gleicheOderHoehereFunktionsgruppe || bundesdienstEntsprechendZuzuordnen

example : zeitZaehlt true false = true ∧ zeitZaehlt false true = true ∧ zeitZaehlt false false = false := by decide

/-- § 31 Abs 4: 13,65 % des Fixgehalts gelten als Abgeltung zeitlicher Mehrleistungen.
    @key p31/abs4/satz1 @key p31/abs4/satz2 -/
def zeitlicheAbgeltungFix (fix : Nat) : Nat := rundeKaufm (fix * 1365) 10000

/-- § 31 Abs 5: Bei Ernennung oder Überleitung aus Funktionsgruppe 7, 8 oder 9 auf eine andere Planstelle gibt es keine Ergänzungszulage nach § 12b.
    @key p31/abs5 -/
def ergaenzungszulage12bAusgeschlossen (bisherFunktionsgruppe7bis9 : Bool) : Wertung := if bisherFunktionsgruppe7bis9 then .ja else .offen

example : zeitlicheAbgeltungFix 1458630 = 199103 ∧ ergaenzungszulage12bAusgeschlossen true = .ja ∧ ergaenzungszulage12bAusgeschlossen false = .offen := by decide

/-! ## Verwendungszulage (§ 34) -/

/-- § 34 Abs 1: Die Tabelle je Verwendungsgruppe, in die ernannt ist, nach der Gehaltsstufe 1 bis 19; Beträge in Cent. -/
def verwendungsTabelle : Verwendungsgruppe → List Nat
  | .a2 => [31800, 28460, 29190, 31220, 35100, 43620, 48410, 51420, 54460, 57650, 60980, 63420, 65610, 70940, 77140, 83500, 89860, 93740, 94480]
  | .a3 => [12860, 13420, 14030, 14710, 15320, 16050, 19800, 26300, 32790, 39310, 45810, 52440, 59230, 63550, 65160, 66730, 68200, 73950, 78870]
  | .a4 => [2450, 3170, 3920, 4470, 5210, 5770, 6920, 8530, 9960, 11420, 12860, 14580, 16770, 19350, 21070, 21530, 22090, 24120, 26000]
  | .a5 => [2320, 2450, 2730, 2910, 3170, 3330, 3330, 3460, 3590, 3740, 4050, 4330, 4330, 4200, 3920, 3460, 3170, 2910, 2910]
  | .a6 => [2320, 2730, 3040, 3460, 3740, 4200, 4760, 5350, 5770, 6210, 6630, 7060, 7810, 8670, 10980, 14710, 18640, 20800, 20950]
  | .a7 => [2320, 2730, 3040, 3460, 3740, 4050, 4470, 4760, 5210, 5620, 5920, 6370, 6630, 7060, 7380, 7810, 8240, 8670, 8950]
  | .a1 | .a1Bachelor => []

/-- § 34 Abs 1a: Die Tabelle für nach § 169c Abs 1 übergeleitete Beamte bis zum Erreichen der Zielstufe. -/
def verwendungsTabelleUebergeleitet : Verwendungsgruppe → List Nat
  | .a2 => [30910, 27580, 29750, 31800, 36260, 45930, 49110, 52170, 55190, 58520, 61810, 63860, 65990, 72520, 78720, 85100, 91420, 94480, 94480]
  | .a3 => [13160, 13740, 14320, 15040, 15590, 16460, 23120, 29620, 36110, 42620, 48960, 55910, 62690, 64270, 65990, 67480, 68900, 78870, 78870]
  | .a4 => [2730, 3460, 4200, 4760, 5490, 6210, 7650, 9220, 10700, 12130, 13550, 15740, 17770, 20950, 21220, 21820, 22370, 26000, 26000]
  | .a5 => [2320, 2570, 2910, 3040, 3330, 3330, 3460, 3460, 3740, 3920, 4200, 4330, 4200, 4050, 3740, 3330, 2910, 2910, 2910]
  | .a6 => [2450, 2910, 3170, 3590, 4050, 4470, 5080, 5490, 6050, 6500, 6920, 7380, 8240, 9090, 12860, 16770, 20520, 20950, 20950]
  | .a7 => [2450, 2910, 3170, 3590, 3920, 4330, 4620, 4890, 5350, 5770, 6210, 6500, 6920, 7240, 7650, 8070, 8390, 8950, 8950]
  | .a1 | .a1Bachelor => []

/-- Spaltensummen als Abschriftkontrolle. -/
example : [Verwendungsgruppe.a2, .a3, .a4, .a5, .a6, .a7].map (fun g => (verwendungsTabelle g).foldl (· + ·) 0)
    = [1111000, 778530, 240190, 64310, 157830, 106430] := by decide

example : [Verwendungsgruppe.a2, .a3, .a4, .a5, .a6, .a7].map (fun g => (verwendungsTabelleUebergeleitet g).foldl (· + ·) 0)
    = [1125600, 811720, 251970, 64660, 167440, 109880] := by decide

example : [Verwendungsgruppe.a2, .a3, .a4, .a5, .a6, .a7].all (fun g => (verwendungsTabelle g).length == 19 && (verwendungsTabelleUebergeleitet g).length == 19) = true := by decide

/-- Rang der Verwendungsgruppe (A 7 = 1, A 1 = 7). -/
def rang : Verwendungsgruppe → Nat
  | .a7 => 1 | .a6 => 2 | .a5 => 3 | .a4 => 4 | .a3 => 5 | .a2 => 6 | .a1 | .a1Bachelor => 7

/-- Die Verwendungsgruppe zum Rang (1 = A 7 bis 6 = A 2). -/
def gruppeZumRang : Nat → Option Verwendungsgruppe
  | 1 => some .a7 | 2 => some .a6 | 3 => some .a5 | 4 => some .a4 | 5 => some .a3 | 6 => some .a2 | _ => none

example : [Verwendungsgruppe.a7, .a6, .a5, .a4, .a3, .a2, .a1, .a1Bachelor].map rang = [1, 2, 3, 4, 5, 6, 7, 7] ∧
    [1, 2, 3, 4, 5, 6, 7].map gruppeZumRang = [some .a7, some .a6, some .a5, some .a4, some .a3, some .a2, none] := by decide

/-- § 34 Abs 1a und 3: Der Tabellenbetrag für die Gruppe `g` in der Gehaltsstufe. -/
def tabellenBetrag (uebergeleitetVorZielstufe : Bool) (g : Verwendungsgruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none
  else (if uebergeleitetVorZielstufe then verwendungsTabelleUebergeleitet g else verwendungsTabelle g)[stufe - 1]?

/-- § 34 Abs 7 Z 1 und 2: Die Verwendungszulage gebührt auch ohne dauernde Verwendung bei einer befristeten Verwendung nach § 36b von mehr als sechs Monaten
    (`befristet36b`) oder im Kabinett, Büro eines Staatssekretärs oder obersten Organs (`kabinett`), wenn die Verwendung einer höheren Verwendungsgruppe zugeordnet ist.
    @key p34/abs7/satz1 @key p34/abs7/z1/satz1 @key p34/abs7/z1/lita @key p34/abs7/z1/litb @key p34/abs7/z2 -/
def nachAbs7 (befristet36b kabinett zugeordnetHoeher : Bool) : Bool := (befristet36b || kabinett) && zugeordnetHoeher

example : nachAbs7 true false true = true ∧ nachAbs7 false true true = true ∧ nachAbs7 false false true = false ∧ nachAbs7 true true false = false := by decide

/-- Der Sachverhalt zur Verwendungszulage. -/
structure Verwendung where
  avd : Bool
  ernannt : Verwendungsgruppe
  arbeitsplatz : Verwendungsgruppe
  /-- Dauernd verwendet; bei Rotationsdiensten ein Zeitraum, der nach Bestätigung ein Jahr übersteigen soll (Abs 6). -/
  dauernd : Bool
  /-- Fall des Abs 7. -/
  abs7 : Bool
  /-- Nach § 169c Abs 1 übergeleitet und Zielstufe noch nicht erreicht (Abs 1a). -/
  uebergeleitetVorZielstufe : Bool
  stufe : Nat
  /-- Funktionszulage des Beamten und die, die in der Verwendungsgruppe des Arbeitsplatzes bei gleicher Funktionsstufe gebührte (Abs 2). -/
  funktionszulage : Nat
  funktionszulageHoeher : Nat
  /-- In der Ausbildungsphase ohne Ausnahme nach § 39 Abs 2. -/
  ausbildungsphaseGesperrt : Bool
  /-- Der Arbeitsplatz ist der Funktionsgruppe 7, 8 oder 9 der Verwendungsgruppe A 1 zugeordnet (Abs 4). -/
  arbeitsplatzFg7bis9 : Bool
  /-- Gehalt samt Funktionszulage und nach § 12b Abs 3 zu berücksichtigender Zulagen, und das Fixgehalt des Arbeitsplatzes (Abs 4). -/
  bisherigeBezuege : Nat
  fixgehaltArbeitsplatz : Nat
  deriving DecidableEq, Repr

/-- A 3 auf A 2, dauernd, Stufe 1. -/
def musterVerwendung : Verwendung := ⟨true, .a3, .a2, true, false, false, 1, 0, 0, false, false, 0, 0⟩

/-- § 34 Abs 3: Für einen noch höheren Arbeitsplatz kommen zum Betrag nach Abs 1 oder 1a die in derselben Gehaltsstufe angeführten Beträge der Zwischengruppen;
    gerechnet aus derselben Tabelle wie der Grundbetrag (bei Übergeleiteten der des Abs 1a).
    @key p34/abs3 -/
def zwischenbetraege (u : Bool) (ernannt arbeitsplatz : Verwendungsgruppe) (stufe : Nat) : Nat :=
  (List.range' (rang ernannt + 1) (rang arbeitsplatz - rang ernannt - 1)).foldl
    (fun s r => s + (((gruppeZumRang r).bind (fun g => tabellenBetrag u g stufe)).getD 0)) 0

/-- § 34 Abs 1 bis 4, 6 und 7 und § 39 Abs 2: Die Verwendungszulage in Cent je Monat. `some 0`: kein Anspruch; `none`: offen (Funktionsgruppe 7 bis 9 von tieferer Gruppe aus oder
    keine Tabellenstufe). Nur für den Allgemeinen Verwaltungsdienst.
    @key p34/abs1/satz1 @key p34/abs1/satz2 @key p34/abs1a @key p34/abs2/satz1 @key p34/abs2/satz2 @key p34/abs4 @key p34/abs6 -/
def verwendungszulage (v : Verwendung) : Option Nat :=
  if !v.avd then none
  else if rang v.arbeitsplatz ≤ rang v.ernannt || !(v.dauernd || v.abs7) then some 0
  else if v.ausbildungsphaseGesperrt then some 0
  else if v.arbeitsplatzFg7bis9 && rang v.arbeitsplatz = 7 then
    if rang v.arbeitsplatz = rang v.ernannt + 1 then some (rundeKaufm ((v.fixgehaltArbeitsplatz - v.bisherigeBezuege)) 2) else none
  else match tabellenBetrag v.uebergeleitetVorZielstufe v.ernannt v.stufe with
    | none => none
    | some b => some (b + zwischenbetraege v.uebergeleitetVorZielstufe v.ernannt v.arbeitsplatz v.stufe
        - rundeKaufm (v.funktionszulage - v.funktionszulageHoeher) 2)

example : verwendungszulage musterVerwendung = some 12860 ∧ verwendungszulage { musterVerwendung with ernannt := .a2, arbeitsplatz := .a1 } = some 31800 ∧
    verwendungszulage { musterVerwendung with uebergeleitetVorZielstufe := true } = some 13160 ∧
    verwendungszulage { musterVerwendung with ernannt := .a4, arbeitsplatz := .a2 } = some (2450 + 12860) ∧
    verwendungszulage { musterVerwendung with ernannt := .a4, arbeitsplatz := .a1 } = some (2450 + 12860 + 31800) ∧
    verwendungszulage { musterVerwendung with funktionszulage := 20000, funktionszulageHoeher := 10000 } = some 7860 ∧
    verwendungszulage { musterVerwendung with funktionszulage := 100000 } = some 0 ∧
    verwendungszulage { musterVerwendung with arbeitsplatz := .a3 } = some 0 ∧ verwendungszulage { musterVerwendung with arbeitsplatz := .a4 } = some 0 ∧
    verwendungszulage { musterVerwendung with dauernd := false } = some 0 ∧
    verwendungszulage { musterVerwendung with dauernd := false, abs7 := true } = some 12860 ∧
    verwendungszulage { musterVerwendung with ausbildungsphaseGesperrt := true } = some 0 ∧
    verwendungszulage { musterVerwendung with arbeitsplatzFg7bis9 := true } = some 12860 ∧
    verwendungszulage { musterVerwendung with avd := false } = none ∧ verwendungszulage { musterVerwendung with stufe := 20 } = none ∧
    verwendungszulage { musterVerwendung with ernannt := .a2, arbeitsplatz := .a1, arbeitsplatzFg7bis9 := true, bisherigeBezuege := 500000, fixgehaltArbeitsplatz := 1206250 } = some 353125 ∧
    verwendungszulage { musterVerwendung with ernannt := .a3, arbeitsplatz := .a1, arbeitsplatzFg7bis9 := true } = none := by decide

/-- § 34 Abs 5: Eine Verwendungszulage nach Abs 4 gilt alle Mehrleistungen ab; 30,89 % als Abgeltung zeitlicher Mehrleistungen.
    @key p34/abs5/satz1 @key p34/abs5/satz2 -/
def zeitlicheAbgeltungAbs4 (zulage : Nat) : Nat := zeitlicheAbgeltung zulage

example : zeitlicheAbgeltungAbs4 353125 = 109080 := by decide

/-- Befund: Mit längerem Besoldungsdienstalter sinkt die Funktionsstufe nach dem Dienstalter nicht (geprüft bis 520 Monate). -/
theorem gehg_funktion_stufe_steigt :
    [Verwendungsgruppe.a1, .a1Bachelor, .a2, .a3].all (fun g => (List.range 520).all (fun m => decide (stufeNachDienstalter g m ≤ stufeNachDienstalter g (m + 1)))) = true := by decide +kernel

/-- Befund: Die Tabelle für Übergeleitete liegt bei A 2 in Stufe 1 unter, bei A 3 über der allgemeinen. -/
theorem gehg_funktion_verwendungszulage_zielstufe :
    tabellenBetrag true .a2 1 = some 30910 ∧ tabellenBetrag false .a2 1 = some 31800 ∧ tabellenBetrag true .a3 1 = some 13160 ∧ tabellenBetrag false .a3 1 = some 12860 := by decide

end AustrianLawLean.GehG.Funktionszulage
