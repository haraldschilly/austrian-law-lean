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
verlautbaren“). Dieses Modul überträgt die Tabelle dieser Verlautbarung („Valorisierung nach dem Parteiengesetz“, Statistik Austria,
Datei vom 13. Februar 2026 (PDF-Datum), abgerufen am 9. Dezember 2026 unter
`https://www.rechnungshof.gv.at/rh/home/home_1/home_6/Valorisierte_Betraege_Parteiengesetz_2012_2026.pdf`) Zeile für Zeile; kein Betrag ist
selbst hochgerechnet. Sie ist keine RIS-Quelle; eine Kundmachung im Bundesgesetzblatt dazu wurde nicht gefunden (Websuche vom 9. 12. 2026).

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
* **Die Zeile „Erstmaliges Antreten einer politischen Partei (zusätzlich)“ ist der Zuschlag je Landtagswahl:** 2022 verlautbart sind 211 600 Euro, das ist der Betrag von 200 000 Euro in § 6 Abs 1a Satz 3 (Landtagswahl, in dem die
  Partei noch nicht vertreten ist) mal 1,058; das erste Antreten einer neuen wahlwerbenden Partei (Satz 2) verdoppelt dagegen die Grenze und hat keinen eigenen Betrag. Das Modell führt den Betrag als `landtagZuschlag`.
* **Für 2022 liefert `betraege` nichts (`betraege_2022_unbekannt`):** Die Tabelle von Statistik Austria führt für 2022 nur die Zeilen zu § 4 Abs 1, § 6 Abs 1a und Abs 5. Die Schwellen von § 6 Abs 2 und Abs 6 (150 und 500 Euro)
  stehen erst seit BGBl. I Nr. 125/2022 im Gesetz (in Kraft 1. 1. 2023, § 16 Abs 11); bis Ende 2022 galten andere Regeln (RIS, Fassung 31. 12. 2022: § 6 Abs 4: Ausweis über 2 500 Euro; Abs 6 Z 6: alle ausländischen Spender verboten; Z 8 und 9: Schwelle 500 Euro). `betraege2022` bleibt als Abschrift der
  Tabelle stehen, seine Schwellenfelder sind für 2022 nicht das geltende Recht.
* **Für 2027 gibt es noch keinen verlautbarten Betrag (`betraege_2027_unbekannt`):** Er hängt vom Jahresdurchschnitt 2026 des Verbraucherpreisindex ab, den Statistik Austria erst im Jänner 2027 meldet. Das Modell liefert dafür `none`, nicht den Wert von 2026.

## Nicht modelliert

* Die Rechnung selbst (Index des Vorjahres, Aufrundung auf den nächsthöheren 5-Euro-Betrag); modelliert ist nur das Ergebnis, die verlautbarten Beträge.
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
    anderes Recht, siehe `betraege2022`; für 2027 und später ist die Verlautbarung noch nicht ergangen). `none` heißt „nicht bekannt“, nie „kein Betrag“. -/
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

end AustrianLawLean.PartG.Valorisierung
