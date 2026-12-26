import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Niederösterreich: regelmäßige Überprüfung (§ 7 NÖ Aufzugsordnung 2016, § 12 NÖ Aufzugstechnikverordnung 2017)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, Fassung vom 23. Dezember 2026, CC BY 4.0. „NÖ Aufzugsordnung 2016“
(Gesetzesnummer 20001147, StF LGBl. Nr. 9/2017), § 7 (`LNO40022146`, ab 1. März 2017). „NÖ Aufzugstechnikverordnung 2017“
(Gesetzesnummer 20001156), § 12 (`LNO40023220`) und § 22 (`LNO40023230`).

Zitate (wörtlich):
* **§ 7 Abs 1** (Gesetz, Satz 2): „Die Landesregierung hat durch Verordnung die Zeitabstände zwischen den einzelnen Überprüfungen
  und deren Inhalt festzulegen.“
* **§ 12 Abs 2 bis 5** (Verordnung): „Aufzüge, ausgenommen jene nach Abs. 3 und 4, Fahrtreppen und Fahrsteige sind in einem Abstand
  von 12 Monaten zu überprüfen.“ (Abs 2) „Aufzüge in Wohngebäuden mit nicht mehr als zwei Wohnungen sind in einem Abstand von 24
  Monaten zu überprüfen.“ (Abs 3) „Kleingüteraufzüge sind in einem Abstand von 36 Monaten zu überprüfen.“ (Abs 4) „Die Fristen
  nach Abs. 2 bis 4 dürfen höchstens um drei Monate überschritten werden, wobei jedoch der Stichtag für die regelmäßige
  Überprüfung, der sich nach der Abnahmeprüfung richtet, unberührt bleibt.“ (Abs 5)

## Annahmen und Lesarten

1. **Stichtag als Eingabe.** Er richtet sich nach der Abnahmeprüfung. Folgestichtage werden vom ersten aus gerechnet
   (`Grundlagen.Pruefabstand.naechsterStichtag`, Lesart).
2. **Kleingüteraufzug im kleinen Wohnhaus.** Ein Kleingüteraufzug in einem Wohngebäude mit höchstens zwei Wohnungen fällt unter
   Abs 3 (24 Monate) und Abs 4 (36 Monate). Der Text ordnet keinen Vorrang an: der Abstand bleibt offen (`none`). Die
   Rechtzeitigkeit zum Stichtag hängt davon nicht ab.
3. **Ende an einem freien Tag.** Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an: offen. Art 5 EuFrÜb und
   VwGH 96/08/0261, 95/18/0786 legen eine Verlängerung nahe, betreffen aber andere Fristen (**Analogie**, siehe
   `Grundlagen/Pruefabstand`); darauf stützt das Modell keine Antwort.
4. **Anwendungsbereich.** Die Anlage ist eine überwachungsbedürftige Hebeanlage (§ 2 Abs 1: Aufzüge, Fahrtreppen, Fahrsteige) in
   baulicher Verbindung mit einem Bauwerk; für Treppenschrägaufzüge innerhalb von Wohnungen gilt nur § 3 (§ 1). Das ist
   vorausgesetzt. Welche Gruppe zutrifft, ist Tatfrage und Eingabe.
   § 15 schloss bis 31. Dezember 2025 die §§ 7 bis 11 für Hebeanlagen in gewerblichen Betriebsanlagen aus; Stichtage vor 2026
   setzen voraus, dass die Anlage nicht dazu gehört (`NOeAufzO.Verfahren.betriebsregelnGelten`).

## Geltungsbeginn

Gesetz und Verordnung gelten seit dem 1. März 2017 (§ 21 Abs 1 des Gesetzes, § 22 Abs 1 der Verordnung); davor ist das Ergebnis
„offen“. Die NÖ Aufzugs-Durchführungsverordnung 1995, die mit diesem Tag außer Kraft trat, ist nicht modelliert.

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen
gelesen. Ob es eine gibt, ist damit nicht gesagt.

## Befunde

Die Aufzugsordnung nennt selbst keinen Abstand; die Verordnung nennt 12, 24 und 36 Monate, mit höchstens drei Monaten
Überschreitung.

## Nicht modelliert

* Eine Fristenhemmung oder Fristverlängerung im Frühjahr 2020 (COVID-19): nicht geprüft; für Fristen in dieser Zeit ist „nein“ nur
  ohne sie gemeint.
* Die sicherheitstechnische Prüfung nach Baujahr steht in `NOeAufzO/Sicherheitspruefung.lean`; die Prüfbereiche nicht.
* §§ 7 Abs 5, 8, 11 und 16 (Gebrechen, außerordentliche Überprüfung, Sperre, Strafen) stehen in `NOeAufzO/Betrieb.lean`;
  Inspektionsstellen (Verzeichnis, Akkreditierung) und Übergang (§ 20 des Gesetzes) nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 12 NÖ Aufzugstechnikverordnung 2017, § 7 NÖ Aufzugsordnung 2016 (Abstände, Toleranz) | `intervall`, `rechtzeitig`

namespace AustrianLawLean.NOeAufzO.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand

/-- Inkrafttreten von Gesetz und Verordnung. -/
def fassungAb : Datum := ⟨2017, 3, 1⟩

/-- Anlagengruppen des § 12 Abs 2 bis 4 der Verordnung. -/
inductive Anlage where
  /-- Aufzug, der kein Kleingüteraufzug ist. -/
  | aufzug
  | fahrtreppeOderFahrsteig
  | kleinGueter
  deriving DecidableEq, Repr

/-- Abstand in Monaten bei einem Stichtag ab `fassungAb`. `kleinesWohnhaus`: Wohngebäude mit nicht mehr als zwei Wohnungen.
    `none` davor und für den Kleingüteraufzug im kleinen Wohnhaus (Lesart 2). -/
def intervall (stichtag : Datum) (anlage : Anlage) (kleinesWohnhaus : Bool) : Option Nat :=
  if stichtag.lt fassungAb then none
  else match anlage, kleinesWohnhaus with
    | .aufzug, false => some 12
    | .aufzug, true => some 24
    | .fahrtreppeOderFahrsteig, _ => some 12
    | .kleinGueter, false => some 36
    | .kleinGueter, true => none

/-- Ist eine Überprüfung am Tag `tag` zum fälligen Stichtag rechtzeitig? Die drei Monate gelten für alle Gruppen (§ 12 Abs 5). -/
def rechtzeitig (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else rechtzeitigZumStichtag stichtag tag

/-! ## Beispiele -/

example : intervall ⟨2026, 1, 15⟩ .aufzug false = some 12 := by decide
example : intervall ⟨2026, 1, 15⟩ .aufzug true = some 24 := by decide
example : intervall ⟨2026, 1, 15⟩ .fahrtreppeOderFahrsteig true = some 12 := by decide
example : intervall ⟨2026, 1, 15⟩ .kleinGueter false = some 36 := by decide
example : intervall ⟨2026, 1, 15⟩ .kleinGueter true = none := by decide

/-- Beginn: am 28. Februar 2017 noch nichts, am 1. März 2017 schon. -/
example : intervall ⟨2017, 2, 28⟩ .aufzug false = none := by decide
example : intervall fassungAb .aufzug false = some 12 := by decide
example : rechtzeitig ⟨2017, 2, 28⟩ ⟨2017, 2, 28⟩ = .offen := by decide +kernel
example : rechtzeitig fassungAb fassungAb = .ja := by decide +kernel

/-- Bis drei Monate nach dem Stichtag (15. April 2027, Donnerstag) rechtzeitig, dann nicht. -/
example : rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .ja := by decide +kernel
example : rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .nein := by decide +kernel

/-! ### Grenztage: Monatsende, 29. Februar, 24. Dezember -/

/-- Stichtag 31. August 2026: Ende 30. November 2026 (Montag). -/
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = .ja := by decide +kernel
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = .nein := by decide +kernel

/-- Vom 29. Februar 2028: nach einem Jahr der 28. Februar 2029, nach vier Jahren wieder ein 29. Februar. -/
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 1 = ⟨2029, 2, 28⟩ := by decide
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 4 = ⟨2032, 2, 29⟩ := by decide

/-- Ende am 24. Dezember 2026 (Donnerstag): an dem Tag rechtzeitig; bis zum Montag, 28. Dezember, offen; danach zu spät. -/
example : rechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
example : rechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = .offen := by decide +kernel
example : rechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Erster Tag, als festes Datum: 1. März 2017. -/
example : intervall ⟨2017, 3, 1⟩ .aufzug false = some 12 := by decide

end AustrianLawLean.NOeAufzO.Pruefung
