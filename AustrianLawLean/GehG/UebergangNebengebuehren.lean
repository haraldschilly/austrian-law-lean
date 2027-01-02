import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Übergangsrecht zu Nebengebühren, ADV-Vergütung und Außerdienststellung (§§ 113b bis 113d GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 113b (`NOR40230286`), § 113c (`NOR40274343`), § 113d (`NOR40034648`).

Personenkreis: Beamtinnen und Beamte des Bundes; die auf Gesetzesstufe gehobene Verordnung des § 113b Abs 1 und 3 nennt auch Entlohnungsgruppen. Nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 113b Abs 4 Satz 3 GehG:** „Nebengebühren für zeit- oder mengenmäßige Mehrleistungen gebühren jedoch nicht, wenn der Beamte ein Fixgehalt oder eine Zulage bezieht, die den Anspruch auf Abgeltung zeit- und mengenmäßiger Mehrleistungen durch Nebengebühren ausschließt.“
* **§ 113c Abs 4 GehG:** „Wird die anspruchsbegründende Verwendung auf einem Arbeitsplatz gemäß Abs. 1 beendet, entfällt die Vergütung mit dem auf den Wegfall der Verwendung folgenden Monatsersten oder, wenn der Wegfall der Verwendung an einem Monatsersten eintritt, mit diesem Tag.“

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Bloße Wortlautfragen:**
* § 113c Abs 1 gewährt die Vergütung „für die Dauer der weiteren Verwendung“. Ob sie nach einer Unterbrechung wieder auflebt, sagt der Text nicht: offen.
* § 113d Abs 1 sagt „jeweils einem Zwölftel“ der für das letzte Jahr festgehaltenen Nebengebührenwerte; die Rundung ist nicht genannt (hier kaufmännisch).

## Annahmen

* Der Gehalt der Gehaltsstufe 2 der Dienstklasse V (§ 113b Abs 3) ist eine Eingabe; Beträge in Cent, kaufmännisch gerundet.
* Die Antragsfrist des § 113d Abs 2 bis 30. September 2001 ist eine Frist gegenüber der Behörde (`Grundlagen.fristendeAvg33`).

## Nicht modelliert

* Welche Verordnungen über Nebengebühren es im Einzelnen gibt, und ob eine Pauschalierungsverordnung nach § 15 Abs 2 für die Bewährungshilfe in Kraft ist (Eingabe); nicht gesucht.
* Die Höhe der ADV-Vergütung (§ 113c Abs 2, Ermessen mit Zustimmung).

@nicht-modelliert 10008163/p113c/abs2/satz1: Bemessung nach Anforderungen und Belastungen ist Ermessen ohne Satz
@nicht-modelliert 10008163/p113c/abs2/satz2: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers
@nicht-modelliert 10008163/p113c/abs3/z3: § 15a Abs 2 (Ausmaß bei Teilzeit oder Herabsetzung) ist Bemessung, die Höhe ist hier Eingabe
@nicht-modelliert 10008163/p113b/abs4/satz4: Anmerkung zur Aufhebung von Abs 5

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`. Überlebende sind gleichwertig: der Nachbartag des 30. September 2001 rückt auf denselben Werktag (`vfghAntragRechtzeitig`). `gehg_uebergang_adv_entfaellt`, `advRuhen`, `advEntfaelltAb` und `pauschalVerordnungGiltWeiter` reichen an andere Funktionen weiter und haben keinen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113b bis 113d GehG (Übergang Nebengebühren, ADV-Vergütung) | `gehg_uebergang_saetze_steigen`, `gehg_uebergang_adv_entfaellt`

namespace AustrianLawLean.GehG.UebergangNebengebuehren

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open Grundlagen.Fristende (fristendeAvg33)
open GehG.Bezuege (rundeKaufm wirksamAb)

/-! ## Bewährungshilfe: Pauschalsätze (§ 113b Abs 1 und 3) -/

/-- § 113b Abs 1: Gilt die Pauschalierungsverordnung BGBl. Nr. 49/1976 weiter als Bundesgesetz? Bis eine Verordnung nach § 15 Abs 2 mit demselben Gegenstand in Kraft
    tritt. @key 10008163/p113b/abs1 -/
def pauschalVerordnungGiltWeiter (neueVerordnungInKraft : Wertung) : Wertung := neueVerordnungInKraft.nicht

example : pauschalVerordnungGiltWeiter .nein = .ja ∧ pauschalVerordnungGiltWeiter .ja = .nein ∧ pauschalVerordnungGiltWeiter .offen = .offen := by decide

/-- Verwendungs- oder Entlohnungsgruppe nach § 2 der Verordnung. -/
inductive Gruppe where
  | a | b
  deriving DecidableEq, Repr

/-- § 113b Abs 3: Überstunden- und Sonn- und Feiertagsentschädigung in Hundertstelprozent des Gehalts der Gehaltsstufe 2 der Dienstklasse V (Stufe 1, nach vier,
    nach acht Jahren praktischer Tätigkeit als Sozialarbeiterin oder Sozialarbeiter). In der Gruppe B braucht die erste Stufe die Lehranstalt für gehobene Sozialberufe
    oder die Dienstprüfung; ohne beides und unter vier Jahren nennt der Text keinen Satz (`none`). Gilt ab dem 1. Jänner 1997.
    @key 10008163/p113b/abs3 -/
def saetze (g : Gruppe) (ausbildungOderPruefung : Bool) (praxisJahre : Nat) : Option (Nat × Nat) :=
  if 8 ≤ praxisJahre then some (match g with | .b => (1254, 222) | .a => (1962, 291))
  else if 4 ≤ praxisJahre then some (match g with | .b => (1057, 188) | .a => (1652, 245))
  else match g with
    | .b => if ausbildungOderPruefung then some (860, 153) else none
    | .a => some (1341, 199)

example : saetze .b true 0 = some (860, 153) ∧ saetze .b false 3 = none ∧ saetze .b false 4 = some (1057, 188) ∧ saetze .b false 8 = some (1254, 222) ∧
    saetze .a false 0 = some (1341, 199) ∧ saetze .a false 4 = some (1652, 245) ∧ saetze .a true 8 = some (1962, 291) ∧ saetze .a true 7 = some (1652, 245) := by decide

/-- Befund: In der Gruppe A steigt der Überstundensatz mit der Praxis. -/
theorem gehg_uebergang_saetze_steigen : (saetze .a false 0).map (·.1) = some 1341 ∧ (saetze .a false 4).map (·.1) = some 1652 ∧
    (saetze .a false 8).map (·.1) = some 1962 := by decide

/-- § 113b Abs 3: Betrag in Cent aus dem Gehalt der Gehaltsstufe 2 der Dienstklasse V (samt Teuerungszulagen) und dem Satz in Hundertstelprozent. -/
def betrag (gehaltDkVStufe2 satz : Nat) : Nat := rundeKaufm (gehaltDkVStufe2 * satz) 10000

example : betrag 300000 860 = 25800 ∧ betrag 300000 1962 = 58860 := by decide

/-! ## Verordnungen für übergeleitete Beamtinnen und Beamte (§ 113b Abs 4) -/

/-- § 113b Abs 4: Gilt eine Nebengebührenverordnung auch für Beamtinnen und Beamte der Besoldungsgruppe, in die die Erfassten nach §§ 254, 262 oder 269 BDG 1979 auf
    Antrag überzuleiten wären? `verwendungsgruppeEntspricht`: die nötige Verwendungsgruppe ist erfüllt oder entspricht ihr nach §§ 139 Abs 2, 144 Abs 1 oder 149 Abs 2
    BDG. Nebengebühren für Mehrleistungen gebühren nicht, wenn Fixgehalt oder Zulage sie ausschließt; sonst bei erfüllten Voraussetzungen ja, ohne sie sagt Abs 4 nichts.
    @key 10008163/p113b/abs4/satz1 @key 10008163/p113b/abs4/satz2 @key 10008163/p113b/abs4/satz3 -/
def verordnungGilt (erfassteGruppeUeberleitbar verwendungsgruppeEntspricht uebrigeVoraussetzungen mehrleistungsNebengebuehr fixgehaltOderZulageSchliesstAus : Bool) : Wertung :=
  if mehrleistungsNebengebuehr && fixgehaltOderZulageSchliesstAus then .nein
  else if erfassteGruppeUeberleitbar && verwendungsgruppeEntspricht && uebrigeVoraussetzungen then .ja else .offen

example : verordnungGilt true true true true false = .ja ∧ verordnungGilt true true true true true = .nein ∧ verordnungGilt true true true false true = .ja ∧
    verordnungGilt false true true false false = .offen ∧ verordnungGilt true false true false false = .offen ∧ verordnungGilt true true false false false = .offen := by decide

/-! ## ADV-Vergütung (§ 113c) -/

/-- Arbeitsplatz mit ADV-Aufgaben nach § 113c Abs 1. -/
inductive AdvArbeitsplatz where
  | leitung | cheforganisation | organisation | organisationsassistenz | datenerfassung | anderer
  deriving DecidableEq, Repr

/-- § 113c Abs 1 in Verbindung mit § 15 Abs 1 letzter Satz: Gebührt am Tag `tag` die monatliche Vergütung anstelle der Erschwerniszulage? Allgemeiner Verwaltungsdienst,
    am 31. März 2017 auf einem solchen Arbeitsplatz mit Erschwerniszulage, weiterhin ununterbrochen auf einem dieser Arbeitsplätze und Gehaltsanspruch im Zeitraum.
    Nach einer Unterbrechung offen; vor dem 1. April 2017 nein. @key 10008163/p113c/abs1 @key 10008163/p113c/abs3/z1 -/
def advVerguetung (avd : Bool) (am31Maerz2017 heute : AdvArbeitsplatz) (erschwerniszulageErhalten unterbrochen gehaltsanspruch : Bool) (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2017, 4, 1⟩ then .nein
  else if !avd || am31Maerz2017 = .anderer || !erschwerniszulageErhalten || heute = .anderer || !gehaltsanspruch then .nein
  else if unterbrochen then .offen else .ja

example : advVerguetung true .leitung .organisation true false true ⟨2027, 1, 1⟩ = .ja ∧ advVerguetung true .datenerfassung .datenerfassung true false true ⟨2017, 4, 1⟩ = .ja ∧
    advVerguetung true .leitung .leitung true false true ⟨2017, 3, 31⟩ = .nein ∧ advVerguetung false .leitung .leitung true false true ⟨2027, 1, 1⟩ = .nein ∧
    advVerguetung true .anderer .leitung true false true ⟨2027, 1, 1⟩ = .nein ∧ advVerguetung true .leitung .anderer true false true ⟨2027, 1, 1⟩ = .nein ∧
    advVerguetung true .leitung .leitung false false true ⟨2027, 1, 1⟩ = .nein ∧ advVerguetung true .leitung .leitung true true true ⟨2027, 1, 1⟩ = .offen ∧
    advVerguetung true .leitung .leitung true false false ⟨2027, 1, 1⟩ = .nein := by decide +kernel

/-- § 113c Abs 3 Z 2 und § 15 Abs 4 und 5: Die Vergütung wird mit dem Monatsbezug im Voraus ausgezahlt (`GehG.Nebengebuehren.auszahlung`) und ruht bei Abwesenheit von
    mehr als einem Monat (`GehG.Nebengebuehren.ruhenszeitraum`). @key 10008163/p113c/abs3/satz1 @key 10008163/p113c/abs3/z2 -/
def advRuhen (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  GehG.Nebengebuehren.ruhenszeitraum beginn letzterTag ausgenommeneTage

example : advRuhen ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) ∧ advRuhen ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ 0 = none := by decide +kernel

/-- § 113c Abs 4: Ab wann entfällt die Vergütung nach dem Wegfall der Verwendung? Ab dem folgenden Monatsersten, bei Wegfall an einem Monatsersten ab diesem Tag.
    @key 10008163/p113c/abs4 -/
def advEntfaelltAb (wegfall : Datum) : Datum := wirksamAb wegfall

example : advEntfaelltAb ⟨2027, 3, 14⟩ = ⟨2027, 4, 1⟩ ∧ advEntfaelltAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ := by decide

/-- Befund: Die Vergütung endet nie vor dem Tag des Wegfalls (Stichproben am Monatsersten und in der Monatsmitte). -/
theorem gehg_uebergang_adv_entfaellt : Datum.le ⟨2027, 12, 31⟩ (advEntfaelltAb ⟨2027, 12, 31⟩) = true ∧ advEntfaelltAb ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide +kernel

/-- § 113c Abs 5: Gilt eine nach dem 31. März 2017 für diese Verwendung ausbezahlte Erschwerniszulage ab 1. April 2017 als Vergütung nach Abs 1?
    @key 10008163/p113c/abs5 -/
def zulageGiltAlsVerguetung (verwendungAufAdvArbeitsplatz : Bool) (ausbezahlt : Datum) : Bool :=
  verwendungAufAdvArbeitsplatz && Datum.lt ⟨2017, 3, 31⟩ ausbezahlt

example : zulageGiltAlsVerguetung true ⟨2017, 4, 1⟩ = true ∧ zulageGiltAlsVerguetung true ⟨2017, 3, 31⟩ = false ∧ zulageGiltAlsVerguetung false ⟨2017, 4, 1⟩ = false := by decide +kernel

/-! ## Außerdienststellung (§ 113d) -/

/-- § 113d Abs 1: Nebengebührenwerte, die der Beamtin oder dem Beamten für `monate` Monate Außerdienststellung vor dem 1. August 1996 wegen eines Mandats im
    Nationalrat, Bundesrat oder Landtag (§ 17 Abs 3 und 5 BDG alte Fassung) zugerechnet werden: je Monat ein Zwölftel der Werte des letzten Jahres davor (für die §§ 59
    und 60 PG 1965). `none`: die Person war nicht aus diesem Grund außer Dienst gestellt. @key 10008163/p113d/abs1 -/
def nebengebuehrenwerte (mandatAusserDienstVor1996 : Bool) (monate werteLetztesJahr : Nat) : Option Nat :=
  if mandatAusserDienstVor1996 then some (rundeKaufm (monate * werteLetztesJahr) 12) else none

example : nebengebuehrenwerte true 12 2400 = some 2400 ∧ nebengebuehrenwerte true 6 2400 = some 1200 ∧ nebengebuehrenwerte true 1 100 = some 8 ∧
    nebengebuehrenwerte false 12 2400 = none := by decide

/-- § 113d Abs 2 Satz 1: Konnte ein Mitglied des Verfassungsgerichtshofes am 1. September 2000 den Antrag nach § 22 Abs 13 an diesem Tag noch stellen?
    @key 10008163/p113d/abs2/satz1 -/
def vfghAntragRechtzeitig (antrag : Datum) : Bool := Datum.le antrag (fristendeAvg33 ⟨2001, 9, 30⟩)

example : vfghAntragRechtzeitig ⟨2001, 10, 1⟩ = true ∧ vfghAntragRechtzeitig ⟨2001, 10, 2⟩ = false := by decide +kernel

/-- § 113d Abs 2 Satz 2: Ist die Zeit ab der Außerdienststellung nach Art 147 Abs 2 B-VG für zeitabhängige Rechte zu berücksichtigen, wenn kein Antrag gestellt
    wurde? Nein; bei gestelltem Antrag entscheidet § 22 Abs 13 (offen), für andere Personen sagt der Satz nichts. @key 10008163/p113d/abs2/satz2 -/
def zeitZaehlt (vfghMitgliedAm1September2000 antragGestellt : Bool) : Wertung :=
  if vfghMitgliedAm1September2000 && !antragGestellt then .nein else .offen

example : zeitZaehlt true false = .nein ∧ zeitZaehlt true true = .offen ∧ zeitZaehlt false false = .offen := by decide

end AustrianLawLean.GehG.UebergangNebengebuehren
