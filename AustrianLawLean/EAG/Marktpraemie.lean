import AustrianLawLean.Grundlagen.Datum

/-!
# Marktprämie nach dem Erneuerbaren-Ausbau-Gesetz (§§ 5, 9 bis 16 EAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, zuletzt
geändert durch BGBl. I Nr. 47/2026, Gesetzesnummer 20011619): § 5 (`NOR40242352`), § 9 (`NOR40236661`), § 10 (`NOR40249496`),
§ 11 (`NOR40249497`), § 12 (`NOR40242316`), § 13 (`NOR40236665`), § 14 (`NOR40242317`), § 15 (`NOR40236667`), § 16 (`NOR40236668`);
alle seit 2022 unverändert (§ 5 seit 15. Februar 2022). Für diese Bestimmungen ist im RIS keine spätere Fassung kundgemacht (Liste der
Bestimmungen mit `--datum 2027-01-01` und `--datum 2030-01-01`: dieselben Dokumentnummern).

Zitate:
* **§ 9 Abs 2 EAG:** „Die Marktprämie ist darauf gerichtet, die Differenz zwischen den Produktionskosten von Strom aus erneuerbaren
  Quellen und dem durchschnittlichen Marktpreis für Strom gemäß § 12 und § 13 für eine bestimmte Dauer ganz oder teilweise auszugleichen.
  Sie wird als Zuschuss für vermarkteten und tatsächlich in das öffentliche Elektrizitätsnetz eingespeisten Strom aus erneuerbaren
  Quellen gewährt, für den Herkunftsnachweise ausgestellt wurden.“
* **§ 10 Abs 1 EAG (Auszug):** „Durch Marktprämie förderfähig ist die Erzeugung von Strom aus 1. a) neu errichteten und erweiterten
  Wasserkraftanlagen mit einer Engpassleistung bis 25 MW (nach Erweiterung) sowie neu errichteten und erweiterten Wasserkraftanlagen mit
  einer Engpassleistung über 25 MW (nach Erweiterung) für die ersten 25 MW [...] 2. neu errichteten Windkraftanlagen sowie Erweiterungen
  von Windkraftanlagen. 3. neu errichteten Photovoltaikanlagen mit einer Engpassleistung von mehr als 10 kW peak sowie Erweiterungen von
  Photovoltaikanlagen um eine Engpassleistung von mehr als 10 kW peak . 4. neu errichteten und repowerten Anlagen auf Basis von Biomasse
  mit einer Engpassleistung bis 5 MW el (nach dem Repowering) sowie neu errichteten und repowerten Anlagen auf Basis von Biomasse mit
  einer Engpassleistung über 5 MW el (nach dem Repowering) für die ersten 5 MW el , wenn die Anlage a) einen Brennstoffnutzungsgrad von
  mindestens 60% erreicht, b) dem Stand der Technik entsprechende Maßnahmen zur Vermeidung von Feinstaub aufweist, c) über einen dem
  Stand der Technik entsprechenden Wärmezähler verfügt und d) über ein Konzept der Rohstoffversorgung zumindest für die ersten fünf
  Betriebsjahre verfügt. 5. neu errichteten Anlagen auf Basis von Biogas mit einer Engpassleistung bis 250 kW el , wenn die Anlage a)
  einen Brennstoffnutzungsgrad von über 65% erreicht, b) ausschließlich Biomasse in Form von biologisch abbaubaren Abfällen und
  Reststoffen, wovon mindestens 30% auf Wirtschaftsdünger und maximal 30% auf Zwischenfrüchte und Restgrünland entfallen, als Brennstoff
  einsetzt, c) mehr als 10 km vom nächsten Anschlusspunkt an das Gasnetz entfernt ist, d) über einen dem Stand der Technik
  entsprechenden Wärmezähler verfügt und e) über ein Konzept der Rohstoffversorgung zumindest für die ersten fünf Betriebsjahre
  verfügt.“
* **§ 10 Abs 2 EAG:** „Eine Förderung durch Marktprämie wird dem Betreiber einer Anlage nur gewährt, wenn die Anlage gemäß Abs. 1 an das
  österreichische öffentliche Elektrizitätsnetz angeschlossen, nach Maßgabe der technischen und organisatorischen Regeln gemäß § 22 des
  Energie-Control-Gesetzes ferngesteuert regelbar und mit einem Lastprofilzähler oder unterhalb der Grenze des § 17 Abs. 2 ElWOG 2010 mit
  einem intelligenten Messgerät gemäß § 7 Abs. 1 Z 31 ElWOG 2010 ausgestattet ist.“
* **§ 10 Abs 6 EAG:** „Eine Förderung durch Marktprämie ist ausgeschlossen, wenn sie keinen Anreizeffekt nach den beihilferechtlichen
  Regelungen der Europäischen Union hat oder die Gewährung einer Förderung gegen andere Vorgaben des unionsrechtlichen Beihilferechts
  verstoßen würde.“
* **§ 11 Abs 1 EAG:** „Die Höhe der Marktprämie ist in Cent pro kWh anzugeben und bestimmt sich aus der Differenz zwischen dem jeweils im
  Rahmen einer Ausschreibung ermittelten oder mit Verordnung zum Zeitpunkt der Antragstellung festgelegten anzulegenden Wert in Cent
  pro kWh und dem jeweiligen Referenzmarktwert oder Referenzmarktpreis in Cent pro kWh.“
* **§ 11 Abs 2 EAG:** „Für Anlagen auf Basis von Biomasse und Biogas wird die Marktprämie für die in einem Kalenderjahr ins öffentliche
  Elektrizitätsnetz eingespeiste Strommenge auf Basis des Referenzmarktpreises gemäß § 12 desselben Kalenderjahres gewährt.“
* **§ 11 Abs 3 EAG:** „Für Windkraftanlagen, Wasserkraftanlagen und Photovoltaikanlagen wird die Marktprämie für die in einem Monat ins
  öffentliche Elektrizitätsnetz eingespeiste Strommenge auf Basis des Referenzmarktwertes gemäß § 13 desselben Monats gewährt, es sei
  denn, es kommt Abs. 3a zur Anwendung.“
* **§ 11 Abs 3a EAG:** „Für Windkraftanlagen und Wasserkraftanlagen, die einen Zuschlag im Rahmen einer gemeinsamen Ausschreibung gemäß
  § 44a erhalten haben, wird die Marktprämie für die in einem Monat ins öffentliche Elektrizitätsnetz eingespeiste Strommenge auf Basis
  des Referenzmarktpreises gemäß § 12 desselben Monats gewährt.“
* **§ 11 Abs 4 EAG:** „Die Berechnung der Marktprämie erfolgt entsprechend der von der Anlage erzeugten und in das öffentliche
  Elektrizitätsnetz eingespeisten Strommenge, soweit bei der Erzeugung die jeweils im Fördervertrag vereinbarte Engpassleistung nicht
  überschritten wurde. Im Fall von Überschreitungen der Engpassleistung sind die aus der Leistungsüberschreitung resultierenden
  Erzeugungsmengen in der Berechnung der Marktprämie nicht zu berücksichtigen. Die Abrechnung erfolgt auf Basis der Differenz zwischen
  den gemessenen Viertelstundenwerten und der Engpassleistung.“
* **§ 11 Abs 5 EAG:** „Ergibt sich bei der Berechnung gemäß Abs. 1 bis 4 ein Wert kleiner null, wird die Marktprämie für Windkraftanlagen
  mit einer Engpassleistung unter 20 MW, Wasserkraftanlagen mit einer Engpassleistung unter 20 MW, Photovoltaikanlagen mit einer
  Engpassleistung unter 5 MW sowie Anlagen auf Basis von Biomasse und Biogas mit null festgesetzt.“
* **§ 11 Abs 6 EAG:** „Windkraftanlagen mit einer Engpassleistung ab 20 MW, Wasserkraftanlagen mit einer Engpassleistung ab 20 MW und
  Photovoltaikanlagen mit einer Engpassleistung ab 5 MW haben, sofern der Referenzmarktwert bzw. der Referenzmarktpreis den anzulegenden
  Wert um mehr als 40% übersteigt, 66% des übersteigenden Teils der EAG-Förderabwicklungsstelle rückzuvergüten. Der an die
  EAG-Förderabwicklungsstelle zu leistende Betrag ist bei Auszahlung der Marktprämie gemäß § 14 in Abzug zu bringen.“
* **§ 11 Abs 7 EAG:** „Im anzulegenden Wert ist die Umsatzsteuer nicht enthalten.“
* **§ 12 Abs 2 Satz 1 EAG:** „Der Referenzmarktpreis in Cent pro kWh ermittelt sich aus dem arithmetischen Mittelwert aller Stundenpreise
  gemäß Abs. 1 eines Kalenderjahres.“
* **§ 13 Abs 3 EAG:** „Für jede Stunde eines Monats wird zunächst der Preis gemäß Abs. 1 mit der Menge des in dieser Stunde aus einer
  Technologie gemäß Abs. 2 erzeugten Stroms multipliziert. Die Summe dieser Berechnungen wird sodann durch die Menge des im gesamten
  Monat erzeugten Stroms aus dieser Technologie dividiert.“
* **§ 14 Abs 2 Satz 2 EAG:** „Die Differenz zwischen der Akontierung und der tatsächlich auszubezahlenden Marktprämie ist von der
  EAG-Förderabwicklungsstelle mittels Aufrechnung, Rückforderung oder zusätzlicher Erstattung für ein Kalenderjahr bis zum Ende des
  ersten Quartals des Folgejahres auszugleichen.“
* **§ 15 Abs 1 EAG:** „Wenn der Stundenpreis in der einheitlichen Day-Ahead-Marktkopplung für das Marktgebiet Österreich bzw. bei
  Nichtverfügbarkeit der einheitlichen Day-Ahead-Marktkopplung der ersatzweise veröffentlichte Stundenpreis desjenigen nominierten
  Strommarktbetreibers, der im vorangegangenen Kalenderjahr den höchsten Handelsumsatz in der für Österreich relevanten Gebotszone
  aufgewiesen hat, in mindestens sechs aufeinanderfolgenden Stunden negativ ist, verringert sich die Marktprämie für den gesamten
  Zeitraum, in dem der Stundenpreis negativ ist, auf null.“
* **§ 15 Abs 2 EAG:** „Abs. 1 gilt nicht, wenn ein durch die Regulierungsbehörde anerkannter und durch die in Österreich nominierten
  Strommarktbetreiber für die einheitliche Intraday-Marktkopplung veröffentlichter einheitlicher österreichischer Intraday-Preisindex in
  jenen mindestens sechs aufeinanderfolgenden Stunden positiv ist, die im vortägigen einheitlichen Day-Ahead-Handel gemäß Abs. 1 negativ
  waren.“
* **§ 16 EAG:** „Sofern nicht anders bestimmt, werden Marktprämien ab Nachweis der Inbetriebnahme der Anlage bei der
  EAG-Förderabwicklungsstelle, bei Erweiterungen und Revitalisierungen ab Nachweis der Inbetriebnahme der erweiterten oder
  revitalisierten Anlage bei der EAG-Förderabwicklungsstelle, für eine Dauer von 20 Jahren gewährt.“
* **§ 5 Abs 1 Z 14 EAG (Auszug):** „bei Photovoltaikanlagen gilt die Modulspitzenleistung (Leistung in kW peak ) als Engpassleistung“.
* **§ 5 Abs 1 Z 38 EAG (Auszug):** „wobei die Erhöhung der Engpassleistung oder des Regelarbeitsvermögens bei Wasserkraftanlagen mit
  einer Engpassleistung bis 1 MW (vor Revitalisierung) zumindest 5% und bei Wasserkraftanlagen mit einer Engpassleistung über 1 MW (vor
  Revitalisierung) zumindest 3% betragen muss.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §11"` (Justiz, Verwaltungsgerichtshof, Bundesverwaltungsgericht), `"EAG §10"` (Verwaltungsgerichtshof),
`"EAG §79"` (Verfassungsgerichtshof): kein Treffer. Keine Rechtsprechung zur Marktprämie; alles folgt dem Wortlaut.

Issue #151, teilweise: Der Volltext der Bundesverwaltungsgericht-Suche „EAG-Förderabwicklungsstelle rückzuvergüten“ ergab einen Treffer
(W147 2281859-1, 7. 6. 2024, zu § 72 EAG), der § 11 Abs 6 nicht behandelt. Die Materialien (ErläutRV 733 BlgNR XXVII. GP, Zu § 11,
https://www.parlament.gv.at/dokument/XXVII/I/733/fname_933186.pdf, Seite 10; kein Höchstgericht, nur Auslegungshilfe) sagen zu Abs 6:
„Für den Fall, dass der Referenzmarktwert den anzulegenden Wert signifikant übersteigt, soll bei größeren Anlagen eine teilweise
Rückzahlung der Marktprämie vorgesehen werden, um Überförderungen zu vermeiden. Damit enthält das Marktprämienmodell Elemente eines
Differenzkontrakts. Für kleinere Anlagen soll der anzulegende Wert in diesem Fall bei null angesetzt werden.“ Das beantwortet nicht, ob
bei großen Anlagen zwischen null und 40 Prozent Überschreitung die negative Differenz stehen bleibt; der Ausschussbericht (982 d.B.,
https://www.parlament.gv.at/dokument/XXVII/I/982/fname_986625.pdf) enthält zu § 11 nichts. Die Frage bleibt offen (`keineRegelBeiNegativ`).

Issue #150, teilweise (Normgeschichte und Materialien zu Abs 6, gelesen an den Quellen; keine bindende Quelle, die „übersteigenden Teil“ erklärt):
Die Zahlen 40 % und 66 % standen schon in der Regierungsvorlage (733 d.B. XXVII. GP, Gesetzestext, Seite 13 von 96,
https://www.parlament.gv.at/dokument/XXVII/I/733/fname_933183.pdf): „(6) Windkraftanlagen mit einer Engpassleistung ab 20 MW,
Wasserkraftanlagen mit einer Engpassleistung ab 20 MW und Photovoltaikanlagen mit einer Engpassleistung ab 1 MW haben, sofern der
Referenzmarktwert den anzulegenden Wert um mehr als 40% übersteigt, 66% des übersteigenden Teils der EAG-Förderabwicklungsstelle
rückzuvergüten.“ Der Abänderungsantrag im Nationalrat (Stenographisches Protokoll 115. Sitzung, 7. Juli 2021, Seite 80,
https://www.parlament.gv.at/dokument/XXVII/NRSITZ/115/fnameorig_1032818.html) änderte in Abs 6 nur die Photovoltaik-Grenze: „30. In § 11
Abs. 6 wird die Wortfolge „Photovoltaikanlagen mit einer Engpassleistung ab 1 MW“ durch die Wortfolge „Photovoltaikanlagen mit einer
Engpassleistung ab 5 MW“ ersetzt.“ Eine Begründung zu „übersteigenden Teil“ oder ein Rechenbeispiel steht dort nicht. Die Fassung
vom 1. 1. 2022 (NOR40242315) hatte Abs 6 mit „Referenzmarktwert“ allein; „bzw. der Referenzmarktpreis“ kam später dazu (Fassung ab
2023, NOR40249497); der Zahlenteil blieb. Nicht gefunden: eine Verordnung, ein Erlass, Rechtsprechung (Volltextsuche Bundesrecht, Justiz,
Verwaltungsgerichtshof, Verfassungsgerichtshof, Bundesverwaltungsgericht: keine Treffer) oder eine Fundstelle der Fördervertrags-Bedingungen,
die die Rechnung vorgibt. Art 19d Verordnung (EU) 2019/943 idF (EU) 2024/1747 (zweiseitige Differenzverträge) nennt keine Zahlen. Die
Frage bleibt Lesart; die Gegenlesart steht als `ergebnisGanzeDifferenz`.

## Befunde

* **Die Marktprämie ist nach unten begrenzt, aber nur für kleine Anlagen (`klein_nie_rueckverguetung`):** Für Windkraft und
  Wasserkraft unter 20 MW, Photovoltaik unter 5 MW, Biomasse und Biogas ist der Wert bei einem Referenzwert über dem anzulegenden Wert
  null (§ 11 Abs 5); sie zahlen nichts zurück. Große Anlagen (ab 20 MW beziehungsweise 5 MW) zahlen erst, wenn der Referenzwert den
  anzulegenden Wert um mehr als 40 Prozent übersteigt, und dann 66 Prozent des über dieser Schwelle liegenden Teils (Lesart, siehe
  unten; `beispiel_ergebnis`).
* **Zwischen null und 40 Prozent Überschreitung regelt § 11 für große Anlagen die Folge nicht ausdrücklich (`keineRegelBeiNegativ`):** Abs 1
  bestimmt die Marktprämie als Differenz, Abs 5 setzt einen negativen Wert nur bei den kleinen Anlagen mit null fest, Abs 6 beginnt erst bei
  mehr als 40 Prozent. Ob bei großen Anlagen in diesem Band der negative Wert stehen bleibt oder nichts geschuldet ist, sagt der Wortlaut nicht;
  das Modell gibt dort `Ergebnis.keineRegelBeiNegativ` aus und setzt weder null noch einen negativen Betrag ein (`grosse_anlage_band`).
* **Mehr anzulegender Wert gibt nie weniger Auszahlung (`auszahlung_mono_aw`):** Bei gleichem Referenzwert zahlt die Auszahlung
  (Betrag je kWh) mit einem höheren anzulegenden Wert nie weniger; die Rückvergütung großer Anlagen zählt in dieser Aussage nicht als
  Auszahlung.
* **Schwelle bei 1 MW (`schwelle_1mw`):** Eine Wasserkraftanlage mit genau 1 000 000 W gilt nur bei einer Erhöhung der Engpassleistung
  um mindestens 5 Prozent (50 000 W) als revitalisiert, eine mit 1 000 001 W schon bei 3 Prozent (30 001 W): § 5 Abs 1 Z 38 EAG
  knüpft die Prozentgrenze an „bis 1 MW“ und „über 1 MW“ (nur die Erhöhung der Engpassleistung; die Alternative des
  Regelarbeitsvermögens und die weiteren Voraussetzungen der Z 38 sind nicht modelliert).
* **Biomasse und Biogas haben eine Leistungsgrenze, Photovoltaik eine Untergrenze (`biomasse_hoechstens_5mw`,
  `biogas_ueber_250kw_nie`, `pv_bis_10kwp_nicht`):** Förderfähig sind nur die ersten 5 MW el einer Biomasseanlage, Biogasanlagen nur bis
  250 kW el, Photovoltaikanlagen erst über 10 kW peak (kleinere Anlagen haben die Marktprämie nicht; für sie gibt es den
  Investitionszuschuss, siehe `Investitionszuschuss`).
* **Der Referenzwert hängt von der Technologie ab (`referenz_biomasse_jahr`, `referenz_pv_monat`):** Biomasse und Biogas rechnen
  mit dem Jahresmittel der Stundenpreise (Referenzmarktpreis), Wind, Wasser und Photovoltaik mit dem monatlichen
  erzeugungsmengengewichteten Mittel (Referenzmarktwert), die gemeinsame Ausschreibung von Wind und Wasser mit dem
  monatlichen Referenzmarktpreis (§ 11 Abs 3a). Das gewichtete Mittel unterscheidet sich vom arithmetischen
  (`beispiel_mittel`).
* **Sechs Stunden mit negativem Preis lassen die Prämie ausfallen (`fuenf_negative_stunden_zahlt`, `sechs_negative_stunden_null`):**
  Fünf aufeinanderfolgende negative Stunden ändern nichts, sechs stellen die Prämie für alle diese Stunden auf null, es sei denn, der
  Intraday-Preisindex ist in diesen Stunden positiv (§ 15 Abs 2).

**Annahmen:** (1) Beträge je kWh in Hundertstel Cent (7,43 Cent je kWh gleich 743); Gesamtbeträge in Hundertstel Cent, ohne Rundung: das
Gesetz nennt keine Rundung der Marktprämie. (2) **Lesart zu § 11 Abs 6 (keine Rechtsprechung, Issue-Kandidat):** „66% des übersteigenden
Teils“ wird als 66 Prozent des Teils gelesen, der über dem Wert anzulegender Wert plus 40 Prozent liegt, nicht als 66 Prozent der
ganzen Differenz zwischen Referenzwert und anzulegendem Wert. Die Rechnung folgt `rueckverguetung`: Zähler in Zehntausendstel
Hundertstel Cent je kWh. (3) Der Wert der Mittelwerte (§§ 12, 13) wird abgerundet (Euklidische Division in `Int`), das Gesetz nennt keine
Rundung. (4) Die Zahl der Stunden eines Jahres und die Zuordnung der Stunden zum Kalenderjahr oder Monat sind Sache des Aufrufers.
(5) Dass „20 Jahre“ am Tag vor dem Jahrestag enden (`foerderende`), ist eine Modellannahme für die Zählung (der Wortlaut sagt es nicht);
die Klemmregel bei einem 29. Februar folgt `Grundlagen.Datum.plusMonate`. (6) Die Technikvoraussetzung (Abs 2) und der Anreizeffekt
(Abs 6) gehen als Wahrheitswerte in `foerderfaehig` ein. (7) In § 10 Abs 1 Z 3 Photovoltaik: Für Erweiterungen kommt es auf die Leistung
des Zuwachses an; der Aufrufer gibt in `Vorhaben.pvNeu` den maßgeblichen Wert an (Leistung der neuen Anlage oder des Zuwachses).

## Nicht modelliert

* Die Ausschreibungen (siehe `Ausschreibung`), die Antragsförderung (§§ 45 bis 53 EAG: anzulegende Werte stehen in der
  EAG-Marktprämienverordnung, BGBl. II Nr. 369/2022 in der Fassung BGBl. II Nr. 13/2026, § 17a EAG lässt für 2026 die Fassung BGBl. II
  Nr. 77/2024 gelten; keine Zahl daraus modelliert), der Wechsel nach dem Ökostromgesetz (§ 54), die Akontierung im Einzelnen (§ 14
  Abs 2 Satz 1) und die Allgemeinen Förderbedingungen (§ 17).
* Revitalisierte Wasserkraftanlagen (§ 10 Abs 1 Z 1 lit b: bis 1 MW und über 1 MW „für maximal die ersten zusätzlichen 25 MW“) sind in
  `Vorhaben` und `foerderfaehig` nicht enthalten, nur die Schwelle der Revitalisierung (`schwelle_1mw`); ebenso Revitalisierung und Erweiterung bei
  Wasserkraft im Einzelnen (die Z 38 verlangt neben der Leistungserhöhung, dass mindestens zwei wesentliche Anlagenteile weiter verwendet
  werden, und kennt die Alternative Regelarbeitsvermögen); der Ausschluss für Pumpstrom und die Ausschlüsse der Z 1 lit aa und bb sind nur
  als gemeinsamer Wahrheitswert (Parameter ausgeschlossen) enthalten; die Vorschriften der Z 6 und 7 (Anlagen nach Ablauf der Förderdauer) und der Absätze 3, 4,
  5 und 7 des § 10.
* Die Verweise auf das ElWOG 2010 in § 10 Abs 2 („§ 17 Abs. 2 ElWOG 2010“, „§ 7 Abs. 1 Z 31 ElWOG 2010“): Das ElWOG 2010 ist nach dem RIS nur
  noch für wenige Bestimmungen bis 30. Dezember 2026 gültig, das EAG verweist weiter darauf; § 189 Abs 11 ElWG ordnet solche Verweise der entsprechenden neuen Bestimmung zu (z. B. „intelligentes Messgerät“: § 6 Abs 1 Z 73 ElWG; Wortlaut im Modul Foerdermittel); die Technikvoraussetzung ist nur ein Wahrheitswert.
* Abweichende Bestimmungen zur Dauer der Förderung („Sofern nicht anders bestimmt“, § 16): Das Modell rechnet immer mit 20 Jahren.
* Das Verfahren der Regulierungsbehörde (Veröffentlichung der Referenzwerte), die ENTSO-Daten und die Ersatzpreise bei Ausfall der
  Day-Ahead-Marktkopplung (§ 12 Abs 1, § 13 Abs 1 und 2).
* Die Aussetzung der Marktprämie bei negativen Preisen nach Abs 1 im Verhältnis zur Umsatzsteuer und zum Einspeisetarif der Netzbetreiber.
* Dass Stundenpreise als Preise je kWh (Cent) und nicht je MWh veröffentlicht werden (Umrechnung durch den Aufrufer).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAG.Marktpraemie

open AustrianLawLean.Grundlagen

/-! ## Technologie und Bezugsgröße (§ 11 Abs 2, 3, 3a) -/

/-- Die Technologie der Anlage (§ 10 Abs 1). -/
inductive Technologie where
  /-- Wasserkraftanlage. -/
  | wasserkraft
  /-- Windkraftanlage. -/
  | windkraft
  /-- Photovoltaikanlage. -/
  | photovoltaik
  /-- Anlage auf Basis von Biomasse. -/
  | biomasse
  /-- Anlage auf Basis von Biogas. -/
  | biogas
  deriving DecidableEq, Repr

/-- Der Vergleichswert, auf dessen Grundlage die Marktprämie berechnet wird. -/
inductive Referenz where
  /-- Referenzmarktpreis, Mittelwert der Stundenpreise eines Kalenderjahres (§ 12 Abs 2 Satz 1). -/
  | referenzmarktpreisJahr
  /-- Referenzmarktpreis, Mittelwert der Stundenpreise eines Monats (§ 12 Abs 2 Satz 2, gemeinsame Ausschreibung). -/
  | referenzmarktpreisMonat
  /-- Referenzmarktwert der Technologie, erzeugungsmengengewichtetes Mittel eines Monats (§ 13). -/
  | referenzmarktwertMonat
  deriving DecidableEq, Repr

/-- Welche Bezugsgröße gilt (§ 11 Abs 2: Biomasse und Biogas mit dem Referenzmarktpreis des Kalenderjahres; Abs 3: Wind, Wasser und
    Photovoltaik mit dem Referenzmarktwert des Monats; Abs 3a: Wind und Wasser mit Zuschlag in der gemeinsamen Ausschreibung nach § 44a
    mit dem Referenzmarktpreis des Monats). -/
def referenz (t : Technologie) (gemeinsameAusschreibung : Bool) : Referenz :=
  match t with
  | .biomasse | .biogas => .referenzmarktpreisJahr
  | .photovoltaik => .referenzmarktwertMonat
  | .windkraft | .wasserkraft =>
      if gemeinsameAusschreibung then .referenzmarktpreisMonat else .referenzmarktwertMonat

/-- Biomasse und Biogas rechnen mit dem Referenzmarktpreis des Kalenderjahres. (ausgewiesen: entfaltet die Definition) -/
theorem referenz_biomasse_jahr (g : Bool) :
    referenz .biomasse g = .referenzmarktpreisJahr ∧ referenz .biogas g = .referenzmarktpreisJahr := by
  simp [referenz]

/-- Photovoltaik rechnet immer mit dem Referenzmarktwert des Monats, auch wenn der Aufrufer „gemeinsame Ausschreibung“ angibt
    (§ 11 Abs 3a nennt nur Wind- und Wasserkraft). (ausgewiesen: entfaltet die Definition) -/
theorem referenz_pv_monat (g : Bool) : referenz .photovoltaik g = .referenzmarktwertMonat := by
  simp [referenz]

/-! ## Förderfähigkeit (§ 10) -/

/-- Ein Vorhaben mit der Leistung in Watt (§ 5 Abs 1 Z 14: bei Photovoltaik die Modulspitzenleistung in W peak). -/
inductive Vorhaben where
  /-- Neu errichtete oder erweiterte Wasserkraftanlage mit der Engpassleistung nach der Erweiterung; `ausgeschlossen` für die
      Ausschlüsse nach § 10 Abs 1 Z 1 lit aa und bb. -/
  | wasserkraft (engpassW : Nat) (ausgeschlossen : Bool)
  /-- Neu errichtete oder erweiterte Windkraftanlage. -/
  | windkraft
  /-- Neu errichtete Photovoltaikanlage oder Erweiterung: Leistung der Anlage bzw. des Zuwachses. -/
  | pvNeu (leistungW : Nat)
  /-- Neu errichtete oder repowerte Biomasseanlage; `auflagen`: Brennstoffnutzungsgrad, Feinstaub, Wärmezähler, Konzept der
      Rohstoffversorgung (lit a bis d). -/
  | biomasse (engpassW : Nat) (auflagen : Bool)
  /-- Neu errichtete Biogasanlage; `auflagen`: lit a bis e. -/
  | biogas (engpassW : Nat) (auflagen : Bool)
  deriving DecidableEq, Repr

/-- Der Grund, aus dem ein Vorhaben nicht förderfähig ist. -/
inductive Grund where
  /-- Technische Voraussetzung des Abs 2 nicht erfüllt. -/
  | technik
  /-- Kein Anreizeffekt oder Verstoß gegen das Beihilferecht (Abs 6). -/
  | beihilfe
  /-- Ausschluss der Z 1 lit aa oder bb. -/
  | ausschluss
  /-- Leistungsgrenze der Ziffer nicht eingehalten. -/
  | leistungsgrenze
  /-- Auflagen der Ziffer nicht erfüllt. -/
  | auflagen
  deriving DecidableEq, Repr

/-- Der Umfang der Förderfähigkeit. -/
inductive Foerderfaehig where
  /-- Nicht förderfähig, mit Grund. -/
  | nein (g : Grund)
  /-- Förderfähig bis zu dieser Leistung in Watt (bei Überschreitung der Grenze nur dieser Teil). -/
  | bis (w : Nat)
  /-- Förderfähig ohne Leistungsgrenze (Windkraft). -/
  | ohneBegrenzung
  deriving DecidableEq, Repr

/-- § 10 Abs 1 bis 2 und 6: Förderfähigkeit durch Marktprämie. `technikOk`: Anlage an das öffentliche Elektrizitätsnetz angeschlossen,
    ferngesteuert regelbar und mit dem vorgeschriebenen Zähler ausgestattet (Abs 2). `anreizOk`: kein Ausschluss nach Abs 6. -/
def foerderfaehig (v : Vorhaben) (technikOk anreizOk : Bool) : Foerderfaehig :=
  if !technikOk then .nein .technik
  else if !anreizOk then .nein .beihilfe
  else match v with
    | .wasserkraft w ausg => if ausg then .nein .ausschluss else .bis (min w 25000000)
    | .windkraft => .ohneBegrenzung
    | .pvNeu w => if 10000 < w then .bis w else .nein .leistungsgrenze
    | .biomasse w aufl => if aufl then .bis (min w 5000000) else .nein .auflagen
    | .biogas w aufl => if 250000 < w then .nein .leistungsgrenze else if aufl then .bis w else .nein .auflagen

/-- Photovoltaik bis einschließlich 10 kW peak ist nicht durch Marktprämie förderfähig. -/
theorem pv_bis_10kwp_nicht (w : Nat) (h : w ≤ 10000) :
    foerderfaehig (.pvNeu w) true true = .nein .leistungsgrenze := by
  simp [foerderfaehig]
  omega

/-- Förderfähig sind von einer Biomasseanlage nie mehr als die ersten 5 MW. -/
theorem biomasse_hoechstens_5mw (w : Nat) (a : Bool) (t b : Bool) (x : Nat)
    (h : foerderfaehig (.biomasse w a) t b = .bis x) : x ≤ 5000000 := by
  unfold foerderfaehig at h
  split at h <;> try simp at h
  split at h <;> try simp at h
  split at h <;> simp at h
  omega

/-- Von einer neu errichteten oder erweiterten Wasserkraftanlage (§ 10 Abs 1 Z 1 lit a) sind nie mehr als die ersten 25 MW förderfähig. -/
theorem wasser_hoechstens_25mw (w : Nat) (a : Bool) (t b : Bool) (x : Nat)
    (h : foerderfaehig (.wasserkraft w a) t b = .bis x) : x ≤ 25000000 := by
  unfold foerderfaehig at h
  split at h <;> try simp at h
  split at h <;> try simp at h
  split at h <;> simp at h
  omega

/-- Eine Biogasanlage über 250 kW el ist nie förderfähig. -/
theorem biogas_ueber_250kw_nie (w : Nat) (a t b : Bool) (h : 250000 < w) :
    foerderfaehig (.biogas w a) t b ≠ .bis w ∧ foerderfaehig (.biogas w a) t b ≠ .ohneBegrenzung := by
  unfold foerderfaehig
  split <;> try simp
  split <;> try simp

/-- § 5 Abs 1 Z 38 (nur die Erhöhung der Engpassleistung): Eine Wasserkraftanlage ist revitalisiert, wenn die Erhöhung der
    Engpassleistung bei einer Anlage bis 1 MW (vor Revitalisierung) mindestens 5 Prozent, bei einer Anlage über 1 MW mindestens
    3 Prozent beträgt. Watt, ganze Prozent durch Kreuzmultiplikation. -/
def revitalisierungsschwelleErreicht (vorherW zuwachsW : Nat) : Bool :=
  if vorherW ≤ 1000000 then decide (5 * vorherW ≤ 100 * zuwachsW) else decide (3 * vorherW ≤ 100 * zuwachsW)

/-- Die Schwelle bei 1 MW: Mit 1 000 000 W braucht die Anlage 50 000 W mehr, mit 1 000 001 W genügen 30 001 W. -/
theorem schwelle_1mw :
    revitalisierungsschwelleErreicht 1000000 30001 = false ∧ revitalisierungsschwelleErreicht 1000001 30001 = true ∧
    revitalisierungsschwelleErreicht 1000000 50000 = true := by
  decide

/-! ## Höhe der Marktprämie (§ 11 Abs 1, 5, 6) -/

/-- Zählt die Anlage zu den großen Anlagen des § 11 Abs 6 (Wind und Wasser ab 20 MW, Photovoltaik ab 5 MW; Biomasse und Biogas nie)? -/
def gross (t : Technologie) (engpassW : Nat) : Bool :=
  match t with
  | .windkraft | .wasserkraft => decide (20000000 ≤ engpassW)
  | .photovoltaik => decide (5000000 ≤ engpassW)
  | .biomasse | .biogas => false

/-- Das Ergebnis der Berechnung je kWh. -/
inductive Ergebnis where
  /-- Marktprämie in Hundertstel Cent je kWh (Differenz, nicht negativ). -/
  | praemie (hCent : Nat)
  /-- Abs 5: Der Wert war kleiner null und wird bei einer kleinen Anlage mit null festgesetzt. -/
  | nullGesetzt
  /-- Abs 6: Rückvergütung an die EAG-Förderabwicklungsstelle: Zähler eines Betrags in Zehntausendstel Hundertstel Cent je kWh. -/
  | rueckverguetung (zehntausendstel : Nat)
  /-- Große Anlage, Referenzwert über dem anzulegenden Wert, aber höchstens 40 Prozent darüber: Das Gesetz regelt es nicht ausdrücklich
      (Abs 5 nimmt nur die kleinen Anlagen aus, Abs 6 beginnt erst bei mehr als 40 Prozent). -/
  | keineRegelBeiNegativ
  deriving DecidableEq, Repr

/-- § 11 Abs 1, 5, 6: Marktprämie je kWh aus anzulegendem Wert `aw` und Referenzwert `rmw` (beide in Hundertstel Cent je kWh).
    Ist `aw ≥ rmw`, die Differenz; sonst bei kleinen Anlagen null (Abs 5), bei großen eine Rückvergütung von 66 Prozent des Teils, der
    über `aw` plus 40 Prozent liegt (Lesart, siehe Dateikopf). -/
def ergebnis (t : Technologie) (engpassW : Nat) (aw rmw : Int) : Ergebnis :=
  if rmw ≤ aw then .praemie (aw - rmw).toNat
  else if !gross t engpassW then .nullGesetzt
  else if 140 * aw < 100 * rmw then .rueckverguetung (66 * (100 * rmw - 140 * aw)).toNat
  else .keineRegelBeiNegativ

/-- Gegenlesart zu `ergebnis` (Issue #150): § 11 Abs 6 Satz 1 „66% des übersteigenden Teils“ als 66 Prozent der ganzen Differenz zwischen
    Referenzwert und anzulegendem Wert. Die Voraussetzung („um mehr als 40%“) und alle anderen Zweige sind wie in `ergebnis`; nur der
    Zähler der Rückvergütung ist `66 * (100 * rmw - 100 * aw)`. Keine Rechtsprechung entscheidet, welche Lesart gilt. -/
def ergebnisGanzeDifferenz (t : Technologie) (engpassW : Nat) (aw rmw : Int) : Ergebnis :=
  if rmw ≤ aw then .praemie (aw - rmw).toNat
  else if !gross t engpassW then .nullGesetzt
  else if 140 * aw < 100 * rmw then .rueckverguetung (66 * (100 * rmw - 100 * aw)).toNat
  else .keineRegelBeiNegativ

/-- Der Betrag je kWh, der ausgezahlt wird (0, wenn keine Marktprämie anfällt). -/
def auszahlung : Ergebnis → Nat
  | .praemie x => x
  | _ => 0

/-- Kleine Anlagen zahlen nie zurück (Abs 5). -/
theorem klein_nie_rueckverguetung (t : Technologie) (w : Nat) (aw rmw : Int) (h : gross t w = false) :
    (∀ z, ergebnis t w aw rmw ≠ .rueckverguetung z) ∧ ergebnis t w aw rmw ≠ .keineRegelBeiNegativ := by
  unfold ergebnis
  split <;> try simp
  simp [h]

/-- Große Anlagen: Bei einem Referenzwert bis 40 Prozent über dem anzulegenden Wert regelt § 11 nichts ausdrücklich. -/
theorem grosse_anlage_band (t : Technologie) (w : Nat) (aw rmw : Int) (hg : gross t w = true) (h1 : aw < rmw)
    (h2 : 100 * rmw ≤ 140 * aw) : ergebnis t w aw rmw = .keineRegelBeiNegativ := by
  unfold ergebnis
  have h3 : ¬ (rmw ≤ aw) := by omega
  have h4 : ¬ (140 * aw < 100 * rmw) := by omega
  simp [h3, h4, hg]

/-- Die Auszahlung je kWh ist die Differenz, wenn der Referenzwert den anzulegenden Wert nicht übersteigt, sonst null
    (ausgewiesen: entfaltet die Definition). -/
theorem auszahlung_ergebnis (t : Technologie) (w : Nat) (aw rmw : Int) :
    auszahlung (ergebnis t w aw rmw) = if rmw ≤ aw then (aw - rmw).toNat else 0 := by
  unfold ergebnis
  by_cases h : rmw ≤ aw
  · simp [h, auszahlung]
  · simp only [h, ite_false, Bool.not_eq_true']
    split <;> (try split) <;> simp [auszahlung]

/-- Ein höherer anzulegender Wert führt bei gleichem Referenzwert nie zu einer kleineren Auszahlung (ausgewiesen: für große Anlagen
    steht die Rückvergütung nicht unter „Auszahlung“). -/
theorem auszahlung_mono_aw (t : Technologie) (w : Nat) (aw aw' rmw : Int) (h : aw ≤ aw') :
    auszahlung (ergebnis t w aw rmw) ≤ auszahlung (ergebnis t w aw' rmw) := by
  rw [auszahlung_ergebnis, auszahlung_ergebnis]
  split <;> split <;> omega

/-- Gesamtbetrag der Marktprämie in Hundertstel Cent für eine eingespeiste Menge in kWh (kein Betrag, wenn das Ergebnis keine Prämie ist). -/
def betragHCent (menge : Nat) (e : Ergebnis) : Nat := menge * auszahlung e

/-- Die Menge, für die die Marktprämie gewährt wird: vermarktet und eingespeist, und nur wenn Herkunftsnachweise ausgestellt wurden
    (§ 9 Abs 2 Satz 2). -/
def gefoerderteMenge (vermarktetEingespeist : Nat) (herkunftsnachweise : Bool) : Nat :=
  if herkunftsnachweise then vermarktetEingespeist else 0

/-- § 11 Abs 4: Je Viertelstunde zählt höchstens die Energie, die bei der Engpassleistung möglich ist (in Wattstunden: Watt geteilt
    durch vier, abgerundet); die darüber liegende Menge bleibt außer Betracht. -/
def foerdermengeViertelstunde (gemessenWh engpassW : Nat) : Nat := min gemessenWh (engpassW / 4)

/-- Die berücksichtigte Menge übersteigt weder die gemessene noch die bei Engpassleistung mögliche Menge. -/
theorem foerdermenge_viertelstunde_grenzen (g w : Nat) :
    foerdermengeViertelstunde g w ≤ g ∧ 4 * foerdermengeViertelstunde g w ≤ w := by
  unfold foerdermengeViertelstunde
  omega

/-! ## Referenzmarktpreis und Referenzmarktwert (§§ 12, 13) -/

/-- § 12 Abs 2: Arithmetischer Mittelwert der Stundenpreise (abgerundet; `none` ohne Stundenpreise). -/
def referenzmarktpreis (stundenpreise : List Int) : Option Int :=
  if stundenpreise.length = 0 then none
  else some (stundenpreise.foldl (· + ·) 0 / (stundenpreise.length : Int))

/-- § 13 Abs 3: Summe der mit der erzeugten Strommenge (kWh) multiplizierten Stundenpreise, geteilt durch die Menge des gesamten Monats
    (abgerundet; `none` bei Menge null). -/
def referenzmarktwert (stunden : List (Int × Nat)) : Option Int :=
  let menge := stunden.foldl (fun (s : Nat) x => s + x.2) 0
  if menge = 0 then none
  else some (stunden.foldl (fun (s : Int) x => s + x.1 * (x.2 : Int)) 0 / (menge : Int))

/-- Ein Beispiel: Zwei Stunden mit 10 und 30 (Hundertstel Cent je kWh), erzeugt 100 und 300 kWh: das arithmetische Mittel ist 20, das
    erzeugungsmengengewichtete Mittel 25. -/
theorem beispiel_mittel :
    referenzmarktpreis [10, 30] = some 20 ∧ referenzmarktwert [(10, 100), (30, 300)] = some 25 ∧
    referenzmarktpreis [] = none ∧ referenzmarktwert [(10, 0)] = none := by
  decide

/-! ## Auszahlung und Dauer (§§ 14, 16) -/

/-- § 14 Abs 2 Satz 2: Der Ausgleich der Akontierung für ein Kalenderjahr erfolgt bis zum Ende des ersten Quartals des Folgejahres, also
    spätestens am 31. März des Folgejahres. Die Akontierung gibt es nur für Anlagen auf Basis von Biomasse und Biogas (Abs 2 Satz 1). -/
def ausgleichBis (kalenderjahr : Nat) : Datum := ⟨kalenderjahr + 1, 3, 31⟩

/-- § 16: Letzter Tag der Förderung bei einer Dauer von 20 Jahren ab dem Nachweis der Inbetriebnahme (Modellannahme: Das Ende ist der
    Tag vor dem Jahrestag; „sofern nicht anders bestimmt“ ist nicht modelliert). -/
def foerderende (nachweisInbetriebnahme : Datum) : Datum := (nachweisInbetriebnahme.plusJahre 20).vortag

/-! ## Negative Preise (§ 15) -/

/-- § 15: Die Marktprämie fällt für einen Lauf aus, wenn der Stundenpreis in mindestens sechs aufeinanderfolgenden Stunden negativ ist
    (`laenge`), es sei denn, der Intraday-Preisindex ist in diesen Stunden positiv (Abs 2). -/
def aussetzung (laenge : Nat) (intradayPositiv : Bool) : Bool := decide (6 ≤ laenge) && !intradayPositiv

/-- Hilfsfunktion: Zahl der Stunden in Läufen von mindestens sechs aufeinanderfolgenden negativen Stunden; `lauf` ist die Länge des
    laufenden Laufs, `summe` die bisher gezählten Stunden. -/
def ausgesetzteAux : List Int → Nat → Nat → Nat
  | [], lauf, summe => if 6 ≤ lauf then summe + lauf else summe
  | p :: ps, lauf, summe =>
      if p < 0 then ausgesetzteAux ps (lauf + 1) summe
      else ausgesetzteAux ps 0 (if 6 ≤ lauf then summe + lauf else summe)

/-- Zahl der Stunden, in denen die Marktprämie nach § 15 Abs 1 auf null steht (ohne die Ausnahme des Abs 2). -/
def ausgesetzteStunden (stundenpreise : List Int) : Nat := ausgesetzteAux stundenpreise 0 0

/-- Es werden nie mehr Stunden gezählt als vorhanden sind. -/
theorem ausgesetzteAux_le (l : List Int) : ∀ lauf summe, ausgesetzteAux l lauf summe ≤ summe + lauf + l.length := by
  induction l with
  | nil => intro lauf summe; simp [ausgesetzteAux]; split <;> omega
  | cons p ps ih =>
    intro lauf summe
    simp only [ausgesetzteAux, List.length_cons]
    split
    · have := ih (lauf + 1) summe; omega
    · split
      · have := ih 0 (summe + lauf); omega
      · have := ih 0 summe; omega

/-- Zahl der ausgesetzten Stunden höchstens die Zahl der Stunden. -/
theorem ausgesetzteStunden_le (l : List Int) : ausgesetzteStunden l ≤ l.length := by
  have := ausgesetzteAux_le l 0 0
  unfold ausgesetzteStunden
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Jeder Ausgang von `ergebnis`: 8 Cent anzulegender Wert (800) und 6 Cent Referenzwert (600): 2 Cent Marktprämie. Kleine Photovoltaikanlage
    (1 MW), Referenzwert 12 Cent: auf null gesetzt. Große Photovoltaikanlage (6 MW) und 12 Cent: Rückvergütung mit Zähler 528 000, das sind
    52,8 Hundertstel Cent je kWh (66 Prozent von 80). Referenzwert 10 Cent (25 Prozent über dem anzulegenden Wert): keine Regel. -/
theorem beispiel_ergebnis :
    ergebnis .photovoltaik 1000000 800 600 = .praemie 200 ∧
    ergebnis .photovoltaik 1000000 800 1200 = .nullGesetzt ∧
    ergebnis .photovoltaik 6000000 800 1200 = .rueckverguetung 528000 ∧
    ergebnis .photovoltaik 6000000 800 1000 = .keineRegelBeiNegativ := by
  decide

/-- Issue #150, der Unterschied der Lesarten am Beispiel: anzulegender Wert 8 Cent (800), Referenzwert 12 Cent (1200), große Photovoltaikanlage.
    Teil über der Schwelle 11,2 Cent: 0,8 Cent, davon 66 Prozent 0,528 Cent (`ergebnis`, Zähler 528 000); ganze Differenz 4 Cent, davon
    66 Prozent 2,64 Cent (`ergebnisGanzeDifferenz`, Zähler 2 640 000). Bei Referenzwert 11,2 Cent (genau 40 Prozent darüber, 1120) und darunter
    ist keine Rückvergütung fällig, bei 11,3 Cent (1130) fällt sie in beiden Lesarten an (nur die Höhe unterscheidet sich: 0,066 gegenüber
    2,178 Cent). Kleine Anlagen und Prämienfälle rechnen in beiden gleich. -/
theorem lesarten_unterscheiden_sich :
    ergebnis .photovoltaik 6000000 800 1200 = .rueckverguetung 528000 ∧
    ergebnisGanzeDifferenz .photovoltaik 6000000 800 1200 = .rueckverguetung 2640000 ∧
    ergebnis .photovoltaik 6000000 800 1120 = .keineRegelBeiNegativ ∧
    ergebnisGanzeDifferenz .photovoltaik 6000000 800 1120 = .keineRegelBeiNegativ ∧
    ergebnis .photovoltaik 6000000 800 1130 = .rueckverguetung 66000 ∧
    ergebnisGanzeDifferenz .photovoltaik 6000000 800 1130 = .rueckverguetung 2178000 ∧
    ergebnis .photovoltaik 1000000 800 1200 = ergebnisGanzeDifferenz .photovoltaik 1000000 800 1200 ∧
    ergebnis .photovoltaik 1000000 800 600 = ergebnisGanzeDifferenz .photovoltaik 1000000 800 600 := by
  decide

/-- Ein Beispiel, das die Annahmen von `grosse_anlage_band` erfüllt: 6 MW Photovoltaik, anzulegender Wert 800, Referenzwert 1000
    (gleich 25 Prozent über 800; die Schwelle liegt bei 1120). -/
example : gross .photovoltaik 6000000 = true ∧ (800 : Int) < 1000 ∧ 100 * (1000 : Int) ≤ 140 * 800 := by decide

/-- Ein Beispiel für `klein_nie_rueckverguetung`: Windkraft mit 19 999 999 W ist keine große Anlage. -/
example : gross .windkraft 19999999 = false ∧ gross .windkraft 20000000 = true ∧ gross .biogas 99999999 = false := by decide

/-- Gesamtbetrag: 100 000 kWh bei 2 Cent Marktprämie sind 20 000 000 Hundertstel Cent, das sind 2 000 Euro. -/
example : betragHCent 100000 (ergebnis .photovoltaik 1000000 800 600) = 20000000 := by decide

/-- Förderfähigkeit: jeder Ausgang. -/
example : foerderfaehig (.wasserkraft 30000000 false) true true = .bis 25000000 ∧
    foerderfaehig (.wasserkraft 1000 true) true true = .nein .ausschluss ∧
    foerderfaehig .windkraft true true = .ohneBegrenzung ∧
    foerderfaehig (.pvNeu 10001) true true = .bis 10001 ∧
    foerderfaehig (.pvNeu 10000) true true = .nein .leistungsgrenze ∧
    foerderfaehig (.biomasse 8000000 true) true true = .bis 5000000 ∧
    foerderfaehig (.biomasse 800000 false) true true = .nein .auflagen ∧
    foerderfaehig (.biogas 250000 true) true true = .bis 250000 ∧
    foerderfaehig (.biogas 250001 true) true true = .nein .leistungsgrenze ∧
    foerderfaehig .windkraft false true = .nein .technik ∧
    foerderfaehig .windkraft true false = .nein .beihilfe := by
  decide

/-- Bezugsgrößen: Wind mit Zuschlag der gemeinsamen Ausschreibung monatlicher Preis, ohne sie monatlicher Wert. -/
example : referenz .windkraft true = .referenzmarktpreisMonat ∧ referenz .windkraft false = .referenzmarktwertMonat ∧
    referenz .wasserkraft true = .referenzmarktpreisMonat := by
  decide

/-- Fünf negative Stunden ändern nichts, sechs stellen die Marktprämie für alle diese Stunden auf null; ein Lauf von sechs und einer von
    sieben, getrennt durch eine positive Stunde, zählt 13 Stunden. Mit positivem Intraday-Preisindex entfällt die Aussetzung. -/
theorem fuenf_negative_stunden_zahlt : ausgesetzteStunden [-1, -2, -3, -1, -1, 5, 6] = 0 := by decide

/-- Sechs negative Stunden: alle sechs Stunden sind ausgesetzt. -/
theorem sechs_negative_stunden_null :
    ausgesetzteStunden [-1, -2, -3, -1, -1, -4, 5] = 6 ∧
    ausgesetzteStunden [-1, -2, -3, -1, -1, -4, 5, -1, -1, -1, -1, -1, -1, -1] = 13 ∧
    aussetzung 6 false = true ∧ aussetzung 6 true = false ∧ aussetzung 5 false = false := by
  decide

/-- Ein Datum: Nachweis am 15. März 2027, letzter Tag der Förderung der 14. März 2047; Ausgleich der Akontierung für 2026 bis 31. März 2027. -/
example : foerderende ⟨2027, 3, 15⟩ = ⟨2047, 3, 14⟩ ∧ ausgleichBis 2026 = ⟨2027, 3, 31⟩ := by decide

/-- Marktprämie nur mit Herkunftsnachweisen. -/
example : gefoerderteMenge 5000 true = 5000 ∧ gefoerderteMenge 5000 false = 0 := by decide

/-- Die Viertelstunde: bei 100 kW Engpassleistung höchstens 25 000 Wh; gemessen 30 000 Wh zählen 25 000 Wh, gemessen 20 000 Wh zählen
    20 000 Wh. -/
example : foerdermengeViertelstunde 30000 100000 = 25000 ∧ foerdermengeViertelstunde 20000 100000 = 20000 := by decide

end AustrianLawLean.EAG.Marktpraemie
