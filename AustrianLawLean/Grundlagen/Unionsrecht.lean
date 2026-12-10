import AustrianLawLean.Grundlagen.Stufenbau
import AustrianLawLean.DSGVO.Betroffenenrechte
import AustrianLawLean.KSchG.GemischterZweck
import AustrianLawLean.UrlG.Ersatzleistung

/-!
# Unionsrecht: Kern (Rechtsakte, unmittelbare Wirkung, Anwendungsvorrang, konforme Auslegung)

Quellen sind **EUR-Lex-Texte, nicht das RIS**, deutsche Fassung, abgerufen am 6. Dezember 2026: die konsolidierte Fassung der
Verträge (Amtsblatt C 202 vom 7. 6. 2016; CELEX `12016E288`, `12016M006`, `12016P051`, `12016P031`, `12016E263`), die
Urteile des Gerichtshofs (CELEX `61962CJ0026`, `61964CJ0006`, `61970CJ0011`, `61977CJ0106`, `61978CJ0148`, `61983CJ0014`,
`61984CJ0152`, `61989CJ0106`, `61989CJ0188`, `61992CJ0091`, `62001CJ0397`, `62016CJ0684`; beim Review dazu `62010CJ0282`, `62021CJ0120`, `61994CJ0194`,
`61998CJ0443`, `62016CJ0414`) und die Richtlinien 2003/88/EG
(`32003L0088`) und 2011/83/EU (`32011L0083`) sowie die DSGVO (`32016R0679`). Die HTML-Seiten von `eur-lex.europa.eu` ließen
sich von dieser Maschine nicht abrufen (Schutzabfrage des Servers); der Text stammt aus denselben Dokumenten, ausgeliefert vom Amt
für Veröffentlichungen der EU (`https://publications.europa.eu/resource/celex/<CELEX>`). Die Urteile der 1960er bis 1980er Jahre
stehen dort in Großbuchstaben (und mit „ss“ statt „ß“); sie sind hier in normaler Schreibung wiedergegeben, wörtlich sonst. Zitate
aus Urteilen mit Randnummern (Rn) sind von Hand gegen den abgerufenen Text verglichen. `tools/zitate.py` prüft EU-Recht nicht.
Aus dem RIS: OGH 8 ObA 23/23z (27. 6. 2023), Entscheidungstext `JJT_20230627_OGH0002_008OBA00023_23Z0000_000` (Rz-Zählung des
Textes), CC BY 4.0.

Zitate (Verträge, Charta, Verordnung, Richtlinien):
* **Art 288 AEUV:** „Für die Ausübung der Zuständigkeiten der Union nehmen die Organe Verordnungen, Richtlinien, Beschlüsse,
  Empfehlungen und Stellungnahmen an. Die Verordnung hat allgemeine Geltung. Sie ist in allen ihren Teilen verbindlich und gilt
  unmittelbar in jedem Mitgliedstaat. Die Richtlinie ist für jeden Mitgliedstaat, an den sie gerichtet wird, hinsichtlich des zu
  erreichenden Ziels verbindlich, überlässt jedoch den innerstaatlichen Stellen die Wahl der Form und der Mittel. Beschlüsse sind
  in allen ihren Teilen verbindlich. Sind sie an bestimmte Adressaten gerichtet, so sind sie nur für diese verbindlich. Die
  Empfehlungen und Stellungnahmen sind nicht verbindlich.“
* **Art 6 Abs 1 EUV:** „[…] die Charta der Grundrechte und die Verträge sind rechtlich gleichrangig. Durch die Bestimmungen der
  Charta werden die in den Verträgen festgelegten Zuständigkeiten der Union in keiner Weise erweitert.“
* **Art 51 Abs 1 GRC:** „Diese Charta gilt für die Organe, Einrichtungen und sonstigen Stellen der Union unter Wahrung des
  Subsidiaritätsprinzips und für die Mitgliedstaaten ausschließlich bei der Durchführung des Rechts der Union.“
* **Art 31 Abs 2 GRC:** „Jede Arbeitnehmerin und jeder Arbeitnehmer hat das Recht auf eine Begrenzung der Höchstarbeitszeit, auf
  tägliche und wöchentliche Ruhezeiten sowie auf bezahlten Jahresurlaub.“
* **Art 263 AEUV Abs 2** (Prüfung der Angabe aus `Grundlagen.Stufenbau`): Klagen „wegen Unzuständigkeit, Verletzung wesentlicher
  Formvorschriften, Verletzung der Verträge oder einer bei ihrer Durchführung anzuwendenden Rechtsnorm oder wegen
  Ermessensmissbrauchs“. Der Wortlaut stimmt mit der Angabe dort überein.
* **Art 99 Abs 2 DSGVO** (Verordnung (EU) 2016/679): „Sie gilt ab dem 25. Mai 2018. Diese Verordnung ist in allen ihren Teilen
  verbindlich und gilt unmittelbar in jedem Mitgliedstaat.“
* **Art 28 Abs 1 RL 2011/83/EU:** „Die Mitgliedstaaten erlassen und veröffentlichen bis zum 13. Dezember 2013 die Rechts- und
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. […] Sie wenden diese Maßnahmen ab dem
  13. Juni 2014 an.“
* **Art 7 Abs 1 RL 2003/88/EG:** „Die Mitgliedstaaten treffen die erforderlichen Maßnahmen, damit jeder Arbeitnehmer einen
  bezahlten Mindestjahresurlaub von vier Wochen nach Maßgabe der Bedingungen für die Inanspruchnahme und die Gewährung erhält,
  die in den einzelstaatlichen Rechtsvorschriften und/oder nach den einzelstaatlichen Gepflogenheiten vorgesehen sind.“

## Was modelliert ist

Der **Rahmen**, nicht der Inhalt des Unionsrechts. (1) **Primärrecht:** EUV, AEUV und Charta stehen gleichrangig auf der Stufe
`unionPrimaer` (`Primaerrecht`, Art 6 Abs 1 EUV); der Anwendungsbereich der Charta (Art 51 Abs 1 GRC) ist nur die Bedingung
„Durchführung des Rechts der Union“ (`chartaBindet`). (2) **Rechtsakte** nach Art 288 AEUV (`Rechtsakt`): verbindlich oder nicht,
allgemeine Geltung, Wahl von Form und Mitteln. (3) **Unmittelbare Wirkung** als Funktion `wirkung` einer `Sachlage` (Rechtsakt,
Stichtag, Geltungsbeginn, Ende der Umsetzungsfrist, Bestimmung unbedingt und hinreichend genau, Gegenpartei Staat oder
Privater, Stand der Umsetzung): Die Verordnung gilt unmittelbar; die Richtlinie wirkt nur nach Fristablauf, bei fehlender oder
fehlerhafter Umsetzung, wenn die Bestimmung unbedingt und hinreichend genau ist, und nur gegenüber dem Staat
(`richtlinie_unmittelbar_iff`). (4) **Verbindung zum Stufenbau:** `entgegensteht` berechnet den Parameter
`Stufenbau.Lage.unionsrechtswidrig` aus der Sachlage (`mitUnionsrecht`). (5) **Unionsrechtskonforme Auslegung**
(`auslegungspflicht`, `ergebnis`): die Pflicht, das nationale Recht „so weit wie möglich“ im Sinn der Richtlinie auszulegen, mit
der Grenze des nationalen Rechts als Parameter `auslegungMoeglich`. (6) **Charta unter Privaten** (`chartaErgebnis`), soweit
belegt. (7) **Anschluss:** DSGVO (`dsgvo`), RL 2011/83 und KSchG (`rl2011_83`), Urlaubsverjährung (`urlaubRichtlinie`).

## Rechtsprechung (EuGH, im Original gelesen)

Weder `ris.py judikatur` noch der OGH kennen den EuGH-Text; abgefragt wurde `ris.py judikatur "B-VG Art9" --gericht Vfgh`
(23 Treffer, 10 gesehen: Hoheitsrechtsübertragung, kein Rechtssatz zur Wirkung von Richtlinien gefunden). Alles Folgende ist
EuGH-Wortlaut aus EUR-Lex (siehe oben); was darüber hinausgeht, ist als Modellannahme gekennzeichnet.
* **Unmittelbare Wirkung des Primärrechts.** EuGH 5. 2. 1963, Rs 26/62 (van Gend & Loos), Entscheidungsgründe B (Seite 25 der
  deutschen Ausgabe): „Das von der Gesetzgebung der Mitgliedstaaten unabhängige Gemeinschaftsrecht soll daher den Einzelnen,
  ebenso wie es ihnen Pflichten auferlegt, auch Rechte verleihen.“ Das Modell überträgt dies nur auf die Charta (siehe unten),
  nicht auf den Vertragsinhalt.
* **Vorrang.** EuGH 15. 7. 1964, Rs 6/64 (Costa/ENEL), Entscheidungsgründe (Seite 1270 der deutschen Ausgabe): „Aus alledem
  folgt, dass dem vom Vertrag geschaffenen, somit aus einer autonomen Rechtsquelle fließenden Recht wegen dieser seiner
  Eigenständigkeit keine wie immer gearteten innerstaatlichen Rechtsvorschriften vorgehen können, wenn ihm nicht sein
  Charakter als Gemeinschaftsrecht aberkannt und wenn nicht die Rechtsgrundlage der Gemeinschaft selbst in Frage gestellt werden
  soll.“ Davor: „Der Vorrang des Gemeinschaftsrechts wird auch durch Artikel 189 bestätigt; ihm zufolge ist die Verordnung
  ‚verbindlich‘ und ‚gilt unmittelbar in jedem Mitgliedstaat‘.“ (Das ist Art 288 Abs 2 AEUV in der Fassung des EWG-Vertrags.)
  EuGH 9. 3. 1978, Rs 106/77 (Simmenthal), Rn 21/23: jeder staatliche Richter ist verpflichtet, „das Gemeinschaftsrecht
  uneingeschränkt anzuwenden und die Rechte, die es den einzelnen verleiht, zu schützen, indem er jede möglicherweise
  entgegenstehende Bestimmung des nationalen Rechts, gleichgültig, ob sie früher oder später als die Gemeinschaftsnorm ergangen
  ist, unangewendet lässt“; Rn 24: „aus eigener Entscheidungsbefugnis“, „ohne dass es die vorherige Beseitigung dieser Bestimmung
  auf gesetzgeberischem Wege oder durch irgendein anderes verfassungsrechtliches Verfahren beantragen oder abwarten müsste“.
  Beide Zitate aus `Grundlagen.Stufenbau` (AP 101) sind damit im Original geprüft und stimmen. EuGH 17. 12. 1970, Rs 11/70
  (Internationale Handelsgesellschaft), Rn 3: „Daher kann es die Gültigkeit einer Gemeinschaftshandlung oder deren Geltung in einem
  Mitgliedstaat nicht berühren, wenn geltend gemacht wird, die Grundrechte in der ihnen von der Verfassung dieses Staates gegebenen
  Gestalt oder die Strukturprinzipien der nationalen Verfassung seien verletzt.“ Das ist der Beleg des EuGH für den Vorrang auch
  gegenüber nationalem Verfassungsrecht; die Annahme in `Stufenbau`, den Anwendungsvorrang auf Verfassungsrecht zu erstrecken, ist
  damit für die Sicht des EuGH belegt, nicht für die Sicht des VfGH (dort kein Rechtssatz gefunden).
* **Richtlinie: Wirkung gegenüber dem Staat.** EuGH 5. 4. 1979, Rs 148/78 (Ratti), Rn 20 bis 24: Es wäre „unvereinbar,
  grundsätzlich auszuschließen, dass sich betroffene Personen auf die durch die Richtlinie auferlegte Verpflichtung berufen
  können“; das nationale Gericht muss dem Antrag stattgeben, „sofern die in Frage stehende Verpflichtung unbedingt und
  hinreichend genau ist“; „dass ein Mitgliedstaat nach dem Ablauf der zur Durchführung einer Richtlinie gesetzten Frist sein dieser
  Richtlinie noch nicht angepasstes innerstaatliches Recht […] nicht auf eine Person anwenden kann, die den Vorschriften der
  Richtlinie nachgekommen ist“. EuGH 26. 2. 1986, Rs 152/84 (Marshall), Rn 46: „in all den Fällen, in denen Bestimmungen einer
  Richtlinie inhaltlich als unbedingt und hinreichend genau erscheinen, die Einzelnen berechtigt sind, sich gegenüber dem Staat auf
  diese Bestimmungen zu berufen, wenn der Staat die Richtlinie nicht fristgemäß in nationales Recht umsetzt oder eine unzutreffende
  Umsetzung der Richtlinie vornimmt“; Rn 49: Das gilt unabhängig davon, „in welcher Eigenschaft – als Arbeitgeber oder als
  Hoheitsträger – der Staat handelt“.
* **Richtlinie: keine Wirkung unter Privaten.** Marshall Rn 48: „eine Richtlinie nicht selbst Verpflichtungen für einen einzelnen
  begründen kann und dass eine Richtlinienbestimmung daher als solche nicht gegenüber einer derartigen Person in Anspruch genommen
  werden kann“. EuGH 14. 7. 1994, C-91/92 (Faccini Dori), Rn 20 und 24: „Eine Ausdehnung dieser Rechtsprechung auf den Bereich
  der Beziehungen zwischen den Bürgern hieße, der Gemeinschaft die Befugnis zuzuerkennen, mit unmittelbarer Wirkung zu Lasten
  der Bürger Verpflichtungen anzuordnen, obwohl sie dies nur dort darf, wo ihr die Befugnis zum Erlaß von Verordnungen zugewiesen
  ist.“ Rn 25: Der Verbraucher kann ein Widerrufsrecht gegenüber dem Gewerbetreibenden „nicht auf die Richtlinie selbst stützen“
  (Haustürgeschäft, RL 85/577). EuGH, verbundene Rs C-397/01 bis C-403/01 (Pfeiffer u. a.; Urteil vom 5. 10. 2004, das Datum steht nicht im abgerufenen Text), Rn 109: „sogar eine klare, genaue und
  unbedingte Richtlinienbestimmung, mit der dem Einzelnen Rechte gewährt oder Verpflichtungen auferlegt werden sollen,“ könne
  „im Rahmen eines Rechtsstreits, in dem sich ausschließlich Private gegenüberstehen, nicht als solche Anwendung finden“.
* **Ausnahme: Unanwendbarkeit unter Privaten.** EuGH 26. 9. 2000, C-443/98 (Unilever Italia), Rn 50 f: Zwar könne eine Richtlinie
  „nicht selbst Verpflichtungen Einzelner begründen und daher nicht als solche ihnen gegenüber herangezogen werden“; diese
  Rechtsprechung gelte „jedoch nicht für den Fall, dass die Nichtbeachtung der Artikel 8 oder 9 der Richtlinie 83/189, die einen
  wesentlichen Verfahrensfehler darstellt, die Unanwendbarkeit der unter Verstoß gegen einen dieser Artikel erlassenen
  technischen Vorschrift nach sich zieht“; in einem solchen Fall lege die Richtlinie „keineswegs den materiellen Inhalt der
  Rechtsnorm fest“ (Rn 51); Rn 49: Die Unanwendbarkeit könne „in einem Rechtsstreit zwischen Einzelnen geltend gemacht
  werden“. Ebenso C-194/94 (CIA Security), Rn 54 f. Das Modell kennt diese Ausnahme nicht (siehe `richtlinie_privater_nie_unmittelbar`).
* **Staatsbegriff.** EuGH 12. 7. 1990, C-188/89 (Foster), Rn 20: „Demgemäß gehört jedenfalls eine Einrichtung, die unabhängig von
  ihrer Rechtsform kraft staatlichen Rechtsakts unter staatlicher Aufsicht eine Dienstleistung im öffentlichen Interesse zu
  erbringen hat und die hierzu mit besonderen Rechten ausgestattet ist, die über das hinausgehen, was für die Beziehungen zwischen
  Privatpersonen gilt, zu den Rechtssubjekten, denen die unmittelbar anwendbaren Bestimmungen einer Richtlinie entgegengehalten
  werden können.“ Das Modell nimmt das nur als hinreichende Bedingung („jedenfalls“, `fosterStaat`).
* **Unionsrechtskonforme Auslegung.** EuGH 10. 4. 1984, Rs 14/83 (von Colson und Kamann), Rn 26: Das nationale Gericht hat „dieses
  nationale Recht im Lichte des Wortlauts und des Zwecks der Richtlinie auszulegen […], um das in Artikel 189 Absatz 3 genannte
  Ziel zu erreichen“. EuGH 13. 11. 1990, C-106/89 (Marleasing), Rn 8: das Gericht muss „seine Auslegung soweit wie möglich am
  Wortlaut und Zweck der Richtlinie ausrichten“. Pfeiffer Rn 113: „so weit wie möglich anhand des Wortlauts und des Zweckes dieser
  Richtlinie auslegen“; Rn 116: Wenn „das nationale Recht durch die Anwendung seiner Auslegungsmethoden“ eine Auslegung zulässt,
  „ist das nationale Gericht verpflichtet, die gleichen Methoden anzuwenden, um das von der Richtlinie verfolgte Ziel zu
  erreichen“; Rn 119: auch bei einem Rechtsstreit „ausschließlich zwischen Privaten“. **Die Grenze „contra legem“** steht in
  Pfeiffer nicht als Wort; die Grenze der Auslegung ist dort das, was die nationalen Auslegungsmethoden hergeben (Rn 116).
  Ausdrücklich steht sie in EuGH 24. 1. 2012, C-282/10 (Dominguez), Rn 25: Die Verpflichtung zur konformen Auslegung finde „in
  den allgemeinen Rechtsgrundsätzen ihre Schranken und darf nicht als Grundlage für eine Auslegung contra legem des nationalen
  Rechts dienen“ (dort mit Verweis auf Impact, C-268/06, Rn 100, und Angelidaki, Rn 199); Rn 23: Die Frage, ob eine nationale
  Bestimmung „unangewendet bleiben muss, nur stellt, wenn keine unionsrechtskonforme Auslegung dieser Bestimmung möglich ist“ (daher
  steht die Auslegung in `ergebnis` vor der Verdrängung); Rn 27: die Gerichte müssen „unter Anwendung der dort anerkannten
  Auslegungsmethoden alles tun, was in ihrer Zuständigkeit liegt“. Das Modell führt die Grenze als Parameter
  `auslegungMoeglich`.
* **Staatshaftung** nur erwähnt: Faccini Dori Rn 27 verweist auf Francovich (C-6/90 und C-9/90) für den Fall, dass das Ziel nicht
  durch Auslegung erreicht wird; nicht modelliert.
* **Charta unter Privaten.** EuGH 6. 11. 2018, C-684/16 (Max-Planck-Gesellschaft), Große Kammer (betrifft den **Verfall** des
  Urlaubs am Ende des Bezugszeitraums, nicht die Verjährung), Rn 66 bis 68: Art 7 RL 2003/88 „kann
  daher, obwohl er die Kriterien der Unbedingtheit und hinreichenden Genauigkeit erfüllt […], nicht in einem Rechtsstreit zwischen
  Privaten geltend gemacht werden“. Rn 74: „Folglich verleiht Art. 31 Abs. 2 der Charta schon für sich allein den Arbeitnehmern ein
  Recht, das sie in einem Rechtsstreit gegen ihren Arbeitgeber in einem vom Unionsrecht erfassten und daher in den
  Anwendungsbereich der Charta fallenden Sachverhalt als solches geltend machen können“. Rn 76: „Hingegen trifft Art. 51 Abs. 1 der
  Charta keine Regelung darüber, ob Privatpersonen gegebenenfalls unmittelbar zur Einhaltung einzelner Bestimmungen der Charta
  verpflichtet sein können, und kann demnach nicht dahin ausgelegt werden, dass dies kategorisch ausgeschlossen wäre.“ Rn 78: Das
  Gericht habe bereits anerkannt, dass das Verbot des Art 21 Abs 1 GRC „schon für sich allein dem Einzelnen ein Recht verleiht, das
  er in einem Rechtsstreit gegen eine andere Privatperson als solches geltend machen kann“ (dort mit Verweis auf C-414/16
  Egenberger; beim Review gelesen: Rn 76 dort „schon für sich allein dem Einzelnen ein Recht […], das er in einem Rechtsstreit,
  der einen vom Unionsrecht erfassten Bereich betrifft, als solches geltend machen kann“). Tenor Nr 2: Kann die nationale Regelung nicht im Einklang mit Art 7 RL 2003/88 und Art 31 Abs 2
  GRC ausgelegt werden, hat das Gericht „diese nationale Regelung unangewendet zu lassen und dafür Sorge zu tragen“, dass der
  Arbeitnehmer seine Ansprüche nicht verliert, wenn der Arbeitgeber nicht nachweisen kann, dass er mit aller gebotenen Sorgfalt
  gehandelt hat.
* **Urlaubsverjährung.** EuGH 22. 9. 2022, C-120/21 (LB/TO), Tenor und Rn 32: „Art. 7 der Richtlinie 2003/88/EG […] und Art. 31
  Abs. 2 der Charta der Grundrechte der Europäischen Union sind dahin auszulegen, dass sie einer nationalen Regelung
  entgegenstehen, nach der der Anspruch auf bezahlten Jahresurlaub […] nach Ablauf einer Frist von drei Jahren verjährt, […]
  wenn der Arbeitgeber den Arbeitnehmer nicht tatsächlich in die Lage versetzt hat, diesen Anspruch wahrzunehmen.“ Rn 32: Art 7
  RL 2003/88 „widerspiegelt und konkretisiert“ das Grundrecht in Art 31 Abs 2 GRC. Das ist das Urteil, auf das sich der OGH
  stützt (Rz 6 und 13); es unterscheidet im Tenor nicht zwischen Richtlinie und Charta.
* **OGH 8 ObA 23/23z** (27. 6. 2023, Entscheidungstext): Rz 6 (Wiedergabe des Berufungsurteils): „Der Anwendungsvorrang des
  Unionsrechts führe dazu, dass die nationale Regelung des § 4 Abs 5 UrlG insoweit unangewendet bleiben müsse.“ Rz 10: „Nach
  Art 31 Abs 2 GRC hat jeder Arbeitnehmer das Recht auf bezahlten Jahresurlaub.“ Rz 11: C-684/16 und C-619/16 hätten ausgesprochen, dass „Art 31 Abs 2 GRC und Art 7“ der
  Verjährung entgegenstehen; Rz 13: „Nunmehr“ C-120/21; Rz 15: Die Erstbeklagte habe gegen ihre vom EuGH
  festgelegte Verpflichtung verstoßen, „was einer Verjährung des Urlaubsanspruchs nach Art 7 Abs 1 der Arbeitszeit-Richtlinie
  2003/88/EG entgegensteht“. Die Wörter „Charta“, „unmittelbar“ und „richtlinienkonform“ kommen im Entscheidungstext nicht vor;
  welchen Weg der OGH wählt (unmittelbare Wirkung der Charta unter Privaten oder richtlinienkonforme Auslegung), sagt der Text
  nicht. Der Gerichtshof selbst (C-684/16) ordnet beide Wege ein (siehe oben und Spannungen).
* **OGH 8 ObS 1/25t** (30. 9. 2025, `ECLI:AT:OGH0002:2025:008OBS00001.25T.0930.000`, Entscheidungstext, Rz 24 f) und **8 ObS 1/26v**
  (20. 5. 2026, `ECLI:AT:OGH0002:2026:008OBS00001.26V.0520.000`, Rz 5; beide zum IESG, also nicht unter Privaten):
  Beide wiederholen RS0134421 und sprechen von einem „Vorrang des Unionsrechts“, der „nur so weit“ reiche, „wie Art 7 Abs 1
  Arbeitszeit-RL einen bezahlten Mindestjahresurlaub von vier Wochen vorsieht“ (8 ObS 1/25t Rz 25). Art 31 Abs 2 GRC nennt 8 ObS 1/25t
  Rz 24 nur als Wiedergabe von C-518/20 Rn 24 f und C-120/21 Rn 32 f („ausdrücklich verankert“); 8 ObS 1/26v nennt nur Art 7 Abs 1.
  Auch diese Texte sagen nicht, ob der Vorrang über die Charta, die unmittelbare Wirkung der Richtlinie oder konforme Auslegung läuft
  („Anwendungsvorrang“ steht in 8 ObS 1/25t nur in der Wiedergabe des Klagevorbringens). **Issue #113, teilweise:** Der Weg bleibt offen;
  die Folgeentscheidungen belegen nur, dass der OGH bei Art 7 Abs 1 und „Vorrang des Unionsrechts“ bleibt.

## Spannungen

### Die Richtlinie wirkt nicht unter Privaten, die Charta schon: dasselbe Recht auf bezahlten Jahresurlaub, zwei Ergebnisse
**Art:** Unionsrecht

**Wortlaut:** Art 288 Abs 3 AEUV „Die Richtlinie ist für jeden Mitgliedstaat, an den sie gerichtet wird, hinsichtlich des zu
erreichenden Ziels verbindlich […]“; Art 51 Abs 1 GRC „[…] für die Mitgliedstaaten ausschließlich bei der Durchführung des Rechts
der Union.“ (EUR-Lex, CELEX `12016E288`, `12016P051`)

**Rechtsprechung:** EuGH C-684/16 Rn 67 f.: Eine „klare, genaue und nicht von Bedingungen abhängige Bestimmung einer Richtlinie“
kann „im Rahmen eines Rechtsstreits, in dem sich ausschließlich Private gegenüberstehen, keine Anwendung finden“; Rn 74:
Art 31 Abs 2 GRC verleiht Arbeitnehmern „schon für sich allein“ ein Recht, das sie „in einem Rechtsstreit gegen ihren Arbeitgeber“
geltend machen können.

**Modell:** `richtlinie_privater_nie_unmittelbar` (im Modell wirkt die Richtlinie gegenüber Privaten nie unmittelbar; die Ausnahme
der Rechtsprechung für Unanwendbarkeit nicht notifizierter technischer Vorschriften ist nicht modelliert) gegen
`charta_verdraengt_richtlinie_nicht` (bei denselben Tatsachen verdrängt die unbedingte Charta-Bestimmung, die Richtlinie nicht).
Für die Urlaubsverjährung zeigt `urlaub_richtlinie_oder_charta` beide Ergebnisse. Die Verallgemeinerung auf andere
Charta-Bestimmungen ist ein Parameter (`unbedingt`): belegt ist sie in der gelesenen Rechtsprechung für Art 31 Abs 2, für
Art 21 Abs 1 nur über die Wiedergabe in Rn 78.

### Der Wortlaut des Art 288 Abs 3 AEUV nennt nur die Zielverbindlichkeit, der EuGH leitet daraus die Wirkung gegenüber dem Staat ab
**Art:** Unionsrecht

**Wortlaut:** Art 288 Abs 3 AEUV „Die Richtlinie ist für jeden Mitgliedstaat, an den sie gerichtet wird, hinsichtlich des zu
erreichenden Ziels verbindlich, überlässt jedoch den innerstaatlichen Stellen die Wahl der Form und der Mittel.“ (EUR-Lex, CELEX
`12016E288`)

**Rechtsprechung:** EuGH Rs 148/78 Rn 20 bis 24: Mit der verbindlichen Wirkung wäre es „unvereinbar, grundsätzlich auszuschließen,
dass sich betroffene Personen auf die durch die Richtlinie auferlegte Verpflichtung berufen können“; Rs 152/84 Rn 46: „sofern […]
unbedingt und hinreichend genau“ und der Staat „die Richtlinie nicht fristgemäß in nationales Recht umsetzt oder eine unzutreffende
Umsetzung […] vornimmt“.

**Modell:** `richtlinie_unmittelbar_iff` setzt die Voraussetzungen der Rechtsprechung (Frist, keine ordnungsgemäße Umsetzung,
unbedingt und hinreichend genau, Staat) als einzige Bedingungen. Der Wortlaut des Vertrags allein trüge keine dieser Bedingungen.

## Befunde

* **Im Modell: Richtlinie gegen Private nie, Verordnung unabhängig von der Gegenpartei** (`richtlinie_privater_nie_unmittelbar`,
  `verordnung_gegenpartei_egal`): Das sind **Modellierungsentscheidungen** (Folgen der Definition von `wirkung`), keine Ergebnisse
  über das Recht. Ob ein Rechtsakt unmittelbar wirkt, hängt im Modell bei der Verordnung nur vom Geltungsbeginn ab (die
  Bestimmtheit prüft erst `entgegensteht`), bei der Richtlinie von vier Bedingungen (`richtlinie_unmittelbar_iff`). Die
  Rechtsprechung kennt für Richtlinien eine Ausnahme unter Privaten (Unanwendbarkeit einer nicht notifizierten technischen
  Vorschrift, CIA Security Rn 54 f, Unilever Italia Rn 49 bis 51), das Modell nicht. Bei den Beispielen erreicht `wirkung` jeden
  Ausgang (`wirkung_beispiele`).
* **Anwendungsvorrang aus dem Modell statt als Parameter** (`entgegensteht`, `mitUnionsrecht`): Gegenüber einem Privaten greift der
  Anwendungsvorrang für eine Richtlinie im Modell nie (`richtlinie_privater_nie_entgegen`, `anwendbar_richtlinie_privater`; mit der
  genannten Ausnahme der Rechtsprechung); eine geltende, hinreichend genaue Verordnung verdrängt eine entgegenstehende nationale
  Norm auch ohne Aufhebung (`verordnung_kann_verdraengen`, `anwendbar_verordnung`); eine Richtlinie vor Fristablauf im Modell nie
  (`richtlinie_vor_fristablauf_nie_entgegen`). Eine nationale Norm wird nur unanwendbar, wenn **keine** konforme Auslegung möglich
  ist (`ergebnis`, `mitUnionsrecht`; EuGH Dominguez Rn 23): Eine Richtlinie gegenüber dem Staat mit möglicher Auslegung führt zu
  `konformAusgelegt`, nicht zur Verdrängung (`ergebnis_beispiele`, `anwendbar_beispiele`). Ein Verstoß gegen eine
  Empfehlung begründet keinen Vorrang (`empfehlung_hat_stufe`): die Relation `Stufenbau.anwendungsvorrang` auf Stufen ist nur eine
  obere Schranke (`anwendungsvorrang_obere_schranke`). Das beantwortet den Fund aus dem Review von AP 101 (Voraussetzung
  „unmittelbar anwendbar“).
* **Richtlinie unter Privaten: Auslegung statt Verdrängung** (`richtlinie_privater_ergebnis`, `rl2011_83_privater`): Nach Fristablauf
  ist das nationale Recht, wo es die Auslegungsmethoden zulassen, konform auszulegen; sonst bleibt es anwendbar. Das gilt auch für
  die RL 2011/83 und das KSchG, gleich ob umgesetzt oder nicht; gegenüber dem Staat wirkt dieselbe Richtlinie bei Nichtumsetzung
  unmittelbar (`rl2011_83_staat`).
* **DSGVO als Instanz** (`dsgvo_gilt_unmittelbar`): Die DSGVO gilt ab dem 25. Mai 2018 unmittelbar, ohne österreichisches Gesetz
  (Art 99 Abs 2 DSGVO im Wortlaut, im Modell `geltungAb`). Dass sie widersprechendes nationales Recht verdrängt, setzt das Modell
  mit den Parametern `widerspruch` und `hinreichend` voraus (Lage `dsgvo` mit `widerspruch := true`); welche Bestimmung der
  DSGVO ohne Durchführungsmaßnahme anwendbar ist (Öffnungsklauseln), ist nicht modelliert.
* **Die Urlaubsverjährung** (`urlaub_richtlinie_oder_charta`): Über die Richtlinie allein bliebe § 4 Abs 5 UrlG gegenüber dem privaten
  Arbeitgeber anwendbar, **wenn** keine konforme Auslegung möglich ist (`auslegungMoeglich := false` ist hier eine Annahme, die der
  OGH nicht prüft); das Ergebnis von 8 ObA 23/23z (kein Verlust des unionsrechtlich gesicherten Urlaubs ohne Hinweis) trägt
  im Modell nur die konforme Auslegung oder die Charta. Der EuGH selbst (C-120/21, Tenor) nennt Art 7 RL 2003/88 und Art 31 Abs 2
  GRC gemeinsam; der OGH stützt sich in Rz 15 auf Art 7 Abs 1 der Richtlinie und sagt nicht, auf welchem Weg dieser unter Privaten
  wirkt. Das Modell beschreibt daher einen möglichen Weg, nicht die Begründung des OGH. (Issue #113, teilweise: auch 8 ObS 1/25t und 8 ObS 1/26v nennen den Weg nicht, siehe Rechtsprechung.)

**Annahmen:** (1) `hinreichend` (unbedingt und hinreichend genau) ist ein Parameter je Bestimmung, auch bei Verordnungen (Annahme:
„gilt unmittelbar“ im Wortlaut des Art 288 Abs 2 heißt nicht, dass jede Bestimmung ohne Durchführungsakt anwendbar ist; das ist
nicht geprüft). (2) `auslegungMoeglich` ist ein Parameter (Grenze der Auslegung nach nationalem Recht). (3) Die Foster-Formel ist nur
hinreichend. (4) `entgegensteht` fordert einen Widerspruch (`widerspruch`) als Eingabe; ob einer besteht, ist Rechtsanwendung.
(5) Die Reihenfolge der Hindernisse in `richtlinieHindernis` (welches zuerst genannt wird) ist Modellierung, die Wirkung hängt nur
davon ab, ob eines besteht. (6) Als Ende der Umsetzungsfrist für Art 7 RL 2003/88 gilt der 23. 11. 1996 (Art 18 Abs 1 Buchst. a
RL 93/104, die die RL 2003/88 kodifiziert; Wortlaut bei Pfeiffer Rn 13; Art 28 RL 2003/88 ist nur das Inkrafttreten am 2. 8. 2004).
(7) `entgegensteht` und `ergebnis` fragen nicht, wer sich auf die Richtlinie beruft; das Modell setzt voraus, dass es der Einzelne
gegenüber dem Staat ist (die umgekehrte Wirkung zu Lasten des Einzelnen ist ausgeschlossen, Ratti Rn 24, nicht modelliert).

## Nicht modelliert

* Der **Inhalt** des Unionsrechts (Sachvorschriften der Verträge, einzelner Verordnungen und Richtlinien; die DSGVO nur als
  Rechtsakt, ihr Inhalt in `DSGVO.Betroffenenrechte`).
* Das **Vorabentscheidungsverfahren** (Art 267 AEUV; Vorlagepflicht letztinstanzlicher Gerichte), Nichtigkeitsklage (Art 263 AEUV),
  Vertragsverletzungsverfahren.
* **Staatshaftung** (Francovich, nur erwähnt), **Völkerrecht** und Staatsverträge.
* **Beschlüsse** (Wirkung `offen`), unmittelbare Wirkung der Vertragsbestimmungen selbst (van Gend & Loos nur im Kopf), Wirkung
  von Verordnungsbestimmungen, die Durchführungsmaßnahmen verlangen, weitere Fälle, in denen Richtlinien unter Privaten wirken
  (Unanwendbarkeit nicht notifizierter technischer Vorschriften: gelesen, CIA Security und Unilever Italia, aber nicht modelliert;
  Dreieckskonstellationen nicht gelesen), allgemeine Rechtsgrundsätze des Unionsrechts als Maßstab.
* Die **Rechtskraft** von Einzelakten (ein rechtskräftiger Bescheid, der Unionsrecht widerspricht, wird nicht durch den
  Anwendungsvorrang unanwendbar; siehe `Stufenbau`), Zeitliche Grenzen von Urteilen des Gerichtshofs, Verjährung unionsrechtlich
  begründeter Ansprüche (Äquivalenz und Effektivität), und die Kompetenz zur Erlassung der Rechtsakte (Art 4 und 5 EUV,
  Art 2 bis 6 AEUV).
* **Grundrechte der Charta im Einzelnen** (nur Art 31 Abs 2 als Beispiel), das Verhältnis von Art 51 Abs 1 GRC zu den
  Erläuterungen, Art 52 GRC.
* **Verfassungsrechtliche Grenzen** des Vorrangs aus österreichischer Sicht (Baugesetze): `Stufenbau` führt den Vorrang auch
  gegenüber Verfassungsrecht als Annahme; der EuGH sagt es (Rs 11/70 Rn 3), ein VfGH-Rechtssatz wurde nicht gefunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Unionsrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Stufenbau (Stufe)

/-! ## Primärrecht: EUV, AEUV und Charta gleichrangig -/

/-- Die drei Teile des Primärrechts (Art 6 Abs 1 EUV: „die Charta der Grundrechte und die Verträge sind rechtlich
    gleichrangig“). -/
inductive Primaerrecht where
  /-- Vertrag über die Europäische Union. -/
  | euv
  /-- Vertrag über die Arbeitsweise der Europäischen Union. -/
  | aeuv
  /-- Charta der Grundrechte der Europäischen Union (Art 6 Abs 1 EUV: den Verträgen rechtlich gleichrangig). -/
  | charta
  deriving DecidableEq, Repr

/-- Alle drei stehen auf der Stufe des Unionsprimärrechts (Art 6 Abs 1 EUV, „rechtlich gleichrangig“). Das ist eine
    Modellierungsentscheidung, die den Wortlaut „gleichrangig“ in die Stufe `unionPrimaer` übersetzt. -/
def Primaerrecht.stufe (_ : Primaerrecht) : Stufe := .unionPrimaer

/-- Die Teile des Primärrechts stehen untereinander nie höher oder niedriger (Art 6 Abs 1 EUV). Das folgt aus der
    Wahl, allen dieselbe Stufe zu geben (Modellierungsentscheidung), und aus der Irreflexivität von `hoeherB`. -/
theorem primaerrecht_gleichrangig (a b : Primaerrecht) :
    a.stufe = b.stufe ∧ Stufenbau.hoeherB a.stufe b.stufe = false := by
  cases a <;> cases b <;> decide

/-- Adressat der Charta (Art 51 Abs 1 Satz 1 GRC). -/
inductive Adressat where
  /-- Organe, Einrichtungen und sonstige Stellen der Union. -/
  | unionsorgan
  /-- Ein Mitgliedstaat. -/
  | mitgliedstaat
  deriving DecidableEq, Repr

/-- Anwendungsbereich der Charta nach Art 51 Abs 1 Satz 1 GRC: Die Charta gilt „für die Organe, Einrichtungen und
    sonstigen Stellen der Union unter Wahrung des Subsidiaritätsprinzips und für die Mitgliedstaaten ausschließlich bei der
    Durchführung des Rechts der Union“. Ob ein Sachverhalt eine Durchführung des Unionsrechts ist, ist ein Parameter. Über
    Privatpersonen sagt die Bestimmung nichts (siehe `chartaErgebnis` und Spannungen). -/
def chartaBindet (a : Adressat) (durchfuehrungUnionsrecht : Bool) : Bool :=
  match a with
  | .unionsorgan => true
  | .mitgliedstaat => durchfuehrungUnionsrecht

/-! ## Rechtsakte nach Art 288 AEUV -/

/-- Die Rechtsakte des Art 288 AEUV (Abs 1: „Verordnungen, Richtlinien, Beschlüsse, Empfehlungen und Stellungnahmen“). -/
inductive Rechtsakt where
  /-- Art 288 Abs 2: „allgemeine Geltung“, „in allen ihren Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat“. -/
  | verordnung
  /-- Art 288 Abs 3: „hinsichtlich des zu erreichenden Ziels verbindlich“, Wahl der Form und der Mittel bei den
      innerstaatlichen Stellen. -/
  | richtlinie
  /-- Art 288 Abs 4: „in allen ihren Teilen verbindlich“, bei bestimmten Adressaten nur für diese. -/
  | beschluss
  /-- Art 288 Abs 5: „nicht verbindlich“. -/
  | empfehlung
  /-- Art 288 Abs 5: „nicht verbindlich“. -/
  | stellungnahme
  deriving DecidableEq, Repr

namespace Rechtsakt

/-- Alle Rechtsakte stehen als Sekundärrecht unter den Verträgen (Art 263 AEUV, siehe `Stufenbau.direkt`). -/
def stufe (_ : Rechtsakt) : Stufe := .unionSekundaer

/-- Art 288 Abs 2 bis 5 AEUV: Ist der Rechtsakt verbindlich? Die Verordnung „in allen ihren Teilen“, die Richtlinie nur
    „hinsichtlich des zu erreichenden Ziels“ (siehe `ueberlaesstFormUndMittel`), der Beschluss „in allen seinen Teilen“,
    Empfehlungen und Stellungnahmen sind „nicht verbindlich“. -/
def verbindlich : Rechtsakt → Bool
  | verordnung => true
  | richtlinie => true
  | beschluss => true
  | empfehlung => false
  | stellungnahme => false

/-- Art 288 Abs 2: Nur die Verordnung „hat allgemeine Geltung“. -/
def allgemeineGeltung : Rechtsakt → Bool
  | verordnung => true
  | _ => false

/-- Art 288 Abs 3: Die Richtlinie „überlässt jedoch den innerstaatlichen Stellen die Wahl der Form und der Mittel“. -/
def ueberlaesstFormUndMittel : Rechtsakt → Bool
  | richtlinie => true
  | _ => false

end Rechtsakt

/-- Nur die Richtlinie überlässt den innerstaatlichen Stellen die Wahl von Form und Mitteln (Art 288 Abs 3); sie ist
    verbindlich, hat aber keine allgemeine Geltung (nur die Verordnung, Abs 2). Folge der Definitionen der drei Funktionen
    (Modellierungsentscheidung, die den Wortlaut von Art 288 Abs 2 und 3 überträgt). -/
theorem akt_form_und_mittel_nur_richtlinie (a : Rechtsakt) :
    a.ueberlaesstFormUndMittel = true → a = .richtlinie ∧ a.verbindlich = true ∧ a.allgemeineGeltung = false := by
  cases a <;> decide

/-- Unverbindliche Akte (Empfehlung, Stellungnahme) haben keine allgemeine Geltung (Art 288 Abs 5; Folge der Definitionen). -/
theorem unverbindlich_keine_geltung (a : Rechtsakt) (h : a.verbindlich = false) : a.allgemeineGeltung = false := by
  cases a <;> simp_all [Rechtsakt.verbindlich, Rechtsakt.allgemeineGeltung]

/-! ## Unmittelbare Wirkung -/

/-- Gegenpartei dessen, der sich auf den Rechtsakt beruft: der Staat (im weiten Sinn der Rechtsprechung, siehe `fosterStaat`)
    oder ein Privater. -/
inductive Gegenpartei where
  | staat
  | privater
  deriving DecidableEq, Repr

/-- Umsetzung einer Richtlinie: gar nicht (bzw. nicht fristgemäß), fehlerhaft oder ordnungsgemäß und fristgerecht
    (Marshall Rn 46: „nicht fristgemäß in nationales Recht umsetzt oder eine unzutreffende Umsetzung der Richtlinie
    vornimmt“). -/
inductive Umsetzung where
  | nein
  | fehlerhaft
  | ordnungsgemaess
  deriving DecidableEq, Repr

/-- Staatsbegriff nach EuGH C-188/89 (Foster) Rn 20, nur als **hinreichende** Bedingung („jedenfalls“): Eine Einrichtung, die
    „kraft staatlichen Rechtsakts unter staatlicher Aufsicht eine Dienstleistung im öffentlichen Interesse zu erbringen hat
    und die hierzu mit besonderen Rechten ausgestattet ist, die über das hinausgehen, was für die Beziehungen zwischen
    Privatpersonen gilt“. `none` heißt: Das Modell weiß es nicht (nicht „privat“): Behörden, Gebietskörperschaften und
    weitere Fälle nennt Rn 19 und sind nicht modelliert. -/
def fosterStaat (kraftStaatlichemAkt unterAufsicht imOeffentlichenInteresse mitBesonderenRechten : Bool) :
    Option Gegenpartei :=
  if kraftStaatlichemAkt && unterAufsicht && imOeffentlichenInteresse && mitBesonderenRechten then some .staat
  else none

/-- Die Lage, in der sich jemand auf einen Rechtsakt beruft. Für Richtlinien zählen `fristEnde` (letzter Tag der
    Umsetzungsfrist), `umsetzung`, `hinreichend` und `gegenpartei`; für Verordnungen `geltungAb` (erster Tag der Geltung).
    `hinreichend` heißt: Die Bestimmung ist **unbedingt und hinreichend genau** (Ratti Rn 23); das ist ein Parameter, kein
    Ergebnis. `widerspruch`: Eine nationale Bestimmung steht der Bestimmung entgegen. `auslegungMoeglich`: Das nationale
    Recht lässt nach seinen Auslegungsmethoden eine Auslegung im Sinn der Richtlinie zu (Parameter für die Grenze
    „contra legem“). -/
structure Sachlage where
  /-- Der Rechtsakt. -/
  akt : Rechtsakt
  /-- Stichtag der Beurteilung. -/
  stichtag : Datum
  /-- Erster Tag, an dem die Verordnung gilt. -/
  geltungAb : Datum
  /-- Letzter Tag der Umsetzungsfrist der Richtlinie. -/
  fristEnde : Datum
  /-- Bestimmung unbedingt und hinreichend genau. -/
  hinreichend : Bool
  /-- Gegenpartei. -/
  gegenpartei : Gegenpartei
  /-- Stand der Umsetzung. -/
  umsetzung : Umsetzung
  /-- Eine nationale Bestimmung steht entgegen. -/
  widerspruch : Bool
  /-- Richtlinienkonforme Auslegung ist nach nationalen Auslegungsmethoden möglich. -/
  auslegungMoeglich : Bool
  deriving DecidableEq, Repr

/-- Die Umsetzungsfrist ist am Stichtag abgelaufen, wenn der Stichtag nach ihrem letzten Tag liegt (Ratti Rn 24: „nach dem
    Ablauf der zur Durchführung einer Richtlinie gesetzten Frist“). Beispiel: Frist „bis zum 13. Dezember 2013“
    (Art 28 Abs 1 RL 2011/83) heißt: ab dem 14. Dezember 2013 abgelaufen. -/
def fristAbgelaufen (stichtag fristEnde : Datum) : Bool := Datum.lt fristEnde stichtag

/-- Die Verordnung gilt am Stichtag, wenn ihr Geltungsbeginn erreicht ist (Art 288 Abs 2 AEUV: „gilt unmittelbar“; der
    Beginn steht in der Verordnung selbst, etwa Art 99 Abs 2 DSGVO: „Sie gilt ab dem 25. Mai 2018.“). -/
def verordnungGilt (stichtag geltungAb : Datum) : Bool := Datum.le geltungAb stichtag

/-- Was einer unmittelbaren Wirkung einer Richtlinie entgegensteht (die erste zutreffende Voraussetzung in dieser
    Reihenfolge). -/
inductive Hindernis where
  /-- Die Umsetzungsfrist läuft noch (Ratti Rn 24: Wirkung „nach dem Ablauf“ der Frist). -/
  | fristOffen
  /-- Ordnungsgemäß umgesetzt: Es bedarf keiner unmittelbaren Wirkung (Marshall Rn 46 spricht von „nicht fristgemäß“
      oder „unzutreffender“ Umsetzung). -/
  | ordnungsgemaessUmgesetzt
  /-- Die Bestimmung ist nicht unbedingt und hinreichend genau (Ratti Rn 23). -/
  | nichtHinreichend
  /-- Gegenpartei ist ein Privater (Marshall Rn 48, Faccini Dori Rn 20). -/
  | privaterGegner
  deriving DecidableEq, Repr

/-- Gibt es ein Hindernis für die unmittelbare Wirkung der Richtlinie? `none` heißt: keines. Ratti Rn 23 und 24 (Frist,
    „unbedingt und hinreichend genau“), Marshall Rn 46 (Staat; fehlende oder „unzutreffende“ Umsetzung), Rn 48 und
    Faccini Dori Rn 20 (nicht gegenüber Privaten). -/
def richtlinieHindernis (s : Sachlage) : Option Hindernis :=
  if !fristAbgelaufen s.stichtag s.fristEnde then some .fristOffen
  else if s.umsetzung == .ordnungsgemaess then some .ordnungsgemaessUmgesetzt
  else if !s.hinreichend then some .nichtHinreichend
  else if s.gegenpartei == .privater then some .privaterGegner
  else none

/-- Die Wirkung eines Rechtsakts in einer Lage. -/
inductive Wirkung where
  /-- Die Verordnung gilt unmittelbar (Art 288 Abs 2), oder die Richtlinie wirkt unmittelbar gegenüber dem Staat. -/
  | unmittelbar
  /-- Die Verordnung gilt noch nicht (Geltungsbeginn nicht erreicht). -/
  | nochNichtInGeltung
  /-- Die Richtlinie wirkt nicht unmittelbar, aus dem genannten Grund. Die Pflicht zur richtlinienkonformen Auslegung
      bleibt (siehe `auslegungspflicht`). -/
  | richtlinieOhneWirkung (grund : Hindernis)
  /-- Empfehlung oder Stellungnahme (Art 288 Abs 5: „nicht verbindlich“). -/
  | unverbindlich
  /-- Beschluss: nicht modelliert (Weiß-nicht, nicht „keine Wirkung“). -/
  | offen
  deriving DecidableEq, Repr

/-- Art 288 AEUV mit Ratti, Marshall und Faccini Dori: Die Verordnung gilt unmittelbar, sobald sie gilt, gegenüber jedem. Die
    Richtlinie wirkt nur gegenüber dem Staat, nach Fristablauf, bei fehlender oder fehlerhafter Umsetzung und wenn die
    Bestimmung unbedingt und hinreichend genau ist. Beschlüsse sind nicht modelliert, Empfehlungen und Stellungnahmen sind
    unverbindlich. -/
def wirkung (s : Sachlage) : Wirkung :=
  match s.akt with
  | .verordnung => if verordnungGilt s.stichtag s.geltungAb then .unmittelbar else .nochNichtInGeltung
  | .richtlinie =>
    match richtlinieHindernis s with
    | none => .unmittelbar
    | some h => .richtlinieOhneWirkung h
  | .beschluss => .offen
  | .empfehlung => .unverbindlich
  | .stellungnahme => .unverbindlich

/-- **Satz:** Die Richtlinie wirkt genau dann unmittelbar, wenn die Frist abgelaufen ist, nicht ordnungsgemäß umgesetzt wurde,
    die Bestimmung unbedingt und hinreichend genau ist und die Gegenpartei der Staat ist (Ratti, Marshall, Faccini Dori; das
    Modell, nicht das Gericht, fasst die vier Bedingungen zusammen). -/
theorem richtlinie_unmittelbar_iff (s : Sachlage) (h : s.akt = .richtlinie) :
    wirkung s = .unmittelbar ↔
      (fristAbgelaufen s.stichtag s.fristEnde = true ∧ s.umsetzung ≠ .ordnungsgemaess ∧ s.hinreichend = true ∧
        s.gegenpartei = .staat) := by
  unfold wirkung richtlinieHindernis
  rw [h]
  cases hf : fristAbgelaufen s.stichtag s.fristEnde <;> cases hu : s.umsetzung <;> cases hh : s.hinreichend <;>
    cases hg : s.gegenpartei <;> simp

/-- **Satz (Modellierungsentscheidung, Folge der Definition):** `wirkung` liest bei der Verordnung die Gegenpartei nicht; das
    ist die Übersetzung von Art 288 Abs 2 („gilt unmittelbar in jedem Mitgliedstaat“; keine Beschränkung auf den Staat), nicht
    ein Beweis darüber. Offen bleibt, ob die einzelne Bestimmung ohne Durchführungsmaßnahme anwendbar ist: `wirkung` fragt
    `hinreichend` bei der Verordnung nicht (erst `entgegensteht` tut es). -/
theorem verordnung_gegenpartei_egal (s : Sachlage) (g : Gegenpartei) (h : s.akt = .verordnung) :
    wirkung { s with gegenpartei := g } = wirkung s := by
  simp [wirkung, h]

/-- **Satz (Folge der Definition, Modellierungsentscheidung):** Im Modell wirkt eine Richtlinie gegenüber einem Privaten nie
    unmittelbar (Marshall Rn 48, Faccini Dori Rn 20 und 24, Pfeiffer Rn 109), für jede Lage, auch bei abgelaufener Frist und
    fehlender Umsetzung (`richtlinieHindernis` setzt `.privaterGegner`). Die Rechtsprechung nimmt davon aus, dass die
    Unanwendbarkeit einer unter Verstoß gegen die Notifizierungspflichten der RL 83/189 erlassenen technischen Vorschrift auch
    in einem Rechtsstreit zwischen Einzelnen geltend gemacht werden kann (C-194/94 CIA Security Rn 54 f; C-443/98 Unilever Italia
    Rn 49 bis 51: die Richtlinie lege dort „keineswegs den materiellen Inhalt der Rechtsnorm fest“). Der Satz gilt also nur für
    Richtlinien, die den Inhalt der anzuwendenden Norm bestimmen sollen. -/
theorem richtlinie_privater_nie_unmittelbar (s : Sachlage) (h : s.akt = .richtlinie) (hp : s.gegenpartei = .privater) :
    wirkung s ≠ .unmittelbar := by
  intro hw
  have := (richtlinie_unmittelbar_iff s h).1 hw
  simp [hp] at this

/-- **Satz (Folge der Definition):** Im Modell wirkt eine Richtlinie vor Ablauf der Umsetzungsfrist nie unmittelbar (Ratti Rn 24:
    erst „nach dem Ablauf“; Fälle wie die Sperrwirkung während der Frist sind nicht modelliert). -/
theorem richtlinie_vor_fristablauf_nie (s : Sachlage) (h : s.akt = .richtlinie)
    (hf : fristAbgelaufen s.stichtag s.fristEnde = false) : wirkung s ≠ .unmittelbar := by
  intro hw
  have := (richtlinie_unmittelbar_iff s h).1 hw
  simp [hf] at this

/-! ## Verbindung zum Anwendungsvorrang (`Stufenbau`) -/

/-- „Unmittelbar anwendbares Unionsrecht steht entgegen“: eine nationale Bestimmung widerspricht einer unmittelbar
    wirkenden, hinreichend genauen Bestimmung. Simmenthal Rn 21/23: das nationale Gericht lässt „jede möglicherweise
    entgegenstehende Bestimmung des nationalen Rechts“ unangewendet; VfGH E 4329/2019: „Anwendungsvorrang unmittelbar
    anwendbaren Unionsrechts“. Das Modell fordert zusätzlich `hinreichend` auch bei Verordnungen (Annahme: der Wortlaut des
    Art 288 Abs 2 sagt nur „gilt unmittelbar“; dass jede Verordnungsbestimmung ohne Durchführungsakt anwendbar ist, ist hier
    ein Parameter). Das ist der Wert für `Stufenbau.Lage.unionsrechtswidrig`. -/
def entgegensteht (s : Sachlage) : Bool :=
  s.widerspruch && s.hinreichend && decide (wirkung s = .unmittelbar)

/-- **Satz (Folge von `richtlinie_privater_nie_unmittelbar`, Modellierungsentscheidung):** Gegenüber einem Privaten steht eine
    Richtlinie im Modell nie entgegen: Der Anwendungsvorrang greift dort nicht, nur die richtlinienkonforme Auslegung
    (Pfeiffer Rn 109, 119). Ausnahme der Rechtsprechung wie dort. -/
theorem richtlinie_privater_nie_entgegen (s : Sachlage) (h : s.akt = .richtlinie) (hp : s.gegenpartei = .privater) :
    entgegensteht s = false := by
  have hw := richtlinie_privater_nie_unmittelbar s h hp
  simp [entgegensteht, hw]

/-- **Satz (Folge der Definition):** Vor Ablauf der Umsetzungsfrist steht eine Richtlinie im Modell nie entgegen. -/
theorem richtlinie_vor_fristablauf_nie_entgegen (s : Sachlage) (h : s.akt = .richtlinie)
    (hf : fristAbgelaufen s.stichtag s.fristEnde = false) : entgegensteht s = false := by
  have hw := richtlinie_vor_fristablauf_nie s h hf
  simp [entgegensteht, hw]

/-- **Satz (Folge der Definition):** Eine geltende Verordnung kann verdrängen: Steht eine nationale Bestimmung einer hinreichend
    genauen Verordnungsbestimmung entgegen, so steht sie entgegen, gleich wer die Gegenpartei ist (Art 288 Abs 2; Costa/ENEL:
    Art 189 EWG-Vertrag „gilt unmittelbar“ bestätigt den Vorrang). `entgegensteht` ist das Modell der Rechtsprechung, nicht
    deren Beweis; `hinreichend` und `widerspruch` sind Eingaben. -/
theorem verordnung_kann_verdraengen (s : Sachlage) (h : s.akt = .verordnung)
    (hg : verordnungGilt s.stichtag s.geltungAb = true) (hw : s.widerspruch = true) (hh : s.hinreichend = true) :
    entgegensteht s = true := by
  simp [entgegensteht, wirkung, h, hg, hw, hh]

/-- **Satz:** Eine Verordnung vor Geltungsbeginn verdrängt nichts. -/
theorem verordnung_vor_geltung_nie (s : Sachlage) (h : s.akt = .verordnung)
    (hg : verordnungGilt s.stichtag s.geltungAb = false) : entgegensteht s = false := by
  simp [entgegensteht, wirkung, h, hg]

/-- **Satz (obere Schranke):** Die Relation `Stufenbau.anwendungsvorrang` auf Stufen gilt für jeden Rechtsakt gegenüber jeder
    nationalen Stufe, auch für Empfehlungen und Richtlinien gegenüber Privaten (`empfehlung_hat_stufe`). Sie sagt daher nicht,
    ob ein Rechtsakt in einer Lage verdrängt; das sagt erst `entgegensteht`. Der Satz zeigt, dass die Relation auf Stufen
    allein zu grob ist (er braucht keine Voraussetzung über die Wirkung). -/
theorem anwendungsvorrang_obere_schranke (a : Rechtsakt) (n : Stufe) (hn : n.istUnion = false) :
    Stufenbau.anwendungsvorrang a.stufe n = true := by
  unfold Stufenbau.anwendungsvorrang
  rw [hn]
  rfl

/-! ## Unionsrechtskonforme Auslegung -/

/-- Pflicht zur richtlinienkonformen Auslegung: Das nationale Gericht muss das nationale Recht „so weit wie möglich anhand
    des Wortlauts und des Zweckes der Richtlinie“ auslegen (von Colson Rn 26, Marleasing Rn 8, Pfeiffer Rn 113 und 119, auch
    in Streitigkeiten „ausschließlich zwischen Privaten“). Pfeiffer Rn 117 nennt „einen nach Ablauf der Frist zur Umsetzung der
    Richtlinie entstandenen Sachverhalt“; zur Lage davor sagt der gelesene Text nichts, das Modell antwortet `none`. Für
    andere Rechtsakte nicht modelliert (`none`). -/
def auslegungspflicht (s : Sachlage) : Option Bool :=
  match s.akt with
  | .richtlinie => if fristAbgelaufen s.stichtag s.fristEnde then some true else none
  | _ => none

/-- Ergebnis einer Streitfrage, in der ein nationales Recht der unionsrechtlichen Bestimmung widerspricht. -/
inductive Ergebnis where
  /-- Es besteht kein Widerspruch. -/
  | keinWiderspruch
  /-- Die nationale Bestimmung bleibt unangewendet (Anwendungsvorrang). -/
  | unionsrechtVerdraengt
  /-- Das nationale Recht wird im Sinn der Richtlinie ausgelegt. -/
  | konformAusgelegt
  /-- Weder Anwendungsvorrang noch Auslegung kommen zum Ziel: Das nationale Recht bleibt anwendbar (zur Staatshaftung bei
      Nichtumsetzung siehe Faccini Dori Rn 27, im Modell nur erwähnt). -/
  | nationalesRechtBleibt
  /-- Das Modell weiß es nicht (Beschluss, Empfehlung, Frist offen, nicht hinreichend genaue Verordnungsbestimmung). -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis nach Auslegung und Wirkung: Zuerst die richtlinienkonforme Auslegung, soweit nach nationalem Recht möglich
    (EuGH C-282/10 Dominguez Rn 23: Die Frage, ob eine nationale Bestimmung „unangewendet bleiben muss, nur stellt, wenn keine
    unionsrechtskonforme Auslegung dieser Bestimmung möglich ist“; Pfeiffer Rn 116 zur Pflicht); geht das nicht, Verdrängung, wenn
    Unionsrecht entgegensteht; sonst bleibt das nationale Recht. Die Verordnung hat im Modell keine Auslegungspflicht
    (`auslegungspflicht = none`), dort entscheidet allein `entgegensteht`. Die Reihenfolge ist Modellierung nach Dominguez
    Rn 23; zu den Ausnahmen, in denen eine Richtlinie auch ohne Auslegung unter Privaten die Anwendung einer Norm ausschließt,
    siehe `richtlinie_privater_nie_unmittelbar`. -/
def ergebnis (s : Sachlage) : Ergebnis :=
  if !s.widerspruch then .keinWiderspruch
  else if auslegungspflicht s == some true && s.auslegungMoeglich then .konformAusgelegt
  else if entgegensteht s then .unionsrechtVerdraengt
  else
    match auslegungspflicht s with
    | some true => .nationalesRechtBleibt
    | _ => .offen

/-- Ohne `entgegensteht` gibt es nie das Ergebnis „Verdrängung“ (Folge der Definition von `ergebnis`). -/
theorem ergebnis_nicht_verdraengt (s : Sachlage) (h : entgegensteht s = false) : ergebnis s ≠ .unionsrechtVerdraengt := by
  unfold ergebnis
  split <;> try simp
  split <;> simp_all
  split <;> simp

/-- **Satz (Folge der Definitionen):** Gegenüber einem Privaten gibt es im Modell nach Fristablauf nie eine Verdrängung durch die
    Richtlinie: Entweder besteht kein Widerspruch, oder das Recht wird konform ausgelegt, oder es bleibt (Pfeiffer Rn 109, 116,
    119; Ausnahme der Rechtsprechung wie bei `richtlinie_privater_nie_unmittelbar`). -/
theorem richtlinie_privater_ergebnis (s : Sachlage) (h : s.akt = .richtlinie) (hp : s.gegenpartei = .privater)
    (hf : fristAbgelaufen s.stichtag s.fristEnde = true) :
    (s.widerspruch = false → ergebnis s = .keinWiderspruch) ∧
    (s.widerspruch = true → s.auslegungMoeglich = true → ergebnis s = .konformAusgelegt) ∧
    (s.widerspruch = true → s.auslegungMoeglich = false → ergebnis s = .nationalesRechtBleibt) := by
  have he := richtlinie_privater_nie_entgegen s h hp
  refine ⟨?_, ?_, ?_⟩ <;> intro h1 <;> simp [ergebnis, he, auslegungspflicht, h, hf, h1] <;> intro h2 <;> simp [h2]

/-- Die `Stufenbau.Lage` einer nationalen Norm mit dem Anwendungsvorrang aus dem Modell: `unionsrechtswidrig` wird aus der
    Sachlage berechnet (`ergebnis s = .unionsrechtVerdraengt`, also nur, wenn unmittelbar anwendbares Unionsrecht entgegensteht
    **und** keine konforme Auslegung möglich ist) statt als Parameter angenommen. Ein in `l` schon gesetzter Wert für
    `unionsrechtswidrig` wird **überschrieben**, nicht verodert (Modellierung: pro Sachlage eine Norm, ein Unionsrechtsakt). -/
def mitUnionsrecht (l : Stufenbau.Lage) (s : Sachlage) : Stufenbau.Lage :=
  { l with unionsrechtswidrig := decide (ergebnis s = .unionsrechtVerdraengt) }

/-- **Satz (Folge der Definitionen):** Gegenüber einem Privaten bleibt eine nationale Norm durch eine Richtlinie so anwendbar, wie
    sie es ohne Unionsrecht wäre: Der Anwendungsvorrang ändert `anwendbar` nicht (Ausnahme der Rechtsprechung wie bei
    `richtlinie_privater_nie_unmittelbar`). -/
theorem anwendbar_richtlinie_privater (l : Stufenbau.Lage) (s : Sachlage) (t : Datum) (h : s.akt = .richtlinie)
    (hp : s.gegenpartei = .privater) :
    Stufenbau.anwendbar (mitUnionsrecht l s) t = Stufenbau.anwendbarOhneUnionsrecht l t := by
  have he := richtlinie_privater_nie_entgegen s h hp
  have hv : ergebnis s ≠ .unionsrechtVerdraengt := ergebnis_nicht_verdraengt s he
  simp [Stufenbau.anwendbar, mitUnionsrecht, hv, Stufenbau.anwendbarOhneUnionsrecht]

/-- **Satz (Folge der Definitionen):** Eine nationale Norm, der eine geltende, hinreichend genaue Verordnung widerspricht, ist
    nicht anwendbar, auch ohne Aufhebung (`Stufenbau.unionsrecht_verdraengt_ohne_aufhebung`, hier aus der Sachlage statt
    angenommen; für die Verordnung gibt es im Modell keine Auslegungspflicht, die davor greifen könnte). -/
theorem anwendbar_verordnung (l : Stufenbau.Lage) (s : Sachlage) (t : Datum) (h : s.akt = .verordnung)
    (hg : verordnungGilt s.stichtag s.geltungAb = true) (hw : s.widerspruch = true) (hh : s.hinreichend = true)
    (hn : l.norm.stufe.istUnion = false) :
    Stufenbau.anwendbar (mitUnionsrecht l s) t = false := by
  have he := verordnung_kann_verdraengen s h hg hw hh
  have hv : ergebnis s = .unionsrechtVerdraengt := by
    simp [ergebnis, auslegungspflicht, h, he, hw]
  simp [Stufenbau.anwendbar, mitUnionsrecht, hv, hn]

/-- Charta (Art 31 Abs 2 GRC, EuGH C-684/16 Max-Planck Rn 74, 75, 80, 81): Gegenüber einem privaten Arbeitgeber gilt, wenn die
    nationale Regelung „nicht im Einklang“ mit der Bestimmung ausgelegt werden kann, dass das nationale Gericht sie
    „unangewendet zu lassen“ hat. Voraussetzungen im Modell: Durchführung des Unionsrechts (Art 51 Abs 1) und eine unbedingte
    Bestimmung (Parameter; belegt für Art 31 Abs 2 in Rn 74, nicht verallgemeinert; Art 27 GRC etwa ist nach Rn 73 anders).
    Die Gegenpartei kommt nicht vor: Art 51 Abs 1 „trifft keine Regelung“, ob Private gebunden sind (Rn 76). `durchfuehrung`
    ist ein eigener Parameter und **nicht** an `chartaBindet` gebunden (die Funktion `chartaBindet` ist nicht verdrahtet). Die
    Zwingendheit der Bestimmung (Rn 74: „zugleich zwingend und nicht von Bedingungen abhängig“) und die Pflicht des Arbeitgebers
    (Rn 79) stecken im Parameter `unbedingt`. Max-Planck betrifft den Verfall des Urlaubs; für die Verjährung gilt dasselbe nach
    C-120/21 (Tenor). -/
def chartaErgebnis (durchfuehrung unbedingt widerspruch auslegungMoeglich : Bool) : Ergebnis :=
  if !widerspruch then .keinWiderspruch
  else if !(durchfuehrung && unbedingt) then .offen
  else if auslegungMoeglich then .konformAusgelegt else .unionsrechtVerdraengt

/-- **Satz (Spannung Richtlinie und Charta; im Modell, Folge der Definitionen):** Bei denselben Tatsachen (Widerspruch, keine
    konforme Auslegung möglich, Streit unter Privaten, nach Fristablauf) führt eine unbedingte Charta-Bestimmung (Parameter
    `unbedingt := true`, `durchfuehrung := true`) zur Verdrängung, die Richtlinie dagegen nicht. Dass eine bestimmte Bestimmung
    der Charta unbedingt ist, belegt nur C-684/16 für Art 31 Abs 2 (Rn 74). -/
theorem charta_verdraengt_richtlinie_nicht (s : Sachlage) (h : s.akt = .richtlinie) (hp : s.gegenpartei = .privater)
    (hf : fristAbgelaufen s.stichtag s.fristEnde = true) (hw : s.widerspruch = true) (ha : s.auslegungMoeglich = false) :
    chartaErgebnis true true s.widerspruch s.auslegungMoeglich = .unionsrechtVerdraengt ∧
    ergebnis s = .nationalesRechtBleibt := by
  refine ⟨by simp [chartaErgebnis, hw, ha], ?_⟩
  exact (richtlinie_privater_ergebnis s h hp hf).2.2 hw ha

/-! ## Beispiele und Nicht-Leerheit -/

/-- Eine Verordnung, die gilt, mit entgegenstehender Bestimmung (Gegenpartei: Privater). -/
def verordnungBsp : Sachlage :=
  { akt := .verordnung, stichtag := ⟨2026, 12, 6⟩, geltungAb := ⟨2018, 5, 25⟩, fristEnde := ⟨2018, 5, 25⟩,
    hinreichend := true, gegenpartei := .privater, umsetzung := .nein, widerspruch := true,
    auslegungMoeglich := false }

/-- Eine Richtlinie, deren Frist abgelaufen ist, nicht umgesetzt, hinreichend genau, gegen den Staat, mit Widerspruch. -/
def richtlinieStaatBsp : Sachlage :=
  { akt := .richtlinie, stichtag := ⟨2026, 12, 6⟩, geltungAb := ⟨2013, 12, 13⟩, fristEnde := ⟨2013, 12, 13⟩,
    hinreichend := true, gegenpartei := .staat, umsetzung := .nein, widerspruch := true, auslegungMoeglich := true }

/-- Dieselbe Richtlinie gegenüber einem Privaten (etwa einem privaten Vermieter oder Unternehmer). -/
def richtliniePrivaterBsp : Sachlage := { richtlinieStaatBsp with gegenpartei := .privater }

/-- Jeder Ausgang von `wirkung` ist erreicht: Verordnung gilt, Verordnung noch nicht, Richtlinie gegen den Staat,
    Richtlinie mit jedem der vier Hindernisse, Beschluss, Empfehlung. -/
theorem wirkung_beispiele :
    wirkung verordnungBsp = .unmittelbar ∧
    wirkung { verordnungBsp with stichtag := ⟨2018, 5, 24⟩ } = .nochNichtInGeltung ∧
    wirkung richtlinieStaatBsp = .unmittelbar ∧
    wirkung { richtlinieStaatBsp with stichtag := ⟨2013, 12, 13⟩ } = .richtlinieOhneWirkung .fristOffen ∧
    wirkung { richtlinieStaatBsp with umsetzung := .ordnungsgemaess } = .richtlinieOhneWirkung .ordnungsgemaessUmgesetzt ∧
    wirkung { richtlinieStaatBsp with hinreichend := false } = .richtlinieOhneWirkung .nichtHinreichend ∧
    wirkung richtliniePrivaterBsp = .richtlinieOhneWirkung .privaterGegner ∧
    wirkung { richtlinieStaatBsp with umsetzung := .fehlerhaft } = .unmittelbar ∧
    wirkung { richtlinieStaatBsp with akt := .beschluss } = .offen ∧
    wirkung { richtlinieStaatBsp with akt := .empfehlung } = .unverbindlich ∧
    wirkung { richtlinieStaatBsp with akt := .stellungnahme } = .unverbindlich := by
  decide

/-- Fristgrenze: Am letzten Tag der Frist noch offen, am Tag danach abgelaufen. -/
theorem frist_grenze :
    fristAbgelaufen ⟨2013, 12, 13⟩ ⟨2013, 12, 13⟩ = false ∧ fristAbgelaufen ⟨2013, 12, 14⟩ ⟨2013, 12, 13⟩ = true := by
  decide

/-- Jeder Ausgang von `ergebnis` ist erreicht. -/
theorem ergebnis_beispiele :
    ergebnis { verordnungBsp with widerspruch := false } = .keinWiderspruch ∧
    ergebnis verordnungBsp = .unionsrechtVerdraengt ∧
    ergebnis richtlinieStaatBsp = .konformAusgelegt ∧
    ergebnis { richtlinieStaatBsp with auslegungMoeglich := false } = .unionsrechtVerdraengt ∧
    ergebnis richtliniePrivaterBsp = .konformAusgelegt ∧
    ergebnis { richtliniePrivaterBsp with auslegungMoeglich := false } = .nationalesRechtBleibt ∧
    ergebnis { richtliniePrivaterBsp with stichtag := ⟨2013, 12, 13⟩ } = .offen ∧
    ergebnis { richtlinieStaatBsp with akt := .empfehlung } = .offen := by
  decide

/-- Die Hauptsätze sind nicht leer: Es gibt Lagen, die ihre Annahmen erfüllen. -/
theorem saetze_nicht_leer :
    (verordnungBsp.akt = .verordnung ∧ verordnungGilt verordnungBsp.stichtag verordnungBsp.geltungAb = true ∧
      verordnungBsp.widerspruch = true ∧ verordnungBsp.hinreichend = true ∧ entgegensteht verordnungBsp = true) ∧
    (richtliniePrivaterBsp.akt = .richtlinie ∧ richtliniePrivaterBsp.gegenpartei = .privater ∧
      entgegensteht richtliniePrivaterBsp = false) ∧
    (richtlinieStaatBsp.akt = .richtlinie ∧ entgegensteht richtlinieStaatBsp = true) := by
  decide

/-- Die Stufenbau-Relation ist nur eine obere Schranke: Eine Empfehlung hat die Stufe Unionssekundärrecht und steht damit
    im Stufenbau über dem Bundesgesetz (`anwendungsvorrang`), steht aber nie entgegen. -/
theorem empfehlung_hat_stufe :
    Stufenbau.anwendungsvorrang (Rechtsakt.empfehlung).stufe .bundesgesetz = true ∧
    entgegensteht { richtlinieStaatBsp with akt := .empfehlung } = false := by
  decide

/-- Ein nationales Bundesgesetz, nicht aufgehoben, am 6. 12. 2026. -/
def gesetzBsp : Stufenbau.Lage := ⟨⟨10, .bundesgesetz, ⟨2015, 1, 1⟩⟩, false, none, false, false⟩

/-- Anwendbarkeit mit Anwendungsvorrang aus dem Modell: Die Verordnung verdrängt das Gesetz, die Richtlinie gegenüber dem
    Staat auch, gegenüber einem Privaten nicht. -/
theorem anwendbar_beispiele :
    Stufenbau.anwendbar (mitUnionsrecht gesetzBsp verordnungBsp) ⟨2026, 12, 6⟩ = false ∧
    Stufenbau.anwendbar (mitUnionsrecht gesetzBsp { richtlinieStaatBsp with auslegungMoeglich := false }) ⟨2026, 12, 6⟩ =
      false ∧
    Stufenbau.anwendbar (mitUnionsrecht gesetzBsp richtlinieStaatBsp) ⟨2026, 12, 6⟩ = true ∧
    Stufenbau.anwendbar (mitUnionsrecht gesetzBsp richtliniePrivaterBsp) ⟨2026, 12, 6⟩ = true := by
  decide

/-- Charta: jeder Ausgang erreicht (Art 31 Abs 2 GRC gegenüber privatem Arbeitgeber). -/
theorem charta_beispiele :
    chartaErgebnis true true false false = .keinWiderspruch ∧
    chartaErgebnis true true true false = .unionsrechtVerdraengt ∧
    chartaErgebnis true true true true = .konformAusgelegt ∧
    chartaErgebnis false true true false = .offen ∧
    chartaErgebnis true false true false = .offen := by
  decide

/-- Art 51 Abs 1 GRC: Die Charta bindet einen Mitgliedstaat nur bei Durchführung des Unionsrechts, die Organe immer. -/
theorem charta_anwendungsbereich :
    chartaBindet .mitgliedstaat true = true ∧ chartaBindet .mitgliedstaat false = false ∧
    chartaBindet .unionsorgan false = true := by
  decide

/-- Staatsbegriff (Foster): hinreichende Bedingung, sonst weiß das Modell es nicht. -/
theorem foster_beispiele :
    fosterStaat true true true true = some .staat ∧ fosterStaat true true true false = none := by
  decide

/-! ## Anschluss an die Bibliothek -/

/-- Die DSGVO als Verordnung (Art 99 Abs 2 DSGVO: „Sie gilt ab dem 25. Mai 2018. Diese Verordnung ist in allen ihren
    Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat.“), beurteilt am 6. 12. 2026 gegenüber einem privaten
    Verantwortlichen. Felder, die nur für Richtlinien zählen, sind ohne Bedeutung. -/
def dsgvo : Sachlage :=
  { akt := .verordnung, stichtag := ⟨2026, 12, 6⟩, geltungAb := ⟨2018, 5, 25⟩, fristEnde := ⟨2018, 5, 25⟩,
    hinreichend := true, gegenpartei := .privater, umsetzung := .nein, widerspruch := false,
    auslegungMoeglich := false }

/-- **Satz:** Die DSGVO gilt in Österreich unmittelbar, auch gegenüber privaten Verantwortlichen und ohne ein
    österreichisches Gesetz; die Regelfrist des Art 12 Abs 3 DSGVO (`DSGVO.Betroffenenrechte`) ist daher unmittelbar geltendes
    Recht und geht einem widersprechenden nationalen Gesetz vor (Anwendungsvorrang). Vor dem 25. Mai 2018 galt sie noch nicht.
    **Was bewiesen ist:** `wirkung dsgvo` und der Geltungsbeginn sind Rechnungen mit dem Parameter `geltungAb` (Art 99 Abs 2); die
    Verdrängung folgt nur, weil die Lage `widerspruch := true` und `hinreichend := true` setzt (Eingaben); `regelfristMonate = 1`
    ist ein Verweis auf das andere Modul und folgt nicht aus der Wirkung. -/
theorem dsgvo_gilt_unmittelbar :
    wirkung dsgvo = .unmittelbar ∧ wirkung { dsgvo with stichtag := ⟨2018, 5, 24⟩ } = .nochNichtInGeltung ∧
    ergebnis { dsgvo with widerspruch := true } = .unionsrechtVerdraengt ∧
    DSGVO.Betroffenenrechte.regelfristMonate = 1 := by
  decide

/-- RL 2011/83/EU (Verbraucherrechte-RL), Art 28 Abs 1: Umsetzung „bis zum 13. Dezember 2013“, Anwendung ab dem 13. Juni 2014.
    Beurteilt am 6. 12. 2026 gegenüber einem privaten Unternehmer (Streit um den Verbraucherbegriff, siehe
    `KSchG.GemischterZweck`), ohne Annahme zur Umsetzung in Österreich (Parameter `u`). `hinreichend := true` und `auslegungMoeglich := true` sind Annahmen
    (nicht je Bestimmung geprüft). -/
def rl2011_83 (u : Umsetzung) : Sachlage :=
  { akt := .richtlinie, stichtag := ⟨2026, 12, 6⟩, geltungAb := ⟨2014, 6, 13⟩, fristEnde := ⟨2013, 12, 13⟩,
    hinreichend := true, gegenpartei := .privater, umsetzung := u, widerspruch := true, auslegungMoeglich := true }

/-- **Satz:** Auf die RL 2011/83 kann sich ein Verbraucher gegenüber einem privaten Unternehmer nicht unmittelbar berufen, ob
    umgesetzt oder nicht (Faccini Dori Rn 20 und 24, ein Verbraucherfall zur Haustürwiderrufs-Richtlinie). Das Gericht legt das
    KSchG, wo es das nach nationalen Methoden zulässt, richtlinienkonform aus (Rn 26). Der Erwägungsgrund 17 (Doppelzweck),
    den `KSchG.GemischterZweck` zitiert, ist nur Erwägungsgrund und für sich keine Bestimmung, auf die das Modell eine Wirkung
    gründen würde. -/
theorem rl2011_83_privater (u : Umsetzung) :
    wirkung (rl2011_83 u) ≠ .unmittelbar ∧ ergebnis (rl2011_83 u) = .konformAusgelegt ∧
    ergebnis { rl2011_83 u with auslegungMoeglich := false } = .nationalesRechtBleibt := by
  cases u <;> decide

/-- Dieselbe Richtlinie gegenüber dem Staat (etwa einer Behörde) wirkt bei Nichtumsetzung unmittelbar. -/
theorem rl2011_83_staat :
    wirkung { rl2011_83 .nein with gegenpartei := .staat } = .unmittelbar := by
  decide

/-- RL 2003/88/EG (Arbeitszeit-Richtlinie), Art 7 Abs 1: „Die Mitgliedstaaten treffen die erforderlichen Maßnahmen, damit
    jeder Arbeitnehmer einen bezahlten Mindestjahresurlaub von vier Wochen […] erhält“. Gegenpartei: privater Arbeitgeber
    (OGH 8 ObA 23/23z). Als `fristEnde` dient der 23. 11. 1996, das Ende der Umsetzungsfrist der RL 93/104 (Art 18 Abs 1 Buchst. a,
    wörtlich bei Pfeiffer Rn 13), die die RL 2003/88 kodifiziert; Art 28 RL 2003/88 ist nur das Inkrafttreten (2. 8. 2004).
    **Annahmen:** `auslegungMoeglich := false` (der OGH prüft die konforme Auslegung nicht), `hinreichend := true` (EuGH
    C-684/16 Rn 68: Art 7 erfüllt die Kriterien der Unbedingtheit und hinreichenden Genauigkeit). -/
def urlaubRichtlinie : Sachlage :=
  { akt := .richtlinie, stichtag := ⟨2023, 6, 27⟩, geltungAb := ⟨2004, 8, 2⟩, fristEnde := ⟨1996, 11, 23⟩,
    hinreichend := true, gegenpartei := .privater, umsetzung := .nein, widerspruch := true, auslegungMoeglich := false }

/-- **Satz (Urlaubsverjährung, § 4 Abs 5 UrlG; im Modell, mit den Annahmen von `urlaubRichtlinie`):** Über die Richtlinie 2003/88
    allein ist die Verjährungsregel gegenüber dem privaten Arbeitgeber nicht verdrängbar (EuGH C-684/16 Rn 66 bis 68, dort zum
    Verfall); über Art 31 Abs 2 GRC dagegen schon, wenn keine konforme Auslegung möglich ist (Rn 74, 75, 81). Für die
    Verjährung nennt C-120/21 (Tenor) beide Bestimmungen gemeinsam. Wie der OGH in 8 ObA 23/23z zu seinem Ergebnis kam, sagt der
    Entscheidungstext nicht (Rz 10 bis 15 geprüft; Rz 15 nennt nur Art 7 Abs 1 der Richtlinie); siehe die Spannungen. Die
    dritte Gleichung (`vorjahreWerktageUnion`) ist eine Rechnung des anderen Moduls und hängt nicht am Weg. Das Modul `UrlG.Ersatzleistung`
    rechnet mit dem Ergebnis (`vorjahreWerktageUnion`), nicht mit dem Weg. -/
theorem urlaub_richtlinie_oder_charta :
    ergebnis urlaubRichtlinie = .nationalesRechtBleibt ∧
    chartaErgebnis true true urlaubRichtlinie.widerspruch urlaubRichtlinie.auslegungMoeglich = .unionsrechtVerdraengt ∧
    UrlG.Ersatzleistung.vorjahreWerktageUnion [(30, 8, 8)] 0 false = 8 := by
  decide

end AustrianLawLean.Grundlagen.Unionsrecht
