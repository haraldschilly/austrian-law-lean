import AustrianLawLean.GehG.LehrpersonenGehalt
import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# GehG 1956 §§ 54a bis 54e: Gehalt, Zulagen, Lehrvergütung und Leistungsprämien der Hochschullehrpersonen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 54a (`NOR40206491`),
§ 54b (`NOR40139618`), § 54c (`NOR40274373`), § 54d (`NOR40274374`), § 54e (`NOR40139621`). Ergänzend gelesen: § 59e GehG (Differenzzulagen), Fassung 1. Jänner 2027.

Zitate:
* **§ 54a Abs 1 GehG:** „in der Verwendungsgruppe PH 1 die Bestimmungen über das Gehalt der Verwendungsgruppe L PH,“ „in der Verwendungsgruppe PH 2
  die Bestimmungen über das Gehalt der Verwendungsgruppe L 1,“ „in der Verwendungsgruppe PH 3 die Bestimmungen über das Gehalt der
  Verwendungsgruppe L 2a 2.“
* **§ 54d Abs 1 GehG:** „Der Hochschullehrperson, die im Rahmen der Festlegung der Dienstpflichten mit der Abhaltung von mehr als 320
  Lehrveranstaltungsstunden (§ 200e Abs. 2 BDG 1979) betraut ist, gebührt eine monatliche Vergütung.“
* **§ 54d Abs 5a GehG:** „reduzieren sich die in Abs. 1, 4 und 5 genannten Zahlen von Lehrveranstaltungsstunden um 8,33 vH je gesamtes Monat“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Hochschullehrpersonen an Pädagogischen Hochschulen als Bundesbeamtinnen und Bundesbeamte (Verwendungsgruppen PH 1 bis PH 3); nicht
Vertragshochschullehrpersonen (`VBG.HochschulEntgelt`). Lehrveranstaltungsstunden in Hundertsteln (`32000` = 320 Stunden), Beträge in Cent.

## Rechtsprechung

Abgefragt (VwGH, Norm): § 54d (0 Treffer). Zu §§ 54a bis 54c und 54e: nicht abgefragt. Justiz und VfGH nicht abgefragt.

## Spannungen

**Wortlaut:** § 54b verweist auf die Dienstalterszulage „gemäß § 56“, dessen Tabelle keine Gruppen PH nennt; das Modell nimmt die Spalten, die § 54a
Abs 1 für das Gehalt zuordnet (`dazGruppe`, **Lesart**).

**Wortlaut:** § 54d Abs 2 gibt Beträge für je 32 überzählige Stunden als „monatliche Vergütung“, sagt aber nicht, in welchem Zeitraum die Stunden
gezählt werden; das Modell führt die Stunden als Eingabe.

**Wortlaut:** Treffen Institutsleitung (Abs 4), die Gründe des Abs 5 und Teilzeit (Abs 6) zusammen, sagt § 54d nicht, welche Zahl gilt: `none`.

## Befunde

* Mit der Institutsleitung sinkt die Schwelle der Lehrvergütung von 320 auf 64 Stunden, bei den Gründen des Abs 5 auf 160 (`gehg_ph_lehrverguetung_schwellen`).

## Annahmen

* Die Gehaltsstufe nach Überstellung in PH 2 (§ 54c Abs 4) ist Eingabe.

## Nicht modelliert

* Die Dienstzuteilung und die besoldungsrechtlichen Bestimmungen des Abschnitts V, die dann gelten (§ 54c Abs 5): Folge sind die Beträge der
  Lehrpersonen.
@nicht-modelliert p54e/abs3/satz2: Aufteilung der Mittel auf die Hochschulen nach Personalständen, ein Verwaltungsvorgang ohne Anspruch

Mutation (`tools/mutiere.py`): 2 Überlebende im ersten Lauf, durch Beispiele getötet. `gehg_ph_gehalt_wie_lehrperson` wird von keinem
Mutanten gebrochen: die Zuordnung `gehaltsgruppe` lässt sich nur ungültig mutieren, und die Tabellenwerte prüft `GehG.LehrpersonenGehalt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54a bis 54e GehG 1956 | `gehg_ph_lehrverguetung_schwellen`, `gehg_ph_gehalt_wie_lehrperson`

namespace AustrianLawLean.GehG.HochschulGehalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-- Die Verwendungsgruppen PH 1 bis PH 3. -/
inductive PH
  | ph1 | ph2 | ph3
  deriving DecidableEq, Repr

/-! ## Gehalt, Dienstalterszulage (§§ 54a, 54b) -/

/-- § 54a Abs 1: Die Verwendungsgruppe der Lehrpersonen, deren Gehaltsbestimmungen gelten. @key p54a/abs1/satz1 @key p54a/abs1/z1
    @key p54a/abs1/z2 @key p54a/abs1/z3 -/
def gehaltsgruppe : PH → LGruppe
  | .ph1 => .lph | .ph2 => .l1 | .ph3 => .l2a2

/-- § 54a Abs 1 mit § 55 Abs 1: Gehalt der Stufe in Cent. -/
def gehalt (g : PH) (stufe : Nat) : Option Nat := LehrpersonenGehalt.gehalt (gehaltsgruppe g) stufe

/-- Befund: Die Hochschullehrperson hat das Gehalt der zugeordneten Lehrergruppe. -/
theorem gehg_ph_gehalt_wie_lehrperson :
    gehalt .ph1 17 = some 820370 ∧ gehalt .ph2 1 = some 340560 ∧ gehalt .ph3 16 = some 597890 ∧ gehalt .ph2 17 = none := by decide

/-- § 54a Abs 2: Bei § 10 Abs 1 Z 1 und Abs 3 tritt an die Stelle des Kalenderjahres das Studienjahr; gerechnet
    wird nur, welches Wort gilt. @key p54a/abs2 -/
def hemmungsZeitraum (hochschullehrperson : Bool) : String := if hochschullehrperson then "Studienjahr" else "Kalenderjahr"

/-- § 54a Abs 3: Gilt die Hochschullehrperson bei der erstmaligen Ernennung in PH 2 oder PH 3 bei § 12a Abs 4 und 5 als solche mit Hochschulbildung
    nach Z 1.12a? Ja mit Bachelor of Education (180 ECTS) oder Akademiendiplom; sonst offen. @key p54a/abs3/satz1 @key p54a/abs3/z1
    @key p54a/abs3/z2 @key p54a/abs3/s1 -/
def giltAlsHochschulbildung (g : PH) (erstmalig bachelorOfEducation180 akademieDiplom : Bool) : Wertung :=
  if erstmalig && g ≠ .ph1 && (bachelorOfEducation180 || akademieDiplom) then .ja else .offen

/-- Lesart zu § 54b: Die Spalte des § 56 ist die der Gehaltsgruppe nach § 54a Abs 1. -/
def dazGruppe (g : PH) : LGruppe := gehaltsgruppe g

/-- § 54b: Dienstalterszulage nach `monate` in der höchsten Gehaltsstufe gemäß § 56. @key p54b/t1 -/
def dienstalterszulage (g : PH) (monate : Nat) : Nat := LehrpersonenGehalt.dienstalterszulage (dazGruppe g) monate

example : hemmungsZeitraum true = "Studienjahr" ∧ hemmungsZeitraum false = "Kalenderjahr" ∧ giltAlsHochschulbildung .ph2 true true false = .ja ∧
    giltAlsHochschulbildung .ph3 true false true = .ja ∧ giltAlsHochschulbildung .ph3 false true true = .offen ∧
    giltAlsHochschulbildung .ph1 true true true = .offen ∧ giltAlsHochschulbildung .ph2 true false false = .offen ∧
    dienstalterszulage .ph1 48 = 58930 ∧ dienstalterszulage .ph2 24 = 14030 ∧ dienstalterszulage .ph3 48 = 33940 ∧
    dienstalterszulage .ph3 23 = 0 := by decide

/-! ## Dienstzulagen (§ 54c) -/

/-- § 54c Abs 1: Dienstzulage: PH 1 676,10 €, sonst 375,70 €; ruhegenussfähig. Sie ruht während einer Dienstzuteilung nach § 200c Abs 2 BDG
    (Abs 5). @key p54c/abs1/satz1 @key p54c/abs1/satz2 @key p54c/abs1/z1 @key p54c/abs1/z2 @key p54c/abs5 -/
def dienstzulage (g : PH) (zugeteilt200cAbs2 : Bool) : Nat :=
  if zugeteilt200cAbs2 then 0 else if g = .ph1 then 67610 else 37570

/-- § 54c Abs 1 Schlussteil: 71,35 % der Dienstzulage gelten als Abgeltung für zeitliche Mehrleistungen. @key p54c/abs1/s1 -/
def zeitlicherAnteil (zulage : Nat) : Nat × Nat := VBG.VertragsassistentenEntgelt.zeitlicherAnteil zulage

/-- § 54c Abs 2 Satz 1: Gehalt und Dienstzulage gelten alle Mehrleistungen ab. @key p54c/abs2/satz1 -/
def abgegolten (hochschullehrperson : Bool) : Wertung := if hochschullehrperson then .ja else .offen

/-- § 54c Abs 2 Satz 2 und § 54e Abs 4: Die §§ 16 bis 18 und § 19 GehG sind auf Hochschullehrpersonen nicht anzuwenden. @key p54c/abs2/satz2
    @key p54e/abs4 -/
def nichtAnwendbar (paragraf : Nat) : Bool := paragraf == 16 || paragraf == 17 || paragraf == 18 || paragraf == 19

/-- § 54c Abs 3: Dienstzulage der mit der Leitung eines Instituts Betrauten: 837,90 €; `none` ohne die Betrauung. @key p54c/abs3 -/
def leitungszulage (institutsleitung : Bool) : Option Nat := if institutsleitung then some 83790 else none

/-- § 54c Abs 4 Satz 1: Differenzzulage einer Lehrperson der Gruppe PH 3, die die Erfordernisse für PH 2 erfüllt (Anlage 1 Z 22b BDG): Unterschied
    zwischen ihrem Gehalt und dem PH-2-Gehalt in der Stufe nach einer Überstellung (`stufePh2`). `none`: nicht anspruchsberechtigt oder Stufe ohne
    Betrag. @key p54c/abs4/satz1 -/
def differenzzulage (g : PH) (erfuelltZ22b : Bool) (gehaltPh3 stufePh2 : Nat) : Option Nat :=
  if g ≠ .ph3 || !erfuelltZ22b then none else (gehalt .ph2 stufePh2).map (· - gehaltPh3)

/-- § 54c Abs 4 Satz 2 mit § 59e: Der bei der Stufe in L 1 abzuziehende Vorbildungsausgleich in Monaten: zwei Jahre mit Hochschulbildung nach
    Z 1.12, sonst vier. @key p54c/abs4/satz2 -/
def vorbildung59e (hochschulbildung112 : Bool) : Nat := if hochschulbildung112 then 24 else 48

example : dienstzulage .ph1 false = 67610 ∧ dienstzulage .ph2 false = 37570 ∧ dienstzulage .ph3 false = 37570 ∧ dienstzulage .ph1 true = 0 ∧
    zeitlicherAnteil 10000 = (7135, 7135) ∧ abgegolten true = .ja ∧ abgegolten false = .offen ∧ leitungszulage true = some 83790 ∧
    leitungszulage false = none ∧ nichtAnwendbar 15 = false ∧ nichtAnwendbar 16 = true ∧ nichtAnwendbar 17 = true ∧ nichtAnwendbar 18 = true ∧
    nichtAnwendbar 19 = true ∧ nichtAnwendbar 20 = false := by decide

example : differenzzulage .ph3 true 303880 1 = some 36680 ∧ differenzzulage .ph3 true 500000 1 = some 0 ∧
    differenzzulage .ph3 false 303880 1 = none ∧ differenzzulage .ph2 true 303880 1 = none ∧ differenzzulage .ph3 true 303880 17 = none ∧
    vorbildung59e true = 24 ∧ vorbildung59e false = 48 := by decide

/-! ## Lehrvergütung (§ 54d) -/

/-- Lage einer Hochschullehrperson für die Schwelle der Lehrvergütung. -/
structure Lage where
  /-- Mit der Leitung eines Instituts betraut (§ 200f BDG). -/
  institutsleitung : Bool
  /-- PH 1 oder PH 2 mit mehr als der Hälfte des Ausmaßes Aufgaben nach § 200e Abs 3 BDG. -/
  aufgabenUeberHaelfte : Bool
  /-- Überwiegend in der Fortbildung (§ 200l Abs 4 BDG) oder in der Begleitung von Schulentwicklungsprozessen. -/
  fortbildungOderSchulentwicklung : Bool
  /-- Beschäftigungsausmaß in Prozent bei herabgesetzter Wochendienstzeit oder Teilzeit nach MSchG oder VKG; `none`: voll. -/
  teilzeitProzent : Option Nat
  /-- Volle Monate nicht mehr im Aktiv- oder Dienststand nach Ruhestand während des Studienjahres (§ 13 BDG). -/
  ruhestandsMonate : Nat

/-- Muster: voll beschäftigt ohne Besonderheit. -/
def lageMuster : Lage :=
  { institutsleitung := false, aufgabenUeberHaelfte := false, fortbildungOderSchulentwicklung := false, teilzeitProzent := none,
    ruhestandsMonate := 0 }

/-- § 54d Abs 1, 4 bis 6 und 5a: Die Schwelle in Hundertstel-Stunden: 320; bei Institutsleitung 64; bei Aufgaben nach § 200e Abs 3 (PH 1, PH 2) oder
    Fortbildung und Schulentwicklung 160; bei Teilzeit dem Ausmaß entsprechend. Abs 5a mindert die Zahlen der Abs 1, 4 und 5 um 8,33 % je Monat
    im Ruhestand (nicht die des Abs 6). `none`: Zusammentreffen, für das der Paragraf keine Zahl nennt.
    @key p54d/abs1 @key p54d/abs4 @key p54d/abs5 @key p54d/abs5a @key p54d/abs6 -/
def schwelle (g : PH) (l : Lage) : Option Nat :=
  let abs5 := (l.aufgabenUeberHaelfte && g ≠ .ph3) || l.fortbildungOderSchulentwicklung
  let basis : Option Nat :=
    if l.teilzeitProzent.isSome then
      if l.institutsleitung || abs5 || l.ruhestandsMonate != 0 then none
      else l.teilzeitProzent.map (fun p => 32000 * p / 100)
    else if l.institutsleitung then (if abs5 then none else some 6400)
    else if abs5 then some 16000 else some 32000
  basis.map (fun b => b * (10000 - 833 * l.ruhestandsMonate) / 10000)

example : schwelle .ph1 { lageMuster with teilzeitProzent := some 100 } = some 32000 := by decide

/-- § 54d Abs 1, 2 und 7: Vergütung in Cent (ab-, aufgerundet): je 32 Stunden über der Schwelle 121,30 € in PH 1, sonst 60,50 €, anteilig
    für Reststunden; Stunden an der Praxisschule zählen nicht. `stunden`: betraute Lehrveranstaltungsstunden (Hundertstel), `praxis`: davon an der
    Praxisschule. `none`: Schwelle nicht bestimmbar oder `praxis` größer als `stunden`. @key p54d/abs1 @key p54d/abs2/satz1 @key p54d/abs2/z1
    @key p54d/abs2/z2 @key p54d/abs2/s1 @key p54d/abs7 -/
def lehrverguetung (g : PH) (l : Lage) (stunden praxis : Nat) : Option (Nat × Nat) :=
  if stunden < praxis then none
  else (schwelle g l).map (fun s => abUndAuf ((if g = .ph1 then 12130 else 6050) * (stunden - praxis - s)) 3200)

example : lehrverguetung .ph2 lageMuster 3200 3200 = some (0, 0) := by decide

/-- § 54d Abs 3: Ruhen wie bei § 15 Abs 5 GehG. @key p54d/abs3 -/
def ruhen (beginn letzterTag : Grundlagen.Datum) (ausgenommeneTage : Nat) : Option (Grundlagen.Datum × Grundlagen.Datum) :=
  Nebengebuehren.ruhenszeitraum beginn letzterTag ausgenommeneTage

/-- Befund: Die Schwellen 320, 64, 160 Stunden, die Teilzeit und die Kürzung bei Ruhestand. -/
theorem gehg_ph_lehrverguetung_schwellen :
    schwelle .ph2 lageMuster = some 32000 ∧ schwelle .ph2 { lageMuster with institutsleitung := true } = some 6400 ∧
    schwelle .ph2 { lageMuster with aufgabenUeberHaelfte := true } = some 16000 ∧
    schwelle .ph3 { lageMuster with aufgabenUeberHaelfte := true } = some 32000 ∧
    schwelle .ph3 { lageMuster with fortbildungOderSchulentwicklung := true } = some 16000 ∧
    schwelle .ph1 { lageMuster with teilzeitProzent := some 75 } = some 24000 ∧
    schwelle .ph1 { lageMuster with ruhestandsMonate := 6 } = some 16006 := by decide

example : schwelle .ph2 { lageMuster with institutsleitung := true, aufgabenUeberHaelfte := true } = none ∧
    schwelle .ph2 { lageMuster with teilzeitProzent := some 50, institutsleitung := true } = none ∧
    schwelle .ph2 { lageMuster with teilzeitProzent := some 50, fortbildungOderSchulentwicklung := true } = none ∧
    schwelle .ph2 { lageMuster with teilzeitProzent := some 50, ruhestandsMonate := 1 } = none ∧
    schwelle .ph2 { lageMuster with institutsleitung := true, ruhestandsMonate := 1 } = some 5866 ∧
    schwelle .ph2 { lageMuster with ruhestandsMonate := 13 } = some 0 := by decide

example : lehrverguetung .ph1 lageMuster 35200 0 = some (12130, 12130) ∧ lehrverguetung .ph2 lageMuster 35200 0 = some (6050, 6050) ∧
    lehrverguetung .ph2 lageMuster 33600 0 = some (3025, 3025) ∧ lehrverguetung .ph2 lageMuster 32000 0 = some (0, 0) ∧
    lehrverguetung .ph2 lageMuster 35200 3200 = some (0, 0) ∧ lehrverguetung .ph2 lageMuster 100 200 = none ∧
    lehrverguetung .ph2 lageMuster 32100 0 = some (189, 190) ∧ lehrverguetung .ph2 { lageMuster with institutsleitung := true, aufgabenUeberHaelfte := true } 40000 0 = none := by
  decide

example : ruhen ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) ∧ ruhen ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none := by decide +kernel

/-! ## Leistungsprämien (§ 54e) -/

/-- § 54e Abs 3 Satz 1: Die für Leistungsprämien bereitzustellenden Mittel: 2,14 % der Bezugssumme (Monatsbezüge und Sonderzahlungen) der
    Hochschullehrpersonen, ab- und aufgerundet. @key p54e/abs3/satz1 -/
def praemienMittel (bezugssumme : Nat) : Nat × Nat := abUndAuf (bezugssumme * 214) 10000

/-- § 54e Abs 1: Leistungsprämien können gezahlt werden und sind jederzeit widerrufbar: kein Anspruch nach diesem Absatz (offen, nie `ja`).
    @key p54e/abs1 -/
def praemieNachAbs1 : Wertung := .offen

/-- § 54e Abs 2: Prämie der Rektorin oder des Rektors: in engem zeitlichem Zusammenhang mit einer besonderen Leistung und im Rahmen der verfügbaren
    Mittel; ohne eines davon nicht auf diesem Weg, sonst offen (Ermessen unter Bedachtnahme auf die Leistungsbereitschaft). @key p54e/abs2 -/
def rektorPraemie (engerZusammenhang besondereLeistung mittelVerfuegbar : Bool) : Wertung :=
  if engerZusammenhang && besondereLeistung && mittelVerfuegbar then .offen else .nein

example : praemienMittel 100000000 = (2140000, 2140000) ∧ praemienMittel 100001 = (2140, 2141) ∧ praemieNachAbs1 = .offen ∧
    rektorPraemie true true true = .offen ∧ rektorPraemie false true true = .nein ∧
    rektorPraemie true false true = .nein ∧ rektorPraemie true true false = .nein := by decide

end AustrianLawLean.GehG.HochschulGehalt
