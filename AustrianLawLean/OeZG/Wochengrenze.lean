import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.OeZG.Offenhaltezeiten

/-!
# Öffnungszeiten: die Grenze der Gesamtoffenhaltezeit einer Kalenderwoche

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Öffnungszeitengesetz 2003 (Gesetzesnummer 20002816), § 4 (`NOR40090392`), geltende Fassung am 26. Dezember 2026.

## Geltungsbeginn

§ 4 gilt in dieser Fassung seit dem 1. Jänner 2008; bis 31. Dezember 2007 (`NOR40042361`) war er anders gefasst
(„von Montag 5 Uhr bis Samstag 18 Uhr“) und wird hier nicht gerechnet. Die Landesmodule geben für frühere Tage `offen`.

## Zitate

* **§ 4 Abs 3 ÖZG:** „Die Gesamtoffenhaltezeit gemäß Abs. 1 und 2 darf innerhalb einer Kalenderwoche 72 Stunden nicht
  überschreiten.“

Gemeinsames Gerüst für die Wochengrenze nach den Landesverordnungen (`NOeOeffnV`, `SbgOeffnV`, `StmkOeffnV`,
`VbgOeffnV`, jeweils `Ergaenzung`). Welche geöffneten Minuten auf die Grenze anzurechnen sind, steht nicht überall fest:
Sicher sind die Zeiten „gemäß Abs. 1 und 2“, ob auch die Zeiten zählen, die erst eine Verordnung eröffnet, lassen die
meisten Texte offen (die Materialien zum ÖZG sagen dazu: sie mindern den Rahmen nicht, siehe
`OeZG.Offenhaltezeiten`, Annahme 5). Deshalb rechnet das Gerüst mit zwei Summen:

* **sicher:** nur die Minuten, die jedenfalls anzurechnen sind;
* **höchstens:** jede geöffnete Minute.

`ja` heißt: Selbst wenn jede Minute zählt, ist die Grenze eingehalten. `nein` heißt: Schon die sicher anzurechnenden
Minuten überschreiten sie. Sonst `offen`.

`ja` sagt nichts darüber, ob jede einzelne Öffnungszeit erlaubt ist. Das prüfen die Module `Offenhaltezeiten`.

## Lesarten

1. **Kalenderwoche:** Montag bis Sonntag.
2. **Eingabe:** je Öffnung Datum, Beginn und Ende in Minuten ab 0 Uhr. Mehrere Öffnungen am selben Tag (Mittagspause)
   sind zulässig, sie dürfen sich aber nicht überschneiden. Eine Eingabe aus verschiedenen Wochen, mit Ende vor Beginn,
   Ende nach 24 Uhr oder Überschneidung gibt `offen`.
3. **Untere Summe:** Die Zeiten „gemäß Abs. 1 und 2“ werden wie in `OeZG.Offenhaltezeiten.anrechenbar` gerechnet (Montag bis
   Freitag 6 bis 21 Uhr, Samstag 6 bis 18 Uhr, Bäckereien ab 5.30 Uhr). Am 24. und 31. Dezember zählt die untere Summe
   nur die Zeit von 6 bis 14 Uhr und 6 bis 17 Uhr, die nach § 6 ÖZG jedes Geschäft offen haben darf.
   Dass sie jedenfalls zählen, ist eine Lesart (§ 6 ist nicht „Abs. 1 und 2“); Gegenlesart: Diese Tage zählen nur
   in die obere Summe.
4. **Gewöhnliche Verkaufsstelle:** Die Grenze wird nur für Verkaufsstellen gerechnet, die den allgemeinen Zeiten
   unterliegen. Für Verkaufsstellen nach § 7 ÖZG (Bahnhöfe, Flughäfen, Theater, Messen und dergleichen) und nach
   Landesregeln mit eigenen Zeiten (etwa § 4 der Salzburger Verordnung) ist ein `nein` nicht gemeint.

## Rechtsprechung

Abfrage im RIS (Vwgh und Justiz, Rechtssätze) zu ‚Gesamtoffenhaltezeit‘ am 26. Dezember 2026: 0 Treffer.
Abfragen nach der Norm (ÖffnungszeitenG 2003; VwGH, VfGH, Justiz) finden Entscheidungen zu §§ 1 bis 5 (etwa VfGH G66/11 und
G107/2013, VwGH 2006/11/0153 und Ra 2024/11/0033); in den gesichteten Treffern steht nichts zur Wochengrenze.

## Nicht modelliert

* Die Kundmachung der Öffnungszeiten (§ 8 ÖZG) und die Kundenbedienung nach Ladenschluss (§ 10 ÖZG), die nicht zur
  Offenhaltezeit zählt.
-/

-- Modultabelle: § 4 Abs 3 ÖZG (Gerüst für die Wochengrenze der Landesverordnungen) | `urteil_nein_iff`, `wochenUrteil_cons_nie_ja`, `heiligabend_lesarten_verschieden`

namespace AustrianLawLean.OeZG.Wochengrenze

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Offenhaltezeiten (Ware Tagesart)

/-- Eine Öffnung an einem Tag: Beginn und Ende in Minuten ab 0 Uhr. -/
structure Oeffnung where
  /-- Der Kalendertag. -/
  tag : Datum
  /-- Beginn (Minuten ab 0 Uhr). -/
  von : Nat
  /-- Ende (Minuten ab 0 Uhr). -/
  bis : Nat
  deriving DecidableEq, Repr

/-- Dauer einer Öffnung in Minuten. -/
def dauer (o : Oeffnung) : Nat := o.bis - o.von

/-- Der Montag der Kalenderwoche eines Datums, als Tageszahl; `none` vor dem Jahr 2000, für das die Tageszählung nicht
    gilt. -/
def wochenbeginn (d : Datum) : Option Nat := if d.jahr < 2000 then none else some (d.toTag - d.wochentag)

/-- Überschneiden sich zwei Öffnungen am selben Tag? -/
def ueberschneiden (a b : Oeffnung) : Bool :=
  decide (a.tag = b.tag ∧ a.von < b.bis ∧ b.von < a.bis)

/-- Die Eingabe ist eine mögliche Woche (Lesart 2). -/
def gueltig : List Oeffnung → Bool
  | [] => true
  | o :: os =>
      decide (o.von ≤ o.bis ∧ o.bis ≤ 24 * 60)
        && os.all (fun p => decide (wochenbeginn p.tag = wochenbeginn o.tag) && !(ueberschneiden o p))
        && gueltig os

/-- Summe eines Maßes über alle Öffnungen. -/
def summe (f : Oeffnung → Nat) : List Oeffnung → Nat
  | [] => 0
  | o :: os => f o + summe f os

/-- Die Minuten, die nach § 4 Abs 1 und 2 ÖZG jedenfalls zur Gesamtoffenhaltezeit zählen (Lesart 3). -/
def gesetzlich (ware : Ware) (o : Oeffnung) : Nat :=
  match OeZG.Offenhaltezeiten.tagesart o.tag with
  | .heiligabend => OeZG.Offenhaltezeiten.ueberschneidung (6 * 60) (14 * 60) o.von o.bis
  | .silvester => OeZG.Offenhaltezeiten.ueberschneidung (6 * 60) (17 * 60) o.von o.bis
  | art =>
      OeZG.Offenhaltezeiten.anrechenbar OeZG.Offenhaltezeiten.keine
        { betrieb := OeZG.Geltung.blumenladen, ware := ware } art o.von o.bis

/-- Die Gegenlesart zu Lesart 3: Am 24. und 31. Dezember zählt nichts jedenfalls. -/
def gesetzlichGegenlesart (ware : Ware) (o : Oeffnung) : Nat :=
  match OeZG.Offenhaltezeiten.tagesart o.tag with
  | .heiligabend | .silvester => 0
  | _ => gesetzlich ware o

/-- Die drei Ausgänge aus der unteren Summe, der oberen Summe und der Grenze (alle in Minuten). -/
def urteil (sicher hoechstens grenze : Nat) : Wertung :=
  if hoechstens ≤ grenze then .ja else if grenze < sicher then .nein else .offen

/-- Das Urteil für eine Woche. `giltAb` sagt, ob der Stichtag (der Tag der Öffnung) in die gelesene Fassung fällt, `sicher`, welche Minuten
    jedenfalls zählen, `grenze` die Höchstzahl in Minuten. -/
def wochenUrteil (giltAb : Datum → Bool) (sicher : Oeffnung → Nat) (grenze : Nat) (l : List Oeffnung) : Wertung :=
  if gueltig l && l.all (fun o => giltAb o.tag) then urteil (summe sicher l) (summe dauer l) grenze else .offen

/-! ## Sätze -/

/-- Verlässlich `ja`: genau dann, wenn auch die obere Summe die Grenze einhält. -/
theorem urteil_ja_iff (s h g : Nat) : urteil s h g = .ja ↔ h ≤ g := by
  unfold urteil
  by_cases h1 : h ≤ g
  · simp [h1]
  · by_cases h2 : g < s <;> simp [h1, h2]

/-- `nein` genau dann, wenn schon die untere Summe die Grenze überschreitet, sofern sie nicht größer ist als die
    obere. -/
theorem urteil_nein_iff (s h g : Nat) (hsh : s ≤ h) : urteil s h g = .nein ↔ g < s := by
  unfold urteil
  by_cases h1 : h ≤ g
  · have h2 : ¬ g < s := by omega
    simp [h1, h2]
  · by_cases h2 : g < s <;> simp [h1, h2]

/-- Beispiel: 72 Stunden sind eingehalten, eine Minute mehr sicher angerechneter Zeit nicht. -/
example : urteil 4320 4320 4320 = .ja ∧ urteil 4321 4321 4320 = .nein ∧ urteil 4320 4321 4320 = .offen := by decide

/-- Die untere Summe ist nie größer als die obere, wenn jede Öffnung einzeln so liegt. -/
theorem summe_le (f g : Oeffnung → Nat) (h : ∀ o, f o ≤ g o) (l : List Oeffnung) : summe f l ≤ summe g l := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons o os ih => exact Nat.add_le_add (h o) ih

/-- Die nach dem Gesetz jedenfalls zählenden Minuten sind nie mehr als die geöffneten. -/
theorem gesetzlich_le (ware : Ware) (o : Oeffnung) : gesetzlich ware o ≤ dauer o := by
  unfold gesetzlich dauer
  split
  · unfold OeZG.Offenhaltezeiten.ueberschneidung; omega
  · unfold OeZG.Offenhaltezeiten.ueberschneidung; omega
  · exact OeZG.Offenhaltezeiten.anrechenbar_le _ _ _ _ _

/-- Wer einer Woche, die schon `nein` ergibt, eine weitere Öffnung hinzufügt, bekommt nie `ja`. -/
theorem wochenUrteil_cons_nie_ja (giltAb : Datum → Bool) (sicher : Oeffnung → Nat) (grenze : Nat)
    (hs : ∀ o, sicher o ≤ dauer o) (o : Oeffnung) (l : List Oeffnung)
    (h : wochenUrteil giltAb sicher grenze l = .nein) : wochenUrteil giltAb sicher grenze (o :: l) ≠ .ja := by
  unfold wochenUrteil at h ⊢
  split at h
  · have hg := (urteil_nein_iff _ _ _ (summe_le _ _ hs l)).mp h
    have hle := summe_le _ _ hs l
    split
    · intro hj
      have := (urteil_ja_iff _ _ _).mp hj
      simp only [summe] at this
      omega
    · decide
  · simp at h

/-- Beispiel: Montag, 21. Dezember 2026, 6 bis 21 Uhr: 900 Minuten zählen jedenfalls; eine Öffnung ab 5 Uhr ändert die
    untere Summe nicht. -/
example : gesetzlich .allgemein ⟨⟨2026, 12, 21⟩, 6 * 60, 21 * 60⟩ = 900
    ∧ gesetzlich .allgemein ⟨⟨2026, 12, 21⟩, 5 * 60, 21 * 60⟩ = 900
    ∧ gesetzlich .baeckerei ⟨⟨2026, 12, 21⟩, 5 * 60, 21 * 60⟩ = 930 := by decide +kernel

/-- Die Woche vom 19. bis 24. Dezember 2022: Montag bis Freitag 6 bis 19 Uhr (65 Stunden), Samstag, der 24., 6 bis 14 Uhr. -/
def heiligabendWoche : List Oeffnung :=
  [ ⟨⟨2022, 12, 19⟩, 360, 1140⟩, ⟨⟨2022, 12, 20⟩, 360, 1140⟩, ⟨⟨2022, 12, 21⟩, 360, 1140⟩, ⟨⟨2022, 12, 22⟩, 360, 1140⟩,
    ⟨⟨2022, 12, 23⟩, 360, 1140⟩, ⟨⟨2022, 12, 24⟩, 360, 840⟩ ]

/-- **Die Lesart zum 24. Dezember entscheidet:** Die Woche hat 73 Stunden und kommt erst durch den 24. über die 72. Zählt er
    jedenfalls (Lesart 3), ist es `nein`; zählt er nur in die obere Summe (Gegenlesart), `offen`. -/
theorem heiligabend_lesarten_verschieden :
    wochenUrteil (fun _ => true) (gesetzlich .allgemein) (72 * 60) heiligabendWoche = .nein
      ∧ wochenUrteil (fun _ => true) (gesetzlichGegenlesart .allgemein) (72 * 60) heiligabendWoche = .offen
      ∧ summe dauer heiligabendWoche = 73 * 60 := by
  decide +kernel

/-- Silvester entsprechend: Am 31. Dezember 2022 zählt nach Lesart 3 die Zeit von 6 bis 17 Uhr, nach der Gegenlesart nichts. -/
example : gesetzlich .allgemein ⟨⟨2022, 12, 31⟩, 6 * 60, 18 * 60⟩ = 660
    ∧ gesetzlichGegenlesart .allgemein ⟨⟨2022, 12, 31⟩, 6 * 60, 18 * 60⟩ = 0 := by decide +kernel

/-- Beispiel: Überschneidung, Ende vor Beginn und zwei Wochen sind keine mögliche Woche. -/
example : gueltig [⟨⟨2026, 12, 21⟩, 360, 720⟩, ⟨⟨2026, 12, 21⟩, 700, 800⟩] = false
    ∧ gueltig [⟨⟨2026, 12, 21⟩, 720, 360⟩] = false
    ∧ gueltig [⟨⟨2026, 12, 21⟩, 360, 720⟩, ⟨⟨2026, 12, 28⟩, 360, 720⟩] = false
    ∧ gueltig [⟨⟨2026, 12, 21⟩, 360, 720⟩, ⟨⟨2026, 12, 21⟩, 780, 1080⟩, ⟨⟨2026, 12, 27⟩, 480, 600⟩] = true := by
  decide +kernel

/-- Die übliche Woche vom 14. bis 19. Dezember 2026 (Montag bis Samstag, ohne Feiertag): Montag bis Freitag `vonMoFr` bis
    `bisMoFr`, Samstag `vonSa` bis `bisSa`. -/
def musterwoche (vonMoFr bisMoFr vonSa bisSa : Nat) : List Oeffnung :=
  [ ⟨⟨2026, 12, 14⟩, vonMoFr, bisMoFr⟩, ⟨⟨2026, 12, 15⟩, vonMoFr, bisMoFr⟩, ⟨⟨2026, 12, 16⟩, vonMoFr, bisMoFr⟩,
    ⟨⟨2026, 12, 17⟩, vonMoFr, bisMoFr⟩, ⟨⟨2026, 12, 18⟩, vonMoFr, bisMoFr⟩, ⟨⟨2026, 12, 19⟩, vonSa, bisSa⟩ ]

end AustrianLawLean.OeZG.Wochengrenze
