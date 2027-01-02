/-!
# Vorarlberg: Pflegekindergeldverordnung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, abgerufen am 2. Jänner 2027. Gesetzesnummer `20000418`. § 1 in der Fassung LGBl. Nr. 6/2026 (`LVB40045559`, seit
1. 2. 2026), davor `LVB40044875` (LGBl. Nr. 6/2025, ab 1. 2. 2025) und `LVB40043859` (LGBl. Nr. 9/2024, ab 1. 2. 2024); § 2
`LVB40026734`, § 3 `LVB40045560`. Grundlage: § 27 des Kinder- und Jugendhilfegesetzes, LGBl. Nr. 29/2013 (`20000417`).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 3: Die Verordnung trat am 1. 10. 2013 in Kraft, jede Änderung der Richtsätze an dem dort genannten Tag (zuletzt Abs 15:
1. 2. 2026, Abs 14: 1. 2. 2025, Abs 13: 1. 2. 2024). Übergangsbestimmungen enthält der Text nicht. Hinterlegt sind die Beträge
ab Februar 2024. Die Richtsätze wurden zuletzt jedes Jahr zum 1. Februar geändert; für Monate ab Februar 2027 gibt das Modell
darum keinen Betrag (`none`), auch wenn bis 2. 1. 2027 noch keine Änderung kundgemacht war.

Modelliert sind die Richtsätze (§ 1 Abs 1), der Monat des Alterssprungs (Abs 2), Zuschlag und Abzug (Abs 3), der erste Monat
(Abs 5), die Kürzung bei stationärer Unterbringung (Abs 6), die Nachzahlung (§ 2) und die Bindung an die volle Erziehung
(§ 27 Abs 1 des Gesetzes).

## Lesarten

* **Vollendung des Lebensjahres.** Für Kinder, die am Ersten eines Monats geboren sind, kann das Lebensjahr mit Ablauf des
  Vormonats oder am Geburtstag vollendet sein. Ändert das den Betrag, gibt das Modell keinen (`offen`).
* **Aufenthalt.** Vorausgesetzt ist, dass § 4 des Gesetzes erfüllt ist (Hauptwohnsitz oder Aufenthalt in Vorarlberg).
* **Volljährige.** Pflegekinder sind Kinder und Jugendliche (§ 5 Abs 6 des Gesetzes). Für Monate nach dem 18. Geburtstag
  (Hilfe für junge Erwachsene, § 24) sagt die Verordnung nicht ausdrücklich, ob das Pflegekindergeld weiterläuft (`offen`).
* **30 Tage.** Beginnt das Pflegeverhältnis am Tag `t`, werden `31 − t` Dreißigstel gezählt (`ersterMonat`). Beginn am 31.
  ist offen. Ob im Februar anders zu zählen ist, sagt der Text nicht; das Modell zählt wie in jedem Monat.
* **Runden.** Die Verordnung ordnet keine Rundung an: Geht ein Teilbetrag nicht in ganzen Cent auf, gibt das Modell keinen.
* **Kürzung und Zuschlag.** Trifft die Kürzung um 25 % (Abs 6) mit einem Zuschlag oder Abzug nach Abs 3 zusammen, sagt der
  Text nicht, was zuerst gerechnet wird (`offen`).

## Rechtsprechung

Abgefragt am 2. 1. 2027: Rechtssätze zu ‚Pflegekindergeld Vorarlberg‘ und ‚Pflegekindergeldverordnung‘ (Vwgh, Justiz, Vfgh,
Lvwg) und Volltexte zu ‚Pflegekindergeld und Vorarlberg‘ (Vwgh, Justiz). Zu dieser Verordnung wurde nichts gefunden. Ein
Rechtssatz des LVwG Vorarlberg (LVwG-371-1/2021-R20) betrifft Auskunftsrechte nach § 39 KJHG, nicht die Beträge. Keine
Rechtsprechung im Modell.

## Befunde

* **Der höhere Betrag gebührt für den ganzen Geburtstagsmonat** (§ 1 Abs 2), auch wenn der Geburtstag am Monatsletzten liegt
  (`stufe_tag_egal`, Beispiel `hoeherer_betrag_ganzer_monat`).
* **Für am Ersten Geborene lässt der Text den Monat des Sprungs offen** (`geboren_am_ersten`).

## Nicht modelliert

* § 1 Abs 4 (Sonderleistungen im Einzelfall) und § 27 Abs 3 des Gesetzes (zusätzliche Unterstützung auf Antrag): ohne Betrag.
* § 1 Abs 3: die Höhe der Familienbeihilfe nach dem FLAG ist eine Eingabe.
* § 1 Abs 6: eine stationäre Unterbringung nur in einem Teil des Monats („für die Dauer dieser Unterbringung“).
* § 2 Satz 1 (monatlich im Vorhinein): ohne Tag.
* § 3 Abs 2 (Außerkrafttreten der Jugendwohlfahrt-Pflegegeldverordnung) und die Beträge vor Februar 2024.
* Rückzahlung, Kostenersatz (§ 43 des Gesetzes) und Unterhaltspflichten (§ 27 Abs 1 Satz 2 des Gesetzes).

-/

-- Modultabelle: Pflegekindergeld Vorarlberg: Richtsätze, Alterssprung, Zuschlag und Abzug, erster Monat | `hoeherer_betrag_ganzer_monat`, `geboren_am_ersten`

namespace AustrianLawLean.VbgPflegekindergeldV

/-- Altersstufen des § 1 Abs 1 lit a bis d. -/
inductive Stufe where
  | a | b | c | d
  deriving DecidableEq, Repr

/-- Laufende Nummer eines Monats (Jänner = 1). -/
def monatsNr (jahr monat : Nat) : Nat := 12 * jahr + monat - 1

/-- § 1 Abs 1: Richtsatz in Cent für den Monat. `none` vor Februar 2024, ab Februar 2027 und bei keinem Monat.
    @key 20000418/p1@LVB40045559/abs1 @key 20000418/p3@LVB40045560 -/
def richtsatz (jahr monat : Nat) (s : Stufe) : Option Nat :=
  let m := monatsNr jahr monat
  if monat < 1 ∨ 12 < monat ∨ m < monatsNr 2024 2 ∨ monatsNr 2027 2 ≤ m then none
  else if m < monatsNr 2025 2 then
    some (match s with | .a => 76000 | .b => 85000 | .c => 95000 | .d => 108000)
  else if m < monatsNr 2026 2 then
    some (match s with | .a => 78500 | .b => 87500 | .c => 97500 | .d => 110500)
  else some (match s with | .a => 80200 | .b => 90200 | .c => 100200 | .d => 114200)

/-- § 1 Abs 3 Satz 2: Abzug in Cent, wenn die Pflegeeltern Anspruch auf Kinderbetreuungsgeld haben.
    @key 20000418/p1@LVB40045559/abs3/satz2 -/
def kbgAbzug (jahr monat : Nat) : Option Nat :=
  let m := monatsNr jahr monat
  if monat < 1 ∨ 12 < monat ∨ m < monatsNr 2024 2 ∨ monatsNr 2027 2 ≤ m then none
  else if m < monatsNr 2025 2 then some 42000 else if m < monatsNr 2026 2 then some 43500 else some 44200

/-- Stufe nach vollendeten Lebensjahren. -/
def stufeNachJahren (n : Nat) : Stufe :=
  if n < 6 then .a else if n < 10 then .b else if n < 15 then .c else .d

/-- § 1 Abs 2: Stufe des Monats; das höhere Geld gebührt ab Beginn des Monats der Vollendung. `none` heißt offen: vor der
    Geburt, nach dem Monat des 18. Geburtstags, oder wenn bei Geburt am Ersten die beiden Lesarten verschieden ausgehen.
    @key 20000418/p1@LVB40045559/abs2 -/
def stufe (gebJahr gebMonat gebTag jahr monat : Nat) : Option Stufe :=
  let geb := monatsNr gebJahr gebMonat
  let m := monatsNr jahr monat
  if m < geb ∨ geb + 216 < m ∨ (gebTag = 1 ∧ m = geb + 216) then none
  else
    let amTag := stufeNachJahren ((m - geb) / 12)
    let vortag := stufeNachJahren ((if gebTag = 1 then m + 1 - geb else m - geb) / 12)
    if amTag = vortag then some amTag else none

/-- Tatsachen eines Monats, ohne Voreinstellung. -/
structure Umstaende where
  /-- § 27 Abs 1 des Gesetzes: Betreuung im Rahmen der vollen Erziehung. -/
  volleErziehung : Bool
  /-- § 1 Abs 3: Die Pflegeeltern beziehen die Familienbeihilfe selbst. -/
  pflegeelternBeziehenFamilienbeihilfe : Bool
  /-- § 1 Abs 3: die jeweils gebührende Familienbeihilfe in Cent. -/
  familienbeihilfe : Nat
  /-- § 1 Abs 3: Anspruch auf Kinderbetreuungsgeld. -/
  kbgAnspruch : Bool
  /-- § 1 Abs 6: den ganzen Monat zudem stationär in einer Einrichtung der Kinder- und Jugendhilfe. -/
  stationaer : Bool
  deriving DecidableEq, Repr

/-- Ergebnis für einen vollen Monat. -/
inductive Monatsbetrag where
  | betrag (cent : Nat)
  /-- Keine volle Erziehung: Pflegekindergeld nach § 27 Abs 1 des Gesetzes gibt es nicht. -/
  | keinPflegekindergeld
  /-- Altersstufe oder Rechenweg lässt der Text offen. -/
  | offen
  /-- Für diesen Monat ist kein Richtsatz hinterlegt. -/
  | keinRichtsatz
  deriving DecidableEq, Repr

/-- § 1 Abs 1 bis 3 und 6: Pflegekindergeld eines vollen Monats. @key 20000418/p1@LVB40045559/abs3/satz1 @key 20000418/p1@LVB40045559/abs6
    @nicht-modelliert 20000418/p1@LVB40045559/abs4: Sonderleistungen im Einzelfall ohne Betrag -/
def monatsbetrag (u : Umstaende) (gebJahr gebMonat gebTag jahr monat : Nat) : Monatsbetrag :=
  if u.volleErziehung = false then .keinPflegekindergeld
  else match stufe gebJahr gebMonat gebTag jahr monat with
    | none => .offen
    | some s => match richtsatz jahr monat s, kbgAbzug jahr monat with
      | some r, some k =>
        let zuschlag := if u.pflegeelternBeziehenFamilienbeihilfe then 0 else u.familienbeihilfe
        let abzug := if u.kbgAnspruch then k else 0
        if u.stationaer then
          if zuschlag = 0 ∧ abzug = 0 ∧ 3 * r % 4 = 0 then .betrag (3 * r / 4) else .offen
        else .betrag (r + zuschlag - abzug)
      | _, _ => .keinRichtsatz

/-- § 1 Abs 5 Satz 1 und 2: Anteil des Beginnmonats in Cent; `none` bei Beginn am 31., bei keinem Tag oder wenn der Anteil
    nicht in ganzen Cent aufgeht. Endet das Verhältnis im selben Monat, ist diese Funktion nicht anzuwenden.
    @key 20000418/p1@LVB40045559/abs5/satz1 @key 20000418/p1@LVB40045559/abs5/satz2
    @nicht-modelliert 20000418/p1@LVB40045559/abs5/satz3: volle Höhe bis zum Monatsende, das ist `monatsbetrag` -/
def ersterMonat (vollerBetrag beginnTag : Nat) : Option Nat :=
  if beginnTag < 1 ∨ 30 < beginnTag ∨ vollerBetrag * (31 - beginnTag) % 30 ≠ 0 then none
  else some (vollerBetrag * (31 - beginnTag) / 30)

/-- § 1 Abs 5: die Zahl der gezählten Dreißigstel im Beginnmonat, auch wenn der Teilbetrag nicht in ganzen Cent aufgeht;
    `none` bei Beginn am 31. oder bei keinem Tag. -/
def dreissigstel (beginnTag : Nat) : Option Nat :=
  if beginnTag < 1 ∨ 30 < beginnTag then none else some (31 - beginnTag)

/-- § 2 Satz 2: Das erstmals zu gewährende Pflegekindergeld ist spätestens im Folgemonat des Beginns nachzuzahlen. Die
    Fassung stammt aus LGBl. Nr. 109/2016; für einen Beginn vor 2017 `none`. @key 20000418/p2@LVB40026734 -/
def nachzahlungRechtzeitig (beginnJahr beginnMonat zahlJahr zahlMonat : Nat) : Option Bool :=
  if beginnJahr < 2017 ∨ beginnMonat < 1 ∨ 12 < beginnMonat ∨ zahlMonat < 1 ∨ 12 < zahlMonat then none
  else some (monatsNr zahlJahr zahlMonat ≤ monatsNr beginnJahr beginnMonat + 1)

/-! ## Beispiele und Sätze -/

/-- Beispiel: volle Erziehung, Familienbeihilfe bei den Pflegeeltern, kein Kinderbetreuungsgeld, nicht stationär. -/
def musterUmstaende : Umstaende :=
  { volleErziehung := true, pflegeelternBeziehenFamilienbeihilfe := true, familienbeihilfe := 0, kbgAnspruch := false,
    stationaer := false }

/-- § 1 Abs 2: Wer am 31. 3. 2020 geboren ist, vollendet das sechste Jahr im März 2026: ab dem 1. 3. 902 Euro, im
    Februar noch 802 Euro. -/
theorem hoeherer_betrag_ganzer_monat :
    monatsbetrag musterUmstaende 2020 3 31 2026 2 = .betrag 80200 ∧
      monatsbetrag musterUmstaende 2020 3 31 2026 3 = .betrag 90200 := by decide

/-- § 1 Abs 2: Außer bei Geburt am Ersten kommt es auf den Geburtstag im Monat nicht an. -/
theorem stufe_tag_egal (gj gm t t' j m : Nat) (h : t ≠ 1) (h' : t' ≠ 1) : stufe gj gm t j m = stufe gj gm t' j m := by
  simp [stufe, h, h']

/-- Geboren am 1. 4. 2020: Für März 2026 gehen die Lesarten auseinander, ab April steht Stufe b fest. -/
theorem geboren_am_ersten :
    monatsbetrag musterUmstaende 2020 4 1 2026 3 = .offen ∧ monatsbetrag musterUmstaende 2020 4 1 2026 4 = .betrag 90200 ∧
      monatsbetrag musterUmstaende 2020 4 1 2026 2 = .betrag 80200 := by decide

/-- Stufengrenzen bei zehn und fünfzehn Jahren (Kinder, geboren im Juni). -/
theorem stufen_zehn_fuenfzehn :
    stufe 2016 6 15 2026 5 = some .b ∧ stufe 2016 6 15 2026 6 = some .c ∧ stufe 2011 6 15 2026 5 = some .c ∧
      stufe 2011 6 15 2026 6 = some .d := by decide

/-- Der Monat des 18. Geburtstags zählt noch zur Stufe d, danach ist es offen; bei Geburt am Ersten schon der Monat. -/
theorem volljaehrig :
    stufe 2008 6 15 2026 6 = some .d ∧ stufe 2008 6 15 2026 7 = none ∧ stufe 2008 6 1 2026 6 = none ∧
      stufe 2027 1 1 2026 12 = none := by decide

/-- Die Richtsätze an den Stichtagen: Jänner und Februar 2025 und 2026, Beginn und Ende der hinterlegten Zeit. -/
theorem richtsatz_wechsel :
    richtsatz 2024 1 .a = none ∧ richtsatz 2024 2 .a = some 76000 ∧ richtsatz 2025 1 .b = some 85000 ∧
      richtsatz 2025 2 .b = some 87500 ∧ richtsatz 2026 1 .c = some 97500 ∧ richtsatz 2026 2 .c = some 100200 ∧
      richtsatz 2027 1 .d = some 114200 ∧ richtsatz 2027 2 .d = none ∧ richtsatz 2026 13 .d = none := by decide

/-- § 1 Abs 3: Familienbeihilfe kommt dazu, wenn die Pflegeeltern sie nicht beziehen; Kinderbetreuungsgeld zieht 442 Euro ab
    (2025: 435 Euro, 2024: 420 Euro). Der Betrag der Familienbeihilfe ist ein erfundenes Beispiel. -/
theorem zuschlag_und_abzug :
    monatsbetrag { musterUmstaende with pflegeelternBeziehenFamilienbeihilfe := false, familienbeihilfe := 15000 }
        2022 6 15 2026 6 = .betrag 95200 ∧
      monatsbetrag { musterUmstaende with kbgAnspruch := true } 2025 6 15 2026 6 = .betrag 36000 ∧
      monatsbetrag { musterUmstaende with kbgAnspruch := true } 2024 6 15 2025 6 = .betrag 35000 ∧
      kbgAbzug 2024 6 = some 42000 ∧ kbgAbzug 2024 1 = none := by decide

/-- § 1 Abs 6: stationär zudem untergebracht 75 %; zusammen mit dem Abzug nach Abs 3 offen. Ohne volle Erziehung nichts. -/
theorem stationaer_und_ohne_volle_erziehung :
    monatsbetrag { musterUmstaende with stationaer := true } 2022 6 15 2026 6 = .betrag 60150 ∧
      monatsbetrag { musterUmstaende with stationaer := true, kbgAnspruch := true } 2022 6 15 2026 6 = .offen ∧
      monatsbetrag { musterUmstaende with volleErziehung := false } 2022 6 15 2026 6 = .keinPflegekindergeld ∧
      monatsbetrag musterUmstaende 2022 6 15 2027 2 = .keinRichtsatz := by decide

/-- § 1 Abs 5: Beginn am 16. eines Monats: die Hälfte; am 1.: alles; am 31. offen; ungerade Anteile ohne Betrag. -/
theorem erster_monat_beispiele :
    ersterMonat 90000 16 = some 45000 ∧ ersterMonat 90000 1 = some 90000 ∧ ersterMonat 90000 30 = some 3000 ∧
      ersterMonat 90000 31 = none ∧ ersterMonat 80200 15 = none ∧
      dreissigstel 15 = some 16 ∧ dreissigstel 31 = none ∧ dreissigstel 0 = none := by decide

/-- § 2: Beginn im Dezember 2026, Nachzahlung bis Jänner 2027 rechtzeitig, im Februar nicht. -/
theorem nachzahlung_grenze :
    nachzahlungRechtzeitig 2026 12 2027 1 = some true ∧ nachzahlungRechtzeitig 2026 12 2027 2 = some false ∧
      nachzahlungRechtzeitig 2016 12 2017 1 = none ∧ nachzahlungRechtzeitig 2026 0 2026 1 = none ∧
      nachzahlungRechtzeitig 2026 12 2027 13 = none := by decide

end AustrianLawLean.VbgPflegekindergeldV
