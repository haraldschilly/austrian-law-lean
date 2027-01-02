import AustrianLawLean.GehG.Funktionszulage
import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.GehG.Einstufung

/-!
# GehG 1956 §§ 117 bis 117e: Beamtinnen und Beamte der Fernmeldebehörde

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 117 (`NOR12111228`), § 117a (`NOR40274422`), § 117b (`NOR40274423`), § 117c (`NOR40274424`), § 117d (`NOR40230292`), § 117e (`NOR40274425`).

Personenkreis: Beamtinnen und Beamte des Bundes in der Fernmeldebehörde (Besoldungsgruppe der Beamten der Fernmeldebehörde, Verwendungsgruppen PF 1 bis PF 6); § 117 die Überleitung in die Besoldungsgruppe des Post- und Fernmeldewesens. Nicht Vertragsbedienstete, nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 117 GehG** (`p117/t1/satz2`): „§ 12b Abs. 3 ist mit der Maßgabe anzuwenden, daß auch eine allfällige Verwendungszulage und eine allfällige Dienstzulage nach § 105 bei der Ermittlung der Ergänzungszulage dem Gehalt zuzurechnen sind.“
* **§ 117b Abs 1 GehG** (`p117b/abs1/satz5`): „Die Dienstalterszulage gebührt jedenfalls ab dem neunten Jahr nach Erreichen der letzten Gehaltsstufe.“
* **§ 117c Abs 2 GehG** (`p117c/abs2/satz1`): „Durch die für die Verwendungsgruppe PF 1 und für die Funktionsgruppe S der Verwendungsgruppe PF 2 vorgesehene Funktionszulage gelten alle Mehrleistungen des Beamten in zeitlicher und mengenmäßiger Hinsicht als abgegolten.“
* **§ 117d Abs 1 GehG** (`p117d/abs1/satz2`): „Hat der Beamte bereits Anspruch auf eine Funktionszulage, so gebührt die Funktionsabgeltung nur in dem diese Funktionszulage übersteigenden Ausmaß.“
* **§ 117e Abs 3 GehG** (`p117e/abs3/satz2`): „Die Verwendungsabgeltung vermindert sich um die Hälfte der Funktionszulage und einer allfällig gebührenden Verwendungszulage, die der Beamtin oder dem Beamten gebührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 105 Abs 2 (Zulagenstufen), § 12b Abs 3, BDG § 249b und § 249d. § 107 (auf den § 117 Satz 1 verweist) steht im RIS-Bestand des Gehaltsgesetzes nicht.

## Rechtsprechung

Abgefragt: VwGH (Rechtssätze) zu § 117e, 0 Treffer. Die übrigen Paragrafen dieses Moduls sind nicht abgefragt.

## Spannungen

* **§ 117 Satz 1, „die sich aus der Anwendung des § 107 ergibt“.** § 107 steht nicht mehr im Gesetz; die besoldungsrechtliche Stellung nach der Überleitung wird daher nicht berechnet.
* **§ 117c Abs 1 und Abs 2.** Abs 2 nennt die „Funktionsgruppe S der Verwendungsgruppe PF 2“; die Tabelle des Abs 1 enthält nur eine Zeile S, die nach ihrer Anordnung und nach BDG § 249d zur Verwendungsgruppe PF 1 gehört. Für PF 2 S ist kein Betrag angeführt.
* **§ 117e Abs 1b, „bei einer dauernden Verwendung in der Verwendungsgruppe PF 2“.** Gerechnet für einen Arbeitsplatz der Verwendungsgruppe PF 2. Wer in PF 2 ernannt ist und auf einem Arbeitsplatz PF 1 verwendet wird, könnte nach dem Wortlaut auch gemeint sein; ist die eigene Funktionszulage höher, bleibt der Betrag offen (wie § 106 Abs 1b).
* **§ 117e Abs 3 Satz 1, „ohne in die betreffende Funktionsgruppe ernannt zu sein“.** Abs 1 knüpft an die Verwendungsgruppe an; das Modell stellt auf die nicht dauernde Verwendung ab.

## Annahmen

* § 117b: Die außerordentliche Vorrückung besteht neben der Dienstalterszulage; andernfalls wäre die kleine Dienstalterszulage in PF 1 (104 €) niedriger als die große außerordentliche Vorrückung (275,80 €) davor. „große“ ersetzt jeweils „kleine“.
* § 117e Abs 2: Die Zwischenbeträge werden aus derselben Tabelle genommen wie der Grundbetrag (Abs 1 oder 1a).
* Der Anteil je Kalendertag (§ 117d Abs 4, § 117e Abs 5) wird nach den Tagen des Monats bemessen (Lesart, wie `GehG.Abgeltungen.anteilFuerTage`).

## Nicht modelliert

@nicht-modelliert p117/t1/satz1: die besoldungsrechtliche Stellung ergibt sich nach § 107, der nicht mehr im Gesetz steht; Folge: keine Berechnung
@nicht-modelliert p117b/abs3: Anwendung der §§ 8 und 10; die Monate sind als wirksame Zeit Eingabe, Vorrückung und Hemmung rechnet `GehG.Einstufung`

## Mutationsprüfung

Lauf mit `tools/mutiere.py`; für die Überlebenden sind Beispiele ergänzt (Zeilensummen der Beträge, Tabellenlängen, Grenzfälle). Ein Mutant bleibt
und ist gleichwertig zum Original: das Streichen von PF 1 in `dazwischen` (PF 1 hat den höchsten Rang und liegt nie unter dem Arbeitsplatz).
`zeitlicheAbgeltung117c` und `mehrleistungenAbgegolten117d` haben keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 117 bis 117e GehG 1956 (Fernmeldebehörde: Gehalt, Zulagen, Abgeltungen) | `gehg_funktionsabgeltung117d_nur_unterschied`, `gehg_verwendungszulage117e_ohne_hoeheren_platz`

namespace AustrianLawLean.GehG.Fernmeldebehoerde

open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open GehG.Bezuege (rundeKaufm)
open GehG.Abgeltungen (mindestdauer)

/-- Verwendungsgruppen der Fernmeldebehörde. -/
inductive VG where
  | pf6 | pf5 | pf4 | pf3 | pf2 | pf1
  deriving DecidableEq, Repr

/-- Rang: PF 6 = 1 bis PF 1 = 6 (höher ist besser). -/
def rang : VG → Nat
  | .pf6 => 1 | .pf5 => 2 | .pf4 => 3 | .pf3 => 4 | .pf2 => 5 | .pf1 => 6

example : [VG.pf6, .pf5, .pf4, .pf3, .pf2, .pf1].map rang = [1, 2, 3, 4, 5, 6] := by decide

/-! ## Überleitung (§ 117) -/

/-- § 117 Satz 2: Bei der Ermittlung der Ergänzungszulage nach § 12b Abs 3 sind dem Gehalt zuzurechnen: die ruhegenussfähigen Zulagen und, nach
    der Maßgabe dieses Satzes, auch Verwendungszulage und Dienstzulage nach § 105 (Cent). `none`: nicht nach § 249 BDG übergeleitet.
    @key p117/t1/satz2 -/
def zurechnung117 (uebergeleitet249 : Bool) (ruhegenussfaehigeZulagen verwendungszulage dienstzulage105 : Nat) : Option Nat :=
  if uebergeleitet249 then some (ruhegenussfaehigeZulagen + verwendungszulage + dienstzulage105) else none

example : zurechnung117 true 1000 2000 4000 = some 7000 ∧ zurechnung117 false 1000 2000 4000 = none := by decide

/-! ## Anwendungsbereich und Gehalt (§ 117a) -/

/-- Wo jemand verwendet wird. -/
inductive Behoerde where
  | zentralstelle
  | fernmeldebuero
  /-- Keine Verwendung bei der Fernmeldebehörde. -/
  | andere
  deriving DecidableEq, Repr

/-- § 117a Abs 1: Gilt der Abschnitt? Fernmeldebehörde sind die Verwendungen bei ihr in der Zentralstelle und im nachgeordneten Fernmeldebüro.
    @key p117a/abs1/satz1 @key p117a/abs1/satz2 -/
def anwendbar117a : Behoerde → Bool
  | .zentralstelle | .fernmeldebuero => true
  | .andere => false

example : anwendbar117a .zentralstelle = true ∧ anwendbar117a .fernmeldebuero = true ∧ anwendbar117a .andere = false := by decide

/-- § 117a Abs 2: Gehalt in Cent je Gehaltsstufe 1, 2, …; PF 1 endet mit Stufe 14. -/
def gehaltstabelle : VG → List Nat
  | .pf6 => [244920, 247200, 250230, 253950, 258420, 263640, 269520, 276350, 283930, 292310, 301860, 312750, 324370, 336970, 350330, 364220, 371520]
  | .pf5 => [244920, 251860, 258420, 259590, 262090, 266000, 271250, 277900, 285760, 295050, 306600, 319910, 334680, 351010, 368500, 387440, 397190]
  | .pf4 => [271250, 276480, 282740, 289960, 297980, 307900, 318770, 330370, 343130, 356470, 370810, 386010, 402050, 419130, 437170, 455970, 460830]
  | .pf3 => [271250, 276480, 282880, 290350, 299130, 309890, 321770, 334830, 348860, 364220, 380850, 398460, 417240, 437170, 458410, 480780, 486510]
  | .pf2 => [271250, 276480, 282880, 294790, 305730, 317040, 329530, 343720, 359360, 376250, 394750, 414670, 436180, 459120, 483770, 510000, 516750]
  | .pf1 => [334990, 351330, 368500, 386710, 405670, 425720, 446500, 468460, 491230, 515010, 539670, 565340, 591880, 612200]

/-- § 117a Abs 2: Gehalt in der Stufe `stufe` (ab 1); `none`: für die Stufe kein Betrag.
    @key p117a/abs2 -/
def gehalt (g : VG) (stufe : Nat) : Option Nat := if stufe = 0 then none else (gehaltstabelle g)[stufe - 1]?

example : gehalt .pf6 1 = some 244920 ∧ gehalt .pf6 17 = some 371520 ∧ gehalt .pf1 14 = some 612200 ∧ gehalt .pf1 15 = none ∧
    gehalt .pf2 10 = some 376250 ∧ gehalt .pf3 0 = none ∧ gehalt .pf4 18 = none := by decide

example : (gehaltstabelle .pf6).sum = 5002490 ∧ (gehaltstabelle .pf5).sum = 5138170 ∧ (gehaltstabelle .pf4).sum = 6007020 ∧
    (gehaltstabelle .pf3).sum = 6159080 ∧ (gehaltstabelle .pf2).sum = 6372270 ∧ (gehaltstabelle .pf1).sum = 6503210 := by decide

/-! ## Außerordentliche Vorrückung und Dienstalterszulage (§ 117b) -/

/-- § 117b Abs 2: (kleine AVO, große AVO, kleine Daz, große Daz) in Cent. -/
def betraege117b : VG → Nat × Nat × Nat × Nat
  | .pf6 => (7240, 14440, 10980, 21820)
  | .pf5 => (10090, 19920, 14910, 29900)
  | .pf4 => (14440, 19350, 21670, 28900)
  | .pf3 => (17340, 22950, 26000, 34690)
  | .pf2 => (20060, 26860, 30190, 40160)
  | .pf1 => (6800, 27580, 10400, 41200)

/-- § 117b Abs 1 Satz 1 und 2: Außerordentliche Vorrückung in Cent nach `monate` (wirksam nach §§ 8 und 10) in der höchsten Gehaltsstufe:
    ab 24 Monaten die kleine, ab 48 Monaten die große.
    @key p117b/abs1/satz1 @key p117b/abs1/satz2 @key p117b/abs2 -/
def aussergewoehnlicheVorrueckung (g : VG) (monate : Nat) : Nat :=
  if 48 ≤ monate then (betraege117b g).2.1 else if 24 ≤ monate then (betraege117b g).1 else 0

example : aussergewoehnlicheVorrueckung .pf6 23 = 0 ∧ aussergewoehnlicheVorrueckung .pf6 24 = 7240 ∧
    aussergewoehnlicheVorrueckung .pf6 47 = 7240 ∧ aussergewoehnlicheVorrueckung .pf6 48 = 14440 ∧
    aussergewoehnlicheVorrueckung .pf1 30 = 6800 ∧ aussergewoehnlicheVorrueckung .pf1 50 = 27580 ∧
    aussergewoehnlicheVorrueckung .pf5 24 = 10090 ∧ aussergewoehnlicheVorrueckung .pf4 48 = 19350 ∧
    aussergewoehnlicheVorrueckung .pf3 24 = 17340 ∧ aussergewoehnlicheVorrueckung .pf2 48 = 26860 ∧
    aussergewoehnlicheVorrueckung .pf2 24 = 20060 ∧ aussergewoehnlicheVorrueckung .pf4 24 = 14440 ∧
    aussergewoehnlicheVorrueckung .pf3 48 = 22950 ∧ aussergewoehnlicheVorrueckung .pf5 48 = 19920 := by decide

example : [VG.pf6, .pf5, .pf4, .pf3, .pf2, .pf1].map (fun g => (betraege117b g).1 + (betraege117b g).2.1 + (betraege117b g).2.2.1 +
    (betraege117b g).2.2.2) = [54480, 74820, 84360, 100980, 117270, 85980] := by decide

/-- § 117b Abs 1 Satz 3 bis 5: Dienstalterszulage in Cent. `monate`: wirksame Zeit in der höchsten Gehaltsstufe; `anspruchAvo`: Monate mit Anspruch auf
    die außerordentliche Vorrückung. Kleine ab 48, große ab 72 Monaten Anspruch; „jedenfalls“ ab dem neunten Jahr (96 Monate), dann ist die Höhe
    ohne den Vierjahresanspruch offen (`none`). `none` auch bei mehr Anspruchsmonaten als Monaten.
    @key p117b/abs1/satz3 @key p117b/abs1/satz4 @key p117b/abs1/satz5 -/
def dienstalterszulage117b (g : VG) (monate anspruchAvo : Nat) : Option Nat :=
  if monate < anspruchAvo then none
  else if 72 ≤ anspruchAvo then some (betraege117b g).2.2.2
  else if 48 ≤ anspruchAvo then some (betraege117b g).2.2.1
  else if 96 ≤ monate then none
  else some 0

example : dienstalterszulage117b .pf6 71 47 = some 0 ∧ dienstalterszulage117b .pf6 72 48 = some 10980 ∧
    dienstalterszulage117b .pf6 95 71 = some 10980 ∧ dienstalterszulage117b .pf6 96 72 = some 21820 ∧
    dienstalterszulage117b .pf1 95 47 = some 0 ∧ dienstalterszulage117b .pf1 96 47 = none ∧
    dienstalterszulage117b .pf2 100 72 = some 40160 ∧ dienstalterszulage117b .pf2 40 41 = none ∧
    dienstalterszulage117b .pf5 80 50 = some 14910 ∧ dienstalterszulage117b .pf3 100 80 = some 34690 := by decide

example : dienstalterszulage117b .pf6 72 72 = some 21820 := by decide

/-! ## Funktionszulage (§ 117c) -/

/-- Funktionsgruppen der Tabelle des § 117c Abs 1. -/
inductive FG where
  | s | eins | einsB | zwei | zweiB | drei | dreiB
  deriving DecidableEq, Repr

/-- § 117c Abs 1: Funktionszulage in Cent je Verwendungsgruppe, Funktionsgruppe und Zulagenstufe 1 bis 3; `none`: kein Betrag angeführt.
    @key p117c/abs1/satz2 -/
def zulageTabelle117c (g : VG) (f : FG) (stufe : Nat) : Option Nat :=
  let zeile : Option (List Nat) := match g, f with
    | .pf1, .s => some [182430, 348150, 557190]
    | .pf1, .zwei => some [120470, 160650, 321290]
    | .pf1, .drei => some [110520, 150660, 200790]
    | .pf2, .eins => some [106740, 149520, 181580]
    | .pf2, .einsB => some [21380, 96050, 181580]
    | .pf2, .zwei => some [42750, 96050, 128130]
    | .pf2, .zweiB => some [15040, 42750, 128130]
    | .pf2, .drei => some [21380, 42750, 85540]
    | .pf2, .dreiB => some [15040, 42750, 85540]
    | .pf3, .zwei => some [15040, 29900, 44900]
    | _, _ => none
  zeile.bind (fun z => if stufe = 0 then none else z[stufe - 1]?)

example : zulageTabelle117c .pf1 .s 1 = some 182430 ∧ zulageTabelle117c .pf1 .zwei 3 = some 321290 ∧ zulageTabelle117c .pf1 .drei 2 = some 150660 ∧
    zulageTabelle117c .pf2 .eins 1 = some 106740 ∧ zulageTabelle117c .pf2 .einsB 2 = some 96050 ∧ zulageTabelle117c .pf2 .zwei 3 = some 128130 ∧
    zulageTabelle117c .pf2 .zweiB 1 = some 15040 ∧ zulageTabelle117c .pf2 .drei 3 = some 85540 ∧ zulageTabelle117c .pf2 .dreiB 2 = some 42750 ∧
    zulageTabelle117c .pf3 .zwei 2 = some 29900 ∧ zulageTabelle117c .pf2 .s 1 = none ∧ zulageTabelle117c .pf1 .eins 1 = none ∧
    zulageTabelle117c .pf4 .zwei 1 = none ∧ zulageTabelle117c .pf1 .s 0 = none ∧ zulageTabelle117c .pf1 .s 4 = none := by decide

example : [(VG.pf1, FG.s), (.pf1, .zwei), (.pf1, .drei), (.pf2, .eins), (.pf2, .einsB), (.pf2, .zwei), (.pf2, .zweiB), (.pf2, .drei),
    (.pf2, .dreiB), (.pf3, .zwei)].map (fun p => (zulageTabelle117c p.1 p.2 1).getD 0 + (zulageTabelle117c p.1 p.2 2).getD 0 +
    (zulageTabelle117c p.1 p.2 3).getD 0) = [1087770, 602410, 461970, 437840, 299010, 266930, 185920, 149670, 143330, 89840] := by decide

/-- § 117c Abs 1 letzter Satz mit § 105 Abs 2: Zulagenstufe nach dem Besoldungsdienstalter in Monaten. PF 1 ab 13 Jahren 6 Monaten Stufe 2, ab 21
    Jahren 6 Monaten Stufe 3; PF 2 und PF 3 ab 18 Jahren 6 Monaten und 26 Jahren 6 Monaten.
    @key p117c/abs1/satz1 -/
def zulagenstufe117c (g : VG) (bdaMonate : Nat) : Nat :=
  let (z2, z3) : Nat × Nat := if g = .pf1 then (162, 258) else (222, 318)
  if z3 ≤ bdaMonate then 3 else if z2 ≤ bdaMonate then 2 else 1

example : zulagenstufe117c .pf1 161 = 1 ∧ zulagenstufe117c .pf1 162 = 2 ∧ zulagenstufe117c .pf1 257 = 2 ∧ zulagenstufe117c .pf1 258 = 3 ∧
    zulagenstufe117c .pf2 221 = 1 ∧ zulagenstufe117c .pf2 222 = 2 ∧ zulagenstufe117c .pf3 317 = 2 ∧ zulagenstufe117c .pf3 318 = 3 := by decide

/-- § 117c Abs 1 und 4: Funktionszulage in Cent. `dauernd`: dauernd mit der Verwendung betraut; `zugeordnet`: Verwendungsgruppe, der die ausgeübte
    Verwendung zugeordnet ist. `some 0`: nicht dauernd oder Verwendung einer niedrigeren Verwendungsgruppe (Abs 4); `none`: kein Betrag angeführt.
    @key p117c/abs1/satz1 @key p117c/abs4 -/
def funktionszulage117c (ernannt zugeordnet : VG) (dauernd : Bool) (f : FG) (bdaMonate : Nat) : Option Nat :=
  if !dauernd || rang zugeordnet < rang ernannt then some 0
  else zulageTabelle117c zugeordnet f (zulagenstufe117c zugeordnet bdaMonate)

example : funktionszulage117c .pf2 .pf2 true .eins 0 = some 106740 ∧ funktionszulage117c .pf2 .pf2 false .eins 0 = some 0 ∧
    funktionszulage117c .pf1 .pf2 true .eins 0 = some 0 ∧ funktionszulage117c .pf2 .pf1 true .zwei 0 = some 120470 ∧
    funktionszulage117c .pf2 .pf2 true .s 0 = none := by decide

/-- § 117c Abs 3 und 4: Funktionszulage der Sachbearbeitung in der Abteilung Technik im Fernmeldebüro bei dauernder Ausübung: 128,60 €; nicht, wenn die
    Verwendung einer niedrigeren Verwendungsgruppe zugeordnet ist als der ernannten (`niedrigereVG`).
    @key p117c/abs3 -/
def zulageTechnik117c (abteilungTechnikSachbearbeitung dauernd niedrigereVG : Bool) : Nat :=
  if abteilungTechnikSachbearbeitung && dauernd && !niedrigereVG then 12860 else 0

example : zulageTechnik117c true true false = 12860 ∧ zulageTechnik117c true false false = 0 ∧ zulageTechnik117c false true false = 0 ∧
    zulageTechnik117c true true true = 0 := by decide

/-- § 117c Abs 2 Satz 1: Sind durch die Funktionszulage alle Mehrleistungen abgegolten? PF 1 und Funktionsgruppe S in PF 2; sonst `offen`.
    @key p117c/abs2/satz1 -/
def mehrleistungenAbgegolten117c (g : VG) (f : FG) : Wertung := if g = .pf1 || (g = .pf2 && f = .s) then .ja else .offen

example : mehrleistungenAbgegolten117c .pf1 .drei = .ja ∧ mehrleistungenAbgegolten117c .pf2 .s = .ja ∧
    mehrleistungenAbgegolten117c .pf2 .eins = .offen ∧ mehrleistungenAbgegolten117c .pf3 .s = .offen := by decide

/-- § 117c Abs 2 Satz 2: 30,89 % der Funktionszulage gelten als Abgeltung zeitlicher Mehrleistungen (Cent).
    @key p117c/abs2/satz2 -/
def zeitlicheAbgeltung117c (zulage : Nat) : Nat := GehG.Funktionszulage.zeitlicheAbgeltung zulage

example : zeitlicheAbgeltung117c 557190 = 172116 ∧ zeitlicheAbgeltung117c 0 = 0 := by decide

/-! ## Funktionsabgeltung (§ 117d) -/

/-- § 117d Abs 1 bis 3: Funktionsabgeltung in Cent bei vorübergehender Ausübung. `inFunktionsgruppeErnannt`: in die Funktionsgruppe ernannt;
    `niedrigereVG`: die Verwendung ist einer niedrigeren Verwendungsgruppe zugeordnet; `von`, `bis`: tatsächliche Ausübung; `fzDerVerwendung`: die
    Funktionszulage nach § 117c, `fzBereits`: eine schon gebührende. 0: kein Anspruch.
    @key p117d/abs3 @key p117d/abs1/satz1 @key p117d/abs1/satz2 @key p117d/abs2 -/
def funktionsabgeltung117d (inFunktionsgruppeErnannt niedrigereVG : Bool) (von bis : Datum) (fzDerVerwendung fzBereits : Nat) : Nat :=
  if inFunktionsgruppeErnannt || niedrigereVG || !mindestdauer von bis then 0 else fzDerVerwendung - fzBereits

example : funktionsabgeltung117d false false ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ 120470 20000 = 100470 ∧
    funktionsabgeltung117d false false ⟨2027, 1, 1⟩ ⟨2027, 1, 28⟩ 120470 0 = 0 ∧
    funktionsabgeltung117d true false ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ 120470 0 = 0 ∧
    funktionsabgeltung117d false true ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ 120470 0 = 0 ∧
    funktionsabgeltung117d false false ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ 100 200 = 0 := by decide +kernel

/-- Befund: Eine Funktionsabgeltung neben einer Funktionszulage übersteigt nie den Unterschied. -/
theorem gehg_funktionsabgeltung117d_nur_unterschied (e n : Bool) (v b : Datum) (a f : Nat) : funktionsabgeltung117d e n v b a f ≤ a - f := by
  unfold funktionsabgeltung117d
  split <;> omega

/-- § 117d Abs 4: Der Teil des Monats: je Kalendertag der verhältnismäßige Teil (Cent).
    @key p117d/abs4 -/
def anteil117d (betrag tage tageDesMonats : Nat) : Nat := GehG.Abgeltungen.anteilFuerTage betrag tage tageDesMonats

example : anteil117d 31000 10 31 = 10000 ∧ anteil117d 31000 31 31 = 31000 := by decide

/-- § 117d Abs 1 Satz 3: § 117c Abs 2 ist anzuwenden: Abgeltung aller Mehrleistungen in PF 1 und PF 2 S.
    @key p117d/abs1/satz3 -/
def mehrleistungenAbgegolten117d (g : VG) (f : FG) : Wertung := mehrleistungenAbgegolten117c g f

example : mehrleistungenAbgegolten117d .pf1 .s = .ja ∧ mehrleistungenAbgegolten117d .pf3 .zwei = .offen := by decide

/-! ## Verwendungszulage, Verwendungsabgeltung und Ergänzungszulage (§ 117e) -/

/-- § 117e Abs 1: Verwendungszulage in Cent je Gehaltsstufe 1 bis 17 der ernannten Gruppe (PF 1 ist nicht angeführt). -/
def tabelleAbs1 : VG → List Nat
  | .pf6 => [0, 2730, 4620, 3170, 2170, 1430, 1010, 870, 1010, 1580, 2450, 3740, 5210, 7060, 9220, 11690, 13010]
  | .pf5 => [14030, 12860, 12730, 15740, 18780, 21380, 23820, 26000, 27880, 29490, 30630, 31490, 31930, 32210, 32360, 32210, 32060]
  | .pf4 => [0, 0, 120, 280, 590, 1010, 1580, 2320, 3040, 4050, 5210, 6370, 7650, 9090, 10840, 12550, 13010]
  | .pf3 => [0, 0, 0, 2450, 3460, 3590, 4050, 4470, 5210, 6050, 7060, 8240, 9540, 11100, 12860, 14710, 15320]
  | .pf2 => [23700, 20800, 22950, 24530, 27310, 30630, 33670, 36260, 38730, 40890, 42930, 44490, 45930, 47080, 47820, 48120, 48240]
  | .pf1 => []

/-- § 117e Abs 1a: Die Tabelle der nach § 169c Abs 1 Übergeleiteten bis zur Zielstufe. -/
def tabelleAbs1a : VG → List Nat
  | .pf6 => [0, 5350, 3740, 2570, 1760, 1160, 870, 870, 1290, 2020, 3040, 4330, 6050, 8070, 10400, 13010, 13010]
  | .pf5 => [14710, 10980, 14320, 17340, 20210, 22700, 24990, 27010, 28750, 30050, 31030, 31800, 32210, 32360, 32360, 32060, 32060]
  | .pf4 => [0, 0, 120, 410, 720, 1160, 1760, 2450, 3330, 4330, 5350, 6630, 8070, 9540, 11100, 13010, 13010]
  | .pf3 => [0, 0, 0, 3330, 3460, 3740, 4050, 4620, 5490, 6370, 7240, 8530, 9960, 11570, 13310, 15320, 15320]
  | .pf2 => [23120, 19920, 24000, 24700, 28180, 31360, 34390, 36980, 39310, 41450, 43340, 44900, 46240, 47240, 47950, 48240, 48240]
  | .pf1 => []

example : (tabelleAbs1 .pf6).sum = 70970 ∧ (tabelleAbs1 .pf5).sum = 425600 ∧ (tabelleAbs1 .pf4).sum = 77710 ∧ (tabelleAbs1 .pf3).sum = 108110 ∧
    (tabelleAbs1 .pf2).sum = 624080 ∧ (tabelleAbs1a .pf6).sum = 77540 ∧ (tabelleAbs1a .pf5).sum = 434940 ∧ (tabelleAbs1a .pf4).sum = 80990 ∧
    (tabelleAbs1a .pf3).sum = 112310 ∧ (tabelleAbs1a .pf2).sum = 629560 := by decide

example : [VG.pf6, .pf5, .pf4, .pf3, .pf2].map (fun g => ((tabelleAbs1 g).length, (tabelleAbs1a g).length)) =
    [(17, 17), (17, 17), (17, 17), (17, 17), (17, 17)] := by decide

/-- Der Betrag der Gruppe `g` in der Stufe (`none`: Stufe ohne Betrag). -/
def tabellenBetrag (uebergeleitetVorZielstufe : Bool) (g : VG) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else ((if uebergeleitetVorZielstufe then tabelleAbs1a else tabelleAbs1) g)[stufe - 1]?

example : tabellenBetrag false .pf6 17 = some 13010 ∧ tabellenBetrag true .pf6 2 = some 5350 ∧ tabellenBetrag false .pf1 1 = none ∧
    tabellenBetrag false .pf2 0 = none ∧ tabellenBetrag false .pf2 18 = none := by decide

/-- Die Gruppen ab `ernannt` (einschließlich) bis unter `arbeitsplatz`. -/
def dazwischen (ernannt arbeitsplatz : VG) : List VG :=
  [VG.pf6, .pf5, .pf4, .pf3, .pf2, .pf1].filter (fun g => rang ernannt ≤ rang g && rang g < rang arbeitsplatz)

example : dazwischen .pf4 .pf5 = [] ∧ dazwischen .pf4 .pf2 = [.pf4, .pf3] ∧ dazwischen .pf3 .pf3 = [] := by decide

/-- § 117e Abs 1, 1a und 2: Betrag in Cent für einen Arbeitsplatz höherer Verwendungsgruppe: der Betrag der eigenen Gruppe, bei noch höherem
    Arbeitsplatz zusätzlich die Beträge der Zwischengruppen in derselben Stufe. 0: kein höherwertiger Arbeitsplatz; `none`: für die Stufe kein Betrag.
    @key p117e/abs1/satz2 @key p117e/abs1a @key p117e/abs2 -/
def betrag117e (ernannt arbeitsplatz : VG) (uebergeleitetVorZielstufe : Bool) (stufe : Nat) : Option Nat :=
  (dazwischen ernannt arbeitsplatz).foldl
    (fun acc g => acc.bind (fun s => (tabellenBetrag uebergeleitetVorZielstufe g stufe).map (s + ·))) (some 0)

example : betrag117e .pf6 .pf5 false 2 = some 2730 ∧ betrag117e .pf6 .pf5 true 2 = some 5350 ∧ betrag117e .pf6 .pf4 false 2 = some 15590 ∧
    betrag117e .pf5 .pf2 false 10 = some 39590 ∧ betrag117e .pf2 .pf1 false 1 = some 23700 ∧ betrag117e .pf5 .pf6 false 2 = some 0 ∧
    betrag117e .pf1 .pf1 false 2 = some 0 ∧ betrag117e .pf6 .pf5 false 18 = none := by decide

/-- § 117e Abs 1 und 1b: Verwendungszulage in Cent bei dauernder Verwendung auf einem Arbeitsplatz höherer Verwendungsgruppe ohne Ernennung.
    `fzEigen`: eigene Funktionszulage; `fzBeiErnennung`: die Funktionszulage, die bei Ernennung in die Gruppe des Arbeitsplatzes gebühren würde; ist
    sie niedriger, vermindert sich die Zulage auf einem Arbeitsplatz PF 2 um die Hälfte des Unterschieds. `some 0`: nicht dauernd oder kein
    höherwertiger Arbeitsplatz; `none`: kein Betrag, oder ernannt in PF 2 auf einem Arbeitsplatz PF 1 mit höherer eigener Funktionszulage (siehe
    „Spannungen“).
    @key p117e/abs1/satz1 @key p117e/abs1b -/
def verwendungszulage117e (ernannt arbeitsplatz : VG) (dauernd uebergeleitetVorZielstufe : Bool) (stufe fzEigen fzBeiErnennung : Nat) :
    Option Nat :=
  if !dauernd || rang arbeitsplatz ≤ rang ernannt then some 0
  else if ernannt = .pf2 && fzBeiErnennung < fzEigen then none
  else (betrag117e ernannt arbeitsplatz uebergeleitetVorZielstufe stufe).map
    (fun z => if arbeitsplatz = .pf2 then z - rundeKaufm (fzEigen - fzBeiErnennung) 2 else z)

example : verwendungszulage117e .pf6 .pf5 true false 2 0 0 = some 2730 ∧ verwendungszulage117e .pf6 .pf5 false false 2 0 0 = some 0 ∧
    verwendungszulage117e .pf5 .pf6 true false 2 0 0 = some 0 ∧ verwendungszulage117e .pf6 .pf5 true false 18 0 0 = none ∧
    verwendungszulage117e .pf5 .pf2 true false 10 44900 21380 = some 27830 ∧ verwendungszulage117e .pf5 .pf2 true false 10 21380 44900 = some 39590 ∧
    verwendungszulage117e .pf5 .pf3 true false 10 44900 21380 = some 33540 ∧ verwendungszulage117e .pf2 .pf1 true false 1 181580 120470 = none ∧
    verwendungszulage117e .pf2 .pf1 true false 1 106740 120470 = some 23700 := by decide

/-- Befund: Ohne höherwertigen Arbeitsplatz gibt es keine Verwendungszulage. -/
theorem gehg_verwendungszulage117e_ohne_hoeheren_platz (g : VG) (d u : Bool) (s a b : Nat) : verwendungszulage117e g g d u s a b = some 0 := by
  simp [verwendungszulage117e]

/-- § 117e Abs 3 und 4: Verwendungsabgeltung in Cent bei vorübergehender Verwendung von mindestens 29 Kalendertagen ab der tatsächlichen Ausübung:
    der Betrag nach Abs 1 bis 2, vermindert um die Hälfte der Summe aus eigener Funktionszulage `fz` und allfälliger Verwendungszulage `vz` (wie
    `GehG.PostBeamte.verwendungsabgeltung`). `some 0`: nicht 29 Tage; `none`: für die Stufe kein Betrag.
    @key p117e/abs3/satz1 @key p117e/abs3/satz2 @key p117e/abs4 -/
def verwendungsabgeltung117e (ernannt arbeitsplatz : VG) (uebergeleitetVorZielstufe : Bool) (stufe : Nat) (von bis : Datum) (fz vz : Nat) :
    Option Nat :=
  if !mindestdauer von bis then some 0
  else (betrag117e ernannt arbeitsplatz uebergeleitetVorZielstufe stufe).map (fun a => a - rundeKaufm (fz + vz) 2)

example : verwendungsabgeltung117e .pf6 .pf5 false 17 ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ 4000 1000 = some 10510 ∧
    verwendungsabgeltung117e .pf6 .pf5 false 17 ⟨2027, 1, 1⟩ ⟨2027, 1, 28⟩ 4000 1000 = some 0 ∧
    verwendungsabgeltung117e .pf6 .pf5 false 18 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ 0 0 = none ∧
    verwendungsabgeltung117e .pf6 .pf5 false 2 ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ 0 0 = some 2730 := by decide +kernel

/-- § 117e Abs 5: Anteil je Kalendertag (Cent).
    @key p117e/abs5 -/
def anteil117e (betrag tage tageDesMonats : Nat) : Nat := GehG.Abgeltungen.anteilFuerTage betrag tage tageDesMonats

example : anteil117e 30000 15 30 = 15000 := by decide

/-- § 117e Abs 6: Wird eine vorübergehende Verwendung auf demselben Arbeitsplatz unmittelbar dauernd: Ergänzungszulage in Cent, soweit der
    Monatsbezug der dauernden Verwendung unter dem bisherigen samt Verwendungsabgeltung liegt. `none`: Voraussetzungen nicht erfüllt.
    @key p117e/abs6 -/
def ergaenzung117e (gleicheBesoldungsgruppeHoehereVG unmittelbarAnschliessendDauernd : Bool) (bisherSamtAbgeltung dauernd : Nat) : Option Nat :=
  if gleicheBesoldungsgruppeHoehereVG && unmittelbarAnschliessendDauernd then some (bisherSamtAbgeltung - dauernd) else none

example : ergaenzung117e true true 300000 290000 = some 10000 ∧ ergaenzung117e true true 290000 300000 = some 0 ∧
    ergaenzung117e false true 300000 290000 = none ∧ ergaenzung117e true false 300000 290000 = none := by decide

end AustrianLawLean.GehG.Fernmeldebehoerde
