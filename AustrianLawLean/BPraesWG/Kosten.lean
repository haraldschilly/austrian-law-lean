import AustrianLawLean.Grundlagen.Datum

/-!
# Bundespräsidentenwahl: Wahlkosten und Pauschalentschädigung der Gemeinden (§ 25 BPräsWG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, § 25 (`NOR40250970`, ab 1. Jänner 2024) des Bundespräsidentenwahlgesetzes 1971 (Gesetzesnummer
10000494) und die Vorfassung § 25 (`NOR40129391`, 1. Oktober 2011 bis 31. Dezember 2023) mit ihren Anmerkungen zu den
kundgemachten Sätzen, abgerufen am 26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

* Abs 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind die mit der Durchführung der Wahl verbundenen
  Kosten von den Gemeinden zu tragen. Der Bund hat an die Gemeinden jedoch hierfür eine Pauschalentschädigung in der
  Höhe von 1,67 Euro pro Wahlberechtigtem, bei Wahlen, bei denen ein zweiter Wahlgang erforderlich war, in der Höhe
  von 2,50 Euro zu leisten.“
* Abs 2: Der Satz ändert sich „beginnend mit dem 1. Jänner 2025, jährlich“ nach dem Verbraucherpreisindex 2020
  gegenüber der für Jänner 2024 verlautbarten Indexzahl, „wobei Änderungen der Indexzahlen solange nicht zu
  berücksichtigen sind, als sie zehn Prozent der für Jänner 2024 verlautbarten Indexzahl oder der in der Folge als
  Bemessungsgrundlage für eine Änderung des Vergütungssatzes herangezogenen Indexzahl nicht übersteigen. Ändert sich
  der Vergütungssatz, so ist er auf einen ganzen Eurocent-Betrag zu runden und im Bundesgesetzblatt kundzumachen.“
* Abs 3: „Die Pauschalentschädigungen sind innerhalb von zwei Jahren nach dem Wahltag an die Landeshauptmänner
  anzuweisen. Die Landeshauptmänner haben die Pauschalentschädigungen unverzüglich an die Gemeinden weiterzuleiten. Hat
  nach einer Wahl eine Anpassung nach Abs. 2 stattgefunden, so ist dennoch der zum Zeitpunkt der Wahl in Geltung
  gewesene Vergütungssatz anzuwenden.“

## Geltungsbeginn

Die Sätze richten sich nach dem Wahltag (Abs 3 Satz 3). Vor dem 1. Oktober 2011 antwortet `satz` nicht (`none`). Die
Vorfassung nennt 0,67 und 0,92 Euro; ihre Anmerkungen nennen die kundgemachten Sätze: ab 13. Juli 2017 (BGBl. II
Nr. 188/2017) 0,75 und 1,03 Euro, ab 1. April 2022 (BGBl. II Nr. 131/2022) 0,84 und 1,15 Euro, ab 1. April 2023
(BGBl. II Nr. 80/2023) 0,93 und 1,28 Euro. Ab 1. Jänner 2024 gelten 1,67 und 2,50 Euro. Die am 26. Dezember 2026
abgerufene Fassung nennt keine Anpassung nach Abs 2; eine spätere Kundmachung geht dem Modell vor.

## Rechtsprechung

Abgefragt (26. 12. 2026) mit `ris.py judikatur "BundespräsidentenwahlG 1971 §25"` bei VfGH und VwGH: je 0
Rechtssätze.

## Befunde

* `zweiter_wahlgang_unter_dem_doppelten`: Mit zweitem Wahlgang ist der Satz seit 2024 2,50 Euro, weniger als zweimal
  1,67 Euro; das gilt für jeden der fünf Satzpaare der Tabelle.

## Nicht modelliert

* Die Indexzahlen der Statistik Austria: Eingaben. Ob das Modell die Änderung an der letzten Bemessungsgrundlage oder
  an Jänner 2024 misst, ist eine Lesart (siehe `neuerSatz`).
* Die Kostentragung einzelner Aufwände („soweit … nicht anderes bestimmt ist“, etwa § 10b Abs 3) und Abs 4 (Wien:
  Anweisung durch den Bundesminister für Inneres innerhalb derselben Frist).
-/

-- Modultabelle: § 25 BPräsWG (Pauschalentschädigung, Sätze seit 2011, Anpassung, Zahlungsfrist) | `zweiter_wahlgang_unter_dem_doppelten`

namespace AustrianLawLean.BPraesWG.Kosten

open AustrianLawLean.Grundlagen (Datum)

/-- Die Sätze je Wahlberechtigtem in Cent: erster Wahlgang allein, mit zweitem Wahlgang. -/
def saetze (wahltag : Datum) : Option (Nat × Nat) :=
  if wahltag.lt ⟨2011, 10, 1⟩ then none
  else if wahltag.lt ⟨2017, 7, 13⟩ then some (67, 92)
  else if wahltag.lt ⟨2022, 4, 1⟩ then some (75, 103)
  else if wahltag.lt ⟨2023, 4, 1⟩ then some (84, 115)
  else if wahltag.lt ⟨2024, 1, 1⟩ then some (93, 128)
  else some (167, 250)

/-- Abs 1 und Abs 3 Satz 3: der am Wahltag geltende Satz in Cent, ohne eine nach dem 26. Dezember 2026 kundgemachte
    Anpassung nach Abs 2. `zweiterWahlgang`: ein zweiter Wahlgang war
    erforderlich. -/
def satz (wahltag : Datum) (zweiterWahlgang : Bool) : Option Nat :=
  (saetze wahltag).map fun p => if zweiterWahlgang then p.2 else p.1

/-- Abs 1: Pauschalentschädigung einer Gemeinde in Cent. -/
def entschaedigung (wahltag : Datum) (zweiterWahlgang : Bool) (wahlberechtigte : Nat) : Option Nat :=
  (satz wahltag zweiterWahlgang).map (· * wahlberechtigte)

example : satz ⟨2011, 9, 30⟩ false = none ∧ satz ⟨2016, 4, 24⟩ false = some 67 ∧ satz ⟨2016, 12, 4⟩ true = some 92 ∧
    satz ⟨2022, 10, 9⟩ false = some 84 ∧ satz ⟨2023, 12, 31⟩ true = some 128 ∧ satz ⟨2024, 1, 1⟩ false = some 167 ∧
    satz ⟨2028, 4, 23⟩ true = some 250 ∧ entschaedigung ⟨2028, 4, 23⟩ false 4000 = some 668000 ∧
    entschaedigung ⟨2028, 4, 23⟩ true 4000 = some 1000000 := by
  decide

/-- Befund: Der Satz mit zweitem Wahlgang liegt bei jedem Wahltag, zu dem die Tabelle antwortet, über dem einfachen und
    unter dem doppelten. -/
theorem zweiter_wahlgang_unter_dem_doppelten (d : Datum) (p : Nat × Nat) (h : saetze d = some p) :
    p.1 < p.2 ∧ p.2 < 2 * p.1 := by
  unfold saetze at h
  repeat' split at h
  all_goals first
    | contradiction
    | (simp only [Option.some.injEq] at h; subst h; decide)

/-! ## Anpassung (Abs 2) -/

/-- Abs 2: Ist eine Änderung zu berücksichtigen? Sie muss zehn Prozent der Bemessungsgrundlage übersteigen (nach oben
    oder unten). Indexzahlen mit gleicher Zahl von Nachkommastellen als ganze Zahlen, etwa Zehntel. -/
def aenderungBeachtlich (basis aktuell : Nat) : Bool :=
  decide (10 * (aktuell - basis) > basis ∨ 10 * (basis - aktuell) > basis)

/-- Abs 2: der neue Satz in Cent, gerundet (halbe Cent aufwärts, Lesart). Gerechnet wird vom geltenden Satz und der
    zuletzt herangezogenen Indexzahl aus (Lesart); unter der Schwelle bleibt der Satz. -/
def neuerSatz (alterSatz basis aktuell : Nat) : Nat :=
  if aenderungBeachtlich basis aktuell then (2 * alterSatz * aktuell + basis) / (2 * basis) else alterSatz

/-- Die Schwelle ist erst überschritten, nicht schon erreicht. -/
example : aenderungBeachtlich 1000 1100 = false ∧ aenderungBeachtlich 1000 1101 = true ∧
    aenderungBeachtlich 1000 900 = false ∧ aenderungBeachtlich 1000 899 = true := by
  decide

example : neuerSatz 167 1000 1100 = 167 ∧ neuerSatz 167 1000 1101 = 184 ∧ neuerSatz 250 1000 899 = 225 ∧
    neuerSatz 167 1000 1200 = 200 := by
  decide

/-! ## Zahlung (Abs 3) -/

/-- Abs 3 Satz 1: spätestes Ende der Anweisung, zwei Jahre nach dem Wahltag; kein Aufschub am Wochenende (§ 24 Abs 1
    BPräsWG mit § 123 Abs 1 NRWO; Anwendung auf diese Frist). -/
def anweisungFristEnde (wahltag : Datum) : Datum := wahltag.plusJahre 2

/-- War die Anweisung an die Landeshauptmänner rechtzeitig? -/
def anweisungRechtzeitig (wahltag angewiesen : Datum) : Bool := angewiesen.le (anweisungFristEnde wahltag)

example : anweisungFristEnde ⟨2028, 4, 23⟩ = ⟨2030, 4, 23⟩ ∧ anweisungRechtzeitig ⟨2028, 4, 23⟩ ⟨2030, 4, 23⟩ = true ∧
    anweisungRechtzeitig ⟨2028, 4, 23⟩ ⟨2030, 4, 24⟩ = false ∧ anweisungFristEnde ⟨2028, 2, 29⟩ = ⟨2030, 2, 28⟩ := by
  decide +kernel

/-- Grenztage der Sätze. -/
example : satz ⟨2011, 10, 1⟩ false = some 67 ∧ satz ⟨2017, 7, 12⟩ false = some 67 ∧ satz ⟨2017, 7, 13⟩ false = some 75 ∧
    satz ⟨2022, 3, 31⟩ false = some 75 ∧ satz ⟨2022, 4, 1⟩ false = some 84 ∧ satz ⟨2023, 3, 31⟩ false = some 84 ∧
    satz ⟨2023, 4, 1⟩ false = some 93 := by
  decide

end AustrianLawLean.BPraesWG.Kosten
