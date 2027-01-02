import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Wertung

/-!
# GehG 1956 §§ 118, 119, 125, 127: Dienstklassensystem (Allgemeine Verwaltung und handwerkliche Verwendung)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 118 (`NOR40274426`), § 119 (`NOR40172428`), § 125 (`NOR40172429`), § 127 (`NOR12109279`).

Personenkreis: Beamtinnen und Beamte des Bundes der Allgemeinen Verwaltung (Verwendungsgruppen A bis E) und in handwerklicher Verwendung (P 1 bis P 5), die nicht in das Funktionszulagenschema optiert haben. Nicht Vertragsbedienstete, nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 118 Abs 4a GehG** (`p118/abs4a/satz1`): „Insoweit nicht ausdrücklich anderes bestimmt ist, gelten die Beamtinnen und Beamten, denen das Gehalt der Vorrückungsklasse gebührt, als Beamtinnen und Beamte der Dienstklasse III.“
* **§ 119 Abs 1 GehG** (`p119/abs1/satz1`): „Der Beamtin oder dem Beamten, die oder der die höchste Gehaltsstufe einer Dienstklasse erreicht hat, aus der eine Zeitvorrückung nicht mehr vorgesehen ist, gebührt, sofern sie oder er keinen Anspruch auf ein Gehalt der Vorrückungsklasse hat:“
* **§ 127 Abs 5 GehG** (`p127/abs5`): „Abweichend hievon wird in jenen Fällen, in denen für die Beförderung in eine höhere Dienstklasse zwingend die Zurücklegung von zwei Jahren in der höchsten Gehaltsstufe der niedrigsten Dienstklasse vorgeschrieben ist, die in der höchsten Gehaltsstufe dieser Dienstklasse verbrachte Zeit bis zum Ausmaß von vier Jahren angerechnet, soweit sie die zwingend in dieser Gehaltsstufe zurückzulegende Zeit übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH (Rechtssätze) zu § 118, 4 Treffer, die erstgereihten mit Text gelesen: **VwGH 2004/12/0008 (ECLI:AT:VWGH:2006:2004120008.X03)**: »das Gehalt im Dienstklassensystem von der Verwendungsgruppe, der Dienstklasse und der Gehaltsstufe abhängt« (zum Rechtsanspruch auf Beförderung). §§ 119, 125 und 127 nicht abgefragt.

## Spannungen

* **§ 127 Abs 5.** Ob die anzurechnende Zeit bis vier Jahre abzüglich der zwei Pflichtjahre (höchstens zwei Jahre) oder die über zwei Jahre hinausgehende Zeit bis vier Jahre beträgt, ist nach dem Satzbau nicht eindeutig; das Modell gibt beide Werte.
* **§ 127 Abs 3.** Das Gesetz regelt nur den Fall, dass die niedrigste Gehaltsstufe der neuen Dienstklasse niedriger ist als das bisherige Gehalt; sonst wird die niedrigste Stufe angenommen.
* **§ 125 Z 4, „und § 128“.** § 128 ist 2015 entfallen; für die Überstellung bleibt § 12a Abs 1 bis 4.

## Annahmen

* Die Vorrückungsbeträge (§ 119, § 118 Abs 7 und 8) sind Eingabe; das Gesetz definiert sie hier nicht.
* Die halbe Cent-Stelle bei „zweieinhalb“ oder „eineinhalb“ Vorrückungsbeträgen wird kaufmännisch gerundet (`GehG.Bezuege.rundeKaufm`).
* Die Monate sind die für die Vorrückung wirksame Zeit (§§ 8, 10).

## Nicht modelliert

@nicht-modelliert p119/abs2: Anwendung der §§ 8 und 10 auf die Zeiträume; die Monate sind als wirksame Zeit Eingabe
@nicht-modelliert p127/abs8: Anwendung der §§ 8 und 10 auf die Zeiten der Abs 2, 4, 5 und 7; die Monate sind als wirksame Zeit Eingabe

## Mutationsprüfung

Lauf mit `tools/mutiere.py`; für die Überlebenden sind Beispiele ergänzt. Zwei Mutanten bleiben und ändern kein Ergebnis für gültige Eingaben:
in `gehaltDk` die Grenze `dk < 3` statt `dk < 4` (für die Dienstklasse III steht kein Tabellenwert) und in `geltendeDienstklasse` die
Gehaltsstufe 0 in Verwendungsgruppe A (Gehaltsstufen beginnen mit 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 119, 125, 127 GehG 1956 (Gehalt im Dienstklassensystem, Dienstalterszulage, Beförderung) | `gehg_dienstklasse_vorrueckungsklasse_hoechstens_sechs`, `gehg_befoerderung_dk4_nie_ja`

namespace AustrianLawLean.GehG.Dienstklassen

open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open GehG.Bezuege (rundeKaufm)

/-- Verwendungsgruppen des § 118. -/
inductive VG where
  | a | b | c | d | e | p1 | p2 | p3 | p4 | p5
  deriving DecidableEq, Repr

/-- § 118 Abs 2: Die in Betracht kommenden Dienstklassen (III = 3 bis IX = 9).
    @key p118/abs2/satz1 @key p118/abs2/z1/satz1 @key p118/abs2/z1/lita @key p118/abs2/z1/litb @key p118/abs2/z1/litc @key p118/abs2/z1/litd
    @key p118/abs2/z1/lite @key p118/abs2/z2/satz1 @key p118/abs2/z2/lita @key p118/abs2/z2/litb @key p118/abs1 -/
def moeglich : VG → List Nat
  | .a => [3, 4, 5, 6, 7, 8, 9]
  | .b => [3, 4, 5, 6, 7]
  | .c => [3, 4, 5]
  | .d | .p1 | .p2 => [3, 4]
  | .e | .p3 | .p4 | .p5 => [3]

example : [VG.a, .b, .c, .d, .e, .p1, .p2, .p3, .p4, .p5].map (fun g => (moeglich g).length) = [7, 5, 3, 2, 1, 2, 2, 1, 1, 1] := by decide
example : moeglich .c = [3, 4, 5] ∧ moeglich .p1 = [3, 4] ∧ moeglich .p3 = [3] ∧ moeglich .b = [3, 4, 5, 6, 7] := by decide
example : moeglich .a = [3, 4, 5, 6, 7, 8, 9] := by decide

/-! ## Gehalt (§ 118 Abs 3 bis 5) -/

/-- § 118 Abs 3 und 4: Gehalt in der Vorrückungsklasse (Dienstklasse III) in Cent je Gehaltsstufe 1, 2, …
    @key p118/abs3 @key p118/abs4 -/
def vkTabelle : VG → List Nat
  | .a => [307450, 319340, 331230, 343130, 354910, 366800, 378420, 390030, 401920, 413650, 425440, 437920, 453370, 468700, 484060, 499540, 515010, 526500, 532380, 549690]
  | .b => [246560, 252140, 257750, 263380, 269280, 275420, 289020, 301550, 313450, 325370, 337280, 349010, 360780, 372540, 384280, 396050, 407800, 419520, 431150, 434180, 447200, 451670]
  | .c => [224890, 228830, 232790, 236820, 240870, 244820, 249080, 253450, 258020, 262610, 267200, 275930, 287720, 298560, 310440, 322340, 334260, 346150, 358060, 372670, 381560]
  | .d => [217720, 220720, 223720, 226630, 229640, 232640, 235660, 238560, 241670, 244570, 247950, 251100, 254360, 257880, 261160, 267570, 276850, 288760, 295710]
  | .e => [210550, 212380, 214240, 216080, 217820, 219570, 221530, 223260, 225120, 226980, 228830, 230580, 232430, 234280, 236120, 237850, 239710, 241560, 243880, 245180]
  | .p1 => [224890, 228830, 232790, 236820, 240870, 244820, 249080, 253450, 258020, 262610, 267200, 272010, 277000, 281050, 287720, 298560, 310440, 322340, 334260, 346150, 358060, 372670, 381560]
  | .p2 => [221300, 224530, 227900, 231140, 234510, 237740, 241220, 244470, 248060, 251620, 255420, 259210, 262980, 266780, 270840, 276850, 284990, 295050, 301430]
  | .p3 => [217720, 220720, 223720, 226630, 229640, 232640, 235660, 238560, 241670, 244570, 247950, 251100, 254360, 257880, 261160, 267570, 276850, 288760, 295710]
  | .p4 => [214110, 216440, 218760, 221070, 223400, 225710, 228010, 230330, 232640, 235090, 237290, 239600, 242030, 244230, 246680, 249340, 251860, 254360, 257750, 259590]
  | .p5 => [210550, 212380, 214240, 216080, 217820, 219570, 221530, 223260, 225120, 226980, 228830, 230580, 232430, 234280, 236120, 237850, 239710, 241560, 243880, 245180]

/-- Gehalt in der Vorrückungsklasse; `none`: Stufe ohne Betrag. -/
def gehaltVk (g : VG) (stufe : Nat) : Option Nat := if stufe = 0 then none else (vkTabelle g)[stufe - 1]?

example : gehaltVk .a 1 = some 307450 ∧ gehaltVk .a 20 = some 549690 ∧ gehaltVk .a 21 = none ∧ gehaltVk .b 22 = some 451670 ∧
    gehaltVk .c 21 = some 381560 ∧ gehaltVk .d 17 = some 276850 ∧ gehaltVk .p2 17 = some 284990 ∧ gehaltVk .p1 23 = some 381560 ∧
    gehaltVk .e 0 = none := by decide
example : [VG.a, .b, .c, .d, .e].map (fun g => (vkTabelle g).sum) = [8499490, 7585380, 5987070, 4712870, 4557950] := by decide
example : [VG.p1, .p2, .p3, .p4, .p5].map (fun g => (vkTabelle g).sum) = [6541200, 4836040, 4712870, 4728290, 4557950] := by decide

/-- § 118 Abs 5: Gehalt in den Dienstklassen IV bis IX je Gehaltsstufe 1 bis 9 (`none`: kein Betrag). -/
def dkSpalte : Nat → List (Option Nat)
  | 4 => [none, none, some 282490, some 293070, some 304580, some 316340, some 328250, some 340130, some 352010]
  | 5 => [none, some 352010, some 363770, some 375390, some 387160, some 398900, some 410790, some 422410, some 434180]
  | 6 => [some 410790, some 422410, some 434180, some 449510, some 464860, some 480190, some 495660, some 511150, some 526500]
  | 7 => [some 495660, some 511150, some 526500, some 560460, some 594450, some 628560, some 662390, some 696370, some 730330]
  | 8 => [some 662390, some 696370, some 730330, some 781660, some 832980, some 884280, some 935620, some 986930]
  | 9 => [some 935620, some 986930, some 1038260, some 1089580, some 1140900, some 1192070]
  | _ => []

/-- Der Tabellenwert der Dienstklasse `dk` in der Gehaltsstufe; `none`: kein Betrag angeführt. -/
def tabellenwert (dk stufe : Nat) : Option Nat := if stufe = 0 then none else ((dkSpalte dk)[stufe - 1]?).join

example : [4, 5, 6, 7, 8, 9].map (fun d => ((dkSpalte d).map (·.getD 0)).sum) = [2216870, 3144610, 4195250, 5405870, 6510560, 6383360] := by decide
example : tabellenwert 4 3 = some 282490 ∧ tabellenwert 4 2 = none ∧ tabellenwert 5 2 = some 352010 ∧ tabellenwert 9 6 = some 1192070 ∧
    tabellenwert 9 7 = none ∧ tabellenwert 4 0 = none ∧ tabellenwert 3 1 = none := by decide

/-- § 118 Abs 6: Die Gehaltsstufe, mit der das Gehalt in der Dienstklasse beginnt.
    @key p118/abs6/satz1 @key p118/abs6/z1/satz1 @key p118/abs6/z1/lita @key p118/abs6/z1/litb @key p118/abs6/z1/litc @key p118/abs6/z2/satz1
    @key p118/abs6/z2/lita @key p118/abs6/z2/litb @key p118/abs6/z3 -/
def beginnStufe (g : VG) (dk : Nat) : Nat :=
  if dk = 4 then (if g = .d || g = .c || g = .p2 || g = .p1 then 3 else if g = .b then 4 else if g = .a then 5 else 1)
  else if dk = 5 then (if g = .c || g = .b then 2 else if g = .a then 3 else 1)
  else if dk = 6 && g = .a then 2
  else 1

example : [VG.d, .c, .p2, .p1, .b, .a, .e].map (fun g => beginnStufe g 4) = [3, 3, 3, 3, 4, 5, 1] := by decide
example : [VG.c, .b, .a, .d].map (fun g => beginnStufe g 5) = [2, 2, 3, 1] ∧ beginnStufe .a 6 = 2 ∧ beginnStufe .b 6 = 1 ∧
    beginnStufe .a 7 = 1 ∧ beginnStufe .a 3 = 1 := by decide

/-- § 118 Abs 5 bis 8: Gehalt in Cent in der Dienstklasse `dk` ≥ IV der Verwendungsgruppe. `vb`: Vorrückungsbetrag für die Dienstalterszulage
    (nur bei D in DK IV Stufe 4 und P 2 in DK IV Stufe 3 und 4): dort tritt das Gehalt der Stufe 17 der Dienstklasse III samt Zulage an die Stelle
    des Tabellenwerts. `none`: Dienstklasse kommt nicht in Betracht, die Stufe liegt unter dem
    Gehaltsbeginn (Abs 6) oder es ist kein Betrag angeführt.
    @key p118/abs5 @key p118/abs7 @key p118/abs8/satz1 @key p118/abs8/z1 @key p118/abs8/z2 -/
def gehaltDk (g : VG) (dk stufe vb : Nat) : Option Nat :=
  if dk < 4 || !(moeglich g).contains dk || stufe < beginnStufe g dk then none
  else if g = .d && dk = 4 && stufe = 4 then (gehaltVk .d 17).map (· + rundeKaufm (vb * 5) 2)
  else if g = .p2 && dk = 4 && stufe = 3 then (gehaltVk .p2 17).map (· + vb)
  else if g = .p2 && dk = 4 && stufe = 4 then (gehaltVk .p2 17).map (· + rundeKaufm (vb * 5) 2)
  else tabellenwert dk stufe

example : gehaltDk .a 4 5 0 = some 304580 ∧ gehaltDk .a 9 1 0 = some 935620 ∧ gehaltDk .d 4 3 10000 = some 282490 ∧
    gehaltDk .d 4 4 10000 = some 301850 ∧ gehaltDk .p2 4 3 10000 = some 294990 ∧ gehaltDk .p2 4 4 10000 = some 309990 ∧
    gehaltDk .p1 4 4 10000 = some 293070 ∧ gehaltDk .b 8 1 0 = none ∧ gehaltDk .a 3 1 0 = none ∧ gehaltDk .e 4 3 0 = none ∧
    gehaltDk .c 4 4 10000 = some 293070 ∧ gehaltDk .b 4 3 0 = none ∧ gehaltDk .b 4 4 0 = some 293070 ∧ gehaltDk .a 6 1 0 = none ∧
    gehaltDk .a 6 2 0 = some 422410 ∧ gehaltDk .b 6 1 0 = some 410790 := by decide

/-! ## Dienstklasse in der Vorrückungsklasse (§ 118 Abs 4a) -/

/-- § 118 Abs 4a: Als welche Dienstklasse gilt eine Beamtin oder ein Beamter der Vorrückungsklasse in dieser Gehaltsstufe? Dienstklasse III, davon
    abweichend VI, V oder IV (bei mehreren Treffern die höchste).
    @key p118/abs4a/satz1 @key p118/abs4a/satz2 @key p118/abs4a/z1 @key p118/abs4a/z2/satz1 @key p118/abs4a/z2/lita @key p118/abs4a/z2/litb
    @key p118/abs4a/z3/satz1 @key p118/abs4a/z3/lita @key p118/abs4a/z3/litb @key p118/abs4a/z3/litc @key p118/abs4a/z3/litd -/
def geltendeDienstklasse (g : VG) (stufe : Nat) : Nat :=
  if g = .a && 12 ≤ stufe then 6
  else if (g = .a && 5 ≤ stufe) || (g = .b && 13 ≤ stufe) then 5
  else if (g = .a && 1 ≤ stufe) || (g = .b && 7 ≤ stufe) || (g = .c && 12 ≤ stufe) || (g = .p1 && 14 ≤ stufe) then 4
  else 3

example : geltendeDienstklasse .a 12 = 6 ∧ geltendeDienstklasse .a 11 = 5 ∧ geltendeDienstklasse .a 5 = 5 ∧ geltendeDienstklasse .a 4 = 4 ∧
    geltendeDienstklasse .a 1 = 4 ∧ geltendeDienstklasse .b 13 = 5 ∧ geltendeDienstklasse .b 12 = 4 ∧ geltendeDienstklasse .b 7 = 4 ∧
    geltendeDienstklasse .b 6 = 3 ∧ geltendeDienstklasse .c 12 = 4 ∧ geltendeDienstklasse .c 11 = 3 ∧ geltendeDienstklasse .p1 14 = 4 ∧
    geltendeDienstklasse .p1 13 = 3 ∧ geltendeDienstklasse .d 19 = 3 ∧ geltendeDienstklasse .p2 19 = 3 := by decide

/-- Befund: Über die Dienstklasse VI hinaus führt die Vorrückungsklasse nicht. -/
theorem gehg_dienstklasse_vorrueckungsklasse_hoechstens_sechs (g : VG) (s : Nat) : geltendeDienstklasse g s ≤ 6 ∧ 3 ≤ geltendeDienstklasse g s := by
  unfold geltendeDienstklasse
  repeat' split
  all_goals omega

/-! ## Dienstalterszulage (§ 119) -/

/-- § 119 Abs 1: Dienstalterszulage in Cent. `hoechsteStufeOhneZeitvorrueckung`: höchste Gehaltsstufe einer Dienstklasse erreicht, aus der keine
    Zeitvorrückung mehr vorgesehen ist; `vorrueckungsklasseAnspruch`: Anspruch auf ein Gehalt der Vorrückungsklasse; `monate`: wirksame Zeit in der
    höchsten Stufe; `vb`: Vorrückungsbetrag der Dienstklasse.
    @key p119/abs1/satz1 @key p119/abs1/z1 @key p119/abs1/z2 -/
def dienstalterszulage119 (g : VG) (hoechsteStufeOhneZeitvorrueckung vorrueckungsklasseAnspruch : Bool) (monate vb : Nat) : Nat :=
  if !hoechsteStufeOhneZeitvorrueckung || vorrueckungsklasseAnspruch then 0
  else if g = .a || g = .b then (if 48 ≤ monate then rundeKaufm (vb * 3) 2 else 0)
  else if 48 ≤ monate then rundeKaufm (vb * 5) 2
  else if 24 ≤ monate then vb
  else 0

example : dienstalterszulage119 .a true false 47 10000 = 0 ∧ dienstalterszulage119 .a true false 48 10000 = 15000 ∧
    dienstalterszulage119 .b true false 48 10000 = 15000 ∧ dienstalterszulage119 .c true false 23 10000 = 0 ∧
    dienstalterszulage119 .c true false 24 10000 = 10000 ∧ dienstalterszulage119 .e true false 47 10000 = 10000 ∧
    dienstalterszulage119 .p5 true false 48 10000 = 25000 ∧ dienstalterszulage119 .p1 true false 48 10001 = 25003 ∧
    dienstalterszulage119 .a false false 48 10000 = 0 ∧ dienstalterszulage119 .a true true 48 10000 = 0 := by decide

/-- Befund: Nach zwei Jahren in der höchsten Stufe gebührt die Zulage in C, D, E und P 1 bis P 5, nicht aber in A und B, dort erst nach vier. -/
theorem gehg_daz119_frueher_ohne_hochschulgruppe :
    (∀ g ∈ [VG.c, .d, .e, .p1, .p2, .p3, .p4, .p5], dienstalterszulage119 g true false 24 10000 = 10000) ∧
    (∀ g ∈ [VG.a, .b], dienstalterszulage119 g true false 24 10000 = 0 ∧ dienstalterszulage119 g true false 48 10000 = 15000) := by
  decide

/-! ## Höheres Gehalt (§ 125) -/

/-- § 125: Wege zu einem höheren Gehalt. -/
inductive Weg where
  | vorrueckung | befoerderung | ueberstellung | neufestsetzung | sonstiges
  deriving DecidableEq, Repr

/-- § 125: Erreicht die Beamtin oder der Beamte auf diesem Weg ein höheres Gehalt? (`sonstiges`: keiner der angeführten Wege.)
    @key p125/t1/satz1 @key p125/z1 @key p125/z3 @key p125/z4 @key p125/z5 -/
def wegZumHoeherenGehalt : Weg → Wertung
  | .vorrueckung | .befoerderung | .ueberstellung | .neufestsetzung => .ja
  | .sonstiges => .offen

example : wegZumHoeherenGehalt .vorrueckung = .ja ∧ wegZumHoeherenGehalt .befoerderung = .ja ∧ wegZumHoeherenGehalt .ueberstellung = .ja ∧
    wegZumHoeherenGehalt .neufestsetzung = .ja ∧ wegZumHoeherenGehalt .sonstiges = .offen := by decide

/-- Maßgebende Zeit für die Vorrückung. -/
inductive Massstab where
  | besoldungsdienstalter
  | zeitInDerGehaltsstufe
  deriving DecidableEq, Repr

/-- § 125 Z 1: In den Dienstklassen IV bis IX ist die bisher in der Gehaltsstufe zurückgelegte wirksame Zeit maßgebend statt des
    Besoldungsdienstalters. -/
def massstab125 (dk : Nat) : Massstab := if 4 ≤ dk && dk ≤ 9 then .zeitInDerGehaltsstufe else .besoldungsdienstalter

example : massstab125 3 = .besoldungsdienstalter ∧ massstab125 4 = .zeitInDerGehaltsstufe ∧ massstab125 9 = .zeitInDerGehaltsstufe ∧
    massstab125 10 = .besoldungsdienstalter := by decide

/-! ## Beförderung (§ 127) -/

/-- § 127 Abs 1: Beförderung: Ernennung (Allgemeine Verwaltung oder handwerkliche Verwendung) in die nächsthöhere Dienstklasse der
    Verwendungsgruppe.
    @key p127/abs1 -/
def istBefoerderung (g : VG) (ernennung : Bool) (dkAlt dkNeu : Nat) : Bool :=
  ernennung && dkNeu = dkAlt + 1 && (moeglich g).contains dkNeu

example : istBefoerderung .a true 3 4 = true ∧ istBefoerderung .a false 3 4 = false ∧ istBefoerderung .a true 3 5 = false ∧
    istBefoerderung .a true 4 4 = false ∧ istBefoerderung .d true 4 5 = false := by decide

/-- § 127 Abs 2: Beförderung in die Dienstklasse IV frühestens nach zwei Jahren (`monate`) in der höchsten Gehaltsstufe der Dienstklasse III. Für D,
    C, B, A, P 2 und P 1 darunter `nein`, danach allein deshalb `offen` (notwendig, nicht hinreichend); E und P 3 bis P 5 haben keine DK IV (`nein`).
    @key p127/abs2 -/
def befoerderungDk4 (g : VG) (monate : Nat) : Wertung :=
  if !(moeglich g).contains 4 then .nein else if monate < 24 then .nein else .offen

example : befoerderungDk4 .a 23 = .nein ∧ befoerderungDk4 .a 24 = .offen ∧ befoerderungDk4 .p1 24 = .offen ∧ befoerderungDk4 .e 100 = .nein ∧
    befoerderungDk4 .p3 100 = .nein := by decide

/-- Befund: Allein die Wartezeit ergibt noch keine Beförderung. -/
theorem gehg_befoerderung_dk4_nie_ja (g : VG) (m : Nat) : befoerderungDk4 g m ≠ .ja := by
  unfold befoerderungDk4
  repeat' split
  all_goals simp

/-- § 127 Abs 3: Gehaltsstufe nach der Beförderung: die erste Stufe ab `beginn` der neuen Dienstklasse mit einem Gehalt von mindestens dem
    bisherigen (`alt`); ein solches Gehalt nicht vorgesehen: `none`. `spalte`: Gehälter der neuen Dienstklasse.
    @key p127/abs3 -/
def stufeNachBefoerderung (spalte : List (Option Nat)) (beginn alt : Nat) : Option Nat :=
  (List.range spalte.length).find? (fun i => beginn ≤ i + 1 && decide (alt ≤ (spalte[i]?.join).getD 0)) |>.map (· + 1)

example : stufeNachBefoerderung (dkSpalte 4) 3 282490 = some 3 ∧ stufeNachBefoerderung (dkSpalte 4) 3 282491 = some 4 ∧
    stufeNachBefoerderung (dkSpalte 4) 3 200000 = some 3 ∧ stufeNachBefoerderung (dkSpalte 4) 5 200000 = some 5 ∧
    stufeNachBefoerderung (dkSpalte 4) 3 999999 = none := by decide

example : stufeNachBefoerderung (dkSpalte 4) 1 1 = some 3 := by decide

/-- § 127 Abs 4 Satz 1: Der nächste Vorrückungstag nach der Beförderung: der Tag, an dem nach Abs 3 in der bisherigen Dienstklasse die
    Voraussetzung erfüllt worden wäre (`hypothetisch`), spätestens zwei Jahre nach der Beförderung.
    @key p127/abs4/satz1 -/
def naechsteVorrueckung (befoerderung hypothetisch : Datum) : Datum :=
  if le hypothetisch (plusMonate befoerderung 24) then hypothetisch else plusMonate befoerderung 24

example : naechsteVorrueckung ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = ⟨2028, 1, 1⟩ ∧ naechsteVorrueckung ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = ⟨2029, 3, 1⟩ ∧
    naechsteVorrueckung ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = ⟨2029, 3, 1⟩ := by decide +kernel

example : naechsteVorrueckung ⟨2027, 3, 1⟩ ⟨2029, 2, 15⟩ = ⟨2029, 2, 15⟩ := by decide +kernel

/-- § 127 Abs 4 Satz 2: Anzurechnende Zeit aus der höchsten Gehaltsstufe einer Dienstklasse ohne weitere Zeitvorrückung, höchstens 48 Monate.
    @key p127/abs4/satz2 -/
def anrechnungHoechsteStufe (monate : Nat) : Nat := min monate 48

example : anrechnungHoechsteStufe 47 = 47 ∧ anrechnungHoechsteStufe 60 = 48 := by decide

/-- § 127 Abs 5: Anrechnung, wenn zwei Jahre in der höchsten Stufe zwingend waren: `.1` bis 48 Monate abzüglich der 24 Pflichtmonate, `.2` die über
    24 Monate hinausgehende Zeit bis höchstens 48 Monate (siehe „Spannungen“).
    @key p127/abs5 -/
def anrechnung127Abs5 (monate : Nat) : Nat × Nat := (min monate 48 - 24, min (monate - 24) 48)

example : anrechnung127Abs5 20 = (0, 0) ∧ anrechnung127Abs5 30 = (6, 6) ∧ anrechnung127Abs5 60 = (24, 36) ∧ anrechnung127Abs5 100 = (24, 48) := by decide

/-- § 127 Abs 6: Hat die Beamtin oder der Beamte das Gehalt der neuen Dienstklasse im Weg der Zeitvorrückung schon erreicht, ändern sich mit der
    Beförderung Gehaltsstufe und Vorrückungstermin nicht.
    @key p127/abs6 -/
def stufeUndTerminUnveraendert (durchZeitvorrueckungErreicht : Bool) : Wertung := if durchZeitvorrueckungErreicht then .ja else .offen

example : stufeUndTerminUnveraendert true = .ja ∧ stufeUndTerminUnveraendert false = .offen := by decide

/-- § 127 Abs 7: Wird eine Beamtin oder ein Beamter der Verwendungsgruppe C in die DK V befördert, wird abweichend von Abs 4 auch die in der Stufe 8
    der DK IV zurückgelegte Zeit angerechnet. `none`: nicht dieser Fall.
    @key p127/abs7 -/
def zusatzAnrechnung127Abs7 (g : VG) (dkNeu monateStufe8Dk4 : Nat) : Option Nat :=
  if g = .c && dkNeu = 5 then some monateStufe8Dk4 else none

example : zusatzAnrechnung127Abs7 .c 5 7 = some 7 ∧ zusatzAnrechnung127Abs7 .c 4 7 = none ∧ zusatzAnrechnung127Abs7 .b 5 7 = none := by decide

end AustrianLawLean.GehG.Dienstklassen
