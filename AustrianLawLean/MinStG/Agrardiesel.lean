import AustrianLawLean.NEHG.Entlastung

/-!
# Mineralölsteuer: Temporäre Agrardieselvergütung (§ 7 MinStG 2022)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (und vom 2. Jänner 2027, unverändert), CC BY 4.0. Mineralölsteuergesetz 2022
(MinStG 2022, BGBl. Nr. 630/1994) § 7 (`NOR40262620`).

## Zitate

* **§ 7 Abs 1 MinStG 2022:** „Für Gasöl der Unterpositionen 2710 19 43 bis 2710 19 48 und 2710 20 11 bis 2710 20 19 der
  Kombinierten Nomenklatur, für das die Mineralölsteuer gemäß § 3 Abs. 1 Z 4 entrichtet wurde und das in land- und
  forstwirtschaftlichen Fahrzeugen, Maschinen und Geräten zum Antrieb unmittelbar für land- und forstwirtschaftliche Zwecke
  eingesetzt wird, steht aus den Mitteln der Mineralölsteuer auf Antrag für die Vergütungszeiträume a) 1. Juli 2023 bis 31. Dezember
  2023 (Vergütungszeitraum I) b) 1. Jänner 2024 bis 31. Dezember 2024 (Vergütungszeitraum II) c) 1. Jänner 2025 bis 31. Dezember
  2025 (Vergütungszeitraum III) eine Steuerbegünstigung in Höhe von 0,07 Euro je Liter im Wege einer pauschalen Vergütung (Abs. 5)
  zu.“
* **§ 7 Abs 2 Satz 1 MinStG 2022:** „Vergütungsberechtigt ist der Betriebsinhaber eines land- und forstwirtschaftlichen Betriebes.“
* **§ 7 Abs 3 Satz 1 und 4 MinStG 2022:** „Der Antrag auf Vergütung ist für den betreffenden Vergütungszeitraum bei der Agrarmarkt
  Austria zu stellen.“ und „Beträge unter 20 Euro werden nicht ausbezahlt.“
* **§ 7 Abs 4 MinStG 2022:** „Übersteigen insgesamt die gemäß Abs. 1 beantragten Vergütungssummen a) für die Vergütungszeiträume I
  und II den Betrag von zusammen 45 Millionen Euro, b) für den Vergütungszeitraum III den Betrag von 30 Millionen Euro, wird den
  Antragstellern der zu vergütende Betrag aliquot bis zum jeweiligen Gesamtbetrag der Vergütung nach lit. a oder lit. b gekürzt.“
* **§ 7 Abs 5 MinStG 2022:** „Für die Ermittlung des Ausmaßes der Vergütung ist ein pauschalierter Verbrauch an Gasöl, abhängig von
  der Art und dem Ausmaß der bewirtschafteten Flächen, anzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "MinStG 1995 §7"` mit `--gericht Vwgh`, `Vfgh` und `Justiz` (die Bezeichnung „MinStG 1995“ ist im
RIS die Norm für das ganze Gesetz): je 0 Treffer. Keine Entscheidung zur Agrardieselvergütung.

## Befunde

* **Die Vergütung gibt es nur für 2023 (zweites Halbjahr), 2024 und 2025 (`zeitraum`, `keine_verguetung_ab_2026`):** Das Gesetz
  nennt drei Vergütungszeiträume. Für Gasöl, das ab 1. Jänner 2026 verwendet wird, steht im RIS keine Agrardieselvergütung; für die
  Land- und Forstwirtschaft bleibt die Entlastung nach § 25 NEHG 2022 (`NEHG.Entlastung`).
* **Sieben Cent je Liter, pauschal (`verguetung_beispiele`):** 0,07 Euro je Liter ist der Betrag je pauschaliertem Liter, nicht je
  getanktem Liter (Abs 5).
* **Grenze und Kürzung (`kuerzung_im_zeitraum`, `kuerzung_zeitraeume_eins_zwei`):** Für die Zeiträume I und II gemeinsam 45 Millionen
  Euro (eine Grenze für beide, die Summe beider Zeiträume ist zu kürzen), für III 30 Millionen Euro; darüber wird aliquot gekürzt
  (wie `NEHG.Entlastung.gekuerzt`).
* **Beide Vergütungen in einem Jahr (`beide_massnahmen_2025`):** Das Modell schließt die Vergütung nach § 7 MinStG und die
  Entlastung nach § 25 NEHG nicht gegeneinander aus: § 24 Abs 4 NEHG schließt nur die Maßnahmen der §§ 25 bis 27 NEHG gegeneinander
  aus, § 7 MinStG gehört nicht dazu. Für 2025 ergeben die beiden Beträge zusammen 23,5 Cent je pauschaliertem Liter. Ob eine
  Anrechnung stattfindet (beihilfenrechtlich), sagt weder § 7 MinStG noch § 25 NEHG.

**Annahme:** Ob die Grenze von 20 Euro nach Abs 3 Satz 4 vor oder nach der aliquoten Kürzung geprüft wird, sagt der Wortlaut nicht;
das Modell prüft den Betrag nach der Kürzung (`auszahlung`).

## Nicht modelliert

* Verfahren und Auszahlungstermine (AMA, Mehrfachantrag, Zollamt Österreich; Abs 3), die Bestimmung des pauschalierten
  Verbrauchs je Hektar (Abs 5 und 6 Z 2) und die Verordnung nach Abs 6 Z 1.
* Die Zuordnung des Gasöls zu den Unterpositionen der Kombinierten Nomenklatur.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MinStG.Agrardiesel

/-- Die Vergütungszeiträume des § 7 Abs 1. -/
inductive Zeitraum where
  /-- I: 1. Juli 2023 bis 31. Dezember 2023. -/
  | eins
  /-- II: 1. Jänner 2024 bis 31. Dezember 2024. -/
  | zwei
  /-- III: 1. Jänner 2025 bis 31. Dezember 2025. -/
  | drei
  deriving DecidableEq, Repr

/-- § 7 Abs 1: der Vergütungszeitraum, in den ein Monat fällt (`monat` 1 bis 12); `none`, wenn keiner. -/
def zeitraum (jahr monat : Nat) : Option Zeitraum :=
  if jahr = 2023 && 7 ≤ monat && monat ≤ 12 then some .eins
  else if jahr = 2024 && 1 ≤ monat && monat ≤ 12 then some .zwei
  else if jahr = 2025 && 1 ≤ monat && monat ≤ 12 then some .drei
  else none

/-- § 7 Abs 1: die Vergütung in Cent je pauschaliertem Liter: 0,07 Euro sind 7 Cent. -/
def centJeLiter : Nat := 7

/-- § 7 Abs 4: die Obergrenze in Cent: für I und II **zusammen** 45 Millionen Euro, für III 30 Millionen Euro. Der Wert für `eins`
    und `zwei` ist dieselbe gemeinsame Grenze, nicht je Zeitraum: Für die Kürzung ist die Summe der beantragten Beträge beider
    Zeiträume zu übergeben (siehe `kuerzung_zeitraeume_eins_zwei`). -/
def obergrenzeCent : Zeitraum → Nat
  | .eins => 4500000000
  | .zwei => 4500000000
  | .drei => 3000000000

/-- § 7 Abs 1 und 2: die Vergütung für `liter` pauschalierte Liter im Zeitraum, wenn der Antragsteller Betriebsinhaber eines
    land- und forstwirtschaftlichen Betriebes ist (ohne Kürzung). -/
def verguetungCent (betriebsinhaber : Bool) (liter : Nat) : Nat :=
  if betriebsinhaber then liter * centJeLiter else 0

/-- § 7 Abs 3 Satz 4: Beträge unter 20 Euro (2 000 Cent) werden nicht ausbezahlt. Annahme: geprüft nach der Kürzung. -/
def auszahlung (betrag : Nat) : Nat := if betrag < 2000 then 0 else betrag

/-! ## Sätze und Beispiele -/

/-- Die Zeiträume: Juli bis Dezember 2023 (I), das ganze Jahr 2024 (II) und das ganze Jahr 2025 (III); Juni 2023 und 2026 keine. -/
theorem zeitraum_gilt :
    zeitraum 2023 7 = some .eins ∧ zeitraum 2023 12 = some .eins ∧ zeitraum 2023 6 = none ∧
    zeitraum 2024 1 = some .zwei ∧ zeitraum 2025 12 = some .drei ∧ zeitraum 2026 1 = none := by
  decide

/-- Befund: Ab 2026 (und im ersten Halbjahr 2023) gibt es keinen Vergütungszeitraum. -/
theorem keine_verguetung_ab_2026 (jahr monat : Nat) (h : 2026 ≤ jahr) : zeitraum jahr monat = none := by
  simp only [zeitraum]
  have h1 : (jahr = 2023) = False := by simp; omega
  have h2 : (jahr = 2024) = False := by simp; omega
  have h3 : (jahr = 2025) = False := by simp; omega
  simp [h1, h2, h3]

/-- Beispiele: 10 000 pauschalierte Liter sind 700 Euro; wer nicht Betriebsinhaber ist, bekommt nichts; die Grenze von 20 Euro:
    2 000 Cent werden ausbezahlt, 1 999 nicht. -/
theorem verguetung_beispiele :
    verguetungCent true 10000 = 70000 ∧ verguetungCent false 10000 = 0 ∧
    auszahlung 2000 = 2000 ∧ auszahlung 1999 = 0 := by
  decide

/-- Befund: Für I und II gilt eine gemeinsame Grenze von 45 Millionen Euro: Bei beantragten 30 Millionen Euro im Zeitraum I und 60
    Millionen Euro im Zeitraum II (zusammen 90 Millionen) bekommt ein Antragsteller von 1 000 Euro (100 000 Cent) die Hälfte,
    500 Euro, in beiden Zeiträumen; würde jeder Zeitraum für sich geprüft, bekäme er im Zeitraum I alles. -/
theorem kuerzung_zeitraeume_eins_zwei :
    NEHG.Entlastung.gekuerzt (3000000000 + 6000000000) (obergrenzeCent .eins) 100000 = 50000 ∧
    obergrenzeCent .eins = obergrenzeCent .zwei ∧
    NEHG.Entlastung.gekuerzt 3000000000 (obergrenzeCent .eins) 100000 = 100000 := by
  decide

/-- Befund: Die Kürzung wirkt wie bei der Entlastung nach NEHG: Bei 60 Millionen Euro beantragter Summe im Zeitraum III (Grenze 30
    Millionen Euro) bekommt ein Antragsteller von 1 000 Euro (100 000 Cent) die Hälfte, 500 Euro. -/
theorem kuerzung_im_zeitraum :
    NEHG.Entlastung.gekuerzt 6000000000 (obergrenzeCent .drei) 100000 = 50000 ∧
    NEHG.Entlastung.gekuerzt 3000000000 (obergrenzeCent .drei) 100000 = 100000 := by
  decide

/-- Befund: 1 000 pauschalierte Liter geben 2025 sowohl 70 Euro nach § 7 MinStG als auch 165 Euro nach § 25 NEHG, zusammen 235
    Euro; das Modell schließt die beiden Maßnahmen nicht gegeneinander aus (siehe Befund oben). -/
theorem beide_massnahmen_2025 :
    verguetungCent true 1000 + (NEHG.Entlastung.entlastungCent 2025 1000 NEHG.Entlastung.musterAntrag).getD 0 = 23500 := by
  decide

/-- Die Kürzung hält die Obergrenze ein: Für ein beantragtes Gesamtvolumen im Zeitraum III ist der Gesamtbetrag nach der Kürzung
    nie höher als 30 Millionen Euro. -/
theorem gesamt_im_zeitraum (summe : Nat) :
    NEHG.Entlastung.gekuerzt summe (obergrenzeCent .drei) summe ≤ obergrenzeCent .drei :=
  NEHG.Entlastung.gesamt_nie_ueber_obergrenze _ _

/-- Die Vergütung wächst mit den Litern (monoton). -/
theorem verguetung_monoton (b : Bool) {x y : Nat} (h : x ≤ y) : verguetungCent b x ≤ verguetungCent b y := by
  unfold verguetungCent centJeLiter
  split
  · exact Nat.mul_le_mul_right _ h
  · exact Nat.le_refl _

end AustrianLawLean.MinStG.Agrardiesel
