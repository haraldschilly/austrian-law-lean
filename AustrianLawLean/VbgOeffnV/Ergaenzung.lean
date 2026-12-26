import AustrianLawLean.VbgOeffnV.Offenhaltezeiten
import AustrianLawLean.OeZG.Wochengrenze

/-!
# Vorarlberg: Wochengrenze und Strafe (§ 4 Abs 3, § 6 Werktag-Öffnungszeitenverordnung)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Vorarlberger Landesrecht, Werktag-Öffnungszeitenverordnung (Gesetzesnummer 20000647): § 3 (`LVB40008988`),
§ 4 (`LVB40008989`), § 6 (`LVB40008990`), alle ab 2. August 2003; CC BY 4.0, abgerufen am 26. Dezember 2026.
Öffnungszeitengesetz 2003 § 4 (`NOR40090392`).

## Geltungsbeginn

Die Wochengrenze wird erst ab dem 1. Jänner 2008 gerechnet: Seit diesem Tag gilt § 4 ÖZG in der gelesenen Fassung; für
frühere Tage gibt das Modell `offen`.

## Zitate

* **§ 3 Abs 3 Vbg:** „Die Bestimmungen des Abs. 1 gelten nicht für die Verkaufsstellen für Naturblumen und für Süßwaren,
  ferner nicht für Verkaufsstellen für Obst, die im Gelände oder beim Eingang von Krankenanstalten gelegen sind.“
* **§ 4 Abs 3 Vbg:** „Die wöchentliche Gesamtoffenhaltezeit für Verkaufsstellen in den in einem Flächenwidmungsplan als
  Kerngebiet (§ 14 Abs. 2 Raumplanungsgesetz) gewidmeten Gebieten sowie für die im § 3 Abs. 3 genannten Verkaufsstellen
  wird mit höchstens 72 Stunden festgesetzt.“
* **§ 6 Vbg:** „Übertretungen dieser Verordnung werden aufgrund der Bestimmungen des Öffnungszeitengesetzes 2003
  bestraft.“
* **§ 4 Abs 3 ÖZG:** „Die Gesamtoffenhaltezeit gemäß Abs. 1 und 2 darf innerhalb einer Kalenderwoche 72 Stunden nicht
  überschreiten.“

## Lesarten

1. **Außerhalb des Kerngebiets** nennt § 4 Abs 3 der Verordnung keine Zahl; dort gilt die Grenze des § 4 Abs 3 ÖZG mit
   derselben Zahl. Die Verordnung hebt die Bundesgrenze also nirgends auf.
2. **Was sicher zählt:** die Zeiten „gemäß Abs. 1 und 2“ des ÖZG (`OeZG.Wochengrenze`), auch die weiter reichenden
   Werktagsstunden des ÖZG, die die Verordnung enger zieht (Lesart wie in `VbgOeffnV.Offenhaltezeiten`).

## Rechtsprechung

Abfrage im RIS (Vwgh und Justiz, Rechtssätze) zu ‚Gesamtoffenhaltezeit‘ am 26. Dezember 2026: 0 Treffer.
Abfragen nach der Norm (ÖffnungszeitenG 2003; VwGH, VfGH, Justiz) finden Entscheidungen zu §§ 1 bis 5 (etwa VfGH G66/11 und
G107/2013, VwGH 2006/11/0153 und Ra 2024/11/0033); in den gesichteten Treffern steht nichts zur Wochengrenze.

## Befunde

* Kerngebiet oder nicht, Süßwaren oder Mode: die Zahl ist überall 72 Stunden; verschieden ist nur die Grundlage
  (`grundlage`).

## Nicht modelliert

* Die Widmung als Kerngebiet ist eine Eingabe.
* Die Strafhöhe: siehe `OeZG.Offenhaltezeiten.strafrahmen`.
-/

-- Modultabelle: § 4 Abs 3 und § 6 Vorarlberger Werktag-Öffnungszeitenverordnung | `vbg_zweiundsiebzig_stunden`

namespace AustrianLawLean.VbgOeffnV.Ergaenzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Wochengrenze

/-- Die ÖZG-Fassung des § 4 gilt seit 2008. -/
def giltAb (stichtag : Datum) : Bool := Datum.le ⟨2008, 1, 1⟩ stichtag

/-- Woher die 72 Stunden kommen. -/
inductive Grundlage where
  /-- § 4 Abs 3 der Verordnung und § 4 Abs 3 ÖZG. -/
  | verordnungUndGesetz
  /-- Nur § 4 Abs 3 ÖZG. -/
  | nurGesetz
  deriving DecidableEq, Repr

/-- § 4 Abs 3 der Verordnung: Kerngebiet oder eine Verkaufsstelle des § 3 Abs 3. -/
def grundlage (kerngebiet : Bool) (art : VbgOeffnV.Art) : Grundlage :=
  if kerngebiet || art = .suesswaren || art = .naturblumenObst then .verordnungUndGesetz else .nurGesetz

/-- Die Ware im Sinn des ÖZG. -/
def ware : VbgOeffnV.Art → OeZG.Offenhaltezeiten.Ware
  | .baeckerei => .baeckerei
  | .suesswaren => .suesswaren
  | .naturblumenObst => .naturblumen
  | .allgemein | .campingBadeplatz => .allgemein

/-- § 4 Abs 3 der Verordnung und § 4 Abs 3 ÖZG: Hält die Woche die 72 Stunden ein? Die Zahl ist für beide Grundlagen
    dieselbe, deshalb ist das Kerngebiet hier keine Eingabe. -/
def wochengrenze (art : VbgOeffnV.Art) (woche : List Oeffnung) : Wertung :=
  wochenUrteil giltAb (gesetzlich (ware art)) (72 * 60) woche

/-- § 6: Übertretungen werden nach dem ÖZG bestraft; dessen § 11 Satz 1 verweist auf die Gewerbeordnung (`none` vor
    2008). -/
def strafnorm (d : Datum) : Option OeZG.Offenhaltezeiten.Strafnorm :=
  if !(giltAb d) then none else some (OeZG.Offenhaltezeiten.strafnorm false)

/-! ## Beispiele und Sätze -/

/-- Die Grundlage hängt am Kerngebiet und an der Art, die Zahl nicht. -/
example : grundlage true .allgemein = .verordnungUndGesetz ∧ grundlage false .allgemein = .nurGesetz
    ∧ grundlage false .suesswaren = .verordnungUndGesetz ∧ grundlage false .naturblumenObst = .verordnungUndGesetz
    := by decide

/-- **72 Stunden:** 6 bis 18 Uhr an sechs Tagen sind 72 Stunden (`ja`); eine Minute mehr am Abend ist `nein`, auch für
    Süßwaren; 2007 ist offen. -/
theorem vbg_zweiundsiebzig_stunden :
    wochengrenze .allgemein (musterwoche (6 * 60) (18 * 60) (6 * 60) (18 * 60)) = .ja
      ∧ wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60 + 1) (6 * 60) (18 * 60)) = .nein
      ∧ wochengrenze .allgemein [⟨⟨2007, 12, 3⟩, 360, 720⟩] = .offen := by decide +kernel

/-- Beispiel zu § 6. -/
example : strafnorm ⟨2026, 12, 21⟩ = some .gewO ∧ strafnorm ⟨2007, 12, 3⟩ = none := by decide +kernel

end AustrianLawLean.VbgOeffnV.Ergaenzung
