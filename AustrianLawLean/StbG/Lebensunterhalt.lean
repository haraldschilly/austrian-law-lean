import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Staatsbürgerschaft: hinreichend gesicherter Lebensunterhalt (§ 10 Abs 1 Z 7, Abs 1b und 5 StbG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, für Satz 4 bis 6 des Abs 5 und § 292 ASVG erneut
abgefragt am 11. Dezember 2026 (unverändert). StbG 1985 § 10 (`NOR40278073`). Den Richtsatz (§ 293
ASVG, `NOR40270820`) übernimmt das Modul als Parameter, Beträge nur wie im Gesetz; den Wert der vollen
freien Station (§ 292 Abs 3 ASVG, `NOR40270819`) ebenso. Das Existenzminimum (§ 291a EO) kommt aus
`EO.Existenzminimum`.

Zitate:
* **§ 10 Abs 1 Z 7 StbG** (`NOR40278073`): „sein Lebensunterhalt hinreichend gesichert ist oder der Fremde seinen
  Lebensunterhalt aus tatsächlichen, von ihm nicht zu vertretenden Gründen dauerhaft nicht oder nicht
  in ausreichendem Maße sichern kann“
* **§ 10 Abs 1b StbG** (`NOR40278073`): „Nicht zu vertreten hat der Fremde seinen nicht gesicherten Lebensunterhalt
  insbesondere dann, wenn dieser auf einer Behinderung oder auf einer dauerhaften schwerwiegenden
  Krankheit beruht, wobei dies durch ein ärztliches Gutachten nachzuweisen ist.“
* **§ 10 Abs 5 Satz 1 bis 3 StbG** (`NOR40278073`): „Der Lebensunterhalt (Abs. 1 Z 7) ist dann hinreichend
  gesichert, wenn feste und regelmäßige eigene Einkünfte aus Erwerb, Einkommen, gesetzlichen
  Unterhaltsansprüchen oder Versicherungsleistungen zum Entscheidungszeitpunkt im Durchschnitt von
  36 Monaten aus den letzten sechs Jahren vor dem Antragszeitpunkt vom Fremden nachgewiesen werden,
  wobei jedenfalls die letzten geltend gemachten sechs Monate unmittelbar vor dem Antragszeitpunkt
  liegen müssen. Im geltend gemachten Zeitraum müssen die eigenen Einkünfte des Fremden ihm eine
  Lebensführung ohne Inanspruchnahme von Sozialhilfeleistungen der Gebietskörperschaften ermöglichen
  und der Höhe nach dem Durchschnitt der Richtsätze des § 293 des Allgemeinen
  Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955, der letzten drei Jahre entsprechen. Feste
  und regelmäßige eigene Einkünfte werden durch regelmäßige Aufwendungen geschmälert, insbesondere
  durch Mietbelastungen, Kreditbelastungen, Pfändungen und durch Unterhaltszahlungen an Dritte
  nicht im gemeinsamen Haushalt lebende Personen.“
* **§ 10 Abs 5 Satz 4 bis 6 StbG** (`NOR40278073`): „Dabei bleibt einmalig ein Betrag bis zu der in § 292 Abs. 3 ASVG
  festgelegten Höhe unberücksichtigt und führt zu keiner Erhöhung der notwendigen Einkünfte im Sinne des
  ersten Satzes. Bei Nachweis der Unterhaltsmittel durch Unterhaltsansprüche ist zur Berechnung der
  Leistungsfähigkeit des Verpflichteten nur der das pfändungsfreie Existenzminimum gemäß § 291a der
  Exekutionsordnung (EO), RGBl. Nr. 79/1896, übersteigende Einkommensteil zu berücksichtigen. Wird in den
  letzten geltend gemachten sechs Monaten unmittelbar vor dem Antragszeitpunkt Kinderbetreuungsgeld gemäß
  den Bestimmungen des Kinderbetreuungsgeldgesetzes – KBGG, BGBl. I Nr. 103/2001, bezogen, so gilt in dem
  Zeitraum in dem Kinderbetreuungsgeld bezogen wird, der Lebensunterhalt jedenfalls als hinreichend
  gesichert.“
* **§ 292 Abs 3 Satz 2 ASVG** (`NOR40270819`): „als Wert der vollen freien Station der Betrag von 216,78 €
  (Anm. 1) heranzuziehen ist; an die Stelle dieses Betrages tritt ab 1. Jänner eines jeden Jahres,
  erstmals ab 1. Jänner 1994, der unter Bedachtnahme auf § 108 Abs. 6 mit dem Anpassungsfaktor (§ 108f)
  vervielfachte Betrag.“ Anm. 1: „gemäß BGBl. II Nr. 417/2024 für 2025: 376,27 € gemäß BGBl. II Nr.
  263/2025 für 2026: 386,43 €“.
* **Richtsatz, § 293 ASVG** (`NOR40270820`, Anmerkung 2 zu Abs 1 lit a sublit bb, Alleinstehende):
  „für 2024: 1 217,96 € für 2025: 1 273,99 € für 2026: 1 308,39 €“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 2303 BlgNR 24. GP, 8 (zur Novelle BGBl. I Nr. 136/2013, die den Durchrechnungszeitraum und
Satz 6 einführte): „Mit dieser Adaptierung des Abs. 5 soll klargestellt werden, dass die geltend
gemachten Monate aus den letzten sechs Jahren beliebig vom Fremden in diesem Durchrechnungszeitraum
gewählt werden können, wobei die letzten sechs Monate des sechsjährigen Zeitraumes, also die sechs
Monate unmittelbar vor dem Antragszeitpunkt, jedenfalls vom Fremden geltend zu machen sind.“ Zu Satz 6:
„Mit dem neuen letzten Satz des Abs. 5 wird festgelegt, dass der Lebensunterhalt in den letzten geltend
gemachten sechs Monaten unmittelbar vor dem Entscheidungszeitpunkt jedenfalls als hinreichend
gesichert gilt, wenn in diesem Zeitraum Kinderbetreuungsgeld gemäß den Bestimmungen des
Kinderbetreuungsgeldgesetzes bezogen wird.“ (Die Materialien sagen „Entscheidungszeitpunkt“, der
Gesetzestext „Antragszeitpunkt“.) Wie die privilegierten Monate in den Durchschnitt eingehen, sagen
weder Gesetz noch Materialien (Lesarten A und B unten).

## Rechtsprechung

Abgefragt am 11. Dezember 2026: `ris.py judikatur "StbG 1985 §10 Abs5" --gericht Vwgh` (270 Treffer;
gelesen die neuesten 20 sowie die Treffer zu den Suchworten „292“, „Richtsätze“, „Monate“ und
„durchgehend“; zu „Kinderbetreuungsgeld“ kein Treffer). Verwendet:

* **Freie Station schmälert die Aufwendungen** (VwGH Ra 2021/01/0338, 10. 11. 2021,
  ECLI:AT:VWGH:2021:RA2021010338.L09; ebenso Ra 2023/01/0208, ECLI:AT:VWGH:2023:RA2023010208.L05): „Des
  Weiteren bleibt der Wert der "vollen freien Station" (§ 292 Abs. 3 ASVG) unberücksichtigt und schmälert
  in diesem Sinne die in Abzug zu bringenden regelmäßigen Aufwendungen“. Dort auch: „Regelmäßig sind
  Aufwendungen nur dann, wenn sie über einen längeren Zeitraum mit einer gewissen Kontinuität erfolgen.“
  Das trägt `Monat.nettoMit` (der Betrag mindert die Aufwendungen, nicht die Einkünfte); ob eine
  Aufwendung regelmäßig ist, bleibt Eingabe.
* **Freie Wahl der Monate, die einkommensstärksten** (VwGH Ra 2017/01/0127, 20. 6. 2017,
  ECLI:AT:VWGH:2017:RA2017010127.L03): Die Novelle habe dem Verleihungswerber „die Möglichkeit eröffnet
  […], die "einkommensstärksten" Monate aus den letzten sechs Jahren vor Antragstellung für die Ermittlung
  des durchschnittlichen Einkommens geltend zu machen“; und: „dass nunmehr auch in Bezug auf die
  dreijährige Durchschnittsberechnung der heranzuziehenden Richtsätze der Antragszeitpunkt ausschlaggebend
  ist“. Das trägt Annahme 1 und `besserer_monat_nie_schlechter`; für die Richtsätze siehe Annahme 2.
* **Zwei kumulative Voraussetzungen** (VwGH Ra 2019/01/0085, 4. 4. 2019, ECLI:AT:VWGH:2019:RA2019010085.L04,
  seither ständig): „Die Voraussetzungen der Lebensführung ohne Inanspruchnahme von Sozialhilfeleistungen
  einerseits und die den Ausgleichszulagenrichtsätzen entsprechende durchschnittliche Höhe der Einkünfte
  andererseits müssen demnach kumulativ vorliegen.“ Ebenso VwGH Ra 2021/01/0261, 14. 2. 2024
  (ECLI:AT:VWGH:2024:RA2021010261.L04): „Es reicht allein ein über dem Durchschnitt der
  Ausgleichszulagenrichtsätze der letzten drei Jahre liegendes Einkommen des Antragstellers für das
  Vorliegen der Verleihungsvoraussetzung des § 10 Abs. 1 Z 7 iVm Abs. 5 StbG 1985 nicht aus“. Das Modell
  verlangt beides (`pruefen`, `gesichert_nur_wenn_beide_lesarten`).
* **Sozialhilfe in wirtschaftlicher Betrachtungsweise** (VwGH Ro 2020/01/0003, 18. 10. 2022,
  ECLI:AT:VWGH:2022:RO2020010003.J06): Sozialhilfe, die aus der verspäteten Meldung einer Erwerbstätigkeit
  folgt und zurückgefordert wird, ist „ungeachtet einer späteren Rückzahlung als Inanspruchnahme von
  Sozialhilfeleistungen anzusehen“. Das bestimmt, wie der Eingabewert `ohneSozialhilfe` zu belegen ist.
* **Haushaltsrichtsatz** (VwGH Ra 2019/01/0138, 31. 5. 2021, ECLI:AT:VWGH:2021:RA2019010138.L03): „Es
  entspricht dem Gesetz, bei einem gemeinsamen Haushalt unter Berücksichtigung der zu versorgenden
  Personen zu prüfen, ob das Haushaltseinkommen den "Haushaltsrichtsatz" nach § 293 Abs. 1 ASVG
  erreicht“. Das Modell rechnet mit dem Richtsatz für Alleinstehende (Annahme 4); andere Haushalte sind
  andere Werte des Parameters `Richtsaetze`.
* **„Durchgehend“ in den Rechtssätzen zum Sozialhilfebezug** (VwGH Ra 2017/01/0013, 6. 11. 2018,
  ECLI:AT:VWGH:2018:RA2017010013.L04; gleichlautend Ro 2020/01/0003, ECLI:AT:VWGH:2022:RO2020010003.J02, und
  Ra 2019/01/0085, ECLI:AT:VWGH:2019:RA2019010085.L03): „Ein vorübergehender Sozialhilfebezug in der nicht
  geltend gemachten Zeit der letzten sechs Jahre steht der Erfüllung der Voraussetzung des hinreichend
  gesicherten Lebensunterhalts gemäß § 10 Abs. 1 Z 7 StbG 1985 nicht entgegen (vgl. VwGH 20.6.2017, Ra
  2017/01/0127, Rn. 9, sowie RV 2303 BglNr 24. GP, 8). Vielmehr ist der Lebensunterhalt des Fremden dann
  gemäß § 10 Abs. 5 StbG hinreichend gesichert, wenn in der geltend gemachten Zeit der letzten sechs Jahre
  vor Antragstellung sein Einkommen durchgehend dem Durchschnitt der Richtsätze des § 293 ASVG der letzten
  drei Jahre vor Antragstellung erreicht hat, ohne dass dabei Sozialhilfeleistungen der
  Gebietskörperschaften in Anspruch genommen wurden.“ Der Rechtssatz steht gleichlautend in mehreren
  Entscheidungen von 2018 bis 2022, die selbst auf die Novelle BGBl. I Nr. 136/2013 und ihre Materialien
  verweisen; er ist also kein Überbleibsel der früheren Rechtslage. Dass er dem Zusammenhang nach nur regelt,
  in welchem Zeitraum keine Sozialhilfe bezogen sein darf, ist eine **Lesart** des Moduls (siehe Spannungen).
  Die Formel findet sich schon früher (VwGH 2006/01/0888, 16. 12. 2009, ECLI:AT:VWGH:2009:2006010888.X02: „deren
  Einkommen durchgehend den "Haushaltsrichtsatz" gemäß § 293 Abs. 1 ASVG erreicht hat“, für den „maßgeblichen
  Zeitraum der letzten drei Jahre vor dem Entscheidungszeitpunkt“). Daneben stand schon damals eine
  Durchrechnung: VwGH 2008/01/0494 (4. 9. 2008, ECLI:AT:VWGH:2008:2008010494.X05: „Diese Rechtsansicht wird vom
  Verwaltungsgerichtshof nicht geteilt.“) ließ nach VwGH 2010/01/0001 (20. 9. 2011,
  ECLI:AT:VWGH:2011:2010010001.X01) zu, „dass bei der Einkommensermittlung eine Durchrechnung über das
  Kalenderjahr stattfindet“; nach der Novelle BGBl. I Nr. 122/2009 ist „nunmehr bei der Ermittlung des
  Einkommens der Durchschnitt der letzten drei Jahre zum Entscheidungszeitpunkt heranzuziehen“ (VwGH
  2010/01/0057, 19. 10. 2011, ECLI:AT:VWGH:2011:2010010057.X01). Eine Entscheidung nach 2013, die trotz
  erreichten Durchschnitts auf einzelne Monate abstellt, fand sich unter den Rechtssätzen nicht (Suchwort
  „durchgehend“: sieben Treffer mit derselben Formel). Für die Rechnung mit dem Durchschnitt sprechen zwei Belege, beide eher schwach (der erste ist mehrdeutig und stammt aus derselben Entscheidung wie „durchgehend“, der zweite ist eine Instanzentscheidung): (1) Dieselbe VwGH-Entscheidung Ra 2019/01/0085
  (Beschluss vom 4. 4. 2019, ECLI:AT:VWGH:2019:RA2019010085.L04, siehe oben) nennt in seinem Rechtssatz zu den kumulativen Voraussetzungen
  „die den Ausgleichszulagenrichtsätzen entsprechende durchschnittliche Höhe der Einkünfte“, also in derselben Entscheidung, aus
  der auch der „durchgehend“-Rechtssatz (L03) stammt. (2) LVwG Wien VGW-152/022/13561/2020, 12. 4. 2021
  (ECLI:AT:LVWGWI:2021:VGW.152.022.13561.2020; kein Höchstgericht; die Revision wurde für nicht zulässig erklärt), das sich für die
  beiden kumulativen Voraussetzungen auf VwGH 12. 12. 2019, Ro 2019/01/0010 beruft, rechnet mit einer Summe: »Bringt man die
  Aufwendungen in Abzug zu den Einkünften, verblieben dem Beschwerdeführer im geltend gemachten Zeitraum EUR 34.956,76 zur
  Bestreitung des Lebensunterhaltes. Gemäß § 10 Abs. 5 zweiter Satz ist diesem Betrag die Summe der Richtsätze gemäß § 293 ASVG jener
  36 Monate gegenüberzustellen« und »Die Summe der dem Beschwerdeführer in den maßgeblichen Monaten zur Verfügung stehenden
  Einkünfte übersteigt also die Summe der maßgeblichen Richtsätze.« Ein Summenvergleich über 36 Monate ist ein Durchschnittsvergleich;
  die Entscheidung prüft nicht, ob jeder einzelne Monat den Richtsatz erreicht. Gegenprobe am 12. 12. 2026: `ris.py judikatur
  "StbG 1985 §10 Abs5" --suchworte "einzelnen Monaten" --gericht Vwgh` und mit »einzelnen Monaten unterschritten«: je 0 Treffer
  (eine Negativsuche über Suchworte; sie beweist nicht, dass es keine solche Entscheidung gibt). Gefunden ist keine
  VwGH-Entscheidung, die bei erreichtem Durchschnitt auf einzelne Monate abstellt. Das Modell folgt dem Wortlaut und Ra 2017/01/0127 („durchschnittlichen
  Einkommens“); die strengere **Lesart** „jeder Monat“ (nicht der Wortlaut eines Rechtssatzes) ist zum
  Vergleich `jederMonatErreicht` (`jeder_monat_dann_durchschnitt`, `durchschnitt_ohne_jeden_monat`).
* **Unterhalt im gemeinsamen Haushalt** (VwGH 2006/01/0888, X02, wie oben): „ist bei einem gemeinsamen
  Haushalt von Unterhaltsberechtigtem und Unterhaltsverpflichtetem unter Berücksichtigung der zu
  versorgenden Personen zu prüfen, ob das Haushaltseinkommen den "Haushaltsrichtsatz" nach § 293 Abs. 1
  ASVG erreicht“. `anrechenbarerUnterhalt` (Satz 5) gilt daher nur für Unterhalt von einem Verpflichteten
  außerhalb des gemeinsamen Haushalts (Annahme 6).
* **Vermögen zählt nicht** (VwGH Ro 2017/01/0003, 30. 4. 2018, ECLI:AT:VWGH:2018:RO2017010003.J03): „da der
  Gesetzgeber selbst hier ausschließlich auf Einkommensquellen wiederkehrender Natur abstellt“; ebenso Ra
  2019/01/0004, ECLI:AT:VWGH:2019:RA2019010004.L06 („bestehendes Vermögen an sich bei der Berechnung
  regelmäßiger eigener Einkünfte nach § 10 Abs. 5 StbG außer Betracht zu bleiben hat“). Im Modell gibt es
  nur Einkünfte.
* **Abs 1b eng** (VwGH Ra 2025/01/0149, 14. 7. 2026, ECLI:AT:VWGH:2026:RA2025010149.L03): „Allein eine auf
  Grund des Alters bedingte eingeschränkte Erwerbsfähigkeit des Verleihungswerbers stellt ebenso wie das
  Erreichen des Pensionsalters keinen mit der in § 10 Abs. 1b StbG 1985 angeführten Behinderung oder
  dauerhaft schwerwiegenden Krankheit in seiner Bedeutung vergleichbaren Grund […] dar“. Die Wertung
  bleibt Eingabe von `pruefen` (Typ `Grundlagen.Wertung.Wertung`).

## Befunde

* **Mehr regelmäßige Aufwendungen helfen nie (`hoehere_aufwendungen_nie_besser`):** Steigen die
  monatlichen Aufwendungen (Miete, Kredit, Unterhalt, Pfändung), kann die Einkommensschwelle des
  Abs 5 Satz 2 nicht erst dadurch erreicht werden.
* **Genau am Durchschnitt der drei Richtsätze (`schwelle_genau`):** Mit Richtsätzen von 1 217,96,
  1 273,99 und 1 308,39 Euro (Durchschnitt 1 266,78 Euro) genügen 36 gleiche Monatsnettoeinkünfte von
  1 266,78 Euro; ein Cent weniger genügt nicht. Das gilt für den Richtsatz für Alleinstehende; andere
  Richtsätze sind ein anderer Parameter.
* **Die letzten sechs Monate zählen immer (`ohne_letzte_monate_nicht`):** Fehlt unter den geltend
  gemachten 36 Monaten einer der letzten sechs vor dem Antrag, ist der Zeitraum unzulässig, auch bei
  hohem Einkommen.
* **Miete bis 386,43 Euro zählt nicht (`aufwendungen_bis_f_zaehlen_nicht`, `miete_bis_freie_station_genau`):**
  Nach Satz 4 in der **Lesart** des Moduls (Annahme 5: der Betrag je Monat einmal von der Summe der
  regelmäßigen Aufwendungen) bleiben regelmäßige Aufwendungen bis zum Wert der vollen freien Station (2026: 386,43 Euro)
  unberücksichtigt, darüber zählt jeder Cent (`ueber_f_cent_fuer_cent`). 2026 reichen bei 36 gleichen
  Monaten mit 386,43 Euro Miete 1 266,78 Euro, mit 386,44 Euro einen Cent mehr.
* **Das nötige Einkommen in einer Formel (`gleichmaessig_genau`, `miete600_genau`):** Bei 36 gleichen
  Monaten ist die Schwelle genau dann erreicht, wenn das Monatseinkommen mindestens den aufgerundeten
  Durchschnitt der Richtsätze plus die Aufwendungen über dem Betrag nach Satz 4 erreicht (für alle Werte).
  Mit 600 Euro Miete sind das 2026 1 480,35 Euro; ohne Satz 4 wären es 1 866,78 Euro. Die Zahlen hängen an
  Annahme 2 und 5 (Richtsätze 2024 bis 2026, Wert der freien Station 2026 für alle Monate); mit anderen Jahren
  ergeben sich andere Grenzen.
* **Ohne Satz 4 zu streng (`satz4_hilft_nur`, `satz4_entscheidet`):** `schwelleErreicht` zieht die
  Aufwendungen voll ab; wer danach die Schwelle erreicht, erreicht sie mit Satz 4 immer, nicht umgekehrt
  (1 500 Euro bei 600 Euro Miete).
* **Bessere Monate und mehr Einkommen schaden nie (`besserer_monat_nie_schlechter`,
  `mehr_einkommen_nie_schlechter`).**
* **Unterhalt nur über dem Existenzminimum (`verpflichteter_am_richtsatz_zaehlt_nichts`,
  `unterhalt_monoton`):** Verdient der Unterhaltspflichtige nicht mehr als den Richtsatz (Berechnungsgrundlage
  nach § 291 Abs 2 EO), zählt nach Satz 5 vom Unterhaltsanspruch nichts, wie hoch er auch ist.
* **Kinderbetreuungsgeld: zwei Lesarten (`lesartB_dann_lesartA`, `kbg_lesarten`, `kbg_rettet`):** Satz 6
  sagt nicht, wie die privilegierten Monate in den Durchschnitt eingehen. Lesart A (sie zählen mindestens
  mit dem Durchschnitt der Richtsätze) ist für jeden Zeitraum mindestens so günstig wie Lesart B (sie fallen
  aus dem Durchschnitt heraus, es sei denn, der Durchschnitt aller Monate reicht); bei einem privilegierten
  Monat mit hohem und einem mit niedrigem Einkommen geht nur A auf. `pruefen` gibt dann `offenLesartSatz6`
  aus, nicht „gesichert“ (`gesichert_nur_wenn_beide_lesarten`). In beiden Lesarten schadet
  Kinderbetreuungsgeld nie (`kbg_schadet_nie`, `pruefen_kbg_schadet_nie`).
* **Die strengere Lesart „jeder Monat“ (`jeder_monat_dann_durchschnitt`, `durchschnitt_ohne_jeden_monat`):**
  Erreicht jeder Monat den Durchschnitt der Richtsätze, dann auch der Durchschnitt, nicht umgekehrt (18 Monate
  mit 1 600 Euro und 18 mit 1 000 Euro). Zur Formel „durchgehend“ in Rechtssätzen siehe oben.

* **Offen-Ausgänge (`pruefen_monoton`):** Wer die Wertung nach Abs 1b entscheidet, ändert nie ein entschiedenes Ergebnis
  (Schnittstelle `Grundlagen.WertungSchnittstelle`); der Ausgang zu Satz 6 hängt an der Lesart, nicht an der Wertung, und
  bleibt bei „nein“ offen.

**Annahmen:** (1) „Im Durchschnitt von 36 Monaten“: genau 36 verschiedene Monate aus den letzten
72 vor dem Antragszeitpunkt, darunter die letzten sechs; der Antragsteller wählt den Zeitraum (Materialien
und VwGH Ra 2017/01/0127, siehe oben).
(2) Der Durchschnitt der Richtsätze der letzten drei Jahre ist das arithmetische Mittel der drei
Jahresrichtsätze (**Lesart**: welche drei Jahre, sagt das Gesetz nicht; nach VwGH Ra 2017/01/0127 ist der
Antragszeitpunkt maßgebend, `richtsaetze2024bis2026` steht für einen Antrag im Jahr 2026); geprüft wird mit Kreuzmultiplikation (Summe der 36 Nettobeträge mindestens
das Zwölffache der Summe der drei Richtsätze). (3) Das Nettoeinkommen eines Monats sind Einkünfte
minus regelmäßige Aufwendungen und kann negativ sein. (4) Der Richtsatz nach § 293 ASVG ist als
Alleinstehender-Wert gewählt; Ehepaare und Unterhaltsberechtigte (andere Sublit.) sind ein anderer
Parameterwert, nicht modelliert. (5) Satz 4 (**Lesart**): Der Betrag `f` bleibt je Monat einmal von der
Summe der regelmäßigen Aufwendungen unberücksichtigt, höchstens bis zu deren Höhe. `f` ist ein einziger Wert
für alle 36 Monate (Vereinfachung: der Wert ändert sich jährlich, das Modell rechnet mit dem Wert eines
Jahres, die Beispiele mit 2026). (6) Satz 5 (**Lesart**): „das pfändungsfreie Existenzminimum gemäß § 291a“
ist der unpfändbare Freibetrag von `EO.Existenzminimum.freibetrag` bei monatlicher Leistung; anrechenbar
ist höchstens der pfändbare Teil (`anrechenbarerUnterhalt`). Das gilt nur für einen Verpflichteten
außerhalb des gemeinsamen Haushalts (im gemeinsamen Haushalt rechnet der VwGH mit dem Haushaltsrichtsatz,
siehe oben, nicht modelliert). Die Zahl `n` der Unterhaltsberechtigten des Verpflichteten zählt den
Fremden selbst mit (§ 291a Abs 2 Z 2 EO: „für jede Person, der der Verpflichtete gesetzlichen Unterhalt
gewährt“). (7) Satz 6 (**Lesarten A und B**, siehe Befunde): Privilegiert sind nur Monate mit
Kinderbetreuungsgeld unter den letzten sechs vor dem Antrag; jeder solche Monat für sich (**Lesart**: ob schon ein
Monat mit Bezug genügt oder der Bezug die sechs Monate abdecken muss, sagen Gesetz und Materialien nicht).
**Lesart:** `ohneSozialhilfe` gilt für den
ganzen Zeitraum, auch für die privilegierten Monate; der Wortlaut („gilt … der Lebensunterhalt jedenfalls
als hinreichend gesichert“) ließe auch zu, dass Sozialhilfe in diesen Monaten nicht schadet.

## Spannungen

### „Im Durchschnitt“ im Gesetz, „durchgehend erreicht“ in den Rechtssätzen
**Art:** Höchstgericht

**Wortlaut:** § 10 Abs 5 Satz 1 und 2 StbG (`NOR40278073`): „feste und regelmäßige eigene Einkünfte … im Durchschnitt
von 36 Monaten“ und „der Höhe nach dem Durchschnitt der Richtsätze des § 293 … der letzten drei Jahre entsprechen“.

**Rechtsprechung:** VwGH Ra 2017/01/0013, 6. 11. 2018 (ECLI:AT:VWGH:2018:RA2017010013.L04; gleichlautend Ro
2020/01/0003, Ra 2019/01/0085): „Vielmehr ist der Lebensunterhalt des Fremden dann gemäß § 10 Abs. 5 StbG hinreichend
gesichert, wenn in der geltend gemachten Zeit der letzten sechs Jahre vor Antragstellung sein Einkommen durchgehend dem
Durchschnitt der Richtsätze des § 293 ASVG der letzten drei Jahre vor Antragstellung erreicht hat, ohne dass dabei
Sozialhilfeleistungen der Gebietskörperschaften in Anspruch genommen wurden.“ Dagegen VwGH Ra 2017/01/0127
(ECLI:AT:VWGH:2017:RA2017010127.L03): „die "einkommensstärksten" Monate … für die Ermittlung des durchschnittlichen
Einkommens“.

**Weitere Belege für den Durchschnitt:** VwGH Ra 2019/01/0085 (ECLI:AT:VWGH:2019:RA2019010085.L04), Rechtssatz zu den kumulativen
Voraussetzungen: „die den Ausgleichszulagenrichtsätzen entsprechende durchschnittliche Höhe der Einkünfte“, also in derselben
Entscheidung wie der „durchgehend“-Rechtssatz. LVwG Wien VGW-152/022/13561/2020, 12. 4. 2021
(ECLI:AT:LVWGWI:2021:VGW.152.022.13561.2020; kein Höchstgericht), das sich für die kumulativen Voraussetzungen auf VwGH Ro 2019/01/0010 beruft:
»Die Summe der dem Beschwerdeführer in den maßgeblichen Monaten zur Verfügung stehenden Einkünfte übersteigt also die Summe der
maßgeblichen Richtsätze.«

**Modell:** Das Modell folgt dem Wortlaut („im Durchschnitt“, `schwelleErreichtMit`) und liest „durchgehend“ als
Aussage über den Sozialhilfebezug (Lesart). Die strengere Lesart ist `jederMonatErreicht`; bei 18 Monaten mit 1 600 und
18 mit 1 000 Euro gehen beide auseinander (`durchschnitt_ohne_jeden_monat`). Eine Entscheidung, die nach 2013 trotz
erreichten Durchschnitts auf einzelne Monate abstellt, wurde unter den Rechtssätzen nicht gefunden; auch die Suchworte »einzelnen
Monaten« (zu `StbG 1985 §10 Abs5`, VwGH) ergaben keinen Treffer.

## Nicht modelliert

* Die Nachweisführung (Beweislast beim Verleihungswerber, VwGH Ra 2023/01/0166), die
  Entscheidungszeitpunkt-Regel, Vermögen und Sparguthaben (siehe Rechtsprechung), freiwillige Zuwendungen
  Dritter (VwGH Ra 2023/01/0208), der Haushaltsrichtsatz bei Unterhalt im gemeinsamen Haushalt, die
  Prognose künftiger Selbsterhaltung und wie Kinderbetreuungsgeld selbst als Einkunft zählt.
* `lebensunterhaltGesichert` und die Fälle, die es verwenden, rechnen ohne Satz 4 bis 6; die vollständige
  Prüfung ist `pruefen`.
* Ob eine Einkunft „fest und regelmäßig“ ist, ob der Fremde Sozialhilfe bezogen hat (Parameter) und
  ob die Gründe „nicht zu vertreten“ sind (Parameter; Abs 1b nennt Behinderung und dauerhafte
  schwerwiegende Krankheit als Beispiele, mit ärztlichem Gutachten).
* Die Richtsätze künftiger Jahre (Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StbG.Lebensunterhalt

/-- Der Richtsatz für Alleinstehende 2024 in Cent (§ 293 ASVG, Anmerkung 2): 1 217,96 Euro. Die
    Richtsätze 2025 und 2026 stehen in `EO.Existenzminimum`. -/
def richtsatz2024 : Nat := 121796

/-- Die Richtsätze der letzten drei Jahre (Parameter), jeweils in Cent pro Monat. -/
structure Richtsaetze where
  /-- Erstes der drei Jahre. -/
  jahr1 : Nat
  /-- Zweites der drei Jahre. -/
  jahr2 : Nat
  /-- Drittes (letztes) der drei Jahre. -/
  jahr3 : Nat
  deriving DecidableEq, Repr

/-- Die Richtsätze 2024 bis 2026 (Lesart, Annahme 2: Antrag im Jahr 2026). -/
def richtsaetze2024bis2026 : Richtsaetze :=
  { jahr1 := richtsatz2024, jahr2 := EO.Existenzminimum.richtsatz2025,
    jahr3 := EO.Existenzminimum.richtsatz2026 }

/-- Ein vom Fremden geltend gemachter Monat (§ 10 Abs 5 Satz 1 und 3). -/
structure Monat where
  /-- Wie viele Monate vor dem Antragszeitpunkt (1 = der Monat unmittelbar davor, höchstens 72). -/
  vorAntrag : Nat
  /-- Feste und regelmäßige eigene Einkünfte des Monats in Cent. -/
  einkuenfte : Nat
  /-- Regelmäßige Aufwendungen des Monats in Cent (Miete, Kredit, Pfändung, Unterhalt, Satz 3). -/
  aufwendungen : Nat
  deriving DecidableEq, Repr

/-- Einkünfte abzüglich regelmäßiger Aufwendungen (§ 10 Abs 5 Satz 3), in Cent, möglicherweise
    negativ. -/
def Monat.netto (m : Monat) : Int := (m.einkuenfte : Int) - (m.aufwendungen : Int)

/-- Summe der Nettobeträge. -/
def summe : List Monat → Int
  | [] => 0
  | m :: ms => m.netto + summe ms

/-- § 10 Abs 5 Satz 1: Der geltend gemachte Zeitraum sind 36 verschiedene Monate aus den letzten
    72 (sechs Jahre) vor dem Antragszeitpunkt, und die letzten sechs Monate unmittelbar vor dem
    Antragszeitpunkt müssen darunter sein. -/
def zeitraumZulaessig (ms : List Monat) : Bool :=
  ms.length == 36
    && ms.all (fun m => 1 ≤ m.vorAntrag && m.vorAntrag ≤ 72)
    && decide ((ms.map (·.vorAntrag)).Nodup)
    && (List.range 6).all (fun i => ms.any (fun m => m.vorAntrag == i + 1))

/-- § 10 Abs 5 Satz 2: Der Durchschnitt der Nettoeinkünfte der 36 Monate erreicht den Durchschnitt
    der Richtsätze der letzten drei Jahre. Mit 36 Monaten und drei Richtsätzen heißt das
    `Summe ≥ 12 · (Summe der Richtsätze)`. -/
def schwelleErreicht (r : Richtsaetze) (ms : List Monat) : Bool :=
  decide (12 * ((r.jahr1 + r.jahr2 + r.jahr3 : Nat) : Int) ≤ summe ms)

/-- § 10 Abs 1 Z 7 mit Abs 5 Satz 1 bis 3, **ohne Satz 4 bis 6** (strenger als das Gesetz,
    `satz4_hilft_nur`; vollständig: `pruefen`): Der Lebensunterhalt ist hinreichend gesichert, wenn der
    Zeitraum zulässig ist, die Schwelle erreicht wird und der Fremde ohne Sozialhilfe leben kann (Parameter
    `ohneSozialhilfe`); oder wenn er ihn aus von ihm nicht zu vertretenden Gründen dauerhaft nicht
    sichern kann (Parameter `unverschuldetDauerhaftNichtSicherbar`, Abs 1b). -/
def lebensunterhaltGesichert (r : Richtsaetze) (ms : List Monat) (ohneSozialhilfe : Bool)
    (unverschuldetDauerhaftNichtSicherbar : Bool) : Bool :=
  (zeitraumZulaessig ms && schwelleErreicht r ms && ohneSozialhilfe)
    || unverschuldetDauerhaftNichtSicherbar

/-- Befund: Höhere regelmäßige Aufwendungen machen die Summe der Nettoeinkünfte nie größer. -/
theorem summe_aufwendungen_mono (ms : List Monat) (x : Nat) :
    summe (ms.map fun m => { m with aufwendungen := m.aufwendungen + x }) ≤ summe ms := by
  induction ms with
  | nil => simp [summe]
  | cons m ms ih =>
    simp only [List.map, summe, Monat.netto] at ih ⊢
    omega

/-- Befund (ausgewiesen: folgt aus der Definition): Steigen die Aufwendungen aller Monate um `x` Cent und wird die Einkommensschwelle
    trotzdem erreicht, dann wurde sie auch vorher erreicht; höhere Aufwendungen helfen nie. -/
theorem hoehere_aufwendungen_nie_besser (r : Richtsaetze) (ms : List Monat) (x : Nat)
    (h : schwelleErreicht r (ms.map fun m => { m with aufwendungen := m.aufwendungen + x }) = true) :
    schwelleErreicht r ms = true := by
  have := summe_aufwendungen_mono ms x
  simp only [schwelleErreicht, decide_eq_true_eq] at h ⊢
  omega

/-- Hilfsfunktion für Beispiele: 36 gleiche Monate unmittelbar vor dem Antrag. -/
def monate36 (einkuenfte aufwendungen : Nat) : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := einkuenfte, aufwendungen := aufwendungen }

/-- Befund: Genau am Durchschnitt der drei Richtsätze (126 678 Cent) ist die Schwelle erreicht, einen
    Cent weniger nicht. -/
theorem schwelle_genau :
    schwelleErreicht richtsaetze2024bis2026 (monate36 126678 0) = true ∧
    schwelleErreicht richtsaetze2024bis2026 (monate36 126677 0) = false := by
  decide

/-- Befund: Fehlt einer der letzten sechs Monate (hier der unmittelbar vor dem Antrag liegende,
    stattdessen ein Monat 37 Monate davor), ist der Zeitraum unzulässig. -/
theorem ohne_letzte_monate_nicht :
    zeitraumZulaessig (monate36 200000 0) = true ∧
    zeitraumZulaessig ({ vorAntrag := 37, einkuenfte := 200000, aufwendungen := 0 } ::
      (monate36 200000 0).tail) = false := by
  decide

/-- Beispiele (jeder Ausgang): 1 900 Euro Einkünfte bei 450 Euro Miete reichen; 1 600 Euro bei 450
    Euro nicht; die Ausnahme nach Abs 1b (Krankheit mit Gutachten) rettet trotzdem; Sozialhilfebezug
    schadet. -/
example :
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 190000 45000) true false = true ∧
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 160000 45000) true false = false ∧
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 160000 45000) true true = true ∧
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 190000 45000) false false = false := by
  decide

/-- Beispiele (Review PR #880, Grenzen von `zeitraumZulaessig` beidseitig): Der älteste zulässige Monat liegt 72 Monate vor
    dem Antrag (73 nicht, 0 nicht, kein Monat doppelt); verlangt sind genau die Monate 1 bis 6 (ohne den Monat 6 unzulässig,
    ohne den Monat 7 zulässig). Die übrigen 30 Monate sind frei wählbar. -/
example :
    let z (vs : List Nat) : Bool :=
      zeitraumZulaessig (vs.map fun v => { vorAntrag := v, einkuenfte := 200000, aufwendungen := 0 })
    let erste := (List.range 35).map (· + 1)
    z (erste ++ [36]) = true ∧ z (erste ++ [72]) = true ∧ z (erste ++ [73]) = false ∧ z (erste ++ [0]) = false ∧
    z (erste ++ [35]) = false ∧
    z ((List.range 5).map (· + 1) ++ (List.range 31).map (· + 7)) = false ∧
    z ((List.range 6).map (· + 1) ++ (List.range 30).map (· + 8)) = true ∧
    z ((List.range 36).map (· + 1)) = true ∧ z ((List.range 35).map (· + 1)) = false ∧
    z ((List.range 37).map (· + 1)) = false := by
  decide

/-! ## § 10 Abs 5 Satz 4: einmalig unberücksichtigter Betrag (Wert der vollen freien Station) -/

/-- § 292 Abs 3 Satz 2 ASVG mit Anm. 1 (`NOR40270819`): Wert der vollen freien Station 2025 in Cent,
    „für 2025: 376,27 €“. -/
def freieStation2025 : Nat := 37627

/-- § 292 Abs 3 Satz 2 ASVG mit Anm. 1 (`NOR40270819`): Wert der vollen freien Station 2026 in Cent,
    „für 2026: 386,43 €“. -/
def freieStation2026 : Nat := 38643

/-- Beispiel (Review PR #880): Die Werte der vollen freien Station 2025 und 2026 (§ 292 Abs 3 ASVG, Anm. 1) in Cent. -/
example : freieStation2025 = 37627 ∧ freieStation2026 = 38643 := ⟨rfl, rfl⟩

/-- § 10 Abs 5 Satz 3 und 4: Nettobetrag eines Monats, wenn von den regelmäßigen Aufwendungen „einmalig
    ein Betrag bis zu der in § 292 Abs. 3 ASVG festgelegten Höhe“ (`f`) unberücksichtigt bleibt. **Lesart**
    (Annahme 5): einmal je Monat und von der Summe aller regelmäßigen Aufwendungen, nicht je Art; der
    Betrag schmälert die abzuziehenden Aufwendungen, nie die Einkünfte (VwGH Ra 2021/01/0338). -/
def Monat.nettoMit (f : Nat) (m : Monat) : Int :=
  (m.einkuenfte : Int) - ((m.aufwendungen - f : Nat) : Int)

/-- Summe der Nettobeträge mit dem unberücksichtigten Betrag `f` (Satz 4). -/
def summeMit (f : Nat) : List Monat → Int
  | [] => 0
  | m :: ms => m.nettoMit f + summeMit f ms

/-- Summe der drei Richtsätze in Cent (dreimal ihr Durchschnitt). -/
def Richtsaetze.summe (r : Richtsaetze) : Nat := r.jahr1 + r.jahr2 + r.jahr3

/-- § 10 Abs 5 Satz 2 bis 4: Der Durchschnitt der Nettobeträge (Aufwendungen nach Abzug des Betrags `f`)
    erreicht den Durchschnitt der drei Richtsätze; wie `schwelleErreicht` mit Kreuzmultiplikation
    (`Summe ≥ 12 · Summe der Richtsätze`, Annahme 2). -/
def schwelleErreichtMit (r : Richtsaetze) (f : Nat) (ms : List Monat) : Bool :=
  decide (12 * ((r.jahr1 + r.jahr2 + r.jahr3 : Nat) : Int) ≤ summeMit f ms)

/-- Ausgewiesen (entfaltet nur die Definitionen): Mit `f = 0` ist der Nettobetrag der bisherige
    (`Monat.netto`). -/
theorem nettoMit_null (m : Monat) : m.nettoMit 0 = m.netto := by
  simp [Monat.nettoMit, Monat.netto]

/-- Ausgewiesen: Mit `f = 0` ist die Summe die bisherige. -/
theorem summeMit_null (ms : List Monat) : summeMit 0 ms = summe ms := by
  induction ms with
  | nil => rfl
  | cons m ms ih => simp [summeMit, summe, ih, nettoMit_null]

/-- Ausgewiesen: `schwelleErreicht` ist der Sonderfall ohne den Betrag des Satzes 4 (`f = 0`). -/
theorem schwelle_ohne_satz4 (r : Richtsaetze) (ms : List Monat) :
    schwelleErreicht r ms = schwelleErreichtMit r 0 ms := by
  simp [schwelleErreicht, schwelleErreichtMit, summeMit_null]

/-- Ein größerer unberücksichtigter Betrag macht keinen Monat schlechter. -/
theorem nettoMit_mono (m : Monat) {f f' : Nat} (h : f ≤ f') : m.nettoMit f ≤ m.nettoMit f' := by
  simp only [Monat.nettoMit]
  omega

/-- Ein größerer unberücksichtigter Betrag macht die Summe nie kleiner. -/
theorem summeMit_mono (ms : List Monat) {f f' : Nat} (h : f ≤ f') :
    summeMit f ms ≤ summeMit f' ms := by
  induction ms with
  | nil => simp [summeMit]
  | cons m ms ih =>
    have := nettoMit_mono m h
    simp only [summeMit]
    omega

/-- Befund: Wer die Schwelle nach `schwelleErreicht` (Aufwendungen voll abgezogen) erreicht, erreicht
    sie für jeden Betrag `f` nach Satz 4 auch. Ohne Satz 4 rechnet das Modell also strenger als das
    Gesetz, nie großzügiger. -/
theorem satz4_hilft_nur (r : Richtsaetze) (f : Nat) (ms : List Monat)
    (h : schwelleErreicht r ms = true) : schwelleErreichtMit r f ms = true := by
  rw [schwelle_ohne_satz4] at h
  have := summeMit_mono ms (Nat.zero_le f)
  simp only [schwelleErreichtMit, decide_eq_true_eq] at h ⊢
  omega

/-- Befund (Satz 4): Regelmäßige Aufwendungen bis zum Betrag `f` (2026: 386,43 Euro) schmälern die
    Einkünfte eines Monats überhaupt nicht, für jeden Monat. -/
theorem aufwendungen_bis_f_zaehlen_nicht (f : Nat) (m : Monat) (h : m.aufwendungen ≤ f) :
    m.nettoMit f = m.einkuenfte := by
  simp only [Monat.nettoMit]
  omega

/-- Befund (Satz 3 und 4): Über dem Betrag `f` schmälert jeder weitere Cent Aufwendung den Monat um
    genau einen Cent. -/
theorem ueber_f_cent_fuer_cent (f e a v : Nat) (h : f ≤ a) :
    Monat.nettoMit f { vorAntrag := v, einkuenfte := e, aufwendungen := a + 1 } =
      Monat.nettoMit f { vorAntrag := v, einkuenfte := e, aufwendungen := a } - 1 := by
  simp only [Monat.nettoMit]
  omega

/-- Höhere Aufwendungen helfen auch mit Satz 4 nie (vgl. `hoehere_aufwendungen_nie_besser`). -/
theorem summeMit_aufwendungen_mono (f : Nat) (ms : List Monat) (x : Nat) :
    summeMit f (ms.map fun m => { m with aufwendungen := m.aufwendungen + x }) ≤ summeMit f ms := by
  induction ms with
  | nil => simp [summeMit]
  | cons m ms ih =>
    simp only [List.map, summeMit, Monat.nettoMit] at ih ⊢
    omega

/-- Höhere Einkünfte in jedem Monat machen die Summe nie kleiner (mit Satz 4). -/
theorem summeMit_einkuenfte_mono (f : Nat) (ms : List Monat) (x : Nat) :
    summeMit f ms ≤ summeMit f (ms.map fun m => { m with einkuenfte := m.einkuenfte + x }) := by
  induction ms with
  | nil => simp [summeMit]
  | cons m ms ih =>
    simp only [List.map, summeMit, Monat.nettoMit] at ih ⊢
    omega

/-- Befund (ausgewiesen: folgt aus der Definition): Mehr Einkommen in jedem Monat macht aus „erreicht“ nie „nicht erreicht“. -/
theorem mehr_einkommen_nie_schlechter (r : Richtsaetze) (f : Nat) (ms : List Monat) (x : Nat)
    (h : schwelleErreichtMit r f ms = true) :
    schwelleErreichtMit r f (ms.map fun m => { m with einkuenfte := m.einkuenfte + x }) = true := by
  have := summeMit_einkuenfte_mono f ms x
  simp only [schwelleErreichtMit, decide_eq_true_eq] at h ⊢
  omega

/-- Befund (Wahl der Monate, Folgerung aus VwGH Ra 2017/01/0127; ausgewiesen: folgt aus der Definition): Ersetzt der Fremde einen geltend gemachten Monat
    durch einen mit mindestens gleich hohem Nettobetrag, bleibt die Schwelle erreicht. Ob der neue
    Zeitraum zulässig ist (Satz 1), prüft `zeitraumZulaessig` getrennt. -/
theorem besserer_monat_nie_schlechter (r : Richtsaetze) (f : Nat) (m m' : Monat) (ms : List Monat)
    (hm : m.nettoMit f ≤ m'.nettoMit f) (h : schwelleErreichtMit r f (m :: ms) = true) :
    schwelleErreichtMit r f (m' :: ms) = true := by
  rw [schwelleErreichtMit, decide_eq_true_iff] at h ⊢
  simp only [summeMit] at h ⊢
  omega

/-- `summeMit` über eine verkettete Liste. -/
theorem summeMit_append (f : Nat) (as bs : List Monat) :
    summeMit f (as ++ bs) = summeMit f as + summeMit f bs := by
  induction as with
  | nil => simp [summeMit]
  | cons m ms ih => simp only [List.cons_append, summeMit, ih]; omega

/-- `n` gleiche Monate unmittelbar vor dem Antrag haben die `n`-fache Summe. -/
theorem summeMit_gleich (f e a n : Nat) :
    summeMit f ((List.range n).map fun i =>
        ({ vorAntrag := i + 1, einkuenfte := e, aufwendungen := a } : Monat)) =
      (n : Int) * ((e : Int) - ((a - f : Nat) : Int)) := by
  induction n with
  | zero => simp [summeMit]
  | succ n ih =>
    rw [List.range_succ, List.map_append, summeMit_append, ih]
    simp only [List.map, summeMit, Monat.nettoMit]
    push_cast
    rw [Int.add_mul, Int.one_mul, Int.add_zero]

/-- Notwendiges Monatseinkommen bei 36 gleichen Monaten mit den Aufwendungen `a` (Satz 2 bis 4): der
    Durchschnitt der Richtsätze, auf den Cent aufgerundet, plus der Teil der Aufwendungen über `f`. Diese
    Formel steht nicht im Gesetz; `gleichmaessig_genau` zeigt, dass sie dasselbe ergibt wie der
    Vergleich der Durchschnitte. -/
def mindesteinkommen (r : Richtsaetze) (f a : Nat) : Nat := (r.summe + 2) / 3 + (a - f)

/-- Befund: Bei 36 gleichen Monaten ist die Schwelle genau dann erreicht, wenn das Monatseinkommen
    mindestens `mindesteinkommen` beträgt, für alle Richtsätze, Einkommen, Aufwendungen und Beträge `f`. -/
theorem gleichmaessig_genau (r : Richtsaetze) (f e a : Nat) :
    schwelleErreichtMit r f (monate36 e a) = true ↔ mindesteinkommen r f a ≤ e := by
  have hs : summeMit f (monate36 e a) = (36 : Int) * ((e : Int) - ((a - f : Nat) : Int)) :=
    summeMit_gleich f e a 36
  rw [schwelleErreichtMit, decide_eq_true_iff, hs]
  simp only [mindesteinkommen, Richtsaetze.summe]
  omega

/-- Befund: 2026 (Richtsätze 2024 bis 2026, freie Station 386,43 Euro) braucht, wer 600 Euro Miete
    zahlt, bei 36 gleichen Monaten 1 480,35 Euro; ein Cent weniger genügt nicht. Ohne Satz 4 wären
    1 866,78 Euro nötig. -/
theorem miete600_genau :
    mindesteinkommen richtsaetze2024bis2026 freieStation2026 60000 = 148035 ∧
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 (monate36 148035 60000) = true ∧
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 (monate36 148034 60000) = false ∧
    mindesteinkommen richtsaetze2024bis2026 0 60000 = 186678 := by
  decide

/-- Befund: Eine Miete bis 386,43 Euro hebt die Schwelle 2026 nicht an: Mit 386,43 Euro Miete und ohne
    Miete reichen 1 266,78 Euro, mit 386,44 Euro braucht es einen Cent mehr. -/
theorem miete_bis_freie_station_genau :
    mindesteinkommen richtsaetze2024bis2026 freieStation2026 38643 = 126678 ∧
    mindesteinkommen richtsaetze2024bis2026 freieStation2026 0 = 126678 ∧
    mindesteinkommen richtsaetze2024bis2026 freieStation2026 38644 = 126679 := by
  decide

/-- Befund: Satz 4 ändert Ergebnisse. 1 500 Euro bei 600 Euro Miete reichen 2026 mit dem Betrag der
    freien Station, ohne ihn (`schwelleErreicht`) nicht. -/
theorem satz4_entscheidet :
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 (monate36 150000 60000) = true ∧
    schwelleErreicht richtsaetze2024bis2026 (monate36 150000 60000) = false := by
  decide

/-! ## Vergleich: „im Durchschnitt“ und „jeder Monat“ -/

/-- Strengere **Lesart** zum Vergleich (nicht der Wortlaut eines Rechtssatzes; zur Formel „durchgehend“ in
    VwGH-Rechtssätzen siehe `## Rechtsprechung` im Kopf): Jeder geltend gemachte Monat erreicht für sich
    den Durchschnitt der Richtsätze (`3 · Nettobetrag ≥ Summe der Richtsätze`). -/
def jederMonatErreicht (r : Richtsaetze) (f : Nat) (ms : List Monat) : Bool :=
  ms.all fun m => decide ((r.summe : Int) ≤ 3 * m.nettoMit f)

/-- Erreicht jeder Monat den Durchschnitt, ist die dreifache Summe mindestens Länge mal Summe der
    Richtsätze. -/
theorem jeder_monat_summe (r : Richtsaetze) (f : Nat) (ms : List Monat)
    (h : jederMonatErreicht r f ms = true) : (ms.length : Int) * r.summe ≤ 3 * summeMit f ms := by
  induction ms with
  | nil => simp [summeMit]
  | cons m ms ih =>
    simp only [jederMonatErreicht, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have := ih h.2
    simp only [List.length_cons, summeMit]
    push_cast
    rw [Int.add_mul, Int.one_mul]
    omega

/-- Befund: Die strengere Lesart („jeder Monat“) zieht die des Wortlauts („im Durchschnitt“) nach sich,
    für jeden Zeitraum von 36 Monaten. -/
theorem jeder_monat_dann_durchschnitt (r : Richtsaetze) (f : Nat) (ms : List Monat)
    (hl : ms.length = 36) (h : jederMonatErreicht r f ms = true) :
    schwelleErreichtMit r f ms = true := by
  have := jeder_monat_summe r f ms h
  rw [hl] at this
  simp only [schwelleErreichtMit, decide_eq_true_eq, Richtsaetze.summe] at this ⊢
  push_cast at this ⊢
  omega

/-- Ein schwankendes Einkommen: in den letzten 18 Monaten 1 600 Euro, davor 18 Monate 1 000 Euro,
    keine Aufwendungen. -/
def monateSchwankend : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := if i < 18 then 160000 else 100000, aufwendungen := 0 }

/-- Befund: Die beiden Lesarten gehen auseinander. Bei schwankendem Einkommen (Durchschnitt 1 300 Euro)
    ist der Durchschnitt der Richtsätze 2024 bis 2026 (1 266,78 Euro) erreicht, aber nicht in jedem
    Monat. -/
theorem durchschnitt_ohne_jeden_monat :
    zeitraumZulaessig monateSchwankend = true ∧
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 monateSchwankend = true ∧
    jederMonatErreicht richtsaetze2024bis2026 freieStation2026 monateSchwankend = false := by
  decide

/-- Beispiele (Review PR #880, Grenze der Lesart „jeder Monat“ beidseitig): Liegt jeder Monat genau auf dem Durchschnitt der
    Richtsätze (1 266,78 Euro, ohne Aufwendungen), ist sie erfüllt, einen Cent darunter nicht; mit 600 Euro Aufwendungen
    und dem Betrag nach Satz 4 (386,43 Euro) liegt die Grenze bei 1 480,35 Euro. Die 36 Monate in `monateSchwankend` haben
    zusammen 46 800 Euro, also im Durchschnitt 1 300 Euro. -/
example :
    jederMonatErreicht richtsaetze2024bis2026 0 (monate36 126678 0) = true ∧
    jederMonatErreicht richtsaetze2024bis2026 0 (monate36 126677 0) = false ∧
    jederMonatErreicht richtsaetze2024bis2026 freieStation2026 (monate36 148035 60000) = true ∧
    jederMonatErreicht richtsaetze2024bis2026 freieStation2026 (monate36 148034 60000) = false ∧
    summe monateSchwankend = 4680000 := by
  decide

/-! ## § 10 Abs 5 Satz 5: Unterhaltsansprüche nur über dem Existenzminimum des Verpflichteten -/

/-- § 10 Abs 5 Satz 5 mit § 291a EO: Von einem Unterhaltsanspruch (`anspruch`, Cent im Monat) zählt
    höchstens der Teil des Einkommens des Verpflichteten, der das pfändungsfreie Existenzminimum
    übersteigt. **Lesart** (Annahme 6): „nur der das pfändungsfreie Existenzminimum … übersteigende
    Einkommensteil“ ist `EO.Existenzminimum.pfaendbar` bei monatlicher Leistung mit dem Richtsatz
    `richtsatz`, dem Merkmal Sonderzahlungen `s`, `n` Unterhaltsberechtigten des Verpflichteten und seiner
    Berechnungsgrundlage `bg`; anrechenbar ist das Kleinere aus Anspruch und diesem Teil. Nur für einen
    Verpflichteten außerhalb des gemeinsamen Haushalts; `n` zählt den Fremden mit (Annahme 6). -/
def anrechenbarerUnterhalt (anspruch richtsatz : Nat) (s : Bool) (n bg : Nat) : Nat :=
  min anspruch (EO.Existenzminimum.pfaendbar .monat richtsatz s n bg)

/-- Befund (Satz 5): Liegt die Berechnungsgrundlage des Verpflichteten nicht über dem Richtsatz für
    Alleinstehende (auf 20 Euro abgerundet, § 291 Abs 2 EO), zählt vom Unterhaltsanspruch nichts, wie
    hoch er auch ist. -/
theorem verpflichteter_am_richtsatz_zaehlt_nichts (anspruch r : Nat) (s : Bool) (n bg : Nat)
    (h20 : bg % 2000 = 0) (h : bg ≤ r) : anrechenbarerUnterhalt anspruch r s n bg = 0 := by
  simp [anrechenbarerUnterhalt, EO.Existenzminimum.unter_richtsatz_nichts_pfaendbar r s n bg h20 h]

/-- Befund (Satz 5): Der anrechenbare Unterhalt sinkt nie, wenn der Verpflichtete mehr verdient, und
    übersteigt nie den Anspruch. -/
theorem unterhalt_monoton (anspruch r : Nat) (s : Bool) (n : Nat) {bg1 bg2 : Nat} (h : bg1 ≤ bg2) :
    anrechenbarerUnterhalt anspruch r s n bg1 ≤ anrechenbarerUnterhalt anspruch r s n bg2 ∧
    anrechenbarerUnterhalt anspruch r s n bg2 ≤ anspruch := by
  have := EO.Existenzminimum.pfaendbar_monoton .monat r s n h
  simp only [anrechenbarerUnterhalt]
  omega

/-- Beispiele (Richtsatz 2026, mit Sonderzahlungen, ein Unterhaltsberechtigter): Bei 1 300 Euro
    Berechnungsgrundlage des Verpflichteten zählt nichts, bei 3 000 Euro der pfändbare Teil: ein
    Anspruch von 200 Euro zählt ganz, einer von 1 500 Euro nur bis zum pfändbaren Teil. -/
theorem unterhalt_beispiele :
    anrechenbarerUnterhalt 50000 EO.Existenzminimum.richtsatz2026 true 1 130000 = 0 ∧
    anrechenbarerUnterhalt 20000 EO.Existenzminimum.richtsatz2026 true 1 300000 = 20000 ∧
    anrechenbarerUnterhalt 150000 EO.Existenzminimum.richtsatz2026 true 1 300000 =
      EO.Existenzminimum.pfaendbar .monat EO.Existenzminimum.richtsatz2026 true 1 300000 ∧
    EO.Existenzminimum.pfaendbar .monat EO.Existenzminimum.richtsatz2026 true 1 300000 < 150000 := by
  decide

/-! ## § 10 Abs 5 Satz 6: Kinderbetreuungsgeld in den letzten sechs Monaten -/

/-- § 10 Abs 5 Satz 6: Ein geltend gemachter Monat ist privilegiert, wenn er unter den letzten sechs vor
    dem Antrag liegt und in ihm Kinderbetreuungsgeld bezogen wird (`kbg` listet diese Monate, gezählt wie
    `Monat.vorAntrag`). Früherer Bezug ist nicht privilegiert. -/
def kbgMonat (kbg : List Nat) (m : Monat) : Bool :=
  decide (m.vorAntrag ≤ 6) && kbg.contains m.vorAntrag

/-- **Lesart A** zu Satz 6 („so gilt in dem Zeitraum in dem Kinderbetreuungsgeld bezogen wird, der
    Lebensunterhalt jedenfalls als hinreichend gesichert“): Ein privilegierter Monat zählt mindestens mit
    dem Durchschnitt der Richtsätze, mit seinem Nettobetrag, wenn dieser höher ist. Beitrag dreifach
    skaliert (`3 · Nettobetrag` gegen die Summe der drei Richtsätze). -/
def beitragA (r : Richtsaetze) (f : Nat) (kbg : List Nat) (m : Monat) : Int :=
  if kbgMonat kbg m then max (3 * m.nettoMit f) (r.summe : Int) else 3 * m.nettoMit f

/-- Summe der Beiträge nach Lesart A. -/
def summeA (r : Richtsaetze) (f : Nat) (kbg : List Nat) : List Monat → Int
  | [] => 0
  | m :: ms => beitragA r f kbg m + summeA r f kbg ms

/-- Lesart A: Die Summe der (dreifachen) Beiträge erreicht Länge mal Summe der Richtsätze. -/
def erreichtA (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat) : Bool :=
  decide ((ms.length : Int) * r.summe ≤ summeA r f kbg ms)

/-- Die nicht privilegierten Monate. -/
def ohneKbg (kbg : List Nat) (ms : List Monat) : List Monat := ms.filter fun m => !kbgMonat kbg m

/-- Der Durchschnitt aller geltend gemachten Monate erreicht den Durchschnitt der Richtsätze, ohne
    Rücksicht auf Satz 6 (bei 36 Monaten dasselbe wie `schwelleErreichtMit`, `durchschnittAlle_36`). -/
def durchschnittAlle (r : Richtsaetze) (f : Nat) (ms : List Monat) : Bool :=
  decide ((ms.length : Int) * r.summe ≤ 3 * summeMit f ms)

/-- **Lesart B** zu Satz 6: Privilegierte Monate werden aus dem Durchschnitt herausgenommen, die übrigen
    Monate müssen im Durchschnitt die Richtsätze erreichen; oder der Durchschnitt aller Monate reicht
    (Satz 6 begünstigt nur, „jedenfalls“; ohne diesen Zusatz könnte das Herausnehmen von Monaten mit hohem
    Einkommen schaden). -/
def erreichtB (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat) : Bool :=
  decide (((ohneKbg kbg ms).length : Int) * r.summe ≤ 3 * summeMit f (ohneKbg kbg ms))
    || durchschnittAlle r f ms

/-- Ausgewiesen: Bei 36 Monaten ist `durchschnittAlle` die Schwelle des Satzes 2 (mit Satz 4). -/
theorem durchschnittAlle_36 (r : Richtsaetze) (f : Nat) (ms : List Monat) (hl : ms.length = 36) :
    durchschnittAlle r f ms = schwelleErreichtMit r f ms := by
  simp only [durchschnittAlle, schwelleErreichtMit, hl, Richtsaetze.summe]
  apply decide_eq_decide.mpr
  push_cast
  omega

/-- Lesart A zählt jeden Monat mindestens mit seinem dreifachen Nettobetrag. -/
theorem summeA_ge (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat) :
    3 * summeMit f ms ≤ summeA r f kbg ms := by
  induction ms with
  | nil => simp [summeA, summeMit]
  | cons m ms ih =>
    have hb : 3 * m.nettoMit f ≤ beitragA r f kbg m := by
      unfold beitragA; split <;> omega
    simp only [summeA, summeMit]
    omega

/-- Hilfssatz: Länge mal Richtsätze minus Beiträge nach A ist höchstens der Fehlbetrag der übrigen
    Monate. -/
theorem summeA_abschaetzung (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat) :
    (ms.length : Int) * r.summe - summeA r f kbg ms ≤
      ((ohneKbg kbg ms).length : Int) * r.summe - 3 * summeMit f (ohneKbg kbg ms) := by
  induction ms with
  | nil => simp [summeA, ohneKbg, summeMit]
  | cons m ms ih =>
    simp only [ohneKbg] at ih ⊢
    cases hk : kbgMonat kbg m with
    | true =>
      have hb : (r.summe : Int) ≤ beitragA r f kbg m := by
        simp only [beitragA, hk, ite_true]; omega
      have e1 : ((ms.length + 1 : Nat) : Int) * r.summe = ms.length * r.summe + r.summe := by
        rw [Int.natCast_add, Int.add_mul, Int.natCast_one, Int.one_mul]
      simp only [List.filter_cons, hk, Bool.not_true, Bool.false_eq_true, ite_false,
        List.length_cons, summeA, e1]
      omega
    | false =>
      have hb : beitragA r f kbg m = 3 * m.nettoMit f := by simp [beitragA, hk]
      have e1 : ∀ k : Nat, ((k + 1 : Nat) : Int) * r.summe = k * r.summe + r.summe := by
        intro k; rw [Int.natCast_add, Int.add_mul, Int.natCast_one, Int.one_mul]
      simp only [List.filter_cons, hk, Bool.not_false, ite_true, List.length_cons, summeA, summeMit,
        e1, hb]
      omega

/-- Befund: Wer nach Lesart B (Herausnehmen) die Schwelle erreicht, erreicht sie auch nach Lesart A
    (Mindestens-Fiktion), für jeden Zeitraum. -/
theorem lesartB_dann_lesartA (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat)
    (h : erreichtB r f kbg ms = true) : erreichtA r f kbg ms = true := by
  have h1 := summeA_abschaetzung r f kbg ms
  have h2 := summeA_ge r f kbg ms
  simp only [erreichtA, erreichtB, durchschnittAlle, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Befund (ausgewiesen: Lesart B enthält den Durchschnitt aller Monate als Alternative): Kinderbetreuungsgeld schadet in
    beiden Lesarten nie: Wer ohne Satz 6 die Schwelle erreicht
    (Durchschnitt aller Monate), erreicht sie mit jeder Liste privilegierter Monate nach A und nach B. -/
theorem kbg_schadet_nie (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat)
    (h : durchschnittAlle r f ms = true) :
    erreichtA r f kbg ms = true ∧ erreichtB r f kbg ms = true := by
  have hb : erreichtB r f kbg ms = true := by simp [erreichtB, h]
  exact ⟨lesartB_dann_lesartA r f kbg ms hb, hb⟩

/-- Ausgewiesen (Rechnung mit der Definition): Ohne Kinderbetreuungsgeld ist Lesart A bei 36 Monaten
    die Schwelle des Satzes 2 (mit Satz 4). -/
theorem ohne_kbg_wie_satz2 (r : Richtsaetze) (f : Nat) (ms : List Monat) (hl : ms.length = 36) :
    erreichtA r f [] ms = schwelleErreichtMit r f ms := by
  have hs : ∀ l : List Monat, summeA r f [] l = 3 * summeMit f l := by
    intro l
    induction l with
    | nil => simp [summeA, summeMit]
    | cons m l ih =>
      simp only [summeA, summeMit, beitragA, kbgMonat, List.contains_nil, Bool.and_false,
        Bool.false_eq_true, ite_false, ih]
      omega
  simp only [erreichtA, schwelleErreichtMit, hs, hl, Richtsaetze.summe]
  apply decide_eq_decide.mpr
  push_cast
  omega

/-- Zeitraum mit Kinderbetreuungsgeld in den Monaten 1 und 2 vor dem Antrag: im Monat 1 3 000 Euro
    Einkünfte, im Monat 2 keine (wie das Kinderbetreuungsgeld selbst als Einkunft zählt, ist nicht
    modelliert), in den übrigen 34 Monaten 1 230 Euro, keine Aufwendungen. -/
def monateKbgGemischt : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := if i = 0 then 300000 else if i = 1 then 0 else 123000,
      aufwendungen := 0 }

/-- Befund: Die beiden Lesarten des Satzes 6 gehen auseinander. Mit Kinderbetreuungsgeld in den Monaten
    1 und 2 reicht der Zeitraum nach Lesart A (Monat 1 zählt mit 3 000 Euro, Monat 2 mit dem Durchschnitt
    der Richtsätze), nach Lesart B nicht (die übrigen 34 Monate liegen mit 1 230 Euro unter 1 266,78 Euro,
    und der Durchschnitt aller 36 Monate reicht auch nicht). Ohne Kinderbetreuungsgeld reicht er nach
    keiner; liegt der Bezug vor dem sechsten Monat vor dem Antrag (hier: Monate 7 bis 9), wirkt er nicht. -/
theorem kbg_lesarten :
    erreichtA richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt = true ∧
    erreichtB richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt = false ∧
    erreichtA richtsaetze2024bis2026 freieStation2026 [] monateKbgGemischt = false ∧
    erreichtB richtsaetze2024bis2026 freieStation2026 [] monateKbgGemischt = false ∧
    ohneKbg [7, 8, 9] monateKbgGemischt = monateKbgGemischt := by
  decide

/-- Zeitraum mit hohem Einkommen in den Monaten mit Kinderbetreuungsgeld: in den letzten drei Monaten
    2 000 Euro, in den übrigen 33 Monaten 1 250 Euro, keine Aufwendungen. -/
def monateKbg : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := if i < 3 then 200000 else 125000, aufwendungen := 0 }

/-- Befund (Beispiel zu `kbg_schadet_nie`): Ohne die Monate 1 bis 3 lägen die übrigen 33 Monate unter dem
    Durchschnitt der Richtsätze; der Durchschnitt aller 36 Monate reicht, also bleibt es nach beiden
    Lesarten erfüllt. -/
theorem kbg_schadet_nicht_beispiel :
    decide ((((ohneKbg [1, 2, 3] monateKbg).length : Int)) * richtsaetze2024bis2026.summe ≤
      3 * summeMit freieStation2026 (ohneKbg [1, 2, 3] monateKbg)) = false ∧
    erreichtA richtsaetze2024bis2026 freieStation2026 [1, 2, 3] monateKbg = true ∧
    erreichtB richtsaetze2024bis2026 freieStation2026 [1, 2, 3] monateKbg = true := by
  decide

/-- Zeitraum mit niedrigem Einkommen in den Monaten mit Kinderbetreuungsgeld: in den letzten sechs
    Monaten 500 Euro, in den 30 Monaten davor 1 300 Euro, keine Aufwendungen. -/
def monateKbgNiedrig : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := if i < 6 then 50000 else 130000, aufwendungen := 0 }

/-- Befund: Hier wirkt Satz 6 nach beiden Lesarten: Ohne Kinderbetreuungsgeld reicht der Zeitraum nicht,
    mit Kinderbetreuungsgeld in allen sechs letzten Monaten nach A und nach B. -/
theorem kbg_rettet :
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 monateKbgNiedrig = false ∧
    erreichtA richtsaetze2024bis2026 freieStation2026 [1, 2, 3, 4, 5, 6] monateKbgNiedrig = true ∧
    erreichtB richtsaetze2024bis2026 freieStation2026 [1, 2, 3, 4, 5, 6] monateKbgNiedrig = true := by
  decide

/-- Beispiel (Review PR #880, Grenze „die letzten sechs Monate“ beidseitig): Ein Monat mit Kinderbetreuungsgeld ist privilegiert,
    wenn er der sechste Monat vor dem Antrag ist, nicht, wenn er der siebte ist; ein Monat ohne Bezug ist es nie. -/
example :
    kbgMonat [6] ⟨6, 0, 0⟩ = true ∧ kbgMonat [7] ⟨7, 0, 0⟩ = false ∧ kbgMonat [5] ⟨6, 0, 0⟩ = false ∧
    kbgMonat [] ⟨1, 0, 0⟩ = false ∧ kbgMonat [1] ⟨1, 0, 0⟩ = true := by
  decide

/-- Beispiele (Review PR #880, Aufrunden und Grenzen der Lesarten zu Satz 6): Die drei Richtsätze 2024 bis 2026 haben einen
    durch drei teilbaren Wert (380 034 Cent); bei Richtsätzen von 1 000,00, 1 000,00 und 1 000,01 Euro ist der Durchschnitt
    1 000,0033… Euro, und es braucht 1 000,01 Euro. Lesart A, Lesart B und der Durchschnitt aller Monate sind ohne
    Kinderbetreuungsgeld genau an der Schwelle erfüllt, einen Cent darunter nicht. -/
example :
    let r : Richtsaetze := ⟨100000, 100000, 100001⟩
    mindesteinkommen r 0 0 = 100001 ∧ schwelleErreichtMit r 0 (monate36 100000 0) = false ∧
    schwelleErreichtMit r 0 (monate36 100001 0) = true ∧
    erreichtA richtsaetze2024bis2026 0 [] (monate36 126678 0) = true ∧
    erreichtA richtsaetze2024bis2026 0 [] (monate36 126677 0) = false ∧
    erreichtB richtsaetze2024bis2026 0 [] (monate36 126678 0) = true ∧
    erreichtB richtsaetze2024bis2026 0 [] (monate36 126677 0) = false ∧
    durchschnittAlle richtsaetze2024bis2026 0 (monate36 126678 0) = true ∧
    durchschnittAlle richtsaetze2024bis2026 0 (monate36 126677 0) = false ∧
    summe [] = 0 ∧ summeMit 0 [] = 0 ∧ summeA richtsaetze2024bis2026 0 [] [] = 0 ∧
    -- Monate 1 und 2 mit Kinderbetreuungsgeld und ohne Einkünfte, die übrigen 34 Monate genau (Lesart B) auf dem Durchschnitt:
    let kbgMonate (e : Nat) : List Monat :=
      (List.range 36).map fun i => { vorAntrag := i + 1, einkuenfte := if i < 2 then 0 else e, aufwendungen := 0 }
    erreichtB richtsaetze2024bis2026 0 [1, 2] (kbgMonate 126678) = true ∧
    erreichtB richtsaetze2024bis2026 0 [1, 2] (kbgMonate 126677) = false ∧
    erreichtA richtsaetze2024bis2026 0 [1, 2] (kbgMonate 126678) = true ∧
    erreichtA richtsaetze2024bis2026 0 [1, 2] (kbgMonate 126677) = false := by
  decide

/-! ## Gesamtprüfung nach § 10 Abs 1 Z 7, Abs 1b und Abs 5 -/

/-- Ergebnis der Prüfung des Lebensunterhalts mit allen modellierten Sätzen des Abs 5. -/
inductive Ergebnis where
  /-- Abs 5 erfüllt (nach beiden Lesarten des Satzes 6). -/
  | gesichert
  /-- Abs 5 nicht nach beiden Lesarten des Satzes 6 erfüllt, aber der Fremde kann den Lebensunterhalt aus
      nicht zu vertretenden Gründen dauerhaft nicht sichern (Abs 1 Z 7 zweiter Fall, Abs 1b; Wertung `ja`). -/
  | unverschuldet
  /-- Erfüllt nach Lesart A des Satzes 6, nicht nach Lesart B: offen. -/
  | offenLesartSatz6
  /-- Abs 5 nicht erfüllt, die Wertung nach Abs 1b ist offen. -/
  | offenAbs1b
  /-- Abs 5 nicht erfüllt und Abs 1b verneint. -/
  | nichtGesichert
  deriving DecidableEq, Repr

open Grundlagen.Wertung in
/-- § 10 Abs 1 Z 7, Abs 1b und Abs 5 Satz 1 bis 4 und 6: Zeitraum zulässig (Satz 1), ohne Sozialhilfe im
    geltend gemachten Zeitraum (Satz 2, Tatsache, VwGH: in wirtschaftlicher Betrachtungsweise) und
    Schwelle erreicht (Satz 2 bis 4, mit Satz 6 in beiden Lesarten); sonst die Wertung nach Abs 1b
    (`unverschuldet`: Behinderung oder dauerhafte schwerwiegende Krankheit u. a., keine Voreinstellung).
    Satz 5 (Unterhaltsansprüche) geht über `anrechenbarerUnterhalt` in die Einkünfte ein. -/
def pruefen (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat) (ohneSozialhilfe : Bool)
    (unverschuldet : Wertung) : Ergebnis :=
  if zeitraumZulaessig ms && ohneSozialhilfe && erreichtB r f kbg ms then .gesichert
  else if unverschuldet = .ja then .unverschuldet
  else if zeitraumZulaessig ms && ohneSozialhilfe && erreichtA r f kbg ms then .offenLesartSatz6
  else if unverschuldet = .offen then .offenAbs1b
  else .nichtGesichert

open Grundlagen.Wertung in
/-- Befund: Ein offenes Ergebnis ist nie „gesichert“: Wo `pruefen` `gesichert` liefert, ist der Zeitraum
    zulässig, ohne Sozialhilfe und die Schwelle nach beiden Lesarten des Satzes 6 erreicht. -/
theorem gesichert_nur_wenn_beide_lesarten (r : Richtsaetze) (f : Nat) (kbg : List Nat)
    (ms : List Monat) (o : Bool) (w : Wertung) (h : pruefen r f kbg ms o w = .gesichert) :
    zeitraumZulaessig ms = true ∧ o = true ∧ erreichtB r f kbg ms = true ∧
      erreichtA r f kbg ms = true := by
  have hBA := lesartB_dann_lesartA r f kbg ms
  unfold pruefen at h
  cases w <;> cases hz : zeitraumZulaessig ms <;> cases o <;> cases hB : erreichtB r f kbg ms <;>
    cases hA : erreichtA r f kbg ms <;> simp_all

open Grundlagen.Wertung in
/-- Befund: Kinderbetreuungsgeld macht aus „gesichert“ nie etwas anderes: Ist der Lebensunterhalt ohne
    privilegierte Monate gesichert, dann mit jeder Liste `kbg`. -/
theorem pruefen_kbg_schadet_nie (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat)
    (o : Bool) (w : Wertung) (h : pruefen r f [] ms o w = .gesichert) :
    pruefen r f kbg ms o w = .gesichert := by
  obtain ⟨hz, ho, hB, _⟩ := gesichert_nur_wenn_beide_lesarten r f [] ms o w h
  have hl : ohneKbg [] ms = ms := by
    simp [ohneKbg, kbgMonat]
  have hd : durchschnittAlle r f ms = true := by
    simp only [erreichtB, hl, Bool.or_eq_true] at hB
    rcases hB with hB | hB
    · simpa [durchschnittAlle] using hB
    · exact hB
  have hk := (kbg_schadet_nie r f kbg ms hd).2
  simp [pruefen, hz, ho, hk]

open Grundlagen.Wertung in
/-- Beispiele für jeden Ausgang von `pruefen`. -/
theorem pruefen_ausgaenge :
    pruefen richtsaetze2024bis2026 freieStation2026 [] (monate36 150000 60000) true .nein
      = .gesichert ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt true .nein
      = .offenLesartSatz6 ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [] (monate36 100000 60000) true .ja
      = .unverschuldet ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [] (monate36 100000 60000) true .offen
      = .offenAbs1b ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [] (monate36 150000 60000) false .nein
      = .nichtGesichert := by
  decide

open Grundlagen.Wertung in
/-- Beispiel (Review PR #880): Ein unzulässiger Zeitraum (hier ein Monat 73 Monate vor dem Antrag statt des Monats 36) ist
    auch bei höchstem Einkommen nicht „gesichert“, ohne Kinderbetreuungsgeld und mit offener Wertung nach Abs 1b offen. -/
example :
    let ungueltig := (monate36 300000 0).map fun m => if m.vorAntrag = 36 then { m with vorAntrag := 73 } else m
    pruefen richtsaetze2024bis2026 freieStation2026 [] ungueltig true .nein = .nichtGesichert ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [] ungueltig true .offen = .offenAbs1b ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [] (monate36 300000 0) true .nein = .gesichert := by
  decide

open Grundlagen.Wertung in
/-- Beispiele (Review PR #880): Ein unzulässiger Zeitraum macht auch bei Kinderbetreuungsgeld nichts „offen“. Im Zeitraum von
    `monateKbgGemischt` geht die Lesart A auf (Monate 1 und 2 mit Kinderbetreuungsgeld); setzt man aber den ältesten Monat
    auf 100 Monate vor dem Antrag (mehr als 72), ist der Zeitraum unzulässig und das Ergebnis `nichtGesichert`. Ebenso bei
    Sozialhilfebezug im Zeitraum. Mit zulässigem Zeitraum und ohne Sozialhilfe bleibt es `offenLesartSatz6`. -/
example :
    let ungueltig := monateKbgGemischt.map fun m => if m.vorAntrag = 36 then { m with vorAntrag := 100 } else m
    zeitraumZulaessig ungueltig = false ∧ erreichtA richtsaetze2024bis2026 freieStation2026 [1, 2] ungueltig = true ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] ungueltig true .nein = .nichtGesichert ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt false .nein = .nichtGesichert ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt true .nein = .offenLesartSatz6 := by
  decide

/-! ## Schnittstelle für die Offen-Ausgänge (`Grundlagen.WertungSchnittstelle`) -/

section Schnittstelle
open Grundlagen.WertungSchnittstelle
open Grundlagen.Wertung (Wertung)

/-- Verfeinerung für `Ergebnis`: `offenAbs1b` (offene Wertung nach Abs 1b) kann zu jedem Ausgang werden; `offenLesartSatz6`
    (offen, weil die Lesarten des Satzes 6 auseinandergehen) wird durch die Wertung nach Abs 1b nur zu `unverschuldet`, sonst
    bleibt es; alle übrigen Ausgänge sind entschieden. -/
instance : Verfeinerbar Ergebnis :=
  ⟨fun a b => a = .offenAbs1b ∨ (a = .offenLesartSatz6 ∧ b = .unverschuldet) ∨ a = b,
   fun a => a ≠ .offenAbs1b ∧ a ≠ .offenLesartSatz6⟩

/-- **Satz (Monotonie, Schnittstelle):** Für alle Tatsachen ist `pruefen` als Funktion der Wertung nach Abs 1b monoton: Wer sie
    entscheidet, ändert kein entschiedenes Ergebnis. Exakt ist der Offen-Ausgang nicht: `offenLesartSatz6` bleibt bei der Wertung
    `nein` offen, denn er hängt an der Lesart des Satzes 6, nicht an der Wertung (Beispiel unten). -/
theorem pruefen_monoton (r : Richtsaetze) (f : Nat) (kbg : List Nat) (ms : List Monat) (o : Bool) :
    Monoton (pruefen r f kbg ms o) := by
  intro v v' h
  show pruefen r f kbg ms o v = .offenAbs1b ∨
    (pruefen r f kbg ms o v = .offenLesartSatz6 ∧ pruefen r f kbg ms o v' = .unverschuldet) ∨
    pruefen r f kbg ms o v = pruefen r f kbg ms o v'
  rcases h with h | h
  · subst h
    unfold pruefen
    cases zeitraumZulaessig ms <;> cases o <;> cases erreichtB r f kbg ms <;> cases erreichtA r f kbg ms <;>
      cases v' <;> simp
  · subst h; exact Or.inr (Or.inr rfl)

/-- Beispiel (Review PR #880): Entschieden sind `gesichert`, `unverschuldet` und `nichtGesichert`; offen sind `offenLesartSatz6`
    und `offenAbs1b` (Instanz `Verfeinerbar Ergebnis`). -/
example :
    Verfeinerbar.Entschieden Ergebnis.gesichert ∧ Verfeinerbar.Entschieden Ergebnis.unverschuldet ∧
    Verfeinerbar.Entschieden Ergebnis.nichtGesichert ∧ ¬ Verfeinerbar.Entschieden Ergebnis.offenLesartSatz6 ∧
    ¬ Verfeinerbar.Entschieden Ergebnis.offenAbs1b := by
  simp [Verfeinerbar.Entschieden]

/-- `pruefen_monoton` an einem Zeitraum, in dem die Lesarten des Satzes 6 auseinandergehen: mit der Wertung `ja` unverschuldet,
    mit `nein` bleibt es bei `offenLesartSatz6`. -/
example : pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt true .offen = .offenLesartSatz6 ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt true .ja = .unverschuldet ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2] monateKbgGemischt true .nein = .offenLesartSatz6 := by
  decide

end Schnittstelle

end AustrianLawLean.StbG.Lebensunterhalt
