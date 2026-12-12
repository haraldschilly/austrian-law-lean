import AustrianLawLean.Grundlagen.Datum

/-!
# Parteiengesetz 2012: die jährlich valorisierten Beträge (§ 14 Abs 2 PartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteiengesetz 2012 (PartG), BGBl. I Nr. 56/2012, § 14
(`NOR40245754`), dazu die Beträge im Gesetzestext: § 2 (`NOR40279744`), § 4 (`NOR40270451`), § 6 (`NOR40269640`), § 7
(`NOR40245735`). Eine Abfrage des ganzen Gesetzes mit `--datum 2030-01-01` liefert für alle 24 Bestimmungen dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Die Beträge im Gesetzestext sind Ausgangswerte. § 4 und § 6 tragen den Hinweis „siehe dazu § 14 Valorisierungsregel“, und § 14 Abs 2
ordnet an, dass sie sich jährlich mit dem Verbraucherpreisindex ändern. Die geltenden Euro-Beträge stehen deshalb nicht im
RIS-Text des Gesetzes, sondern in der Verlautbarung von Statistik Austria (§ 14 Abs 2 Satz 2: „von der Bundesanstalt Statistik Österreich unverzüglich zu
verlautbaren“). Dieses Modul überträgt die Tabelle dieser Verlautbarung (»Valorisierung nach dem Parteiengesetz«, Statistik Austria,
Datei vom 13. Februar 2026 (PDF-Datum), abgerufen am 9. Dezember 2026 unter
`https://www.rechnungshof.gv.at/rh/home/home_1/home_6/Valorisierte_Betraege_Parteiengesetz_2012_2026.pdf`) Zeile für Zeile; kein Betrag von `betraege`
ist selbst hochgerechnet (die Rechnung des § 14 Abs 2 steht unten als Gegenprobe, `fortschreiben`). Die Tabelle ist keine RIS-Quelle; eine Kundmachung im Bundesgesetzblatt dazu wurde nicht gefunden (Websuche vom 9. 12. 2026).

Zitate:
* **§ 14 Abs 2 PartG:** „Die Beträge in § 2 Z 5, § 4, § 6 Abs. 1a, 2, 5 und 6 sowie § 7 Abs. 1 und 2 vermindern oder erhöhen sich jährlich in jenem Maß,
  in dem sich der von der Bundesanstalt Statistik Österreich verlautbarte Verbraucherpreisindex 2015 oder der an seine Stelle tretende Index des Vorjahres
  verändert, wobei die sich ergebenden Beträge auf den nächsthöheren € 5,- Betrag aufzurunden sind. Die sich daraus für das betreffende Kalenderjahr
  ergebenden Beträge sind von der Bundesanstalt Statistik Österreich unverzüglich zu verlautbaren.“
* **§ 4 Abs 1 Satz 1 PartG:** „Jede politische Partei darf für die Wahlwerbung zwischen dem Stichtag der Wahl zum Nationalrat oder zum Europäischen Parlament und
  dem Wahltag maximal 7 Millionen Euro (Anm 1) aufwenden.“
* **§ 6 Abs 1a Satz 1 PartG:** „Jede politische Partei im Sinne des § 2 Z 1 darf pro Kalenderjahr höchstens Spenden im Gesamtwert von € 750.000 annehmen.“
* **§ 6 Abs 5 Satz 1 PartG:** „Pro Spender, gleichgültig ob es sich dabei um eine juristische oder eine natürliche Person handelt, sind pro Kalenderjahr Spenden an eine politische
  Partei im Sinne des § 2 Z 1 nur in der Höhe von insgesamt € 7.500 zulässig.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PartG 2012 §14" --gericht Vwgh` und `--gericht Vfgh` (beide ohne Treffer). Die Tabelle von Statistik Austria nennt
den Rechtsgrund selbst (Verbraucherpreisindex 2015, Jahresdurchschnitt 2022: 8,5 %, 2023: 7,8 %, 2024: 3,0 %, 2025: 3,5 %).

## Befunde

* **Der Gesetzestext nennt nicht die geltenden Beträge (`gesamtgrenze_2026_ueber_wortlaut`):** Die Spendenobergrenze je Partei und Jahr steht im Gesetz mit 750 000 Euro; für
  2026 verlautbart Statistik Austria 989 435 Euro. Wer nur den Gesetzestext liest, rechnet mit einer Grenze, die um 239 435 Euro (rund 24 % der geltenden) zu niedrig ist.
* **Jeder verlautbarte Betrag liegt ab 2022 mindestens auf dem Wortlaut und sinkt von Jahr zu Jahr nie (`alle_ueber_wortlaut`, `jahr_zu_jahr_steigend`).** Die Aufwertung gibt es also nur nach oben (schwach: Die Schwellen von § 6 Abs 2 und 6 sowie § 7 bleiben 2022 und 2023 gleich); ein Sinken des
  Index (§ 14 Abs 2: „vermindern oder erhöhen“) ist in der Tabelle nicht vorgekommen.
* **Aufrundung auf 5 Euro ab 2023 (`ab_2023_durch_fuenf_euro_teilbar`):** Alle Werte ab 2023 sind durch 5 Euro teilbar, wie § 14 Abs 2 verlangt. Die Werte für 2022 (793 520,91 Euro, 15 870,42 Euro,
  7 935,21 Euro) sind es nicht: Sie sind die Ausgangswerte der Rechnung, nicht aufgerundet.
* **Die Zeile »Erstmaliges Antreten einer politischen Partei (zusätzlich)« ist der Zuschlag je Landtagswahl:** 2022 verlautbart sind 211 600 Euro, das ist der Betrag von 200 000 Euro in § 6 Abs 1a Satz 3 (Landtagswahl, in dem die
  Partei noch nicht vertreten ist) mal 1,058; das erste Antreten einer neuen wahlwerbenden Partei (Satz 2) verdoppelt dagegen die Grenze und hat keinen eigenen Betrag. Das Modell führt den Betrag als `landtagZuschlag`.
* **Für 2022 liefert `betraege` nichts (`betraege_2022_unbekannt`):** Die Tabelle von Statistik Austria führt für 2022 nur die Zeilen zu § 4 Abs 1, § 6 Abs 1a und Abs 5. Die Schwellen von § 6 Abs 2 und Abs 6 (150 und 500 Euro)
  stehen erst seit BGBl. I Nr. 125/2022 im Gesetz (in Kraft 1. 1. 2023, § 16 Abs 11); bis Ende 2022 galten andere Regeln (RIS, Fassung 31. 12. 2022: § 6 Abs 4: Ausweis über 2 500 Euro; Abs 6 Z 6: alle ausländischen Spender verboten; Z 8 und 9: Schwelle 500 Euro). `betraege2022` bleibt als Abschrift der
  Tabelle stehen, seine Schwellenfelder sind für 2022 nicht das geltende Recht.
* **Für 2027 gibt es noch keinen verlautbarten Betrag (`betraege_2027_unbekannt`):** Er hängt vom Jahresdurchschnitt 2026 des Verbraucherpreisindex ab, den Statistik Austria erst im Jänner 2027 meldet. Das Modell liefert dafür `none`, nicht den Wert von 2026.
* **Die Rechnung des § 14 Abs 2 trägt die Tabelle bis auf einen Betrag (`rechnung_reproduziert_tabelle`, `spendengrenze_2023_abweichung`):** Mit der Lesart »Vorjahresbetrag mal verlautbarter Index, einmal auf 5 Euro aufgerundet« (`fortschreiben`) ergeben sich 2024 bis 2026 alle dreizehn Beträge der Tabelle als Gleichheit der Zeile aus dem verlautbarten Vorjahr; 2023 ergeben sich von den fünf Beträgen, die die Tabelle auch für 2022 führt, alle bis auf die Spendenobergrenze je Partei: Die Rechnung gibt 860 975 Euro, verlautbart sind 860 970 Euro (Quelle: dasselbe PDF von Statistik Austria). Die acht Schwellen sind 2023 nicht valorisiert (sie stehen erst seit 1. 1. 2023 im Gesetz). Die Abweichung hängt an der Lesart: Vom Betrag 2022 ohne Cent (793 520 Euro) aus ergibt die Rechnung alle fünf Beträge 2023 wie verlautbart (`rechnung_2023_ohne_cent`); ein anderer Index allein erklärt sie nicht (Wahlwerbung und Spendenobergrenze verlangen Faktoren über und unter etwa 1,0849998). Das Modell nennt die Abweichung und übernimmt den verlautbarten Betrag.
  Allgemein bewiesen (für jeden Betrag und jeden Index): Teilbarkeit durch 5 Euro, kleinster erreichender Betrag, Monotonie in Betrag und Index, kein Sinken, wenn der Index nicht fällt (Faktor ab 1000 Promille) (`aufrunden5_*`, `fortschreiben_*`, verbunden durch `fortschreiben_eq_aufrunden5`); der Wortlaut „nächsthöheren“ ist als »der Betrag selbst, wenn er schon teilbar ist« gelesen (Lesart, von der Tabelle gestützt, aber nur zusammen mit der Lesart der Veränderung auf eine Dezimalstelle: `aufrunden5_genau_teilbar_beispiel`, `strikt_widerspricht_tabelle`).

## Nicht modelliert

* Die Rechnung für Jahre ab 2027 (der Jahresdurchschnitt 2026 des Index liegt nicht vor); `fortschreiben` ist die Lesart der Rechnung, nicht ihre amtliche Verlautbarung, und ersetzt `betraege` nicht.
* Die Beträge, die § 14 Abs 2 nennt, aber die Verlautbarung nicht führt: § 2 Z 5b lit h (Einzelzuwendungen bis 150 Euro, siehe `PartG.Spenden.keineSpendeBagatell`); sie rechnen mit dem Wortlaut. Der Verweis „§ 2 Z 5“ in § 14 Abs 2 stammt aus der Zeit, als dort ein Betrag von 100 Euro stand (BGBl. I Nr. 55/2019); siehe Issue #153 (teilweise) in `PartG.Spenden`.
* Beträge ab 2027 und vor 2023 (die Rechtslage bis Ende 2022 war eine andere, siehe oben); die Verlautbarung vor 2022 erfolgte durch den Rechnungshof und liegt nicht vor. § 14 Abs 1 (Verfassungsbestimmung, Fördermittel nach § 3, Index 2010): nicht verlautbart gefunden, siehe `PartG.Foerderung`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Valorisierung

open AustrianLawLean.Grundlagen

/-- Die nach § 14 Abs 2 PartG valorisierten Beträge eines Kalenderjahres, in Cent. Jede Zeile steht für einen Betrag im Gesetzestext. -/
structure Betraege where
  /-- § 4 Abs 1 Satz 1 PartG: Höchstsumme der Wahlwerbungsaufwendungen (Text: 7 Millionen Euro). -/
  wahlwerbungHoechst : Nat
  /-- § 4 Abs 1 Satz 3 PartG: Freibetrag für einzelne Wahlwerber (Text: 15 000 Euro). -/
  freibetragWahlwerber : Nat
  /-- § 6 Abs 1a Satz 1 PartG: Gesamtgrenze der Spenden je Partei und Kalenderjahr (Text: 750 000 Euro). -/
  spendenGesamt : Nat
  /-- § 6 Abs 1a Satz 3 PartG: Zuschlag je Landtagswahl für eine Partei, die im Landtag noch nicht vertreten ist (Text: 200 000 Euro). -/
  landtagZuschlag : Nat
  /-- § 6 Abs 2 Satz 1 PartG: Einzelspenden über diesem Betrag sind dem Rechnungshof zu melden (Text: 150 Euro). -/
  meldeschwelle : Nat
  /-- § 6 Abs 2 Satz 2 PartG: Einzelspenden über diesem Betrag: Postleitzahl melden (Text: 500 Euro). -/
  plzSchwelle : Nat
  /-- § 6 Abs 5 Satz 1 PartG: Höchstsumme der Spenden je Spender und Kalenderjahr (Text: 7 500 Euro). -/
  spenderJahr : Nat
  /-- § 6 Abs 6 Z 6 PartG: ausländische Spender, Spende im Einzelfall über diesem Betrag (Text: 500 Euro). -/
  auslandSchwelle : Nat
  /-- § 6 Abs 6 Z 7 PartG: Barspende im Einzelfall über diesem Betrag (Text: 500 Euro). -/
  barSchwelle : Nat
  /-- § 6 Abs 6 Z 8 PartG: anonyme Spende im Einzelfall über diesem Betrag (Text: 150 Euro). -/
  anonymSchwelle : Nat
  /-- § 6 Abs 6 Z 9 PartG: weitergeleitete Spende eines nicht genannten Dritten über diesem Betrag (Text: 150 Euro). -/
  weiterleitungSchwelle : Nat
  /-- § 7 Abs 1 PartG: Sponsoring, Gesamtbetrag im Kalenderjahr über diesem Betrag (Text: 7 500 Euro). -/
  sponsoringSchwelle : Nat
  /-- § 7 Abs 2 PartG: Inserat, Ertrag je Inserat über diesem Betrag (Text: 2 500 Euro). -/
  inseratSchwelle : Nat
  deriving DecidableEq, Repr

/-- Die Beträge, wie sie im Gesetzestext stehen (Ausgangswerte vor jeder Valorisierung), in Cent: § 4 Abs 1 (7 Millionen Euro und 15 000 Euro),
    § 6 Abs 1a (750 000 und 200 000 Euro), § 6 Abs 2 (150 und 500 Euro), § 6 Abs 5 (7 500 Euro), § 6 Abs 6 Z 6 bis 9 (500, 500, 150, 150 Euro),
    § 7 Abs 1 (7 500 Euro) und Abs 2 (2 500 Euro). -/
def wortlaut : Betraege where
  wahlwerbungHoechst := 700000000
  freibetragWahlwerber := 1500000
  spendenGesamt := 75000000
  landtagZuschlag := 20000000
  meldeschwelle := 15000
  plzSchwelle := 50000
  spenderJahr := 750000
  auslandSchwelle := 50000
  barSchwelle := 50000
  anonymSchwelle := 15000
  weiterleitungSchwelle := 15000
  sponsoringSchwelle := 750000
  inseratSchwelle := 250000

/-- Abschrift der Zeilen der Tabelle von Statistik Austria für 2022 (§ 4 Abs 1, § 6 Abs 1a und Abs 5). Die Schwellen von § 6 Abs 2 und Abs 6 sowie § 7 sind hier mit dem heutigen Wortlaut gefüllt, weil die Tabelle für sie
    erst ab 1. 1. 2024 einen neuen Betrag führt; **für 2022 war das nicht das geltende Recht** (die Schwellen stehen erst seit BGBl. I Nr. 125/2022, in Kraft seit 1. 1. 2023, im Gesetz). Deshalb liefert `betraege` für 2022 `none`;
    dieser Wert dient nur den Vergleichssätzen. -/
def betraege2022 : Betraege where
  wahlwerbungHoechst := 740619500
  freibetragWahlwerber := 1587042
  spendenGesamt := 79352091
  landtagZuschlag := 21160000
  meldeschwelle := 15000
  plzSchwelle := 50000
  spenderJahr := 793521
  auslandSchwelle := 50000
  barSchwelle := 50000
  anonymSchwelle := 15000
  weiterleitungSchwelle := 15000
  sponsoringSchwelle := 750000
  inseratSchwelle := 250000

/-- Verlautbarte Beträge ab 1. 1. 2023 (Valorisierung um 8,5 %); die Schwellen von § 6 Abs 2 und Abs 6 sowie § 7 bleiben bei den Werten des Wortlauts. -/
def betraege2023 : Betraege where
  wahlwerbungHoechst := 803572500
  freibetragWahlwerber := 1722000
  spendenGesamt := 86097000
  landtagZuschlag := 22959000
  meldeschwelle := 15000
  plzSchwelle := 50000
  spenderJahr := 861000
  auslandSchwelle := 50000
  barSchwelle := 50000
  anonymSchwelle := 15000
  weiterleitungSchwelle := 15000
  sponsoringSchwelle := 750000
  inseratSchwelle := 250000

/-- Verlautbarte Beträge ab 1. 1. 2024 (Valorisierung um 7,8 %). -/
def betraege2024 : Betraege where
  wahlwerbungHoechst := 866251500
  freibetragWahlwerber := 1856500
  spendenGesamt := 92813000
  landtagZuschlag := 24750000
  meldeschwelle := 16500
  plzSchwelle := 54000
  spenderJahr := 928500
  auslandSchwelle := 54000
  barSchwelle := 54000
  anonymSchwelle := 16500
  weiterleitungSchwelle := 16500
  sponsoringSchwelle := 808500
  inseratSchwelle := 269500

/-- Verlautbarte Beträge ab 1. 1. 2025 (Jahresdurchschnitt 2024: 3,0 %). -/
def betraege2025 : Betraege where
  wahlwerbungHoechst := 892239500
  freibetragWahlwerber := 1912500
  spendenGesamt := 95597500
  landtagZuschlag := 25492500
  meldeschwelle := 17000
  plzSchwelle := 56000
  spenderJahr := 956500
  auslandSchwelle := 56000
  barSchwelle := 56000
  anonymSchwelle := 17000
  weiterleitungSchwelle := 17000
  sponsoringSchwelle := 833000
  inseratSchwelle := 278000

/-- Verlautbarte Beträge ab 1. 1. 2026 (Jahresdurchschnitt 2025: 3,5 %): Höchstsumme der Wahlwerbungsaufwendungen 9 234 680 Euro, Freibetrag 19 795 Euro,
    Spendenobergrenze 989 435 Euro, Landtagszuschlag 263 850 Euro, Meldeschwelle 180 Euro, Postleitzahl 580 Euro, je Spender 9 900 Euro, Ausland und
    bar 580 Euro, anonym und Dritter 180 Euro, Sponsoring 8 625 Euro, Inserat 2 880 Euro. -/
def betraege2026 : Betraege where
  wahlwerbungHoechst := 923468000
  freibetragWahlwerber := 1979500
  spendenGesamt := 98943500
  landtagZuschlag := 26385000
  meldeschwelle := 18000
  plzSchwelle := 58000
  spenderJahr := 990000
  auslandSchwelle := 58000
  barSchwelle := 58000
  anonymSchwelle := 18000
  weiterleitungSchwelle := 18000
  sponsoringSchwelle := 862500
  inseratSchwelle := 288000

/-- Die für ein Kalenderjahr geltenden verlautbarten Beträge: 2023 bis 2026 aus der Tabelle von Statistik Austria; `none` für alle anderen Jahre (2022 und früher galt für die Schwellen
    anderes Recht, siehe `betraege2022`; für 2027 und später ist die Verlautbarung noch nicht ergangen). `none` heißt „nicht bekannt“, nie „kein Betrag“.
    **Hinweis:** Die Beträge sind die verlautbarten, nicht die gerechneten; für die Spendenobergrenze je Partei 2023 gibt die Rechnung des § 14 Abs 2
    5 Euro mehr (860 975 statt 860 970 Euro, `spendengrenze_2023_abweichung`). -/
def betraege : Nat → Option Betraege
  | 2023 => some betraege2023
  | 2024 => some betraege2024
  | 2025 => some betraege2025
  | 2026 => some betraege2026
  | _ => none

/-- Alle Beträge von `a` sind höchstens so groß wie die von `b` (Hilfsprädikat für die Sätze unten). -/
def kleinerGleich (a b : Betraege) : Bool :=
  decide (a.wahlwerbungHoechst ≤ b.wahlwerbungHoechst ∧ a.freibetragWahlwerber ≤ b.freibetragWahlwerber ∧
    a.spendenGesamt ≤ b.spendenGesamt ∧ a.landtagZuschlag ≤ b.landtagZuschlag ∧ a.meldeschwelle ≤ b.meldeschwelle ∧
    a.plzSchwelle ≤ b.plzSchwelle ∧ a.spenderJahr ≤ b.spenderJahr ∧ a.auslandSchwelle ≤ b.auslandSchwelle ∧
    a.barSchwelle ≤ b.barSchwelle ∧ a.anonymSchwelle ≤ b.anonymSchwelle ∧ a.weiterleitungSchwelle ≤ b.weiterleitungSchwelle ∧
    a.sponsoringSchwelle ≤ b.sponsoringSchwelle ∧ a.inseratSchwelle ≤ b.inseratSchwelle)

/-- Jeder Betrag ist durch 5 Euro (500 Cent) teilbar (die Aufrundung des § 14 Abs 2 Satz 1). -/
def durchFuenfEuro (a : Betraege) : Bool :=
  decide (a.wahlwerbungHoechst % 500 = 0 ∧ a.freibetragWahlwerber % 500 = 0 ∧ a.spendenGesamt % 500 = 0 ∧
    a.landtagZuschlag % 500 = 0 ∧ a.meldeschwelle % 500 = 0 ∧ a.plzSchwelle % 500 = 0 ∧ a.spenderJahr % 500 = 0 ∧
    a.auslandSchwelle % 500 = 0 ∧ a.barSchwelle % 500 = 0 ∧ a.anonymSchwelle % 500 = 0 ∧
    a.weiterleitungSchwelle % 500 = 0 ∧ a.sponsoringSchwelle % 500 = 0 ∧ a.inseratSchwelle % 500 = 0)

/-- Review-Ergänzung (Mutationstest): Die Beträge des Gesetzestexts (§ 4 Abs 1: 7 Millionen und 15 000 Euro; § 6 Abs 1a: 750 000 und 200 000 Euro;
    § 6 Abs 2: 150 und 500 Euro; § 6 Abs 5: 7 500 Euro; § 6 Abs 6 Z 6 bis 9: 500, 500, 150, 150 Euro; § 7 Abs 1: 7 500 Euro, Abs 2: 2 500 Euro, RIS-Fassung
    vom 12. 12. 2026) stehen hier einzeln fest; `alle_ueber_wortlaut` und `gesamtgrenze_2026_ueber_wortlaut` vergleichen sie nur mit `≤` und `<`. -/
theorem wortlaut_betraege :
    wortlaut = ⟨700000000, 1500000, 75000000, 20000000, 15000, 50000, 750000, 50000, 50000, 15000, 15000, 750000, 250000⟩ := by
  decide

/-- Review-Ergänzung (Mutationstest): Die Zeilen der Tabelle von Statistik Austria für 2022 (Tabelle, Stand 13. 2. 2026): 7 406 195 Euro, 15 870,42 Euro,
    793 520,91 Euro, 211 600 Euro und 7 935,21 Euro; die Rundung auf 5 Euro in `rechnung_reproduziert_tabelle` verschluckt Abweichungen von einem Cent. -/
theorem betraege2022_zeilen :
    betraege2022.wahlwerbungHoechst = 740619500 ∧ betraege2022.freibetragWahlwerber = 1587042 ∧
    betraege2022.spendenGesamt = 79352091 ∧ betraege2022.landtagZuschlag = 21160000 ∧ betraege2022.spenderJahr = 793521 := by
  decide

/-- Review-Ergänzung (Mutationstest): `kleinerGleich` ist reflexiv und verlangt alle dreizehn Beträge: Ist ein einziger Betrag größer
    (hier je Feld auf das Doppelte des Betrags 2026 gesetzt), gilt es nicht mehr. -/
theorem kleinerGleich_alle_felder :
    kleinerGleich betraege2026 betraege2026 = true ∧
kleinerGleich betraege2026 { betraege2026 with wahlwerbungHoechst := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with freibetragWahlwerber := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with spendenGesamt := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with landtagZuschlag := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with meldeschwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with plzSchwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with spenderJahr := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with auslandSchwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with barSchwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with anonymSchwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with weiterleitungSchwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with sponsoringSchwelle := 0 } = false ∧
    kleinerGleich betraege2026 { betraege2026 with inseratSchwelle := 0 } = false := by
  decide

/-- Review-Ergänzung (Mutationstest): `durchFuenfEuro` verlangt die Teilbarkeit aller dreizehn Beträge: Ein einziger Betrag mit 1 Cent
    zu viel genügt für `false`. -/
theorem durchFuenfEuro_alle_felder :
durchFuenfEuro { betraege2026 with wahlwerbungHoechst := betraege2026.wahlwerbungHoechst + 1 } = false ∧
    durchFuenfEuro { betraege2026 with freibetragWahlwerber := betraege2026.freibetragWahlwerber + 1 } = false ∧
    durchFuenfEuro { betraege2026 with spendenGesamt := betraege2026.spendenGesamt + 1 } = false ∧
    durchFuenfEuro { betraege2026 with landtagZuschlag := betraege2026.landtagZuschlag + 1 } = false ∧
    durchFuenfEuro { betraege2026 with meldeschwelle := betraege2026.meldeschwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with plzSchwelle := betraege2026.plzSchwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with spenderJahr := betraege2026.spenderJahr + 1 } = false ∧
    durchFuenfEuro { betraege2026 with auslandSchwelle := betraege2026.auslandSchwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with barSchwelle := betraege2026.barSchwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with anonymSchwelle := betraege2026.anonymSchwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with weiterleitungSchwelle := betraege2026.weiterleitungSchwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with sponsoringSchwelle := betraege2026.sponsoringSchwelle + 1 } = false ∧
    durchFuenfEuro { betraege2026 with inseratSchwelle := betraege2026.inseratSchwelle + 1 } = false := by
  decide

/-- Jeder verlautbarte Betrag der Jahre 2022 bis 2026 ist mindestens so groß wie der Betrag im Gesetzestext. -/
theorem alle_ueber_wortlaut :
    kleinerGleich wortlaut betraege2022 = true ∧ kleinerGleich wortlaut betraege2023 = true ∧
    kleinerGleich wortlaut betraege2024 = true ∧ kleinerGleich wortlaut betraege2025 = true ∧
    kleinerGleich wortlaut betraege2026 = true := by
  decide

/-- Von einem Jahr zum nächsten sinkt kein verlautbarter Betrag (2022 bis 2026). -/
theorem jahr_zu_jahr_steigend :
    kleinerGleich betraege2022 betraege2023 = true ∧ kleinerGleich betraege2023 betraege2024 = true ∧
    kleinerGleich betraege2024 betraege2025 = true ∧ kleinerGleich betraege2025 betraege2026 = true := by
  decide

/-- Ab 2023 ist jeder Betrag durch 5 Euro teilbar (Aufrundung nach § 14 Abs 2 Satz 1); die Werte des Jahres 2022 sind es nicht (`betraege2022.spendenGesamt` hat Cent). -/
theorem ab_2023_durch_fuenf_euro_teilbar :
    durchFuenfEuro betraege2023 = true ∧ durchFuenfEuro betraege2024 = true ∧ durchFuenfEuro betraege2025 = true ∧
    durchFuenfEuro betraege2026 = true ∧ durchFuenfEuro betraege2022 = false := by
  decide

/-- Die Spendenobergrenze 2026 (989 435 Euro) liegt über der im Gesetzestext genannten (750 000 Euro): Wer nur den Wortlaut liest, rechnet mit zu wenig. -/
theorem gesamtgrenze_2026_ueber_wortlaut :
    wortlaut.spendenGesamt < betraege2026.spendenGesamt ∧ betraege2026.spendenGesamt = 98943500 := by
  decide

/-- Für 2027 und später ist noch nichts verlautbart, für 2022 und früher galt anderes Recht: `none`. (ausgewiesen: entfaltet die Definition) -/
theorem betraege_2027_unbekannt : betraege 2027 = none ∧ betraege 2021 = none ∧ betraege 2026 = some betraege2026 := by
  decide

/-- Für 2022 liefert `betraege` nichts, obwohl `betraege2022` die Zeilen der Tabelle hält; für 2023 ist der Wert des Wortlauts gesetzt. (ausgewiesen: entfaltet die Definition) -/
theorem betraege_2022_unbekannt : betraege 2022 = none ∧ betraege 2023 = some betraege2023 := by
  decide

/-! ## Die Rechnung des § 14 Abs 2 (Lesart) -/

/-- Aufrundung auf den nächsthöheren 5-Euro-Betrag (500 Cent), § 14 Abs 2 Satz 1 PartG „auf den nächsthöheren € 5,- Betrag aufzurunden“.
    **Lesart:** Ein Betrag, der schon durch 5 Euro teilbar ist, bleibt unverändert. Der Wortlaut sagt dazu nichts; die Tabelle von
    Statistik Austria stützt diese Lesart: Sponsoring 2024 (7 500 Euro mal 1,078 sind genau 8 085 Euro), Inserat 2024 (2 695 Euro) und Landtagszuschlag 2025 (254 925 Euro)
    stehen ohne weitere Aufrundung in der Tabelle (`aufrunden5_genau_teilbar_beispiel`); eine strikte Lesart »stets zum nächsten höheren Betrag« widerspräche ihr
    (`strikt_widerspricht_tabelle`). Die Stütze trägt nur zusammen mit der Lesart der Veränderung auf eine Dezimalstelle (`fortschreiben`): Mit einem aus
    Indexständen gerechneten Faktor gingen diese Produkte kaum je genau auf, und beide Lesarten gäben dasselbe. -/
def aufrunden5 (cent : Nat) : Nat := (cent + 499) / 500 * 500

/-- Fortschreibung eines Betrags (in Cent) mit dem Faktor der Veränderung des Verbraucherpreisindex in Promille (§ 14 Abs 2 Satz 1 PartG: Betrag des Vorjahres
    mal Index, aufgerundet auf 5 Euro): `1000` heißt unverändert, `1085` eine Erhöhung um 8,5 %. **Lesart:** Die Veränderung ist die auf eine Dezimalstelle
    verlautbarte (8,5 % und so fort, siehe Dateikopf), und der Betrag des Vorjahres ist der verlautbarte, bereits aufgerundete Betrag;
    gerundet wird einmal, am Ende, ohne Zwischenrundung auf Cent. Die Tabelle stützt die Lesart »vom verlautbarten Vorjahresbetrag aus«: Eine
    ungerundete Kette ab 2022 träfe sie nicht (`kette_ungerundet_trifft_nicht`). -/
def fortschreiben (vorjahr promille : Nat) : Nat := (vorjahr * promille + 499999) / 500000 * 500

/-- Die Aufrundung liefert einen durch 5 Euro teilbaren Betrag. -/
theorem aufrunden5_teilbar (x : Nat) : aufrunden5 x % 500 = 0 := by
  unfold aufrunden5; omega

/-- Die Aufrundung liegt nie unter dem Ausgangsbetrag und weniger als 5 Euro darüber. -/
theorem aufrunden5_zwischen (x : Nat) : x ≤ aufrunden5 x ∧ aufrunden5 x < x + 500 := by
  unfold aufrunden5; omega

/-- Die Aufrundung ist der **nächsthöhere** durch 5 Euro teilbare Betrag: jeder durch 5 Euro teilbare Betrag, der den Ausgangsbetrag nicht unterschreitet,
    liegt mindestens so hoch wie `aufrunden5`. -/
theorem aufrunden5_kleinster (x m : Nat) (h : m % 500 = 0) (hx : x ≤ m) : aufrunden5 x ≤ m := by
  unfold aufrunden5; omega

/-- Ein Betrag, der schon durch 5 Euro teilbar ist, bleibt unverändert (die Lesart des Wortlauts „nächsthöheren“, siehe `aufrunden5`). -/
theorem aufrunden5_fix (x : Nat) (h : x % 500 = 0) : aufrunden5 x = x := by
  unfold aufrunden5; omega

/-- Jeder fortgeschriebene Betrag ist durch 5 Euro teilbar (die Anordnung des § 14 Abs 2 Satz 1 für jeden Betrag und jede Veränderung). -/
theorem fortschreiben_teilbar (v p : Nat) : fortschreiben v p % 500 = 0 := by
  unfold fortschreiben; omega

/-- Der fortgeschriebene Betrag erreicht das Produkt aus Vorjahresbetrag und Index und überschreitet es um weniger als 5 Euro
    (in Cent und Promille: `v * p ≤ 1000 * fortschreiben v p < v * p + 500000`). -/
theorem fortschreiben_zwischen (v p : Nat) :
    v * p ≤ 1000 * fortschreiben v p ∧ 1000 * fortschreiben v p < v * p + 500000 := by
  unfold fortschreiben
  generalize v * p = n
  omega

/-- Der fortgeschriebene Betrag ist der kleinste durch 5 Euro teilbare Betrag, der das Produkt erreicht. -/
theorem fortschreiben_kleinster (v p m : Nat) (h : m % 500 = 0) (hm : v * p ≤ 1000 * m) : fortschreiben v p ≤ m := by
  unfold fortschreiben
  generalize v * p = n at *
  omega

/-- Ein höherer Vorjahresbetrag gibt nie einen niedrigeren Betrag. -/
theorem fortschreiben_mono_betrag {v w : Nat} (h : v ≤ w) (p : Nat) : fortschreiben v p ≤ fortschreiben w p := by
  have h2 : v * p ≤ w * p := Nat.mul_le_mul_right p h
  unfold fortschreiben
  generalize v * p = a at *
  generalize w * p = b at *
  omega

/-- Ein höherer Index gibt nie einen niedrigeren Betrag. -/
theorem fortschreiben_mono_index (v : Nat) {p q : Nat} (h : p ≤ q) : fortschreiben v p ≤ fortschreiben v q := by
  have h2 : v * p ≤ v * q := Nat.mul_le_mul_left v h
  unfold fortschreiben
  generalize v * p = a at *
  generalize v * q = b at *
  omega

/-- Fällt der Index nicht unter den Stand des Vorjahres (Faktor ab 1000 Promille), sinkt kein Betrag; bei einem Rückgang des Index (§ 14 Abs 2: „vermindern“)
    kann er sinken (`fortschreiben_rueckgang`: dann bei einem durch 5 Euro teilbaren Vorjahresbetrag nie über das Vorjahr). -/
theorem fortschreiben_nie_niedriger (v : Nat) {p : Nat} (h : 1000 ≤ p) : v ≤ fortschreiben v p := by
  have h2 : v * 1000 ≤ v * p := Nat.mul_le_mul_left v h
  unfold fortschreiben
  generalize v * p = a at *
  omega

/-- Bleibt der Index unverändert (Promille 1000), bleibt ein bereits durch 5 Euro teilbarer Betrag gleich. -/
theorem fortschreiben_unveraendert (v : Nat) (h : v % 500 = 0) : fortschreiben v 1000 = v := by
  unfold fortschreiben; omega

/-- Bei einem Rückgang des Index (Promille unter 1000) liegt der Betrag nicht über dem Vorjahr, wenn dieses durch 5 Euro teilbar ist. -/
theorem fortschreiben_rueckgang (v : Nat) (hv : v % 500 = 0) {p : Nat} (h : p ≤ 1000) : fortschreiben v p ≤ v := by
  have h2 : fortschreiben v p ≤ fortschreiben v 1000 := fortschreiben_mono_index v h
  rw [fortschreiben_unveraendert v hv] at h2
  exact h2

/-- **Beispiel zu `fortschreiben_nie_niedriger` und `fortschreiben_rueckgang`:** Die Meldeschwelle 2026 (180 Euro) steigt bei einer Erhöhung um 2,0 % auf 185 Euro
    (183,60 Euro, aufgerundet), bei einem Rückgang um 2,0 % bleibt sie bei 180 Euro (176,40 Euro, aufgerundet auf 180 Euro, nicht 175 Euro). -/
example : fortschreiben 18000 1020 = 18500 ∧ fortschreiben 18000 980 = 18000 := by decide

/-- Alle dreizehn Beträge eines Jahres, fortgeschrieben um denselben Index (`fortschreiben` je Feld, § 14 Abs 2 Satz 1 PartG). -/
def fortgeschrieben (a : Betraege) (promille : Nat) : Betraege where
  wahlwerbungHoechst := fortschreiben a.wahlwerbungHoechst promille
  freibetragWahlwerber := fortschreiben a.freibetragWahlwerber promille
  spendenGesamt := fortschreiben a.spendenGesamt promille
  landtagZuschlag := fortschreiben a.landtagZuschlag promille
  meldeschwelle := fortschreiben a.meldeschwelle promille
  plzSchwelle := fortschreiben a.plzSchwelle promille
  spenderJahr := fortschreiben a.spenderJahr promille
  auslandSchwelle := fortschreiben a.auslandSchwelle promille
  barSchwelle := fortschreiben a.barSchwelle promille
  anonymSchwelle := fortschreiben a.anonymSchwelle promille
  weiterleitungSchwelle := fortschreiben a.weiterleitungSchwelle promille
  sponsoringSchwelle := fortschreiben a.sponsoringSchwelle promille
  inseratSchwelle := fortschreiben a.inseratSchwelle promille

/-- **Lesart-Abgleich:** Die Rechnung `fortgeschrieben` (verlautbarter Vorjahresbetrag mal Jahresdurchschnitt des Index von 7,8 %, 3,0 % und 3,5 %, aufgerundet auf 5 Euro)
    ergibt für **2024, 2025 und 2026 alle dreizehn verlautbarten Beträge** (als Gleichheit der ganzen Zeile); für 2023 ergibt sie aus den Werten von 2022 (8,5 %) die
    Höchstsumme der Wahlwerbungsaufwendungen, den Freibetrag, den Landtagszuschlag und die Grenze je Spender (die Schwellen kamen erst 2023 ins Gesetz). Die Spendenobergrenze
    je Partei 2023 ist die eine Abweichung (`spendengrenze_2023_abweichung`). Geprüft ist jeder Schritt vom verlautbarten Vorjahresbetrag aus, nicht eine Kette über mehrere Jahre. -/
theorem rechnung_reproduziert_tabelle :
    fortgeschrieben betraege2023 1078 = betraege2024 ∧
    fortgeschrieben betraege2024 1030 = betraege2025 ∧
    fortgeschrieben betraege2025 1035 = betraege2026 ∧
    fortschreiben betraege2022.wahlwerbungHoechst 1085 = betraege2023.wahlwerbungHoechst ∧
    fortschreiben betraege2022.freibetragWahlwerber 1085 = betraege2023.freibetragWahlwerber ∧
    fortschreiben betraege2022.landtagZuschlag 1085 = betraege2023.landtagZuschlag ∧
    fortschreiben betraege2022.spenderJahr 1085 = betraege2023.spenderJahr := by
  decide

/-- **Abweichung der Verlautbarung von der Rechnung:** Die Spendenobergrenze je Partei für 2023 ist in der Verlautbarung 860 970 Euro; die Rechnung des
    § 14 Abs 2 Satz 1 aus dem verlautbarten Betrag 2022 (793 520,91 Euro) mal 1,085 gibt 860 970,19 Euro und aufgerundet 860 975 Euro, also 5 Euro mehr.
    Die Verlautbarung selbst nennt keine Zwischenrechnung. Die Abweichung hängt an der Lesart „Vorjahresbetrag mit Cent“: Vom Betrag 2022 ohne Cent
    (793 520 Euro) aus ergibt die Rechnung 860 970 Euro wie verlautbart (`rechnung_2023_ohne_cent`); ein anderer Index allein erklärt sie nicht, denn die
    Wahlwerbung (7 406 195 Euro auf 8 035 725 Euro) verlangt einen Faktor über 8 035 720 / 7 406 195, die Spendenobergrenze einen Faktor höchstens
    860 970 / 793 520,91, und der erste Bruch ist größer als der zweite (`kein_gemeinsamer_faktor`). Welche Rechnung die Verlautbarung angestellt hat, ist offen. Das Modell
    übernimmt den verlautbarten Betrag (`betraege2023`); die Folgejahre ab 2024 stimmen mit der Rechnung aus dem verlautbarten Vorjahresbetrag überein. -/
theorem spendengrenze_2023_abweichung :
    fortschreiben betraege2022.spendenGesamt 1085 = 86097500 ∧ betraege2023.spendenGesamt = 86097000 := by
  decide

/-- Genau durch 5 Euro teilbare Ergebnisse werden nicht weiter aufgerundet: 7 500 Euro mal 1,078 sind 8 085 Euro, 2 500 Euro mal 1,078 sind 2 695 Euro, 247 500 Euro mal 1,03 sind 254 925 Euro;
    das sind die verlautbarten Beträge (`betraege2024.sponsoringSchwelle`, `.inseratSchwelle`, `betraege2025.landtagZuschlag`). -/
theorem aufrunden5_genau_teilbar_beispiel :
    fortschreiben betraege2023.sponsoringSchwelle 1078 = 808500 ∧ fortschreiben betraege2023.inseratSchwelle 1078 = 269500 ∧
    fortschreiben betraege2024.landtagZuschlag 1030 = 25492500 ∧
    betraege2024.sponsoringSchwelle = 808500 ∧ betraege2024.inseratSchwelle = 269500 ∧ betraege2025.landtagZuschlag = 25492500 := by
  decide

/-- Die Rechnung und die verlautbarte Spendenobergrenze 2023 liegen genau eine Aufrundungsstufe (5 Euro) auseinander. -/
theorem spendengrenze_2023_eine_stufe : fortschreiben betraege2022.spendenGesamt 1085 = betraege2023.spendenGesamt + 500 := by
  decide

/-- Brücke: `fortschreiben` ist die Aufrundung `aufrunden5` des auf ganze Cent aufgerundeten Produkts, für jeden Betrag und jeden Faktor. Damit
    gelten die Sätze über `aufrunden5` (etwa `aufrunden5_fix`, die Lesart von „nächsthöheren“) auch für die Rechnung. -/
theorem fortschreiben_eq_aufrunden5 (v p : Nat) : fortschreiben v p = aufrunden5 ((v * p + 999) / 1000) := by
  unfold fortschreiben aufrunden5
  generalize v * p = n
  omega

/-- Beispiel zu `fortschreiben_eq_aufrunden5`: 9 565 Euro mal 1,035 sind 9 899,775 Euro, auf Cent aufgerundet 9 899,78 Euro, auf 5 Euro 9 900 Euro. -/
example : fortschreiben betraege2025.spenderJahr 1035 = aufrunden5 989978 :=
  fortschreiben_eq_aufrunden5 _ _

/-- Die strikte Lesart von „nächsthöheren“: stets zum nächsten höheren durch 5 Euro teilbaren Betrag, auch wenn das Produkt schon teilbar ist.
    Nur zum Vergleich, nicht die Rechnung des Modells. -/
def fortschreibenStrikt (vorjahr promille : Nat) : Nat := vorjahr * promille / 500000 * 500 + 500

/-- Review-Ergänzung (Mutationstest): Die strikte Lesart weicht von `fortschreiben` genau dann ab (um genau 5 Euro), wenn das Produkt aus Vorjahresbetrag und Index schon
    durch 5 Euro teilbar ist; sonst sind beide gleich. Das ist der ganze Unterschied der zwei Lesarten von „nächsthöheren“. -/
theorem strikt_unterschied (v p : Nat) :
    fortschreibenStrikt v p = fortschreiben v p + (if v * p % 500000 = 0 then 500 else 0) := by
  unfold fortschreibenStrikt fortschreiben
  generalize v * p = n
  split <;> omega

/-- Die strikte Lesart trifft die Tabelle an den drei Feldern nicht, deren Produkt genau aufgeht (Sponsoring und Inserat 2024, Landtagszuschlag 2025):
    sie gäbe 8 090, 2 700 und 254 930 Euro statt der verlautbarten 8 085, 2 695 und 254 925 Euro. -/
theorem strikt_widerspricht_tabelle :
    fortschreibenStrikt betraege2023.sponsoringSchwelle 1078 = 809000 ∧ betraege2024.sponsoringSchwelle = 808500 ∧
    fortschreibenStrikt betraege2023.inseratSchwelle 1078 = 270000 ∧ betraege2024.inseratSchwelle = 269500 ∧
    fortschreibenStrikt betraege2024.landtagZuschlag 1030 = 25493000 ∧ betraege2025.landtagZuschlag = 25492500 := by
  decide

/-- **Lesart „ohne Cent“ für 2023:** Rechnet man von den Beträgen 2022 ohne Cent (793 520 statt 793 520,91 Euro, 15 870 statt 15 870,42 Euro,
    7 935 statt 7 935,21 Euro), ergibt `fortschreiben` mit 8,5 % alle fünf Beträge, die die Tabelle für 2022 und 2023 führt, auch die
    Spendenobergrenze je Partei (860 969,20 Euro, aufgerundet 860 970 Euro). Die Abweichung in `spendengrenze_2023_abweichung` hängt also an der Lesart
    „Vorjahresbetrag mit Cent“. -/
theorem rechnung_2023_ohne_cent :
    fortschreiben (betraege2022.wahlwerbungHoechst / 100 * 100) 1085 = betraege2023.wahlwerbungHoechst ∧
    fortschreiben (betraege2022.freibetragWahlwerber / 100 * 100) 1085 = betraege2023.freibetragWahlwerber ∧
    fortschreiben (betraege2022.spendenGesamt / 100 * 100) 1085 = betraege2023.spendenGesamt ∧
    fortschreiben (betraege2022.landtagZuschlag / 100 * 100) 1085 = betraege2023.landtagZuschlag ∧
    fortschreiben (betraege2022.spenderJahr / 100 * 100) 1085 = betraege2023.spenderJahr := by
  decide

/-- **Kein gemeinsamer Faktor:** Für die Wahlwerbung (7 406 195 auf 8 035 725 Euro, aufgerundet) muss der Faktor über 8 035 720 / 7 406 195 liegen, für
    die Spendenobergrenze (793 520,91 auf 860 970 Euro) höchstens bei 860 970 / 793 520,91; der erste Bruch ist größer (Kreuzmultiplikation in Cent).
    Ein genauerer Index als 8,5 % erklärt die Abweichung 2023 also nicht. -/
theorem kein_gemeinsamer_faktor :
    (betraege2023.wahlwerbungHoechst - 500) * betraege2022.spendenGesamt >
      betraege2023.spendenGesamt * betraege2022.wahlwerbungHoechst := by
  decide

/-- **Die Kette ohne Rundung trifft die Tabelle nicht:** Wer die Wahlwerbung ab 2022 ohne Rundung weiterrechnet (7 406 195 Euro mal 1,085 mal 1,078)
    und erst 2024 auf 5 Euro aufrundet, erhält nicht den verlautbarten Betrag 2024; vom verlautbarten Betrag 2023 aus schon (`rechnung_reproduziert_tabelle`). -/
theorem kette_ungerundet_trifft_nicht :
    (betraege2022.wahlwerbungHoechst * 1085 * 1078 + 499999999) / 500000000 * 500 ≠ betraege2024.wahlwerbungHoechst ∧
    fortschreiben betraege2023.wahlwerbungHoechst 1078 = betraege2024.wahlwerbungHoechst := by
  decide

/-! ### Die allgemeinen Sätze, angewandt auf verlautbarte Beträge -/

/-- **Beispiele zu `aufrunden5_teilbar`, `aufrunden5_zwischen`, `aufrunden5_kleinster` und `aufrunden5_fix`:** Das Produkt
    für die Spendenobergrenze 2023 (793 520,91 Euro mal 1,085, rund 860 970,19 Euro, hier 86 097 019 Cent) wird auf 860 975 Euro
    aufgerundet: durch 5 Euro teilbar, nicht darunter, weniger als 5 Euro darüber und nicht über dem nächsten durch 5 Euro
    teilbaren Betrag; die Spendenobergrenze 2026 (989 435 Euro) ist schon teilbar und bleibt. -/
example :
    aufrunden5 86097019 % 500 = 0 ∧ (86097019 ≤ aufrunden5 86097019 ∧ aufrunden5 86097019 < 86097019 + 500) ∧
    aufrunden5 86097019 ≤ 86097500 ∧ aufrunden5 betraege2026.spendenGesamt = betraege2026.spendenGesamt :=
  ⟨aufrunden5_teilbar _, aufrunden5_zwischen _, aufrunden5_kleinster _ _ (by decide) (by decide),
    aufrunden5_fix _ (by decide)⟩

/-- **Beispiele zu `fortschreiben_teilbar`, `fortschreiben_zwischen` und `fortschreiben_kleinster`:** Die Grenze je Spender
    2025 (9 565 Euro) mal 1,035: Das Ergebnis ist durch 5 Euro teilbar, erreicht 9 899,775 Euro, liegt weniger als 5 Euro
    darüber und ist der kleinste solche Betrag (9 900 Euro, `betraege2026.spenderJahr`). -/
example :
    fortschreiben betraege2025.spenderJahr 1035 % 500 = 0 ∧
    (betraege2025.spenderJahr * 1035 ≤ 1000 * fortschreiben betraege2025.spenderJahr 1035 ∧
      1000 * fortschreiben betraege2025.spenderJahr 1035 < betraege2025.spenderJahr * 1035 + 500000) ∧
    fortschreiben betraege2025.spenderJahr 1035 ≤ betraege2026.spenderJahr :=
  ⟨fortschreiben_teilbar _ _, fortschreiben_zwischen _ _, fortschreiben_kleinster _ _ _ (by decide) (by decide)⟩

/-- **Beispiele zu `fortschreiben_mono_betrag`, `fortschreiben_mono_index`, `fortschreiben_nie_niedriger`,
    `fortschreiben_unveraendert` und `fortschreiben_rueckgang`:** Die Meldeschwelle 2025 (175 Euro) gibt mit 3,5 % nicht mehr
    als die Grenze je Spender; 3,0 % geben für die Grenze je Spender nicht mehr als 3,5 %; mit 3,5 % sinkt sie nicht; bei
    unverändertem Index bleiben 9 900 Euro, bei einem Rückgang um 1,0 % liegen sie nicht darüber. -/
example :
    fortschreiben betraege2025.meldeschwelle 1035 ≤ fortschreiben betraege2025.spenderJahr 1035 ∧
    fortschreiben betraege2025.spenderJahr 1030 ≤ fortschreiben betraege2025.spenderJahr 1035 ∧
    betraege2025.spenderJahr ≤ fortschreiben betraege2025.spenderJahr 1035 ∧
    fortschreiben betraege2026.spenderJahr 1000 = betraege2026.spenderJahr ∧
    fortschreiben betraege2026.spenderJahr 990 ≤ betraege2026.spenderJahr :=
  ⟨fortschreiben_mono_betrag (by decide) _, fortschreiben_mono_index _ (by decide), fortschreiben_nie_niedriger _ (by decide),
    fortschreiben_unveraendert _ (by decide), fortschreiben_rueckgang _ (by decide) (by decide)⟩

end AustrianLawLean.PartG.Valorisierung
