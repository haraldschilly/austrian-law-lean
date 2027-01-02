import AustrianLawLean.SbgGVBG.Fahrtkosten

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Zulagen im Kinderdienst (§ 73)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
2. Jänner 2027, und die Verordnung ‚Erhöhung der Bezüge der Gemeindebediensteten mit Ausnahme jener der Stadt Salzburg – 2026‘
(Gesetzesnummer 20001604), erlassen auf Grund des § 78 Gem-VBG.

Fassung: § 73 (`LSB40031465`, seit 16. Juli 2026; davor `LSB40026953`, seit 1. Jänner 2023). § 1 Abs 6 der Verordnung
(`LSB40030664`) und § 2 (`LSB40030665`), beide seit 1. Juli 2026.

**§ 73 Abs 2.** „Den Leiterinnen oder Leitern gemäß Abs 1 und den gruppenführenden Pädagoginnen und Pädagogen in
Kinderbetreuungseinrichtungen gebührt eine monatliche Gruppenführungszulage in der Höhe von 7 % des Gehalts eines
Gemeindebeamten der Dienstklasse V, Gehaltsstufe 2.“
**Abs 2a.** „Die Zulagen gemäß Abs 1 oder Abs 2 gebühren auch Vertragsbediensteten, die Bezieherinnen oder Bezieher solcher
Zulagen durchgehend an mindestens 21 aufeinander folgenden Kalendertagen vertreten.“
**Abs 3.** Sonderpädagoginnen in heilpädagogischen Gruppen oder Integrationsgruppen erhalten „im Ausmaß dieser Verwendung eine
monatliche Sonderzulage“: 10 % (§ 28a Abs 1 bis 3 S.KBBG) oder 7 % (§ 28a Abs 4 S.KBBG, § 16c Abs 5 S.KBBVO) des Gehalts V/2.

**Leiterzulage (Abs 1).** Das Gesetz nennt 80 € (eine Gruppe) bis 350 € (ab zehn Gruppen). Seit dem 1. Juli 2026 beträgt sie
nach § 1 Abs 6 der Verordnung 115,70 € bis 505,90 €. Das Modell rechnet mit den Beträgen der Verordnung.

## Geltungsbeginn

Beträge nur für Tage vom 1. Juli 2026 bis 30. Juni 2027, sonst `none`: Frühere Verordnungen sind nicht gelesen, eine spätere
Erhöhung ist zu erwarten (Stand 2. Jänner 2027). In der Fassung vor dem 16. Juli 2026 nannte Abs 2 nur ‚Pädagoginnen‘, und
Abs 3 verwies auf die Tagesbetreuungs-Verordnung; die Sätze (10 % und 7 %) waren gleich.

## Lesarten

* **„Gruppen“ in Abs 1:** die Zahl der Kindergruppen der Einrichtung; bei null Gruppen gibt es keine Tabelle (`none`).
* **Vertretung:** Zulagen für die Dauer der Vertretung ab 21 aufeinander folgenden Tagen; ob rückwirkend für die ersten Tage,
  sagt das Gesetz nicht und rechnet das Modell nicht.

## Rechtsprechung

Suche am 2. Jänner 2027: ‚Gem-VBG‘ ergibt bei den Rechtssätzen der ordentlichen Gerichte neun Treffer, bei VwGH, LVwG und
VfGH keinen; ‚Gemeinde-Vertragsbedienstetengesetz Salzburg‘ ergibt nirgends einen. Soweit die neun eine Bestimmung des
Gesetzes nennen, ist es § 120 Abs 9; zu § 73 ist keine Entscheidung gefunden.

## Befunde

* Die im Gesetzestext stehende Leiterzulage (80 € bis 350 €) ist überholt; gezahlt wird nach der Verordnung um
  mindestens 35,70 € mehr (`verordnung_ueber_gesetz`).

## Nicht modelliert

* Wer Pädagogin, Leiterin oder gruppenführend ist (S.KBBG, S.KBBVO), Teilzeit und Aliquotierung, § 73 Abs 1 und 2 in früheren
  Beträgen.
-/

-- Modultabelle: § 73 Gem-VBG (Salzburg): Leiterzulage nach der Verordnung, Gruppenführungs- und Sonderzulage | `verordnung_ueber_gesetz`, `sonderzulage_bei_voller_verwendung`

namespace AustrianLawLean.SbgGVBG.Kinderdienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgGVBG.Fahrtkosten

/-- § 73 Abs 1: Betrag der Tabelle des Gesetzestexts in Cent. `none` bei null Gruppen. -/
def leiterzulageGesetzCent : Nat → Option Nat
  | 0 => none
  | 1 => some 8000
  | 2 => some 11000
  | 3 => some 14000
  | 4 => some 18000
  | 5 => some 20000
  | 6 => some 23000
  | 7 => some 26000
  | 8 => some 29000
  | 9 => some 32000
  | _ => some 35000

/-- § 1 Abs 6 der Verordnung: Betrag ab 1. Juli 2026 in Cent. -/
def leiterzulageVerordnungCent : Nat → Option Nat
  | 0 => none
  | 1 => some 11570
  | 2 => some 15890
  | 3 => some 20210
  | 4 => some 26000
  | 5 => some 28900
  | 6 => some 33230
  | 7 => some 37570
  | 8 => some 41880
  | 9 => some 46240
  | _ => some 50590

/-- § 73 Abs 1 mit § 78 und der Verordnung: monatliche Leiterzulage am Tag `stichtag` in Cent.
@key 20000153/p73/abs1 -/
def leiterzulageCent (stichtag : Datum) (gruppen : Nat) : Option Nat :=
  match gehaltV2Cent stichtag with
  | none => none
  | some _ => leiterzulageVerordnungCent gruppen

example : leiterzulageCent ⟨2027, 1, 2⟩ 1 = some 11570 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 2 = some 15890 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 3 = some 20210 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 4 = some 26000 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 5 = some 28900 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 6 = some 33230 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 7 = some 37570 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 8 = some 41880 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 9 = some 46240 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 10 = some 50590 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 14 = some 50590 := by decide +kernel
example : leiterzulageCent ⟨2027, 1, 2⟩ 0 = none := by decide +kernel
example : leiterzulageCent ⟨2026, 6, 30⟩ 3 = none := by decide +kernel

/-- Für jede Gruppenzahl ab eins liegt der Betrag der Verordnung um mindestens 35,70 € über dem des Gesetzestexts. -/
theorem verordnung_ueber_gesetz (n g v : Nat) (hg : leiterzulageGesetzCent n = some g)
    (hv : leiterzulageVerordnungCent n = some v) : g + 3570 ≤ v := by
  match n with
  | 0 => simp [leiterzulageGesetzCent] at hg
  | 1 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 2 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 3 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 4 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 5 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 6 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 7 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 8 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | 9 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega
  | k + 10 => simp [leiterzulageGesetzCent] at hg; simp [leiterzulageVerordnungCent] at hv; omega

example : 8000 + 3570 ≤ 11570 := verordnung_ueber_gesetz 1 8000 11570 rfl rfl

/-- Wer im Kinderdienst eine Zulage beziehen kann. -/
structure Funktion where
  /-- Leiterin oder Leiter der Einrichtung. -/
  leitet : Bool
  /-- Gruppenführende Pädagogin oder gruppenführender Pädagoge. -/
  fuehrtGruppe : Bool
  deriving DecidableEq, Repr

/-- § 73 Abs 2: Gruppenführungszulage je Monat in Cent, 7 % des Gehalts V/2; `0`: keine. `none` ohne gelesenes Gehalt.
@key 20000153/p73/abs2 -/
def gruppenzulageCent (stichtag : Datum) (f : Funktion) : Option Rat :=
  (gehaltV2Cent stichtag).map fun g => if f.leitet || f.fuehrtGruppe then (7 * g : Rat) / 100 else 0

example : gruppenzulageCent ⟨2027, 1, 2⟩ ⟨true, false⟩ = some (2506840 / 100) := by decide +kernel
example : gruppenzulageCent ⟨2027, 1, 2⟩ ⟨false, true⟩ = some (2506840 / 100) := by decide +kernel
example : gruppenzulageCent ⟨2027, 1, 2⟩ ⟨false, false⟩ = some 0 := by decide +kernel
example : gruppenzulageCent ⟨2026, 6, 30⟩ ⟨true, true⟩ = none := by decide +kernel

/-- § 73 Abs 2a: Gebühren die Zulagen der vertretenen Person auch der Vertretung? `tage`: durchgehend aufeinander folgende
Kalendertage der Vertretung.
@key 20000153/p73/abs2a -/
def vertretungGebuehrt (tage : Nat) : Bool := decide (21 ≤ tage)

example : vertretungGebuehrt 20 = false := by decide
example : vertretungGebuehrt 21 = true := by decide

/-- Verwendung als Sonderpädagogin oder Sonderpädagoge. -/
inductive Sonderpaedagogik where
  /-- § 28a Abs 1 bis 3 S.KBBG. -/
  | abs1bis3
  /-- § 28a Abs 4 S.KBBG oder § 16c Abs 5 S.KBBVO. -/
  | abs4
  deriving DecidableEq, Repr

/-- § 73 Abs 3: Sonderzulage je Monat in Cent; `anteil`: Ausmaß der Verwendung in Tausendsteln (höchstens 1000, sonst `none`).
@key 20000153/p73/abs3 -/
def sonderzulageCent (stichtag : Datum) (s : Sonderpaedagogik) (anteil : Nat) : Option Rat :=
  if 1000 < anteil then none
  else (gehaltV2Cent stichtag).map fun g =>
    let p := match s with | .abs1bis3 => 10 | .abs4 => 7
    ((p * g * anteil : Nat) : Rat) / 100000

example : sonderzulageCent ⟨2027, 1, 2⟩ .abs1bis3 1000 = some 35812 := by decide +kernel
example : sonderzulageCent ⟨2027, 1, 2⟩ .abs4 1000 = some (2506840 / 100) := by decide +kernel
example : sonderzulageCent ⟨2027, 1, 2⟩ .abs1bis3 500 = some 17906 := by decide +kernel
example : sonderzulageCent ⟨2027, 1, 2⟩ .abs1bis3 1001 = none := by decide +kernel

/-- Bei voller Verwendung beträgt die Sonderzulage der ersten Gruppe genau ein Zehntel, die der zweiten weniger. -/
theorem sonderzulage_bei_voller_verwendung :
    sonderzulageCent ⟨2027, 1, 2⟩ .abs1bis3 1000 = some (358120 / 10) ∧
      sonderzulageCent ⟨2027, 1, 2⟩ .abs4 1000 = some (358120 * 7 / 100) := by decide +kernel

end AustrianLawLean.SbgGVBG.Kinderdienst
