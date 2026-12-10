import AustrianLawLean.WMG.Mindeststandards
import AustrianLawLean.SHGG.Hoechstsaetze
import AustrianLawLean.EO.Existenzminimum

/-!
# Wiener Mindestsicherung: Zeitreihe der Mindeststandards 2017 bis 2026 (WMG-VO 2017 bis 2026)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Die Mindeststandards „Cent je Monat“ stehen in den
Verordnungen der Wiener Landesregierung zum Wiener Mindestsicherungsgesetz, je Jahr eine eigene Verordnung
(Gesetzesnummern 20000546, 20000553, 20000554, 20000576, 20000591, 20000625, 20000652, 20000670, 20000693,
20000717, 20000740). Gelesen ist jeweils Art. 1 § 1 (Art. 1 ohne Paragraphenzählung in der WMG-VO 2019).
Dokumentnummern: WMG-VO 2017 Art. 1 § 1 (`LWI40011861`), WMG-VO 2018 Art. 1 § 1 (`LWI40012350`), WMG-VO (LGBl. Nr.
4/2018) Art. 1 § 1 (`LWI40012357`) und Art. 2 (`LWI40012361`), WMG-VO 2019 Art. 1 (`LWI40013291`), WMG-VO 2020 Art. 1 § 1 (`LWI40016040`,
Fassung vor dem 22. April 2023 `LWI40013784`), WMG-VO 2021 Art. 1 § 1 (`LWI40016041`, vorher `LWI40014900`), WMG-VO
2022 Art. 1 § 1 (`LWI40016042`, vorher `LWI40015156`), WMG-VO 2023 Art. 1 § 1 (`LWI40015733`), WMG-VO 2024 Art. 1
§ 1 (`LWI40016858`), WMG-VO 2025 Art. 1 § 1 (`LWI40017212`), WMG-VO 2026 Art. 1 § 1 (`LWI40017914`, siehe
`Mindeststandards.vo2026`). Für die Verordnungs-Köpfe mit Kundmachungsdatum: `LWI40011867`, `LWI40012351`,
`LWI40012358`, `LWI40013293`, `LWI40013789`, `LWI40014504`, `LWI40015161`, `LWI40015738`, `LWI40016625`,
`LWI40017218`, `LWI40017919`. Zusätzlich: WMG § 8 (`LWI40017903`; Fassung bis 31. Dezember 2025 `LWI40016850`, seit 1. Jänner 2018 mit dem Zusatz
„allenfalls auch rückwirkend“ `LWI40012415`, davor `LWI40004560` ohne ihn), WMG § 7 (`LWI40017902`; die Fassung
`LWI40016849` galt vom 1. März 2024 bis 31. Dezember 2025); ASVG § 293 (`NOR40270820` für 2024 bis 2026, `NOR40248135` für
den Richtsatz 2023, `NOR40216121` für 2020 bis 2022 und `NOR40190821` für 2017 bis 2019) und § 73 (`NOR40216116` bis 31. Mai
2025, `NOR40269463` seit 1. Juni 2025); Sozialhilfe-Grundsatzgesetz § 5 (`NOR40269821`; Fassungen `NOR40214604`,
`NOR40219804`, `NOR40244678`, `NOR40260607`) und § 10 (`NOR40269823`). Anschluss an `Mindeststandards` (WMG-VO 2026, Gliederung und
Konstellationen), `Hoechstsaetze` (Höchstsätze § 5 SH-GG) und `Existenzminimum` (Richtsatz 2025 und 2026).

Zitate (je Jahr der Betrag der Alleinstehenden, der Paare und der Minderjährigen; die übrigen Absätze sind aus demselben
Dokument ausgelesen und stehen im Modell, ihr Wortlaut ist nicht wiederholt):
* **WMG-VO 2017 Art. 1 § 1 Abs 1, 2 und 4:** „beträgt der Mindeststandard EUR 844,46.“ (Abs 1, volljährige Alleinstehende
  und Personen in Wohngemeinschaft); „[…] gemäß § 7 Abs. 2 Z 2 WMG leben, beträgt der Mindeststandard EUR 633,35.“ (Abs 2,
  Paare); „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der Mindeststandard EUR 228,00.“ (Abs 4)
* **WMG-VO 2018 (LGBl. Nr. 3/2018, nur Jänner 2018):** „beträgt der Mindeststandard EUR 863,04.“ (Abs 1);
  „[…] gemäß § 7 Abs. 2 Z 2 WMG leben, beträgt der Mindeststandard EUR 647,28.“ (Abs 2);
  „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der Mindeststandard EUR 233,02.“ (Abs 4)
* **WMG-VO (LGBl. Nr. 4/2018) Art. 1 § 1 und Art. 2:** „(Alleinstehende), beträgt der Mindeststandard EUR 863,04.“ (Abs 1);
  „[…] (Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 2 WMG) leben, beträgt der Mindeststandard EUR 647,28.“ (Abs 3);
  „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der Mindeststandard EUR 233,02.“ (Abs 12); „Diese
  Verordnung tritt mit 1. Februar 2018 in Kraft. Sie ist auf Sachverhalte anzuwenden, die sich nach dem 31. Jänner 2018
  ereignen.“
* **WMG-VO 2019 Art. 1 Abs 1, 3 und 12:** „(Alleinstehende), beträgt der Mindeststandard EUR 885,47.“; „[…] (Bedarfsgemeinschaft
  gemäß § 7 Abs. 2 Z 2 WMG) leben, beträgt der Mindeststandard EUR 664,10.“; „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3
  WMG beträgt der Mindeststandard EUR 239,08.“
* **WMG-VO 2020 Art. 1 § 1 (Fassung bis 21. April 2023):** „(Alleinstehende), beträgt der Mindeststandard EUR 917,35.“; Abs 3
  „[…] beträgt der Mindeststandard EUR 688,01.“ (Paare); „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der
  Mindeststandard EUR 247,68.“ In der heutigen Fassung: „(3) aufgehoben; Erkenntnis des Verfassungsgerichtshofes vom
  15.3.2023, Zl. G 270-275/2022-15, V 223-228/2022-15.“
* **WMG-VO 2021 Art. 1 § 1 (Fassung bis 21. April 2023):** „(Alleinstehende), beträgt der Mindeststandard EUR 949,46.“; Abs 3
  „[…] beträgt der Mindeststandard EUR 712,10.“; „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der
  Mindeststandard EUR 256,35.“
* **WMG-VO 2022 Art. 1 § 1 (Fassung bis 21. April 2023):** „(Alleinstehende), beträgt der Mindeststandard EUR 977,94.“; Abs 3
  „[…] beträgt der Mindeststandard EUR 733,46.“; „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der
  Mindeststandard EUR 264,04.“
* **WMG-VO 2023 Art. 1 § 1:** „(Alleinstehende), beträgt der Mindeststandard EUR 1.053,64.“; „[…] (Bedarfsgemeinschaft gemäß
  § 7 Abs. 2 Z 2 WMG) leben, beträgt der Mindeststandard EUR 790,23.“; „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG
  beträgt der Mindeststandard EUR 284,48.“
* **WMG-VO 2024 Art. 1 § 1:** „(Alleinstehende), beträgt der Mindeststandard EUR 1.155,84.“; „[…] (Bedarfsgemeinschaft gemäß
  § 7 Abs. 2 Z 2 WMG) leben, beträgt der Mindeststandard EUR 809,09.“; „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG
  beträgt der Mindeststandard EUR 312,08.“
* **WMG-VO 2025 Art. 1 § 1:** „(Alleinstehende), beträgt der Mindeststandard EUR 1.209,01.“; „[…] (Bedarfsgemeinschaft gemäß
  § 7 Abs. 2 Z 2 WMG) leben, beträgt der Mindeststandard EUR 846,31.“; „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG
  beträgt der Mindeststandard EUR 326,44.“
* **WMG-VO 2026 Art. 1 § 1:** siehe `Mindeststandards` (Abs 1 EUR 1.229,89, Abs 5 EUR 860,92, Abs 12 EUR 332,07).
* **§ 7 Abs 2 Z 1 WMG** (Fassung 2024 bis 2025, `LWI40016849`): „Volljährige Personen bilden jeweils eine eigene Bedarfsgemeinschaft, auch
  wenn sie mit anderen Personen in der Wohnung leben (Wohngemeinschaft), sofern nicht Z 2 oder 4 anzuwenden ist.“
* **ASVG § 293 Abs 1 lit a sublit bb** (Anmerkungen zur Betragsreihe, Fassungen 2017 bis 2026): „Anm. 2: für 2017: 889,84 € für
  2018: 909,42 € für 2019: 933,06 €“ (Fassung 2019), „Anm. 2: für 2020: 966,65 € für 2021: 1 000,48 € für 2022: 1 030,49 €“
  (Fassung 2022), im Text der Fassung ab 1. Jänner 2023 „bb) wenn die Voraussetzungen nach sublit. aa nicht zutreffen
  1 110,26 € (Anm. 2)“ (für 2023), „Anm. 2: für 2024: 1 217,96 € für 2025: 1 273,99 € für 2026: 1 308,39 €“ (heutige Fassung).
* **§ 5 Abs 2 Z 1 und 2 lit a SH-GG** (alle fünf gelesenen Fassungen gleich): „1. für eine alleinstehende oder alleinerziehende
  Person 100% 2. für in Haushaltsgemeinschaft lebende volljährige Personen a) pro leistungsberechtigter Person 70%“;
  Einleitung: „Die Summe der Geld- und Sachleistungen gemäß Abs. 1 darf die in Abs. 2 Z 1 bis 4 festgelegten Höchstsätze pro
  Person und Monat auf Basis des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende nicht übersteigen:“; dort auch: „Eine
  Haushaltsgemeinschaft bilden mehrere in einer Wohneinheit oder Wohngemeinschaft lebende Personen, soweit eine gänzliche oder
  teilweise gemeinsame Wirtschaftsführung nicht aufgrund besonderer Umstände ausgeschlossen werden kann.“
* **§ 10 Abs 2 SH-GG:** „Dieses Bundesgesetz tritt mit 1. Juni 2019 in Kraft. Ausführungsgesetze sind innerhalb von sieben Monaten
  nach Inkrafttreten dieses Bundesgesetzes zu erlassen und in Kraft zu setzen.“
* **§ 8 Abs 6 WMG** (heutige Fassung; siehe `Mindeststandards`): „Der Mindeststandard nach Abs. 2 Z 1 erhöht sich mit dem
  gleichen Prozentsatz wie der Ausgleichszulagenrichtsatz nach § 293 Abs. 1 lit. a sublit. bb ASVG. Die Beträge der
  Mindeststandards werden durch Verordnung der Landesregierung, allenfalls auch rückwirkend, kundgemacht.“ Die Fassung bis
  31. Jänner 2018 (§ 8 Abs 4) lautete nur: „Die Beträge der Mindeststandards werden durch Verordnung der Landesregierung
  kundgemacht.“
* **§ 73 Abs 1 ASVG** (Einbehalt für die Krankenversicherung der Pensionisten), Fassung bis 31. Mai 2025: „[…] in der Höhe von
  5,1%“; seit 1. Juni 2025: „[…] in der Höhe von 6%“ (je für Personen nach den §§ 8 Abs. 1 Z 1 lit. a, 572 Abs. 4 oder 600 Abs. 5).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Sozialhilfe-GrundsatzG §5" --gericht Vfgh` (5 Rechtssätze); `ris.py judikatur "WMG §7" --gericht
Lvwg` (143 Treffer, die ersten zehn sind Entscheidungstexte ohne Rechtssatz und nicht ausgewertet; zur Wohngemeinschaft kein
Rechtssatz gefunden).
* **VfGH G 270/2022 u. a.** (15. März 2023, `ECLI:AT:VFGH:2023:G270.2022`, Rechtssatz `JFR_20230315_22G00270_01`, VfSlg 20607),
  wörtlich: „Aufhebung des §8 Abs2 Z2 Wr MindestsicherungsG; Inkrafttreten der Aufhebung mit Ablauf des 31.12.2023.“ und „Aufhebung
  des §1 Abs3 der Verordnung der Wiener Landesregierung zum Wiener MindestsicherungsG 2020 idF LGBl für Wien 67/2019, des §1 Abs3
  der Verordnung der Wiener Landesregierung zum Wr MindestsicherungsG 2021 idF LGBl für Wien 8/2021, sowie des §1 Abs3 der
  Verordnung der Wiener Landesregierung zum Wr MindestsicherungsG für das Jahr 2022 idF LGBl für Wien 81/2021.“ Leitsatz: „kein
  Spielraum für Landesgesetzgeber, die im Grundsatzgesetz festgelegten Höchstsätze zu überschreiten“. Das Modell nimmt den Wortlaut
  der heutigen Fassung (Abs 3 der Jahre 2020 bis 2022 „aufgehoben“) und den kundgemachten Betrag der früheren Fassung als
  Parameter (`paarKundgemacht`); was die Aufhebung für Leistungen aus diesen Jahren bedeutet, ist nicht modelliert.

## Befunde

* **Alleinstehende: jedes Jahr mehr (`alleinstehend_streng_monoton`):** Der Mindeststandard der Alleinstehenden stieg 2017 bis
  2026 in jedem Jahr, ebenso der der Paare (`paar_streng_monoton`) und der Minderjährigen (`minderjaehrig_streng_monoton`). Von
  2017 bis 2026 stieg er von 844,46 auf 1 229,89 Euro (`aufwertung_gesamt`).
* **Aufwertung 2026 einen Prozentpunkt unter dem Richtsatz (`aufwertung_2026_unter_richtsatz`):** Von 2025 auf 2026 stieg der
  Mindeststandard der Alleinstehenden um 1,7 Prozent, der Ausgleichszulagenrichtsatz um 2,7 Prozent. Der Abzug für die
  Krankenversicherung beträgt in allen Jahren 2017 bis 2025 bis auf einen Cent 5,1 Prozent des Richtsatzes, 2026 sechs Prozent
  (`abzug_nahe_bei_satz`); die Sätze selbst stehen nicht im WMG (Rechenbefund, nicht Wortlaut). Der Einbehalt für die
  Krankenversicherung der Pensionisten nach § 73 Abs 1 ASVG war bis 31. Mai 2025 5,1 Prozent und ist seit 1. Juni 2025 sechs
  Prozent; die WMG-VO 2025 (kundgemacht am 24. Dezember 2024) rechnet das ganze Jahr 2025 mit 5,1 Prozent. **Spannung (Lesart
  offen):** § 8 Abs 6 Satz 1 WMG sagt, der Mindeststandard nach Abs 2 Z 1 erhöhe sich „mit dem gleichen Prozentsatz wie der
  Ausgleichszulagenrichtsatz“; 2017 bis 2025 trifft das bis auf ein Promille zu, 2026 nicht (1,7 gegen 2,7 Prozent). Ob der
  Abzug nach Abs 2 Z 1 vorgeht oder die Verordnung 2026 dem Satz 1 widerspricht, ist nicht entschieden (keine Rechtsprechung
  gelesen); das Modell stellt nur den Zahlenunterschied fest. **Issue #172, teilweise:** Der Wortlaut des Abs 2 Z 1 („100 vH des
  Ausgleichszulagenrichtsatzes nach § 293 Abs. 1 lit. a sublit. bb ASVG abzüglich des Betrages für die Krankenversicherung“,
  `LWI40017903`) legt den Mindeststandard selbst als Richtsatz abzüglich des Krankenversicherungsbetrags fest; 1 308,39 mal 0,94
  ergibt die 1 229,89 Euro der Verordnung 2026. Die Materialien zur Novelle (Initiativantrag LG-1492616-2025, Eingang 10. 11. 2025,
  Erläuterungen zu Art I Z 7, wien.gv.at/ma08/infodat/2025/lg-1492616-2025-lat.pdf) sprechen von dem Basiswert als „Netto-
  Ausgleichszulagenrichtsatz“: „Z 1: 100% des Netto-Ausgleichszulagenrichtsatzes (AZ) stehen weiterhin volljährigen Personen ab
  dem vollendeten 25. Lebensjahr, die alleine in einer Wohnung leben, zu.“ Das stützt, dass der Abzug Teil des Mindeststandards
  ist, entscheidet aber nicht, ob Abs 6 Satz 1 eine Fortschreibung des Nettobetrags oder des Bruttorichtsatzes meint. Weder in
  den Materialien noch im RIS (Lvwg, Abfrage „WMG §8“) ein Rechtssatz zu Abs 6 gefunden.
* **Wohngemeinschaft 2025 auf 2026: minus 29 Prozent (`wg_2026_unter_2025`, `wg_sinkt_nur_2026`):** Die Verordnungen
  2018 bis 2025 haben für die Wohngemeinschaft keine eigene Zeile (die Verordnung 2017 nennt sie in Abs 1 bei den
  Alleinstehenden).
  Nach dem Wortlaut des § 7 Abs 2 Z 1 WMG bildet jede volljährige Person in einer Wohngemeinschaft eine eigene Bedarfsgemeinschaft;
  **Issue #173, erster Teil beantwortet (Wortlaut; zweiter Teil, die Vereinbarkeit der Zeile mit § 5 Abs 2 SH-GG, bleibt offen):** § 8 Abs 2 Z 1 lit a WMG gibt den Mindeststandard „100 vH des Ausgleichszulagenrichtsatzes […]
  abzüglich des Betrages für die Krankenversicherung a) für volljährige Personen ab dem vollendeten 25. Lebensjahr, die in einer
  Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 1 leben (Alleinstehende)“ (gleichlautend in allen Fassungen vom 1. Februar 2018 bis
  31. Dezember 2025: `LWI40012415`, `LWI40012854`, `LWI40013897`, `LWI40014774`, `LWI40016392`, `LWI40016850`). Die
  Bedarfsgemeinschaft nach § 7 Abs 2 Z 1 ist genau die der Wohngemeinschaft („auch wenn sie mit anderen Personen in der Wohnung
  leben (Wohngemeinschaft)“, `LWI40016849`; ebenso schon die Fassung ab 1. Februar 2018, `LWI40012414`). Für Volljährige ab 25 in einer
  Wohngemeinschaft gilt daher 2018 bis 2025 die Zeile der Alleinstehenden; das Gesetz sagt es selbst, keine bloße Lesart. Ein
  Rechtssatz dazu wurde nicht gefunden und ist nicht nötig. Erst die Novelle zum 1. Jänner 2026 (`LWI40017903`) trennt: lit a gilt
  nur noch für Personen, „die alleine in der Wohnung leben“. 2026 gibt
  es für Personen ab 25 in einer Wohngemeinschaft eine eigene Zeile mit 70 Prozent. Sie ist die einzige Zeile, deren Betrag im
  Jahreswechsel sinkt (`monoton_ausser_wohngemeinschaft`, `wg_sinkt_nur_2026`). Zum Vergleich: Das
  Grundsatzgesetz zählt Personen in einer Wohngemeinschaft zur Haushaltsgemeinschaft (§ 5 Abs 2 SH-GG), mit 70 Prozent je
  leistungsberechtigter volljähriger Person als Höchstsatz; ein Zahlenvergleich, keine Aussage über die Zulässigkeit der Zeile 2018
  bis 2025.
* **Paare: 75 auf 70 Prozent im Jahr 2024 (`paar_promille_2023_2024`):** Der Betrag je Person im Paar stieg trotzdem von 790,23 auf
  809,09 Euro; der Anteil am Mindeststandard der Alleinstehenden sank von 75 auf 70 Prozent. Die WMG-VO 2023 enthält den
  75-Prozent-Betrag noch (`paar_2023_noch_75`), die Aufhebung des § 8 Abs 2 Z 2 WMG trat laut VfGH mit Ablauf des 31. Dezember 2023
  in Kraft.
* **Höchstsatz des Grundsatzgesetzes (`paar_ueber_hoechstsatz_2019_bis_2023`, `paar_2024_2025_nur_rundung`,
  `paar_2026_innerhalb`):** Der Paarbetrag lag 2019 bis 2023 (75 Prozent) um rund 7 Prozent über 70 Prozent des Mindeststandards der
  Alleinstehenden; 2024 und 2025 um 0,2 und 0,3 Cent (exakt gerechnet über, auf ganze Cent gerundet gleich); 2026 liegt er knapp
  darunter. Die Zeile der Dauerarbeitsunfähigen und Personen im Regelpensionsalter im Paar (75 Prozent) liegt in allen Jahren
  2019 bis 2026 darüber (`paar_dauerhaft_ueber_hoechstsatz`), ein Zahlenvergleich ohne Aussage über die Zulässigkeit (siehe
  `Sozialhilfe.wien_75_ueber_grundsatzhoechstsatz`).
* **Rundung (`prozentsaetze_bis_ein_cent`, `abweichungen_2025`):** Jeder Betrag liegt bis auf einen Cent beim Prozentsatz des
  Mindeststandards der Alleinstehenden; in 2018 bis 2024 genau (kaufmännisch gerundet), 2025 weichen drei Zeilen um einen Cent ab
  (ein Cent weniger bei den 50-Prozent-Zeilen, ein Cent mehr bei den Minderjährigen).
* **Rückwirkende Kundmachung (`rueckwirkend_jahre`):** Die Verordnungen für 2017, 2018, 2019 und 2021 sind erst nach Beginn des
  Jahres kundgemacht (2017 am 10. Oktober 2017); die für 2020 und 2022 bis 2026 vorher. § 8 Abs 6 WMG nennt das seit
  1. Februar 2018 ausdrücklich („allenfalls auch rückwirkend“); die Fassung zur Zeit der Kundmachung der Verordnung 2017
  (§ 8 Abs 4) hatte den Zusatz noch nicht (Zahlenbefund, keine Aussage über die Gültigkeit der Verordnung 2017).

**Annahmen:** (1) Die Konstellationen sind Parameter; die Zuordnung (`Konstellation`) folgt dem Wortlaut der Absätze, in
`Satz18` sind die zwölf Zeilen der Verordnungen ab 1. Februar 2018 getrennt. Die Wohngemeinschaft hat in den Verordnungen
2018 bis 2025 keine eigene Zeile; `wert` setzt für sie die Zeile der Alleinstehenden (§ 8 Abs 2 Z 1 lit a in Verbindung mit § 7 Abs 2 Z 1 WMG, siehe Befund, Issue #173, erster Teil). (2) Die Jahreswerte sind der Stand im Dezember des
Jahres (2018: Verordnung ab 1. Februar 2018). (3) Der Basiswert nach § 5 SH-GG (Netto-Ausgleichszulagenrichtsatz für
Alleinstehende) ist der Mindeststandard der Alleinstehenden desselben Jahres; ein eigener Wortlaut des Begriffs „Netto“ wurde
nicht gelesen. (4) Gerundet wird kaufmännisch auf ganze Cent (`rund`); weder WMG noch Verordnungen regeln die Rundung.

## Nicht modelliert

* Gliederung vor 2017 (WMG-VO 2016, `20000503`) und Jahre nach 2026: Die WMG-VO 2027 ist am 9. Dezember 2026 im RIS nicht
  kundgemacht (Titelsuche, Gesetzesliste „Mindestsicherung in Wien“ mit Fassung vom 2. Jänner 2027: nur die Verordnungen 2016 bis
  2026); nichts hochgerechnet.
* Wortlaut der Absätze 2 und 4 bis 11 je Jahr; die Grundbeträge zur Deckung des Wohnbedarfs, die Geringfügigkeitsgrenze (bis
  2020), der Zuschlag für den Behindertenpass (ab 2021), die Mietbeihilfenobergrenzen (§ 2) und die weiteren Paragraphen der
  Verordnungen; die Teilung des Absatzes 1 und 2 nach Pensionsalter und langer Arbeitsunfähigkeit (Grundbetrag lit b).
* Die Zeile der Dauerarbeitsunfähigen im Paar ist vor 2024 Abs 11 (nur auf Dauer arbeitsunfähig); Personen im Regelpensionsalter
  fielen vor 2024 unter Abs 3 mit demselben Betrag. Die Zeilen unter 25 „bei Eltern“ (Abs 4, 5) gleichen den Zeilen „Paar“ (Abs
  7, 9) im Betrag in allen Jahren (`eltern_wie_paar_unter25`), 2026 sind sie in Abs 10 und 11 zusammengefasst.
* Die Wirkung der Aufhebung durch den VfGH auf einzelne Leistungsfälle (Abs 3 der Jahre 2020 bis 2022, § 8 Abs 2 Z 2 WMG);
  Übergangsregeln des Grundsatzgesetzes (§ 10 Abs 3 SH-GG, Übergangszeitraum bis 1. Juni 2021) und was die Ausführungsfrist im
  Einzelnen für Wien bedeutet: `Stand` zeigt nur die Zeitpunkte.
* Der Kundmachungstag nach Verordnung ist als Parameter (`kundgemacht`) gelesen, nicht als Rechtswirkung (§ 8 Abs 6 WMG, vorher Abs 4 und 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WMG.Zeitreihe

open Mindeststandards

/-! ## Gliederung bis Jänner 2018 (WMG-VO 2017 und WMG-VO 2018) -/

/-- Die Mindeststandards der WMG-VO 2017 und der WMG-VO 2018 (LGBl. Nr. 3/2018, nur Jänner 2018) in Cent je Monat,
    in der Gliederung dieser Verordnungen: Abs 1 volljährige Alleinstehende, Personen in Wohngemeinschaft und
    Volljährige, die nur mit Personen nach § 7 Abs 2 Z 3 oder 4 WMG eine Bedarfsgemeinschaft bilden; Abs 2 Paare
    (Bedarfsgemeinschaft nach § 7 Abs 2 Z 2); Abs 3 Volljährige mit Anspruch auf Familienbeihilfe und bis 21 ohne
    Einkommen; Abs 4 Minderjährige. -/
structure Satz17 where
  /-- Abs 1. -/
  alleinWgBg : Nat
  /-- Abs 2. -/
  paar : Nat
  /-- Abs 3. -/
  unter21Familienbeihilfe : Nat
  /-- Abs 4. -/
  minderjaehrig : Nat
  deriving DecidableEq, Repr

/-- WMG-VO 2017 Art. 1 § 1 Abs 1 bis 4 (gilt für Sachverhalte nach dem 31. Dezember 2016): 844,46, 633,35, 422,23 und
    228,00 Euro. -/
def vo2017 : Satz17 := ⟨84446, 63335, 42223, 22800⟩

/-- WMG-VO 2018 (LGBl. Nr. 3/2018) Art. 1 § 1 Abs 1 bis 4, gültig im Jänner 2018: 863,04, 647,28, 431,52 und 233,02
    Euro. Ab 1. Februar 2018 gilt die Verordnung LGBl. Nr. 4/2018 (`vo2018`) in neuer Gliederung. -/
def vo2018Jaenner : Satz17 := ⟨86304, 64728, 43152, 23302⟩

/-- Zeilen der Konstellationen in der Gliederung bis Jänner 2018. Wohngemeinschaft und Alleinstehende stehen im
    selben Absatz (Abs 1); Zeilen, die es in dieser Gliederung nicht gibt, sind `none` (nicht „null Euro“): die vier Zeilen
    für unter 25 und die der Dauerarbeitsunfähigen im Paar (sie fallen in Abs 2 unter den Betrag des Paares; nur der
    Grundbetrag zur Deckung des Wohnbedarfs unterscheidet sich). -/
def Satz17.zeile (s : Satz17) : Konstellation → Option Nat
  | .alleinstehend => some s.alleinWgBg
  | .paar => some s.paar
  | .wohngemeinschaft => some s.alleinWgBg
  | .minderjaehrig => some s.minderjaehrig
  | _ => none

/-! ## Gliederung ab 1. Februar 2018 bis 2025 (zwölf Zeilen) -/

/-- Die Mindeststandards der Verordnungen ab 1. Februar 2018 (LGBl. Nr. 4/2018, WMG-VO 2019 bis WMG-VO 2025) in Cent je
    Monat, in der Gliederung der Absätze 1 bis 12: Abs 1 Alleinstehende ab 25; Abs 2 Alleinerziehende; Abs 3 Paare ab 25;
    Abs 4 und 5 unter 25 im Haushalt der Eltern (allein oder im Paar) mit und ohne Ausbildung; Abs 6 und 8 unter 25 allein
    mit und ohne Ausbildung; Abs 7 und 9 unter 25 im Paar mit und ohne Ausbildung; Abs 10 Dauerarbeitsunfähige allein;
    Abs 11 Dauerarbeitsunfähige im Paar; Abs 12 Minderjährige. -/
structure Satz18 where
  /-- Abs 1. -/
  alleinstehend : Nat
  /-- Abs 2. -/
  alleinerziehend : Nat
  /-- Abs 3: kundgemachter Betrag; für 2020 bis 2022 ist Abs 3 heute aufgehoben (VfGH). -/
  paarKundgemacht : Nat
  /-- Abs 4. -/
  u25ElternAusbildung : Nat
  /-- Abs 5. -/
  u25ElternOhne : Nat
  /-- Abs 6. -/
  u25AlleinAusbildung : Nat
  /-- Abs 7. -/
  u25PaarAusbildung : Nat
  /-- Abs 8. -/
  u25AlleinOhne : Nat
  /-- Abs 9. -/
  u25PaarOhne : Nat
  /-- Abs 10. -/
  dauerhaftAllein : Nat
  /-- Abs 11. -/
  dauerhaftPaar : Nat
  /-- Abs 12. -/
  minderjaehrig : Nat
  deriving DecidableEq, Repr

/-- WMG-VO (LGBl. Nr. 4/2018) Art. 1 § 1, Abs 1 bis 12, ab 1. Februar 2018: Alleinstehende 863,04 Euro. -/
def vo2018 : Satz18 := ⟨86304, 86304, 64728, 64728, 43152, 86304, 64728, 64728, 43152, 86304, 64728, 23302⟩

/-- WMG-VO 2019 Art. 1 Abs 1 bis 12: Alleinstehende 885,47 Euro. -/
def vo2019 : Satz18 := ⟨88547, 88547, 66410, 66410, 44274, 88547, 66410, 66410, 44274, 88547, 66410, 23908⟩

/-- WMG-VO 2020 Art. 1 § 1 Abs 1 bis 12: Alleinstehende 917,35 Euro (Abs 3 aus der Fassung vor dem 22. April 2023). -/
def vo2020 : Satz18 := ⟨91735, 91735, 68801, 68801, 45868, 91735, 68801, 68801, 45868, 91735, 68801, 24768⟩

/-- WMG-VO 2021 Art. 1 § 1 Abs 1 bis 12: Alleinstehende 949,46 Euro (Abs 3 aus der Fassung vor dem 22. April 2023). -/
def vo2021 : Satz18 := ⟨94946, 94946, 71210, 71210, 47473, 94946, 71210, 71210, 47473, 94946, 71210, 25635⟩

/-- WMG-VO 2022 Art. 1 § 1 Abs 1 bis 12: Alleinstehende 977,94 Euro (Abs 3 aus der Fassung vor dem 22. April 2023). -/
def vo2022 : Satz18 := ⟨97794, 97794, 73346, 73346, 48897, 97794, 73346, 73346, 48897, 97794, 73346, 26404⟩

/-- WMG-VO 2023 Art. 1 § 1 Abs 1 bis 12: Alleinstehende 1 053,64 Euro; Paare noch 790,23 Euro (75 Prozent). -/
def vo2023 : Satz18 :=
  ⟨105364, 105364, 79023, 79023, 52682, 105364, 79023, 79023, 52682, 105364, 79023, 28448⟩

/-- WMG-VO 2024 Art. 1 § 1 Abs 1 bis 12: Alleinstehende 1 155,84 Euro; Paare 809,09 Euro (70 Prozent), Personen unter
    25 und Dauerarbeitsunfähige im Paar weiter 75 Prozent. -/
def vo2024 : Satz18 :=
  ⟨115584, 115584, 80909, 86688, 57792, 115584, 86688, 86688, 57792, 115584, 86688, 31208⟩

/-- WMG-VO 2025 Art. 1 § 1 Abs 1 bis 12: Alleinstehende 1 209,01 Euro; Paare 846,31 Euro. -/
def vo2025 : Satz18 :=
  ⟨120901, 120901, 84631, 90676, 60450, 120901, 90676, 90676, 60450, 120901, 90676, 32644⟩

/-- Zeilen der Konstellationen in der Gliederung ab 1. Februar 2018. Die Wohngemeinschaft hat keine eigene Zeile
    (`none`); die Zuordnung für 2018 bis 2025 steht in `wert`. -/
def Satz18.zeile (s : Satz18) : Konstellation → Option Nat
  | .alleinstehend => some s.alleinstehend
  | .paar => some s.paarKundgemacht
  | .wohngemeinschaft => none
  | .paarDauerhaft => some s.dauerhaftPaar
  | .unter25AlleinAusbildung => some s.u25AlleinAusbildung
  | .unter25AlleinOhne => some s.u25AlleinOhne
  | .unter25GemeinschaftAusbildung => some s.u25PaarAusbildung
  | .unter25GemeinschaftOhne => some s.u25PaarOhne
  | .minderjaehrig => some s.minderjaehrig

/-- Die zwölf Beträge einer Verordnung in der Reihenfolge der Absätze 1 bis 12. -/
def Satz18.liste (s : Satz18) : List Nat :=
  [s.alleinstehend, s.alleinerziehend, s.paarKundgemacht, s.u25ElternAusbildung, s.u25ElternOhne,
   s.u25AlleinAusbildung, s.u25PaarAusbildung, s.u25AlleinOhne, s.u25PaarOhne, s.dauerhaftAllein,
   s.dauerhaftPaar, s.minderjaehrig]

/-- Prozentsätze (in Promille) der zwölf Zeilen vom Wert der Alleinstehenden, bei Paaren mit `paar` (750 bis 2023, 700
    ab 2024; § 8 Abs 2 WMG): 100, 100, `paar`, 75, 50, 100, 75, 75, 50, 100, 75 und 27 Prozent. -/
def promilleZeilen (paar : Nat) : List Nat :=
  [1000, 1000, paar, 750, 500, 1000, 750, 750, 500, 1000, 750, 270]

/-! ## Jahreswerte -/

/-- Die Verordnung ab 1. Februar 2018 bis 2025 nach Jahr (2018: Stand Dezember); sonst `none`. -/
def satz18 : Nat → Option Satz18
  | 2018 => some vo2018
  | 2019 => some vo2019
  | 2020 => some vo2020
  | 2021 => some vo2021
  | 2022 => some vo2022
  | 2023 => some vo2023
  | 2024 => some vo2024
  | 2025 => some vo2025
  | _ => none

/-- Die Verordnung 2017 (Gliederung bis Jänner 2018) nach Jahr; sonst `none`. -/
def satz17 : Nat → Option Satz17
  | 2017 => some vo2017
  | _ => none

/-- Mindeststandard einer Konstellation im Jahr `jahr` in Cent je Monat (Stand Dezember); `none`, wenn die Gliederung
    der Verordnung die Zeile nicht kennt oder für das Jahr keine Verordnung modelliert ist (nicht „null Euro“). 2026
    ist `Mindeststandards.vo2026`. Für 2018 bis 2025 ist die Wohngemeinschaft die Zeile der Alleinstehenden (§ 8 Abs 2 Z 1 lit a WMG: Alleinstehende sind
    Volljährige „in einer Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 1“, und diese umfasst die Wohngemeinschaft; die
    Verordnungen nennen die Wohngemeinschaft nicht). 2017 steht sie in Abs 1 der Verordnung. -/
def wert (jahr : Nat) (k : Konstellation) : Option Nat :=
  if jahr = 2026 then some (vo2026 k)
  else if 2018 ≤ jahr ∧ jahr ≤ 2025 ∧ k = .wohngemeinschaft then (satz18 jahr).map (·.alleinstehend)
  else match satz17 jahr with
    | some s => s.zeile k
    | none => match satz18 jahr with
      | some s => s.zeile k
      | none => none

/-- Die Jahre 2017 bis 2026. -/
def jahre : List Nat := [2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026]

/-- Aufeinanderfolgende Jahrespaare 2017/2018 bis 2025/2026. -/
def jahrespaare : List (Nat × Nat) :=
  [(2017, 2018), (2018, 2019), (2019, 2020), (2020, 2021), (2021, 2022), (2022, 2023), (2023, 2024),
   (2024, 2025), (2025, 2026)]

/-- Beispiele: 2019 bekommt eine Alleinstehende 885,47, ein Paar je 664,10 und ein Kind 239,08 Euro; 2026 sind es
    1 229,89, je 860,92 und 332,07 Euro; 2017 gibt es die Zeile für unter 25 noch nicht (`none`). -/
example :
    wert 2019 .alleinstehend = some 88547 ∧ wert 2019 .paar = some 66410 ∧ wert 2019 .minderjaehrig = some 23908 ∧
    wert 2026 .alleinstehend = some 122989 ∧ wert 2026 .paar = some 86092 ∧ wert 2026 .minderjaehrig = some 33207 ∧
    wert 2017 .unter25AlleinAusbildung = none := by
  decide

/-- Befund (ausgewiesen): Für 2026 liefert `wert` genau die Beträge der WMG-VO 2026 aus `Mindeststandards.vo2026`. -/
theorem wert_2026_ist_vo2026 : Konstellation.alle.all (fun k => wert 2026 k == some (vo2026 k)) = true := by
  decide

/-- Befund (ausgewiesen, folgt aus der Definition von `wert`): Zählt man die Zellen der Tabelle (zehn Jahre, neun
    Konstellationen), gibt es 85 Werte und 5 Lücken: 2017 hat nur vier Zeilen (Alleinstehende, Paar, Wohngemeinschaft,
    Minderjährige); ab 2018 sind alle neun Zeilen belegt, die Wohngemeinschaft 2018 bis 2025 nach `wert` (Wortlaut § 8 Abs 2 Z 1 lit a WMG). Ohne
    diese Zuordnung wären es 78 Werte und 12 Lücken. Lücken sind keine Nullwerte. -/
theorem luecken_und_werte :
    (jahre.map fun j => (Konstellation.alle.filter fun k => (wert j k).isSome).length) =
      [4, 9, 9, 9, 9, 9, 9, 9, 9, 9] := by
  decide

/-! ## Jahresaufwertung der Alleinstehenden -/

/-- Verhältnis zweier Beträge in ganzen Prozent, abgerundet: `b` im Verhältnis zu `a`. Ein Betrag, der um 2,6 Prozent
    steigt, hat das Verhältnis 102. -/
def verhaeltnisProzent (a b : Nat) : Nat := b * 100 / a

/-- Zuwachs von `a` auf `b` in ganzen Prozent, abgerundet (bei einem Rückgang 0). Ganzzahlig, ohne Gleitkomma. -/
def prozentPlus (a b : Nat) : Nat := verhaeltnisProzent a b - 100

/-- Zuwachs von `a` auf `b` in ganzen Promille, abgerundet (bei einem Rückgang 0). -/
def promillePlus (a b : Nat) : Nat := b * 1000 / a - 1000

/-- Die Reihe der Promille-Zuwächse einer Betragsreihe `f` über die Jahrespaare (`none`, wenn ein Wert fehlt). -/
def promilleReihe (f : Nat → Option Nat) : List (Option Nat) :=
  jahrespaare.map fun p =>
    match f p.1, f p.2 with
    | some a, some b => some (promillePlus a b)
    | _, _ => none

/-- Der Ausgleichszulagenrichtsatz nach § 293 Abs 1 lit a sublit bb ASVG (Pensionsberechtigte aus eigener
    Pensionsversicherung, nicht im gemeinsamen Haushalt) in Cent je Monat, aus den Anmerkungen des RIS: 889,84 (2017),
    909,42, 933,06, 966,65, 1 000,48, 1 030,49 (2022), 1 110,26 (2023, im Text der Fassung ab 1. Jänner 2023), 1 217,96,
    1 273,99 und 1 308,39 Euro (2026); `none` für andere Jahre. -/
def richtsatz : Nat → Option Nat
  | 2017 => some 88984
  | 2018 => some 90942
  | 2019 => some 93306
  | 2020 => some 96665
  | 2021 => some 100048
  | 2022 => some 103049
  | 2023 => some 111026
  | 2024 => some 121796
  | 2025 => some 127399
  | 2026 => some 130839
  | _ => none

/-- Die Alleinstehenden-Zeile als Betragsreihe. -/
def alleinstehend (j : Nat) : Option Nat := wert j .alleinstehend

/-- Beispiel: Von 2018 auf 2019 stieg der Mindeststandard der Alleinstehenden von 863,04 auf 885,47 Euro, das sind 2,59
    Prozent: ganzzahlig 2 Prozent und 25 Promille. -/
example : prozentPlus 86304 88547 = 2 ∧ promillePlus 86304 88547 = 25 := by decide

/-- Befund: Die Zuwächse der Alleinstehenden-Zeile 2017 bis 2026 in ganzen Promille: 22, 25, 36, 35, 29, 77, 96, 46 und 17
    (2018 bis 2026). Der Ausgleichszulagenrichtsatz stieg um 22, 25, 35, 34, 29, 77, 97, 46 und 27 Promille. -/
theorem aufwertung_promille :
    promilleReihe alleinstehend =
      [some 22, some 25, some 36, some 35, some 29, some 77, some 96, some 46, some 17] ∧
    promilleReihe richtsatz =
      [some 22, some 25, some 35, some 34, some 29, some 77, some 97, some 46, some 27] := by
  decide

/-- Befund: Zuwachs in ganzen Prozent 2018 bis 2026: 2, 2, 3, 3, 2, 7, 9, 4 und 1. -/
theorem aufwertung_prozent :
    jahrespaare.map (fun p => match alleinstehend p.1, alleinstehend p.2 with
      | some a, some b => some (prozentPlus a b)
      | _, _ => none) =
      [some 2, some 2, some 3, some 3, some 2, some 7, some 9, some 4, some 1] := by
  decide

/-- Befund: Von 2017 bis 2026 stieg der Mindeststandard der Alleinstehenden von 844,46 auf 1 229,89 Euro; das Verhältnis
    beträgt ganzzahlig 145 Prozent (also 45 Prozent mehr). -/
theorem aufwertung_gesamt :
    alleinstehend 2017 = some 84446 ∧ alleinstehend 2026 = some 122989 ∧ verhaeltnisProzent 84446 122989 = 145 := by
  decide

/-- Befund: Bis 2025 weicht die Aufwertung der Alleinstehenden-Zeile von der des Richtsatzes um höchstens ein Promille
    ab (2018 bis 2025), 2026 um zehn: 17 gegen 27 Promille. Der Mindeststandard wurde 2026 um 1,7 Prozent
    angehoben, der Richtsatz um 2,7 Prozent. § 8 Abs 6 Satz 1 WMG („erhöht sich mit dem gleichen Prozentsatz“) ist hier nicht
    mitbewiesen; ob der Abzug nach Abs 2 Z 1 vorgeht, ist offen (siehe Befund). -/
theorem aufwertung_2026_unter_richtsatz :
    promillePlus 120901 122989 = 17 ∧ promillePlus 127399 130839 = 27 ∧
    (jahrespaare.take 8).all (fun p =>
      match alleinstehend p.1, alleinstehend p.2, richtsatz p.1, richtsatz p.2 with
      | some a, some b, some r, some s => decide (promillePlus r s ≤ promillePlus a b + 1 ∧
          promillePlus a b ≤ promillePlus r s + 1)
      | _, _, _, _ => false) = true := by
  decide

/-! ## Monotonie über die Jahre -/

/-- Ist `b` mindestens so groß wie `a`? Fehlt ein Wert, gibt es nichts zu vergleichen (`true`). -/
def nichtSinkend (a b : Option Nat) : Bool :=
  match a, b with
  | some x, some y => decide (x ≤ y)
  | _, _ => true

/-- Ist `b` größer als `a`? Fehlt ein Wert, ist die Aussage nicht erfüllt (`false`). -/
def steigt (a b : Option Nat) : Bool :=
  match a, b with
  | some x, some y => decide (x < y)
  | _, _ => false

/-- Befund: Der Mindeststandard der Alleinstehenden steigt in jedem Jahr 2017 bis 2026 (streng). -/
theorem alleinstehend_streng_monoton :
    jahrespaare.all (fun p => steigt (wert p.1 .alleinstehend) (wert p.2 .alleinstehend)) = true := by
  decide

/-- Befund: Auch der Betrag je Person im Paar steigt in jedem Jahr (streng), obwohl der Prozentsatz 2024 von 75 auf 70
    sinkt. -/
theorem paar_streng_monoton :
    jahrespaare.all (fun p => steigt (wert p.1 .paar) (wert p.2 .paar)) = true := by
  decide

/-- Befund: Der Mindeststandard einer minderjährigen Person steigt in jedem Jahr (streng). -/
theorem minderjaehrig_streng_monoton :
    jahrespaare.all (fun p => steigt (wert p.1 .minderjaehrig) (wert p.2 .minderjaehrig)) = true := by
  decide

/-- Befund: Keine Zeile sinkt im Jahreswechsel, außer der Wohngemeinschaft: Für jede Konstellation außer der
    Wohngemeinschaft ist jeder Wert mindestens so groß wie der des Vorjahres, wo beide vorliegen. -/
theorem monoton_ausser_wohngemeinschaft :
    (Konstellation.alle.filter (fun k => k ≠ .wohngemeinschaft)).all (fun k =>
      jahrespaare.all (fun p => nichtSinkend (wert p.1 k) (wert p.2 k))) = true := by
  decide

/-- Nicht-Leerheit von `monoton_ausser_wohngemeinschaft`: In 67 Zellen-Paaren (Jahr, Folgejahr, Konstellation) liegen beide
    Werte vor, der Satz prüft also tatsächlich Vergleiche. -/
theorem monoton_nicht_leer :
    ((Konstellation.alle.filter (fun k => k ≠ .wohngemeinschaft)).map (fun k =>
      (jahrespaare.filter (fun p => (wert p.1 k).isSome ∧ (wert p.2 k).isSome)).length)).foldl (· + ·) 0 = 67 := by
  decide

/-- Befund (Zuordnung nach § 8 Abs 2 Z 1 lit a WMG, siehe `wert`): Die Wohngemeinschaft (Personen ab 25) bekommt 2026 weniger als 2025: 2025 die Zeile
    der Alleinstehenden (1 209,01 Euro), 2026 die eigene Zeile mit 860,92 Euro, im Verhältnis 71 Prozent; das sind 348,09 Euro
    weniger im Monat, obwohl die Alleinstehenden-Zeile um 1,7 Prozent stieg. Die Zeile 2025 folgt aus § 8 Abs 2 Z 1 lit a in Verbindung mit § 7 Abs 2 Z 1 WMG. -/
theorem wg_2026_unter_2025 :
    wert 2025 .wohngemeinschaft = some 120901 ∧ wert 2026 .wohngemeinschaft = some 86092 ∧
    verhaeltnisProzent 120901 86092 = 71 ∧ 120901 - 86092 = 34809 ∧
    steigt (wert 2025 .wohngemeinschaft) (wert 2026 .wohngemeinschaft) = false := by
  decide

/-- Befund (Zuordnung nach `wert`): Die Wohngemeinschaft sinkt nur im Jahreswechsel 2025 auf 2026; in allen anderen
    Jahrespaaren (2017/2018 bis 2024/2025) ist der Betrag mindestens so groß wie im Vorjahr. -/
theorem wg_sinkt_nur_2026 :
    (jahrespaare.filter fun p => !nichtSinkend (wert p.1 .wohngemeinschaft) (wert p.2 .wohngemeinschaft)) = [(2025, 2026)] := by
  decide

/-! ## Die Gliederung der Zeilen: Prozentsätze und Rundung -/

/-- Liegt `ist` höchstens einen Cent von `soll` entfernt? -/
def innerhalbEinemCent (ist soll : Nat) : Bool := decide (ist ≤ soll + 1 ∧ soll ≤ ist + 1)

/-- Befund: Jede der zwölf Zeilen jeder Verordnung 2018 bis 2025 liegt bis auf einen Cent beim Prozentsatz des § 8
    Abs 2 WMG vom Wert der Alleinstehenden (Paar 75 Prozent bis 2023, 70 Prozent ab 2024). -/
theorem prozentsaetze_bis_ein_cent :
    ([vo2018, vo2019, vo2020, vo2021, vo2022, vo2023].all fun s =>
      (s.liste.zip (promilleZeilen 750)).all fun p => innerhalbEinemCent p.1 (rund s.alleinstehend p.2)) = true ∧
    ([vo2024, vo2025].all fun s =>
      (s.liste.zip (promilleZeilen 700)).all fun p => innerhalbEinemCent p.1 (rund s.alleinstehend p.2)) = true := by
  decide

/-- Befund: Von 2018 bis 2024 stimmt jede Zeile genau mit dem kaufmännisch gerundeten Prozentsatz überein. -/
theorem prozentsaetze_genau_bis_2024 :
    ([vo2018, vo2019, vo2020, vo2021, vo2022, vo2023].all fun s =>
      s.liste == (promilleZeilen 750).map (rund s.alleinstehend)) = true ∧
    vo2024.liste == (promilleZeilen 700).map (rund vo2024.alleinstehend) := by
  decide

/-- Befund: 2025 weichen drei Zeilen um einen Cent vom gerundeten Prozentsatz ab: die beiden 50-Prozent-Zeilen (Abs 5 und
    9) um einen Cent nach unten (604,50 statt 604,51 Euro), die Minderjährigen (Abs 12) um einen Cent nach oben (326,44
    statt 326,43 Euro). Die übrigen neun Zeilen stimmen. -/
theorem abweichungen_2025 :
    vo2025.u25ElternOhne + 1 = rund vo2025.alleinstehend 500 ∧ vo2025.u25PaarOhne + 1 = rund vo2025.alleinstehend 500 ∧
    vo2025.minderjaehrig = rund vo2025.alleinstehend 270 + 1 ∧
    (vo2025.liste.zip ((promilleZeilen 700).map (rund vo2025.alleinstehend))).filter (fun p => p.1 ≠ p.2) =
      [(60450, 60451), (60450, 60451), (32644, 32643)] := by
  decide

/-- Befund: Die Zeilen unter 25 im Haushalt der Eltern (Abs 4, 5) haben in jedem Jahr 2018 bis 2025 denselben Betrag wie
    die Zeilen „unter 25 im Paar“ (Abs 7, 9). -/
theorem eltern_wie_paar_unter25 :
    [vo2018, vo2019, vo2020, vo2021, vo2022, vo2023, vo2024, vo2025].all
      (fun s => s.u25ElternAusbildung == s.u25PaarAusbildung && s.u25ElternOhne == s.u25PaarOhne) = true := by
  decide

/-- Befund: Die Gliederung 2017 und Jänner 2018 hat Prozentsätze 100 (Abs 1), 75 (Abs 2), 50 (Abs 3, bis 21 mit
    Familienbeihilfe) und 27 Prozent (Abs 4); jeder Betrag stimmt genau mit dem kaufmännisch gerundeten Anteil überein. -/
theorem prozentsaetze_2017 :
    [vo2017, vo2018Jaenner].all (fun s =>
      s.paar == rund s.alleinWgBg 750 && s.unter21Familienbeihilfe == rund s.alleinWgBg 500 &&
        s.minderjaehrig == rund s.alleinWgBg 270) = true := by
  decide

/-- Befund: Der Wechsel der Gliederung am 1. Februar 2018 ändert die Beträge der drei vergleichbaren Zeilen nicht:
    Alleinstehende 863,04, Paar 647,28 und Minderjährige 233,02 Euro stehen in der Verordnung für Jänner 2018 und in der
    ab Februar 2018 gleich. -/
theorem jaenner_wie_februar_2018 :
    vo2018Jaenner.alleinWgBg = vo2018.alleinstehend ∧ vo2018Jaenner.paar = vo2018.paarKundgemacht ∧
    vo2018Jaenner.minderjaehrig = vo2018.minderjaehrig := by
  decide

/-- Befund: Paare bekommen bis 2023 75, ab 2024 70 Prozent des Betrags der Alleinstehenden; der Betrag je Person stieg von
    790,23 auf 809,09 Euro (kaufmännisch gerundete Anteile von 1 053,64 und 1 155,84 Euro). -/
theorem paar_promille_2023_2024 :
    wert 2023 .paar = some (rund 105364 750) ∧ wert 2024 .paar = some (rund 115584 700) ∧
    steigt (wert 2023 .paar) (wert 2024 .paar) = true := by
  decide

/-- Befund: Die WMG-VO 2023 enthält für Paare noch 75 Prozent (790,23 Euro, nicht aufgehoben; die Aufhebungen des VfGH
    betreffen Abs 3 der Verordnungen 2020 bis 2022). -/
theorem paar_2023_noch_75 : wert 2023 .paar = some (rund 105364 750) ∧ rund 105364 750 = 79023 := by decide

/-- Befund: Die Zeilen der Dauerarbeitsunfähigen im Paar haben seit 2018 75 Prozent; ab 2024 liegt der Paarbetrag mit 70
    Prozent darunter (2023 noch gleich). -/
theorem paar_dauerhaft_vs_paar :
    ([vo2018, vo2019, vo2020, vo2021, vo2022, vo2023].all fun s => s.dauerhaftPaar == s.paarKundgemacht) = true ∧
    ([vo2024, vo2025].all fun s => decide (s.paarKundgemacht < s.dauerhaftPaar)) = true := by
  decide

/-! ## Vergleich mit dem Ausgleichszulagenrichtsatz -/

/-- Der Abzug für die Krankenversicherung im Mindeststandard der Alleinstehenden (§ 8 Abs 2 Z 1 WMG: „abzüglich des Betrages
    für die Krankenversicherung“), als Unterschied zwischen Richtsatz und Mindeststandard in Cent. Der Betrag steht nicht im
    WMG; er ist hier aus den beiden gelesenen Beträgen abgeleitet. -/
def kvAbzug (j : Nat) : Option Nat :=
  match richtsatz j, alleinstehend j with
  | some r, some a => some (r - a)
  | _, _ => none

/-- Der Beitragssatz in Promille, dem der Abzug entspricht: 51 für 2017 bis 2025, 60 für 2026 (Rechenbefund, nicht im
    Gesetzestext der WMG-Verordnungen gelesen). Zum Vergleich der Satz des § 73 Abs 1 ASVG: 5,1 Prozent bis 31. Mai 2025, seit
    1. Juni 2025 sechs Prozent; die WMG-VO 2025 rechnet das ganze Jahr mit 5,1 Prozent. -/
def kvPromille (j : Nat) : Nat := if j = 2026 then 60 else 51

/-- Befund (Rechnung): Der Mindeststandard der Alleinstehenden ist in jedem Jahr der Richtsatz abzüglich des Abzugs, der
    bis auf einen Cent 5,1 Prozent (2017 bis 2025) bzw. 6 Prozent (2026) des Richtsatzes beträgt. Die Abzüge: 45,38; 46,38;
    47,59; 49,30; 51,02; 52,55; 56,62; 62,12; 64,98 und 78,50 Euro. -/
theorem abzug_nahe_bei_satz :
    jahre.map kvAbzug =
      [some 4538, some 4638, some 4759, some 4930, some 5102, some 5255, some 5662, some 6212, some 6498, some 7850] ∧
    (jahre.all fun j =>
      match richtsatz j, kvAbzug j with
      | some r, some d => decide (r * kvPromille j < d * 1000 + 1000 ∧ d * 1000 < r * kvPromille j + 1000)
      | _, _ => false) = true := by
  decide

/-- Der Richtsatz 2025 und 2026 ist derselbe Betrag wie in `EO.Existenzminimum` (ausgewiesen). -/
theorem richtsatz_wie_existenzminimum :
    richtsatz 2025 = some EO.Existenzminimum.richtsatz2025 ∧ richtsatz 2026 = some EO.Existenzminimum.richtsatz2026 := by
  decide

/-- Befund: Der Richtsatz steigt in jedem Jahr 2017 bis 2026, ebenso der Mindeststandard der Alleinstehenden; der Abstand
    (der Abzug für die Krankenversicherung) wächst von 45,38 auf 78,50 Euro und sprang 2026 um 13,52 Euro. -/
theorem richtsatz_streng_monoton :
    jahrespaare.all (fun p => steigt (richtsatz p.1) (richtsatz p.2)) = true ∧
    kvAbzug 2026 = some 7850 ∧ kvAbzug 2025 = some 6498 := by
  decide

/-! ## Vergleich mit den Höchstsätzen des Sozialhilfe-Grundsatzgesetzes -/

/-- Zeitpunkt der Jahre gegenüber dem Sozialhilfe-Grundsatzgesetz (§ 10 Abs 2 SH-GG): bis 2018 gab es das Grundsatzgesetz
    nicht, 2019 trat es am 1. Juni in Kraft, die Frist für die Ausführungsgesetze (sieben Monate) endete mit
    1. Jänner 2020, ab 2020 ist sie abgelaufen. -/
inductive Stand where
  | vorGrundsatzgesetz
  | ausfuehrungsfrist
  | ausfuehrungsfristAbgelaufen
  deriving DecidableEq, Repr

/-- Stand des Jahres `jahr` gegenüber dem Grundsatzgesetz. -/
def stand (jahr : Nat) : Stand :=
  if jahr < 2019 then .vorGrundsatzgesetz else if jahr = 2019 then .ausfuehrungsfrist else .ausfuehrungsfristAbgelaufen

/-- Der Höchstsatz je Person für volljährige Personen in Haushaltsgemeinschaft in Promille: 70 Prozent (§ 5 Abs 2 Z 2 lit a
    SH-GG), aus `SHGG.Hoechstsaetze.promilleErwachsene` (140 Prozent für zwei Personen, je 70). -/
def hoechstPaarPromille : Nat := SHGG.Hoechstsaetze.promilleErwachsene 2 / 2

/-- Liegt der Betrag `ms` über dem Anteil `promille` des Basiswerts `basis`, exakt gerechnet (ohne Rundung des Höchstsatzes)? -/
def ueberExakt (ms basis promille : Nat) : Bool := decide (basis * promille < ms * 1000)

/-- Liegt der Betrag `ms` über dem auf ganze Cent kaufmännisch gerundeten Anteil `promille` des Basiswerts `basis`? -/
def ueberGerundet (ms basis promille : Nat) : Bool := decide (rund basis promille < ms)

/-- Liegt die Zeile `k` im Jahr `j` über dem Höchstsatz von `promille` des Netto-Ausgleichszulagenrichtsatzes? Basiswert ist
    der Mindeststandard der Alleinstehenden desselben Jahres; `gerundet` wählt die Rundung des Höchstsatzes. `none`, wenn es
    das Grundsatzgesetz noch nicht gab (`Stand.vorGrundsatzgesetz`) oder ein Wert fehlt: kein „nein“. -/
def ueberHoechstsatz (gerundet : Bool) (k : Konstellation) (promille j : Nat) : Option Bool :=
  if stand j = .vorGrundsatzgesetz then none
  else match alleinstehend j, wert j k with
    | some basis, some ms => some (if gerundet then ueberGerundet ms basis promille else ueberExakt ms basis promille)
    | _, _ => none

/-- Befund (ausgewiesen): Der Basiswert ist der Betrag der Alleinstehenden; sie liegen nie über 100 Prozent. -/
theorem alleinstehend_nie_ueber_100 :
    (jahre.all fun j => ueberHoechstsatz false .alleinstehend 1000 j != some true) = true := by
  decide

/-- Befund (ausgewiesen, folgt aus der Definition von `stand`): Bis 2018 gibt es keinen Vergleich (Grundsatzgesetz seit
    1. Juni 2019): `none`; 2019 liegt die Frist für die Ausführungsgesetze, ab 2020 ist sie abgelaufen. -/
theorem stand_der_jahre :
    stand 2018 = .vorGrundsatzgesetz ∧ stand 2019 = .ausfuehrungsfrist ∧ stand 2020 = .ausfuehrungsfristAbgelaufen ∧
    ueberHoechstsatz true .paar hoechstPaarPromille 2018 = none ∧
    ueberHoechstsatz true .paar hoechstPaarPromille 2019 = some true := by
  decide

/-- Befund: Der 70-Prozent-Satz kommt aus `SHGG.Hoechstsaetze` (ausgewiesen). -/
theorem hoechst_paar_70 : hoechstPaarPromille = 700 := by decide

/-- Befund: In den Jahren 2019 bis 2023 lag der Mindeststandard der Paare je Person über dem Höchstsatz von 70 Prozent
    (75 Prozent), gerundet wie exakt. -/
theorem paar_ueber_hoechstsatz_2019_bis_2023 :
    [2019, 2020, 2021, 2022, 2023].all (fun j =>
      ueberHoechstsatz true .paar hoechstPaarPromille j == some true &&
      ueberHoechstsatz false .paar hoechstPaarPromille j == some true) = true := by
  decide

/-- Befund: 2024 und 2025 liegen die Paarbeträge (809,09 und 846,31 Euro) nur wegen der Rundung nicht darüber: exakt
    gerechnet liegen sie um 0,2 und 0,3 Cent über 70 Prozent (809,088 und 846,307 Euro), auf ganze Cent gerundet gleich. -/
theorem paar_2024_2025_nur_rundung :
    [2024, 2025].all (fun j =>
      ueberHoechstsatz true .paar hoechstPaarPromille j == some false &&
      ueberHoechstsatz false .paar hoechstPaarPromille j == some true) = true := by
  decide

/-- Befund: 2026 liegt der Paarbetrag (860,92 Euro) auch exakt gerechnet unter 70 Prozent von 1 229,89 Euro (860,923). -/
theorem paar_2026_innerhalb :
    ueberHoechstsatz true .paar hoechstPaarPromille 2026 = some false ∧
    ueberHoechstsatz false .paar hoechstPaarPromille 2026 = some false := by
  decide

/-- Befund: Die Zeile der Dauerarbeitsunfähigen und Personen im Regelpensionsalter im Paar (75 Prozent) liegt in jedem Jahr
    2019 bis 2026 über 70 Prozent, gerundet wie exakt. Zahlenvergleich ohne Aussage über die Zulässigkeit (siehe
    `Sozialhilfe.wien_75_ueber_grundsatzhoechstsatz`). -/
theorem paar_dauerhaft_ueber_hoechstsatz :
    [2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].all (fun j =>
      ueberHoechstsatz true .paarDauerhaft hoechstPaarPromille j == some true &&
      ueberHoechstsatz false .paarDauerhaft hoechstPaarPromille j == some true) = true := by
  decide

/-- Grenze beidseitig (2026, gerundet): Der letzte Betrag, der noch nicht über dem Höchstsatz liegt, ist 860,92 Euro (70
    Prozent von 1 229,89 Euro, gerundet), 860,93 Euro liegt darüber. Exakt gerechnet gilt dasselbe. -/
theorem grenze_2026 :
    ueberGerundet 86092 122989 700 = false ∧ ueberGerundet 86093 122989 700 = true ∧
    ueberExakt 86092 122989 700 = false ∧ ueberExakt 86093 122989 700 = true := by
  decide

/-- Grenze beidseitig (2024): Gerundet ist 809,09 Euro der letzte Betrag innerhalb, 809,10 Euro der erste darüber; exakt
    gerechnet (809,088) liegt schon 809,09 Euro darüber, 809,08 Euro nicht. -/
theorem grenze_2024 :
    ueberGerundet 80909 115584 700 = false ∧ ueberGerundet 80910 115584 700 = true ∧
    ueberExakt 80908 115584 700 = false ∧ ueberExakt 80909 115584 700 = true := by
  decide

/-! ## Kundmachung -/

/-- Das Kundmachungsdatum der Verordnung für das Jahr (JJJJMMTT; im RIS-Kopf der Verordnung angegeben): 10. Oktober 2017,
    6. Februar 2018 (für beide Verordnungen 2018), 5. Februar 2019, 18. Dezember 2019, 2. Februar 2021, 22. Dezember 2021,
    20. Dezember 2022, 29. Dezember 2023, 24. Dezember 2024 und 28. Dezember 2025; `none` sonst. -/
def kundgemacht : Nat → Option Nat
  | 2017 => some 20171010
  | 2018 => some 20180206
  | 2019 => some 20190205
  | 2020 => some 20191218
  | 2021 => some 20210202
  | 2022 => some 20211222
  | 2023 => some 20221220
  | 2024 => some 20231229
  | 2025 => some 20241224
  | 2026 => some 20251228
  | _ => none

/-- Wurde die Verordnung erst nach Beginn des Jahres kundgemacht (§ 8 Abs 6 WMG: „allenfalls auch rückwirkend“)? Kundmachung
    am 1. Jänner selbst ist nicht rückwirkend. -/
def rueckwirkendAm (jahr tag : Nat) : Bool := decide (jahr * 10000 + 101 < tag)

/-- Wurde die Verordnung des Jahres rückwirkend kundgemacht? `none`, wenn kein Kundmachungsdatum modelliert ist. -/
def rueckwirkend (jahr : Nat) : Option Bool := (kundgemacht jahr).map (rueckwirkendAm jahr)

/-- Befund: Rückwirkend kundgemacht sind die Verordnungen für 2017, 2018, 2019 und 2021; rechtzeitig (vor dem Jahr) die für
    2020, 2022, 2023, 2024, 2025 und 2026. -/
theorem rueckwirkend_jahre :
    jahre.map rueckwirkend =
      [some true, some true, some true, some false, some true, some false, some false, some false, some false,
       some false] := by
  decide

/-- Grenze beidseitig: Kundmachung am 1. Jänner 2019 ist noch nicht rückwirkend, am 2. Jänner 2019 schon. -/
theorem rueckwirkend_grenze :
    rueckwirkendAm 2019 20190101 = false ∧ rueckwirkendAm 2019 20190102 = true ∧
    rueckwirkendAm 2019 20181231 = false := by
  decide

end AustrianLawLean.WMG.Zeitreihe
