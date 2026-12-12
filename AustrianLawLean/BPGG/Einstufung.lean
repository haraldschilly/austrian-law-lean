import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Pflegegeld: Hilfe, Erschwerniszuschlag und Mindesteinstufung (§§ 4, 4a BPGG, EinstV)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. BPGG § 4 (`NOR40168007`), § 4a
(`NOR40019285`); Einstufungsverordnung zum Bundespflegegeldgesetz (EinstV) § 1 (`NOR40248558`, in Kraft
seit 1. Jänner 2023), § 2 (`NOR40103104`); Kinder-Einstufungsverordnung zum Bundespflegegeldgesetz (Kinder-EinstV) § 1
(`NOR40186511`), § 8 (`NOR40186518`).

Zitate:
* **§ 4 Abs 3 Satz 1 und 3 BPGG:** „Bei der Beurteilung des Pflegebedarfes von Kindern und Jugendlichen
  bis zum vollendeten 15. Lebensjahr ist nur jenes Ausmaß an Pflege zu berücksichtigen, das über das
  erforderliche Ausmaß von gleichaltrigen nicht behinderten Kindern und Jugendlichen hinausgeht.“ […] „Um
  den erweiterten Pflegebedarf schwerst behinderter Kinder und Jugendlicher zu erfassen, ist abgestimmt
  nach dem Lebensalter jeweils zusätzlich ein Pauschalwert hinzuzurechnen, der den Mehraufwand für die
  pflegeerschwerenden Faktoren der gesamten Pflegesituation pauschal abzugelten hat
  (Erschwerniszuschlag).“
* **§ 4 Abs 4 BPGG:** „Der Pauschalwert gemäß Abs. 3 ist anzuwenden, wenn behinderungsbedingt zumindest
  zwei voneinander unabhängige, schwere Funktionseinschränkungen vorliegen. Solche
  Funktionseinschränkungen sind insbesondere schwere Ausfälle im Sinnesbereich, schwere geistige
  Entwicklungsstörungen, schwere Verhaltensauffälligkeiten oder schwere körperliche
  Funktionseinschränkungen.“
* **§ 4 Abs 5 BPGG** (Auszug): „Bei der Beurteilung des Pflegebedarfes von pflegebedürftigen Personen ab
  dem vollendeten 15. Lebensjahr mit einer schweren geistigen oder schweren psychischen Behinderung,
  insbesondere einer demenziellen Erkrankung, ist auf die besondere Intensität der Pflege in diesen Fällen
  Bedacht zu nehmen“ […] „(Erschwerniszuschlag)“.
* **§ 4 Abs 6 BPGG:** „Pflegeerschwerende Faktoren gemäß Abs. 5 liegen vor, wenn sich Defizite der
  Orientierung, des Antriebes, des Denkens, der planerischen und praktischen Umsetzung von Handlungen, der
  sozialen Funktion und der emotionalen Kontrolle in Summe als schwere Verhaltensstörung äußern.“
* **§ 4 Abs 7 Z 3 BPGG:** „verbindliche Pauschalwerte für den Zeitaufwand der Hilfsverrichtungen, wobei
  der gesamte Zeitaufwand für alle Hilfsverrichtungen mit höchstens 50 Stunden pro Monat festgelegt werden
  darf“.
* **§ 1 Abs 5 EinstV:** „Bei der Festsetzung des Pflegebedarfes gemäß Abs. 1 bis 4 sind für schwerst
  behinderte Kinder und Jugendliche unter den Voraussetzungen des § 4 Abs. 3 und 4 des
  Bundespflegegeldgesetzes (BPGG) in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2008 zusätzlich
  folgende auf einen Monat bezogene fixe Zeitwerte als Erschwerniszuschlag zu berücksichtigen: bis zum
  vollendeten 7. Lebensjahr“ […] „50 Stunden ab dem vollendeten 7. Lebensjahr bis zum vollendeten 15.
  Lebensjahr“ […] „75 Stunden.“
* **§ 1 Abs 6 EinstV:** „Bei der Festsetzung des Pflegebedarfs gemäß Abs. 1 bis 4 ist für Personen mit
  einer schweren geistigen oder einer schweren psychischen Behinderung, insbesondere einer demenziellen
  Erkrankung, ab dem vollendeten 15. Lebensjahr (§ 4 Abs. 5 und 6 des Bundespflegegeldgesetzes) zusätzlich
  ein auf einen Monat bezogener fixer Zeitwert als Erschwerniszuschlag von 45 Stunden zu berücksichtigen.“
* **§ 2 Abs 2 und 3 EinstV:** „Hilfsverrichtungen sind die Herbeischaffung von Nahrungsmitteln,
  Medikamenten und Bedarfsgütern des täglichen Lebens, die Reinigung der Wohnung und der persönlichen
  Gebrauchsgegenstände, die Pflege der Leib- und Bettwäsche, die Beheizung des Wohnraumes einschließlich
  der Herbeischaffung von Heizmaterial und die Mobilitätshilfe im weiteren Sinn.“ „Für jede
  Hilfsverrichtung ist ein – auf einen Monat bezogener – fixer Zeitwert von zehn Stunden anzunehmen.“
* **§ 1 Abs 1 Kinder-Einstufungsverordnung:** „Diese Verordnung ist für die Beurteilung des Pflegebedarfs im
  Sinne des § 4 Abs. 1 des Bundespflegegeldgesetzes (BPGG), BGBl. Nr. 110/1993, von Kindern und
  Jugendlichen bis zum vollendeten 15. Lebensjahr anzuwenden.“
* **§ 8 Kinder-EinstV:** „Bei der Festsetzung des Pflegebedarfes sind für schwerst behinderte Kinder und
  Jugendliche unter den Voraussetzungen des § 4 Abs. 3 und 4 BPGG zusätzlich folgende auf einen Monat
  bezogene fixe Zeitwerte als Erschwerniszuschlag zu berücksichtigen: 1. bis zum vollendeten 7. Lebensjahr
  50 Stunden 2. ab dem vollendeten 7. Lebensjahr bis zum vollendeten 15. Lebensjahr 75 Stunden.“ Für Kinder
  bis 15 ist das die maßgebliche Bestimmung (§ 1 Abs 1 Kinder-EinstV); § 1 Abs 5 EinstV nennt dieselben Werte.
* **§ 4a Abs 1 bis 3 BPGG:** „(1) Bei Personen, die das 14. Lebensjahr vollendet haben und auf Grund einer
  Querschnittlähmung, einer beidseitigen Beinamputation, einer genetischen Muskeldystrophie, einer
  Encephalitis disseminata oder einer infantilen Cerebralparese zur eigenständigen Lebensführung
  überwiegend auf den selbständigen Gebrauch eines Rollstuhles oder eines technisch adaptierten
  Rollstuhles angewiesen sind, ist mindestens ein Pflegebedarf entsprechend der Stufe 3 anzunehmen. (2)
  Liegt bei Personen gemäß Abs. 1 eine Stuhl- oder Harninkontinenz bzw. eine Blasen- oder
  Mastdarmlähmung vor, ist mindestens ein Pflegebedarf entsprechend der Stufe 4 anzunehmen. (3) Liegt bei
  Personen gemäß Abs. 1 ein deutlicher Ausfall von Funktionen der oberen Extremitäten vor, ist mindestens
  ein Pflegebedarf entsprechend der Stufe 5 anzunehmen.“
* **§ 4a Abs 4 BPGG:** „Bei hochgradig sehbehinderten Personen ist mindestens ein Pflegebedarf
  entsprechend der Stufe 3 anzunehmen. Als hochgradig sehbehindert gilt, wer am besseren Auge mit
  optimaler Korrektur eine Sehleistung mit - einem Visus von kleiner oder gleich 0,05 (3/60) ohne
  Gesichtsfeldeinschränkung hat oder - einem Visus von kleiner oder gleich 0,1 (6/60) in Verbindung mit
  einer Quadrantenanopsie hat oder - einem Visus von kleiner oder gleich 0,3 (6/20) in Verbindung mit einer
  Hemianopsie hat oder - einem Visus von kleiner oder gleich 1,0 (6/6) in Verbindung mit einer
  röhrenförmigen Gesichtsfeldeinschränkung hat.“
* **§ 4a Abs 5 BPGG:** „Bei blinden Personen ist mindestens ein Pflegebedarf entsprechend der Stufe 4
  anzunehmen. Als blind gilt, wer am besseren Auge mit optimaler Korrektur eine Sehleistung mit - einem
  Visus von kleiner oder gleich 0,02 (1/60) ohne Gesichtsfeldeinschränkung hat oder - einem Visus von
  kleiner oder gleich 0,03 (2/60) in Verbindung mit einer Quadrantenanopsie hat oder - einem Visus von
  kleiner oder gleich 0,06 (4/60) in Verbindung mit einer Hemianopsie hat oder - einem Visus von kleiner
  oder gleich 0,1 (6/60) in Verbindung mit einer röhrenförmigen Gesichtsfeldeinschränkung hat.“
* **§ 4a Abs 6 und 7 BPGG:** „(6) Bei taubblinden Personen ist mindestens ein Pflegebedarf entsprechend der
  Stufe 5 anzunehmen. Als taubblind gelten Blinde, deren Hörvermögen so hochgradig eingeschränkt ist, daß
  eine verbale und akustische Kommunikation mit der Umwelt nicht möglich ist. (7) Liegen zusätzliche
  Behinderungen vor, so ist der Pflegebedarf gemäß § 4 festzustellen. Ergibt diese Beurteilung eine höhere
  Einstufung, so gebührt das entsprechende Pflegegeld.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfragen `ris.py judikatur "BPGG §4a" --gericht Justiz` (13 Treffer, zehn gelesen; dazu `"BPGG §4a Abs5"`),
`ris.py judikatur "BPGG §4 Abs4" --gericht Justiz` (sieben Treffer, alle gelesen; sie betreffen den früheren § 4 Abs 4 und die
Fixwerte der Hilfe, keiner den geltenden Abs 4: zum Zuschlag für Kinder nach Abs 3 und 4 ist keine Rechtsprechung gefunden),
`ris.py judikatur "BPGG §4" --suchworte "Erschwerniszuschlag" --gericht Justiz` (zwei Treffer) und
`ris.py judikatur "EinstV §1 Abs6" --gericht Justiz` (keine Treffer).

* **RS0113680** (OGH, 10 ObS 356/99x u. a., ECLI:AT:OGH0002:2000:RS0113680): Die Mindesteinstufungen
  »schließen somit - sowie nach der bisherigen Rechtslage - nicht aus, dass aufgrund der funktionsbezogenen
  Beurteilung ein höheres Pflegegeld zu leisten ist«; nach den Materialien ist »eine Addition der bei dieser
  funktionellen Beurteilung ermittelten Stundenwerte mit den der Mindesteinstufung zugrunde liegenden
  Zeitwerten nicht zulässig«. Der Rechtssatz nennt als Normen »BPGG §4a« und »BPGG §4a idF BGBl I 1998/111«
  (Entscheidungen 2000 bis 2006); das Verbot der Addition gibt er als Inhalt der Gesetzesmaterialien wieder. Das Modell überträgt ihn auf die
  geltende Fassung, deren Abs 7 denselben Kern trägt (Lesart). Rechtsprechungssatz `keine_addition`: Es gilt die höhere der beiden Stufen,
  nicht die Summe; der Satz vergleicht mit einer Gegenprobe (`additionGegenprobe`), die addiert.
* **RS0113661** (OGH, 10 ObS 61/00v, 10 ObS 185/00d, ECLI:AT:OGH0002:2000:RS0113661; Normen BPGG § 4a Abs 5 und WrEinstV,
  ergangen zum Wiener Pflegegeldgesetz): »Einem Blinden gebührt nur dann ein höheres Pflegegeld als das der Stufe 4, wenn bei ihm
  aufgrund funktionsbezogener Beurteilung ein Pflegebedarf im Sinne der §§ 1 ff WrEinstV von durchschnittlich mehr als 180 Stunden
  monatlich besteht und auch die für eine Einstufung in die Pflegegeldstufen 5 bis 7 gemäß § 4 WPGG jeweils vorgesehenen weiteren
  Voraussetzungen erfüllt sind.« Er stützt, übertragen auf das BPGG, `keine_addition` (150 Stunden bleiben Stufe 4) und
  `hoehere_einstufung_gebuehrt` (190 Stunden mit außergewöhnlichem Pflegeaufwand: Stufe 5).
* **RS0113004** (OGH, 10 ObS 121/99p, zuletzt 10 ObS 45/26d vom 30. Juni 2026,
  ECLI:AT:OGH0002:1999:RS0113004; Normen unter anderem BPGG § 4a Abs 4 bis 6): »Bei Kindern vor der
  Vollendung des dritten Lebensjahres - sowohl nach den Bestimmungen des BPGG wie auch nach denen des
  WPGG - kommt es immer nur auf die Feststellung des konkreten Pflegebedarfes an, nicht aber auf eine
  sogleich zur Einstufung führende Diagnose. Eine verfassungskonforme Auslegung kann nur zu dem Ergebnis
  führen, dass eine diagnosebezogene Einstufung sowohl nach § 7 WrEinstV als auch nach § 4a Abs 4 bis 6 WPGG
  jedenfalls die Vollendung des dritten Lebensjahres des Kindes voraussetzt.« Der zweite Satz nennt das WPGG;
  der Rechtssatz ist aber auch zu BPGG § 4a Abs 4 bis 6 indiziert, und sein erster Satz gilt »sowohl nach den
  Bestimmungen des BPGG wie auch nach denen des WPGG«. Rechtsprechungssatz `kind_unter_drei` (siehe Spannungen).
* **RS0126109** (OGH, 10 ObS 99/10x, zuletzt 10 ObS 70/26f, ECLI:AT:OGH0002:2010:RS0126109): »Die in § 4
  Abs 6 BPGG aufgezählten Verhaltensstörungen müssen im Ergebnis (und nicht jede einzelne für sich) eine
  ‚schwere Verhaltensstörung‘ zur Folge haben.« Deshalb ist die Voraussetzung des Zuschlags ab 15 eine
  einzige Wertung (`Fall.verhaltensstoerung`), keine Liste von Einzelmerkmalen.
* **RS0109574** (OGH, 10 ObS 447/97a u. a., ECLI:AT:OGH0002:1998:RS0109574): Auch wenn der Aufwand die Fixwerte für die
  Hilfe wesentlich übersteigt, »sind diese verbindlichen Pauschalwerte zugrunde zu legen; ein allfälliger
  höherer Aufwand bleibt unabgegolten«. Quelle für
  `hilfeMinuten` (fixe zehn Stunden, unabhängig vom tatsächlichen Aufwand).
* Für die Wertungen des § 4a: **RS0115589** (kein überwiegendes Angewiesensein, wenn der Rollstuhl nur
  außerhalb des Hauses oder für größere Entfernungen nötig ist), **RS0114271** (»Die Aufzählung der
  Diagnosen in § 4a Abs 1 BPGG ist grundsätzlich analogiefähig.«), **RS0107432** (zu § 8 Z 3 EinstV alter Fassung: ein
  deutlicher Ausfall der oberen Extremitäten ist anzunehmen, »wenn dem Betroffenen ein selbständiger Transfer
  in und aus dem Rollstuhl nicht mehr möglich ist«) und **RS0126397** (zu § 4a Abs 3 BPGG, nur die
  Gegenrichtung: ein deutlicher Ausfall »liegt jedenfalls dann nicht vor, wenn dem Betroffenen der
  selbständige Transfer in und aus dem Rollstuhl im Regelfall möglich ist und er nur beim gelegentlichen
  Auftreten von Spasmen fremder Hilfe beim Transfer bedarf«). Das Modell entscheidet diese Wertungen nicht (`Mindestbefund.rollstuhl`,
  `Mindestbefund.obereExtremitaeten`).

## Spannungen

### Keine Mindesteinstufung nach dem Sehvermögen vor dem dritten Geburtstag
**Art:** Einschränkung

**Wortlaut:** § 4a Abs 5 BPGG: „Bei blinden Personen ist mindestens ein Pflegebedarf entsprechend der
Stufe 4 anzunehmen.“ Abs 4 bis 6 nennen kein Mindestalter; nur Abs 1 verlangt, dass die Person „das 14.
Lebensjahr vollendet“ hat (`NOR40019285`).

**Rechtsprechung:** OGH RS0113004 (10 ObS 121/99p, zuletzt 10 ObS 45/26d, 30. Juni 2026): »Bei Kindern vor
der Vollendung des dritten Lebensjahres - sowohl nach den Bestimmungen des BPGG wie auch nach denen des
WPGG - kommt es immer nur auf die Feststellung des konkreten Pflegebedarfes an, nicht aber auf eine sogleich
zur Einstufung führende Diagnose.«

**Modell:** Das Modell folgt der Rechtsprechung: Die Mindesteinstufung nach Abs 4 bis 6 gilt erst ab dem
vollendeten dritten Lebensjahr (`sehNrAb3`). `kind_unter_drei` zeigt den Unterschied an einem blinden
Kind von zwei Jahren: `mindestWortlaut` ergibt Stufe 4, `mindestAus` keine Mindeststufe.

## Befunde

* **Hilfe allein reicht nach § 4 nie für Pflegegeld (`nur_hilfe_keine_stufe`):** Die fünf Hilfsverrichtungen zählen
  je zehn Stunden, zusammen höchstens 50 Stunden (`hilfe_hoechstens_50`, genau die Obergrenze des § 4 Abs 7
  Z 3). Stufe 1 verlangt mehr als 65 Stunden; wer bei allen fünf Verrichtungen Hilfe braucht, bekommt
  Pflegegeld erst ab mehr als 15 Stunden Betreuung im Monat: 15 Stunden reichen nicht, 15 Stunden und
  eine Minute schon (`hilfe_und_betreuung_grenze`). Gilt für Erwachsene (EinstV; für Kinder gilt die
  Kinder-Einstufungsverordnung) und nur ohne Erschwerniszuschlag und ohne Mindesteinstufung: Mit bejahter
  schwerer Verhaltensstörung geben 50 Stunden Hilfe und 45 Stunden Zuschlag Stufe 1, eine blinde Person hat
  ohne jede Betreuung Stufe 4 (`hilfe_mit_zuschlag_oder_mindeststufe`).
* **Der Zuschlag hängt am Alter (`zuschlag_alter_grenzen`):** 50 Stunden bis zum siebenten Geburtstag, 75
  Stunden bis zum fünfzehnten, ab dann 45 Stunden, je unter anderen Voraussetzungen. Er senkt die Stufe nie
  (`zuschlag_senkt_nie`). Bei einer schweren Verhaltensstörung (Wertung bejaht) wird aus 80 Stunden
  Grundbedarf mit 45 Stunden Zuschlag Stufe 3 statt Stufe 1 (`zuschlag_demenz`).
* **Der 15. Geburtstag kann die Stufe senken (`fuenfzehnter_geburtstag`, Anwendung):** Bei gleichem
  Grundbedarf von 100 Stunden ergibt der Kinderzuschlag mit 14 Jahren Stufe 4 (175 Stunden), mit 15 Jahren
  der Zuschlag von 45 Stunden nur Stufe 3 (145 Stunden), ohne Verhaltensstörung Stufe 2. Annahme: Der
  Grundbedarf bleibt gleich; tatsächlich endet mit 15 auch der Abzug des natürlichen Pflegebedarfs nach
  der Kinder-Einstufungsverordnung, der Grundbedarf kann also steigen.
* **Höchste Stufe statt Summe (`keine_addition`, RS0113680):** Eine blinde Person mit 150 Stunden
  Pflegebedarf und außergewöhnlichem Pflegeaufwand bekommt Stufe 4. Würde man die 150 Stunden zu den
  mehr als 160 Stunden der Stufe 4 addieren (`additionGegenprobe`, nicht Recht), wären es über 180
  Stunden mit außergewöhnlichem Aufwand, also Stufe 5. Ergibt § 4 selbst mehr, gilt das
  (`hoehere_einstufung_gebuehrt`, § 4a Abs 7). Allgemein liegt die Einstufung bei voraussichtlich
  sechsmonatigem Pflegebedarf nie unter § 4 (mit Zuschlag) und nie unter der Mindeststufe
  (`nie_unter_paragraph4_und_mindeststufe`, ausgewiesen: folgt aus der Definition; ohne die sechs Monate gibt es nach Annahme 5 keine Stufe,
  `ohne_sechs_monate_keine_stufe`), und ohne Befund nach § 4a ist sie genau die Stufe nach § 4 mit
  Erschwerniszuschlag, berechnet mit `Pflegegeld.stufe` (`ohne_befund_wie_paragraph4`).
* **Wer blind ist, ist auch hochgradig sehbehindert (`blind_dann_sehbehindert`):** Jede der vier
  Blindheitsgrenzen liegt unter der entsprechenden Grenze der Sehbehinderung; die beiden Begriffe sind
  stimmig gestuft.
* **Dezimalzahl und Bruch sagen bei der Blindheit nicht dasselbe (`blind_lesarten_verschieden`):** In Abs 4
  stimmen Dezimalzahl und Bruch in Klammern überein (`sehbehindert_lesarten_gleich`: 0,05 = 3/60, 0,1 =
  6/60, 0,3 = 6/20, 1,0 = 6/6). In Abs 5 nicht: 1/60 ist kleiner als 0,02, 2/60 größer als 0,03, 4/60 größer
  als 0,06. Ein Visus von 1/55 ohne Gesichtsfeldeinschränkung ist nach der Dezimalzahl blind, nach dem
  Bruch nicht; ein Visus von 2/60 mit Quadrantenanopsie umgekehrt. Das Modell folgt der Dezimalzahl
  (**Lesart**; keine Rechtsprechung dazu gefunden). Im Streifen zwischen beiden Zahlen gibt `einstufen` deshalb
  eine feste Stufe, die an der Lesart hängt: 2/60 mit Quadrantenanopsie ergibt im Modell Stufe 3, nach dem Bruch Stufe 4
  (`blind_lesart_am_ergebnis`).
* **Was bei offener Wertung feststeht (`im_bereich`, `fest_bleibt`):** Bleiben die Wertungen offen
  (Verhaltensstörung, Rollstuhl, obere Extremitäten), gibt `einstufen` die niedrigste und die höchste
  mögliche Stufe an; jede Entscheidung der Wertungen landet dazwischen, und eine feste Stufe bleibt fest.
  Beispiel: 80 Stunden und offene Verhaltensstörung ergeben Stufe 1 bis 3, 200 Stunden ohne Merkmal der
  Stufen 5 bis 7 aber fest Stufe 4 (`offen_beispiele`). In der Sprache von `Grundlagen.WertungSchnittstelle`: Die Einstufung
  ist monoton und exakt in den drei Wertungen (`einstufen_monoton`, `einstufen_exakt`), offen also genau dann, wenn zwei
  Entscheidungen der Wertungen verschiedene Stufen ergeben.

**Annahmen:** (1) Der Grundbedarf (`Fall.bedarf`) ist das Ergebnis der Begutachtung nach § 4 und den
Einstufungsverordnungen ohne Erschwerniszuschlag, in Minuten je Monat, bei Kindern schon nach Abzug des
natürlichen Pflegebedarfs; die Merkmale der Stufen 5 bis 7 stehen dort (siehe `Pflegegeld.Pflegebedarf`).
(2) Das Alter ist in vollendeten Lebensjahren am maßgeblichen Tag angegeben. (3) Die Zahl der schweren,
voneinander unabhängigen Funktionseinschränkungen (§ 4 Abs 4) ist eine Eingabe; ob eine Einschränkung
„schwer“ ist, wertet die Begutachtung; den Zuschlag gibt es genau dann, wenn es mindestens zwei sind (Lesart des „wenn“ in
§ 4 Abs 4; Rechtsprechung dazu nicht gefunden). (4) Der Visus ist ein Bruch (Zähler durch Nenner, Nenner nicht null).
(5) **Lesart:** § 4a ersetzt das Ausmaß des Pflegebedarfs, nicht die übrigen Voraussetzungen; ohne
voraussichtlich sechsmonatigen Pflegebedarf (§ 4 Abs 1) gibt auch § 4a keine Stufe. (6) **Lesart:** Für die
Blindheit gilt die Dezimalzahl, nicht der Bruch in Klammern. (7) **Vereinfachung:** Die schwere geistige oder psychische
Behinderung (§ 4 Abs 5) und die schwere Verhaltensstörung (§ 4 Abs 6, RS0126109) stehen in einer einzigen Wertung
(`Fall.verhaltensstoerung`). (8) **Stichtag ab 1. Jänner 2023:** Der Zeitwert von 45 Stunden gilt seit diesem Tag (§ 9 Abs 5
EinstV: „§ 1 Abs. 6 in der Fassung der Verordnung BGBl. II Nr. 426/2022 tritt mit 1. Jänner 2023 in Kraft.“, `NOR40253941`);
für frühere Stichtage rechnet das Modell nicht. (9) Inkontinenz und Taubheit (§ 4a Abs 2 und 6) sind Feststellungen des
Gutachtens, keine Wertungen des Modells.

## Nicht modelliert

* Die Richt- und Mindestwerte der Betreuung (§ 1 Abs 3 und 4 EinstV) und die Umrechnung von Tages- in
  Monatswerte; die Kinder-Einstufungsverordnung im Einzelnen (natürlicher Pflegebedarf, Hilfe bei Kindern
  bis zu 50 Stunden je Verrichtung, Hörgeräte, Beatmung).
* Anleitung, Beaufsichtigung und Motivationsgespräche (§ 4 EinstV), Hilfsmittel (§ 3 EinstV), die Merkmale
  „außergewöhnlicher Pflegeaufwand“ (§ 6 EinstV) und „zeitlich unkoordinierbar“ (§ 7 EinstV); sie bleiben
  Eingaben von `Pflegegeld.Pflegebedarf`.
* Ob eine Diagnose den in § 4a Abs 1 genannten gleichzuhalten ist (RS0114271), steckt in der Wertung
  `Mindestbefund.rollstuhl`.
* Das Landespflegegeld und das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BPGG.Einstufung

open Pflegegeld Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Stufe zu einer Stufennummer (0 keine, 7 und mehr Stufe 7). -/
def ausNr : Nat → Stufe
  | 0 => .keine | 1 => .s1 | 2 => .s2 | 3 => .s3 | 4 => .s4 | 5 => .s5 | 6 => .s6 | _ => .s7

/-! ## Hilfe (§ 2 EinstV, § 4 Abs 7 Z 3 BPGG) -/

/-- Die fünf Hilfsverrichtungen des § 2 Abs 2 EinstV: `true`, wenn die Begutachtung Hilfe bei dieser
    Verrichtung feststellt. -/
structure Hilfe where
  /-- Herbeischaffung von Nahrungsmitteln, Medikamenten und Bedarfsgütern des täglichen Lebens. -/
  herbeischaffung : Bool
  /-- Reinigung der Wohnung und der persönlichen Gebrauchsgegenstände. -/
  reinigung : Bool
  /-- Pflege der Leib- und Bettwäsche. -/
  waesche : Bool
  /-- Beheizung des Wohnraumes einschließlich der Herbeischaffung von Heizmaterial. -/
  beheizung : Bool
  /-- Mobilitätshilfe im weiteren Sinn. -/
  mobilitaet : Bool
  deriving DecidableEq, Repr

/-- Zahl der Hilfsverrichtungen, bei denen Hilfe nötig ist (0 bis 5). -/
def Hilfe.anzahl (h : Hilfe) : Nat :=
  h.herbeischaffung.toNat + h.reinigung.toNat + h.waesche.toNat + h.beheizung.toNat + h.mobilitaet.toNat

/-- § 2 Abs 3 EinstV: je Hilfsverrichtung ein fixer Zeitwert von zehn Stunden im Monat, in Minuten
    (RS0109574: auch wenn der Aufwand im Einzelfall höher ist). -/
def hilfeMinuten (h : Hilfe) : Nat := stunden 10 * h.anzahl

/-- Hilfe bei allen fünf Verrichtungen. -/
def alleHilfe : Hilfe := ⟨true, true, true, true, true⟩

/-- Befund: Die Hilfe zählt nie mehr als 50 Stunden im Monat, für jede Kombination von Verrichtungen; das
    ist genau die Obergrenze des § 4 Abs 7 Z 3 BPGG. -/
theorem hilfe_hoechstens_50 (h : Hilfe) : hilfeMinuten h ≤ stunden 50 := by
  obtain ⟨a, b, c, d, e⟩ := h
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Befund: Wer nur Hilfe braucht (keine Betreuung), bekommt nie Pflegegeld, für jede Kombination der fünf
    Hilfsverrichtungen: Höchstens 50 Stunden erreichen die Schwelle von mehr als 65 Stunden nicht. -/
theorem nur_hilfe_keine_stufe (h : Hilfe) : stufe { minutenMonat := hilfeMinuten h } = .keine := by
  obtain ⟨a, b, c, d, e⟩ := h
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Befund: Mit Hilfe bei allen fünf Verrichtungen (50 Stunden) reichen 15 Stunden Betreuung im Monat
    noch nicht für Stufe 1, 15 Stunden und eine Minute schon. -/
theorem hilfe_und_betreuung_grenze :
    stufe { minutenMonat := stunden 15 + hilfeMinuten alleHilfe } = .keine ∧
    stufe { minutenMonat := stunden 15 + 1 + hilfeMinuten alleHilfe } = .s1 := by
  decide

/-! ## Erschwerniszuschlag (§ 4 Abs 3 bis 6 BPGG, § 8 Kinder-EinstV, § 1 Abs 6 EinstV) -/

/-- § 8 Kinder-EinstV (bis zum 15. Geburtstag; gleich § 1 Abs 5 EinstV) und § 1 Abs 6 EinstV: der Erschwerniszuschlag in Stunden je Monat nach dem Alter in vollendeten
    Lebensjahren: bis zum vollendeten 7. Lebensjahr 50, ab dem vollendeten 7. bis zum vollendeten 15.
    Lebensjahr 75, ab dem vollendeten 15. Lebensjahr 45. Ob er greift, sagt `zuschlagGreift`. -/
def zuschlagStunden (alter : Nat) : Nat :=
  if alter < 7 then 50 else if alter < 15 then 75 else 45

/-- Gesichtsfeld am besseren Auge (§ 4a Abs 4 und 5 BPGG). -/
inductive Gesichtsfeld where
  | ohneEinschraenkung | quadrantenanopsie | hemianopsie | roehrenfoermig
  deriving DecidableEq, Repr

/-- Visus als Bruch `zaehler / nenner` (am besseren Auge mit optimaler Korrektur, § 4a Abs 4 und 5). -/
structure Visus where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Der Visus ist kleiner oder gleich `a / b` (Kreuzmultiplikation). -/
def Visus.hoechstens (v : Visus) (a b : Nat) : Bool := v.zaehler * b ≤ a * v.nenner

/-- Die Befunde für die Mindesteinstufung nach § 4a BPGG. -/
structure Mindestbefund where
  /-- § 4a Abs 1: auf Grund einer der genannten Diagnosen (oder einer gleichzuhaltenden, RS0114271) zur
      eigenständigen Lebensführung überwiegend auf den selbständigen Gebrauch eines Rollstuhls angewiesen
      (RS0115589). Wertung, ohne Voreinstellung. Das Mindestalter steht in `Fall.alter`. -/
  rollstuhl : Wertung
  /-- § 4a Abs 2: Stuhl- oder Harninkontinenz bzw. Blasen- oder Mastdarmlähmung (Feststellung des Gutachtens). -/
  inkontinenz : Bool
  /-- § 4a Abs 3: deutlicher Ausfall von Funktionen der oberen Extremitäten (RS0107432 zu § 8 Z 3 EinstV alter Fassung, RS0126397 für die Gegenrichtung). Wertung; zählt nur
      zusammen mit Abs 1. -/
  obereExtremitaeten : Wertung := .offen
  /-- § 4a Abs 4 und 5: Visus am besseren Auge mit optimaler Korrektur. -/
  visus : Visus
  /-- § 4a Abs 4 und 5: Gesichtsfeld. -/
  gesichtsfeld : Gesichtsfeld
  /-- § 4a Abs 6: Hörvermögen so hochgradig eingeschränkt, dass eine verbale und akustische Kommunikation
      mit der Umwelt nicht möglich ist (Feststellung des Gutachtens, Annahme 9). -/
  taub : Bool
  deriving DecidableEq, Repr

/-- Kein Befund nach § 4a: kein Rollstuhl, keine Inkontinenz, volle Sehleistung (Visus 1/1), kein
    Gesichtsfeldausfall, Gehör erhalten. -/
def keinBefund : Mindestbefund :=
  { rollstuhl := .nein, inkontinenz := false, obereExtremitaeten := .nein, visus := ⟨1, 1⟩,
    gesichtsfeld := .ohneEinschraenkung, taub := false }

/-- Ein Fall für die Einstufung. -/
structure Fall where
  /-- Alter in vollendeten Lebensjahren am maßgeblichen Tag. -/
  alter : Nat
  /-- Grundbedarf ohne Erschwerniszuschlag (Minuten je Monat) und die Merkmale der Stufen 5 bis 7
      (Annahme 1 im Kopf). -/
  bedarf : Pflegebedarf
  /-- § 4 Abs 4: Zahl der behinderungsbedingten, voneinander unabhängigen schweren
      Funktionseinschränkungen; zählt nur vor dem 15. Geburtstag. -/
  funktionseinschraenkungen : Nat
  /-- § 4 Abs 5 und 6: schwere geistige oder schwere psychische Behinderung, deren Defizite sich in Summe
      als schwere Verhaltensstörung äußern (RS0126109); zählt ab dem 15. Geburtstag. Wertung, ohne
      Voreinstellung. -/
  verhaltensstoerung : Wertung
  /-- Die Befunde nach § 4a. -/
  befund : Mindestbefund
  deriving Repr

/-- Greift der Erschwerniszuschlag? Vor dem 15. Geburtstag: mindestens zwei schwere, voneinander
    unabhängige Funktionseinschränkungen (§ 4 Abs 4); ab dann: die Wertung der schweren Verhaltensstörung
    (§ 4 Abs 5 und 6). `offenAls` sagt, wie eine offene Wertung gerechnet wird (für die Grenzen des
    Bereichs in `einstufen`). -/
def zuschlagGreift (f : Fall) (offenAls : Bool) : Bool :=
  if f.alter < 15 then decide (2 ≤ f.funktionseinschraenkungen)
  else mitVoreinstellung offenAls f.verhaltensstoerung

/-- Der Pflegebedarf mit Erschwerniszuschlag, wenn `zuschlag` gilt (§ 8 Kinder-EinstV, § 1 Abs 6 EinstV: „zusätzlich“). -/
def mitZuschlag (f : Fall) (zuschlag : Bool) : Pflegebedarf :=
  if zuschlag then { f.bedarf with minutenMonat := f.bedarf.minutenMonat + stunden (zuschlagStunden f.alter) }
  else f.bedarf

/-! ## Mindesteinstufung (§ 4a BPGG) -/

/-- § 4a Abs 4: hochgradig sehbehindert (Dezimalzahlen: 0,05; 0,1; 0,3; 1,0). -/
def sehbehindert (v : Visus) : Gesichtsfeld → Bool
  | .ohneEinschraenkung => v.hoechstens 5 100
  | .quadrantenanopsie => v.hoechstens 10 100
  | .hemianopsie => v.hoechstens 30 100
  | .roehrenfoermig => v.hoechstens 100 100

/-- § 4a Abs 5: blind, **Lesart** der Dezimalzahlen (0,02; 0,03; 0,06; 0,1). -/
def blind (v : Visus) : Gesichtsfeld → Bool
  | .ohneEinschraenkung => v.hoechstens 2 100
  | .quadrantenanopsie => v.hoechstens 3 100
  | .hemianopsie => v.hoechstens 6 100
  | .roehrenfoermig => v.hoechstens 10 100

/-- § 4a Abs 4 mit den Brüchen in Klammern (3/60, 6/60, 6/20, 6/6), zum Vergleich. -/
def sehbehindertBruch (v : Visus) : Gesichtsfeld → Bool
  | .ohneEinschraenkung => v.hoechstens 3 60
  | .quadrantenanopsie => v.hoechstens 6 60
  | .hemianopsie => v.hoechstens 6 20
  | .roehrenfoermig => v.hoechstens 6 6

/-- § 4a Abs 5 mit den Brüchen in Klammern (1/60, 2/60, 4/60, 6/60), zum Vergleich. -/
def blindBruch (v : Visus) : Gesichtsfeld → Bool
  | .ohneEinschraenkung => v.hoechstens 1 60
  | .quadrantenanopsie => v.hoechstens 2 60
  | .hemianopsie => v.hoechstens 4 60
  | .roehrenfoermig => v.hoechstens 6 60

/-- § 4a Abs 1 bis 3: Mindeststufe bei Rollstuhl ab dem vollendeten 14. Lebensjahr: 3, mit Inkontinenz
    4, mit deutlichem Ausfall der oberen Extremitäten 5; sonst 0. `r` und `u` sind die entschiedenen
    Wertungen. -/
def rollstuhlNr (alter : Nat) (inkontinenz r u : Bool) : Nat :=
  if 14 ≤ alter ∧ r = true then (if u = true then 5 else if inkontinenz = true then 4 else 3) else 0

/-- § 4a Abs 4 bis 6 nach dem Wortlaut: taubblind 5, blind 4, hochgradig sehbehindert 3, sonst 0. Die Blindheit in der
    **Lesart** der Dezimalzahl (`blind`, Annahme 6); mit dem Bruch rechnet `sehNrBruch`. -/
def sehNr (b : Mindestbefund) : Nat :=
  if blind b.visus b.gesichtsfeld = true ∧ b.taub = true then 5
  else if blind b.visus b.gesichtsfeld = true then 4
  else if sehbehindert b.visus b.gesichtsfeld = true then 3
  else 0

/-- § 4a Abs 4 bis 6 wie `sehNr`, aber die Blindheit mit den Brüchen in Klammern (`blindBruch`), zum Vergleich. -/
def sehNrBruch (b : Mindestbefund) : Nat :=
  if blindBruch b.visus b.gesichtsfeld = true ∧ b.taub = true then 5
  else if blindBruch b.visus b.gesichtsfeld = true then 4
  else if sehbehindert b.visus b.gesichtsfeld = true then 3
  else 0

/-- § 4a Abs 4 bis 6 nach RS0113004: erst ab dem vollendeten dritten Lebensjahr. -/
def sehNrAb3 (alter : Nat) (b : Mindestbefund) : Nat := if 3 ≤ alter then sehNr b else 0

/-- Die Mindeststufe nach § 4a (die höhere aus Rollstuhl und Sehen), wie das Modell rechnet (mit
    RS0113004). -/
def mindestAus (alter : Nat) (b : Mindestbefund) (r u : Bool) : Nat :=
  max (rollstuhlNr alter b.inkontinenz r u) (sehNrAb3 alter b)

/-- Die Mindeststufe nach dem bloßen Wortlaut des § 4a (ohne die Altersgrenze aus RS0113004). -/
def mindestWortlaut (alter : Nat) (b : Mindestbefund) (r u : Bool) : Nat :=
  max (rollstuhlNr alter b.inkontinenz r u) (sehNr b)

/-! ## Einstufung -/

/-- Die Stufennummer bei entschiedenen Wertungen: `z` Zuschlag, `r` Rollstuhl, `u` obere Extremitäten.
    § 4a Abs 7 und RS0113680: die höhere aus § 4 (mit Zuschlag) und der Mindeststufe, keine Summe. Ohne
    voraussichtlich sechsmonatigen Pflegebedarf keine Stufe (Lesart, Annahme 5). -/
def nrAus (f : Fall) (z r u : Bool) : Nat :=
  if f.bedarf.dauertSechsMonate = false then 0
  else max (stufe (mitZuschlag f z)).nr (mindestAus f.alter f.befund r u)

/-- Die Stufennummer, offene Wertungen als `offenAls` gerechnet. -/
def gesamtNr (f : Fall) (offenAls : Bool) : Nat :=
  nrAus f (zuschlagGreift f offenAls) (mitVoreinstellung offenAls f.befund.rollstuhl)
    (mitVoreinstellung offenAls f.befund.obereExtremitaeten)

/-- Ergebnis der Einstufung: eine feste Stufe, oder bei offenen Wertungen die niedrigste und die höchste
    mögliche Stufe. -/
inductive Ergebnis where
  | fest (s : Stufe)
  | offen (mindestens hoechstens : Stufe)
  deriving DecidableEq, Repr

/-- Die Einstufung nach §§ 4 und 4a BPGG mit Erschwerniszuschlag und Mindesteinstufung. Die Blindheit in der **Lesart** der
    Dezimalzahl (Annahme 6): Im Streifen, in dem Dezimalzahl und Bruch verschieden ausgehen, hängt die feste Stufe an ihr
    (`blind_lesart_am_ergebnis`). -/
def einstufen (f : Fall) : Ergebnis :=
  if gesamtNr f false = gesamtNr f true then .fest (ausNr (gesamtNr f false))
  else .offen (ausNr (gesamtNr f false)) (ausNr (gesamtNr f true))

/-- Die Wertungen eines Falls entscheiden (oder offen lassen): Verhaltensstörung `v`, Rollstuhl `r`,
    obere Extremitäten `u`. -/
def entscheiden (f : Fall) (v r u : Wertung) : Fall :=
  { f with verhaltensstoerung := v, befund := { f.befund with rollstuhl := r, obereExtremitaeten := u } }

/-! ## Sätze zum Erschwerniszuschlag -/

/-- Befund: Die Altersgrenzen des Zuschlags auf beiden Seiten: mit 6 Jahren 50 Stunden, mit 7 Jahren 75,
    mit 14 Jahren 75, mit 15 Jahren 45. -/
theorem zuschlag_alter_grenzen :
    zuschlagStunden 6 = 50 ∧ zuschlagStunden 7 = 75 ∧ zuschlagStunden 14 = 75 ∧ zuschlagStunden 15 = 45 := by
  decide

/-- Hilfssatz: Der Zuschlag senkt die Stufe nach § 4 nie. -/
private theorem mitZuschlag_mono (f : Fall) {z z' : Bool} (h : z = true → z' = true) :
    (stufe (mitZuschlag f z)).nr ≤ (stufe (mitZuschlag f z')).nr := by
  cases z <;> cases z'
  · exact Nat.le_refl _
  · exact stufe_monoton _ _ (by simp [mitZuschlag]) rfl rfl rfl rfl rfl
  · exact absurd (h rfl) (by decide)
  · exact Nat.le_refl _

/-- Befund: Der Erschwerniszuschlag senkt die Stufe nie, für jeden Fall. -/
theorem zuschlag_senkt_nie (f : Fall) :
    (stufe (mitZuschlag f false)).nr ≤ (stufe (mitZuschlag f true)).nr :=
  mitZuschlag_mono f (fun _ => rfl)

/-- Ein Erwachsener (80 Jahre) mit 80 Stunden Grundbedarf, ohne Befund nach § 4a; Verhaltensstörung `v`. -/
def demenzFall (v : Wertung) : Fall :=
  { alter := 80, bedarf := { minutenMonat := stunden 80 }, funktionseinschraenkungen := 0,
    verhaltensstoerung := v, befund := keinBefund }

/-- Befund: Mit bejahter schwerer Verhaltensstörung (etwa bei Demenz) werden aus 80 Stunden mit 45 Stunden
    Zuschlag 125 Stunden, also Stufe 3 statt Stufe 1. -/
theorem zuschlag_demenz :
    einstufen (demenzFall .ja) = .fest .s3 ∧ einstufen (demenzFall .nein) = .fest .s1 := by
  decide

/-- Ein Kind oder Jugendlicher mit 100 Stunden Grundbedarf, zwei schweren Funktionseinschränkungen und
    Verhaltensstörung `v`, ohne Befund nach § 4a. -/
def jugendFall (alter : Nat) (v : Wertung) : Fall :=
  { alter := alter, bedarf := { minutenMonat := stunden 100 }, funktionseinschraenkungen := 2,
    verhaltensstoerung := v, befund := keinBefund }

/-- Befund (Anwendung, bei gleichem Grundbedarf): Mit 14 Jahren gibt der Kinderzuschlag von 75 Stunden Stufe
    4 (175 Stunden). Mit 15 Jahren gilt der Zuschlag von 45 Stunden nur bei schwerer Verhaltensstörung
    (Stufe 3, 145 Stunden); ohne sie bleibt Stufe 2. -/
theorem fuenfzehnter_geburtstag :
    einstufen (jugendFall 14 .nein) = .fest .s4 ∧
    einstufen (jugendFall 15 .ja) = .fest .s3 ∧
    einstufen (jugendFall 15 .nein) = .fest .s2 := by
  decide

/-- Ein fünfjähriges Kind mit 40 Stunden Grundbedarf und `n` schweren Funktionseinschränkungen, ohne Befund
    nach § 4a (die Verhaltensstörung zählt vor dem 15. Geburtstag nicht und bleibt offen). -/
def kindFall (n : Nat) : Fall :=
  { alter := 5, bedarf := { minutenMonat := stunden 40 }, funktionseinschraenkungen := n,
    verhaltensstoerung := .offen, befund := keinBefund }

/-- Befund: § 4 Abs 4 verlangt „zumindest zwei“ Funktionseinschränkungen: Bei einem fünfjährigen Kind mit 40
    Stunden Grundbedarf gibt eine Einschränkung keine Stufe, zwei geben 90 Stunden (Stufe 1). -/
theorem kinder_zwei_einschraenkungen :
    einstufen (kindFall 1) = .fest .keine ∧ einstufen (kindFall 2) = .fest .s1 := by
  decide

/-! ## Sätze zur Mindesteinstufung -/

/-- Ein Fall ohne Erschwerniszuschlag mit Pflegebedarf `p` und Befund `b`, 50 Jahre alt. -/
def erwachsen (p : Pflegebedarf) (b : Mindestbefund) : Fall :=
  { alter := 50, bedarf := p, funktionseinschraenkungen := 0, verhaltensstoerung := .nein, befund := b }

/-- Blind ohne Gesichtsfeldeinschränkung (Visus 1/60), Gehör erhalten. -/
def blinderBefund : Mindestbefund := { keinBefund with visus := ⟨1, 60⟩ }

/-- Taubblind: blind wie `blinderBefund`, dazu ohne verbale und akustische Kommunikation. -/
def taubblinderBefund : Mindestbefund := { blinderBefund with taub := true }

/-- **Gegenprobe, nicht Recht** (die Materialien, die RS0113680 wiedergibt, verbieten sie): Die Stundenwerte nach § 4 werden zu einem
    Zeitwert der Mindeststufe addiert, hier dem kleinsten, der die Stufe trägt (welche Zeitwerte die Materialien meinen, ist nicht
    gelesen; für das Beispiel in `keine_addition` genügt jeder Zeitwert über 30 Stunden) (Stufe 3: 120 Stunden und
    eine Minute, Stufe 4: 160 Stunden und eine Minute, Stufe 5: 180 Stunden und eine Minute). -/
def additionGegenprobe (p : Pflegebedarf) (mindeststufe : Nat) : Stufe :=
  let zeitwert := match mindeststufe with
    | 3 => stunden 120 + 1 | 4 => stunden 160 + 1 | 5 => stunden 180 + 1 | _ => 0
  stufe { p with minutenMonat := p.minutenMonat + zeitwert }

/-- Rechtsprechungssatz (RS0113680): keine Addition. Eine blinde Person mit 150 Stunden (nach § 4 Stufe 3)
    und außergewöhnlichem Pflegeaufwand bekommt Stufe 4, die höhere der beiden Stufen. Die verbotene
    Addition ergäbe Stufe 5. Ohne außergewöhnlichen Aufwand ergeben beide Rechnungen Stufe 4 (der Fall
    trennt die Lesarten nicht). -/
theorem keine_addition :
    einstufen (erwachsen { minutenMonat := stunden 150, ausserordentlicherAufwand := true }
      blinderBefund) = .fest .s4 ∧
    additionGegenprobe { minutenMonat := stunden 150, ausserordentlicherAufwand := true } 4 = .s5 ∧
    einstufen (erwachsen { minutenMonat := stunden 150 } blinderBefund) = .fest .s4 ∧
    additionGegenprobe { minutenMonat := stunden 150 } 4 = .s4 := by
  decide

/-- Befund (§ 4a Abs 7): Ergibt § 4 eine höhere Stufe, gebührt sie: blind, aber 190 Stunden mit
    außergewöhnlichem Pflegeaufwand, ergibt Stufe 5; taubblind ergibt Stufe 5 schon bei 70 Stunden. -/
theorem hoehere_einstufung_gebuehrt :
    einstufen (erwachsen { minutenMonat := stunden 190, ausserordentlicherAufwand := true }
      blinderBefund) = .fest .s5 ∧
    einstufen (erwachsen { minutenMonat := stunden 70 } taubblinderBefund) = .fest .s5 := by
  decide

/-- Befund: Alle acht Grenzen der Sehleistung (§ 4a Abs 4 und 5, Lesart Dezimalzahl) auf beiden Seiten,
    Nachbarwert ein Tausendstel: hochgradig sehbehindert bis 0,05; 0,1; 0,3; 1,0, blind bis 0,02; 0,03; 0,06;
    0,1 (ohne Einschränkung, Quadrantenanopsie, Hemianopsie, röhrenförmig). -/
theorem visus_grenzen :
    sehbehindert ⟨50, 1000⟩ .ohneEinschraenkung = true ∧ sehbehindert ⟨51, 1000⟩ .ohneEinschraenkung = false ∧
    sehbehindert ⟨100, 1000⟩ .quadrantenanopsie = true ∧ sehbehindert ⟨101, 1000⟩ .quadrantenanopsie = false ∧
    sehbehindert ⟨300, 1000⟩ .hemianopsie = true ∧ sehbehindert ⟨301, 1000⟩ .hemianopsie = false ∧
    sehbehindert ⟨1000, 1000⟩ .roehrenfoermig = true ∧ sehbehindert ⟨1001, 1000⟩ .roehrenfoermig = false ∧
    blind ⟨20, 1000⟩ .ohneEinschraenkung = true ∧ blind ⟨21, 1000⟩ .ohneEinschraenkung = false ∧
    blind ⟨30, 1000⟩ .quadrantenanopsie = true ∧ blind ⟨31, 1000⟩ .quadrantenanopsie = false ∧
    blind ⟨60, 1000⟩ .hemianopsie = true ∧ blind ⟨61, 1000⟩ .hemianopsie = false ∧
    blind ⟨100, 1000⟩ .roehrenfoermig = true ∧ blind ⟨101, 1000⟩ .roehrenfoermig = false := by
  decide

/-- Review-Ergänzung (Mutationstest): Die Grenzen der Blindheit in der Lesart der Dezimalzahl auch mit einem Nachbarwert von einem Hunderttausendstel
    (0,02001; 0,03001; 0,06001 sind nicht blind, 0,02; 0,03; 0,06 sind es), damit ein Nenner 99 statt 100 nicht unbemerkt bleibt; und die Grenzen der Brüche
    in Klammern (`blindBruch`: 1/60, 2/60, 4/60, 6/60) auf beiden Seiten. -/
theorem blind_grenzen_fein :
    blind ⟨2001, 100000⟩ .ohneEinschraenkung = false ∧ blind ⟨2000, 100000⟩ .ohneEinschraenkung = true ∧
    blind ⟨3001, 100000⟩ .quadrantenanopsie = false ∧ blind ⟨3000, 100000⟩ .quadrantenanopsie = true ∧
    blind ⟨6001, 100000⟩ .hemianopsie = false ∧ blind ⟨6000, 100000⟩ .hemianopsie = true ∧
    blindBruch ⟨1, 60⟩ .ohneEinschraenkung = true ∧ blindBruch ⟨1, 59⟩ .ohneEinschraenkung = false ∧
    blindBruch ⟨2, 60⟩ .quadrantenanopsie = true ∧ blindBruch ⟨3, 60⟩ .quadrantenanopsie = false ∧
    blindBruch ⟨2, 59⟩ .quadrantenanopsie = false ∧
    blindBruch ⟨4, 60⟩ .hemianopsie = true ∧ blindBruch ⟨5, 60⟩ .hemianopsie = false ∧
    blindBruch ⟨4, 59⟩ .hemianopsie = false ∧
    blindBruch ⟨6, 60⟩ .roehrenfoermig = true ∧ blindBruch ⟨7, 60⟩ .roehrenfoermig = false := by
  decide

/-- Review-Ergänzung (Mutationstest): `sehNrBruch` (die Gegenprobe mit den Brüchen) gibt taubblind 5, blind 4, hochgradig sehbehindert 3, sonst 0;
    `keinBefund` ist wirklich ohne Befund (Visus 1/1, keine Inkontinenz, kein Gesichtsfeldausfall, Gehör erhalten, beide Wertungen `nein`). -/
theorem sehNrBruch_stufen :
    sehNrBruch { blinderBefund with taub := true } = 5 ∧ sehNrBruch blinderBefund = 4 ∧
    sehNrBruch { keinBefund with visus := ⟨1, 20⟩ } = 3 ∧ sehNrBruch keinBefund = 0 ∧
    keinBefund.visus = ⟨1, 1⟩ ∧ keinBefund.inkontinenz = false ∧ keinBefund.taub = false ∧
    keinBefund.gesichtsfeld = .ohneEinschraenkung ∧ keinBefund.rollstuhl = .nein ∧ keinBefund.obereExtremitaeten = .nein := by
  decide

/-- Befund: Wer nach § 4a Abs 5 blind ist, ist auch nach Abs 4 hochgradig sehbehindert, für jeden Visus und
    jedes Gesichtsfeld. -/
theorem blind_dann_sehbehindert (v : Visus) (g : Gesichtsfeld) (h : blind v g = true) :
    sehbehindert v g = true := by
  cases g <;> simp_all [blind, sehbehindert, Visus.hoechstens] <;> omega

/-- Befund: In § 4a Abs 4 sagen Dezimalzahl und Bruch in Klammern dasselbe, für jeden Visus und jedes
    Gesichtsfeld. -/
theorem sehbehindert_lesarten_gleich (v : Visus) (g : Gesichtsfeld) :
    sehbehindert v g = sehbehindertBruch v g := by
  cases g <;> simp only [sehbehindert, sehbehindertBruch, Visus.hoechstens, decide_eq_decide] <;> omega

/-- Befund: In § 4a Abs 5 nicht. Visus 1/55 ohne Gesichtsfeldeinschränkung ist nach der Dezimalzahl (0,02)
    blind, nach dem Bruch (1/60) nicht; 2/60 mit Quadrantenanopsie und 4/60 mit Hemianopsie sind nach dem
    Bruch blind, nach der Dezimalzahl (0,03 und 0,06) nicht. Nur bei röhrenförmigem Gesichtsfeld (0,1 =
    6/60) stimmen beide überein. -/
theorem blind_lesarten_verschieden :
    blind ⟨1, 55⟩ .ohneEinschraenkung = true ∧ blindBruch ⟨1, 55⟩ .ohneEinschraenkung = false ∧
    blind ⟨2, 60⟩ .quadrantenanopsie = false ∧ blindBruch ⟨2, 60⟩ .quadrantenanopsie = true ∧
    blind ⟨4, 60⟩ .hemianopsie = false ∧ blindBruch ⟨4, 60⟩ .hemianopsie = true ∧
    (∀ v : Visus, blind v .roehrenfoermig = blindBruch v .roehrenfoermig) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro v
  simp only [blind, blindBruch, Visus.hoechstens, decide_eq_decide]
  omega

/-- Befund: Rollstuhl (§ 4a Abs 1 bis 3): mit 13 Jahren keine Mindeststufe, mit 14 Jahren Stufe 3, mit
    Inkontinenz 4, mit deutlichem Ausfall der oberen Extremitäten 5. -/
theorem rollstuhl_stufen :
    rollstuhlNr 13 false true false = 0 ∧ rollstuhlNr 14 false true false = 3 ∧
    rollstuhlNr 14 true true false = 4 ∧ rollstuhlNr 14 true true true = 5 ∧
    rollstuhlNr 50 true false true = 0 := by
  decide

/-- Rechtsprechungssatz (RS0113004, Spannung): Ein blindes Kind von zwei Jahren hat nach dem Wortlaut des
    § 4a Abs 5 die Mindeststufe 4, nach der Rechtsprechung keine; mit drei Jahren beide Stufe 4. -/
theorem kind_unter_drei :
    mindestWortlaut 2 blinderBefund false false = 4 ∧ mindestAus 2 blinderBefund false false = 0 ∧
    mindestWortlaut 3 blinderBefund false false = 4 ∧ mindestAus 3 blinderBefund false false = 4 := by
  decide

/-- **Die Lesart der Blindheit am Ergebnis (Annahme 6):** Visus 2/60 mit Quadrantenanopsie, 50 Jahre, 20 Stunden Pflegebedarf:
    im Modell (Dezimalzahl 0,03) hochgradig sehbehindert, fest Stufe 3; nach dem Bruch (2/60) blind, Mindeststufe 4. Visus 1/55 ohne
    Gesichtsfeldeinschränkung umgekehrt: im Modell Stufe 4, nach dem Bruch Mindeststufe 3. -/
theorem blind_lesart_am_ergebnis :
    einstufen (erwachsen { minutenMonat := stunden 20 } { keinBefund with visus := ⟨2, 60⟩, gesichtsfeld := .quadrantenanopsie })
      = .fest .s3 ∧
    sehNrBruch { keinBefund with visus := ⟨2, 60⟩, gesichtsfeld := .quadrantenanopsie } = 4 ∧
    einstufen (erwachsen { minutenMonat := stunden 20 } { keinBefund with visus := ⟨1, 55⟩ }) = .fest .s4 ∧
    sehNrBruch { keinBefund with visus := ⟨1, 55⟩ } = 3 := by
  decide

/-- **Jeder Ausgang der Mindeststufe:** hochgradig sehbehindert (Visus 1/20 = 0,05, ohne Gesichtsfeldeinschränkung) gibt bei
    10 Stunden fest Stufe 3; Rollstuhl mit deutlichem Ausfall der oberen Extremitäten und zugleich blind gibt Stufe 5 (die höhere
    aus 5 und 4, nicht die Summe); ein taubblindes Kind von zwei Jahren hat keine Mindeststufe (RS0113004), mit drei Jahren Stufe 5. -/
theorem mindeststufe_ausgaenge :
    einstufen (erwachsen { minutenMonat := stunden 10 } { keinBefund with visus := ⟨1, 20⟩ }) = .fest .s3 ∧
    einstufen (erwachsen { minutenMonat := stunden 10 }
      { blinderBefund with rollstuhl := .ja, obereExtremitaeten := .ja }) = .fest .s5 ∧
    mindestAus 2 taubblinderBefund false false = 0 ∧ mindestAus 3 taubblinderBefund false false = 5 := by
  decide

/-! ## Allgemeine Sätze zur Einstufung -/

/-- Ausgewiesen: Die Einstufung liegt nie unter der Stufe nach § 4 (mit Zuschlag) und nie unter der Mindeststufe,
    für jeden Fall mit voraussichtlich sechsmonatigem Pflegebedarf und jede Entscheidung der Wertungen. Der Satz entfaltet nur
    die Definition `nrAus` (das Maximum); die Rechtsaussage steht in § 4a Abs 7 (zitiert im Kopf). -/
theorem nie_unter_paragraph4_und_mindeststufe (f : Fall) (z r u : Bool)
    (h : f.bedarf.dauertSechsMonate = true) :
    (stufe (mitZuschlag f z)).nr ≤ nrAus f z r u ∧ mindestAus f.alter f.befund r u ≤ nrAus f z r u := by
  simp only [nrAus, h, Bool.true_eq_false, ↓reduceIte]
  omega

/-- Befund: Ohne Befund nach § 4a ist die Einstufung genau die Stufe nach § 4 (mit Zuschlag), wie das Modul
    `Pflegegeld` sie rechnet, für jeden Fall und gleich, wie offene Wertungen gerechnet werden. -/
theorem ohne_befund_wie_paragraph4 (f : Fall) (h : f.befund = keinBefund) (o : Bool) :
    gesamtNr f o = (stufe (mitZuschlag f (zuschlagGreift f o))).nr := by
  have hm : mindestAus f.alter f.befund (mitVoreinstellung o f.befund.rollstuhl)
      (mitVoreinstellung o f.befund.obereExtremitaeten) = 0 := by
    rw [h]
    unfold mindestAus rollstuhlNr sehNrAb3 sehNr
    simp [keinBefund, mitVoreinstellung, blind, sehbehindert, Visus.hoechstens]
  unfold gesamtNr nrAus
  rw [hm]
  split
  · next hd =>
    have : stufe (mitZuschlag f (zuschlagGreift f o)) = .keine := by
      cases zuschlagGreift f o <;> simp [mitZuschlag, stufe, stufenNr, hd]
    rw [this]
    rfl
  · omega

/-- Hilfssatz: Die Mindeststufe ist monoton in den entschiedenen Wertungen. -/
private theorem mindestAus_mono (alter : Nat) (b : Mindestbefund) {r r' u u' : Bool}
    (hr : r = true → r' = true) (hu : u = true → u' = true) :
    mindestAus alter b r u ≤ mindestAus alter b r' u' := by
  unfold mindestAus rollstuhlNr
  cases r <;> cases r' <;> cases u <;> cases u' <;> simp_all <;> (repeat' split) <;> omega

/-- Hilfssatz: Die Stufennummer ist monoton in allen drei entschiedenen Wertungen. -/
private theorem nrAus_mono (f : Fall) {z z' r r' u u' : Bool} (hz : z = true → z' = true)
    (hr : r = true → r' = true) (hu : u = true → u' = true) : nrAus f z r u ≤ nrAus f z' r' u' := by
  have h1 := mitZuschlag_mono f hz
  have h2 := mindestAus_mono f.alter f.befund hr hu
  unfold nrAus
  split
  · exact Nat.le_refl _
  · omega

/-- Hilfssatz: Eine offene Wertung als `false` gerechnet liegt unter jeder Entscheidung, als `true` gerechnet
    darüber. -/
private theorem aufloesen_mono {w w' : Wertung} (h : w ⊑ w') (b : Bool) :
    (mitVoreinstellung false w = true → mitVoreinstellung b w' = true) ∧
    (mitVoreinstellung b w' = true → mitVoreinstellung true w = true) := by
  cases w <;> cases w' <;> cases b <;> simp_all [Verfeinert, mitVoreinstellung]

/-- Hilfssatz: Der Zuschlag folgt der Entscheidung der Wertung ebenso. -/
private theorem zuschlag_aufloesen (f : Fall) {v : Wertung} (h : f.verhaltensstoerung ⊑ v)
    (r u : Wertung) (b : Bool) :
    (zuschlagGreift f false = true → zuschlagGreift (entscheiden f v r u) b = true) ∧
    (zuschlagGreift (entscheiden f v r u) b = true → zuschlagGreift f true = true) := by
  have := aufloesen_mono h b
  unfold zuschlagGreift entscheiden
  split
  · exact ⟨id, id⟩
  · exact this

/-- Befund: Jede Entscheidung der offenen Wertungen (Verhaltensstörung, Rollstuhl, obere Extremitäten) ergibt
    eine Stufe zwischen der niedrigsten und der höchsten, die `einstufen` nennt, für jeden Fall. -/
theorem im_bereich (f : Fall) (v r u : Wertung) (hv : f.verhaltensstoerung ⊑ v)
    (hr : f.befund.rollstuhl ⊑ r) (hu : f.befund.obereExtremitaeten ⊑ u) (b : Bool) :
    gesamtNr f false ≤ gesamtNr (entscheiden f v r u) b ∧
    gesamtNr (entscheiden f v r u) b ≤ gesamtNr f true := by
  have hz := zuschlag_aufloesen f hv r u b
  have hr' := aufloesen_mono hr b
  have hu' := aufloesen_mono hu b
  exact ⟨nrAus_mono f hz.1 hr'.1 hu'.1, nrAus_mono f hz.2 hr'.2 hu'.2⟩

/-- Befund: Ist die Einstufung trotz offener Wertungen fest, bleibt sie bei jeder Entscheidung dieser
    Wertungen gleich; die Wertungen müssen dann nicht entschieden werden. -/
theorem fest_bleibt (f : Fall) (s : Stufe) (h : einstufen f = .fest s) (v r u : Wertung)
    (hv : f.verhaltensstoerung ⊑ v) (hr : f.befund.rollstuhl ⊑ r) (hu : f.befund.obereExtremitaeten ⊑ u)
    (b : Bool) : ausNr (gesamtNr (entscheiden f v r u) b) = s := by
  have hb := im_bereich f v r u hv hr hu b
  unfold einstufen at h
  split at h
  · next he =>
    have : gesamtNr (entscheiden f v r u) b = gesamtNr f false := by omega
    rw [this]
    exact Ergebnis.fest.inj h
  · exact absurd h (by simp)

/-- Beispiele mit offener Wertung: 80 Stunden und offene Verhaltensstörung ergeben Stufe 1 bis 3; 200 Stunden
    ohne Merkmal der Stufen 5 bis 7 ergeben fest Stufe 4, auch mit 45 Stunden Zuschlag; ein Rollstuhlfahrer
    mit offener Wertung der oberen Extremitäten und Inkontinenz hat Stufe 4 bis 5. -/
theorem offen_beispiele :
    einstufen (demenzFall .offen) = .offen .s1 .s3 ∧
    einstufen { demenzFall .offen with bedarf := { minutenMonat := stunden 200 } } = .fest .s4 ∧
    einstufen (erwachsen { minutenMonat := stunden 50 }
      { keinBefund with rollstuhl := .ja, inkontinenz := true, obereExtremitaeten := .offen })
      = .offen .s4 .s5 := by
  decide

/-- Ohne voraussichtlich sechsmonatigen Pflegebedarf gibt auch die Mindesteinstufung keine Stufe (Lesart,
    Annahme 5). -/
theorem ohne_sechs_monate_keine_stufe :
    einstufen (erwachsen { minutenMonat := stunden 70, dauertSechsMonate := false } blinderBefund)
      = .fest .keine := by
  decide

/-- Befund: „Hilfe allein“ gilt nur nach § 4 ohne Zuschlag und ohne Mindesteinstufung. Mit 50 Stunden Hilfe
    und sonst nichts: ohne Befund und ohne Verhaltensstörung keine Stufe; mit bejahter schwerer
    Verhaltensstörung (45 Stunden Zuschlag, zusammen 95 Stunden) Stufe 1; blind Stufe 4; mit offener
    Verhaltensstörung keine Stufe bis Stufe 1. -/
theorem hilfe_mit_zuschlag_oder_mindeststufe :
    einstufen (erwachsen { minutenMonat := hilfeMinuten alleHilfe } keinBefund) = .fest .keine ∧
    einstufen { erwachsen { minutenMonat := hilfeMinuten alleHilfe } keinBefund with
      verhaltensstoerung := .ja } = .fest .s1 ∧
    einstufen (erwachsen { minutenMonat := hilfeMinuten alleHilfe } blinderBefund) = .fest .s4 ∧
    einstufen { erwachsen { minutenMonat := hilfeMinuten alleHilfe } keinBefund with
      verhaltensstoerung := .offen } = .offen .keine .s1 := by
  decide

/-- Rechenbeispiele mit exaktem Ergebnis: Der Zuschlag fügt genau 50 Stunden (5 Jahre), 75 Stunden (14
    Jahre) und 45 Stunden (80 Jahre) zum Grundbedarf hinzu. -/
theorem zuschlag_minuten_genau :
    (mitZuschlag (kindFall 2) true).minutenMonat = stunden 90 ∧
    (mitZuschlag (jugendFall 14 .nein) true).minutenMonat = stunden 175 ∧
    (mitZuschlag (demenzFall .ja) true).minutenMonat = stunden 125 := by
  decide

/-! ## Die allgemeinen Sätze, angewandt auf Fälle -/

/-- **Beispiele zu `hilfe_hoechstens_50` und `nur_hilfe_keine_stufe`:** Hilfe bei Herbeischaffung und Wäsche zählt 20
    Stunden und gibt keine Stufe; Hilfe bei allen fünf Verrichtungen zählt höchstens 50 Stunden. -/
example :
    hilfeMinuten alleHilfe ≤ stunden 50 ∧
    stufe { minutenMonat := hilfeMinuten ⟨true, false, true, false, false⟩ } = .keine :=
  ⟨hilfe_hoechstens_50 _, nur_hilfe_keine_stufe _⟩

/-- **Beispiele zu `zuschlag_senkt_nie`, `blind_dann_sehbehindert` und `sehbehindert_lesarten_gleich`:** 80 Stunden ohne
    Zuschlag geben keine höhere Stufe als mit 45 Stunden Zuschlag; Visus 1/60 ohne Gesichtsfeldeinschränkung ist blind und
    damit hochgradig sehbehindert; bei Visus 1/20 sagen Dezimalzahl und Bruch in Abs 4 dasselbe. -/
example :
    (stufe (mitZuschlag (demenzFall .ja) false)).nr ≤ (stufe (mitZuschlag (demenzFall .ja) true)).nr ∧
    sehbehindert ⟨1, 60⟩ .ohneEinschraenkung = true ∧
    sehbehindert ⟨1, 20⟩ .ohneEinschraenkung = sehbehindertBruch ⟨1, 20⟩ .ohneEinschraenkung :=
  ⟨zuschlag_senkt_nie _, blind_dann_sehbehindert _ _ (by decide), sehbehindert_lesarten_gleich _ _⟩

/-- **Beispiele zu `nie_unter_paragraph4_und_mindeststufe` und `ohne_befund_wie_paragraph4`:** Blind mit 150 Stunden und
    außergewöhnlichem Pflegeaufwand liegt nicht unter Stufe 3 nach § 4 und nicht unter Mindeststufe 4; der Fall mit 80
    Stunden und bejahter Verhaltensstörung ohne Befund nach § 4a ist genau die Stufe nach § 4 mit Zuschlag. -/
example :
    ((stufe (mitZuschlag (erwachsen { minutenMonat := stunden 150, ausserordentlicherAufwand := true } blinderBefund)
        false)).nr ≤ nrAus (erwachsen { minutenMonat := stunden 150, ausserordentlicherAufwand := true } blinderBefund)
        false false false ∧
      mindestAus 50 blinderBefund false false ≤
        nrAus (erwachsen { minutenMonat := stunden 150, ausserordentlicherAufwand := true } blinderBefund)
        false false false) ∧
    gesamtNr (demenzFall .ja) false = (stufe (mitZuschlag (demenzFall .ja) (zuschlagGreift (demenzFall .ja) false))).nr :=
  ⟨nie_unter_paragraph4_und_mindeststufe _ false false false rfl, ohne_befund_wie_paragraph4 _ rfl false⟩

/-- **Beispiele zu `im_bereich` und `fest_bleibt`:** 80 Stunden mit offener Verhaltensstörung (Bereich Stufe 1 bis 3): die
    bejahte Verhaltensstörung liegt im Bereich; 200 Stunden mit offener Verhaltensstörung sind fest Stufe 4 und bleiben es,
    wenn sie bejaht wird. -/
example :
    (gesamtNr (demenzFall .offen) false ≤ gesamtNr (entscheiden (demenzFall .offen) .ja .nein .nein) false ∧
      gesamtNr (entscheiden (demenzFall .offen) .ja .nein .nein) false ≤ gesamtNr (demenzFall .offen) true) ∧
    ausNr (gesamtNr (entscheiden { demenzFall .offen with bedarf := { minutenMonat := stunden 200 } } .ja .nein .nein) false)
      = .s4 :=
  ⟨im_bereich _ _ _ _ (Or.inl rfl) (Or.inr rfl) (Or.inr rfl) false,
    fest_bleibt _ .s4 (by decide) _ _ _ (Or.inl rfl) (Or.inr rfl) (Or.inr rfl) false⟩

/-! ## Schnittstelle für den Offen-Ausgang (`Grundlagen.WertungSchnittstelle`) -/

open Grundlagen.WertungSchnittstelle

/-- Informationsordnung auf `Ergebnis`: Eine feste Stufe wird nur durch sich selbst verfeinert; ein Bereich `offen lo hi`
    durch jede feste Stufe in ihm und durch jeden engeren Bereich (Vergleich über `Stufe.nr`). -/
def Ergebnis.Verfeinert : Ergebnis → Ergebnis → Prop
  | .fest s, b => b = .fest s
  | .offen lo hi, .fest s => lo.nr ≤ s.nr ∧ s.nr ≤ hi.nr
  | .offen lo hi, .offen lo' hi' => lo.nr ≤ lo'.nr ∧ hi'.nr ≤ hi.nr

/-- `Ergebnis` als Ergebnistyp mit Offen-Ausgang: entschieden heißt eine feste Stufe. -/
instance : Verfeinerbar Ergebnis :=
  ⟨Ergebnis.Verfeinert, fun e => match e with | .fest _ => True | .offen _ _ => False⟩

/-- Ausgewiesen: Eine feste Stufe wird durch keine Verfeinerung mehr verändert, und jedes Ergebnis verfeinert sich selbst. -/
theorem ergebnis_maximal : EntschiedenMaximal Ergebnis := by
  refine ⟨fun x => ?_, fun x y hx h => ?_⟩
  · cases x <;> simp [Verfeinerbar.Verfeinert, Ergebnis.Verfeinert]
  · cases x with
    | fest s => exact h
    | offen lo hi => exact absurd hx id

/-- Hilfssatz: `ausNr` ist monoton in der Stufennummer. -/
private theorem ausNr_nr_mono {a b : Nat} (h : a ≤ b) : (ausNr a).nr ≤ (ausNr b).nr := by
  have hn : ∀ n, (ausNr n).nr = min n 7 := by
    intro n
    match n with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | n + 7 => simp [ausNr, Stufe.nr]
  rw [hn, hn]
  omega

/-- Hilfssatz: Wer die Wertungen eines schon entschiedenen Falls neu entscheidet, entscheidet den ursprünglichen Fall. -/
private theorem entscheiden_entscheiden (f : Fall) (v r u v' r' u' : Wertung) :
    entscheiden (entscheiden f v r u) v' r' u' = entscheiden f v' r' u' := rfl

/-- Die Einstufung eines Falls als Funktion der drei Wertungen (Verhaltensstörung, Rollstuhl, obere Extremitäten). -/
def einstufenNach (f : Fall) (p : Wertung × Wertung × Wertung) : Ergebnis :=
  einstufen (entscheiden f p.1 p.2.1 p.2.2)

/-- **Satz (Schnittstelle, `einstufen`):** Für jeden Fall ist die Einstufung monoton in den drei Wertungen: Wer eine offene
    Wertung entscheidet, erhält eine feste Stufe im genannten Bereich oder einen engeren Bereich, und eine feste Stufe bleibt
    fest. Das ist `im_bereich` und `fest_bleibt` in der gemeinsamen Sprache von `Grundlagen.WertungSchnittstelle`. Der Bereich
    nennt die Stufen bei »alle offenen Wertungen nein« und »alle ja«; dass jede Stufe dazwischen erreicht wird, sagt der Satz
    nicht. -/
theorem einstufen_monoton (f : Fall) : Monoton (einstufenNach f) := by
  intro p q hpq
  obtain ⟨hv, hr, hu⟩ : p.1 ⊑ q.1 ∧ p.2.1 ⊑ q.2.1 ∧ p.2.2 ⊑ q.2.2 := ⟨hpq.1, hpq.2.1, hpq.2.2⟩
  let g := entscheiden f p.1 p.2.1 p.2.2
  have hb : ∀ b, gesamtNr g false ≤ gesamtNr (entscheiden g q.1 q.2.1 q.2.2) b ∧
      gesamtNr (entscheiden g q.1 q.2.1 q.2.2) b ≤ gesamtNr g true :=
    im_bereich g q.1 q.2.1 q.2.2 hv hr hu
  rw [entscheiden_entscheiden] at hb
  have h0 := hb false
  have h1 := hb true
  have hlo : gesamtNr g false ≤ gesamtNr g true := Nat.le_trans h0.1 h0.2
  show Ergebnis.Verfeinert (einstufen g) (einstufen (entscheiden f q.1 q.2.1 q.2.2))
  unfold einstufen
  by_cases hg : gesamtNr g false = gesamtNr g true
  · have e1 : gesamtNr (entscheiden f q.1 q.2.1 q.2.2) false = gesamtNr g false := by omega
    have e2 : gesamtNr (entscheiden f q.1 q.2.1 q.2.2) true = gesamtNr g false := by omega
    simp only [hg, e1, e2, ↓reduceIte, Ergebnis.Verfeinert]
  · simp only [hg, ↓reduceIte]
    by_cases hq : gesamtNr (entscheiden f q.1 q.2.1 q.2.2) false = gesamtNr (entscheiden f q.1 q.2.1 q.2.2) true
    · simp only [hq, ↓reduceIte]
      exact ⟨ausNr_nr_mono h1.1, ausNr_nr_mono h1.2⟩
    · simp only [hq, ↓reduceIte]
      exact ⟨ausNr_nr_mono h0.1, ausNr_nr_mono h1.2⟩

/-- Hilfssatz: Eine offene Wertung, als `b` entschieden, wird von `mitVoreinstellung` wie die offene Wertung mit Voreinstellung
    `b` gerechnet; eine entschiedene bleibt. -/
private theorem mitVoreinstellung_entscheide (b c : Bool) (w : Wertung) :
    mitVoreinstellung c (entscheideWertung w (Wertung.ofBool b)) = mitVoreinstellung b w := by
  cases w <;> cases b <;> rfl

/-- Hilfssatz: Alle offenen Wertungen als `b` entschieden ergibt dieselbe Stufennummer wie `gesamtNr` mit Voreinstellung `b`. -/
private theorem gesamtNr_entscheide (f : Fall) (b c : Bool) :
    gesamtNr (entscheiden f (entscheideWertung f.verhaltensstoerung (Wertung.ofBool b))
      (entscheideWertung f.befund.rollstuhl (Wertung.ofBool b))
      (entscheideWertung f.befund.obereExtremitaeten (Wertung.ofBool b))) c = gesamtNr f b := by
  simp only [gesamtNr, zuschlagGreift, entscheiden, mitVoreinstellung_entscheide]
  rfl

/-- Hilfssatz: Keine Stufennummer liegt über 7. -/
private theorem gesamtNr_le_sieben (f : Fall) (o : Bool) : gesamtNr f o ≤ 7 := by
  have hs : ∀ s : Stufe, s.nr ≤ 7 := by intro s; cases s <;> decide
  unfold gesamtNr nrAus mindestAus rollstuhlNr sehNrAb3 sehNr
  split
  · omega
  · have := hs (stufe (mitZuschlag f (zuschlagGreift f o)))
    repeat' split
    all_goals omega

/-- Hilfssatz: Bis 7 ist `ausNr` umkehrbar. -/
private theorem ausNr_inj {a b : Nat} (ha : a ≤ 7) (hb : b ≤ 7) (h : ausNr a = ausNr b) : a = b := by
  have hn : ∀ n, (ausNr n).nr = min n 7 := by
    intro n
    match n with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
    | n + 7 => simp [ausNr, Stufe.nr]
  have := congrArg Stufe.nr h
  rw [hn, hn] at this
  omega

/-- **Satz (Schnittstelle, `einstufen`):** Der Offen-Ausgang ist exakt: Ist die Einstufung offen, ergeben die Entscheidungen
    »alle offenen Wertungen nein« und »alle ja« zwei verschiedene feste Stufen, die niedrigste und die höchste des Bereichs. Mit
    `einstufen_monoton` und `ergebnis_maximal` folgt aus `WertungSchnittstelle.offen_gdw`: offen genau dann, wenn zwei
    Entscheidungen der Wertungen verschieden ausgehen. -/
theorem einstufen_exakt (f : Fall) : Exakt (einstufenNach f) := by
  intro p hp
  let g := entscheiden f p.1 p.2.1 p.2.2
  let d : Bool → Wertung × Wertung × Wertung := fun b =>
    (entscheideWertung p.1 (Wertung.ofBool b), entscheideWertung p.2.1 (Wertung.ofBool b),
      entscheideWertung p.2.2 (Wertung.ofBool b))
  have hd : ∀ b c, gesamtNr (entscheiden f (d b).1 (d b).2.1 (d b).2.2) c = gesamtNr g b :=
    fun b c => gesamtNr_entscheide g b c
  have hfest : ∀ b, einstufenNach f (d b) = .fest (ausNr (gesamtNr g b)) := by
    intro b
    unfold einstufenNach einstufen
    rw [hd b false, hd b true]
    simp
  have hne : gesamtNr g false ≠ gesamtNr g true := by
    intro he
    apply hp
    show match einstufen g with | .fest _ => True | .offen _ _ => False
    unfold einstufen
    simp [he]
  have hv : ∀ (b : Bool) (w : Wertung), w ⊑ entscheideWertung w (Wertung.ofBool b) :=
    fun b w => entscheideWertung_verfeinert w (Wertung.ofBool b)
  refine ⟨d false, d true, ⟨hv false _, hv false _, hv false _⟩, ⟨hv true _, hv true _, hv true _⟩, ?_, ?_, ?_⟩
  · rw [hfest false]; trivial
  · rw [hfest true]; trivial
  · rw [hfest false, hfest true]
    intro h
    exact hne (ausNr_inj (gesamtNr_le_sieben g true) (gesamtNr_le_sieben g false) (Ergebnis.fest.inj h)).symm

/-- **Beispiel zu `einstufen_monoton` und `einstufen_exakt`:** 80 Stunden mit offener Verhaltensstörung ergeben Stufe 1 bis 3;
    mit bejahter Verhaltensstörung Stufe 3, mit verneinter Stufe 1, beide im Bereich und voneinander verschieden
    (`zuschlag_demenz`); die feste Stufe 4 bei 200 Stunden bleibt bei jeder Entscheidung (`Monoton.bestimmt_bleibt`). -/
example :
    Verfeinerbar.Verfeinert (einstufenNach (demenzFall .offen) (.offen, .nein, .nein))
      (einstufenNach (demenzFall .offen) (.ja, .nein, .nein)) ∧
    Verfeinerbar.Verfeinert (einstufenNach (demenzFall .offen) (.offen, .nein, .nein))
      (einstufenNach (demenzFall .offen) (.nein, .nein, .nein)) ∧
    einstufenNach { demenzFall .offen with bedarf := { minutenMonat := stunden 200 } } (.ja, .nein, .nein) = .fest .s4 := by
  refine ⟨?_, ?_, by decide⟩
  · show Ergebnis.Verfeinert _ _
    rw [show einstufenNach (demenzFall .offen) (.offen, .nein, .nein) = .offen .s1 .s3 by decide,
      show einstufenNach (demenzFall .offen) (.ja, .nein, .nein) = .fest .s3 by decide]
    exact ⟨by decide, by decide⟩
  · show Ergebnis.Verfeinert _ _
    rw [show einstufenNach (demenzFall .offen) (.offen, .nein, .nein) = .offen .s1 .s3 by decide,
      show einstufenNach (demenzFall .offen) (.nein, .nein, .nein) = .fest .s1 by decide]
    exact ⟨by decide, by decide⟩

/-- **Beispiel zu `WertungSchnittstelle.offen_gdw`:** Für jeden Fall und jede Lage der Wertungen ist die Einstufung genau dann
    offen, wenn zwei Entscheidungen der offenen Wertungen verschiedene feste Stufen ergeben; hier für den Fall mit 80 Stunden. -/
example (p : Wertung × Wertung × Wertung) :
    ¬ Verfeinerbar.Entschieden (einstufenNach (demenzFall .offen) p) ↔
      ∃ p1 p2, Verfeinerbar.Verfeinert p p1 ∧ Verfeinerbar.Verfeinert p p2 ∧
        Verfeinerbar.Entschieden (einstufenNach (demenzFall .offen) p1) ∧
        Verfeinerbar.Entschieden (einstufenNach (demenzFall .offen) p2) ∧
        einstufenNach (demenzFall .offen) p1 ≠ einstufenNach (demenzFall .offen) p2 :=
  offen_gdw ergebnis_maximal (einstufen_monoton _) (einstufen_exakt _) p

end AustrianLawLean.BPGG.Einstufung
