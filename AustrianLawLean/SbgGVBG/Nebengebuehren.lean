import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Überstunden, Sonn- und Feiertage, Jubiläumszuwendung (§§ 92, 94, 104)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 92 Gem-VBG (LSB40031470, in Kraft seit 16. Juli 2026).** Abs 3: „Die Grundvergütung für die Überstunde oder Mehrstunde ist durch
die Teilung des die Bemessungsgrundlage bildenden Betrages durch die 4,33-fache Anzahl der für den Vertragsbediensteten gemäß § 29
Abs 2 geltenden Wochendienstzeit zu ermitteln.“ Abs 4: „bei Überstunden gemäß § 30 Abs 3 außerhalb der Nachtzeit 50 % und bei
Überstunden während der Nachtzeit (22:00 bis 6:00 Uhr) 100 % der Grundvergütung;“ und „bei Mehrstunden gemäß § 30 Abs 4 dritter Satz
außerhalb der Nachtzeit 25 % und bei Mehrstunden während der Nachtzeit (22:00 bis 6:00 Uhr) 75 % der Grundvergütung.“ Die Fassung
vom 1. Jänner 2016 bis 15. Juli 2026 (LSB40017973) sah für Mehrstunden ohne Unterschied nach der Tageszeit 25 % vor, und ihr Abs 6
nannte für Teilbeschäftigte das Kalendervierteljahr als Abrechnungszeitraum.

**§ 94 Gem-VBG (LSB40031471, in Kraft seit 16. Juli 2026).** Abs 2: „Der Zuschlag beträgt für Dienstleistungen bis einschließlich der
achten Stunde 100 % und ab der neunten Stunde 200 % der Grundvergütung.“ Abs 2a: für zusätzliche Dienstleistungen nach § 37 Abs 2
„bis einschließlich der achten Stunde 75 % und ab der neunten Stunde 150 %.“ Abs 3: turnusweiser Schicht- und Wechseldienst mit
Ersatzruhezeit „gilt der Dienst an den Sonn- und Feiertag als Werktagsdienst.“ Die Fassung bis 15. Juli 2026 (LSB40016147) sah in
Abs 2a 25 % und 50 % vor.

**§ 104 Gem-VBG (LSB40026967, bis 31. Dezember 2026; LSB40031474 ab 1. Jänner 2027).** Abs 1: „Den Vertragsbediensteten kann aus Anlass
der Vollendung einer Dienstzeit von 25, 35 und 40 Jahren für treue Dienste eine Jubiläumszuwendung gewährt werden. Die
Jubiläumszuwendung beträgt jeweils 200 % des Monatsentgelts“. Abs 3 Z 2: die Zuwendung für 40 Jahre auch, wenn nach mindestens
35 Jahren das Dienstverhältnis aus einem anderen Grund als Tod endet „und die oder der Vertragsbedienstete spätestens am Tag der
Beendigung seinen 738. Lebensmonat vollendet.“ Abs 5 in der Fassung bis 2026: Auszahlung mit dem Monatsentgelt für Jänner oder Juli,
der „dem Monat der Vollendung des betreffenden Dienstjubiläums“ als nächster folgt. Ab 2027: „Die Jubiläumszuwendung kann frühestens
gemeinsam mit dem Monatsentgelt für den Monat ausgezahlt werden, in das das Dienstjubiläum fällt.“ Abs 1 bis 4 sind seit dem
1. Juni 2014 (LSB40016149) gleich.

**§ 70 Gem-VBG (LSB40026952, in Kraft seit 1. Jänner 2023).** Abs 4: „Durch die Verwendungszulage nach Abs 1 Z 3 gelten – ausgenommen bei Pflegedienstleiterinnen und
Pflegedienstleitern sowie Verwalterinnen und Verwaltern eines Seniorenwohnheimes – alle Mehrleistungen der Vertragsbediensteten in
zeitlicher und mengenmäßiger Hinsicht als abgegolten.“ Für zeitliche Mehrleistungen kann der Zulagen- und Nebengebührenkatalog
der Gemeinde einen Grenzwert vorsehen.

**§ 95 Gem-VBG (LSB40003663) und § 96 Gem-VBG (LSB40003664), beide seit 1. Jänner 2002.** Die Journaldienstzulage steht „an Stelle der Vergütungen nach den §§ 92 und 94“, die
Bereitschaftsentschädigung „an Stelle der in den §§ 92 bis 94 bestimmten Nebengebühren“.

## Geltungsbeginn

§ 70 Abs 4 ist in der Fassung seit 2023 gelesen, die früheren Fassungen nicht; ob eine Stunde abgegolten ist, ist Eingabe.
§§ 92 und 94: die Funktionen nehmen den Tag der Dienstleistung als `stichtag`, ab dem 16. Juli 2026 die geltende, davor (ab dem
1. Jänner 2016) die frühere Fassung; vor 2016 `none`. § 104: ab dem 1. Juni 2014. Übergang: Wer am 1. April 2001 schon 35 Dienstjahre
hatte, unterliegt statt § 104 Abs 1 und 3 dem alten Gehaltsgesetz (§ 128 Abs 4); für Dienstbeginn vor dem 1. Mai 2009 zählt die
Dienstzeit nach § 129 Abs 11 anders. Die Funktion nimmt die Dienstzeit als Eingabe.

## Lesarten

* **Sonntagsdienst und Verwendungszulage (§ 70 Abs 4):** Ob jeder Dienst am Sonn- oder Feiertag eine Mehrleistung ist, sagt das
  Gesetz nicht; `sonntagsZuschlag` gibt mit dieser Zulage `none`.
* **Bemessungsgrundlage (§ 92 Abs 3):** Die Grundvergütung ist die Bemessungsgrundlage geteilt durch 4,33 mal Wochenstunden; gerechnet
  wird mit Brüchen, gerundet wird erst bei der Auszahlung (§ 86 Abs 3, nicht hier).
* **Zählung der Stunden (§ 94 Abs 2):** „bis einschließlich der achten Stunde“ zählt je Sonn- oder Feiertag ab der ersten Stunde.
* **§ 104 Abs 3 Z 2:** Die vollendeten Lebensmonate am Tag der Beendigung sind Eingabe (738 sind 61 Jahre und 6 Monate); das
  Modell rechnet sie nicht aus dem Geburtsdatum.
* **Auszahlung im Übergang:** Fällt das Jubiläum in die zweite Jahreshälfte 2026, liegt die Auszahlung nach altem Recht im Jänner
  2027, also unter dem neuen Abs 5. Eine Übergangsregel nennt das Gesetz nicht (`offen`).

## Rechtsprechung

Zu „Gem-VBG“ fand die Suche am 28. Dezember 2026 keinen Treffer (Justiz, VwGH, LVwG). Die Wortsuche ‚Salzburger
Gemeinde-Vertragsbedienstetengesetz‘ bei der Justiz brachte neun Treffer; ihre Texte sind nicht gelesen.

## Befunde

* Eine Teilzeitbeschäftigte bekommt für eine Mehrstunde in der Nacht seit dem 16. Juli 2026 dreimal so viel Zuschlag wie vorher
  (75 % statt 25 %), für eine zusätzliche Stunde am Sonntag bis zur achten Stunde ebenso (`nachtmehrstunde_reform`), ab der
  neunten 150 % statt 50 % (`sonntagsZuschlag`).
* Auf die Jubiläumszuwendung besteht kein Anspruch: „kann … gewährt werden“.

## Nicht modelliert

* Welche Abgeltungsart angeordnet wird (§ 30 Abs 3 und 4), die Pauschalierung und die Nebengebühren der §§ 90, 91, 95 bis 102 (§ 103 steht in `SbgGVBG.Fahrtkosten`),
  Journaldienst und Bereitschaft (§§ 95, 96; dort gelten `verguetung` und `sonntagsZuschlag` nicht),
  der Grenzwert im Katalog der Gemeinde (§ 70 Abs 4, Eingabe), die Verwendungsabgeltung, § 92 Abs 5, 7 und 8, § 94 Abs 4 (Zulage für Dienst im Turnus nach § 29 Abs 6), § 1 (Geltungsbereich, nicht die Stadt Salzburg), § 104 Abs 2 (Anrechnung der Zeiten), Abs 4 (Hinterbliebene).
-/

-- Modultabelle: §§ 92, 94, 104 Gem-VBG (Salzburg): Überstunden, Sonntagsdienst, Jubiläum | `nachtmehrstunde_reform`, `termin_nach_jubilaeum`

namespace AustrianLawLean.SbgGVBG.Nebengebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Geltende Fassung der §§ 92 und 94 (LGBl Nr 66/2026). -/
def reform : Datum := ⟨2026, 7, 16⟩

/-- Beginn der gerechneten früheren Fassung. -/
def altBeginn : Datum := ⟨2016, 1, 1⟩

/-- § 92 Abs 3: Grundvergütung einer Stunde in Cent. `bemessungCent`: Monatsentgelt samt den genannten Zulagen. `none` bei 0
Wochenstunden. -/
def grundverguetung (bemessungCent wochenstunden : Nat) : Option Rat :=
  if wochenstunden = 0 then none else some ((bemessungCent * 100 : Rat) / (433 * wochenstunden : Rat))

example : grundverguetung 173200 40 = some 1000 := by decide +kernel
example : grundverguetung 300000 0 = none := by decide +kernel

/-- § 30 Abs 3 und 4: Art der Mehrdienstleistung. -/
inductive Art where
  /-- Werktagsüberstunde (Abs 3). -/
  | ueberstunde
  /-- Mehrstunde Teilzeitbeschäftigter (Abs 4 dritter Satz). -/
  | mehrstunde
  deriving DecidableEq, Repr

/-- § 92 Abs 4: Zuschlag in vom Hundert der Grundvergütung; `nacht`: 22:00 bis 6:00 Uhr. `none` vor 2016. Nur für Werktage
(Annahme): An Sonn- und Feiertagen und beim Dienst während der Ersatzruhezeit (§ 94 Abs 3 Satz 2) tritt § 94 an die Stelle
(`sonntagsZuschlag`). -/
def zuschlag (stichtag : Datum) (art : Art) (nacht : Bool) : Option Nat :=
  if Datum.lt stichtag altBeginn then none
  else some <| match art with
    | .ueberstunde => if nacht then 100 else 50
    | .mehrstunde => if nacht ∧ Datum.le reform stichtag then 75 else 25

example : zuschlag ⟨2026, 7, 16⟩ .mehrstunde true = some 75 := by decide +kernel
example : zuschlag ⟨2026, 7, 15⟩ .mehrstunde true = some 25 := by decide +kernel
example : zuschlag ⟨2027, 1, 1⟩ .mehrstunde false = some 25 := by decide +kernel
example : zuschlag ⟨2027, 1, 1⟩ .ueberstunde true = some 100 := by decide +kernel
example : zuschlag ⟨2027, 1, 1⟩ .ueberstunde false = some 50 := by decide +kernel
example : zuschlag ⟨2015, 12, 31⟩ .ueberstunde false = none := by decide +kernel

/-- § 92 Abs 2: Abgeltungsart nach § 30 Abs 3 bzw. 4. -/
inductive Abgeltung where
  /-- Z 1: nur Freizeit (mit Zuschlag). -/
  | freizeit
  /-- Z 2: Geld. -/
  | geld
  /-- Z 3: Freizeit 1:1 und zusätzlich Geld. -/
  | freizeitUndGeld
  deriving DecidableEq, Repr

/-- § 70 Abs 4: Ist eine Stunde Mehrleistung durch die Verwendungszulage abgegolten? `zulageZ3`: Zulage nach § 70 Abs 1 Z 3;
`pflegeOderHeim`: Pflegedienstleitung oder Verwaltung eines Seniorenwohnheimes; `ueberGrenzwert`: Die Stunde liegt über einem im
Katalog der Gemeinde vorgesehenen Grenzwert (ohne Grenzwert `false`). Nach § 71 Abs 2 gilt § 70 Abs 4 auch für die
Verwendungsabgeltung; dieser Fall ist nicht erfasst, die Vergütung kann dann zu hoch sein. -/
def abgegolten70 (zulageZ3 pflegeOderHeim ueberGrenzwert : Bool) : Bool := zulageZ3 && !pflegeOderHeim && !ueberGrenzwert

example : abgegolten70 true false false = true := by decide
example : abgegolten70 true true false = false := by decide
example : abgegolten70 true false true = false := by decide
example : abgegolten70 false false false = false := by decide

/-- § 92 Abs 2 und 4: Vergütung einer Stunde in Cent nach Abgeltungsart, außerhalb von Journaldienst und Bereitschaft (§§ 95, 96),
an Werktagen (an Sonn- und Feiertagen gilt § 94).
`abgegolten`: nach § 70 Abs 4 (`abgegolten70`), dann 0. -/
def verguetung (stichtag : Datum) (art : Art) (nacht abgegolten : Bool) (abgeltung : Abgeltung) (bemessungCent wochenstunden : Nat) : Option Rat :=
  if abgegolten then (zuschlag stichtag art nacht).map (fun _ => 0) else
  match zuschlag stichtag art nacht, grundverguetung bemessungCent wochenstunden with
  | some z, some g =>
    some <| match abgeltung with
      | .freizeit => 0
      | .geld => g * (100 + z : Rat) / 100
      | .freizeitUndGeld => g * (z : Rat) / 100
  | _, _ => none

example : verguetung ⟨2027, 1, 4⟩ .ueberstunde false false .geld 173200 40 = some 1500 := by decide +kernel
example : verguetung ⟨2027, 1, 4⟩ .ueberstunde false false .freizeitUndGeld 173200 40 = some 500 := by decide +kernel
example : verguetung ⟨2027, 1, 4⟩ .ueberstunde false false .freizeit 173200 40 = some 0 := by decide +kernel
example : verguetung ⟨2015, 1, 4⟩ .ueberstunde false false .geld 173200 40 = none := by decide +kernel
example : verguetung ⟨2027, 1, 4⟩ .ueberstunde false true .geld 173200 40 = some 0 := by decide +kernel

/-- § 94 Abs 2, 2a und 3: Zuschlag für die `stunde` (ab 1) an einem Sonntag oder Feiertag in vom Hundert. `zusaetzlich`: Dienst
nach § 37 Abs 2; `turnus`: regelmäßiger Sonn- und Feiertagsdienst mit Ersatzruhezeit (§ 29 Abs 6, § 94 Abs 3: Werktagsdienst,
für ihn keine Vergütung nach Abs 2, sondern allenfalls die Zulage nach Abs 4; `none`). Wer während der Ersatzruhezeit herangezogen
wird, leistet nach § 94 Abs 3 Satz 2 Sonntagsdienst: auch an einem Werktag ist dann `turnus = false` zu setzen (`ersatzruhe_ist_sonntagsdienst`); `zulageZ3`: Verwendungszulage nach § 70
Abs 1 Z 3 ohne Ausnahme (Lesart oben: `none`). `none` auch vor 2016 und bei Stunde 0. Gilt nicht im Journaldienst und in der
Bereitschaft. -/
def sonntagsZuschlag (stichtag : Datum) (stunde : Nat) (zusaetzlich turnus zulageZ3 : Bool) : Option Nat :=
  if Datum.lt stichtag altBeginn ∨ stunde = 0 ∨ turnus ∨ zulageZ3 then none
  else some <|
    if zusaetzlich then
      if Datum.le reform stichtag then (if stunde ≤ 8 then 75 else 150) else (if stunde ≤ 8 then 25 else 50)
    else (if stunde ≤ 8 then 100 else 200)

example : sonntagsZuschlag ⟨2027, 1, 3⟩ 8 false false false = some 100 := by decide +kernel
example : sonntagsZuschlag ⟨2027, 1, 3⟩ 9 false false false = some 200 := by decide +kernel
example : sonntagsZuschlag ⟨2027, 1, 3⟩ 8 true false false = some 75 := by decide +kernel
example : sonntagsZuschlag ⟨2027, 1, 3⟩ 9 true false false = some 150 := by decide +kernel
example : sonntagsZuschlag ⟨2026, 7, 12⟩ 8 true false false = some 25 := by decide +kernel
example : sonntagsZuschlag ⟨2026, 7, 12⟩ 9 true false false = some 50 := by decide +kernel
example : sonntagsZuschlag ⟨2027, 1, 3⟩ 1 false true false = none := by decide +kernel
example : sonntagsZuschlag ⟨2027, 1, 3⟩ 0 false false false = none := by decide +kernel
example : sonntagsZuschlag ⟨2027, 1, 3⟩ 1 false false true = none := by decide +kernel

/-- § 94 Abs 3 Satz 2: Dienst an einem Montag während der Ersatzruhezeit zählt als Sonntagsdienst (100 %), nicht als
Werktagsüberstunde (50 %). -/
theorem ersatzruhe_ist_sonntagsdienst :
    sonntagsZuschlag ⟨2027, 1, 4⟩ 1 false false false = some 100 ∧ zuschlag ⟨2027, 1, 4⟩ .ueberstunde false = some 50 := by
  decide +kernel

theorem nachtmehrstunde_reform :
    zuschlag ⟨2026, 7, 16⟩ .mehrstunde true = some 75 ∧ zuschlag ⟨2026, 7, 15⟩ .mehrstunde true = some 25 ∧
    sonntagsZuschlag ⟨2026, 7, 19⟩ 1 true false false = some 75 ∧ sonntagsZuschlag ⟨2026, 7, 12⟩ 1 true false false = some 25 := by decide +kernel

/-- § 104 Abs 1 bis 3: Voraussetzungen für eine Jubiläumszuwendung zur Dienstzeit von `jahre` Jahren. `endetDurchTod`,
`endetSonst`: Ende des Dienstverhältnisses; `monate` Lebensalter am Tag der Beendigung in vollendeten Monaten. -/
structure Anlass where
  dienstjahre : Nat
  endetDurchTod : Bool
  endetSonst : Bool
  lebensmonate : Nat
  deriving Repr, DecidableEq

/-- Beginn der gerechneten Fassung des § 104 Abs 1 bis 4. -/
def jubilaeumAb : Datum := ⟨2014, 6, 1⟩

/-- Die Anlässe 25, 35 und 40 Jahre, samt der vorzeitigen Zuwendung für 40 Jahre (Abs 3). `stichtag`: Tag des Jubiläums oder der
Beendigung; `none` vor dem 1. Juni 2014. -/
def voraussetzung (stichtag : Datum) (a : Anlass) (jahre : Nat) : Option Bool :=
  if Datum.lt stichtag jubilaeumAb then none
  else some ((decide (jahre = 25 ∨ jahre = 35 ∨ jahre = 40) && decide (jahre ≤ a.dienstjahre))
    || (decide (jahre = 40 ∧ 35 ≤ a.dienstjahre) && (a.endetDurchTod || (a.endetSonst && decide (738 ≤ a.lebensmonate)))))

/-- Muster: Dienstzeit 36 Jahre, Dienstverhältnis endet nicht. -/
def musterAnlass : Anlass := { dienstjahre := 36, endetDurchTod := false, endetSonst := false, lebensmonate := 700 }

example : voraussetzung ⟨2027, 1, 1⟩ musterAnlass 35 = some true := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ musterAnlass 25 = some true := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ musterAnlass 40 = some false := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with dienstjahre := 24 } 25 = some false := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with endetDurchTod := true } 40 = some true := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with endetSonst := true, lebensmonate := 738 } 40 = some true := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with endetSonst := true, lebensmonate := 737 } 40 = some false := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with dienstjahre := 34, endetDurchTod := true } 40 = some false := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ musterAnlass 30 = some false := by decide +kernel
example : voraussetzung ⟨2014, 5, 31⟩ musterAnlass 35 = none := by decide +kernel
example : voraussetzung jubilaeumAb musterAnlass 35 = some true := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with dienstjahre := 35 } 35 = some true := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with dienstjahre := 45 } 39 = some false := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with dienstjahre := 45 } 41 = some false := by decide +kernel
example : voraussetzung ⟨2027, 1, 1⟩ { musterAnlass with dienstjahre := 35, endetDurchTod := true } 40 = some true := by decide +kernel

/-- § 104 Abs 1 Satz 2: Höhe in Cent. `monatsentgeltCent` samt den nach § 61 Abs 1 zuzuzählenden Zulagen (ohne
Verwendungsabgeltung und Kinderzulage). -/
def betragCent (monatsentgeltCent : Nat) : Nat := 2 * monatsentgeltCent

example : betragCent 300000 = 600000 := by decide

/-- § 104 Abs 1: Wird die Zuwendung gewährt? Der Wortlaut sagt „kann“: auch bei erfüllten Voraussetzungen ist die Gewährung eine
Ermessensentscheidung (`offen`), ohne sie steht `nein` fest. Vor dem 1. Juni 2014 `offen` (frühere Fassung nicht gelesen). -/
def gewaehrung (stichtag : Datum) (a : Anlass) (jahre : Nat) : Wertung :=
  match voraussetzung stichtag a jahre with
  | some false => .nein
  | _ => .offen

example : gewaehrung ⟨2027, 1, 1⟩ musterAnlass 35 = .offen := by decide +kernel
example : gewaehrung ⟨2027, 1, 1⟩ musterAnlass 40 = .nein := by decide +kernel
example : gewaehrung ⟨2014, 5, 31⟩ musterAnlass 40 = .offen := by decide +kernel

/-- Jahr und Monat (1 bis 12) der Auszahlung bzw. des frühesten Auszahlungsmonats. -/
structure Monat where
  jahr : Nat
  monat : Nat
  deriving DecidableEq, Repr

/-- § 104 Abs 5 in der Fassung bis 2026: der nächste Jänner oder Juli nach dem Jubiläumsmonat. -/
def naechsterTermin (j : Monat) : Monat :=
  if j.monat < 7 then ⟨j.jahr, 7⟩ else ⟨j.jahr + 1, 1⟩

/-- Ergebnis zum Auszahlungszeitpunkt. -/
inductive Auszahlung where
  /-- Bis 2026: mit dem Entgelt dieses Monats. -/
  | mit (m : Monat)
  /-- Ab 2027: frühestens mit dem Entgelt dieses Monats. -/
  | fruehestens (m : Monat)
  /-- Jubiläum 2026 mit Termin im Jänner 2027: Übergang nicht geregelt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 104 Abs 5 für ein Jubiläum im Monat `j` ohne Ende des Dienstverhältnisses. `none` vor dem Juni 2014 und bei unmöglichem Monat. -/
def auszahlung (j : Monat) : Option Auszahlung :=
  if j.jahr < 2014 ∨ (j.jahr = 2014 ∧ j.monat < 6) ∨ j.monat = 0 ∨ 12 < j.monat then none
  else if 2027 ≤ j.jahr then some (.fruehestens j)
  else if 2027 ≤ (naechsterTermin j).jahr then some .offen
  else some (.mit (naechsterTermin j))

example : auszahlung ⟨2026, 3⟩ = some (.mit ⟨2026, 7⟩) := by decide
example : auszahlung ⟨2026, 6⟩ = some (.mit ⟨2026, 7⟩) := by decide
example : auszahlung ⟨2026, 7⟩ = some .offen := by decide
example : auszahlung ⟨2025, 12⟩ = some (.mit ⟨2026, 1⟩) := by decide
example : auszahlung ⟨2027, 3⟩ = some (.fruehestens ⟨2027, 3⟩) := by decide
example : auszahlung ⟨2014, 5⟩ = none := by decide
example : auszahlung ⟨2014, 6⟩ = some (.mit ⟨2014, 7⟩) := by decide
example : auszahlung ⟨2026, 13⟩ = none := by decide

/-- Bis 2026 liegt der Auszahlungstermin immer nach dem Jubiläumsmonat. -/
theorem termin_nach_jubilaeum (j : Monat) (h : 1 ≤ j.monat) (h2 : j.monat ≤ 12) :
    j.jahr * 12 + j.monat < (naechsterTermin j).jahr * 12 + (naechsterTermin j).monat := by
  unfold naechsterTermin
  split <;> simp only <;> omega

example : 2026 * 12 + 3 < 2026 * 12 + 7 := termin_nach_jubilaeum ⟨2026, 3⟩ (by decide) (by decide)

end AustrianLawLean.SbgGVBG.Nebengebuehren
