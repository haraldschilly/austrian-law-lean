import AustrianLawLean.GehG.LehrerDienstzulagen

/-!
# GehG 1956 §§ 59a bis 59c: Dienstzulagen nach Schulart und Funktion

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 59a (`NOR40274380`),
§ 59b (`NOR40274381`), § 59c (`NOR40277172`).

Zitate:
* **§ 59a Abs 1 Schlussteil GehG:** „Diese Dienstzulage gebührt nicht aus Anlaß des Unterrichtes eines oder mehrerer Kinder mit sonderpädagogischem
  Förderbedarf in der betreffenden Klasse.“
* **§ 59b Abs 4 Satz 3 GehG:** „Die Dienstzulage gebührt je Mittelschule nur einem Lehrer.“
* **§ 59c Abs 4 Satz 6 GehG:** „Bereichsleitungen in Schulclustern mit bis zu 200 Schülerinnen und Schülern gebührt keine Dienstzulage.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: Lehrerinnen und Lehrer als Bundesbeamtinnen und Bundesbeamte (bei § 59b und § 59c je nach Schulart und Funktion). Nicht
Vertragslehrpersonen, nicht Landeslehrpersonen (Bereichsleitung nach § 26e LDG, § 59c Abs 4 Satz 5: nicht gerechnet). Beträge in Cent je Monat.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, VwGH, nur Rechtssätze): „GehG 1956 §59a“ (12), „GehG 1956 §59b“ (13), „GehG 1956 §59c“ (9). Nicht
im Text gelesen und nicht angewandt; Justiz und VfGH nicht abgefragt.

## Spannungen

Keine gefunden.

## Befunde

* Die Klassenlehrerzulage für mehrere Schulstufen gebührt nicht, wenn der Anlass allein der Unterricht von Kindern mit sonderpädagogischem
  Förderbedarf ist
  (`gehg_mehrstufenzulage_nicht_wegen_foerderbedarf`).

## Annahmen

* Prozentsätze werden ab- und aufgerundet ausgegeben; der Text nennt keine Rundung.
* Bei § 59b Abs 1 und 1a ist das Ausmaß ‚voll oder überwiegend‘ eine Tatsache, die die aufrufende Stelle feststellt.

## Nicht modelliert

* § 59a Abs 5 Satz 1 verlangt Unterricht ‚im Umfang des Unterrichts an Praxisschulen‘; ob er wöchentlich oder in Blöcken erteilt wird, stellt die
  aufrufende Stelle fest.
* § 59c Abs 4 Satz 5: Landeslehrpersonen (§ 26e LDG); § 59c Abs 4 Satz 2 wirkt nur über die Funktionszeit, die die aufrufende Stelle zusammenzählt.

@nicht-modelliert p59c/abs4/satz5: Bereichsleitung nach § 26e LDG (Landeslehrpersonen) mit den Beträgen des § 106 Abs 2 Z 9 LDG; nicht gerechnet, für sie gibt das Modell keinen Betrag

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 466 Mutanten, 416 gültig, 410 getötet, 6 überlebt. Die Überlebenden sind durch zusätzliche Beispiele
getötet (Nachprüfung der betroffenen Definitionen ohne Überlebende). Die Endkontrolle hat danach
`klassenlehrerMehrstufen` geändert; der Lauf wurde nicht wiederholt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59a, 59b, 59c GehG 1956 | `gehg_mehrstufenzulage_nicht_wegen_foerderbedarf`, `gehg_bereichsleitung_kleiner_cluster`

namespace AustrianLawLean.GehG.LehrerSchulzulagen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)
open AustrianLawLean.GehG.LehrerDienstzulagen (unterschied anteilig)

/-! ## § 59a Dienstzulagen an Volksschulen, Sonderschulen, Praxisschulen -/

/-- § 59a Abs 1: Klassenlehrer an Volks- oder Sonderschulklassen mit mehreren Schulstufen: 125,50 €; an ungeteilten einklassigen Schulen und
    geteilten Klassen zweiklassiger Schulen 190,50 €. Nicht, wenn die mehreren Schulstufen nur aus Anlass von Kindern mit
    sonderpädagogischem Förderbedarf bestehen (`nurWegenFoerderbedarf`); solche Kinder in einer ohnehin mehrstufigen Klasse schaden nicht.
    @key p59a/abs1 -/
def klassenlehrerMehrstufen (mehrereSchulstufen einklassigOderZweiklassigGeteilt nurWegenFoerderbedarf : Bool) : Option Nat :=
  if !mehrereSchulstufen || nurWegenFoerderbedarf then none else some (if einklassigOderZweiklassigGeteilt then 19050 else 12550)

theorem gehg_mehrstufenzulage_nicht_wegen_foerderbedarf (m e : Bool) :
    klassenlehrerMehrstufen m e true = none ∧ klassenlehrerMehrstufen true false false = some 12550 := by
  cases m <;> cases e <;> decide

example : klassenlehrerMehrstufen true false false = some 12550 ∧ klassenlehrerMehrstufen true true false = some 19050 ∧
    klassenlehrerMehrstufen false true false = none := by decide

/-- § 59a Abs 2 und 2a: Zweisprachige Klassen mit Befähigung in beiden Sprachen und tatsächlichem Unterricht in beiden: 125,50 €; sonst
    Lehrpersonen nach § 16a Z 3 Minderheiten-Schulgesetz für Kärnten mit Zusatzausbildung in Slowenisch: 27,30 €.
    @key p59a/abs2 @key p59a/abs2a -/
def zweisprachig (zweisprachigeKlasse befaehigt unterrichtetBeide lehrerNach16aZ3MitZusatz : Bool) : Option Nat :=
  if zweisprachigeKlasse && befaehigt && unterrichtetBeide then some 12550
  else if lehrerNach16aZ3MitZusatz then some 2730
  else none

example : zweisprachig true true true false = some 12550 ∧ zweisprachig true true true true = some 12550 ∧
    zweisprachig true true false true = some 2730 ∧ zweisprachig false true true true = some 2730 ∧ zweisprachig true false true false = none := by
  decide

/-- § 59a Abs 3: HTL, HAK/HASCH Wien III, Blindeninstitute, Institute für Gehörlosenbildung, in Klassen oder Gruppen mit Schülern mit verschiedenen
    Behinderungen: 190,50 €, aliquot nach § 58 Abs 7 (`teil / voll`).
    @key p59a/abs3 -/
def verschiedeneBehinderungen (anGenannterAnstalt verschiedeneArten : Bool) (teil voll : Nat) : Option (Nat × Nat) :=
  if anGenannterAnstalt && verschiedeneArten then anteilig 19050 teil voll else none

example : verschiedeneBehinderungen true true 1 1 = some (19050, 19050) ∧ verschiedeneBehinderungen true true 1 2 = some (9525, 9525) ∧
    verschiedeneBehinderungen true false 1 1 = none ∧ verschiedeneBehinderungen false true 1 1 = none ∧
    verschiedeneBehinderungen true true 2 1 = none := by decide

/-- Die Fälle des § 59a Abs 4. -/
inductive Praxisfall where
  /-- Z 1: Klassenlehrer einer Praxisschulklasse an Volksschulen, Sonderschullehrer für den Schwerpunkt Inklusion, Religionspraxisschullehrer. -/
  | z1
  /-- Z 2: dasselbe für L 2b 1. -/
  | z2
  /-- Z 3: L 2a 2 an Mittel-, Sonder-, Polytechnischen Schulen, PH-Praxisschulen, Berufs- und berufsbildenden Schulen. -/
  | z3
  /-- Z 4: L 2b 1 für Textiles Werken, Ernährung und Haushalt. -/
  | z4
  /-- Z 5: Fremdsprache an Volks- oder Mittelschulen. -/
  | z5
  /-- Z 6: Religion an allgemein bildenden Pflichtschulen. -/
  | z6
  deriving DecidableEq, Repr

/-- § 59a Abs 4: Die in der Ziffer genannten Verwendungsgruppen.
    @key p59a/abs4 -/
def gruppenAbs4 : Praxisfall → List LGruppe
  | .z1 => [.l2a1, .l2a2]
  | .z2 => [.l2b1]
  | .z3 => [.l2a2]
  | .z4 => [.l2b1]
  | .z5 => [.l3, .l2b1, .l2a1]
  | .z6 => [.l3, .l2b1]

example : gruppenAbs4 .z1 = [.l2a1, .l2a2] ∧ gruppenAbs4 .z3 = [.l2a2] ∧ gruppenAbs4 .z5 = [.l3, .l2b1, .l2a1] ∧
    gruppenAbs4 .z6 = [.l3, .l2b1] ∧ gruppenAbs4 .z2 = [.l2b1] ∧ gruppenAbs4 .z4 = [.l2b1] := by decide

/-- § 59a Abs 5 Tabelle: Zielgruppe, mit deren Gehalt verglichen wird: Z 1: L 2a 1 zu L 2a 2, L 2a 2 zu L 1; Z 2: L 2b 1 zu L 2a 1; Z 3 bis 6: L 3 zu
    L 2b 1, L 2b 1 zu L 2a 1, L 2a 1 zu L 2a 2, L 2a 2 zu L 1.
    @key p59a/abs5 -/
def zielgruppe (f : Praxisfall) (g : LGruppe) : Option LGruppe :=
  if !(gruppenAbs4 f).contains g then none
  else match f, g with
    | .z1, .l2a1 => some .l2a2
    | .z1, .l2a2 => some .l1
    | .z2, .l2b1 => some .l2a1
    | _, .l3 => some .l2b1
    | _, .l2b1 => some .l2a1
    | _, .l2a1 => some .l2a2
    | _, .l2a2 => some .l1
    | _, _ => none

example : zielgruppe .z1 .l2a1 = some .l2a2 ∧ zielgruppe .z1 .l2a2 = some .l1 ∧ zielgruppe .z2 .l2b1 = some .l2a1 ∧
    zielgruppe .z3 .l2a2 = some .l1 ∧ zielgruppe .z4 .l2b1 = some .l2a1 ∧ zielgruppe .z5 .l3 = some .l2b1 ∧ zielgruppe .z5 .l2a1 = some .l2a2 ∧
    zielgruppe .z6 .l3 = some .l2b1 ∧ zielgruppe .z3 .l1 = none := by decide

/-- § 59a Abs 4, 5 und 5a: Höhe in Cent: Unterschied zum Gehalt (samt Dienstalterszulage), das bei Ernennung in die Zielgruppe gebührte
    (`gehaltZiel`, bei § 64a nach Abs 5a Z 1), bei Abs 4 Z 3 mindestens 151,70 €, bei halbem Umfang halb. Keine Zulage, wenn die Gruppe nicht
    genannt ist, die verlangte Dauer fehlt (`dauerErfuellt`: ganzjährig; bei Z 3 lit c an Berufsschulen auch lehrgangsmäßig; Z 3 lit b verlangt keine; sonst
    § 60 Abs 6) oder für dieselben Studierenden in derselben Klasse schon eine andere Lehrperson die Zulage erhält.
    `none` auch, wenn das Vergleichsgehalt nicht höher ist und der Mindestbetrag nicht greift.
    @key p59a/abs4 @key p59a/abs5 @key p59a/abs5a -/
def praxisZulage (f : Praxisfall) (g : LGruppe) (dauerErfuellt andereVerguetetStudierenden : Bool) (gehaltEigen gehaltZiel : Nat)
    (halberUmfang : Bool) : Option (Nat × Nat) :=
  if !(gruppenAbs4 f).contains g || !dauerErfuellt || andereVerguetetStudierenden then none
  else
    let voll : Option Nat :=
      if f = .z3 then some (max 15170 (gehaltZiel - gehaltEigen)) else unterschied gehaltEigen gehaltZiel
    voll.map (fun b => if halberUmfang then abUndAuf b 2 else (b, b))

example : praxisZulage .z1 .l2a1 true false 400000 420000 false = some (20000, 20000) ∧
    praxisZulage .z1 .l2a1 true false 400000 420001 true = some (10000, 10001) ∧
    praxisZulage .z3 .l2a2 true false 400000 410000 false = some (15170, 15170) ∧
    praxisZulage .z3 .l2a2 true false 400000 430000 false = some (30000, 30000) ∧
    praxisZulage .z3 .l2a2 true false 400000 400000 true = some (7585, 7585) ∧
    praxisZulage .z1 .l2a1 true false 400000 400000 false = none ∧
    praxisZulage .z1 .l2b1 true false 400000 420000 false = none ∧ praxisZulage .z1 .l2a1 false false 400000 420000 false = none ∧
    praxisZulage .z1 .l2a1 true true 400000 420000 false = none := by decide

/-- § 59a Abs 6: Praxisschulklasse, Betrauung oder Verwendung und Umfang an PH-Praxisschulen verlangen mindestens zwei Halbtage je Woche.
    @key p59a/abs6 -/
def zweiHalbtage (halbtageJeWoche : Nat) : Bool := decide (2 ≤ halbtageJeWoche)

example : zweiHalbtage 2 = true ∧ zweiHalbtage 1 = false := by decide

/-! ## § 59b Dienstzulagen an Polytechnischen Schulen, Mittel-, Berufsschulen; Schülerberatung -/

/-- § 59b Abs 1 Z 1 (PTS, Deutsch und Kommunikation, Angewandte Mathematik, Lebende Fremdsprache): 89,50 € bei einer Schülergruppe mit
    leistungsdifferenziertem Unterricht, 112,60 € bei mehreren im selben, 134,20 € in verschiedenen Gegenständen. Zusätzlich für die
    Sonderpädagogik eingesetzte Lehrpersonen (`spfZusatz`): lit a ab drei, lit b ab sechs Wochenstunden.
    @key p59b/abs1/satz1 @key p59b/abs1/satz2 @key p59b/abs1/z1 @key p59b/abs1/s1/satz2 -/
def ptsUnterricht (gruppen faecher : Nat) (spfZusatz : Bool) (wochenstunden : Nat) : Option Nat :=
  let regulaer :=
    if gruppen = 0 || faecher = 0 then 0 else if gruppen = 1 then 8950 else if faecher = 1 then 11260 else 13420
  let spf := if !spfZusatz then 0 else if 6 ≤ wochenstunden then 11260 else if 3 ≤ wochenstunden then 8950 else 0
  if max regulaer spf = 0 then none else some (max regulaer spf)

example : ptsUnterricht 1 1 false 0 = some 8950 ∧ ptsUnterricht 2 1 false 0 = some 11260 ∧ ptsUnterricht 2 2 false 0 = some 13420 ∧
    ptsUnterricht 0 1 false 0 = none ∧ ptsUnterricht 1 0 false 0 = none ∧ ptsUnterricht 0 0 true 3 = some 8950 ∧
    ptsUnterricht 0 0 true 6 = some 11260 ∧ ptsUnterricht 0 0 true 2 = none ∧ ptsUnterricht 0 0 true 5 = some 8950 ∧
    ptsUnterricht 2 2 true 3 = some 13420 := by decide

/-- § 59b Abs 1 Schlussteil Satz 1 und Abs 2 Z 5 Satz 2: Der Anspruch besteht auch im Beobachtungszeitraum am Beginn des Schuljahres der
    Einstufung in die Leistungsniveaus; zu anderen Zeiten sagt der Satz nichts.
    @key p59b/abs1/s1/satz1 @key p59b/abs2/z5/satz2 -/
def anspruchImBeobachtungszeitraum (imBeobachtungszeitraum : Bool) : Wertung := if imBeobachtungszeitraum then .ja else .offen

example : anspruchImBeobachtungszeitraum true = .ja ∧ anspruchImBeobachtungszeitraum false = .offen := by decide

/-- § 59b Abs 1 Z 2: Fachkoordination an der PTS. 5 bis 11 Gruppen: 89,50 € (weniger als vier Schulstufen), 112,60 € (vier); ab 12: 112,60 €
    beziehungsweise 134,20 €. Weniger als 5 Gruppen: kein Betrag genannt.
    @key p59b/abs1/z2 -/
def ptsKoordination (vierSchulstufen : Bool) (gruppen : Nat) : Option Nat :=
  if gruppen < 5 then none
  else if gruppen ≤ 11 then some (if vierSchulstufen then 11260 else 8950)
  else some (if vierSchulstufen then 13420 else 11260)

example : ptsKoordination false 4 = none ∧ ptsKoordination false 5 = some 8950 ∧ ptsKoordination true 11 = some 11260 ∧
    ptsKoordination false 12 = some 11260 ∧ ptsKoordination true 12 = some 13420 ∧ ptsKoordination false 11 = some 8950 := by decide

/-- § 59b Abs 1 Z 3 und 4: Leitung: einer selbständigen PTS 89,50 € (weniger als 60 leistungsdifferenzierte Schülergruppen), 112,60 € (ab 60);
    einer sonstigen Pflichtschule mit angeschlossener PTS 46,20 €.
    @key p59b/abs1/z3 @key p59b/abs1/z4 -/
def ptsLeitung (selbstaendigePts : Bool) (gruppen : Nat) : Option Nat :=
  if !selbstaendigePts then some 4620
  else if gruppen = 0 then none
  else some (if 60 ≤ gruppen then 11260 else 8950)

example : ptsLeitung false 0 = some 4620 ∧ ptsLeitung true 0 = none ∧ ptsLeitung true 59 = some 8950 ∧ ptsLeitung true 60 = some 11260 := by decide

/-- § 59b Abs 1a Z 1: Mittelschule, Lehrpersonen der Gruppen L 2a in Deutsch, Mathematik, Lebender Fremdsprache im vollen oder überwiegenden
    Stundenausmaß: 89,50 € ein Gegenstand in einer Klasse, 112,60 € bei mehreren Klassen oder Gegenständen. Zusätzlich für Sonderpädagogik
    Eingesetzte (`spfZusatz`) ab drei beziehungsweise sechs Wochenstunden; gilt auch an Sonderschulen nach dem Mittelschul-Lehrplan
    (`mittelschule`).
    @key p59b/abs1a/satz1 @key p59b/abs1a/satz2 @key p59b/abs1a/z1 @key p59b/abs1a/s1/satz2 -/
def msUnterricht (g : LGruppe) (mittelschule : Bool) (klassen faecher : Nat) (spfZusatz : Bool) (wochenstunden : Nat) : Option Nat :=
  if !(mittelschule && (g = .l2a1 || g = .l2a2)) then none
  else
    let regulaer := if klassen = 0 || faecher = 0 then 0 else if klassen = 1 && faecher = 1 then 8950 else 11260
    let spf := if !spfZusatz then 0 else if 6 ≤ wochenstunden then 11260 else if 3 ≤ wochenstunden then 8950 else 0
    if max regulaer spf = 0 then none else some (max regulaer spf)

example : msUnterricht .l2a1 true 1 1 false 0 = some 8950 ∧ msUnterricht .l2a2 true 2 1 false 0 = some 11260 ∧
    msUnterricht .l2a2 true 1 2 false 0 = some 11260 ∧ msUnterricht .l2b1 true 1 1 false 0 = none ∧ msUnterricht .l2a1 false 1 1 false 0 = none ∧
    msUnterricht .l2a1 true 0 1 false 0 = none ∧ msUnterricht .l2a1 true 0 0 true 3 = some 8950 ∧ msUnterricht .l2a1 true 0 0 true 6 = some 11260 ∧
    msUnterricht .l2a1 true 0 0 true 2 = none ∧ msUnterricht .l2a1 true 0 0 true 5 = some 8950 ∧ msUnterricht .l2a1 true 1 0 false 0 = none := by decide

/-- § 59b Abs 1a Z 2 und Schlussteil Satz 1: Koordination an der Mittelschule: 112,60 € bis 12 Klassen, darüber 134,20 €; höchstens drei
    Koordinatorinnen oder Koordinatoren je Schule, je Person eine Zulage; nur Lehrpersonen der Gruppen L 2a (Abs 1a Satz 1).
    `bestellteVorher`: schon Bestellte an der Schule.
    @key p59b/abs1a/z2 @key p59b/abs1a/s1/satz1 -/
def msKoordination (g : LGruppe) (klassen bestellteVorher : Nat) : Option Nat :=
  if !(g = .l2a1 || g = .l2a2) || 3 ≤ bestellteVorher then none else some (if 12 < klassen then 13420 else 11260)

example : msKoordination .l2a1 12 0 = some 11260 ∧ msKoordination .l2a2 13 2 = some 13420 ∧ msKoordination .l2a1 13 3 = none ∧
    msKoordination .l1 5 0 = none := by decide

/-- § 59b Abs 1a Z 3: Leitung der Mittelschule durch Lehrpersonen der Gruppen L 2a: 89,50 € bis acht Klassen, darüber 112,60 €.
    @key p59b/abs1a/z3 -/
def msLeitung (g : LGruppe) (klassen : Nat) : Option Nat :=
  if !(g = .l2a1 || g = .l2a2) then none else some (if 8 < klassen then 11260 else 8950)

example : msLeitung .l2a1 8 = some 8950 ∧ msLeitung .l2a2 9 = some 11260 ∧ msLeitung .l1 9 = none := by decide

/-- § 59b Abs 2 Z 1: Berufsschule, leistungsdifferenzierte Pflichtgegenstände (betriebswirtschaftlich und fachtheoretisch): ein bis zwei
    Schülergruppen 89,50 €, drei bis vier 112,60 €, ab fünf 124,30 €.
    @key p59b/abs2/satz1 @key p59b/abs2/satz2 @key p59b/abs2/z1 -/
def bsUnterricht (gruppen : Nat) : Option Nat :=
  if gruppen = 0 then none else if gruppen ≤ 2 then some 8950 else if gruppen ≤ 4 then some 11260 else some 12430

example : bsUnterricht 0 = none ∧ bsUnterricht 2 = some 8950 ∧ bsUnterricht 3 = some 11260 ∧ bsUnterricht 4 = some 11260 ∧
    bsUnterricht 5 = some 12430 := by decide

/-- § 59b Abs 2 Z 2: Fachkoordination an ganzjährigen und saisonmäßigen Berufsschulen: 89,50 € bei fünf bis elf Schülergruppen, 112,60 € ab zwölf.
    @key p59b/abs2/z2 -/
def bsKoordinationGanzjaehrig (gruppen : Nat) : Option Nat :=
  if gruppen < 5 then none else some (if 12 ≤ gruppen then 11260 else 8950)

example : bsKoordinationGanzjaehrig 4 = none ∧ bsKoordinationGanzjaehrig 5 = some 8950 ∧ bsKoordinationGanzjaehrig 11 = some 8950 ∧
    bsKoordinationGanzjaehrig 12 = some 11260 := by decide

/-- § 59b Abs 2 Z 3: Fachkoordination an lehrgangsmäßigen Berufsschulen: in einem Lehrgang mindestens fünf Gruppen, auf das Schuljahr weniger als 12:
    89,50 €; Jahr 12 bis 16: 112,60 €; mehr als 16: 124,30 €. `hoechsteImLehrgang`: Gruppen in einem Lehrgang.
    @key p59b/abs2/z3 -/
def bsKoordinationLehrgang (gruppenImLehrgang gruppenImJahr : Nat) : Option Nat :=
  if 16 < gruppenImJahr then some 12430
  else if 12 ≤ gruppenImJahr then some 11260
  else if 5 ≤ gruppenImLehrgang then some 8950
  else none

example : bsKoordinationLehrgang 5 11 = some 8950 ∧ bsKoordinationLehrgang 4 11 = none ∧ bsKoordinationLehrgang 4 12 = some 11260 ∧
    bsKoordinationLehrgang 5 16 = some 11260 ∧ bsKoordinationLehrgang 5 17 = some 12430 := by decide

/-- § 59b Abs 2 Z 4 und 5: Leitung einer Berufsschule mit leistungsdifferenziertem Unterricht 88,30 €, Direktorstellvertretung 44,70 €.
    @key p59b/abs2/z4 @key p59b/abs2/z5/satz1 -/
def bsLeitung (leiter leistungsdifferenziert : Bool) : Option Nat :=
  if !leistungsdifferenziert then none else some (if leiter then 8830 else 4470)

example : bsLeitung true true = some 8830 ∧ bsLeitung false true = some 4470 ∧ bsLeitung true false = none := by decide

/-- § 59b Abs 2 Z 5 Satz 3: An lehrgangsmäßigen Berufsschulen gebührt die Zulage abweichend vom ersten Satz für die Dauer des Schuljahres, nicht
    nur der Verwendung.
    @key p59b/abs2/z5/satz3 -/
def gebuehrtGanzesSchuljahr (lehrgangsmaessig : Bool) : Wertung := if lehrgangsmaessig then .ja else .nein

example : gebuehrtGanzesSchuljahr true = .ja ∧ gebuehrtGanzesSchuljahr false = .nein := by decide

/-- § 59b Abs 3: Fachkoordination (bestellt nach § 2 der Verordnung BGBl Nr 135/1985) an Schulen mit musischem oder sportlichem Schwerpunkt: ab vier Klassen 134,20 € (L 2, L 3) oder 157,40 € (L 1),
    bei 9 bis 12 Klassen um 40 %, ab 13 um 80 % erhöht. Weniger als vier Klassen oder eine andere Gruppe: kein Betrag genannt.
    @key p59b/abs3 -/
def schwerpunktKoordination (bestelltNachVO135 : Bool) (g : LGruppe) (klassen : Nat) : Option Nat :=
  let grund : Option Nat := match g with
    | .l1 => some 15740
    | .l2a1 | .l2a2 | .l2b1 | .l3 => some 13420
    | .lph => none
  if !bestelltNachVO135 || klassen < 4 then none
  else grund.map (fun b => if 13 ≤ klassen then b * 180 / 100 else if 9 ≤ klassen then b * 140 / 100 else b)

example : schwerpunktKoordination true .l1 4 = some 15740 ∧ schwerpunktKoordination true .l2a1 8 = some 13420 ∧
    schwerpunktKoordination true .l3 9 = some 18788 ∧ schwerpunktKoordination true .l2b1 13 = some 24156 ∧
    schwerpunktKoordination true .l1 12 = some 22036 ∧ schwerpunktKoordination true .l1 13 = some 28332 ∧
    schwerpunktKoordination true .l1 3 = none ∧ schwerpunktKoordination true .lph 5 = none ∧ schwerpunktKoordination false .l1 13 = none := by decide

/-- § 59b Abs 4: Prozentsatz der Schülerberatung an Mittelschulen nach der Klassenzahl. -/
def prozentMS (klassen : Nat) : Nat :=
  if klassen ≤ 4 then 60 else if klassen ≤ 7 then 75 else if klassen ≤ 9 then 90 else if klassen ≤ 12 then 100
  else if klassen ≤ 15 then 110 else if klassen ≤ 18 then 120 else 130

example : [4, 5, 7, 8, 9, 10, 12, 13, 15, 16, 18, 19].map prozentMS = [60, 75, 75, 90, 90, 100, 100, 110, 110, 120, 120, 130] := by decide

/-- § 59b Abs 4: Schülerberatung an der Mittelschule: Prozentsatz von 176,20 €, je Schule nur einer Lehrperson (`schonVergeben`).
    @key p59b/abs4 -/
def schuelerberaterMS (klassen : Nat) (schonVergeben : Bool) : Option (Nat × Nat) :=
  if schonVergeben || klassen = 0 then none else some (abUndAuf (17620 * prozentMS klassen) 100)

example : schuelerberaterMS 4 false = some (10572, 10572) ∧ schuelerberaterMS 5 false = some (13215, 13215) ∧
    schuelerberaterMS 7 false = some (13215, 13215) ∧ schuelerberaterMS 8 false = some (15858, 15858) ∧
    schuelerberaterMS 9 false = some (15858, 15858) ∧ schuelerberaterMS 10 false = some (17620, 17620) ∧
    schuelerberaterMS 13 false = some (19382, 19382) ∧ schuelerberaterMS 15 false = some (19382, 19382) ∧
    schuelerberaterMS 16 false = some (21144, 21144) ∧ schuelerberaterMS 19 false = some (22906, 22906) ∧
    schuelerberaterMS 12 true = none ∧ schuelerberaterMS 0 false = none := by decide

/-- § 59b Abs 5: Schülerberatung an Sonderschulen ab zwei Klassen der 5. bis 9. Schulstufe: Prozentsatz von 57,70 €; je Schule nur eine Person.
    @key p59b/abs5 -/
def schuelerberaterSO (klassen : Nat) (schonVergeben : Bool) : Option (Nat × Nat) :=
  if schonVergeben || klassen < 2 then none
  else
    let p := if klassen = 2 then 60 else if klassen = 3 then 80 else if klassen = 4 then 100 else if klassen = 5 then 115
      else if klassen = 6 then 130 else if klassen = 7 then 145 else 160
    some (abUndAuf (5770 * p) 100)

example : schuelerberaterSO 1 false = none ∧ schuelerberaterSO 2 false = some (3462, 3462) ∧ schuelerberaterSO 3 false = some (4616, 4616) ∧
    schuelerberaterSO 4 false = some (5770, 5770) ∧ schuelerberaterSO 5 false = some (6635, 6636) ∧ schuelerberaterSO 6 false = some (7501, 7501) ∧
    schuelerberaterSO 7 false = some (8366, 8367) ∧ schuelerberaterSO 8 false = some (9232, 9232) ∧ schuelerberaterSO 3 true = none := by decide

/-- § 59b Abs 6: Schülerberatung an selbständigen Polytechnischen Schulen (ruhegenussfähig): 40 % bis 2 Klassen, je 2 Klassen 20 Punkte mehr,
    über 20 Klassen 240 % von 176,20 €; je Schule nur eine Person.
    @key p59b/abs6 -/
def schuelerberaterPTS (klassen : Nat) (schonVergeben : Bool) : Option (Nat × Nat) :=
  if schonVergeben || klassen = 0 then none
  else
    let p := min 240 (40 + 20 * ((klassen - 1) / 2))
    some (abUndAuf (17620 * p) 100)

example : schuelerberaterPTS 2 false = some (7048, 7048) ∧ schuelerberaterPTS 3 false = some (10572, 10572) ∧
    schuelerberaterPTS 10 false = some (21144, 21144) ∧ schuelerberaterPTS 19 false = some (38764, 38764) ∧
    schuelerberaterPTS 20 false = some (38764, 38764) ∧ schuelerberaterPTS 21 false = some (42288, 42288) ∧ schuelerberaterPTS 30 false = some (42288, 42288) ∧
    schuelerberaterPTS 5 true = none ∧ schuelerberaterPTS 0 false = none := by decide

/-! ## § 59c Administration, Vertretung der Schulleitung, Bereichsleitung -/

/-- § 59c Abs 1: Zur Vertretung und verwaltungsmäßigen Unterstützung der Schulleitung bestellt (§ 9 Abs 1 BLVG), ab zwölf Klassen: die Hälfte der
    Zulage, die ihr nach § 57 als Leitung gebührte (`leiterZulage`).
    @key p59c/abs1 -/
def vertretungZulage (bestellt : Bool) (klassen leiterZulage : Nat) : Option (Nat × Nat) :=
  if bestellt && decide (12 ≤ klassen) then some (abUndAuf leiterZulage 2) else none

example : vertretungZulage true 12 101281 = some (50640, 50641) ∧ vertretungZulage true 11 101281 = none ∧ vertretungZulage false 20 101281 = none := by
  decide

/-- § 59c Abs 2 und 3: Mit der Administration nach § 207n Abs 7 oder 8 BDG betraut: wie Abs 1, wenn die Einrechnung mindestens 6,3 Werteinheiten
    beträgt (`einrechnungZehntel` mindestens 63) und die Schule mindestens zwölf Klassen hat. Bei mehreren Schulen eines Clusters werden die
    Klassen zusammengezählt, bei mehreren Lehrpersonen gebührt der Anteil an der Verwendung (`teil / voll`).
    @key p59c/abs2 @key p59c/abs3 -/
def administrationZulage (betraut : Bool) (einrechnungZehntel : Nat) (klassenJeSchule : List Nat) (leiterZulage teil voll : Nat) :
    Option (Nat × Nat) :=
  if !(betraut && decide (63 ≤ einrechnungZehntel) && decide (12 ≤ klassenJeSchule.sum)) || voll = 0 || voll < teil then none
  else some (abUndAuf (leiterZulage * teil) (2 * voll))

example : administrationZulage true 63 [6, 6] 100000 1 1 = some (50000, 50000) ∧ administrationZulage true 62 [20] 100000 1 1 = none ∧
    administrationZulage true 70 [11] 100000 1 1 = none ∧ administrationZulage false 70 [20] 100000 1 1 = none ∧
    administrationZulage true 70 [20] 100000 1 3 = some (16666, 16667) ∧ administrationZulage true 70 [20] 100000 3 4 = some (37500, 37500) ∧ administrationZulage true 70 [20] 100000 2 1 = none ∧
    administrationZulage true 70 [20] 100000 0 0 = none := by decide

/-- § 59c Abs 4: Bereichsleitung (§ 207p Abs 2 BDG): Betrag wie § 57 Abs 2 lit b in der Dienstzulagengruppe V in der Stufe nach § 57 Abs 2a, um die
    Funktionszeit-Erhöhung (`erhoehungPromille`, § 57 Abs 3 und 4) erhöht; keine Zulage im Schulcluster mit bis zu 200 Schülerinnen und
    Schülern oder nach § 207n Abs 11 letzter Satz BDG (`fall207nAbs11`); sie gebührt nur, soweit sie die nach § 57 Abs 12 gebührende
    (`zulage57Abs12`) übersteigt.
    @key p59c/abs4/satz1 @key p59c/abs4/satz2 @key p59c/abs4/satz3 @key p59c/abs4/satz4 @key p59c/abs4/satz6 -/
def bereichsleitungZulage (bdaMonate erhoehungPromille schueler zulage57Abs12 : Nat) (fall207nAbs11 : Bool) : Option (Nat × Nat) :=
  if schueler ≤ 200 || fall207nAbs11 then none
  else
    (Leiterzulage.betrag .l1 .v (Leiterzulage.stufe .lphL1L2a bdaMonate)).map (fun b =>
      let (u, o) := abUndAuf (b * (1000 + erhoehungPromille)) 1000
      (u - zulage57Abs12, o - zulage57Abs12))

theorem gehg_bereichsleitung_kleiner_cluster :
    bereichsleitungZulage 0 0 200 0 false = none ∧ bereichsleitungZulage 0 0 201 0 false = some (67610, 67610) := by decide

example : bereichsleitungZulage 161 0 300 0 false = some (67610, 67610) ∧ bereichsleitungZulage 162 0 300 0 false = some (72230, 72230) ∧
    bereichsleitungZulage 258 150 300 0 false = some (88205, 88205) ∧ bereichsleitungZulage 0 0 300 7610 false = some (60000, 60000) ∧
    bereichsleitungZulage 0 0 300 70000 false = some (0, 0) ∧ bereichsleitungZulage 0 0 300 0 true = none := by decide

end AustrianLawLean.GehG.LehrerSchulzulagen
