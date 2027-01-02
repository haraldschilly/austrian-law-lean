import AustrianLawLean.BDG.ExekutivMilitaer
import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.GehG.Bezuege

/-!
# Bundesbeamte, Militärischer Dienst: Gehalt, Dienstalterszulage, Fixgehalt, Abfertigung und Vergütungen (§§ 85 bis 90a, 98 bis 101a GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 85 (`NOR40274407`), § 86 (`NOR40274408`), § 87 (`NOR40274409`), § 89 (`NOR40274410`), § 90 (`NOR40089009`), § 90a (`NOR40265643`), § 98 (`NOR40274413`),
§ 99 (`NOR40189545`), § 100 (`NOR40189546`), § 101 (`NOR40274414`), § 101a (`NOR40274415`). Die Tabellen gelten seit 1. Juli 2026.

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956, ergänzend gelesen:
§ 40b (`NOR40274365`), § 123 (`NOR40274428`), § 124 (`NOR40274429`).

Personenkreis: Beamtinnen und Beamte des Bundes des Militärischen Dienstes: Berufsmilitärpersonen (M BO 1, M BO 2, M BUO) und Militärpersonen auf Zeit (M ZO 1
bis M ZO 3, M ZUO, M ZCh); einzelne Bestimmungen gelten nur für einen Teil davon. Nicht Vertragsbedienstete (auch nicht die zur Unteroffiziersfunktion nach § 61
Abs 15 WG 2001 herangezogenen, dafür `VBG.Unteroffiziere`), nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 85 Abs 3 GehG:** „§ 13 ist auf Berufsmilitärpersonen mit der Abweichung anzuwenden, daß im Anwendungsbereich der §§ 79 bis 82 des Heeresdisziplinargesetzes 2014 – HDG 2014, BGBl. I Nr. 2/2014 (WV), an die Stelle der in der Z 2 genannten Disziplinarstrafen die Disziplinarstrafen des Disziplinararrestes und der Degradierung treten.“
* **§ 87 Abs 4 GehG:** „Durch das Fixgehalt gelten alle Mehrleistungen der Berufsmilitärperson in zeitlicher und mengenmäßiger Hinsicht als abgegolten. 13,65% des Fixgehaltes gelten als Abgeltung für zeitliche Mehrleistungen.“
* **§ 90 Abs 1 Satz 2 GehG:** „Eine Abfertigung gebührt nicht, wenn sich die Militärperson im Zeitpunkt des Ablaufs des befristeten Dienstverhältnisses in einem weiteren Dienstverhältnis zu einer inländischen Gebietskörperschaft befindet.“
* **§ 98 Abs 1 GehG:** „solange sie im Truppendienst verwendet werden,“
* **§ 101a Abs 11 GehG:** „ab dem Ende des letzten Auslandseinsatzes“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze): „GehG 1956 §98“ ein Treffer (gelesen); §§ 85 bis 90a, 99 bis 101a nicht abgefragt.
* **VwGH 2005/12/0009 (ECLI:AT:VWGH:2005:2005120009.X01):** ‚Eine administrative Verwendung einer Militärperson ist zulässig; zur Truppendienstzulage kann die Rechtsprechung zum
  Exekutivdienst (§ 81 Abs 1 Z 2) herangezogen werden‘ (Umschreibung). Für die Funktion `truppendienstzulage` folgt daraus keine Änderung: sie verlangt Verwendung im Truppendienst oder Dienstunfall.

## Spannungen

**Bloße Wortlautfragen:**
* § 99 verweist auf die §§ 123 und 124, die Berechtigungen nach dem MTD-Gesetz 1992 (BGBl. Nr. 460/1992) und dem MTF-SHD-G nennen; das MTF-SHD-G ist großteils außer Kraft (Fassungsliste vom 2. Jänner 2027: nur noch einzelne Paragrafen),
  Nachfolgeregelungen sind nicht gelesen. Die Berechtigung ist deshalb Eingabe.
* § 100 Abs 3 Z 2 zählt Einrichtungen auf, ohne eine Berufsberechtigung für die dortigen Tätigkeiten zu verlangen; die Erfordernisse des § 231a Abs 1 Z 1 und 2 BDG (Abs 1) sind Eingabe.
* § 90 Abs 2 nennt keinen Betrag für eine Dauer unter drei Jahren, obwohl Abs 1 eine Abfertigung zuspricht; das Modell gibt dafür keine Zahl.

## Annahmen

* Zeiten in vollendeten Monaten oder Jahren (Hemmung nach §§ 8 und 10 eingerechnet), Beträge in Cent je Monat.
* Beim Fixgehalt nach § 90a rundet das Modell 127,28 % kaufmännisch auf ganze Cent (**Lesart**; der Wortlaut sagt nichts zur Rundung).
* Bei § 99 bestimmt die Gehaltsstufe die Zulage („bis zur Gehaltsstufe 9“, „ab der Gehaltsstufe 10“; die Worte „der Dienstklasse III“ gelten nach § 99 Satz 2 nicht).
* Bei der Verjährung nach § 90 Abs 5 ist die Fristenunterbrechung 2020 (COVID-19) nicht gerechnet; betroffene Dreijahresfristen sind am 1. Jänner 2027 abgelaufen.

## Nicht modelliert

@nicht-modelliert p85/abs3: § 13 (Kürzung bei Suspendierung und Disziplinarstrafen) selbst rechnet `GehG.Grundsaetze`; die Abweichung für HDG-Fälle (Disziplinararrest, Degradierung) ist eine Tatbestandsfrage des Disziplinarrechts
@nicht-modelliert p89/abs3: wie § 85 Abs 3 für Militärpersonen auf Zeit
@nicht-modelliert p90/abs5/satz1: Zuständigkeit der Dienstbehörde für den Rückerstattungsbescheid
@nicht-modelliert p90/abs5/satz3: sinngemäße Anwendung der §§ 13a Abs 2 und 13b Abs 4 (Hereinbringung und Verjährung), siehe `GehG.Grundsaetze`
@nicht-modelliert p90a/abs4: Verweis auf die Regelungen für die Planstellenbewirtschaftung des Personalplans (nicht gelesen)
@nicht-modelliert p90a/abs5: Nichtanwendung des § 48 Abs 3a und 3b BDG (Dienstzeit), ohne Betragsfolge
@nicht-modelliert p98/abs4: Pensionsbeitragspflicht, kein eigener Betrag; der Beitrag selbst ist in `GehG.Pensionsbeitrag`
@nicht-modelliert p100/abs8: sinngemäße Anwendung des § 12a (Überstellungsregeln), Sachverhalt je Fall
@nicht-modelliert p101/abs3: § 40b Abs 3 bis 5 (Ruhen, Wirksamkeit, Teilzeit); Ruhen und Wirksamkeit rechnen `GehG.Abgeltungen.ruhen` und `GehG.Abgeltungen.verguetungWirksam`
@nicht-modelliert p101a/abs1: Pflicht der Ministerin, die Organisationseinheiten festzulegen; die Festlegung ist Eingabe
@nicht-modelliert p101a/abs3/satz1: Bedingungsfeindlichkeit der Meldung
@nicht-modelliert p101a/abs3/satz3: Prüfung von Eignung und militärischem Bedarf bei der Annahme
@nicht-modelliert p101a/abs9: Feststellung des vorzeitigen Endes mit Bescheid
@nicht-modelliert p101a/abs12: Vollziehung nach § 30 AZHG

## Mutationsprüfung

`tools/mutiere.py`, 2. Jänner 2027: 543 gültige Mutanten, 541 getötet, 2 überlebt (beide gleichwertig: vertauschte Argumente einer symmetrischen Bedingung; Stufe 1 und 2 der Gruppe M ZCh sind gleich hoch).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85 bis 90a, 98 bis 101a GehG (Militär: Gehalt, Fixgehalt, Abfertigung, Zulagen, Vergütungen) | `gehg_mil_tabellen_abschrift`, `gehg_mil_abfertigung_stufen`

namespace AustrianLawLean.GehG.MilitaerGehalt

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (MGruppe berufsmilitaerperson)

/-! ## Gehalt (§§ 85 und 89) -/

/-- § 85 Abs 1 und § 89 Abs 1: Das Gehalt in Cent je Verwendungsgruppe nach Gehaltsstufe 1, 2, …; Stufen ohne Betrag fehlen am Ende. -/
def gehaltstabelle : MGruppe → List Nat
  | .mbo1 | .mzo1 => []
  | .mbo2 => [294510, 295980, 302010, 310190, 324070, 338140, 354170, 376250, 395170, 406360, 422550, 440490, 452530, 465710, 479600, 498540, 523640]
  | .mbuo => [261560, 263640, 265750, 267820, 272160, 276480, 281970, 288620, 295310, 302580, 309890, 317930, 326660, 336270, 347020, 358060, 369080, 380280, 391590]
  | .mzo2 => [294510, 295980, 302010, 310190, 324070, 338140, 354170, 376250, 395170, 406360, 422550, 440490]
  | .mzo3 => [289020, 293220, 294510, 298840, 305020, 317200, 331100, 345160, 365050, 387160, 400340, 413820]
  | .mzuo => [261560, 263640, 265750, 267820, 272160, 276480, 281970, 288620, 295310, 302580, 309890, 317930]
  | .mzch => [245680, 245680, 245680, 245680, 245680, 246050, 248090, 250380, 252400, 254510, 256720, 257900]

/-- M BO 1 (Berufsmilitärperson, 16 Stufen). -/
def gehaltBO1 : List Nat := [340560, 352760, 371120, 397330, 423700, 450210, 476600, 503110, 529770, 556460, 582960, 609490, 636160, 662680, 692070, 719590]

/-- M ZO 1 (Militärperson auf Zeit, 12 Stufen). -/
def gehaltZO1 : List Nat := [340560, 352760, 371120, 397330, 423700, 450210, 476600, 503110, 529770, 556460, 582960, 609490]

/-- § 85 Abs 1 und § 89 Abs 1: die Tabelle einer Verwendungsgruppe. -/
def tabelle : MGruppe → List Nat
  | .mbo1 => gehaltBO1
  | .mzo1 => gehaltZO1
  | g => gehaltstabelle g

/-- § 85 Abs 1 (Berufsmilitärpersonen) und § 89 Abs 1 (Militärpersonen auf Zeit): Das Gehalt in Cent; `none`: Stufe ohne Betrag.
    @key p85/abs1 @key p89/abs1 -/
def gehalt (g : MGruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (tabelle g)[stufe - 1]?

/-- Befund: Längen und Spaltensummen stimmen mit einer getrennten Auslesung der Tabellen überein. -/
theorem gehg_mil_tabellen_abschrift :
    [MGruppe.mbo1, .mbo2, .mbuo, .mzo1, .mzo2, .mzo3, .mzuo, .mzch].map (fun g => (tabelle g).length) = [16, 17, 19, 12, 12, 12, 12, 12] ∧
    [MGruppe.mbo1, .mbo2, .mbuo, .mzo1, .mzo2, .mzo3, .mzuo, .mzch].map (fun g => (tabelle g).sum) =
      [8304570, 6679910, 5912670, 5594070, 4259890, 4040440, 3403710, 2994450] := by decide

example : gehalt .mbo1 16 = some 719590 ∧ gehalt .mbo1 17 = none ∧ gehalt .mbo2 17 = some 523640 ∧ gehalt .mbo2 18 = none ∧ gehalt .mbuo 19 = some 391590 ∧
    gehalt .mbuo 20 = none ∧ gehalt .mzo1 12 = some 609490 ∧ gehalt .mzo1 13 = none ∧ gehalt .mzo3 1 = some 289020 ∧ gehalt .mzch 6 = some 246050 ∧
    gehalt .mzuo 1 = some 261560 ∧ gehalt .mzo2 1 = some 294510 ∧ gehalt .mbo1 0 = none ∧ gehalt .mbo1 1 = some 340560 := by decide

/-! ## Dienstalterszulage (§ 86) -/

/-- § 86 Abs 2: kleine und große Dienstalterszulage in Cent; `none`: für die Gruppe ist nichts angeführt (Militärpersonen auf Zeit). -/
def dazBetraege : MGruppe → Option (Nat × Nat)
  | .mbo1 => some (14030, 55910)
  | .mbo2 => some (12730, 50710)
  | .mbuo => some (14150, 22540)
  | _ => none

/-- § 86 Abs 1 bis 3: Die Dienstalterszulage nach den in der jeweils höchsten Gehaltsstufe verbrachten Monaten (§§ 8 und 10 eingerechnet). `some 0`: noch keine zwei
    Jahre; `none`: nicht Berufsmilitärperson.
    @key p86/abs1/satz1 @key p86/abs1/satz2 @key p86/abs2 @key p86/abs3 -/
def dienstalterszulage (g : MGruppe) (monateHoechsteStufe : Nat) : Option Nat :=
  (dazBetraege g).map (fun (klein, gross) => if monateHoechsteStufe < 24 then 0 else if monateHoechsteStufe < 48 then klein else gross)

example : dienstalterszulage .mbo1 23 = some 0 ∧ dienstalterszulage .mbo1 24 = some 14030 ∧ dienstalterszulage .mbo1 47 = some 14030 ∧
    dienstalterszulage .mbo1 48 = some 55910 ∧ dienstalterszulage .mbo2 24 = some 12730 ∧ dienstalterszulage .mbo2 48 = some 50710 ∧
    dienstalterszulage .mbuo 24 = some 14150 ∧ dienstalterszulage .mbuo 48 = some 22540 ∧ dienstalterszulage .mzo1 60 = none ∧ dienstalterszulage .mzch 60 = none := by decide

/-! ## Fixgehalt (§ 87) -/

/-- § 87 Abs 1 bis 3: Das Fixgehalt in Cent für die Funktionsgruppen 7 bis 9 der Verwendungsgruppe M BO 1: die ersten fünf Jahre und ab dem sechsten Jahr. `monate`:
    Zeiten nach Abs 3 (§ 10 angewandt). `none`: nicht Funktionsgruppe 7 bis 9 von M BO 1.
    @key p87/abs1 @key p87/abs2/satz1 @key p87/abs2/z1 @key p87/abs2/z2 @key p87/abs2/z3 @key p87/abs3/satz1 -/
def fixgehalt (g : MGruppe) (fg monate : Nat) : Option Nat :=
  if g ≠ .mbo1 then none
  else
    let paar : Option (Nat × Nat) := match fg with
      | 7 => some (1206250, 1277920)
      | 8 => some (1291260, 1362230)
      | 9 => some (1362230, 1458630)
      | _ => none
    paar.map (fun (a, b) => if monate < 60 then a else b)

example : fixgehalt .mbo1 7 59 = some 1206250 ∧ fixgehalt .mbo1 7 60 = some 1277920 ∧ fixgehalt .mbo1 8 0 = some 1291260 ∧ fixgehalt .mbo1 8 60 = some 1362230 ∧
    fixgehalt .mbo1 9 59 = some 1362230 ∧ fixgehalt .mbo1 9 60 = some 1458630 ∧ fixgehalt .mbo1 6 60 = none ∧ fixgehalt .mzo1 7 60 = none ∧ fixgehalt .mbo2 9 0 = none := by decide

/-- § 87 Abs 3 Z 2: Welche Zeiten zählen für die Vorrückung in das höhere Fixgehalt: Verwendung derselben oder einer höheren Funktionsgruppe, oder eine Verwendung
    im Bundesdienst außerhalb der Besoldungsgruppe, die der Funktionsgruppe oder höher zuzuordnen wäre.
    @key p87/abs3/z1 @key p87/abs3/z2/satz1 @key p87/abs3/z2/lita @key p87/abs3/z2/litb -/
def zeitZaehlt87 (gleicheOderHoehereFunktionsgruppe bundesdienstAusserhalbEntsprechend : Bool) : Bool :=
  gleicheOderHoehereFunktionsgruppe || bundesdienstAusserhalbEntsprechend

example : zeitZaehlt87 true false = true ∧ zeitZaehlt87 false true = true ∧ zeitZaehlt87 false false = false := by decide

/-- § 87 Abs 4: 13,65 % des Fixgehalts gelten als Abgeltung für zeitliche Mehrleistungen (kaufmännisch auf Cent gerundet, **Lesart**).
    @key p87/abs4/satz1 @key p87/abs4/satz2 -/
def zeitanteilFix (fix : Nat) : Nat := rundeKaufm (fix * 1365) 10000

example : zeitanteilFix 1206250 = 164653 ∧ zeitanteilFix 100000 = 13650 := by decide

/-- § 87 Abs 5: Nach Ernennung oder Überleitung von Funktionsgruppe 7 bis 9 (M BO 1) auf eine andere Planstelle kommt keine Ergänzungszulage nach § 12b in Betracht.
    @key p87/abs5 -/
def ergaenzungszulage12bAusgeschlossen (warFunktionsgruppe7bis9 : Bool) : Wertung := if warFunktionsgruppe7bis9 then .ja else .offen

example : ergaenzungszulage12bAusgeschlossen true = .ja ∧ ergaenzungszulage12bAusgeschlossen false = .offen := by decide

/-! ## Abfertigung der Militärpersonen auf Zeit (§ 90) -/

/-- Grund des Ausscheidens (§ 90 Abs 1). -/
inductive Ausscheiden where
  /-- Ablauf der Bestellungsdauer. -/
  | ablauf
  /-- Kündigung durch den Bund nach § 151 Abs 4 Z 1 (gesundheitliche Eignung) oder Z 4 (Bedarfsmangel) BDG. -/
  | kuendigungEignungOderBedarf
  /-- Anderer Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 90 Abs 1: Besteht der Anspruch? `weiteresDienstverhaeltnis`: im Zeitpunkt des Ablaufs ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft.
    `militaerAufZeit`: Militärperson auf Zeit (sonst `.offen`, § 90 gilt nicht).
    @key p90/abs1/satz1 @key p90/abs1/satz2 -/
def abfertigungBesteht (militaerAufZeit weiteresDienstverhaeltnis : Bool) (g : Ausscheiden) : Wertung :=
  if !militaerAufZeit then .offen
  else if g = .anderer || weiteresDienstverhaeltnis then .nein else .ja

example : abfertigungBesteht true false .ablauf = .ja ∧ abfertigungBesteht true false .kuendigungEignungOderBedarf = .ja ∧ abfertigungBesteht true true .ablauf = .nein ∧
    abfertigungBesteht true false .anderer = .nein ∧ abfertigungBesteht false false .ablauf = .offen := by decide

/-- § 90 Abs 2: Das Vielfache des Monatsbezugs nach der Dauer des Dienstverhältnisses in vollendeten Jahren; `none`: unter drei Jahren ist nichts angeführt.
    @key p90/abs2 -/
def abfertigungFaktor (jahre : Nat) : Option Nat :=
  if jahre < 3 then none else if jahre < 6 then some 2 else if jahre < 9 then some 3 else some 4

/-- § 90 Abs 3: Doppelte Höhe, wenn innerhalb von 36 Monaten nach dem Ausscheiden keine Berufsförderung nach dem MilBFG 2004 in Anspruch genommen wird und kein
    aufrechtes Dienstverhältnis zu einer inländischen Gebietskörperschaft besteht.
    @key p90/abs3/satz1 @key p90/abs3/z1 @key p90/abs3/z2 -/
def abfertigungDoppelt (berufsfoerderungGenutzt dienstverhaeltnis : Bool) : Bool := !berufsfoerderungGenutzt && !dienstverhaeltnis

/-- § 90 Abs 1 bis 3: Die Abfertigung in Cent. `monatsbezug`: der für den letzten Monat gebührende Monatsbezug; `nach36Monaten`: das Ergebnis des Abs 3, `none`: die
    36 Monate sind noch offen (dann nur die einfache Höhe). `some 0`: kein Anspruch; `none`: nicht Militärperson auf Zeit oder Dauer unter drei Jahren. -/
def abfertigung (militaerAufZeit weiteresDienstverhaeltnis : Bool) (g : Ausscheiden) (jahre monatsbezug : Nat) (nach36Monaten : Option (Bool × Bool)) : Option Nat :=
  match abfertigungBesteht militaerAufZeit weiteresDienstverhaeltnis g with
  | .offen => none
  | .nein => some 0
  | .ja => (abfertigungFaktor jahre).map (fun f =>
      let einfach := f * monatsbezug
      match nach36Monaten with
      | some (b, d) => if abfertigungDoppelt b d then 2 * einfach else einfach
      | none => einfach)

/-- Befund: Die Abfertigung steigt mit der Dauer: das Zweifache ab drei, das Dreifache ab sechs, das Vierfache ab neun Jahren. -/
theorem gehg_mil_abfertigung_stufen :
    [0, 2, 3, 5, 6, 8, 9, 15].map abfertigungFaktor = [none, none, some 2, some 2, some 3, some 3, some 4, some 4] := by decide

example : abfertigung true false .ablauf 6 300000 none = some 900000 ∧ abfertigung true false .ablauf 6 300000 (some (false, false)) = some 1800000 ∧
    abfertigung true false .ablauf 6 300000 (some (true, false)) = some 900000 ∧ abfertigung true false .ablauf 6 300000 (some (false, true)) = some 900000 ∧
    abfertigung true true .ablauf 6 300000 none = some 0 ∧ abfertigung true false .ablauf 2 300000 none = none ∧ abfertigung false false .ablauf 6 300000 none = none := by decide

/-- § 90 Abs 4: Rückerstattung, wenn innerhalb von sechs Monaten nach Ablauf des befristeten Dienstverhältnisses eine Aufnahme in ein öffentlich-rechtliches Dienstverhältnis
    zu einer inländischen Gebietskörperschaft erfolgt (Fristende: derselbe Monatstag sechs Monate später). Vor dem Ablauf schweigt der Satz (`.offen`).
    @key p90/abs4 -/
def rueckzuerstatten (ablauf aufnahme : Datum) : Wertung :=
  if le aufnahme ablauf then .offen else if le aufnahme (plusMonate ablauf 6) then .ja else .nein

example : rueckzuerstatten ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = .offen ∧ rueckzuerstatten ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = .ja ∧
    rueckzuerstatten ⟨2027, 3, 31⟩ ⟨2027, 9, 30⟩ = .ja ∧ rueckzuerstatten ⟨2027, 3, 31⟩ ⟨2027, 10, 1⟩ = .nein := by decide +kernel

/-- § 90 Abs 5 Satz 2: Der Rückerstattungsanspruch verjährt drei Jahre ab der Aufnahme: letzter Tag, an dem er noch nicht verjährt ist (**Lesart**: der Vortag des
    dritten Jahrestags).
    @key p90/abs5/satz2 -/
def letzterTagVorVerjaehrung (aufnahme : Datum) : Datum := vortag (plusMonate aufnahme 36)

example : letzterTagVorVerjaehrung ⟨2027, 4, 1⟩ = ⟨2030, 3, 31⟩ := by decide +kernel

/-! ## Fixgehalt in der Ausbildung (§ 90a) -/

/-- § 90a Abs 1 und 2: Militärpersonen in der Truppenoffiziers- oder Unteroffiziersausbildung erhalten statt des Gehalts nach §§ 85 oder 89 ein Fixgehalt von 127,28 %
    des vollen Gehalts M ZCh Stufe 1 (Cent, kaufmännisch gerundet). `none`: nicht in dieser Ausbildung.
    @key p90a/abs1 @key p90a/abs2 -/
def ausbildungsFixgehalt (inAusbildung : Bool) : Option Nat :=
  if inAusbildung then (gehalt .mzch 1).map (fun z => rundeKaufm (z * 12728) 10000) else none

example : ausbildungsFixgehalt true = some 312702 ∧ ausbildungsFixgehalt false = none := by decide

/-- § 90a Abs 3: 21,38 % des Fixgehalts gelten als Abgeltung für zeitliche Mehrleistungen.
    @key p90a/abs3/satz1 @key p90a/abs3/satz2 -/
def zeitanteilAusbildung (fix : Nat) : Nat := rundeKaufm (fix * 2138) 10000

example : zeitanteilAusbildung 312702 = 66856 := by decide

/-! ## Truppendienstzulage (§ 98) -/

/-- § 98 Abs 2: Der Monatsbetrag in Cent: Offiziersgruppen 149,1 €, Unteroffiziers- und Chargengruppen 76,5 €. -/
def truppendienstBetrag : MGruppe → Nat
  | .mbo1 | .mbo2 | .mzo1 | .mzo2 | .mzo3 => 14910
  | .mbuo | .mzuo | .mzch => 7650

/-- § 98 Abs 1 bis 3: Die Truppendienstzulage in Cent. `imTruppendienst`: im Truppendienst verwendet; `dienstunfallImTruppendienst`: wegen eines dort erlittenen Dienstunfalls nicht mehr
    dort verwendbar; `militaerpilot`: auf Grund der Ausbildung als Militärpilot für Einsätze befähigt und als Militärpilot verwendet (Erhöhung um das Fünffache von 149,1 €).
    `some 0`: keine Zulage, weil weder verwendet noch wegen Dienstunfalls. Die Erhöhung hängt an der Zulage.
    @key p98/abs1/satz1 @key p98/abs1/z1 @key p98/abs1/z2 @key p98/abs1/s1 @key p98/abs2/satz1 @key p98/abs2/z1 @key p98/abs2/z2 @key p98/abs3 -/
def truppendienstzulage (g : MGruppe) (imTruppendienst dienstunfallImTruppendienst militaerpilot : Bool) : Nat :=
  if imTruppendienst || dienstunfallImTruppendienst then truppendienstBetrag g + (if militaerpilot then 5 * 14910 else 0) else 0

example : truppendienstzulage .mbo1 true false false = 14910 ∧ truppendienstzulage .mzch true false false = 7650 ∧ truppendienstzulage .mbuo false true false = 7650 ∧
    truppendienstzulage .mzo3 false false true = 0 ∧ truppendienstzulage .mbuo true false true = 82200 ∧ truppendienstzulage .mbo2 true false true = 89460 := by decide

/-- Befund: Die Truppendienstzulage der Unteroffiziersgruppe mit Pilotenerhöhung entspricht der der Vertragsbediensteten nach § 85 VBG. -/
example : truppendienstzulage .mbuo true false true = 7650 + 5 * 14910 := by decide

/-! ## Pflegedienstzulage und Chargenzulage (§ 99) -/

/-- § 99 Z 1 und 2: Welcher Gruppe der §§ 123 und 124 entsprechen Militärpersonen mit einschlägiger Verwendung? -/
inductive Sanitaet where
  /-- Z 1: Sanitätsunteroffizier mit Berufsberechtigung zum gehobenen Dienst für Gesundheits- und Krankenpflege (lit a) oder mit der Prüfung mit Fachrichtung
      „Sanitätsdienst“ (lit b). -/
  | unteroffizier (gukBerechtigt pruefung : Bool)
  /-- Z 2: Sanitätscharge mit Berufsberechtigung nach dem MTF-SHD-G (lit a) oder Sanitätsausbildung im Bundesheer (lit b). -/
  | charge (mtfShdBerechtigt ausbildung : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 99 mit § 123 Abs 2: Die Pflegedienstzulage in Cent. Nur für M BUO, M ZUO und M ZCh; `stufe`: Gehaltsstufe. `none`: andere Gruppe oder Stufe 0.
    @key p99/t1/satz1 @key p99/z1/satz1 @key p99/z1/lita @key p99/z1/litb @key p99/z1/s1 @key p99/z2/satz1 @key p99/z2/lita @key p99/z2/litb
    @key p99/z2/s1 @key p99/s1/satz1 @key p99/s1/satz2 -/
def pflegedienstzulage (g : MGruppe) (s : Sanitaet) (einschlaegigVerwendet : Bool) (stufe : Nat) : Option Nat :=
  if g ≠ .mbuo && g ≠ .mzuo && g ≠ .mzch then none
  else if !einschlaegigVerwendet then some 0
  else match s with
    | .unteroffizier guk pruefung => if !(guk || pruefung) then some 0 else if stufe = 0 then none else if stufe ≤ 9 then some 21070 else some 25290
    | .charge mtf ausb => if mtf || ausb then some 8070 else some 0
    | .andere => some 0

example : pflegedienstzulage .mbuo (.unteroffizier true false) true 9 = some 21070 ∧ pflegedienstzulage .mzuo (.unteroffizier false true) true 10 = some 25290 ∧
    pflegedienstzulage .mzch (.charge false true) true 1 = some 8070 ∧ pflegedienstzulage .mzch (.charge true false) true 12 = some 8070 ∧
    pflegedienstzulage .mzch (.charge false false) true 1 = some 0 ∧ pflegedienstzulage .mbuo (.unteroffizier false false) true 1 = some 0 ∧
    pflegedienstzulage .mbuo .andere true 1 = some 0 ∧ pflegedienstzulage .mbuo (.unteroffizier true true) false 1 = some 0 ∧
    pflegedienstzulage .mbo1 (.unteroffizier true true) true 1 = none ∧ pflegedienstzulage .mbuo (.unteroffizier true false) true 0 = none := by decide

/-- Funktionen der Pflegedienst-Chargenzulage (§ 124 Abs 2). -/
inductive Funktion124 where
  | station
  | ober
  | vorsteher
  deriving DecidableEq, Repr

/-- § 99 mit § 124: Die Pflegedienst-Chargenzulage in Cent; setzt eine Berechtigung nach § 1 Z 1 GuKG und die Ausübung der Funktion voraus. `none`: andere
    Verwendungsgruppe.
    @key p99/t1/satz1 -/
def chargenzulage (g : MGruppe) (gukBerechtigt : Bool) (funktion : Option Funktion124) : Option Nat :=
  if g ≠ .mbuo && g ≠ .mzuo && g ≠ .mzch then none
  else if !gukBerechtigt then some 0
  else match funktion with
    | none => some 0
    | some .station => some 31360
    | some .ober => some 40430
    | some .vorsteher => some 49270

example : chargenzulage .mbuo true (some .station) = some 31360 ∧ chargenzulage .mzuo true (some .ober) = some 40430 ∧
    chargenzulage .mzch true (some .vorsteher) = some 49270 ∧ chargenzulage .mbuo true none = some 0 ∧ chargenzulage .mbuo false (some .station) = some 0 ∧
    chargenzulage .mbo2 true (some .station) = none := by decide

/-! ## Krankenpflegeverwendung (§ 100) -/

/-- § 100 Abs 1 und 3: Anspruchsvoraussetzungen: M BUO, M ZUO oder M ZCh, Erfordernisse des § 231a Abs 1 Z 1 und 2 BDG erfüllt, und eine Verwendung nach Abs 3
    (Z 1 medizinisch-technischer Dienst oder Fachdienst, Z 2 Tätigkeit in einer dort genannten Einrichtung).
    @key p100/abs1/satz1 @key p100/abs1/satz2 @key p100/abs3/satz1 @key p100/abs3/z1 @key p100/abs3/z2 -/
def berechtigt100 (g : MGruppe) (erfordernisse231a medTechTaetigkeit inGenannterEinrichtung : Bool) : Bool :=
  (g == .mbuo || g == .mzuo || g == .mzch) && erfordernisse231a && (medTechTaetigkeit || inGenannterEinrichtung)

example : berechtigt100 .mbuo true true false = true ∧ berechtigt100 .mzch true false true = true ∧ berechtigt100 .mzuo true false false = false ∧
    berechtigt100 .mbuo false true true = false ∧ berechtigt100 .mbo2 true true true = false := by decide

/-- § 100 Abs 5 Z 1: Die eigenen Bezüge in Cent (Gehalt plus Zulagen). -/
structure Eigene where
  gehalt : Nat
  dienstalterszulage : Nat
  pflegedienstzulage : Nat
  chargenzulage : Nat
  verwendungszulage : Nat
  funktionszulage : Nat
  truppendienstzulage : Nat
  teuerungszulagen : Nat

/-- § 100 Abs 5 Z 2: Der Vergleichsbezug des Beamten des Krankenpflegedienstes mit gleich langer Gesamtdienstzeit in der vergleichbaren Verwendungsgruppe. -/
structure Vergleich where
  gehalt : Nat
  dienstalterszulage : Nat
  chargenzulage : Nat
  teuerungszulagen : Nat

/-- § 100 Abs 5 Z 1. @key p100/abs5/satz1 @key p100/abs5/z1 -/
def eigeneSumme (e : Eigene) : Nat :=
  e.gehalt + e.dienstalterszulage + e.pflegedienstzulage + e.chargenzulage + e.verwendungszulage + e.funktionszulage + e.truppendienstzulage + e.teuerungszulagen

/-- § 100 Abs 5 Z 2. @key p100/abs5/z2 -/
def vergleichSumme (v : Vergleich) : Nat := v.gehalt + v.dienstalterszulage + v.chargenzulage + v.teuerungszulagen

/-- § 100 Abs 4: Ergänzungszulage in Cent auf den höheren Vergleichsbezug; `none`: kein Anspruch (`berechtigt100` verneint).
    @key p100/abs4 -/
def ergaenzungszulage100 (berechtigt : Bool) (e : Eigene) (v : Vergleich) : Option Nat :=
  if berechtigt then some (vergleichSumme v - eigeneSumme e) else none

/-- § 100 Abs 6 und 7: Die Vergütung nach § 112 in Cent, vermindert um 116,7 % des Betrags, um den der eigene Bezug den Vergleichsbezug übersteigt.
    @key p100/abs6 @key p100/abs7 -/
def verguetung100 (voll : Nat) (e : Eigene) (v : Vergleich) : Nat :=
  rundeKaufm (voll * 1000 - (eigeneSumme e - vergleichSumme v) * 1167) 1000

def eigeneMuster : Eigene := ⟨300000, 1000, 2000, 3000, 4000, 5000, 7650, 0⟩
def vergleichMuster : Vergleich := ⟨340000, 500, 600, 700⟩

example : eigeneSumme eigeneMuster = 322650 ∧ vergleichSumme vergleichMuster = 341800 ∧
    ergaenzungszulage100 true eigeneMuster vergleichMuster = some 19150 ∧ ergaenzungszulage100 false eigeneMuster vergleichMuster = none ∧
    ergaenzungszulage100 true eigeneMuster ⟨300000, 0, 0, 0⟩ = some 0 ∧ eigeneSumme ⟨1, 2, 4, 8, 16, 32, 64, 128⟩ = 255 ∧ vergleichSumme ⟨1, 2, 4, 8⟩ = 15 ∧
    verguetung100 30000 eigeneMuster vergleichMuster = 30000 ∧ verguetung100 30000 { eigeneMuster with gehalt := 329150 } vergleichMuster = 18330 ∧
    verguetung100 30000 { eigeneMuster with gehalt := 600000 } vergleichMuster = 0 := by decide

/-! ## Militärluftfahrttechnischer Dienst (§ 101) -/

/-- Verwendungen nach § 101 Abs 2. -/
inductive Luftfahrt where
  /-- Z 1 mit § 40b Abs 2 Z 1: Assistenzdienst ohne bzw. mit einschlägiger Berufsausbildung. -/
  | assistenz (mitBerufsausbildung : Bool)
  | wart
  | wartErsteKlasse
  | pruefUndWerkmeister
  /-- Z 5 oder 6: leitender Dienst. -/
  | leitend
  deriving DecidableEq, Repr

/-- § 101 Abs 1 und 2: Die Vergütung in Cent. `berechtigt`: nach der Militärluftfahrt-Personalverordnung 2012; `aufArbeitsplatz`: Tätigkeit auf einem Arbeitsplatz dieses
    Dienstes tatsächlich ausgeübt. `some 0`: eine Voraussetzung fehlt; `none`: für die Verwendungsgruppe ist beim leitenden Dienst nichts angeführt.
    @key p101/abs1/satz1 @key p101/abs1/z1 @key p101/abs1/z2 @key p101/abs2/satz1 @key p101/abs2/z1 @key p101/abs2/z2 @key p101/abs2/z3
    @key p101/abs2/z4 @key p101/abs2/z5 @key p101/abs2/z6 -/
def verguetung101 (g : MGruppe) (berechtigt aufArbeitsplatz : Bool) (v : Luftfahrt) : Option Nat :=
  if !(berechtigt && aufArbeitsplatz) then some 0
  else match v with
    | .assistenz mit => some (if mit then 3040 else 1580)
    | .wart => some 10560
    | .wartErsteKlasse => some 28600
    | .pruefUndWerkmeister => some 45220
    | .leitend => match g with
      | .mbo2 | .mzo2 | .mzo3 => some 34690
      | .mbo1 | .mzo1 => some 25710
      | _ => none

example : verguetung101 .mbuo true true (.assistenz false) = some 1580 ∧ verguetung101 .mbuo true true (.assistenz true) = some 3040 ∧
    verguetung101 .mzuo true true .wart = some 10560 ∧ verguetung101 .mbuo true true .wartErsteKlasse = some 28600 ∧
    verguetung101 .mbuo true true .pruefUndWerkmeister = some 45220 ∧ verguetung101 .mbo2 true true .leitend = some 34690 ∧
    verguetung101 .mzo3 true true .leitend = some 34690 ∧ verguetung101 .mzo1 true true .leitend = some 25710 ∧ verguetung101 .mzch true true .leitend = none ∧
    verguetung101 .mbuo false true .wart = some 0 ∧ verguetung101 .mbuo true false .wart = some 0 := by decide

/-! ## Vergütung für Kräfte für internationale Operationen (§ 101a) -/

/-- § 101a Abs 5: 183,6 € (M BO 1, M BO 2, M BUO), 366,9 € (M ZO 1 bis M ZCh). -/
def kioBetrag (g : MGruppe) : Nat := if berufsmilitaerperson g then 18360 else 36690

/-- Gründe, die Vergütung nach § 101a Abs 7 einzustellen. -/
inductive Einstellung where
  | keine
  /-- Z 1: Bezug der Auslandszulage nach § 1 Abs 1 Z 1 AZHG. -/
  | auslandszulage
  /-- Z 2: mehr als einmonatige krankheitsbedingte Abwesenheit, nicht nach Dienstunfall. -/
  | krankLaengerAlsEinMonat
  /-- Z 3: Entfall der Bezüge. -/
  | entfallDerBezuege
  deriving DecidableEq, Repr

/-- § 101a Abs 2, 3 Satz 2, 5 und 7: Die monatliche Vergütung in Cent. `meldungAngenommen`: freiwillige schriftliche Meldung zur Auslandseinsatzbereitschaft angenommen;
    `organisationseinheit`: Verwendung in einer festgelegten Einheit (Abs 1). `some 0`: derzeit kein Anspruch.
    @key p101a/abs2/satz1 @key p101a/abs2/z1 @key p101a/abs2/z2 @key p101a/abs2/s1 @key p101a/abs3/satz2 @key p101a/abs5 @key p101a/abs7/satz1
    @key p101a/abs7/z1 @key p101a/abs7/z2 @key p101a/abs7/z3 -/
def kioVerguetung (g : MGruppe) (meldungAngenommen organisationseinheit : Bool) (e : Einstellung) : Nat :=
  if meldungAngenommen && organisationseinheit && e == .keine then kioBetrag g else 0

example : kioVerguetung .mbo1 true true .keine = 18360 ∧ kioVerguetung .mbuo true true .keine = 18360 ∧ kioVerguetung .mzch true true .keine = 36690 ∧
    kioVerguetung .mzo1 true true .keine = 36690 ∧ kioVerguetung .mzch false true .keine = 0 ∧ kioVerguetung .mzch true false .keine = 0 ∧
    kioVerguetung .mzch true true .auslandszulage = 0 ∧ kioVerguetung .mzch true true .krankLaengerAlsEinMonat = 0 ∧ kioVerguetung .mzch true true .entfallDerBezuege = 0 := by decide

/-- § 101a Abs 4 Satz 2: Eine Weiterverpflichtung gilt als angenommen, wenn sie nicht binnen vier Wochen (28 Tage ab Zugang) abgelehnt wird. `ablehnung`: Tag der
    Ablehnung, `none`: noch keine. `.offen`, solange die Frist läuft.
    @key p101a/abs4/satz1 @key p101a/abs4/satz2 -/
def weiterverpflichtungAngenommen (zugang stichtag : Datum) (ablehnung : Option Datum) : Wertung :=
  let fristende := toTag zugang + 28
  match ablehnung with
  | some a => if decide (toTag a ≤ fristende) then .nein else .ja
  | none => if decide (fristende < toTag stichtag) then .ja else .offen

example : weiterverpflichtungAngenommen ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ none = .offen ∧ weiterverpflichtungAngenommen ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ none = .ja ∧
    weiterverpflichtungAngenommen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 29⟩) = .nein ∧ weiterverpflichtungAngenommen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 30⟩) = .ja := by decide +kernel

/-- Gründe, aus denen die Auslandseinsatzbereitschaft vorzeitig endet (§ 101a Abs 8). -/
inductive Ende where
  /-- Z 1: Ablehnung eines Einsatzes durch die zu entsendende Militärperson. -/
  | einsatzAbgelehnt
  /-- Z 2: mangelnde Eignung, mit oder ohne Dienstunfall als Ursache. -/
  | mangelndeEignung (dienstunfall : Bool)
  /-- Z 3: kein militärischer Bedarf (Abs 10). -/
  | keinBedarf
  deriving DecidableEq, Repr

/-- § 101a Abs 10: Kein militärischer Bedarf: Einheit nicht mehr festgelegt, oder an bestimmten Funktionen oder Verwendungen kein Bedarf mehr.
    @key p101a/abs10/satz1 @key p101a/abs10/z1 @key p101a/abs10/z2 -/
def keinBedarf (einheitNichtMehrFestgelegt funktionOhneBedarf : Bool) : Bool := einheitNichtMehrFestgelegt || funktionOhneBedarf

/-- § 101a Abs 8, 11 und 11a: Verliert die Militärperson die Vergütung, ohne jeden Einsatz zur Gänze (Abs 11 Z 1), sonst ab dem Ende des letzten Auslandseinsatzes (Z 2)? Nur bei Ende nach Abs 8 Z 1 oder 2, wenn während der
    Bereitschaft nicht Einsätze von insgesamt mindestens sechs Monaten geleistet wurden (`einsatzMonate`); nicht bei Eignungsmangel wegen Dienstunfalls.
    @key p101a/abs8/satz1 @key p101a/abs8/z1 @key p101a/abs8/z2 @key p101a/abs8/z3 @key p101a/abs11/satz1 @key p101a/abs11/z1 @key p101a/abs11/z2
    @key p101a/abs11/s1 @key p101a/abs11a -/
def verlustNachEnde (e : Ende) (einsatzMonate : Nat) : Bool :=
  match e with
  | .keinBedarf => false
  | .mangelndeEignung true => false
  | .einsatzAbgelehnt | .mangelndeEignung false => decide (einsatzMonate < 6)

example : keinBedarf true false = true ∧ keinBedarf false true = true ∧ keinBedarf false false = false ∧ verlustNachEnde .einsatzAbgelehnt 0 = true ∧
    verlustNachEnde .einsatzAbgelehnt 5 = true ∧ verlustNachEnde .einsatzAbgelehnt 6 = false ∧ verlustNachEnde (.mangelndeEignung false) 5 = true ∧
    verlustNachEnde (.mangelndeEignung true) 0 = false ∧ verlustNachEnde .keinBedarf 0 = false := by decide

/-- § 101a Abs 6 Satz 2 und 3: Eine Änderung der Höhe wirkt ab dem folgenden Monatsersten; bei nicht vollem Kalendermonat ist nur der verhältnismäßige Teil zu zahlen
    (Abs 6 Satz 1: Auszahlung am Ende der Bereitschaft).
    @key p101a/abs6/satz1 @key p101a/abs6/satz2 @key p101a/abs6/satz3 -/
def kioTeil (monatsbetrag tage tageDesMonats : Nat) : Nat := GehG.Abgeltungen.anteilFuerTage monatsbetrag tage tageDesMonats

example : kioTeil 36690 15 30 = 18345 := by decide

end AustrianLawLean.GehG.MilitaerGehalt
