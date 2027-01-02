import AustrianLawLean.StLLDAG.Gesetz

/-!
# Steiermark: Verordnung zum Steiermärkischen land- und forstwirtschaftlichen Landeslehrer-Dienstrechts-Ausführung (20000558): Punkte je Rang

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer `20000558`, geltende Fassung am 2. Jänner 2027, in Kraft seit 1. 9. 2013 (§ 8). Einzige Fassung
(kein früherer Text im RIS-Verzeichnis). Dokumente: § 1 `LST40009254`, § 2 `LST40009255`, § 3 `LST40009256`, § 4 `LST40009257`,
§ 5 `LST40009258`, § 6 `LST40009259`, § 7 `LST40009260`, § 8 `LST40009261`. Grundlage: § 1 Abs 5 des StLLDAG (Gesetz 20000194), dessen Tabelle in
`StLLDAG/Gesetz.lean` steht.

Quellen: die oben genannten Dokumente (§ 4 auch in `.ris-cache/LST40009257.txt`).

## Was die Verordnung rechnet

Jede Funktion gibt die Punkte für einen **Rang** zurück. Rang 1 ist die oder der Erstgereihte. Der Rang selbst
(wer vor wem gereiht wird) ist eine Eingabe: Die Verordnung sagt nicht, wie ein Gleichstand im Rang aufzulösen
ist, und ein solcher Fall wird hier nicht entschieden.

* `none` heißt nur: Rang 0 ist kein Rang (oder der Tag liegt vor dem Inkrafttreten, `punkteNachStichtag`).
* Lesart: Die Stufenfolgen enden bei 0 Punkten. Der Text sagt „keine Punkteabzüge“ bei §§ 2, 6 und 7; bei §§ 4 und 5 ist die
  Untergrenze 0 eine Lesart ohne ausdrücklichen Satz.
* Lesart (§ 7 Abs 1 und 2): Eine Stellungnahme ohne Begründung, ohne Reihung oder mit Gleichstand bekommt keine Punkte. Die Eingabe
  `rang` ist der Platz, den eine gültige Stellungnahme in der Reihung hat; ob ungültige Stellungnahmen mitzählen, sagt der Text nicht.

## Geltungsbeginn

* Die Verordnung gilt seit 1. 9. 2013 (§ 8). Für Bewertungen vor diesem Tag gibt es keine Regel in diesem Text
  (`punkteNachStichtag`). Die Tabelle des Gesetzes (§ 1) ist seit 22. 8. 2013 gleich.

## Verwendungszeiten (§ 3)

* Abs 1: Monate je Art mit einem Faktor: ausgeschriebene Schulart 0,15, andere Schularten 0,05, Schulleitung an der
  ausgeschriebenen Schulart 0,2. Gerechnet wird in Hundertsteln (15, 5, 20), damit keine Brüche entstehen. Der Text
  nennt keine Rundung; die Monate sind ganze Zahlen (Eingabe). Teilmonate: offen, nicht modelliert.
* Abs 2: 50, 30, 10 Punkte für die ersten drei Ränge, keiner mehr.

## Nicht modelliert

* § 3 Abs 1 Z 3 nennt nur die Schulleitung an der ausgeschriebenen Schulart; zur Schulleitung an einer anderen Schulart sagt der
  Text nichts, dafür gibt es keinen Faktor.
* § 4 Abs 1 (Bildungsaktivitäten: mindestens zwei Tage zu acht Stunden, je Aktivität ein Punkt, Obergrenzen 50, 50 und 100): nicht gerechnet; die Punkte je Aktivität und die Gruppensummen sind Eingaben.
* § 6 Abs 2 (Feststellung „nicht geeignet“): nicht modelliert. Eine als ungeeignet festgestellte Person kann daher im Modell vorne stehen.
* Zuständigkeiten (Schulbehörde, Begutachtung) sind Eingaben.
* Die Begutachtung durch ein externes Unternehmen (§ 6 Abs 1, § 1 Abs 3 des Gesetzes) wird nur als Rang eingegeben.
* Zur Ausschreibung und zum Inkrafttreten (§ 8): ohne Rechtsfolge für die Punkte.
-/

namespace StLLDAG.Verordnung

open StLLDAG

/-- Die Leistungsfeststellung oder bisherige Bewährung bei pädagogischen und administrativen Aufgaben, § 1:
    ausgezeichnet und mit den Unterlagen vorgelegt ergibt 50 Punkte; sonst keinen Punkt. -/
inductive Nachweis where
  | ausgezeichnetVorgelegt
  | keinOderNichtVorgelegt
  deriving DecidableEq, Repr

/-- Punkte nach § 1 der Verordnung (Maximum 50 = Zeile 1 der Tabelle im Gesetz). -/
def leistungPunkte : Nachweis → Nat
  | .ausgezeichnetVorgelegt => 50
  | .keinOderNichtVorgelegt => 0

/-- Stufenfolge: `erste` Punkte für den ersten Rang, danach je Rang `schritt` Punkte weniger (§ 2 für den
    Vorrückungsstichtag, § 5 für die Schulinspektion, § 7 Abs 2 und 3 für die Stellungnahmen).
    Der Rang ist 1-basiert. „Keine Punkteabzüge“ heißt: Die Punkte sinken nie unter 0 (Abzug bis 0, Nat-Subtraktion). -/
def abstufung (erste schritt : Nat) : Nat → Option Nat
  | 0 => none
  | k + 1 => some (erste - schritt * k)

/-- § 2: „Die Bewerberin/Der Bewerber mit dem frühesten Vorrückungsstichtag erhält 50 Punkte“; die nächste 40 Punkte, jede weitere 10 weniger als die Vorgereihte oder der Vorgereihte; keine Punkteabzüge, also nie unter 0 (‚Stufenfolge‘). -/
def vorrueckungPunkte (rang : Nat) : Option Nat := abstufung 50 10 rang

/-- § 3 Abs 2: 50 für den ersten, 30 für den zweiten, 10 für den dritten Rang; jede weitere 0 Punkte. Rang 0 ist kein Rang (dort gibt die Funktion 0, ohne Bedeutung; die anderen Rangfunktionen geben `none`). -/
def verwendungRangPunkte : Nat → Nat
  | 1 => 50
  | 2 => 30
  | 3 => 10
  | _ => 0

/-- § 3 Abs 1 in Hundertsteln: Monate an der ausgeschriebenen Schulart mal 15, an anderen Schularten mal 5,
    als Schulleiterin oder Schulleiter an der ausgeschriebenen Schulart mal 20. -/
def verwendungWert (ausgeschriebeneArt andereArt leitung : Nat) : Nat :=
  15 * ausgeschriebeneArt + 5 * andereArt + 20 * leitung

/-- § 4 Abs 2: 200 für den ersten, 150 für den zweiten, 100 für den dritten Rang; jede weitere um je 20 weniger
    als die oder der Vorgereihte. -/
def berufsbiografieRangPunkte : Nat → Option Nat
  | 0 => none
  | 1 => some 200
  | 2 => some 150
  | 3 => some 100
  | k + 4 => abstufung 100 20 (k + 2)

/-- § 5: 100 für den Erstgereihten, jede weitere um je 20 weniger. -/
def inspektionRangPunkte (rang : Nat) : Option Nat := abstufung 100 20 rang

/-- § 6 Abs 1: je Auswahlkriterium (5 Stück zu je 80) 80 für den Erstgereihten, 60 für den Zweiten, 40 für den Dritten, jede
    weitere um je 10 weniger. Die fünf Ergebnisse werden summiert („Diese Punkte sind zu summieren“); nach der Summe wird
    endgültig gereiht (`persoenlichkeitEndPunkte`). Diese Stufen dienen nur der Reihung je Kriterium. -/
def persoenlichkeitRangPunkte : Nat → Option Nat
  | 0 => none
  | 1 => some 80
  | 2 => some 60
  | 3 => some 40
  | k + 4 => abstufung 40 10 (k + 2)

/-- § 6 Abs 1 Schluss: die Punkte der Z 2 nach der endgültigen Reihung über die Summe: 400, 300, 200, jede weitere um je 20
    weniger, nie unter 0. Das ist der Wert für `Bewertung.z2`, nicht die Summe der fünf Kriteriumspunkte. -/
def persoenlichkeitEndPunkte : Nat → Option Nat
  | 0 => none
  | 1 => some 400
  | 2 => some 300
  | 3 => some 200
  | k + 4 => abstufung 200 20 (k + 2)

/-- Beispiel: Rang 1, 3 und 4 der endgültigen Reihung. -/
example : persoenlichkeitEndPunkte 1 = some 400 ∧ persoenlichkeitEndPunkte 3 = some 200 ∧
    persoenlichkeitEndPunkte 4 = some 180 := by decide

/-- Eine Stellungnahme nach § 7 Abs 1: begründet, spricht sich für eine Person aus und reiht bei mehreren;
    ohne Begründung, ohne Reihung oder mit Gleichstand ergibt sie keine Punkte; „Eine ex-aequo-Reihung ist unzulässig.“ -/
inductive Stellungnahme where
  | gereiht
  | ohneGrundOderReihung
  deriving DecidableEq, Repr

/-- Gilt die Stellungnahme für die Punkte (§ 7 Abs 1)? Eine ungültige Stellungnahme ist als Ganzes ohne Punkte. -/
def stellungnahmeBewertbar : Stellungnahme → Bool
  | .gereiht => true
  | .ohneGrundOderReihung => false

/-- Punkte für eine Stellungnahme (§ 7 Abs 2 und 3): eine ungültige Stellungnahme bekommt ausdrücklich `some 0`
    (der Text: „werden keine Punkte für diese Stellungnahme vergeben“); eine gültige bekommt die Stufenfolge `erste`, `schritt` (100/20 bzw. 50/20). -/
def stellungnahmePunkte (erste schritt : Nat) (s : Stellungnahme) (rang : Nat) : Option Nat :=
  if stellungnahmeBewertbar s then abstufung erste schritt rang else some 0

/-- Die Punkte nach dieser Verordnung gelten erst ab ihrem Inkrafttreten am 1. 9. 2013 (§ 8). Für einen Rang vor diesem Stichtag
    (`nachStichtag` false) gibt der Text keine Regel her: `none`, nicht 0. -/
def punkteNachStichtag (nachStichtag : Bool) (f : Nat → Option Nat) (rang : Nat) : Option Nat :=
  if nachStichtag then f rang else none

example : punkteNachStichtag false vorrueckungPunkte 1 = none ∧ punkteNachStichtag true vorrueckungPunkte 1 = some 50 := by decide

/-! ### Sätze -/

/-- Rang 1 erhält bei jeder Stufenfolge genau das Maximum der Zeile im Gesetz (Beispiel für das Zusammenspiel). -/
theorem rang1_vorrueckung : vorrueckungPunkte 1 = some (maxPunkte .vorrueckungsstichtag) := by decide

theorem rang1_inspektion : inspektionRangPunkte 1 = some (maxPunkte .schulinspektion) := by decide

theorem rang1_berufsbiografie : berufsbiografieRangPunkte 1 = some (maxPunkte .berufsbiografie) := by decide

theorem rang1_persoenlichkeit : persoenlichkeitRangPunkte 1 = some (maxPunkte .fuehrungsqualitaet) := by decide

theorem rang1_stellung_schulgemeinschaft :
    stellungnahmePunkte 100 20 .gereiht 1 = some (maxPunkte .stellungSchulgemeinschaft) := by decide

theorem rang1_stellung_personalvertretung :
    stellungnahmePunkte 50 20 .gereiht 1 = some (maxPunkte .stellungPersonalvertretung) := by decide

theorem rang1_verwendung : verwendungRangPunkte 1 = maxPunkte .verwendungszeiten := by decide

theorem rang1_leistung : leistungPunkte .ausgezeichnetVorgelegt = maxPunkte .leistungsfeststellung := by decide

/-- Eine Schulleitung an der ausgeschriebenen Schulart zählt mehr als gleich viele Monate als Lehrerin oder Lehrer
    an der ausgeschriebenen Schulart, und diese mehr als an einer anderen Schulart (§ 3 Abs 1). -/
theorem verwendung_rangfolge_monat (m : Nat) (h : 0 < m) :
    verwendungWert 0 0 m > verwendungWert m 0 0 ∧ verwendungWert m 0 0 > verwendungWert 0 m 0 := by
  unfold verwendungWert; omega

/-- Beispiel: für zwölf Monate. -/
example : verwendungWert 0 0 12 > verwendungWert 12 0 0 ∧ verwendungWert 12 0 0 > verwendungWert 0 12 0 :=
  verwendung_rangfolge_monat 12 (by decide)

/-- Die Punkte für den Vorrückungsstichtag sind ab dem 6. Rang 0 und bleiben dort (keine Punkteabzüge). -/
theorem vorrueckung_endet_bei_null (r : Nat) (h : 6 ≤ r) : vorrueckungPunkte r = some 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, r = k + 6 := ⟨r - 6, by omega⟩
  show some (50 - 10 * (k + 5)) = some 0
  congr 1; omega

/-- Beispiel: Rang 10. -/
example : vorrueckungPunkte 10 = some 0 := vorrueckung_endet_bei_null 10 (by decide)

/-! ### Beispiele -/

/-- Beispiel: 10 Monate an der ausgeschriebenen Schulart ergeben 150 Hundertstel (1,5 Punkte), 20 Monate als Schulleiterin
    an dieser Schulart ergeben 400 Hundertstel. -/
example : verwendungWert 10 0 0 = 150 ∧ verwendungWert 0 0 20 = 400 := by decide

/-- Beispiel: Der dritte Rang bei der Berufsbiografie bekommt 100, der vierte 80 Punkte. -/
example : berufsbiografieRangPunkte 3 = some 100 ∧ berufsbiografieRangPunkte 4 = some 80 := by decide

/-- Beispiel: Eine gültige Stellungnahme im Rang 3 der Schulgemeinschaft bekommt 60; eine ohne Begründung bekommt 0. -/
example : stellungnahmePunkte 100 20 .gereiht 3 = some 60 ∧
    stellungnahmePunkte 100 20 .ohneGrundOderReihung 3 = some 0 := by decide

/-- Beispiel: Rang 7 bei der Persönlichkeit ergibt 0 Punkte, Rang 8 bleibt bei 0 (keine Punkteabzüge unter 0). -/
example : persoenlichkeitRangPunkte 7 = some 0 ∧ persoenlichkeitRangPunkte 8 = some 0 := by decide

/-- Beispiel: Die Verwendungszeit kann nicht mehr Punkte bringen als ihr Rang zulässt: Rang 4 erhält 0. -/
example : verwendungRangPunkte 4 = 0 := by decide

end StLLDAG.Verordnung
