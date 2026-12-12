# Review vom 10. Dezember 2026: BPGG Einstufung und Anpassung

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, AGENTS.md Abschnitt 3 und PAKET.md („Häufige Fehler“,
„Grenzen beidseitig absichern“). Gegenstand: `AustrianLawLean/BPGG/Einstufung.lean`, `AustrianLawLean/BPGG/Anpassung.lean`,
`AustrianLawLean/Fragen/Pflegegeld.lean` (alle neu), die Änderung im Kopf von `AustrianLawLean/BPGG/Pflegegeld.lean` und die
Integration (`stand.json`, `site/module.md`, `site/befunde.md`, `site/build.py`, `AustrianLawLean.lean`).

Vorgehen: Normtexte und Rechtssätze über das RIS-Gate gelesen (17 Abfragen, siehe unten), jede Aussage in Kopf, Docstrings
und Fragen gegen den Lean-Satz gelesen, Verdachtsfälle in einer Testdatei unter `/tmp` mit `decide` nachgerechnet.
`lake build AustrianLawLean.Fragen.Pflegegeld --wfail` (baut alle drei neuen Module) ist grün; kein `sorry`, `axiom`,
`native_decide`, `#exit`, keine Bool-Voreinstellung `true`/`false` in den neuen Dateien.

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine gefunden. Geprüft wurden insbesondere `runden10` (halbe 10 Cent werden aufgerundet, wie § 18 Abs 4), `runden10_abstand`
(beide Richtungen in Worten und mit Zahlen nachgelesen), `Visus.hoechstens` („kleiner oder gleich“ als `≤` per
Kreuzmultiplikation), `zuschlagStunden` (Altersgrenzen 7 und 15 nach „bis zum vollendeten“/„ab dem vollendeten“),
`rollstuhlNr` (`14 ≤ alter`) und `sehNrAb3` (`3 ≤ alter`).

## Klasse 2: Direkte sachliche Widersprüche

Keine gefunden.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 `keine_addition` zeigt den Unterschied zur Addition nicht

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:489-495` (`keine_addition`), Befund im Kopf Zeilen 152-154, Frage
  `AustrianLawLean/Fragen/Pflegegeld.lean:54-62` (`frage_blind_keine_addition`).
* **Behauptung:** Rechtsprechungssatz zu RS0113680: Eine blinde Person mit 150 oder 170 Stunden bekommt Stufe 4, „die Stunden
  kommen nicht zur Mindesteinstufung hinzu“; die Frage antwortet auf „Werden die 150 Stunden … dazugezählt?“ mit „Nein … es
  bleibt also bei Stufe 4“.
* **Was Lean zeigt:** Nur, dass `einstufen` Stufe 4 ergibt. Dasselbe Ergebnis käme aber auch mit Addition heraus. RS0113680
  verbietet nach seinem Wortlaut „eine Addition der bei dieser funktionellen Beurteilung ermittelten Stundenwerte mit den der
  Mindesteinstufung zugrunde liegenden Zeitwerten“. Stufe 4 liegt bei mehr als 160 Stunden. Addiert man, kommt man auf mehr als
  310 bzw. 330 Stunden, und ohne Merkmal der Stufen 5 bis 7 ist das nach § 4 Abs 2 trotzdem Stufe 4. In der Testdatei geprüft:
  `stufe { minutenMonat := stunden 150 + stunden 160 + 1 } = .s4` und ebenso mit 170 Stunden, beides per `decide`.
  Beide Beispiele passen also zu beiden Lesarten. Der Satz zeigt in Wahrheit nur die Höchstregel des § 4a Abs 7 und keine
  Aussage, die über den Gesetzestext hinausgeht (AGENTS.md 3.2, „Rechtsprechung vs. Gesetzessatz“).
* **Gegenbeispiel, das unterscheidet (geprüft):** blind, 150 Stunden, `ausserordentlicherAufwand := true`. Das Modell gibt
  Stufe 4 (`einstufen (erwachsen { minutenMonat := stunden 150, ausserordentlicherAufwand := true } blinderBefund) = .fest .s4`).
  Mit Addition wäre es Stufe 5 (`stufe { minutenMonat := stunden 150 + stunden 160 + 1, ausserordentlicherAufwand := true } = .s5`).
  Vorschlag: eine Additionsfunktion als Gegenlesart anlegen und `modell ≠ addition` an diesem Fall beweisen, dann auch die
  Frage auf diesen Fall stellen.

### 3.2 „Hilfe allein reicht nie für Pflegegeld“ übersieht § 4a und den Erschwerniszuschlag

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:137-142` (Befund im Kopf), `:239-243` (`nur_hilfe_keine_stufe`);
  `site/befunde.md:286` („Wer nur bei den fünf Hilfsverrichtungen Hilfe braucht, kommt auf höchstens 50 Stunden und damit nie
  auf Stufe 1“); `AustrianLawLean/Fragen/Pflegegeld.lean:15-26` (`frage_nur_hilfe`, Antwort „Nein“, Annahme nur „keine
  Betreuung“).
* **Was Lean zeigt:** `nur_hilfe_keine_stufe` rechnet nur `Pflegegeld.stufe` aus den Hilfeminuten, also ohne Zuschlag und ohne
  Mindesteinstufung. Das eigene Modell `einstufen` desselben Moduls gibt bei reiner Hilfe aber eine Stufe:
  * 78 Jahre, nur Hilfe bei allen fünf Verrichtungen (50 Stunden), Verhaltensstörung `.ja`, `keinBefund`: `.fest .s1`
    (50 + 45 = 95 Stunden);
  * dasselbe mit `blinderBefund` und Verhaltensstörung `.nein`: `.fest .s4` (§ 4a Abs 5);
  * mit offener Verhaltensstörung: `.offen .keine .s1`.

  Alle drei Werte sind in der Testdatei mit `decide` geprüft. Dass eine blinde Person ohne jede Betreuung mindestens Stufe 4
  hat, folgt unmittelbar aus dem Wortlaut des § 4a Abs 5 („Bei blinden Personen ist mindestens ein Pflegebedarf entsprechend
  der Stufe 4 anzunehmen“).
* **Vorschlag:** In den Befund, auf die Startseite und in die Annahme der Frage gehört „ohne Erschwerniszuschlag und ohne
  Mindesteinstufung nach § 4a“. Alternativ den Satz über `einstufen` mit diesen Annahmen formulieren
  (`f.befund = keinBefund`, Zuschlag greift nicht).

### 3.3 „nie unter der Mindeststufe“ ohne die Annahme der sechs Monate

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:154-155` (Befund: „Allgemein liegt die Einstufung nie unter § 4 und nie unter
  der Mindeststufe (`nie_unter_paragraph4_und_mindeststufe`)“).
* **Was Lean zeigt:** Der Satz (Zeilen 556-562) hat die Hypothese `h : f.bedarf.dauertSechsMonate = true`; im Docstring steht
  sie, im Befund fehlt sie. Ohne diese Annahme ist die Aussage über die Mindeststufe falsch, und das Gegenbeispiel steht in
  derselben Datei: `ohne_sechs_monate_keine_stufe` (Zeilen 654-659) gibt einer blinden Person `.keine`, obwohl
  `mindestAus 50 blinderBefund false false = 4` (geprüft). Der Befund muss „bei voraussichtlich sechsmonatigem
  Pflegebedarf“ nennen. Das gilt umso mehr, als Annahme 5 eine **Lesart** ist.

## Klasse 4: Kleinere Unschärfen

### 4.1 Erschwerniszuschlag für Kinder: geltende Fundstelle ist § 8 Kinder-Einstufungsverordnung

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:35-40` (Zitat § 1 Abs 5 EinstV), `:254-258` (`zuschlagStunden`, Docstring
  „§ 1 Abs 5 und 6 EinstV“), `:184-186` (Nicht modelliert: „die Kinder-Einstufungsverordnung im Einzelnen“);
  `AustrianLawLean/Fragen/Pflegegeld.lean:44-45` („75 Stunden Erschwerniszuschlag (§ 1 Abs 5 EinstV)“).
* **Befund:** Nach § 1 Abs 1 ist die Kinder-Einstufungsverordnung für Kinder und Jugendliche bis zum vollendeten 15. Lebensjahr
  anzuwenden. Sie regelt den Zuschlag selbst, in § 8 (Gesetzesnummer 20009626, Fassung 10. 12. 2026): „Bei der Festsetzung
  des Pflegebedarfes sind für schwerst behinderte Kinder und Jugendliche unter den Voraussetzungen des § 4 Abs. 3 und 4 BPGG
  zusätzlich folgende auf einen Monat bezogene fixe Zeitwerte als Erschwerniszuschlag zu berücksichtigen: 1. bis zum
  vollendeten 7. Lebensjahr 50 Stunden 2. ab dem vollendeten 7. Lebensjahr bis zum vollendeten 15. Lebensjahr 75 Stunden.“
  Nach ihrem § 9 sind von der EinstV nur die §§ 3 bis 7 anzuwenden. Die Zahlen sind dieselben wie in § 1 Abs 5 EinstV (dort
  wortgleich geprüft), am Rechenergebnis ändert sich also nichts. Für Kinder fehlt aber die maßgebliche Fundstelle. Außerdem
  widerspricht das dem Kopf selbst, der bei der Hilfe sagt: „für Kinder gilt die Kinder-Einstufungsverordnung“. Vorschlag:
  § 8 Kinder-EinstV (`NOR…` aus `ris.py`) zitieren und in `stand.json` eintragen; die Frage auf § 8 Kinder-EinstV umstellen.

### 4.2 RS0126397 trägt die positive Formel nicht

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:109-115` und Docstring `Mindestbefund.obereExtremitaeten` (`:282`).
* **Befund:** Dem Kopf nach liegt ein deutlicher Ausfall vor, „wenn ein selbständiger Transfer in und aus dem Rollstuhl nicht
  mehr möglich ist“, und „die Übertragung auf § 4a Abs 3 BPGG steht in RS0126397“. RS0126397 sagt aber nur die Gegenrichtung:
  Ein deutlicher Ausfall „liegt jedenfalls dann nicht vor, wenn dem Betroffenen der selbständige Transfer in und aus dem
  Rollstuhl im Regelfall möglich ist und er nur beim gelegentlichen Auftreten von Spasmen fremder Hilfe beim Transfer bedarf“.
  Die positive Formel steht in RS0107432 (zu § 8 Z 3 EinstV aF; das RIS führt dort als Norm auch BPGG § 4a Abs 3). Das Modell
  entscheidet die Wertung nicht, der Code ist also nicht betroffen. Nur die Zuschreibung ist nach der Regel der Wortlauttreue
  zu ungenau.

### 4.3 „genau die Stufe des Moduls `Pflegegeld`“ ohne „mit Zuschlag“

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:156` (Befund) gegenüber `:564-567` (`ohne_befund_wie_paragraph4`).
* **Befund:** Der Satz beweist `gesamtNr f o = (stufe (mitZuschlag f (zuschlagGreift f o))).nr`, also die Stufe *mit*
  Erschwerniszuschlag. Der Docstring sagt das, der Befund im Kopf nicht. Gegenbeispiel zum Befund: Bei
  `demenzFall .ja` gibt `Pflegegeld.stufe` aus 80 Stunden Stufe 1, `einstufen` aber Stufe 3 (`zuschlag_demenz`).

### 4.4 Grenzen der Sehleistung nur teilweise beidseitig

* **Ort:** `AustrianLawLean/BPGG/Einstufung.lean:505-511` (`visus_grenzen`).
* **Befund:** Von den acht Schwellen in `sehbehindert` und `blind` sind nur drei beidseitig genau an der Grenze abgesichert:
  0,05 ohne Einschränkung, 0,3 mit Hemianopsie (die nennt der Docstring nicht) und 0,02 ohne Einschränkung. Es fehlen
  `sehbehindert` mit Quadrantenanopsie (0,1) und röhrenförmig (1,0) sowie `blind` mit Quadrantenanopsie (0,03), Hemianopsie
  (0,06) und röhrenförmig (0,1). Die Werte 2/60 und 4/60 in `blind_lesarten_verschieden` liegen nicht auf der Grenze. Beispiele,
  die in der Testdatei durchgehen: `blind ⟨3, 100⟩ .quadrantenanopsie = true ∧ blind ⟨31, 1000⟩ .quadrantenanopsie = false`,
  `sehbehindert ⟨1, 1⟩ .roehrenfoermig = true ∧ sehbehindert ⟨1001, 1000⟩ .roehrenfoermig = false`. Ähnlich bei den
  Zuschlagsstunden: Sie sind über `zuschlag_alter_grenzen` genau festgelegt, aber kein Rechenbeispiel prüft die Minuten von
  `mitZuschlag` genau. Die Stufenbeispiele (90, 125, 175 Stunden) liegen mitten in ihrem Stundenband und würden auch eine
  um einige Stunden verschobene Zahl hinnehmen. Vorschlag: `(mitZuschlag (jugendFall 14 .nein) true).minutenMonat = stunden 175`
  und Gegenstücke für 5 und 80 Jahre.

### 4.5 Anpassung: „kein Betrag sinkt“ nur für Beträge auf volle 10 Cent

* **Ort:** `AustrianLawLean/BPGG/Anpassung.lean:63-66` (Befund) und `:186-188` (`anpassen_sinkt_nicht`).
* **Befund:** Laut Befund sinkt nach beliebig vielen Anpassungen „kein Betrag“. Der Satz gilt aber nur für einen Schritt und nur
  für Beträge `10 * k`. Bei anderen Beträgen ist er falsch, etwa `anpassen 1000 14 = 10`. Alle Beträge des Modells
  (Grundbeträge, Ausgaben von `anpassenBetraege`) lauten auf volle 10 Cent, für die Rechnung ist das also folgenlos. Der Befund
  sollte die Bedingung trotzdem nennen, wie es der Docstring tut.

## Geprüft und in Ordnung

* **Wortlaut im RIS (Fassung 10. 12. 2026):** BPGG § 4 Abs 3 bis 7 (`NOR40168007`), § 4a Abs 1 bis 7 (`NOR40019285`), § 5
  Abs 1 bis 3 samt Anmerkungen 1 bis 7 (`NOR40215950`), § 18 Abs 4 (`NOR40205189`); EinstV § 1 Abs 5 und 6
  (`NOR40248558`), § 2 Abs 2 und 3 (`NOR40103104`); Kinder-EinstV § 1 Abs 1 (`NOR40186511`); Anpassungsfaktor-Verordnungen
  2024 (1,097, `NOR40256378`), 2026 (1,027, `NOR40272341`) und 2027 (1,034, BGBl. II Nr. 308/2026, `NOR40281407`). Alle Zitate
  in den Köpfen sind wörtlich. Die Gesetzesnummern 10009142 (EinstV), 20009626 (Kinder-EinstV), 20012380, 20012989 und
  20013319 stimmen.
* **Rechtssätze im Wortlaut gelesen:** RS0113680, RS0113004 (Normen: BPGG § 4a Abs 4 bis 6; zuletzt 10 ObS 45/26d,
  30. 6. 2026), RS0126109 (zuletzt 10 ObS 70/26f), RS0109574, RS0115589, RS0114271, RS0107432, RS0126397. Die Zitate stimmen;
  zu RS0126397 siehe 4.2.
* **Spannung „Keine Mindesteinstufung nach dem Sehvermögen vor dem dritten Geburtstag“:** belegt und im richtigen Format.
  `kind_unter_drei` zeigt `mindestWortlaut ≠ mindestAus` an der Grenze 2/3 Jahre. Das ist ein echter Rechtsprechungssatz
  (Einschränkung, die über den Wortlaut hinausgeht).
* **Alle 49 Beträge 2020 bis 2026** in `festgestellt` stimmen einzeln mit den Anmerkungen zu § 5 Abs 1 überein.
  `regel_trifft_verordnungen` deckt damit auch die Faktoren 2020 bis 2023 und 2025 ab. Deren Verordnungstexte wurden nicht
  einzeln abgerufen, ein falscher Faktor ließe die Beträge aber praktisch sicher abweichen.
* **Nachgerechnet:** `betraege2027Rechnung` (alle sieben Stufen, Restcents 1,08 / 3,02 / 4,84 / 0,9 / 3,46 / 0,36 / 0,32 unter
  5, also abgerundet), `faktor_2026_eindeutig` (1026 ergibt 221270, 1028 ergibt 221700), `rundung_2024_stufe1` (191,975 Euro),
  `einmal_runden_anders` (Stufen 1, 3, 4, 6 und 7 weichen ab, also fünf von sieben, wie behauptet), Blindheit
  Dezimalzahl/Bruch (1/60 < 0,02; 2/60 > 0,03; 4/60 > 0,06; 6/60 = 0,1), `blind_dann_sehbehindert`, `fuenfzehnter_geburtstag`
  (175/145/100 Stunden → Stufe 4/3/2), `zuschlag_demenz`, `kinder_zwei_einschraenkungen`, `offen_beispiele`, `hoehere_einstufung_gebuehrt`.
* **2027 korrekt als Anwendung ausgewiesen:** Der geltende Wert bleibt `Pflegegeld.betraege2026`, Fundstelle des Faktors
  geprüft. Im BPGG (§ 49, Fassung 10. 12. 2026) steht keine Sonderregel, die die Anpassung 2027 aussetzt oder ändert.
  `kein_faktor_2028` gibt `none`, keinen hochgerechneten Wert.
* **Wertungen:** `Fall.verhaltensstoerung` und `Mindestbefund.rollstuhl` ohne Voreinstellung,
  `obereExtremitaeten := .offen`. `einstufen` hat einen Offen-Ausgang. `im_bereich` und `fest_bleibt` beweisen, was der
  Befund sagt (mit den `⊑`-Hypothesen).
* **Hilfe für Kinder:** Auch § 4 Abs 3 der Kinder-EinstV deckelt die Hilfe auf „insgesamt höchstens 50 Stunden“. „bis zu 50
  Stunden je Verrichtung“ im Abschnitt „Nicht modelliert“ ist Wortlaut.
* **Integration:** Die Einträge in `stand.json` (§ 4, § 5 ergänzt; § 4a, § 18, EinstV §§ 1, 2, Kinder-EinstV § 1, acht
  Faktor-Verordnungen, drei Judikatur-Normen) passen zu den Köpfen. `AustrianLawLean.lean` importiert alle drei Module.
  `site/module.md` nennt nur existierende Sätze. `site/build.py` hat `"Pflegegeld": 2` neu und ohne Doppelung; `BPGG` steht
  in `THEMA_GESETZ` schon unter Thema 2. Die Zahlen auf der Startseite (`site/befunde.md`) stimmen, zur Hilfe siehe 3.2.
  Hinweis ohne Fundcharakter: RS0126109 (BPGG § 4 Abs 6) hat 2026 eine neue Entscheidung; ein Eintrag „BPGG §4 Abs6“ in
  `stand.json` → `judikatur` würde ihn beobachten.

## Nicht geprüft

* Die Titelsuche „Kalenderjahr 2027“ im Kopf von `Anpassung.lean` (ob die Feststellungsverordnung nach § 5 Abs 3 für 2027
  wirklich fehlt).
* Die Wortlaute der Faktor-Verordnungen 2020 bis 2023 und 2025 (nur indirekt über die 49 Beträge).
* Das Datum „in Kraft seit 1. Jänner 2023“ bei EinstV § 1.
* Art. 3 § 1 der Verordnung BGBl. II Nr. 263/2025 (vorbestehend in `Pflegegeld.lean`).
* Ob das Erreichen des 15. Lebensjahres eine „wesentliche Veränderung“ nach § 9 Abs 4 BPGG ist. Das wäre für die Prosa zu
  `fuenfzehnter_geburtstag` interessant, das Modell behauptet dazu aber nichts.

RIS-Abfragen (alle über `ris_gate.py`): BPGG § 4a, § 4, § 5, § 18, § 49, Gesetzesliste BPGG; EinstV § 1, § 2, Gesetzesliste;
Kinder-EinstV (Volltext); Judikatur „BPGG §4a“ (Text), „BPGG §4 Abs6“ (zweimal), Suchworte RS0126109, RS0109574;
Faktor-Verordnungen 2024, 2026, 2027.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|------|------------|
| 3.1 `keine_addition` trennt Höchstregel und Addition nicht | Gegenprobe `additionGegenprobe` (ausdrücklich nicht Recht) angelegt; `keine_addition` zeigt jetzt am Fall „blind, 150 Stunden, außergewöhnlicher Pflegeaufwand“ Stufe 4 im Modell gegenüber Stufe 5 bei Addition, und ausdrücklich, dass der Fall ohne außergewöhnlichen Aufwand die Lesarten nicht trennt. Befund im Kopf und `frage_blind_keine_addition` auf diesen Fall umgestellt. |
| 3.2 „Hilfe allein reicht nie“ übersieht § 4a und Zuschlag | Befund heißt jetzt „nach § 4“ und nennt die Bedingung (ohne Zuschlag, ohne Mindesteinstufung); neuer Satz `hilfe_mit_zuschlag_oder_mindeststufe` mit den vier Ausgängen des Reviews (keine, Stufe 1, Stufe 4, offen keine bis 1). Annahmen der Frage `frage_nur_hilfe` und Befund auf der Startseite ergänzt. |
| 3.3 „nie unter der Mindeststufe“ ohne sechs Monate | Befund nennt „bei voraussichtlich sechsmonatigem Pflegebedarf“ und verweist auf `ohne_sechs_monate_keine_stufe` und Annahme 5. |
| 4.1 Kinderzuschlag: § 8 Kinder-EinstV | § 8 Kinder-EinstV (`NOR40186518`) wörtlich zitiert und als maßgeblich für Kinder bis 15 genannt; Docstrings von `zuschlagStunden`, `mitZuschlag`, Abschnittstitel und die Frage zum 15. Geburtstag verweisen auf § 8 Kinder-EinstV; `stand.json` ergänzt. |
| 4.2 RS0126397 trägt die positive Formel nicht | Zuschreibung getrennt: positive Formel mit Zitat aus RS0107432 (§ 8 Z 3 EinstV alter Fassung), RS0126397 mit Zitat nur für die Gegenrichtung; Docstring `Mindestbefund.obereExtremitaeten` ebenso. |
| 4.3 „mit Zuschlag“ fehlt im Befund | Befund sagt jetzt „genau die Stufe nach § 4 mit Erschwerniszuschlag, berechnet mit `Pflegegeld.stufe`“. |
| 4.4 Grenzen der Sehleistung nur teilweise beidseitig | `visus_grenzen` sichert jetzt alle acht Schwellen beidseitig (Nachbarwert ein Tausendstel); neuer Satz `zuschlag_minuten_genau` mit exakten Minuten für 5, 14 und 80 Jahre. |
| 4.5 „kein Betrag sinkt“ nur für volle 10 Cent | Befund in `Anpassung.lean` nennt die Bedingung (Betrag auf volle 10 Cent, eine Anpassung mit Faktor ab 1). |
| Hinweis RS0126109 beobachten | Judikatur-Eintrag „BPGG §4 Abs6“ (Justiz) in `stand.json` aufgenommen. |

Nicht geprüft (vom Reviewer genannt) bleibt offen: Wortlaut der Faktor-Verordnungen 2020 bis 2023 und 2025 wurde vom Autor einzeln über das RIS-Gate abgerufen (Art. 1, je in der Fassung zur Mitte des Jahres), vom Reviewer nur indirekt geprüft.
