import AustrianLawLean.GehG.LehrpersonenGehalt
import AustrianLawLean.GehG.Leiterzulage
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# GehG 1956 §§ 59, 59d, 59e, 60: Dienstzulagen der Lehrpersonen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 59 (`NOR40274379`),
§ 59d (`NOR40072608`), § 59e (`NOR40206497`), § 60 (`NOR40274384`).

Zitate:
* **§ 59d GehG:** „Die Dienstzulagen nach den §§ 57 bis 59c, 71 und 71a und die Ergänzungszulagen nach § 58 Abs. 8 sind ruhegenussfähig.“
* **§ 60 Abs 2 GehG:** „Die Dienstzulage nach Abs. 1 beträgt jedoch höchstens den Unterschied zwischen dem Gehalt (einschließlich einer allfälligen
  Dienstalterszulage) des Lehrers und“
* **§ 59 Abs 8 GehG (Auszug):** „wenn sie die Zusatzprüfung aus Didaktik abgelegt und eine vierjährige einschlägige Berufs- oder Lehrpraxis
  zurückgelegt haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Lehrerinnen und Lehrer als Bundesbeamtinnen und Bundesbeamte (Verwendungsgruppen L). Nicht Vertragslehrpersonen, nicht
Landeslehrpersonen (für sie gilt das GehG nur mit den Maßgaben des LDG, die hier nicht gerechnet sind). Beträge in Cent je Monat.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, VwGH, nur Rechtssätze): „GehG 1956 §59“ (78 Treffer, die ersten 20 gesichtet), „GehG 1956 §60“ (9);
Justiz und VfGH nicht abgefragt.
* **VwGH Ra 2017/12/0032** (Rechtssätze 1 und 2): Wer zwei Schulen leitet, die getrennte Unterrichtsanstalten sind, erhält zwei Dienstzulagen;
  sind sie organisatorisch eng verflochten, gelten sie besoldungsrechtlich als eine. Zu § 59 Abs 1 mit § 57 Abs 1 (`anzahlLeiterzulagen`).

## Spannungen

**Wortlautfragen:**
* § 60 Abs 2: Ist das Vergleichsgehalt nicht höher als das eigene, nennt der Text keine Rechtsfolge; die Funktion liefert nichts (offen).

## Befunde

* Die Erfordernisse der Dienstzulagen an Kindergärten und Horten (§ 59 Abs 11, 12) zählen die Zulagenstufe erst nach dem 7. Monat des zweiten Jahres in
  der Gehaltsstufe (`gehg_zulagenstufe_sonderpaedagogik`).

## Annahmen

* Anteile werden ab- und aufgerundet ausgegeben; der Text nennt keine Rundung.
* Das Gehalt der Verwendungsgruppe, in die eine Überstellung erfolgen würde, und die dort erreichte Gehaltsstufe (bei der Differenz L 2a 2 zu L 1 nach
  § 59e mit dem abweichenden Vorbildungsausgleich) sind Eingaben der aufrufenden Stelle.
* Für die Zulagenstufe in § 59 Abs 11 und 12 zählt „2. Jahr 7. Monat“ als 18 volle Monate in der Gehaltsstufe.

## Nicht modelliert

* § 59 Abs 1 Halbsatz 2 (die Klassen einer Expositur sind wie die einer selbständigen Schule zu zählen): betrifft die Einreihung in die
  Dienstzulagengruppe, die die Schulleiter-Zulagenverordnung regelt; nicht gerechnet.
* Die Beträge der Dienstzulagen nach §§ 57 und 58 selbst (Abs 1) stehen in `GehG.Leiterzulage` und `GehG.LehrpersonenGehalt`; hier wird nur bestimmt,
  welcher Paragraf gilt.
* § 59 Abs 2 Satz 2 ist ein Aufhebungsvermerk (Abs 3), Abs 12 Satz 1 ein zweiter (Abs 13); kein eigener Inhalt.

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 308 Mutanten, 264 gültig, 262 getötet, 2 überlebt. Die Überlebenden sind durch zusätzliche Beispiele
getötet (Nachprüfung der betroffenen Definitionen ohne Überlebende).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 59d, 59e, 60 GehG 1956 | `gehg_zulagenstufe_sonderpaedagogik`, `gehg_dienstzulage60_gedeckelt`

namespace AustrianLawLean.GehG.LehrerDienstzulagen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)
open AustrianLawLean.GehG.LehrpersonenGehalt

/-! ## Gehaltsvergleich -/

/-- Gehalt samt Dienstalterszulage (§§ 55, 56) in der Gruppe, Stufe und nach `monate` in der höchsten Stufe; `none`: Stufe ohne Betrag. -/
def gehaltSamtDaz (g : LGruppe) (stufe monateHoechsteStufe : Nat) : Option Nat :=
  (gehalt g stufe).map (fun x => x + if stufe = hoechsteStufe g then dienstalterszulage g monateHoechsteStufe else 0)

example : gehaltSamtDaz .l1 16 48 = some 775500 ∧ gehaltSamtDaz .l1 15 48 = some 692070 ∧ gehaltSamtDaz .l1 16 0 = some 719590 ∧
    gehaltSamtDaz .l1 17 48 = none := by decide

/-- Unterschiedsbetrag `vergleich − eigen`; ist das Vergleichsgehalt nicht höher, nennt der Text nichts (`none`). -/
def unterschied (eigen vergleich : Nat) : Option Nat := if eigen < vergleich then some (vergleich - eigen) else none

example : unterschied 300000 310000 = some 10000 ∧ unterschied 300000 300000 = none ∧ unterschied 300000 290000 = none := by decide

/-- § 58 Abs 7 (hier angeordnet): Zulage im Verhältnis `teil / voll`, ab- und aufgerundet; `none`: `voll` ist 0 oder kleiner als `teil`. Anzuwenden
    auf die Zulagen des § 59 Abs 4a, 5 (sinngemäß) und 7 bis 12 und des § 60 Abs 2 und 3; § 59 Abs 6 ordnet sie nicht an.
    @key p59/abs7/s1/satz3 @key p59/abs8/s1/satz3 @key p59/abs9/s1/satz3 @key p59/abs10/s1/satz2 @key p59/abs11/s1/satz3
    @key p59/abs12/s1/satz3 @key p60/abs2/s1 @key p60/abs3/s1/satz3 -/
def anteilig (zulage teil voll : Nat) : Option (Nat × Nat) := anteiligeZulage zulage teil voll

/-! ## § 59 Abs 1 bis 4a: Leitung und Mitverwendung -/

/-- § 59 Abs 1: Wonach sich die Dienstzulage der betrauten Lehrperson richtet. -/
inductive Regelung where
  | paragraph57 | paragraph58 | keine
  deriving DecidableEq, Repr

/-- § 59 Abs 1: Bei Betrauung mit der Leitung einer Unterrichtsanstalt oder der pädagogischen Leitung eines Schulclusters oder einer Expositur gilt
    § 57, bei einer Funktion nach § 58 Abs 1 gilt § 58. Für die Dauer der Verwendung.
    @key p59/abs1 -/
def leitungsRegelung (leitung funktion58Abs1 : Bool) : Regelung :=
  if funktion58Abs1 then .paragraph58 else if leitung then .paragraph57 else .keine

example : leitungsRegelung true false = .paragraph57 ∧ leitungsRegelung false true = .paragraph58 ∧ leitungsRegelung false false = .keine ∧
    leitungsRegelung true true = .paragraph58 := by decide

/-- § 59 Abs 1 mit VwGH Ra 2017/12/0032: Zahl der Leiterzulagen bei `schulen` geleiteten Unterrichtsanstalten; organisatorisch eng verflochtene
    gelten als eine. `offen`, ob verflochten, ist bei mindestens zwei Schulen offen. -/
def anzahlLeiterzulagen (schulen : Nat) (engVerflochten : Wertung) : Option Nat :=
  if schulen ≤ 1 then some schulen
  else match engVerflochten with
    | .ja => some 1
    | .nein => some schulen
    | .offen => none

example : anzahlLeiterzulagen 2 .ja = some 1 ∧ anzahlLeiterzulagen 2 .nein = some 2 ∧ anzahlLeiterzulagen 2 .offen = none ∧
    anzahlLeiterzulagen 1 .offen = some 1 ∧ anzahlLeiterzulagen 0 .ja = some 0 := by decide

/-- § 59 Abs 2: Leitung einer Praxisschule, die einer Pädagogischen Hochschule eingegliedert ist: 837,90 €.
    @key p59/abs2 -/
def praxisschulLeitung (betraut : Bool) : Option Nat := if betraut then some 83790 else none

example : praxisschulLeitung true = some 83790 ∧ praxisschulLeitung false = none := by decide

/-- § 59 Abs 4 und 4a: Mitverwendung einer L-2a-2-Lehrperson an Pädagogischen Hochschulen, Studiengängen oder (Hochschul-)Lehrgängen, die die
    Erfordernisse für PH 2 erfüllt. Höhe: Unterschied zum Gehalt, das ihr als L-1-Lehrperson gebührte (`gehaltAlsL1`: bei Anwendung des § 64a von
    dieser Stellung aus, sonst bei Überstellung), im Anteil der Mitverwendung (`teil / voll`). `none`: Voraussetzungen fehlen, kein Unterschied
    oder Anteil unmöglich.
    @key p59/abs4 @key p59/abs4a -/
def mitverwendungZulage (l2a2 mitverwendetAnPH erfuelltPH2 : Bool) (gehaltEigen gehaltAlsL1 teil voll : Nat) : Option (Nat × Nat) :=
  if !(l2a2 && mitverwendetAnPH && erfuelltPH2) then none
  else (unterschied gehaltEigen gehaltAlsL1).bind (fun d => anteilig d teil voll)

example : mitverwendungZulage true true true 400000 430000 1 2 = some (15000, 15000) ∧
    mitverwendungZulage true true true 400000 430001 1 2 = some (15000, 15001) ∧
    mitverwendungZulage false true true 400000 430000 1 2 = none ∧ mitverwendungZulage true false true 400000 430000 1 2 = none ∧
    mitverwendungZulage true true false 400000 430000 1 2 = none ∧ mitverwendungZulage true true true 430000 400000 1 2 = none := by decide

/-! ## § 59 Abs 5 bis 7: höherwertige Verwendung ohne Ernennung -/

/-- § 59 Abs 5 Z 1 und 2: Dienstzulage L 2a 1 auf einem L-2a-2-Arbeitsplatz oder an einer Praxisschule einer PH (Z 1), L 2b 1 Werkerziehung an der
    Mittelschule in beiden Gegenständen nach Weiterbildung (Z 2); jeweils mit den Erfordernissen für L 2a 2: Unterschied zum Gehalt (samt
    Dienstalterszulage) in L 2a 2 in der Stufe, der sie bei Überstellung angehörte (`gehaltL2a2`).
    @key p59/abs5 -/
def zulageAbs5 (g : LGruppe) (erfuelltL2a2 platzL2a2OderPraxisschule werkerziehungMsBeideNachWeiterbildung : Bool) (gehaltEigen gehaltL2a2 : Nat) :
    Option Nat :=
  if erfuelltL2a2 && ((g = .l2a1 && platzL2a2OderPraxisschule) || (g = .l2b1 && werkerziehungMsBeideNachWeiterbildung))
  then unterschied gehaltEigen gehaltL2a2 else none

example : zulageAbs5 .l2a1 true true false 300000 320000 = some 20000 ∧ zulageAbs5 .l2b1 true false true 300000 320000 = some 20000 ∧
    zulageAbs5 .l2a1 false true false 300000 320000 = none ∧ zulageAbs5 .l2a1 true false true 300000 320000 = none ∧
    zulageAbs5 .l2b1 true true false 300000 320000 = none ∧ zulageAbs5 .l1 true true true 300000 320000 = none := by decide

/-- § 59 Abs 6: L 2b 1 mit den alten Erfordernissen für L 2b 2 oder L 2b 3 auf einem solchen Arbeitsplatz: Unterschied zum Gehalt in L 2a 1 bei
    Überstellung.
    @key p59/abs6 -/
def zulageAbs6 (g : LGruppe) (alteErfordernisse platzL2b2Oder3 : Bool) (gehaltEigen gehaltL2a1 : Nat) : Option Nat :=
  if g = .l2b1 && alteErfordernisse && platzL2b2Oder3 then unterschied gehaltEigen gehaltL2a1 else none

example : zulageAbs6 .l2b1 true true 250000 270000 = some 20000 ∧ zulageAbs6 .l2a1 true true 250000 270000 = none ∧
    zulageAbs6 .l2b1 false true 250000 270000 = none ∧ zulageAbs6 .l2b1 true false 250000 270000 = none := by decide

/-- § 59 Abs 7: L 3 oder L 2b 1 mit der Befähigung nach § 58 Abs 5 Z 3 oder 4 auf einem der dort genannten Arbeitsplätze ohne Ernennung auf
    eine entsprechende Planstelle: die Zulage nach § 58 Abs 6 der Verwendungsgruppe (`hoehereSchule`: Arbeitsplatz der Z 4), Erhöhung nur an
    Polytechnischen Schulen. Aliquot nach § 58 Abs 7 (`anteilig`).
    @key p59/abs7 -/
def zulageAbs7 (g : LGruppe) (befaehigungZ3Oder4 aufArbeitsplatz ohnePlanstelle hoehereSchule polytechnisch : Bool) (stufe : Nat) : Option Nat :=
  if befaehigungZ3Oder4 && aufArbeitsplatz && ohnePlanstelle && (g = .l3 || g = .l2b1) then
    betragAbs6 g (if hoehereSchule then .werkerziehungHoehereSchule else .werkerziehung) true polytechnisch stufe
  else none

example : zulageAbs7 .l3 true true true false false 1 = some 12550 ∧ zulageAbs7 .l3 true true true false true 1 = some 18920 ∧
    zulageAbs7 .l2b1 true true true false true 2 = some 7230 ∧ zulageAbs7 .l3 true true true true true 1 = some 12550 ∧
    zulageAbs7 .l1 true true true false false 1 = none ∧ zulageAbs7 .l3 false true true false false 1 = none ∧
    zulageAbs7 .l3 true false true false false 1 = none ∧ zulageAbs7 .l3 true true false false false 1 = none := by decide

/-! ## § 59 Abs 8 bis 12: Erziehung und Elementarpädagogik -/

/-- § 58 Abs 6 Satz 1: Grundbetrag der L-2b-1-Zulage (ohne Erhöhung) in der Zulagenstufe 1 bis 3. -/
def basisL2b1 : Nat → Option Nat
  | 1 => some 3920 | 2 => some 5350 | 3 => some 7650 | _ => none

/-- `prozent` des Grundbetrags, ab- und aufgerundet. -/
def prozentVon (prozent stufe : Nat) : Option (Nat × Nat) := (basisL2b1 stufe).map (fun b => abUndAuf (b * prozent) 100)

example : prozentVon 350 1 = some (13720, 13720) ∧ prozentVon 50 2 = some (2675, 2675) ∧ prozentVon 400 3 = some (30600, 30600) ∧
    prozentVon 200 4 = none := by decide

/-- § 59 Abs 8: Kindergarten-, Hort- oder Erzieherinnen (L 2b 1) mit Befähigungsprüfung als Lehrperson für Didaktik und Praxis an
    Bildungsanstalten oder in Übungseinrichtungen, mit Zusatzprüfung aus Didaktik und vier Jahren einschlägiger Praxis: 350 % der Zulage.
    @key p59/abs8 -/
def zulageAbs8 (g : LGruppe) (befaehigung uebungsVerwendung zusatzpruefungDidaktik : Bool) (praxisJahre stufe : Nat) : Option (Nat × Nat) :=
  if g = .l2b1 && befaehigung && uebungsVerwendung && zusatzpruefungDidaktik && decide (4 ≤ praxisJahre) then prozentVon 350 stufe else none

example : zulageAbs8 .l2b1 true true true 4 1 = some (13720, 13720) ∧ zulageAbs8 .l2b1 true true true 3 1 = none ∧
    zulageAbs8 .l2b1 true true false 4 1 = none ∧ zulageAbs8 .l2b1 true false true 4 1 = none ∧
    zulageAbs8 .l2b1 false true true 4 1 = none ∧ zulageAbs8 .l2a1 true true true 4 1 = none := by decide

/-- Die Befähigung des § 59 Abs 9 Z 1. -/
inductive Erzieherpruefung where
  /-- lit a: Befähigungsprüfung für Sozialpädagogik. -/
  | sozialpaedagogik
  /-- lit b: Erzieherprüfung mit Reife(-prüfung) oder Reife- und Befähigungsprüfung für Erzieher. -/
  | erzieherMitReife
  /-- Keine der beiden. -/
  | andere
  deriving DecidableEq, Repr

/-- § 59 Abs 9: L-2b-1-Erzieher in der Didaktik an Bildungsanstalten oder an Übungs(schüler)heimen oder Übungshorten, sofern nicht Abs 8 gilt:
    200 % (lit a) oder 400 % (lit b).
    @key p59/abs9 -/
def zulageAbs9 (g : LGruppe) (pruefung : Erzieherpruefung) (uebungsVerwendung abs8Anwendbar : Bool) (stufe : Nat) : Option (Nat × Nat) :=
  if g = .l2b1 && uebungsVerwendung && !abs8Anwendbar then
    match pruefung with
    | .sozialpaedagogik => prozentVon 200 stufe
    | .erzieherMitReife => prozentVon 400 stufe
    | .andere => none
  else none

example : zulageAbs9 .l2b1 .sozialpaedagogik true false 1 = some (7840, 7840) ∧ zulageAbs9 .l2b1 .erzieherMitReife true false 1 = some (15680, 15680) ∧
    zulageAbs9 .l2b1 .andere true false 1 = none ∧ zulageAbs9 .l2b1 .sozialpaedagogik true true 1 = none ∧
    zulageAbs9 .l2b1 .sozialpaedagogik false false 1 = none ∧ zulageAbs9 .l3 .sozialpaedagogik true false 1 = none := by decide

/-- § 59 Abs 10: L-2b-1-Erzieher mit Befähigungsprüfung, als Sondererzieher (mit Sondererzieherprüfung) in der Betreuung behinderter Kinder und
    Jugendlicher: 400 %.
    @key p59/abs10 -/
def zulageAbs10 (g : LGruppe) (erzieherpruefung sondererzieherVerwendungMitPruefung : Bool) (stufe : Nat) : Option (Nat × Nat) :=
  if g = .l2b1 && erzieherpruefung && sondererzieherVerwendungMitPruefung then prozentVon 400 stufe else none

example : zulageAbs10 .l2b1 true true 2 = some (21400, 21400) ∧ zulageAbs10 .l2b1 false true 2 = none ∧ zulageAbs10 .l2b1 true false 2 = none ∧
    zulageAbs10 .l2a1 true true 2 = none := by decide

/-- § 59 Abs 11 und 12: Zulagenstufe 2 ab der Gehaltsstufe 3 (2. Jahr 7. Monat), Zulagenstufe 3 ab der Gehaltsstufe 9 (2. Jahr 7. Monat). -/
def zulagenstufeSonder (gehaltsstufe monateInStufe : Nat) : Nat :=
  if 9 < gehaltsstufe || (gehaltsstufe = 9 && 18 ≤ monateInStufe) then 3
  else if 3 < gehaltsstufe || (gehaltsstufe = 3 && 18 ≤ monateInStufe) then 2
  else 1

theorem gehg_zulagenstufe_sonderpaedagogik :
    zulagenstufeSonder 2 40 = 1 ∧ zulagenstufeSonder 3 17 = 1 ∧ zulagenstufeSonder 3 18 = 2 ∧ zulagenstufeSonder 4 0 = 2 ∧
    zulagenstufeSonder 9 17 = 2 ∧ zulagenstufeSonder 9 18 = 3 ∧ zulagenstufeSonder 10 0 = 3 := by decide

/-- § 59 Abs 11: L-2a-1-Kindergärtnerinnen und -gärtner mit Befähigung (Z 1), Prüfung für Sonderkindergärten (Z 2), Verwendung in der
    qualifizierten Betreuung (Übungskindergärten, Blinden- oder Gehörlosenbildung mit mindestens zwölf Wochenstunden ausbildender Tätigkeit) oder im
    Lehrgang für Inklusive Elementarpädagogik (Z 3), Zusatzprüfung Didaktik (Z 4) und vier Jahren Praxis, davon zwei an Sonderkindergärten (Z 5): 400 %.
    @key p59/abs11 -/
def zulageAbs11 (g : LGruppe) (befaehigungZ1 sonderpruefung verwendung didaktik : Bool) (praxisJahre sonderJahre gehaltsstufe monateInStufe : Nat) :
    Option (Nat × Nat) :=
  if g = .l2a1 && befaehigungZ1 && sonderpruefung && verwendung && didaktik && decide (4 ≤ praxisJahre) && decide (2 ≤ sonderJahre)
  then prozentVon 400 (zulagenstufeSonder gehaltsstufe monateInStufe) else none

example : zulageAbs11 .l2a1 true true true true 4 2 3 18 = some (21400, 21400) ∧ zulageAbs11 .l2a1 true true true true 4 2 1 0 = some (15680, 15680) ∧
    zulageAbs11 .l2a1 true true true true 3 2 3 18 = none ∧ zulageAbs11 .l2a1 true true true true 4 1 3 18 = none ∧
    zulageAbs11 .l2a1 false true true true 4 2 3 18 = none ∧ zulageAbs11 .l2a1 true false true true 4 2 3 18 = none ∧
    zulageAbs11 .l2a1 true true false true 4 2 3 18 = none ∧ zulageAbs11 .l2a1 true true true false 4 2 3 18 = none ∧
    zulageAbs11 .l2b1 true true true true 4 2 3 18 = none := by decide

/-- § 59 Abs 12: L-2a-1-Erzieherinnen und -Erzieher mit Befähigung (Z 1), Sondererzieherprüfung (Z 2), Verwendung (Z 3) und vier Jahren Praxis,
    davon zwei an Sonderhorten oder -heimen: 50 %.
    @key p59/abs12 -/
def zulageAbs12 (g : LGruppe) (befaehigungZ1 sonderpruefung verwendung : Bool) (praxisJahre sonderJahre gehaltsstufe monateInStufe : Nat) :
    Option (Nat × Nat) :=
  if g = .l2a1 && befaehigungZ1 && sonderpruefung && verwendung && decide (4 ≤ praxisJahre) && decide (2 ≤ sonderJahre)
  then prozentVon 50 (zulagenstufeSonder gehaltsstufe monateInStufe) else none

example : zulageAbs12 .l2a1 true true true 4 2 9 18 = some (3825, 3825) ∧ zulageAbs12 .l2a1 true true true 4 2 1 0 = some (1960, 1960) ∧
    zulageAbs12 .l2a1 true true true 3 2 9 18 = none ∧ zulageAbs12 .l2a1 true true true 4 1 9 18 = none ∧
    zulageAbs12 .l2a1 true false true 4 2 9 18 = none ∧ zulageAbs12 .l2a1 false true true 4 2 9 18 = none ∧
    zulageAbs12 .l2a1 true true false 4 2 9 18 = none ∧ zulageAbs12 .l2b1 true true true 4 2 9 18 = none := by decide

/-! ## § 59d Ruhegenussfähigkeit, § 59e Differenzzulagen -/

/-- Die in § 59d genannten Zulagen und eine Gruppe „andere“. -/
inductive Zulagenart where
  | dienstzulage57 | dienstzulage58 | dienstzulage59 | dienstzulage59a | dienstzulage59b | dienstzulage59c | dienstzulage71 | dienstzulage71a
  | ergaenzung58Abs8 | andere
  deriving DecidableEq, Repr

/-- § 59d: Die Dienstzulagen nach §§ 57 bis 59c, 71, 71a und die Ergänzungszulagen nach § 58 Abs 8 sind ruhegenussfähig; zu anderen sagt er nichts.
    @key p59d/t1 -/
def ruhegenussfaehig : Zulagenart → Wertung
  | .andere => .offen
  | _ => .ja

example : ruhegenussfaehig .dienstzulage57 = .ja ∧ ruhegenussfaehig .dienstzulage59c = .ja ∧ ruhegenussfaehig .ergaenzung58Abs8 = .ja ∧
    ruhegenussfaehig .dienstzulage71a = .ja ∧ ruhegenussfaehig .andere = .offen := by decide

/-- § 59e: Vorbildungsausgleich in Monaten, der bei der Differenz L 2a 2 zu L 1 abweichend von § 12a in Abzug zu bringen ist: 24 mit dem
    Erfordernis der Hochschulbildung (Anlage 1 Z 1.12 BDG), sonst 48.
    @key p59e/t1 @key p59e/z1 @key p59e/z2 -/
def vorbildungsausgleichDifferenz (hochschulbildungZ112 : Bool) : Nat := if hochschulbildungZ112 then 24 else 48

example : vorbildungsausgleichDifferenz true = 24 ∧ vorbildungsausgleichDifferenz false = 48 := by decide

/-! ## § 60 Dienstzulagen ohne die Anstellungserfordernisse -/

/-- Fälle des § 60 Abs 1 Z 1 bis 3. -/
inductive Fall60 where
  | z1 | z2 | z3
  deriving DecidableEq, Repr

/-- § 60 Abs 1: Gebührt die Zulage nach Abs 1 dem Grunde nach? Z 1: L 2a 1 ohne die Voraussetzungen für L 2a 2, auf L-2a-2-Arbeitsplatz; Z 2, 3:
    L 2b 1 ohne die alten Voraussetzungen für L 2b 2 beziehungsweise L 2b 3, auf dem Arbeitsplatz dieser Gruppe. Nicht für L 2b 1 mit dem
    Ernennungserfordernis ausschließlich nach Z 26.2 lit b oder Z 26.8 (`nurAbs4`): Für sie gilt Abs 1 nicht (Abs 4 letzter Halbsatz).
    @key p60/abs1 -/
def grund60 (g : LGruppe) (fall : Fall60) (erfuelltZielerfordernisse aufZielArbeitsplatz nurAbs4 : Bool) : Bool :=
  !(nurAbs4 && g = .l2b1) && !erfuelltZielerfordernisse && aufZielArbeitsplatz && match fall with
    | .z1 => g = .l2a1
    | .z2 => g = .l2b1
    | .z3 => g = .l2b1

example : grund60 .l2a1 .z1 false true false = true ∧ grund60 .l2b1 .z2 false true false = true ∧ grund60 .l2b1 .z3 false true false = true ∧
    grund60 .l2b1 .z1 false true false = false ∧ grund60 .l2a1 .z2 false true false = false ∧ grund60 .l2a1 .z3 false true false = false ∧
    grund60 .l2a1 .z1 true true false = false ∧ grund60 .l2a1 .z1 false false false = false ∧ grund60 .l2b1 .z2 false true true = false ∧
    grund60 .l2b1 .z3 false true true = false ∧ grund60 .l2a1 .z1 false true true = true := by decide

/-- § 60 Abs 1a: Höhe nach dem Besoldungsdienstalter in Monaten: Z 1 114,20 €, ab 17 Jahren 6 Monaten 131,60 €; Z 2 ebenso ab 18 Jahren 6 Monaten;
    Z 3 208,00 €.
    @key p60/abs1a -/
def betrag60 (fall : Fall60) (bdaMonate : Nat) : Nat :=
  match fall with
  | .z1 => if 210 ≤ bdaMonate then 13160 else 11420
  | .z2 => if 222 ≤ bdaMonate then 13160 else 11420
  | .z3 => 20800

example : betrag60 .z1 209 = 11420 ∧ betrag60 .z1 210 = 13160 ∧ betrag60 .z2 221 = 11420 ∧ betrag60 .z2 222 = 13160 ∧ betrag60 .z3 0 = 20800 ∧
    betrag60 .z2 210 = 11420 := by decide

/-- § 60 Abs 2: Obergrenze: der Unterschied zum Vergleichsgehalt (Z 1: L 2a 2 in gleicher Gehaltsstufe; Z 2, 3: L 2a 1 bei Überstellung). `none`,
    wenn das Vergleichsgehalt nicht höher ist (Text schweigt). Aliquot nach § 58 Abs 7.
    @key p60/abs2 -/
def zulage60 (g : LGruppe) (fall : Fall60) (erfuelltZielerfordernisse aufZielArbeitsplatz nurAbs4 : Bool)
    (bdaMonate gehaltEigen gehaltVergleich : Nat) : Option Nat :=
  if !grund60 g fall erfuelltZielerfordernisse aufZielArbeitsplatz nurAbs4 then none
  else (unterschied gehaltEigen gehaltVergleich).map (fun d => min d (betrag60 fall bdaMonate))

theorem gehg_dienstzulage60_gedeckelt :
    zulage60 .l2a1 .z1 false true false 0 300000 305000 = some 5000 ∧ zulage60 .l2a1 .z1 false true false 0 300000 400000 = some 11420 ∧
    zulage60 .l2a1 .z1 false true false 300 300000 400000 = some 13160 ∧ zulage60 .l2b1 .z3 false true false 0 260000 400000 = some 20800 ∧
    zulage60 .l2a1 .z1 false true false 0 300000 300000 = none ∧
    zulage60 .l2a1 .z1 true true false 0 300000 400000 = none ∧ zulage60 .l2b1 .z3 false true true 0 260000 400000 = none := by decide

/-- § 60 Abs 3: L 3 ohne die Befähigungen nach § 58 Abs 5 Z 3 oder 4 in einer solchen Verwendung (Z 1), Religionslehrpersonen L 3 an Mittel-,
    Sonder- oder Polytechnischen Schulen (Z 2): 75,10 €, an Polytechnischen Schulen um 63,70 € mehr.
    @key p60/abs3 -/
def zulageL3 (g : LGruppe) (verwendungZ1OhneBefaehigung religionsunterrichtMsSoPts polytechnisch : Bool) : Option Nat :=
  if g = .l3 && (verwendungZ1OhneBefaehigung || religionsunterrichtMsSoPts) then some (7510 + if polytechnisch then 6370 else 0) else none

example : zulageL3 .l3 true false false = some 7510 ∧ zulageL3 .l3 false true true = some 13880 ∧ zulageL3 .l3 false false true = none ∧
    zulageL3 .l2b1 true true false = none := by decide

/-- § 60 Abs 4: L 2b 1 mit dem Ernennungserfordernis ausschließlich nach Z 26.2 lit b oder Z 26.8 der Anlage 1 (Fassung nach § 248a BDG): 23,20 €
    (Polytechnische Schulen +18,80 €), sinngemäß zu Abs 3; Abs 1 gilt für sie nicht.
    @key p60/abs4 -/
def zulageL2b1Ausschliesslich (g : LGruppe) (ausschliesslichZ262bOder268 verwendungWieAbs3 polytechnisch : Bool) : Option Nat :=
  if g = .l2b1 && ausschliesslichZ262bOder268 && verwendungWieAbs3 then some (2320 + if polytechnisch then 1880 else 0) else none

example : zulageL2b1Ausschliesslich .l2b1 true true false = some 2320 ∧ zulageL2b1Ausschliesslich .l2b1 true true true = some 4200 ∧
    zulageL2b1Ausschliesslich .l2b1 false true false = none ∧ zulageL2b1Ausschliesslich .l2b1 true false false = none ∧
    zulageL2b1Ausschliesslich .l3 true true false = none := by decide

/-- § 60 Abs 5: L-2b-1-Erzieher mit Befähigung und Verwendung als Sondererzieher, die die Voraussetzungen des § 59a Abs 3 nicht erfüllen: die
    halbe Zulage des § 59a Abs 3 (190,50 €, halb 95,25 €).
    @key p60/abs5 -/
def zulageSondererzieherHalb (g : LGruppe) (befaehigtUndVerwendet erfuellt59aAbs3 : Bool) : Option Nat :=
  if g = .l2b1 && befaehigtUndVerwendet && !erfuellt59aAbs3 then some 9525 else none

example : zulageSondererzieherHalb .l2b1 true false = some 9525 ∧ zulageSondererzieherHalb .l2b1 true true = none ∧
    zulageSondererzieherHalb .l2b1 false false = none ∧ zulageSondererzieherHalb .l2a1 true false = none := by decide

/-! ## § 60 Abs 6 bis 8: praxisschulmäßiger Unterricht nur in einem Semester -/

/-- § 60 Abs 7: Zahlt die Dienstzulage nach Abs 6 im Monat `monat`? Ganzes Wintersemester: September bis Februar; ganzes Sommersemester: Februar bis
    Juli; Teil eines Semesters: Monate mit mehr als 14 Tagen Verwendung.
    @key p60/abs7 -/
inductive Zeitraum60 where
  | ganzesWintersemester | ganzesSommersemester | teil (tageImMonat : Nat)
  deriving DecidableEq, Repr

def zahltImMonat (z : Zeitraum60) (monat : Nat) : Bool :=
  match z with
  | .ganzesWintersemester => decide (9 ≤ monat ∧ monat ≤ 12) || monat = 1 || monat = 2
  | .ganzesSommersemester => decide (2 ≤ monat ∧ monat ≤ 7)
  | .teil t => decide (14 < t)

example : zahltImMonat .ganzesWintersemester 9 = true ∧ zahltImMonat .ganzesWintersemester 12 = true ∧ zahltImMonat .ganzesWintersemester 1 = true ∧
    zahltImMonat .ganzesWintersemester 2 = true ∧ zahltImMonat .ganzesWintersemester 3 = false ∧ zahltImMonat .ganzesWintersemester 8 = false ∧
    zahltImMonat .ganzesSommersemester 2 = true ∧ zahltImMonat .ganzesSommersemester 7 = true ∧ zahltImMonat .ganzesSommersemester 8 = false ∧
    zahltImMonat .ganzesSommersemester 1 = false ∧ zahltImMonat .ganzesWintersemester 13 = false ∧ zahltImMonat (.teil 15) 10 = true ∧ zahltImMonat (.teil 14) 10 = false := by decide

/-- § 60 Abs 6 und 8: Nur weil der praxisschulmäßige Unterricht nicht ganzjährig, sondern nur in einem Semester erteilt wird, gilt § 59a Abs 4 nicht:
    dann die Zulage nach der entsprechenden Bestimmung des § 59a Abs 5 und 5a Z 1 und 2 (`betrag59a`) in den Monaten des Abs 7, bei halbem Umfang
    halb. `none`: Voraussetzungen fehlen oder der Monat zählt nicht.
    @key p60/abs6 @key p60/abs8 -/
def semesterZulage (nurWegenSemester : Bool) (betrag59a : Option Nat) (z : Zeitraum60) (monat : Nat) (halberUmfang : Bool) : Option (Nat × Nat) :=
  if !nurWegenSemester || !zahltImMonat z monat then none
  else betrag59a.map (fun b => if halberUmfang then abUndAuf b 2 else (b, b))

example : semesterZulage true (some 15001) .ganzesWintersemester 10 false = some (15001, 15001) ∧
    semesterZulage true (some 15001) .ganzesWintersemester 10 true = some (7500, 7501) ∧
    semesterZulage true (some 15001) .ganzesWintersemester 5 false = none ∧ semesterZulage false (some 15001) .ganzesWintersemester 10 false = none ∧
    semesterZulage true none .ganzesWintersemester 10 false = none := by decide

end AustrianLawLean.GehG.LehrerDienstzulagen
