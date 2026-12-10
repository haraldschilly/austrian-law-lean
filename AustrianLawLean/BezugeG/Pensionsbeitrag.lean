import AustrianLawLean.BezugeG.Pyramide

/-!
# Pensionsversicherungsbeitrag, Anrechnungsbetrag und Pensionskassenbeitrag (BBezG §§ 12, 13, 15)

Fassung: RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Bundesbezügegesetz (BBezG, Gesetzesnummer 10001475): § 12 (`NOR40060209`), § 13
(`NOR40143383`), § 15 (`NOR40166618`). Die Abfrage mit dem Fassungsdatum 1. Jänner 2028 liefert dieselben Dokumentnummern: **Eine Fassung ab 2027
ist im RIS nicht kundgemacht.**

Zitate:
* **§ 12 Abs 1 Satz 1 BBezG:** „Das Organ hat für jeden Kalendermonat seiner Funktion oder der Bezugsfortzahlung gemäß § 6 im voraus einen monatlichen Pensionsversicherungsbeitrag in der Höhe von 12,55% des Bezuges (einschließlich der Sonderzahlung) oder einer allfälligen Bezugsfortzahlung an den Bund zu leisten.“
* **§ 12 Abs 1a Satz 1 BBezG:** „Abweichend von Abs. 1 gelten für den Pensionsversicherungsbeitrag der Organe der in der folgenden Tabelle angeführten Geburtsjahrgänge die sich aus folgender Tabelle ergebenden Prozentsätze“ (Tabelle von „ab 1985 10,35%“ bis „1955 11,82%“).
* **§ 12 Abs 2 BBezG:** „Abs. 1 und 1a und die §§ 13 und 14 sind nicht auf Organe anzuwenden, die in einem pensionsversicherungsfreien Dienstverhältnis stehen.“
* **§ 13 Abs 3 BBezG:** „Der Anrechnungsbetrag beträgt 1. für Organe der im § 12 Abs. 1a angeführten Geburtsjahrgänge 22,8%, 2. für alle übrigen Organe 23,6% der Beitragsgrundlage gemäß § 12 für jeden Monat des Anspruches auf Bezug oder auf Bezugsfortzahlung.“
* **§ 15 Abs 1 BBezG:** „Für ein Organ, das nach dem § 2 des Unvereinbarkeits- und Transparenz-Gesetzes 1983, BGBl. Nr. 330/1983, keinen anderen Beruf ausüben darf, ist ein Betrag von 10% 1. der ihm nach den §§ 3 und 4 gebührenden Bezüge und 2. der Sonderzahlungen in die vom Organ ausgewählte Pensionskasse oder an ein von ihm ausgewähltes Versicherungsunternehmen für einen Versicherungsvertrag für eine Rentenversicherung ohne Rückkaufsrecht zu leisten.“
* **§ 15 Abs 2 BBezG:** „Bei Abgabe einer solchen Erklärung durch das Organ 1. verringern sich die ihm nach den §§ 3 und 4 gebührenden Bezüge auf zehn Elftel und 2. ist für das Organ ein Beitrag von 10% der gemäß Z 1 verringerten Bezüge und Sonderzahlungen an die Pensionskasse zu leisten.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): `ris.py judikatur "BBezG §12"` und `"BBezG §13"` beim VfGH und beim VwGH, je 0 Treffer. Keine Rechtsprechung zum BBezG im RIS gefunden.
(Zu § 12 Bezügegesetz 1972, dessen Beiträge für Altfälle weiter gelten, siehe `BezugeG/Ruhebezug.lean`.)

## Befunde

* **Der Beitragssatz nach Geburtsjahr (`satz`, `satz_beispiele`, `satz_monoton`, `satz_grenzen`):** Organe der Geburtsjahrgänge ab 1985 zahlen 10,35%, der Jahrgang 1984 10,40%, bis zum Jahrgang 1955 mit 11,82%; für Organe der Jahrgänge vor 1955 gilt § 12 Abs 1 mit 12,55%. Je später geboren, desto niedriger oder gleich der Satz (`satz_monoton`, geprüft für die Jahrgänge 1940 bis 2010). Der Satz springt vom Jahrgang 1955 (11,82%) zum Jahrgang 1954 (12,55%) um 0,73 Prozentpunkte.
* **Anrechnungsbetrag (`anrechnungssatz`, `anrechnung_aelter_hoeher`):** 22,8% der Beitragsgrundlage für die Jahrgänge der Tabelle (ab 1955), 23,6% für alle übrigen: der Bund zahlt für ältere Organe mehr. Mit der Beitragsgrundlage 8 655,03 € (Bezug 7 418,60 € zuzüglich Sonderzahlung, 14/12): Beitrag des Jahrgangs 1984 900,12 €, des Jahrgangs 1954 1 086,21 €; Anrechnungsbetrag 1 973,35 € und 2 042,59 €.
* **Beitragsgrundlage und Höchstgrenze (`beitragsgrundlage`):** Auf die Beitragsgrundlage sind die §§ 45 und 54 ASVG anzuwenden (§ 12 Abs 1 Satz 2). Die Höchstbeitragsgrundlage ist ein Parameter (Cent je Monat). § 54 Abs 1 ASVG kappt die Sonderzahlungen eines Kalenderjahres gesondert „bis zum 60fachen Betrag“ der (täglichen) Höchstbeitragsgrundlage, das sind zwei Monatsbeträge; das Modell kappt daher den Monatsbezug bei der Höchstgrenze und die auf den Monat verteilte Sonderzahlung (zwei Monatsbezüge im Jahr, ein Zwölftel) bei einem Sechstel der Höchstgrenze (`grundlage_hoechstens_hoechstgrenze`). Das ist eine Lesart des Zusammenspiels von § 12 Abs 1 BBezG mit §§ 45 und 54 ASVG (die Zusammenrechnung nach § 45 Abs 2 ASVG ist nicht modelliert).
* **Pensionsversicherungsfreie Organe (`beitrag`, `anrechnungsbetrag`):** Wer in einem pensionsversicherungsfreien Dienstverhältnis steht, zahlt weder Beitrag noch löst er den Anrechnungsbetrag aus (§ 12 Abs 2).
* **Freiwillige Pensionsvorsorge (`pensionskassePflicht`, `pensionskasseFreiwillig`, `kuerzung_gleich_beitrag`):** Organe mit Berufsverbot nach UTG: 10% der Bezüge und Sonderzahlungen an die Pensionskasse (Abs 1). Die übrigen können erklären, einen Beitrag zu leisten: der Bezug verringert sich auf zehn Elftel und der Beitrag beträgt 10% des verringerten Bezuges: das ist genau ein Elftel des ursprünglichen Bezuges, der Beitrag ist also gleich der Kürzung (`kuerzung_gleich_beitrag`). Mit 7 418,60 €: Abs 1 74 186 Cent (741,86 €), Abs 2 verringerter Bezug 6 744,18 € (gerundet nach unten), Beitrag 674,41 €.

**Annahmen und Lesarten:** (1) Die Prozentsätze stehen in Hundertsteln eines Prozents (12,55% = 1255). (2) Die Beitragsgrundlage ist der Monatsbezug mal 14/12 (einschließlich der Sonderzahlung), jeweils bis zur Höchstbeitragsgrundlage (siehe oben); das Modell rechnet in ganzen Cent und rundet kaufmännisch (das BBezG sagt nichts über die Rundung der Beiträge). (3) „Organe der im § 12 Abs. 1a angeführten Geburtsjahrgänge“ (§ 13 Abs 3 Z 1) sind die Jahrgänge ab 1955 (Lesart: die Tabelle beginnt bei „ab 1985“ und endet bei 1955; ältere Jahrgänge stehen nicht darin). (4) Die verringerten Bezüge nach § 15 Abs 2 werden auf ganze Cent abgerundet (Ganzzahldivision).

## Nicht modelliert

* Die Zahlung an die Pensionsversicherungsträger, die Anrechnung als Beitragsmonate (§ 14), die Pensionskonten (§ 14a), die Versorgungseinrichtungen der Kammern (§ 13 Abs 5) und die Fälligkeit (§ 13 Abs 4).
* Die Pensionskasse selbst (Pensionskassengesetz, siehe `PKG`) und der Versicherungsvertrag ohne Rückkaufsrecht; der Pensionskassenvertrag und die Überweisungsbeträge nach § 49h Bezügegesetz.
* Die Höchstbeitragsgrundlage selbst (ASVG): Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BezugeG.Pensionsbeitrag

open Pyramide (rundeZehn)

/-! ## Beitragssatz nach Geburtsjahr (§ 12 Abs 1 und 1a) -/

/-- Die Tabelle des § 12 Abs 1a für die Jahrgänge 1984 bis 1955 (Geburtsjahr, Satz in Hundertsteln eines Prozents). -/
def tabelle : List (Nat × Nat) :=
  [(1984, 1040), (1983, 1045), (1982, 1049), (1981, 1054), (1980, 1059), (1979, 1064), (1978, 1069), (1977, 1074),
   (1976, 1079), (1975, 1084), (1974, 1089), (1973, 1094), (1972, 1098), (1971, 1103), (1970, 1108), (1969, 1113),
   (1968, 1118), (1967, 1123), (1966, 1128), (1965, 1133), (1964, 1138), (1963, 1142), (1962, 1147), (1961, 1152),
   (1960, 1157), (1959, 1162), (1958, 1167), (1957, 1172), (1956, 1177), (1955, 1182)]

/-- Satz des Pensionsversicherungsbeitrags in Hundertsteln eines Prozents: ab dem Jahrgang 1985 10,35%, die Tabelle für 1984
    bis 1955, davor (Abs 1) 12,55%. -/
def satz (geburtsjahr : Nat) : Nat :=
  if 1985 ≤ geburtsjahr then 1035 else (tabelle.lookup geburtsjahr).getD 1255

/-- Einzelne Sätze: 1985 und später 10,35%, 1984 10,40%, 1972 10,98%, 1955 11,82%, 1954 und früher 12,55%. -/
theorem satz_beispiele :
    satz 2000 = 1035 ∧ satz 1985 = 1035 ∧ satz 1984 = 1040 ∧ satz 1972 = 1098 ∧ satz 1955 = 1182 ∧ satz 1954 = 1255 ∧
    satz 1940 = 1255 := by
  decide

/-- Je später geboren, desto niedriger oder gleich der Satz (für die Jahrgänge 1940 bis 2010). -/
theorem satz_monoton :
    (List.range 71).all (fun i => (List.range 71).all (fun m => !decide (i ≤ m) || decide (satz (1940 + m) ≤ satz (1940 + i)))) = true := by
  decide +kernel

/-- Alle Sätze liegen zwischen 10,35% und 12,55%. -/
theorem satz_grenzen :
    (List.range 71).all (fun i => decide (1035 ≤ satz (1940 + i)) && decide (satz (1940 + i) ≤ 1255)) = true := by
  decide +kernel

/-- Die Beitragsgrundlage eines Monats: der Bezug, höchstens die Höchstbeitragsgrundlage `hoechst` (Parameter, Cent je Monat, § 45
    ASVG), zuzüglich der auf den Monat verteilten Sonderzahlungen (zwei Monatsbezüge im Jahr, ein Zwölftel), die gesondert bei
    zwei Monatsbeträgen der Höchstbeitragsgrundlage im Jahr gekappt werden (§ 54 Abs 1 ASVG, 60faches der täglichen Höchstbeitragsgrundlage;
    Lesart). Ohne Kappung ist das der Bezug mal 14/12. -/
def beitragsgrundlage (bezug hoechst : Nat) : Nat := min bezug hoechst + min (2 * bezug) (2 * hoechst) / 12

/-- Beitrag in Cent: Grundlage mal Satz (Hundertstel Prozent), kaufmännisch auf ganze Cent gerundet; null bei einem
    pensionsversicherungsfreien Dienstverhältnis (Abs 2). -/
def beitrag (grundlage geburtsjahr : Nat) (frei : Bool) : Nat :=
  if frei then 0 else (grundlage * satz geburtsjahr + 5000) / 10000

/-- Anrechnungsbetrag-Satz (Hundertstel Prozent): 22,8% für die Jahrgänge der Tabelle (ab 1955), sonst 23,6% (§ 13 Abs 3). -/
def anrechnungssatz (geburtsjahr : Nat) : Nat := if 1955 ≤ geburtsjahr then 2280 else 2360

/-- Anrechnungsbetrag in Cent (null bei pensionsversicherungsfreiem Dienstverhältnis, § 12 Abs 2). -/
def anrechnungsbetrag (grundlage geburtsjahr : Nat) (frei : Bool) : Nat :=
  if frei then 0 else (grundlage * anrechnungssatz geburtsjahr + 5000) / 10000

/-- Beitragsgrundlage 8 655,03 € (Bezug 7 418,60 € mal 14/12): Beitrag des Jahrgangs 1984 900,12 €, des Jahrgangs 1954
    1 086,21 €; Anrechnungsbetrag 1 973,35 € und 2 042,59 €; bei pensionsversicherungsfreiem Dienstverhältnis nichts. -/
theorem beitrag_beispiele :
    beitragsgrundlage 741860 100000000 = 865503 ∧ beitrag 865503 1984 false = 90012 ∧ beitrag 865503 1954 false = 108621 ∧
    anrechnungsbetrag 865503 1984 false = 197335 ∧ anrechnungsbetrag 865503 1954 false = 204259 ∧
    beitrag 865503 1984 true = 0 ∧ anrechnungsbetrag 865503 1984 true = 0 := by
  decide

/-- Für ältere Jahrgänge (vor 1955) ist der Anrechnungssatz höher als für Jahrgänge ab 1955. -/
theorem anrechnung_aelter_hoeher (j k : Nat) (hj : j < 1955) (hk : 1955 ≤ k) :
    anrechnungssatz k < anrechnungssatz j := by
  unfold anrechnungssatz
  have : ¬ 1955 ≤ j := by omega
  simp [this, hk]

/-- Kein Satz liegt über 12,55%. -/
theorem satz_hoechstens_1255 (j : Nat) : satz j ≤ 1255 := by
  by_cases h : j < 2000
  · exact (by decide +kernel : ∀ j, j < 2000 → satz j ≤ 1255) j h
  · unfold satz
    simp [show 1985 ≤ j by omega]

/-- Der Beitrag übersteigt die Beitragsgrundlage nie (der Satz liegt unter 100%): Für jede Grundlage und jeden Jahrgang. -/
theorem beitrag_hoechstens_grundlage (g j : Nat) (b : Bool) : beitrag g j b ≤ g := by
  unfold beitrag
  by_cases hb : b
  · simp [hb]
  · simp only [hb, Bool.false_eq_true, ↓reduceIte]
    have : g * satz j ≤ g * 1255 := Nat.mul_le_mul_left g (satz_hoechstens_1255 j)
    omega

/-- Die Beitragsgrundlage übersteigt die Höchstgrenze höchstens um die gesondert gekappte Sonderzahlung (ein Sechstel der Höchstgrenze,
    zwei Monatsbeträge im Jahr geteilt durch zwölf; ausgewiesen: Definitionssatz, folgt aus `min`). -/
theorem grundlage_hoechstens_hoechstgrenze (bezug hoechst : Nat) : beitragsgrundlage bezug hoechst ≤ hoechst + hoechst / 6 := by
  unfold beitragsgrundlage
  have h1 : min bezug hoechst ≤ hoechst := Nat.min_le_right _ _
  have h2 : min (2 * bezug) (2 * hoechst) ≤ 2 * hoechst := Nat.min_le_right _ _
  omega

/-- Wirkt die Höchstgrenze (frei gewählter Beispielwert 5 000,00 €, Bezug 7 418,60 €), kappt sie Monatsbezug und Sonderzahlung
    getrennt: 5 000,00 € + 833,33 € (zwei Monatsbeträge, geteilt durch zwölf) = 5 833,33 € (nicht 5 000,00 €). -/
theorem hoechstgrenze_beispiel : beitragsgrundlage 741860 500000 = 583333 := by
  decide

/-! ## Pensionskassenbeitrag (§ 15) -/

/-- Abs 1: 10% der Bezüge und Sonderzahlungen (Cent, Ganzzahldivision) für Organe mit Berufsverbot nach dem UTG. -/
def pensionskassePflicht (bezugInklSonder : Nat) : Nat := bezugInklSonder * 10 / 100

/-- Abs 2: Der Bezug verringert sich auf zehn Elftel (Ganzzahldivision). -/
def verringerterBezug (bezug : Nat) : Nat := bezug * 10 / 11

/-- Abs 2 Z 2: Der Beitrag ist 10% des verringerten Bezuges. -/
def pensionskasseFreiwillig (bezug : Nat) : Nat := verringerterBezug bezug * 10 / 100

/-- Mit dem Bezug 7 418,60 €: Abs 1 741,86 €; Abs 2: verringerter Bezug 6 744,18 € und Beitrag 674,41 €. -/
theorem pensionskasse_beispiele :
    pensionskassePflicht 741860 = 74186 ∧ verringerterBezug 741860 = 674418 ∧ pensionskasseFreiwillig 741860 = 67441 := by
  decide

/-- Bei einem Bezug von `11 k` Cent (durch elf teilbar) ist der Beitrag nach Abs 2 genau die Kürzung des Bezuges: `k`. -/
theorem kuerzung_gleich_beitrag (k : Nat) :
    11 * k - verringerterBezug (11 * k) = pensionskasseFreiwillig (11 * k) := by
  simp only [verringerterBezug, pensionskasseFreiwillig]
  omega

end AustrianLawLean.BezugeG.Pensionsbeitrag
