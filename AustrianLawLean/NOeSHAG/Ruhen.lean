import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreich: Ruhen des Anspruchs auf Sozialhilfe (§ 28 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`), § 28
(`LNO40042709`, ab 1. Jänner 2020).

Zitate (wörtlich, Auszüge):
* **§ 28 Abs 1 Z 1** (`LNO40042709`): „das Ruhen gilt jedoch nicht für den Eintritts- und Austrittsmonat“
* **§ 28 Abs 1 Z 3** (`LNO40042709`): „Ruhen tritt nicht ein, wenn sich die hilfsbedürftige Person im Kalenderjahr nicht länger als zwei Wochen im
  Ausland aufhält.“
* **§ 28 Abs 3** (`LNO40042709`): „wenn dies die hilfsbedürftige Person innerhalb einer Frist von zwei Monaten ab dem Wegfall des Ruhensgrundes
  beantragt.“

## Geltungsbeginn

§ 28 gilt in der modellierten Fassung ab 1. Jänner 2020; für frühere Tage geben die Funktionen mit Stichtag `none`; die übrigen sind Rechenbausteine der genannten Fassung. §§ 50 und 51 enthalten dazu keine
Übergangsregel außer dem Wechsel vom Mindestsicherungsgesetz (§ 50 Abs 3).

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §28" --gericht Vwgh` (0 Rechtssätze); beim VfGH unter dem dort
gebräuchlichen Namen ‚Nö Sozialhilfe-AusführungsG‘ 2 Rechtssätze (G 63/2024 zu § 5 und G 172/2021 zum NÖ Grundversorgungsgesetz, keiner zu § 28).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob die zwei Monate des § 28 Abs 3 eine Verfahrensfrist (§ 33 AVG) oder eine materiellrechtliche Frist sind, sagt das Gesetz nicht, und eine
  Entscheidung dazu wurde nicht gefunden. Ein Ende am freien Tag rückt nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb auf den nächsten Werktag, die
  beiden gehen nur am 24. Dezember und Karfreitag auseinander. Den Postlauf rechnet nur § 33 Abs 3 AVG nicht ein: Ist der Antrag rechtzeitig
  zur Post gegeben und langt später ein, ist es `offen`.
* Ob bei mehr als zwei Wochen im Ausland im Jahr auch die ersten 14 Tage ruhen, sagt Abs 1 Z 3 nicht; das Modell gibt für sie `offen`.

## Befunde

* Ein Spitalsaufenthalt, der in einem Monat beginnt und im nächsten endet, führt nie zum Ruhen (`zwei_monate_nie_ruhen`).

## Nicht modelliert

* Ob eine Einstellung nach § 27 Abs 1 statt des Ruhens zu erfolgen hat (Wertung bei Z 2 als Eingabe), die Form des Bescheides.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 NÖ SAG (Ruhen bei Spital, Haft, Ausland) | `zwei_monate_nie_ruhen`

namespace AustrianLawLean.NOeSHAG.Ruhen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (endeAvgOderArt5)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 28. -/
def seit : Datum := ⟨2020, 1, 1⟩

/-- Monate als fortlaufende Zahl. -/
def monatsZahl (d : Datum) : Nat := 12 * d.jahr + d.monat

/-- § 28 Abs 1 Z 1: Ruht die Leistung im Monat `m` (Zahl wie `monatsZahl`) bei stationärem Aufenthalt von `eintritt` bis `austritt`, dessen
    Kosten ein Sozialversicherungsträger, der Bund oder ein Sozialhilfeträger trägt? Nicht im Eintritts- und nicht im Austrittsmonat. `none` vor
    2020, ohne solchen Kostenträger (dann sagt Z 1 nichts) und wenn der Austritt vor dem Eintritt liegt (unmöglich).
    @key p28/abs1/satz1 @key p28/abs1/z1 -/
def ruhtStationaer (eintritt austritt : Datum) (oeffentlicherKostentraeger : Bool) (m : Nat) : Option Bool :=
  if Datum.lt eintritt seit || !oeffentlicherKostentraeger || Datum.lt austritt eintritt then none
  else some (decide (monatsZahl eintritt < m) && decide (m < monatsZahl austritt))

/-- § 28 Abs 2: Für den Wohnbedarf ruht es nach Z 1 nicht, wenn in absehbarer Zeit wieder ein Wohnbedarf in derselben Unterkunft besteht
    oder die Erhaltung wirtschaftlich sinnvoll erscheint.
    @key p28/abs2 -/
def wohnbedarfRuht (wohnbedarfKehrtWieder erhaltungSinnvoll : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder wohnbedarfKehrtWieder erhaltungSinnvoll)

/-- § 28 Abs 1 Z 2: Während Strafhaft, Untersuchungshaft oder freiheitsentziehender vorbeugender Maßnahme ruht der Anspruch, sofern nicht
    nach § 27 Abs 1 einzustellen ist.
    @key p28/abs1/z2 -/
def ruhtHaft (stichtag : Datum) (inHaft einzustellen : Bool) : Option Bool :=
  if Datum.lt stichtag seit then none else some (inHaft && !einzustellen)

/-- § 28 Abs 1 Z 3: Ruht der Anspruch an einem Auslandstag? `tageImKalenderjahr` ist die Gesamtzahl der Auslandstage des Kalenderjahres,
    `nummer` die laufende Nummer dieses Tages unter ihnen. `none` bei unmöglichen Angaben (Nummer 0, Nummer über der Gesamtzahl, mehr als 366
    Tage).
    @key p28/abs1/z3 -/
def ruhtAusland (tageImKalenderjahr nummer : Nat) : Option Wertung :=
  if nummer = 0 || tageImKalenderjahr < nummer || 366 < tageImKalenderjahr then none
  else some (if tageImKalenderjahr ≤ 14 then .nein else if nummer ≤ 14 then .offen else .ja)

/-- § 28 Abs 3: Ein Bescheid über das Ruhen ist nur auf Antrag zu erlassen, der innerhalb von zwei Monaten ab dem Wegfall des Grundes gestellt
    wird (Ende nach § 33 Abs 2 AVG oder Art 5 EuFrÜb). `none` auch für einen Antragstag
    vor 2000 (die Tageszählung beginnt dort). `antrag` ist der Tag des Einlangens; bei rechtzeitiger Aufgabe zur Post und späterem Einlangen offen:
    Ob die Frist eine Verfahrensfrist ist (§ 33 Abs 3 AVG rechnet den Postlauf nicht ein) oder eine materiellrechtliche, sagt das Gesetz nicht.
    @key p28/abs3 -/
def bescheidAntragRechtzeitig (wegfall antrag : Datum) (rechtzeitigAufgegeben : Bool) : Option Wertung :=
  if Datum.lt wegfall seit || Datum.lt antrag ⟨2000, 1, 1⟩ then none else
    let w := (endeAvgOderArt5 (wegfall.plusMonate 2)).rechtzeitig antrag.toTag
    some (if w = .nein && rechtzeitigAufgegeben then .offen else w)

/-! ## Beispiele und Sätze -/

/-- Spital vom 10. März bis 5. Mai 2026: nur im April ruht es. -/
example : ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (monatsZahl ⟨2026, 3, 1⟩) = some false ∧
    ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (monatsZahl ⟨2026, 4, 1⟩) = some true ∧
    ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (monatsZahl ⟨2026, 5, 1⟩) = some false ∧
    ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ false (monatsZahl ⟨2026, 4, 1⟩) = none ∧
    ruhtStationaer ⟨2019, 3, 10⟩ ⟨2019, 5, 5⟩ true (monatsZahl ⟨2019, 4, 1⟩) = none := by decide +kernel

/-- **Befund:** Endet der Aufenthalt im Folgemonat des Eintritts (oder im selben Monat), ruht in keinem Monat etwas. -/
theorem zwei_monate_nie_ruhen (e a : Datum) (m : Nat) (h : monatsZahl a ≤ monatsZahl e + 1) :
    ruhtStationaer e a true m ≠ some true := by
  unfold ruhtStationaer
  split
  · simp
  · simp only [ne_eq, Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq, not_and]
    omega

example : ruhtStationaer ⟨2026, 3, 31⟩ ⟨2026, 4, 30⟩ true (monatsZahl ⟨2026, 4, 1⟩) ≠ some true :=
  zwei_monate_nie_ruhen _ _ _ (by decide)

example : wohnbedarfRuht .ja .nein = .nein ∧ wohnbedarfRuht .nein .ja = .nein ∧ wohnbedarfRuht .nein .nein = .ja ∧
    wohnbedarfRuht .offen .nein = .offen := by decide

example : ruhtHaft ⟨2026, 3, 1⟩ true false = some true ∧ ruhtHaft ⟨2026, 3, 1⟩ true true = some false ∧
    ruhtHaft ⟨2026, 3, 1⟩ false false = some false ∧ ruhtHaft ⟨2019, 12, 31⟩ true false = none := by decide

example : ruhtAusland 14 14 = some .nein ∧ ruhtAusland 15 15 = some .ja ∧ ruhtAusland 15 14 = some .offen ∧
    ruhtAusland 15 1 = some .offen ∧ ruhtAusland 15 0 = none ∧ ruhtAusland 15 16 = none ∧ ruhtAusland 367 1 = none ∧
    ruhtAusland 366 366 = some .ja ∧ ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ true (monatsZahl ⟨2026, 3, 1⟩) = none ∧
    ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ true (monatsZahl ⟨2026, 3, 1⟩) = some false := by decide

/-- Wegfall am 31. März 2026: zwei Monate bis 31. Mai (Sonntag), verschoben auf Montag, 1. Juni. -/
example : bescheidAntragRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 6, 1⟩ false = some .ja ∧
    bescheidAntragRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 6, 2⟩ false = some .nein ∧
    bescheidAntragRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 6, 2⟩ true = some .offen ∧
    bescheidAntragRechtzeitig ⟨2019, 3, 31⟩ ⟨2019, 4, 2⟩ false = none := by decide +kernel

/-- Auch ein Eintritt am 1. Jänner 2020 wird gerechnet. -/
example : ruhtStationaer ⟨2020, 1, 1⟩ ⟨2020, 3, 1⟩ true (monatsZahl ⟨2020, 2, 1⟩) = some true := by decide +kernel

end AustrianLawLean.NOeSHAG.Ruhen
