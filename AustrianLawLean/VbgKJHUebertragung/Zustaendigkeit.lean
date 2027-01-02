import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg: Übertragung einzelner Zuständigkeiten in Angelegenheiten der Kinder- und Jugendhilfe auf die Bezirkshauptmannschaften

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, abgerufen am 2. Jänner 2027. Gesetzesnummer `20000421`. § 1 hat drei Fassungen: `LVB40005994` (1. 10. 2013
bis 22. 12. 2015), `LVB40011112` (LGBl. Nr. 130/2015, 23. 12. 2015 bis 31. 12. 2026) und `LVB40045990` (LGBl. Nr. 66/2026, seit
1. 1. 2027); § 2 `LVB40045991`. Ermächtigung: § 33 Abs 5 des Kinder- und Jugendhilfegesetzes, LGBl. Nr.
29/2013 (`20000417`).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 2 Abs 1: Inkrafttreten am 1. 10. 2013; § 2 Abs 2: Die Änderung LGBl. Nr. 66/2026 trat am 1. 1. 2027 in Kraft. Bis 31. 12. 2026
stand in der Liste auch § 30 (Tageseltern). Übergangsbestimmungen enthält der Text nicht; das Modell nimmt die Fassung des
Tages der Entscheidung (`stichtag`). Vor dem 1. 10. 2013 sagt es nichts (`vorVerordnung`).

Modelliert wird, für welche Paragraphen und Absätze des Kinder- und Jugendhilfegesetzes die Bezirkshauptmannschaft
zuständig ist.

## Lesarten

* **Absätze.** Die Liste nennt Paragraphen, bei drei davon mit Ausnahmen („mit Ausnahme des Abs. 2“). Ein Paragraph ohne
  Ausnahme wird mit allen seinen Absätzen übertragen. Ein ausgenommener Absatz bleibt bei der Landesregierung. Ob es den
  Absatz im Gesetz gibt, prüft das Modell nicht, außer bei § 29.
* **§ 29 Abs 7 ist weggefallen.** Die Verordnung überträgt § 29 „mit Ausnahme des Abs. 7“. Bis 4. 9. 2025 war § 29 Abs 7 des
  Gesetzes die Mitwirkung an grenzüberschreitenden Adoptionen. Seit dem 5. 9. 2025 (LGBl.
  Nr. 44/2025) steht diese Aufgabe in Abs 6, und einen Abs 7 gibt es nicht; die Verordnung wurde auch mit LGBl.
  Nr. 66/2026 nicht angepasst. Nach dem Wortlaut wäre Abs 6 übertragen, erkennbar gemeint war die Ausnahme. Für Abs 6 gibt das
  Modell seit dem 5. 9. 2025 `verweisOffen`.
* **Abschnitte 4 bis 6.** § 1 Abs 2 nennt noch die alte Zählung; seit dem 1. 1. 2027 (LGBl. Nr. 52/2026) sind es die Abschnitte 3 bis 5. Das
  Modell rechnet nicht nach Abschnitten.
* **§ 39 Abs 5 des Gesetzes** (Bescheid über eine Auskunft). § 1 Abs 2 lässt die Pflicht zur Erlassung solcher Bescheide mit der
  übertragenen Zuständigkeit übergehen (`folgtDerAngelegenheit`). In der Fassung bis 22. 12. 2015 fehlt dieser Zusatz
  (`nichtGeregelt`).

## Rechtsprechung

Abgefragt am 1. 1. 2027: Suche nach dem Titel der Verordnung in Vwgh, Lvwg und Vfgh, kein Rechtssatz. Keine Rechtsprechung im Modell.

## Befunde

* **Die Ausnahme des § 29 Abs 7 geht seit dem 5. 9. 2025 ins Leere** (`ueb_adoption_ausnahme`, siehe Lesarten).
* **Vom Pflegekindergeld bleibt nur die Verordnungsermächtigung bei der Landesregierung:** § 27 Abs 2 des Gesetzes ist der
  Absatz, nach dem die Höhe durch Verordnung festgelegt wird; Abs 1 und 3 gehen an die Bezirkshauptmannschaft
  (`ueb_pflegekindergeld_absatz2`).
* **§ 33 wird nur teilweise übertragen.** Abs 1 bis 3, 5 und 6 bleiben bei der Landesregierung, Abs 4 geht an die
  Bezirkshauptmannschaft (`ueb_traeger_absatz4`).
* **§ 30 (Tageseltern) steht seit 2027 nicht mehr in der Liste** (`ueb_tageseltern_bis_2026`).

## Nicht modelliert

* § 1 Abs 1 „örtlich zuständige Bezirkshauptmannschaft“: welche das ist, ist hier keine Eingabe.
* § 1 Abs 2 sonst: der Übergang der Rechte und Pflichten nach den Abschnitten 4 bis 6 ist keine eigene Funktion. Das Gesetz hat
  heute fünf Abschnitte; der Verweis ist nicht geprüft.
* Die Paragraphen des Gesetzes, die nicht in der Liste stehen (etwa § 25): Die Verordnung sagt dazu nichts (`nichtGeregelt`).
* Die Tageseltern nach dem 31. 12. 2026 (LGBl. Nr. 52/2026, Tageseltern-Sammelnovelle): nicht geprüft.

-/

-- Modultabelle: Zuständigkeiten der Kinder- und Jugendhilfe, die in Vorarlberg an die Bezirkshauptmannschaften gehen | `ueb_pflegekindergeld_absatz2`, `ueb_tageseltern_bis_2026`

namespace AustrianLawLean.VbgKJHUebertragung

open AustrianLawLean.Grundlagen

/-- Ergebnis für einen Paragraphen und Absatz des Kinder- und Jugendhilfegesetzes. -/
inductive Zustaendigkeit where
  /-- Die Bezirkshauptmannschaft ist nach § 1 Abs 1 zuständig (mit den Rechten und Pflichten nach § 1 Abs 2). -/
  | bezirkshauptmannschaft
  /-- Der Paragraph ist genannt, der Absatz ist von der Übertragung ausgenommen und bleibt bei der Landesregierung. -/
  | beiLandesregierung
  /-- Die Verordnung nennt den Paragraphen nicht: Sie sagt dazu nichts (kein „nein“). -/
  | nichtGeregelt
  /-- § 1 Abs 2: Die Pflicht zum Bescheid geht mit der jeweils übertragenen Zuständigkeit. -/
  | folgtDerAngelegenheit
  /-- § 29 Abs 6 seit dem 5. 9. 2025: Die Ausnahme nennt noch den weggefallenen Abs 7 (siehe Lesarten). -/
  | verweisOffen
  /-- Der Stichtag liegt vor dem 1. 10. 2013. -/
  | vorVerordnung
  deriving DecidableEq, Repr

/-- § 1 Abs 1 in der Fassung seit 1. 1. 2027: Paragraph und die davon ausgenommenen Absätze (leer: ohne Ausnahme). -/
def uebertragen : List (Nat × List Nat) :=
  [ (17, []), (18, []), (19, []), (20, []), (21, []), (22, []), (23, []), (24, []), (26, []),
    (27, [2]), (28, []), (29, [7]), (33, [1, 2, 3, 5, 6]) ]

/-- Die Liste am Stichtag: bis 31. 12. 2026 zusätzlich § 30 (Tageseltern). -/
def liste (stichtag : Datum) : List (Nat × List Nat) :=
  if Datum.toTag stichtag < Datum.toTag ⟨2027, 1, 1⟩ then (30, []) :: uebertragen else uebertragen

/-- Zuständigkeit für einen Paragraphen und Absatz des Kinder- und Jugendhilfegesetzes am `stichtag`. @key 20000421/p1@LVB40045990/abs1 @key 20000421/p1@LVB40045990/abs2 @key 20000421/p2@LVB40045991/abs1 @key 20000421/p2@LVB40045991/abs2 -/
def zustaendigkeit (stichtag : Datum) (paragraph absatz : Nat) : Zustaendigkeit :=
  if Datum.toTag stichtag < Datum.toTag ⟨2013, 10, 1⟩ then .vorVerordnung
  else if paragraph = 39 ∧ absatz = 5 then
    if Datum.toTag stichtag < Datum.toTag ⟨2015, 12, 23⟩ then .nichtGeregelt else .folgtDerAngelegenheit
  else if paragraph = 29 ∧ (absatz = 6 ∨ absatz = 7) ∧ Datum.toTag ⟨2025, 9, 5⟩ ≤ Datum.toTag stichtag then
    if absatz = 6 then .verweisOffen else .nichtGeregelt
  else match (liste stichtag).find? (fun e => e.1 == paragraph) with
    | none => .nichtGeregelt
    | some (_, ausnahmen) =>
        if ausnahmen.contains absatz then .beiLandesregierung else .bezirkshauptmannschaft

/-! ## Beispiele und Sätze -/

/-- Beispiel: § 27 Abs 1 (Pflegekindergeld) ist übertragen, Abs 2 nicht. -/
theorem ueb_pflegekindergeld_absatz2 :
    zustaendigkeit ⟨2027, 1, 1⟩ 27 1 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 27 2 = .beiLandesregierung := by decide

/-- Beispiel: § 33 Abs 4 geht an die Bezirkshauptmannschaft, Abs 5 bleibt bei der Landesregierung. -/
theorem ueb_traeger_absatz4 :
    zustaendigkeit ⟨2027, 1, 1⟩ 33 4 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 33 5 = .beiLandesregierung := by decide

/-- Beispiel: § 25 ist in der Liste nicht genannt: Die Verordnung sagt nichts, also `nichtGeregelt`, nicht „nein“. -/
theorem ueb_nicht_genannt : zustaendigkeit ⟨2027, 1, 1⟩ 25 1 = .nichtGeregelt := by decide

/-- Beispiel: § 30 (Tageseltern) bis 31. 12. 2026 bei der Bezirkshauptmannschaft, seit 1. 1. 2027 nicht mehr genannt. -/
theorem ueb_tageseltern_bis_2026 :
    zustaendigkeit ⟨2026, 12, 31⟩ 30 1 = .bezirkshauptmannschaft ∧ zustaendigkeit ⟨2027, 1, 1⟩ 30 1 = .nichtGeregelt ∧
      zustaendigkeit ⟨2026, 12, 31⟩ 17 1 = .bezirkshauptmannschaft := by decide

/-- Beispiel: Am 30. 9. 2013 gibt es die Verordnung noch nicht, am 1. 10. 2013 schon. -/
theorem ueb_beginn :
    zustaendigkeit ⟨2013, 9, 30⟩ 17 1 = .vorVerordnung ∧ zustaendigkeit ⟨2013, 10, 1⟩ 17 1 = .bezirkshauptmannschaft := by decide

/-- Beispiel: der Bescheid über eine Auskunft (§ 39 Abs 5) vor und nach dem 23. 12. 2015. -/
theorem ueb_auskunftsbescheid :
    zustaendigkeit ⟨2015, 12, 22⟩ 39 5 = .nichtGeregelt ∧ zustaendigkeit ⟨2015, 12, 23⟩ 39 5 = .folgtDerAngelegenheit := by decide

/-- Beispiel: Die grenzüberschreitende Adoption stand bis 4. 9. 2025 in § 29 Abs 7 und blieb bei der Landesregierung; seit
    dem 5. 9. 2025 steht sie in Abs 6, und die Zuständigkeit ist nach dem Verweis offen. Abs 1 ist übertragen. -/
theorem ueb_adoption_ausnahme :
    zustaendigkeit ⟨2025, 9, 4⟩ 29 7 = .beiLandesregierung ∧ zustaendigkeit ⟨2025, 9, 4⟩ 29 6 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2025, 9, 5⟩ 29 6 = .verweisOffen ∧ zustaendigkeit ⟨2025, 9, 5⟩ 29 7 = .nichtGeregelt ∧
      zustaendigkeit ⟨2027, 6, 1⟩ 29 1 = .bezirkshauptmannschaft := by decide

end AustrianLawLean.VbgKJHUebertragung
