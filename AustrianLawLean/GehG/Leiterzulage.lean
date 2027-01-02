import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# GehG 1956 §§ 57 und 58 Abs 1, 2: Dienstzulage der Schulleitungen und ihrer Stellvertretungen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 57 (`NOR40274377`),
§ 58 (`NOR40274378`).

Ergänzend gelesen, Fassung 1. Jänner 2027 (nur die genannten Teile gerechnet): Schulleiter-Zulagenverordnung 1966 (BGBl 1966/192) §§ 2 bis 4;
LDG 1984 § 106 Abs 2 Z 10.

Zitate:
* **§ 57 Abs 1 GehG:** „Die Dienstzulagengruppe richtet sich nach Bedeutung und Umfang der Anstalt. Die Einreihung der Anstalten in die
  Dienstzulagengruppen ist vom zuständigen Bundesminister durch Verordnung festzusetzen.“
* **§ 57 Abs 2a GehG:** „Es gebührt die jeweils höchste Dienstzulagenstufe, zumindest aber die Dienstzulagenstufe 1.“
* **§ 57 Abs 10 GehG:** „Die Dienstzulage des Leiters einer aufgelassenen Unterrichtsanstalt gebührt im Ausmaß von 50 vH des niedrigsten für die
  jeweilige Verwendungsgruppe und Gehaltsstufe im Abs. 2 in Verbindung mit Abs. 3 oder 4 vorgesehenen Betrages.“
* **§ 57 Abs 13 GehG:** „Diese Dienstzulage ist in der Weise zu bemessen, wie die Dienstzulage einer Schulleitung zu bemessen wäre, wenn die
  geleiteten Schulen eine einzelne Schule wären.“
* **§ 58 Abs 2 GehG:** „Die Dienstzulage gemäß Abs. 1 beträgt zwei Drittel der Dienstzulage, die dem Inhaber der Funktion in seiner Verwendungsgruppe
  und in der Dienstzulagengruppe, in der die Schule (das Universitätsinstitut) eingereiht ist, nach § 57 Abs. 1 und 8 zustehen würde, wenn er Leiter
  wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Lehrpersonen als Bundesbeamtinnen und Bundesbeamte in leitender Funktion (Verwendungsgruppen L). Für Landeslehrpersonen gilt das
GehG nur mit den Maßgaben des § 106 LDG (etwa eigene Beträge für L 2a 2 in Abs 2 Z 10); außer für die Schulcluster-Leitung nach LDG (Abs 9a)
rechnet das Modell für sie nicht. Vertragslehrpersonen: `VBG.LehramtAltEntgelt`. Beträge in Cent je Monat, Anteile in Promille.

## Rechtsprechung

Abgefragt (VwGH, Norm): §§ 57 (77 Treffer, 10 Rechtssätze mit Text gelesen), 58 (22, nur Kopfdaten). VfGH (§ 57, 3 Treffer, Kopfdaten: V 82/09 zu
§ 2 Abs 4 lit c der Verordnung). Justiz nicht abgefragt.

* **VwGH Ra 2017/12/0032:** Verschiedene Schultypen können bei enger organisatorischer Verflechtung nur eine Unterrichtsanstalt sein; ein reines
  Bundesschülerheim ohne Schulbetrieb ist keine Unterrichtsanstalt. Im Modell `istUnterrichtsanstalt`; der Organisationsverbund ist Eingabe.
* **VwGH 2009/12/0157** (Stammrechtssatz 2003/12/0037): Wer mehrere Anstalten leitet, erhält mehrere Dienstzulagen (ältere Fassungen); seit dem heutigen
  Abs 13 regelt der Gesetzgeber die zusätzliche Leitung weiterer Schulen eigens.

## Spannungen

### Mehrere Schulen unter einer Leitung
**Art:** Novelle
**Wortlaut:** § 57 Abs 13: bei Betrauung mit der zusätzlichen Leitung weiterer Schulen eine Dienstzulage, bemessen wie für eine einzige Schule.
**Rechtsprechung:** VwGH 2009/12/0157 (ältere Fassung): mehrere Dienstzulagen.
**Modell:** rechnet Abs 13; der Fall der Zulage nach § 59 Abs 1 bleibt außen.

**Wortlaut:** § 57 Abs 5 gibt Leiterinnen der Gruppe L 2a 2 an höheren Lehranstalten die Zulage nach Abs 2 lit b; ob die Erhöhungen der Abs 3 oder 4
dazukommen, sagt er nicht (`none`, wenn eine Erhöhung in Betracht kommt).

**Wortlaut:** § 57 Abs 10 und 11 nennen den niedrigsten Betrag für die „Verwendungsgruppe und Gehaltsstufe“, die Tabelle des Abs 2 hat aber
Dienstzulagenstufen; das Modell nimmt die Dienstzulagenstufe (**Lesart**, `haelftige`).

**Wortlaut:** § 58 Abs 2 verweist auf § 57 Abs 1 und 8; dass die Erhöhung nach Abs 6 bis 15 % zählt, folgt nur aus dem Schlusssatz des Abs 6
(**Lesart**); die Erhöhungen der Abs 3 und 4 zählen nicht.

**Wortlaut:** § 57 Abs 6 Satz 2 setzt bei mehr als 40 Klassen höhere Sätze „an die Stelle der Erhöhung um 15 vH“. Sieht die Verordnung weniger als
15 vH vor, ist offen, ob das gilt (`none`).

**Wortlaut:** § 57 Abs 9a nennt für den Schulcluster nach LDG nur den zweiten Satz des Abs 6, nicht den ersten (Verordnung). **Lesart:** Bei mehr als
40 Gruppen gelten die Sätze des zweiten Satzes ohne Verordnung, darunter gibt es keine Erhöhung. Gegenlesart: Ohne Erhöhung nach dem ersten Satz gibt
es nichts, an dessen Stelle sie treten können.

## Befunde

* Die Stufe der Leiterzulage folgt dem Besoldungsdienstalter und ist mindestens 1 (`gehg_leiter_stufe_nach_bda`).
* Nach dem Ende der Leitung eines Schulclusters sinkt die Zulage im vierten bis sechsten Jahr auf 90, 75 und 50 % (`gehg_leiter_abschmelzung`).

## Annahmen

* Die Dienstzulagengruppe ist die nach der Verordnung; für mittlere und höhere Schulen rechnet `gruppeMittlereHoehere` aus der Klassenzahl
  (Zählregeln des § 4 sind Eingabe), für die übrigen Anstalten ist sie Eingabe.
* Die Funktionszeit und das Besoldungsdienstalter sind in vollendeten Monaten angegeben.

## Nicht modelliert

* Die Verordnung wird nur für mittlere und höhere Schulen und nur mit Klassenzahl gerechnet; die Vertretungsvergütungen des § 106 LDG nicht.
@nicht-modelliert p57/abs1/satz2: Die Gruppe richtet sich nach Bedeutung und Umfang der Anstalt; Folge: sie ist nach der Verordnung Eingabe (für mittlere und höhere Schulen `gruppeMittlereHoehere`)
@nicht-modelliert p58/abs2/satz2: Anmerkung zum aufgehobenen Abs 3, kein Normtext
@nicht-modelliert p57/abs9a/z3: Ermittlung der Schülerzahl nach § 207n Abs 3 BDG; Folge: die Schülerzahlen sind Eingabe
@nicht-modelliert p57/abs8: Die Abs 1 bis 7 gelten sinngemäß für zu Direktorinnen und Direktoren ernannte Institutsleiter und Konviktsleiter; `leiterZulage` wird für sie gleich gerufen, ohne eigene Rechtsfolge

Mutation (`tools/mutiere.py`): 14 Überlebende im ersten Lauf, alle durch Beispiele getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 58 Abs 1, 2 GehG 1956, VwGH Ra 2017/12/0032, 2009/12/0157 | `gehg_leiter_stufe_nach_bda`, `gehg_leiter_abschmelzung`, `gehg_leiter_funktionszeit`

namespace AustrianLawLean.GehG.Leiterzulage

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-- Die fünf Verwendungsgruppen-Spalten des § 57 Abs 2 (lit a bis e). -/
inductive VG
  | lph | l1 | l2a2 | l2a1L2b1 | l3
  deriving DecidableEq, Repr

/-- Die Dienstzulagengruppen I bis VI (VI nur in L 3). -/
inductive Gruppe
  | i | ii | iii | iv | v | vi
  deriving DecidableEq, Repr

def gruppenNummer : Gruppe → Nat
  | .i => 0 | .ii => 1 | .iii => 2 | .iv => 3 | .v => 4 | .vi => 5

/-! ## Beträge (§ 57 Abs 2) -/

/-- § 57 Abs 2: Dienstzulage in Cent je Gruppe I bis V (L 3: bis VI) und Stufe 1 bis 3. -/
def tabelle : VG → List (Nat × Nat × Nat)
  | .lph => [(126260, 134930, 143320), (113560, 121510, 129020), (100990, 107910, 114560), (88260, 94480, 100390), (75830, 80900, 85940)]
  | .l1 => [(112690, 120320, 127680), (101280, 108500, 114980), (90020, 96360, 102280), (78720, 84220, 89570), (67610, 72230, 76700)]
  | .l2a2 => [(51560, 55770, 59930), (42330, 45660, 49110), (33940, 36540, 39150), (28460, 30470, 32640), (23700, 25420, 27160)]
  | .l2a1L2b1 => [(40160, 43760, 47240), (33810, 36690, 39150), (28320, 30470, 32640), (23540, 25550, 27160), (17050, 18360, 19510)]
  | .l3 => [(31800, 32510, 34510), (23540, 24410, 26160), (22090, 22700, 24000), (15890, 16320, 17340), (11100, 11420, 11990), (7810, 8070, 8830)]

def stufenwert (z : Nat × Nat × Nat) : Nat → Option Nat
  | 1 => some z.1 | 2 => some z.2.1 | 3 => some z.2.2 | _ => none

/-- § 57 Abs 2: Betrag der Dienstzulage; `none`: Gruppe VI außerhalb L 3 oder Stufe außerhalb 1 bis 3. @key p57/abs2 -/
def betrag (v : VG) (g : Gruppe) (stufe : Nat) : Option Nat := ((tabelle v)[gruppenNummer g]?).bind (fun z => stufenwert z stufe)

example : betrag .lph .i 1 = some 126260 ∧ betrag .l1 .v 3 = some 76700 ∧ betrag .l2a2 .iii 2 = some 36540 ∧ betrag .l2a1L2b1 .ii 3 = some 39150 ∧
    betrag .l3 .vi 3 = some 8830 ∧ betrag .l1 .vi 1 = none ∧ betrag .l1 .i 0 = none ∧ betrag .l1 .i 4 = none := by decide

example : (tabelle .lph).map (fun z => z.1 + z.2.1 + z.2.2) = [404510, 364090, 323460, 283130, 242670] ∧
    (tabelle .l1).map (fun z => z.1 + z.2.1 + z.2.2) = [360690, 324760, 288660, 252510, 216540] ∧
    (tabelle .l2a2).map (fun z => z.1 + z.2.1 + z.2.2) = [167260, 137100, 109630, 91570, 76280] ∧
    (tabelle .l2a1L2b1).map (fun z => z.1 + z.2.1 + z.2.2) = [131160, 109650, 91430, 76250, 54920] ∧
    (tabelle .l3).map (fun z => z.1 + z.2.1 + z.2.2) = [98820, 74110, 68790, 49550, 34510, 24710] := by decide

example : betrag .l1 .iv 1 = some 78720 ∧ betrag .lph .iv 2 = some 94480 := by decide

/-! ## Stufe nach dem Besoldungsdienstalter (§ 57 Abs 2a) -/

/-- Verwendungsgruppe für die Schwellen des Abs 2a (L 2b 1 hat eigene). -/
inductive Schwelle
  | lphL1L2a | l2b1 | l3
  deriving DecidableEq, Repr

/-- § 57 Abs 2a: Die Stufe nach dem Besoldungsdienstalter in Monaten: L PH, L 1, L 2a: 2 nach 13½, 3 nach 21½ Jahren; L 2b 1: 14½ und 22½; L 3: 19
    und 29; sonst Stufe 1. @key p57/abs2a/satz1 @key p57/abs2a/z1/satz1 @key p57/abs2a/z1/lita @key p57/abs2a/z1/litb @key p57/abs2a/z1/litc
    @key p57/abs2a/z2/satz1 @key p57/abs2a/z2/lita @key p57/abs2a/z2/litb @key p57/abs2a/z2/litc @key p57/abs2a/s1 -/
def stufe (s : Schwelle) (bdaMonate : Nat) : Nat :=
  let (z2, z3) := match s with | .lphL1L2a => (162, 258) | .l2b1 => (174, 270) | .l3 => (228, 348)
  if z3 ≤ bdaMonate then 3 else if z2 ≤ bdaMonate then 2 else 1

/-- Befund (alle Schwellen beidseitig). -/
theorem gehg_leiter_stufe_nach_bda :
    stufe .lphL1L2a 161 = 1 ∧ stufe .lphL1L2a 162 = 2 ∧ stufe .lphL1L2a 257 = 2 ∧ stufe .lphL1L2a 258 = 3 ∧ stufe .l2b1 173 = 1 ∧
    stufe .l2b1 174 = 2 ∧ stufe .l2b1 269 = 2 ∧ stufe .l2b1 270 = 3 ∧ stufe .l3 227 = 1 ∧ stufe .l3 228 = 2 ∧ stufe .l3 347 = 2 ∧
    stufe .l3 348 = 3 ∧ stufe .l3 0 = 1 := by decide

/-! ## Funktionszeit (§ 57 Abs 3 und 4) -/

/-- Zeit in der Funktion in Monaten: `voll` zählt ganz, `zweiDrittel` zu zwei Dritteln. -/
structure Zeit where
  voll : Nat
  zweiDrittel : Nat

/-- Anrechenbare Zeit in Dritteln von Monaten. -/
def drittel (z : Zeit) : Nat := 3 * z.voll + 2 * z.zweiDrittel

/-- § 57 Abs 3 (L 1): Erhöhung in Promille nach 6, 10 und 14 Jahren: 15, 25, 40 %. In `voll` zählen Leitung, pädagogische Expositurleitung und
    Inspektionsfunktion im vollen Beschäftigungsausmaß (auch Betrauung), in `zweiDrittel` Funktionen mit Zulage nach § 58 Abs 1, § 71 Abs 4 oder § 169 Abs 2.
    @key p57/abs3 -/
def erhoehungL1 (z : Zeit) : Nat :=
  if 3 * 168 ≤ drittel z then 400 else if 3 * 120 ≤ drittel z then 250 else if 3 * 72 ≤ drittel z then 150 else 0

/-- § 57 Abs 4 (L 2): Erhöhung nach 8, 12 und 16 Jahren. In `zweiDrittel` zählen Zeiten der Leitung mit Zulage nach Abs 2 lit d und mit Zulage
    nach § 58 Abs 1 für die Leitung mit Zulage nach lit c; Betrauungen, Expositur- und Inspektionszeiten zählen voll (Satz 2).
    @key p57/abs4/satz1 @key p57/abs4/satz2 -/
def erhoehungL2 (z : Zeit) : Nat :=
  if 3 * 192 ≤ drittel z then 400 else if 3 * 144 ≤ drittel z then 250 else if 3 * 96 ≤ drittel z then 150 else 0

/-- Befund: L 1 ab 6 Jahren, L 2 ab 8; zwei Drittel-Zeiten zählen anteilig. -/
theorem gehg_leiter_funktionszeit :
    erhoehungL1 ⟨71, 0⟩ = 0 ∧ erhoehungL1 ⟨72, 0⟩ = 150 ∧ erhoehungL1 ⟨119, 0⟩ = 150 ∧ erhoehungL1 ⟨120, 0⟩ = 250 ∧
    erhoehungL1 ⟨167, 0⟩ = 250 ∧ erhoehungL1 ⟨168, 0⟩ = 400 ∧ erhoehungL1 ⟨0, 108⟩ = 150 ∧ erhoehungL1 ⟨0, 107⟩ = 0 ∧
    erhoehungL2 ⟨95, 0⟩ = 0 ∧ erhoehungL2 ⟨96, 0⟩ = 150 ∧ erhoehungL2 ⟨143, 0⟩ = 150 ∧ erhoehungL2 ⟨144, 0⟩ = 250 ∧
    erhoehungL2 ⟨191, 0⟩ = 250 ∧ erhoehungL2 ⟨192, 0⟩ = 400 := by decide

/-! ## Erhöhung für große Anstalten (§ 57 Abs 6) -/

/-- § 57 Abs 6: Erhöhung in Promille für Leiter der größten Anstalten der Gruppe I: nur wenn die Verordnung sie vorsieht (`voPromille`, 0 = nicht,
    höchstens 150); mit mehr als 40 Klassen 200 (41 bis 50), 225 (51 bis 60), 250 (über 60) statt 15 %; an Berufsschulen die Klassenzahlen um je
    20 höher. `none`: die Verordnung nennt mehr als 15 %, oder mehr als 40 Klassen bei weniger als 15 % (Satz 2 ersetzt nur „die Erhöhung um 15 vH“). @key p57/abs6/satz1 @key p57/abs6/satz2 @key p57/abs6/z1 @key p57/abs6/z2
    @key p57/abs6/z3 @key p57/abs6/s1 -/
def erhoehungGross (g : Gruppe) (voPromille klassen : Nat) (berufsschule : Bool) : Option Nat :=
  if g ≠ .i || voPromille = 0 then some 0
  else if 150 < voPromille then none
  else
    let b := if berufsschule then 20 else 0
    if klassen ≤ 40 + b then some voPromille
    else if voPromille ≠ 150 then none
    else if 60 + b < klassen then some 250 else if 50 + b < klassen then some 225 else some 200

example : erhoehungGross .i 150 40 false = some 150 ∧ erhoehungGross .i 150 41 false = some 200 ∧ erhoehungGross .i 150 50 false = some 200 ∧
    erhoehungGross .i 150 51 false = some 225 ∧ erhoehungGross .i 150 60 false = some 225 ∧ erhoehungGross .i 150 61 false = some 250 ∧
    erhoehungGross .i 150 60 true = some 150 ∧ erhoehungGross .i 150 61 true = some 200 ∧ erhoehungGross .i 150 81 true = some 250 ∧
    erhoehungGross .i 150 71 true = some 225 ∧ erhoehungGross .i 75 30 false = some 75 ∧ erhoehungGross .ii 150 70 false = some 0 ∧
    erhoehungGross .i 0 70 false = some 0 ∧ erhoehungGross .i 75 40 false = some 75 ∧ erhoehungGross .i 75 41 false = none ∧
    erhoehungGross .i 149 61 false = none ∧ erhoehungGross .i 151 70 false = none := by decide

/-! ## Die Dienstzulage (§ 57 Abs 1 bis 6) -/

/-- § 57 Abs 1: Ist die geleitete Einrichtung eine Unterrichtsanstalt? Ein reines Bundesschülerheim ohne Schulbetrieb nicht (VwGH Ra 2017/12/0032). -/
def istUnterrichtsanstalt (schulbetrieb : Bool) : Wertung := Wertung.ofBool schulbetrieb

/-- Wendet die Erhöhungen auf den Grundbetrag an (additiv in Promille des Betrags), ab- und aufgerundet. -/
def mitErhoehung (b promille : Nat) : Nat × Nat := abUndAuf (b * (1000 + promille)) 1000

/-- Verwendungsgruppe der leitenden Lehrperson. -/
inductive LeiterVG
  | lph | l1 | l2a2 | l2a1 | l2b1 | l3
  deriving DecidableEq, Repr

def spalte : LeiterVG → VG
  | .lph => .lph | .l1 => .l1 | .l2a2 => .l2a2 | .l2a1 => .l2a1L2b1 | .l2b1 => .l2a1L2b1 | .l3 => .l3

def schwellenKlasse : LeiterVG → Schwelle
  | .l2b1 => .l2b1 | .l3 => .l3 | _ => .lphL1L2a

/-- § 57 Abs 1, 2, 2a, 3, 4, 5, 6 und 8: Dienstzulage der Leitung in Cent (ab-, aufgerundet). `hoehereLehranstalt`: eine L-2a-2-Leitung an einer
    höheren Lehranstalt erhält die Beträge der lit b wie nach Überstellung in L 1; ob dann Erhöhungen dazukommen, ist offen (`none`).
    `voPromille`: Erhöhung nach Abs 6 laut Verordnung; `klassen` gezählt nach der Verordnung. `none`: keine Unterrichtsanstalt, Gruppe ohne
    Betrag oder offen. Die Gehälter der Direktorinnen und Direktoren von Instituten und Konvikten sinngemäß (Abs 8).
    @key p57/abs1/satz1 @key p57/abs1/satz3 @key p57/abs5 -/
def leiterZulage (v : LeiterVG) (g : Gruppe) (bdaMonate : Nat) (zeit : Zeit) (voPromille klassen : Nat) (berufsschule hoehereLehranstalt
    unterrichtsanstalt : Bool) : Option (Nat × Nat) :=
  if !unterrichtsanstalt then none
  else
    let erh : Nat := match v with
      | .l1 => erhoehungL1 zeit
      | .l2a2 | .l2a1 | .l2b1 => erhoehungL2 zeit
      | _ => 0
    let lit := if v = .l2a2 && hoehereLehranstalt then VG.l1 else spalte v
    if v = .l2a2 && hoehereLehranstalt && erh ≠ 0 then none
    else
      match betrag lit g (stufe (schwellenKlasse v) bdaMonate), erhoehungGross g voPromille klassen berufsschule with
      | some b, some gr => some (mitErhoehung b (erh + gr))
      | _, _ => none

example : leiterZulage .l1 .i 258 ⟨72, 0⟩ 0 30 false false true = some (146832, 146832) ∧
    leiterZulage .l1 .i 100 ⟨0, 0⟩ 150 45 false false true = some (135228, 135228) ∧
    leiterZulage .l2a2 .i 0 ⟨0, 0⟩ 0 10 false true true = some (112690, 112690) ∧
    leiterZulage .l2a2 .i 0 ⟨96, 0⟩ 0 10 false true true = none ∧ leiterZulage .l2a2 .i 0 ⟨96, 0⟩ 0 10 false false true = some (59294, 59294) ∧
    leiterZulage .l2b1 .ii 174 ⟨0, 0⟩ 0 10 false false true = some (36690, 36690) ∧ leiterZulage .l2a1 .ii 174 ⟨0, 0⟩ 0 10 false false true = some (36690, 36690) ∧
    leiterZulage .l3 .v 0 ⟨168, 0⟩ 0 10 false false true = some (11100, 11100) ∧ leiterZulage .lph .i 300 ⟨168, 0⟩ 0 10 false false true = some (143320, 143320) ∧
    leiterZulage .l1 .vi 0 ⟨0, 0⟩ 0 10 false false true = none ∧ leiterZulage .l1 .i 0 ⟨0, 0⟩ 0 10 false false false = none ∧
    istUnterrichtsanstalt true = .ja ∧ istUnterrichtsanstalt false = .nein := by decide

/-! ## Verordnung: mittlere und höhere Schulen -/

/-- § 2 Abs 1 Z 5 der Schulleiter-Zulagenverordnung: Gruppe nach der gezählten Klassenzahl (ab 1). -/
def gruppeMittlereHoehere (klassen : Nat) : Option Gruppe :=
  if klassen = 0 then none else if 12 < klassen then some .i else if 9 ≤ klassen then some .ii else if klassen = 8 then some .iii
  else if 4 ≤ klassen then some .iv else some .v

/-- § 3 Abs 1 Z 5 der Verordnung: Erhöhung der Gruppe I für mittlere und höhere Schulen: über 22 Klassen 7,5 %, über 30 Klassen 15 %. -/
def erhoehungVOMittlereHoehere (klassen : Nat) : Nat := if 30 < klassen then 150 else if 22 < klassen then 75 else 0

/-- § 4 Z 10 der Verordnung und § 57 Abs 7: Klassen einschließlich der halb gezählten Gruppen des Betreuungsteils (Bruchteil aufgerundet); für die
    Zulagen der Funktionen des § 58 Abs 1 an ganztägigen Schulformen ohne die Betreuungsgruppen. @key p57/abs7 -/
def gezaehlteKlassen (klassen betreuungsgruppen : Nat) (fuerStellvertretung : Bool) : Nat :=
  if fuerStellvertretung then klassen else klassen + (betreuungsgruppen + 1) / 2

example : gruppeMittlereHoehere 0 = none ∧ gruppeMittlereHoehere 3 = some .v ∧ gruppeMittlereHoehere 4 = some .iv ∧ gruppeMittlereHoehere 7 = some .iv ∧
    gruppeMittlereHoehere 8 = some .iii ∧ gruppeMittlereHoehere 9 = some .ii ∧ gruppeMittlereHoehere 12 = some .ii ∧ gruppeMittlereHoehere 13 = some .i ∧
    erhoehungVOMittlereHoehere 22 = 0 ∧ erhoehungVOMittlereHoehere 23 = 75 ∧ erhoehungVOMittlereHoehere 30 = 75 ∧ erhoehungVOMittlereHoehere 31 = 150 ∧
    gezaehlteKlassen 10 3 false = 12 ∧ gezaehlteKlassen 10 4 false = 12 ∧ gezaehlteKlassen 10 3 true = 10 := by decide

/-! ## Schulcluster (§ 57 Abs 9 und 9a) -/

/-- § 57 Abs 9 und 9a: Zahl der Gruppen eines Clusters: je Schule auf ganze Gruppen zu `teiler` Schülerinnen und Schülern aufgerundet, dann summiert
    (`teiler` 20, an Sonderschulen nach LDG 6,5, deshalb doppelt angegeben: Schülerzahl·2 durch 13). -/
def gruppenZahl (schuelerJeSchule : List Nat) : Nat := (schuelerJeSchule.map (fun n => (n + 19) / 20)).sum

/-- § 57 Abs 9a Z 1 und 2: Gruppen je 6,5 Schülerinnen und Schüler der Sonderschule, je 20 an den übrigen Pflichtschulen, aufgerundet und
    summiert. @key p57/abs9a/z1 @key p57/abs9a/z2 -/
def gruppenZahlLdg (sonderschulen uebrige : List Nat) : Nat :=
  (sonderschulen.map (fun n => (2 * n + 12) / 13)).sum + gruppenZahl uebrige

/-- § 57 Abs 9: Dienstzulage der Leitung eines Schulclusters nach BDG: Beträge der lit b (L 1), Gruppe I, Stufe nach Abs 2a; Abs 3 und 4 sind
    anzuwenden (`erhoehung` in Promille, `erhoehungL1` oder `erhoehungL2` je nach Verwendungsgruppe), Abs 6 mit der Zahl der Gruppen zu 20 statt der
    Klassen. `s`: Schwellen des Abs 2a der eigenen Verwendungsgruppe. `voPromille`: Erhöhung nach Abs 6 Satz 1. @key p57/abs9 -/
def clusterZulageBdg (s : Schwelle) (bdaMonate erhoehung voPromille gruppen : Nat) : Option (Nat × Nat) :=
  match betrag .l1 .i (stufe s bdaMonate), erhoehungGross .i voPromille gruppen false with
  | some b, some gr => some (mitErhoehung b (erhoehung + gr))
  | _, _ => none

example : gruppenZahlLdg [7] [] = 2 := by decide

/-- Tabelle des § 106 Abs 2 Z 10 LDG für die Gruppen I und IV (Stufen 1 bis 3). -/
def ldgZ10 (gross : Bool) : Nat × Nat × Nat := if gross then (82640, 88260, 93740) else (56470, 60380, 64140)

example : ldgZ10 true = (82640, 88260, 93740) ∧ ldgZ10 false = (56470, 60380, 64140) := by decide

/-- § 57 Abs 9a Satz 1 und 2: Dienstzulage der Leitung eines Schulclusters nach § 26d LDG: Beträge der Z 10 mit Stufe nach Abs 2a, Gruppe I über
    200 Schülerinnen und Schüler, sonst IV; dazu die Erhöhungen der Abs 3 oder 4 (`erhoehung` in Promille) und bei mehr als 40 Gruppen die des Abs 6
    Satz 2 (ohne Verordnung, siehe Spannungen). `s`: Schwellen des Abs 2a der eigenen Verwendungsgruppe. @key p57/abs9a/satz1 -/
def clusterZulageLdg (s : Schwelle) (schueler bdaMonate erhoehung gruppen : Nat) : Option (Nat × Nat) :=
  let g : Gruppe := if 200 < schueler then .i else .iv
  match stufenwert (ldgZ10 (decide (200 < schueler))) (stufe s bdaMonate),
      (if gruppen ≤ 40 then some 0 else erhoehungGross g 150 gruppen false) with
  | some b, some gr => some (mitErhoehung b (erhoehung + gr))
  | _, _ => none

example : gruppenZahl [200, 21, 1] = 13 ∧ gruppenZahlLdg [13, 14] [20, 21] = 8 ∧ clusterZulageBdg .lphL1L2a 258 150 0 10 = some (146832, 146832) ∧
    clusterZulageBdg .lphL1L2a 0 0 150 41 = some (135228, 135228) ∧ clusterZulageBdg .l2b1 258 150 0 10 = some (138368, 138368) ∧
    clusterZulageLdg .lphL1L2a 201 0 0 10 = some (82640, 82640) ∧
    clusterZulageLdg .lphL1L2a 200 0 0 10 = some (56470, 56470) ∧ clusterZulageLdg .lphL1L2a 201 258 150 10 = some (107801, 107801) ∧
    clusterZulageLdg .l2b1 201 258 0 10 = some (88260, 88260) ∧ clusterZulageLdg .lphL1L2a 201 0 0 40 = some (82640, 82640) ∧
    clusterZulageLdg .lphL1L2a 201 0 0 41 = some (99168, 99168) ∧
    clusterZulageLdg .lphL1L2a 200 0 0 41 = some (56470, 56470) := by decide

/-! ## Auflassung, Ende der Funktion, Abschmelzung, mehrere Schulen (§ 57 Abs 10 bis 13) -/

/-- Der niedrigste in der Spalte (Verwendungsgruppe) für die Stufe vorgesehene Betrag. -/
def niedrigster (v : VG) (st : Nat) : Option Nat :=
  ((tabelle v).filterMap (fun z => stufenwert z st)).foldl (fun acc b => some (acc.elim b (min b))) none

/-- § 57 Abs 10 Satz 1 und 2 sowie Abs 11 Schlussteil Satz 1 und 2: 50 % des niedrigsten Betrags der Verwendungsgruppe und Stufe, mit der Erhöhung
    der Abs 3 oder 4 (`erhoehung` in Promille), ohne weitere; ab- und aufgerundet. @key p57/abs10/satz1 @key p57/abs10/satz2
    @key p57/abs11/s1/satz1 @key p57/abs11/s1/satz2 -/
def haelftige (v : VG) (st erhoehung : Nat) : Option (Nat × Nat) :=
  (niedrigster v st).map (fun b => abUndAuf (b * (1000 + erhoehung)) 2000)

/-- § 57 Abs 10 Satz 3 Z 1 und 2: Erlöschen mit Ablauf des zwölften auf die Auflassung folgenden Monats, wenn sich die Leitung in diesen zwölf
    Monaten nicht um eine Leiter- oder Lehrerplanstelle beworben hat (`beworben`), sonst mit Ablauf des zwölften auf die letzte Bewerbung
    (`letzte`) folgenden Monats. Ergebnis: der erste Tag ohne Anspruch. @key p57/abs10/satz3 @key p57/abs10/z1 @key p57/abs10/z2 -/
def erloschenAb (auflassung : Datum) (beworben : Bool) (letzte : Datum) : Datum :=
  let anker := if beworben then letzte else auflassung
  plusMonate ⟨anker.jahr, anker.monat, 1⟩ 13

/-- Gründe des Endes nach Abs 11 Z 1 bis 3. -/
inductive EndGrund
  | p207kBdgAlt | p26aLdgAlt | p26aLldg | p207iBdg | p26bAbs5Ldg | anderes
  deriving DecidableEq, Repr

/-- § 57 Abs 11: Endet die Leitung aus einem dieser Gründe, gebührt 50 %; andere Enden regelt Abs 11 nicht. @key p57/abs11/satz1 @key p57/abs11/z1
    @key p57/abs11/z2 @key p57/abs11/z3 -/
def abs11Grund : EndGrund → Bool
  | .anderes => false | _ => true

/-- § 57 Abs 11 Schlussteil Satz 3: Anspruch erlischt mit Ablauf des zwölften auf das Enden folgenden Monats; Ergebnis: der erste Tag ohne
    Anspruch. @key p57/abs11/s1/satz3 -/
def erloschenAbNachEnde (ende : Datum) : Datum := plusMonate ⟨ende.jahr, ende.monat, 1⟩ 13

/-- Maßnahmen, mit denen der Anspruch nach Abs 12 vorzeitig endet (Z 3 lit a bis d). -/
inductive Massnahme
  | leitungsplanstelle | inspektion | praxisschulleitung | andereBesoldungsgruppe
  deriving DecidableEq, Repr

/-- § 57 Abs 12: Prozent der am Tag vor Errichtung des Clusters gebührenden Dienstzulage im `jahr`-ten Jahr nach Ende der Funktion (ab 1): 100 in den
    Jahren 1 bis 3, dann 90, 75, 50; ab dem 7. Jahr 0. Ohne Erhöhung nach Abs 3 oder 4 weiter (Z 1). Eine der Maßnahmen der Z 3 beendet ihn.
    @key p57/abs12/satz1 @key p57/abs12/z1 @key p57/abs12/z2/satz1 @key p57/abs12/z2/lita @key p57/abs12/z2/litb @key p57/abs12/z2/litc
    @key p57/abs12/z3/satz1 @key p57/abs12/z3/lita @key p57/abs12/z3/litb @key p57/abs12/z3/litc @key p57/abs12/z3/litd -/
def nachClusterProzent (jahr : Nat) (massnahme : Option Massnahme) : Nat :=
  if massnahme.isSome || jahr = 0 || 6 < jahr then 0
  else if jahr ≤ 3 then 100 else if jahr = 4 then 90 else if jahr = 5 then 75 else 50

/-- Befund: Die Abschmelzung nach Errichtung eines Schulclusters. -/
theorem gehg_leiter_abschmelzung :
    nachClusterProzent 3 none = 100 ∧ nachClusterProzent 4 none = 90 ∧ nachClusterProzent 5 none = 75 ∧ nachClusterProzent 6 none = 50 ∧
    nachClusterProzent 7 none = 0 ∧ nachClusterProzent 1 (some .inspektion) = 0 := by decide

/-- § 57 Abs 13: Zusätzliche Leitung weiterer Schulen: eine Zulage, bemessen wie für eine einzige Schule, nicht je Schule eine. Gerechnet für mittlere
    und höhere Schulen: Gruppe und Erhöhung nach der Verordnung aus den zusammengezählten Klassen. `none`: wie bei `leiterZulage`, oder keine
    Klassen. @key p57/abs13/satz1 @key p57/abs13/satz2 -/
def mehrereSchulen (v : LeiterVG) (bdaMonate : Nat) (zeit : Zeit) (klassenJeSchule : List Nat) : Option (Nat × Nat) :=
  let k := klassenJeSchule.sum
  (gruppeMittlereHoehere k).bind (fun g => leiterZulage v g bdaMonate zeit (erhoehungVOMittlereHoehere k) k false false true)

example : niedrigster .l1 3 = some 76700 ∧ niedrigster .l3 1 = some 7810 ∧ niedrigster .lph 2 = some 80900 ∧
    haelftige .l1 3 0 = some (38350, 38350) ∧ haelftige .l1 1 150 = some (38875, 38876) ∧ haelftige .l3 1 0 = some (3905, 3905) ∧
    haelftige .l1 0 0 = none := by decide

example : erloschenAb ⟨2027, 3, 15⟩ false ⟨2028, 1, 31⟩ = ⟨2028, 4, 1⟩ ∧ erloschenAb ⟨2027, 3, 15⟩ true ⟨2028, 1, 31⟩ = ⟨2029, 2, 1⟩ ∧
    erloschenAbNachEnde ⟨2027, 8, 31⟩ = ⟨2028, 9, 1⟩ ∧ abs11Grund .p207kBdgAlt = true ∧ abs11Grund .p26bAbs5Ldg = true ∧
    abs11Grund .anderes = false ∧ nachClusterProzent 0 none = 0 := by decide

example : mehrereSchulen .l1 0 ⟨0, 0⟩ [8, 5] = some (112690, 112690) ∧ mehrereSchulen .l1 0 ⟨0, 0⟩ [4, 5] = some (101280, 101280) ∧
    mehrereSchulen .l1 0 ⟨0, 0⟩ [20, 11] = some (129593, 129594) ∧ mehrereSchulen .l1 0 ⟨0, 0⟩ [] = none := by decide

example : mehrereSchulen .l1 0 ⟨0, 0⟩ [30, 15] = some (135228, 135228) ∧ mehrereSchulen .l2a2 0 ⟨0, 0⟩ [8, 5] = some (51560, 51560) := by decide

/-! ## Stellvertretungen und Funktionen (§ 58 Abs 1 und 2) -/

/-- § 58 Abs 1 Z 1 bis 13. -/
inductive Funktion
  | stellvertretungInternatsschule | stellvertretungBerufsschule | erziehungsleitungInternatsschule | erziehungsleitungBlindenGehoerlosen
  | erziehungsleitungSchuelerheim | abteilungsvorstandTechnisch | abteilungsvorstandLandwirtschaft | abteilungsvorstandSport
  | abteilungsvorstandUebungskindergarten | abteilungsvorstandUebungsheim | fachvorstandWirtschaftModeTourismus | fachvorstandModeFachschule
  | fachvorstandHotelfachschule | andere
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Gebührt die Dienstzulage der Stellvertretung oder Leitung? @key p58/abs1/satz1 @key p58/abs1/z1 @key p58/abs1/z2 @key p58/abs1/z3
    @key p58/abs1/z4 @key p58/abs1/z5 @key p58/abs1/z6 @key p58/abs1/z7 @key p58/abs1/z8 @key p58/abs1/z9 @key p58/abs1/z10 @key p58/abs1/z11
    @key p58/abs1/z12 @key p58/abs1/z13 -/
def zulageAbs1 (f : Funktion) : Bool := f ≠ .andere

/-- § 58 Abs 2 Satz 1: Zwei Drittel der Zulage, die der Person als Leiterin nach § 57 Abs 1 und 8 zustünde (Beträge nach Abs 2 und 2a, dazu eine
    Erhöhung nach Abs 6 bis höchstens 15 %, ohne Abs 3 und 4). @key p58/abs2/satz1 @key p57/abs6/s1 -/
def stellvertretungsZulage (f : Funktion) (v : LeiterVG) (g : Gruppe) (bdaMonate voPromille klassen : Nat) (berufsschule : Bool) :
    Option (Nat × Nat) :=
  if !zulageAbs1 f then none
  else
    match betrag (spalte v) g (stufe (schwellenKlasse v) bdaMonate), erhoehungGross g voPromille klassen berufsschule with
    | some b, some gr => some (abUndAuf (2 * b * (1000 + min gr 150)) 3000)
    | _, _ => none

example : zulageAbs1 .fachvorstandHotelfachschule = true ∧ zulageAbs1 .andere = false ∧
    stellvertretungsZulage .stellvertretungBerufsschule .l1 .i 0 0 10 true = some (75126, 75127) ∧
    stellvertretungsZulage .abteilungsvorstandSport .l1 .i 0 150 61 false = some (86395, 86396) ∧
    stellvertretungsZulage .stellvertretungBerufsschule .l2a1 .ii 174 0 10 true = some (24460, 24460) ∧
    stellvertretungsZulage .andere .l1 .i 0 0 10 false = none := by decide

example : stellvertretungsZulage .abteilungsvorstandSport .l1 .i 0 75 35 false = some (80761, 80762) := by decide

end AustrianLawLean.GehG.Leiterzulage
