import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.GehG.Abgeltungen
import AustrianLawLean.GehG.Dienstklassen

/-!
# GehG 1956 §§ 120 bis 122, 129, 130: Zulagen und Abgeltungen im Dienstklassensystem

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 120 (`NOR40274427`), § 121 (`NOR40168476`), § 122 (`NOR40047628`), § 129 (`NOR12109281`), § 130 (`NOR40274430`).

Personenkreis: Beamtinnen und Beamte des Bundes der Allgemeinen Verwaltung und in handwerklicher Verwendung (Dienstklassensystem); § 130 der Mittlere Post- und Fernmeldedienst. Nicht Vertragsbedienstete, nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 120 Abs 2 GehG** (`p120/abs2`): „Die Verwaltungsdienstzulage gebührt nicht für Zeiträume, für die der Beamte gemäß § 131 Anspruch auf die Heeresdienstzulage hat.“
* **§ 121 Abs 3 GehG** (`p121/abs3/satz2`): „Sie darf in diesem Fall 50% dieses Gehaltes nicht übersteigen.“
* **§ 121 Abs 5 GehG** (`p121/abs5`): „Durch die Verwendungszulage nach Abs. 1 Z 3 gelten alle Mehrleistungen des Beamten in zeitlicher und mengenmäßiger Hinsicht als abgegolten.“
* **§ 122 Abs 1 GehG** (`p122/abs1`): „Leistet der Beamte die im § 121 Abs. 1 erwähnten Dienste nicht dauernd, aber mindestens durch 29 aufeinanderfolgende Kalendertage, so gebührt ihm hiefür eine nicht ruhegenußfähige Verwendungsabgeltung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 3 Abs 4 (Referenzbetrag), § 40a (`GehG.Abgeltungen.exekutivdienstzulage`), § 131 Abs 1.

## Rechtsprechung

Abgefragt: VwGH (Rechtssätze) zu § 121, 171 Treffer, die ersten zehn mit Text gelesen; zu § 130, 0 Treffer. §§ 120, 122 und 129 nicht abgefragt.

* **VwGH Ro 2018/12/0001 (ECLI:AT:VWGH:2018:RO2018120001.J07)**: »muss der Anteil der höherwertigen Dienstverrichtung wenigstens 25 von Hundert des Gesamtvolumens der Tätigkeit erreichen« (zu § 121 Abs 1 Z 1, „erheblich“).
* **VwGH 2013/12/0035 (ECLI:AT:VWGH:2013:2013120035.X02)**: »geht in eine gehaltsrechtlich betrachtet "dauernde" Betrauung über, wenn der Beamte die Aufgaben des höherwertigen Arbeitsplatzes länger als sechs Monate durchgehend ausübt« (angewendet auf die Abgrenzung von § 121 Abs 1 Z 3 und § 122).

## Spannungen

* **§ 121 Abs 3 Satz 2, „dieses Gehaltes“.** Der erste Satz nennt den Referenzbetrag nach § 3 Abs 4, nicht ein Gehalt; das Modell bemisst die 50 % am Referenzbetrag.

## Annahmen

* Die Vorrückungsbeträge sind Eingabe in halben Einheiten; halbe Cent werden kaufmännisch gerundet.
* Der Anteil je Kalendertag wird nach den Tagen des Monats bemessen (Lesart, wie `GehG.Abgeltungen.anteilFuerTage`).

## Nicht modelliert

@nicht-modelliert p121/abs4/satz1: Bemessung nach Höherwertigkeit und Grad der Verantwortung; Folge: die Höhe ist Eingabe
@nicht-modelliert p121/abs4/z1: Bemessungskriterium (Höherwertigkeit), Ermessen
@nicht-modelliert p121/abs4/z2: Bemessungskriterium (Verantwortung und Mehrleistungen), Ermessen
@nicht-modelliert p121/abs4/s1: Satzschluss zu Z 1 und 2
@nicht-modelliert p121/abs4a: Verringerung der 1996 zugrunde gelegten Mehrleistungen im Verhältnis 85,5 zu 83; einmaliger Vorgang, Folge: Bestandsfälle von 1996 sind nicht neu berechnet
@nicht-modelliert p121/abs4b/satz2: welche Vorrückungsbeträge Mehrleistungsanteil sind, ergibt sich aus der Bemessung; Folge: die Aufteilung ist Eingabe

## Mutationsprüfung

Lauf mit `tools/mutiere.py`; für die Überlebenden sind Beispiele ergänzt. Zwei Mutanten bleiben und sind gleichwertig zum Original: in
`verwaltungsdienstzulage` die untere Grenze 5 statt 6 (die Dienstklasse 5 ist schon im Zweig davor erfasst) und in
`exekutivdienstzulage129` das Vertauschen der beiden Wahrheitswerte (sie wirken nur als „oder“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120 bis 122, 129, 130 GehG 1956 (Verwaltungsdienstzulage, Verwendungszulage und -abgeltung, Omnibuslenkerzulage) | `gehg_verwaltungsdienstzulage_nicht_neben_heeresdienstzulage`, `gehg_verwendungsabgeltung_dauernd_null`

namespace AustrianLawLean.GehG.DienstklassenZulagen

open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open GehG.Bezuege (rundeKaufm)
open GehG.Abgeltungen (mindestdauer Exekutivkreis)

/-! ## Verwaltungsdienstzulage (§ 120) -/

/-- § 120: Verwaltungsdienstzulage in Cent je Monat nach der Dienstklasse (III = 3): III bis V 232,50 €, VI bis IX 296,20 €; keine bei Anspruch auf
    die Heeresdienstzulage. Dienstklasse der Vorrückungsklasse: `GehG.Dienstklassen.geltendeDienstklasse`. `none`: Dienstklasse nicht angeführt.
    @key p120/abs1/satz1 @key p120/abs1/satz2 @key p120/abs2 -/
def verwaltungsdienstzulage (dk : Nat) (heeresdienstzulage : Bool) : Option Nat :=
  if heeresdienstzulage then some 0
  else if 3 ≤ dk && dk ≤ 5 then some 23250 else if 6 ≤ dk && dk ≤ 9 then some 29620 else none

example : verwaltungsdienstzulage 3 false = some 23250 ∧ verwaltungsdienstzulage 5 false = some 23250 ∧ verwaltungsdienstzulage 6 false = some 29620 ∧
    verwaltungsdienstzulage 9 false = some 29620 ∧ verwaltungsdienstzulage 2 false = none ∧ verwaltungsdienstzulage 10 false = none ∧
    verwaltungsdienstzulage 5 true = some 0 := by decide

example : verwaltungsdienstzulage (Dienstklassen.geltendeDienstklasse .a 12) false = some 29620 ∧
    verwaltungsdienstzulage (Dienstklassen.geltendeDienstklasse .a 11) false = some 23250 := by decide

/-- Befund: Neben der Heeresdienstzulage gibt es die Verwaltungsdienstzulage nie. -/
theorem gehg_verwaltungsdienstzulage_nicht_neben_heeresdienstzulage (dk : Nat) : verwaltungsdienstzulage dk true = some 0 := rfl

/-! ## Verwendungszulage (§ 121) -/

/-- § 121 Abs 1: Die drei Tatbestände: höherwertige Dienste (Z 1), Dienst einer höheren Dienstklasse (Z 2), besondere Verantwortung (Z 3). -/
inductive Tatbestand where
  | z1 | z2 | z3
  deriving DecidableEq, Repr

/-- § 121 Abs 1 Z 1 nach der Rechtsprechung (VwGH Ro 2018/12/0001): „erhebliches Ausmaß“ verlangt mindestens 25 % des Tätigkeitsvolumens. -/
def erheblich (anteilProzent : Nat) : Wertung := if 25 ≤ anteilProzent then .ja else .nein

example : erheblich 25 = .ja ∧ erheblich 24 = .nein := by decide

/-- § 121 Abs 1 und § 122 nach der Rechtsprechung (VwGH 2013/12/0035): Wer die Aufgaben von `von` bis `bis` (beide Tage mitgezählt) länger als sechs
    Monate durchgehend ausübt, ist dauernd betraut; sonst allein deshalb nicht entschieden (`offen`). -/
def dauerndNachRechtsprechung (von bis : Datum) : Wertung := if le (plusMonate von 6) bis then .ja else .offen

example : dauerndNachRechtsprechung ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ dauerndNachRechtsprechung ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = .offen := by decide +kernel

/-- § 121 Abs 2: Höchstzahl an halben Vorrückungsbeträgen: drei (Z 1 und 2) oder vier (Z 3). -/
def hoechstHalbe : Tatbestand → Nat
  | .z1 | .z2 => 6
  | .z3 => 8

/-- § 121 Abs 1 und 2: Verwendungszulage in Cent bei dauernder Verwendung: `halbe` halbe Vorrückungsbeträge (`vb` Cent). `some 0`: nicht dauernd;
    `none`: die Bemessung überschreitet die Grenze.
    @key p121/abs1/satz1 @key p121/abs1/z1 @key p121/abs1/z2 @key p121/abs1/z3 @key p121/abs2/satz1 @key p121/abs2/satz2 @key p121/abs2/z1
    @key p121/abs2/z2 @key p121/abs2/s1/satz1 -/
def verwendungszulage121 (t : Tatbestand) (dauernd : Bool) (halbe vb : Nat) : Option Nat :=
  if !dauernd then some 0
  else if hoechstHalbe t < halbe then none
  else some (rundeKaufm (halbe * vb) 2)

example : verwendungszulage121 .z1 true 6 10000 = some 30000 ∧ verwendungszulage121 .z1 true 7 10000 = none ∧
    verwendungszulage121 .z2 true 6 10000 = some 30000 ∧ verwendungszulage121 .z2 true 7 10000 = none ∧
    verwendungszulage121 .z3 true 8 10000 = some 40000 ∧ verwendungszulage121 .z3 true 9 10000 = none ∧
    verwendungszulage121 .z3 false 9 10000 = some 0 ∧ verwendungszulage121 .z1 true 1 10001 = some 5001 := by decide

/-- § 121 Abs 2 letzter Satz: In DK III der Verwendungsgruppe A zählen für die Vorrückungsbeträge auch die durch Zeitvorrückung erreichbaren Stufen
    der DK IV.
    @key p121/abs2/s1/satz2 -/
def stufenDkIvZaehlen (dk : Nat) (verwendungsgruppeA : Bool) : Bool := dk = 3 && verwendungsgruppeA

example : stufenDkIvZaehlen 3 true = true ∧ stufenDkIvZaehlen 4 true = false ∧ stufenDkIvZaehlen 3 false = false := by decide

/-- § 121 Abs 3: Verwendungszulage nach Z 3 in Hundertsätzen des Referenzbetrages (Hundertsatz in Hundertstel-Prozent, 5000 = 50 %), höchstens 50 %;
    `none`: darüber.
    @key p121/abs3/satz1 @key p121/abs3/satz2 -/
def verwendungszulageHundertsatz (hundertstel referenzbetrag : Nat) : Option Nat :=
  if 5000 < hundertstel then none else some (rundeKaufm (referenzbetrag * hundertstel) 10000)

example : verwendungszulageHundertsatz 5000 352235 = some 176118 ∧ verwendungszulageHundertsatz 5001 352235 = none ∧
    verwendungszulageHundertsatz 1000 352235 = some 35224 := by decide

/-- § 121 Abs 4b Satz 1 und 4: Wird eine Verwendungszulage nach Z 3 erstmals oder neu bemessen, steht der Mehrleistungsanteil im Ausmaß von 83 %
    zu; der Funktionsanteil bleibt. `none`: kein Mehrleistungsanteil ausgewiesen.
    @key p121/abs4b/satz1 @key p121/abs4b/satz4 @key p121/abs4b/z1 @key p121/abs4b/z2 @key p121/abs4b/s1 -/
def verwendungszulageZ3Neu (funktionsanteil : Nat) (mehrleistungsanteil : Option Nat) : Option Nat :=
  mehrleistungsanteil.map (fun m => funktionsanteil + rundeKaufm (m * 83) 100)

example : verwendungszulageZ3Neu 10000 (some 20000) = some 26600 ∧ verwendungszulageZ3Neu 10000 none = none := by decide

/-- § 121 Abs 4b Satz 3: Ist der Mehrleistungsanteil einer zum 1. Jänner 1997 bestehenden Zulage nicht festgesetzt, ist die gesamte Zulage mit
    91,5 % festzusetzen.
    @key p121/abs4b/satz3 -/
def verwendungszulageOhneAnteil (gesamt : Nat) : Nat := rundeKaufm (gesamt * 915) 1000

example : verwendungszulageOhneAnteil 20000 = 18300 := by decide

/-- § 121 Abs 5 (und § 122 Abs 3): Durch die Zulage nach Z 3 sind alle Mehrleistungen abgegolten; sonst `offen`.
    @key p121/abs5 @key p122/abs3 -/
def mehrleistungenAbgegolten121 : Tatbestand → Wertung
  | .z3 => .ja
  | _ => .offen

example : mehrleistungenAbgegolten121 .z3 = .ja ∧ mehrleistungenAbgegolten121 .z1 = .offen ∧ mehrleistungenAbgegolten121 .z2 = .offen := by decide

/-- § 121 Abs 6: Neu zu bemessen bei Beförderung, Überstellung oder Versetzung auf einen anderen Arbeitsplatz.
    @key p121/abs6 -/
def neubemessung121 (befoerdert ueberstellt versetzt : Bool) : Bool := befoerdert || ueberstellt || versetzt

example : neubemessung121 true false false = true ∧ neubemessung121 false true false = true ∧ neubemessung121 false false true = true ∧
    neubemessung121 false false false = false := by decide

/-- § 121 Abs 7: Bleibt eine vor dem Ruhestand weggefallene Zulage nach Z 3 ruhegenussfähig? `rotationsdienst`: Dienstbereich nach § 41 BDG;
    `monate`: Anspruchsmonate in den letzten zwölf Jahren vor dem Ruhestand. Sonst `offen`.
    @key p121/abs7/satz1 @key p121/abs7/satz2 -/
def ruhegenussfaehigNachWegfall (rotationsdienst weggefallenVorRuhestand : Bool) (monate : Nat) : Wertung :=
  if rotationsdienst && weggefallenVorRuhestand && decide (96 ≤ monate) then .ja else .offen

example : ruhegenussfaehigNachWegfall true true 96 = .ja ∧ ruhegenussfaehigNachWegfall true true 95 = .offen ∧
    ruhegenussfaehigNachWegfall false true 96 = .offen ∧ ruhegenussfaehigNachWegfall true false 96 = .offen := by decide

/-! ## Verwendungsabgeltung (§ 122) -/

/-- § 122 Abs 1 und 2: Nicht ruhegenussfähige Verwendungsabgeltung in Cent bei nicht dauernder Leistung von mindestens 29 aufeinanderfolgenden
    Kalendertagen; `bemessung`: nach § 121 Abs 2 bis 4b (Abs 3; dort dauernd gerechnet). `some 0`: nicht 29 Tage oder dauernd (dann § 121).
    @key p122/abs1 @key p122/abs2 -/
def verwendungsabgeltung122 (dauernd : Bool) (von bis : Datum) (bemessung : Option Nat) : Option Nat :=
  if dauernd || !mindestdauer von bis then some 0 else bemessung

example : verwendungsabgeltung122 false ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ (verwendungszulage121 .z1 true 2 10000) = some 10000 ∧
    verwendungsabgeltung122 false ⟨2027, 1, 1⟩ ⟨2027, 1, 28⟩ (some 10000) = some 0 ∧
    verwendungsabgeltung122 true ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ (some 10000) = some 0 ∧
    verwendungsabgeltung122 false ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ none = none := by decide +kernel

/-- Befund: Bei dauernder Verwendung gibt es keine Verwendungsabgeltung, sondern die Zulage nach § 121. -/
theorem gehg_verwendungsabgeltung_dauernd_null (v b : Datum) (x : Option Nat) : verwendungsabgeltung122 true v b x = some 0 := by
  simp [verwendungsabgeltung122]

/-- § 122 Abs 4: Teil des Monats: je Kalendertag der verhältnismäßige Teil (Cent).
    @key p122/abs4 -/
def anteil122 (betrag tage tageDesMonats : Nat) : Nat := GehG.Abgeltungen.anteilFuerTage betrag tage tageDesMonats

example : anteil122 30000 10 30 = 10000 := by decide

/-! ## Exekutivdienstliche Tätigkeit (§ 129) -/

/-- § 129: § 40a ist auf diese Beamtinnen und Beamten anzuwenden: die Exekutivdienstzulage wie in `GehG.Abgeltungen.exekutivdienstzulage`.
    @key p129/t1 -/
def exekutivdienstzulage129 (k : Exekutivkreis) (verwendet wegenDienstunfallNichtEinsetzbar : Bool) : Nat :=
  GehG.Abgeltungen.exekutivdienstzulage k verwendet wegenDienstunfallNichtEinsetzbar

example : exekutivdienstzulage129 .rechtskundigBmi true false = 14910 ∧ exekutivdienstzulage129 .anderer true false = 0 := by decide

example : exekutivdienstzulage129 .rechtskundigBmi false true = 14910 ∧ exekutivdienstzulage129 .rechtskundigBmi false false = 0 := by decide

/-! ## Omnibuslenkerzulage (§ 130) -/

/-- § 130: Ruhegenussfähige Omnibuslenkerzulage von 111 € (Cent) für den Mittleren Post- und Fernmeldedienst bei ständiger Verwendung als
    Omnibuslenker oder nach einem Dienstunfall in diesem Dienst, der die Verwendung darin ausschließt.
    @key p130/t1/satz1 @key p130/z1 @key p130/z2 @key p130/s1 -/
def omnibuslenkerzulage (mittlererPostFernmeldedienst staendigAlsLenker dienstunfallNichtMehrVerwendbar : Bool) : Nat :=
  if mittlererPostFernmeldedienst && (staendigAlsLenker || dienstunfallNichtMehrVerwendbar) then 11100 else 0

example : omnibuslenkerzulage true true false = 11100 ∧ omnibuslenkerzulage true false true = 11100 ∧ omnibuslenkerzulage true false false = 0 ∧
    omnibuslenkerzulage false true true = 0 := by decide

end AustrianLawLean.GehG.DienstklassenZulagen
