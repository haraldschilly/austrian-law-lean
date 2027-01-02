import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kapitalpuffer: Erhaltungspuffer, antizyklischer Puffer, systemrelevante Institute (§§ 22 bis 23d BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 22 (`NOR40249821`), § 22a (`NOR40234567`), § 23a (`NOR40249822`), § 23b (`NOR40234571`), § 23c (`NOR40281324`),
§ 23d (`NOR40281354`), Anl. 1 (`NOR40239169`).

Zitate:
* **§ 22 BWG:**
  * § 22 Abs 1 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen haben zusätzlich zum harten Kernkapital, das zur Einhaltung des Mindesteigenmittelerfordernisses gemäß Art. 92 Abs. 1 Buchstaben a, b und c der Verordnung (EU) Nr. 575/2013 erforderlich ist, einen aus hartem Kernkapital bestehenden Kapitalerhaltungspuffer zu halten.“
  * § 22 Abs 1 Satz 2: „Der Kapitalerhaltungspuffer hat 2,5 vH jenes Gesamtrisikobetrags zu betragen, der gemäß Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 auf Einzelinstitutsebene oder konsolidierter Ebene berechnet wird.“
  * § 22 Abs 3: „Kreditinstitute und Kreditinstitutsgruppen, die keinen Kapitalerhaltungspuffer in ausreichender Höhe halten, unterliegen den Ausschüttungsbeschränkungen gemäß § 24.“
* **§ 22a BWG:**
  * § 22a Abs 1: „Die kombinierte Kapitalpuffer-Anforderung ist das gesamte harte Kernkapital, das zur Einhaltung des Kapitalerhaltungspuffers, gegebenenfalls ergänzt um die Kapitalpuffer-Anforderung für den antizyklischen Kapitalpuffer, den Systemrisikopuffer, den Puffer für Systemrelevante Institute und den Puffer für Global Systemrelevante Institute erforderlich ist.“
  * § 22a Abs 2 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen dürfen kein hartes Kernkapital, das zur Einhaltung“
  * § 22a Abs 2 Z 1: „der kombinierten Kapitalpufferanforderung gemäß Abs. 1 vorgehalten wird, zur Unterlegung einer der Anforderungen gemäß Art. 92 Abs. 1 Buchstaben a, b und c der Verordnung (EU) Nr. 575/2013, der in § 70b vorgeschriebenen zusätzlichen Eigenmittelanforderung zur Abdeckung anderer Risiken als des Risikos einer übermäßigen Verschuldung oder der aufsichtlichen Vorgaben gemäß § 70c zur Abdeckung anderer Risiken als des Risikos einer übermäßigen Verschuldung einsetzen;“
  * § 22a Abs 2 Z 2: „eines der Bestandteile der kombinierten Kapitalpufferanforderung vorgehalten wird, zur Unterlegung eines der anderen Bestandteile seiner kombinierten Kapitalpufferanforderung einsetzen oder“
  * § 22a Abs 2 Z 3: „der kombinierten Kapitalpufferanforderung gemäß Abs. 1 vorgehalten wird, zur Unterlegung der risikobasierten Komponenten der Anforderungen an Eigenmittel und berücksichtigungsfähige Verbindlichkeiten nach den Art. 92a bis 92b der Verordnung (EU) Nr. 575/2013 sowie der §§ 102 und 103 BaSAG einsetzen.“
* **§ 23a BWG:**
  * § 23a Abs 1 Satz 1: „Kreditinstitute und Kreditinstitutsgruppen haben einen aus hartem Kernkapital bestehenden antizyklischen Kapitalpuffer zu halten, der dem gemäß Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrag, multipliziert mit dem gewichteten Durchschnittswert der antizyklischen Kapitalpufferquoten zu entsprechen hat und nach Maßgabe von Teil 1 Titel II der Verordnung (EU) Nr. 575/2013 auf Einzelinstitutsebene oder konsolidierter Ebene berechnet wird (Kapitalpufferanforderung für den antizyklischen Kapitalpuffer).“
  * § 23a Abs 1 Satz 2: „Das Finanzmarktstabilitätsgremium kann die FMA auf prozyklisch wirkende Risiken gemäß Art. 136 der Richtlinie 2013/36/EU hinweisen und ihr empfehlen, eine Kapitalpufferanforderung für einen antizyklischen Kapitalpuffer vorzuschreiben.“
  * § 23a Abs 1 Satz 3: „Kommt die FMA dieser Empfehlung nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23a Abs 2: „Die FMA ist zuständige Behörde für die Zwecke des Art. 136 Abs. 1 der Richtlinie 2013/36/EU.“
  * § 23a Abs 3 Satz 1: „Für die Zwecke des Abs. 1 kann die FMA eine gutachtliche Äußerung der Oesterreichischen Nationalbank einholen und unter Berücksichtigung relevanter Vorgaben der EBA und des Europäischen Ausschusses für Systemrisiken (ESRB) (Verordnung (EU) Nr. 1092/2010 über die Finanzaufsicht der Europäischen Union auf Makroebene und zur Errichtung eines Europäischen Ausschusses für Systemrisiken, ABl. Nr. L 331 vom 15.12.2010 S. 1) und mit Zustimmung des Bundesministers für Finanzen durch Verordnung festlegen:“
  * § 23a Abs 3 Z 1: „Die Höhe der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer für Kreditinstitute und Kreditinstitutsgruppen mit Sitz im Inland nach Maßgabe der Anlage zu § 23a;“
  * § 23a Abs 3 Z 2: „die Höhe der Kapitalpufferanforderungen für den antizyklischen Kapitalpuffer, die von anderen Behörden oder Stellen gemäß § 77 Abs. 5 Z 6 oder zuständigen Drittlandsbehörden in einer Höhe von über 2,5 vH festgelegt wurden, und von der FMA nach Maßgabe von Abs. 5 und § 23b für die Berechnung der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer von in Österreich zugelassenen Kreditinstituten seitens der FMA anerkannt werden;“
  * § 23a Abs 3 Z 3: „die Höhe der Kapitalpuffer-Anforderung für den antizyklischen Kapitalpuffer für Drittländer in den Fällen und nach Maßgabe der Art. 138 und 139 der Richtlinie 2013/36/EU.“
  * § 23a Abs 4 Satz 1: „Die FMA hat quartalsweise zumindest die folgenden Informationen auf ihrer Website zu veröffentlichen und gegebenenfalls zu aktualisieren:“
  * § 23a Abs 4 Z 1: „Die anzuwendende Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer;“
  * § 23a Abs 4 Z 2: „das maßgebliche Verhältnis zwischen dem Volumen gewährter Kredite in Österreich und dem Bruttoinlandsprodukt und dessen Abweichung vom langfristigen Trend;“
  * § 23a Abs 4 Z 3: „den gemäß Abs. 7 berechneten Puffer-Richtwert;“
  * § 23a Abs 4 Z 4: „die Begründung für die Pufferquote;“
  * § 23a Abs 4 Z 5: „im Falle einer Anhebung der Pufferquote den voraussichtlichen Zeitpunkt, ab dem die Kreditinstitute und Kreditinstitutsgruppen die höhere Pufferquote zur Berechnung ihrer Kapitalpufferanforderung für den antizyklischen Kapitalpuffer anzuwenden haben;“
  * § 23a Abs 4 Z 6: „die außergewöhnlichen Umstände, die eine kürzere Frist für die Anwendung rechtfertigen, falls der unter Z 5 genannte Zeitpunkt weniger als zwölf Monate nach dem Zeitpunkt der Bekanntgabe nach diesem Absatz liegt;“
  * § 23a Abs 4 Z 7: „im Falle einer Herabsetzung der Pufferquote den Zeitraum, in dem keine Anhebung der Pufferquote zu erwarten ist, wobei die Gründe für die Annahme dieses Zeitraums anzugeben sind;“
  * § 23a Abs 4 Z 8: „im Falle der Abweichung von einer Empfehlung des Finanzmarktstabilitätsgremiums gemäß Abs. 1 die Gründe für das Abweichen von dieser Empfehlung.“
  * § 23a Abs 4 Schlussteil Satz 1: „Die FMA hat alle Schritte zu unternehmen, die zur Koordinierung des Zeitpunkts der Bekanntgabe nach diesem Absatz mit anderen Behörden oder Stellen gemäß § 77 Abs. 5 Z 6 angemessen sind.“
  * § 23a Abs 4 Schlussteil Satz 2: „Die FMA hat dem ESRB jede Änderung der Quote für die Kapitalpufferanforderung für den antizyklischen Kapitalpuffer und die erforderlichen Angaben gemäß Z 1 bis 7 mitzuteilen.“
  * § 23a Abs 5 Satz 1: „Wird die Kapitalpuffer-Anforderung für den antizyklischen Kapitalpuffer gemäß § 23b Abs. 1 anerkannt oder gemäß Abs. 3 festgesetzt, so hat die FMA zumindest folgende Informationen durch Veröffentlichung auf ihrer Website bekannt zu machen:“
  * § 23a Abs 5 Z 1: „Die Kapitalpuffer-Anforderung für den antizyklischen Kapitalpuffer;“
  * § 23a Abs 5 Z 2: „den Mitgliedstaat oder das Drittland, für den diese antizyklische Kapitalpuffer-Anforderung anzuwenden ist;“
  * § 23a Abs 5 Z 3: „beim erstmaligen Festsetzen der Pufferquote für den antizyklischen Kapitalpuffer auf einen Wert über 0 vH und im Falle einer Anhebung einer Pufferquote den Zeitpunkt, ab dem die Kreditinstitute oder Kreditinstitutsgruppen die höhere Quote zur Berechnung der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer anzuwenden haben und“
  * § 23a Abs 5 Z 4: „die außergewöhnlichen Umstände, die eine kürzere Frist für die Anwendung rechtfertigen, falls der unter Z 3 genannte Zeitpunkt weniger als zwölf Monate nach dem Zeitpunkt der Bekanntgabe nach diesem Absatz liegt.“
  * § 23a Abs 6: „Kreditinstitute und Kreditinstitutsgruppen, die keinen Kapitalpuffer zur Bedeckung der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer in ausreichender Höhe halten, unterliegen den Ausschüttungsbeschränkungen gemäß § 24.“
  * § 23a Abs 7 Satz 1: „Die FMA hat für jedes Quartal einen Puffer-Richtwert, der zur Festlegung der Quote für die Kapitalpufferanforderung für den antizyklischen Kapitalpuffer gemäß Abs. 8 herangezogen wird, zu berechnen.“
  * § 23a Abs 7 Satz 2: „Der Puffer-Richtwert hat in aussagekräftiger Form den Kreditzyklus und die durch übermäßiges Kreditwachstum im Inland bedingten Risiken zu berücksichtigen und den spezifischen Gegebenheiten der nationalen Volkswirtschaft gebührend Rechnung zu tragen.“
  * § 23a Abs 7 Satz 3: „Der Puffer-Richtwert hat auf der Abweichung des Verhältnisses des Volumens der gewährten Kredite zum Bruttoinlandsprodukt vom langfristigen Trend zu basieren, wobei unter anderem ein Indikator für das Kreditwachstum im Inland und ein Indikator, der Veränderungen beim Verhältnis der im Inland gewährten Kredite zum Bruttoinlandsprodukt widerspiegelt und etwaige Vorgaben des ESRB im Sinne des Art. 135 Abs. 1 Buchstabe b der Richtlinie 2013/36/EU zu berücksichtigen sind.“
  * § 23a Abs 8 Satz 1: „Die FMA hat quartalsweise die Intensität der prozyklisch wirkenden Risiken im Inland und die Angemessenheit der geltenden Kapitalpufferanforderung für den antizyklischen Kapitalpuffer zu überprüfen und die Quote für den antizyklischen Kapitalpuffer gegebenenfalls festzusetzen oder anzupassen.“
  * § 23a Abs 8 Satz 2: „Dabei hat sie den gemäß Abs. 7 berechneten Puffer-Richtwert, gegebenenfalls Vorgaben des ESRB gemäß Art. 135 Abs. 1 Buchstaben a, c und d der Richtlinie 2013/36/EU zur Festsetzung einer Pufferquote und weitere Variablen, die die FMA für wesentlich erachtet, zu berücksichtigen, um die Intensität prozyklisch wirkender Risiken zu mindern.“
  * § 23a Abs 9 Satz 1: „Die Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer, ausgedrückt als Prozentsatz des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags von Kreditinstituten und Kreditinstitutsgruppen mit Risikopositionen im Inland, liegt zwischen 0 vH und 2,5 vH und wird in Schritten von jeweils 0,25 Prozentpunkten oder Vielfachen von 0,25 Prozentpunkten festgelegt.“
  * § 23a Abs 9 Satz 2: „Für die in der Anlage zu § 23a genannten Zwecke darf die FMA für die Kapitalpufferanforderung für den antizyklischen Kapitalpuffer eine höhere Quote als 2,5 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags festsetzen, sofern sie dies auf Grundlage der in Abs. 8 genannten Zwecke als gerechtfertigt ansieht.“
  * § 23a Abs 10 Satz 1: „Wird die Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer von der FMA erstmalig auf einen Wert über Null festgesetzt oder wird die bisherige Quote von der FMA zu einem späteren Zeitpunkt angehoben, so hat die FMA ein Datum festzulegen, ab dem die Kreditinstitute und Kreditinstitutsgruppen diese erhöhte Quote zur Berechnung ihrer Kapitalpufferanforderung für den antizyklischen Kapitalpuffer erstmalig anzuwenden haben.“
  * § 23a Abs 10 Satz 2: „Dieses Datum hat nicht mehr als zwölf Monate nach dem Datum, an dem die Anhebung der Pufferquote gemäß Abs. 4 bekanntgegeben wurde, zu liegen.“
  * § 23a Abs 10 Satz 3: „Liegen zwischen dem betreffenden Datum und der Bekanntgabe der Erhöhung der Pufferquote weniger als zwölf Monate, so muss diese kürzere Frist für die Anwendung durch außergewöhnliche Umstände gerechtfertigt sein.“
  * § 23a Abs 11: „Setzt die FMA die bestehende Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer aufgrund der zum Zeitpunkt der Bekanntgabe nach diesem Absatz verfügbaren Daten herab, hat sie, unabhängig davon, ob die Quote auf null gesenkt wird oder nicht, einen voraussichtlichen, für die FMA nicht bindenden, Zeitraum festzulegen, in dem keine Anhebung der Pufferquote zu erwarten ist.“
* **§ 23b BWG:**
  * § 23b Abs 1 Satz 1: „Die FMA kann die Pufferquote einer Behörde oder Stelle gemäß § 77 Abs. 5 Z 6 oder einer zuständigen Drittlandsbehörde, die 2,5 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags übersteigt, für die Berechnung des antizyklischen Kapitalpuffers durch die im Inland zugelassenen Kreditinstitute und Kreditinstitutsgruppen anerkennen.“
  * § 23b Abs 1 Satz 2: „Beabsichtigt die FMA, eine von einem anderen Mitgliedstaat angewandte antizyklische Kapitalpufferquote anzuwenden, hat sie dies vorab dem Finanzmarktstabilitätsgremium anzuzeigen und eine Empfehlung des Finanzmarktstabilitätsgremiums einzuholen.“
  * § 23b Abs 2 Satz 1: „Die FMA kann die von Kreditinstituten und Kreditinstitutsgruppen für die Berechnung der für die Anforderung an den antizyklischen Kapitalpuffer zu verwendenden Quote unter Berücksichtigung der Empfehlung des ESRB festsetzen.“
  * § 23b Abs 2 Satz 2: „Hat der ESRB eine Quote für den antizyklischen Kapitalpuffer eines Drittlands gemäß Art. 138 Buchstabe a der Richtlinie 2013/36/EU empfohlen und die FMA beabsichtigt, dieser Empfehlung zu folgen, hat sie dies dem Finanzmarktstabilitätsgremium anzuzeigen und vorab eine Empfehlung dieses Gremiums einzuholen.“
  * § 23b Abs 3 Satz 1: „Hat eine zuständige Drittlandsbehörde für das jeweilige Drittland eine Quote des antizyklischen Kapitalpuffers festgesetzt und veröffentlicht und geht die FMA davon aus, dass die von der zuständigen Drittlandsbehörde festgesetzte Quote nicht ausreicht, um die Kreditinstitute und Kreditinstitutsgruppen angemessen vor den Risiken eines übermäßigen Kreditwachstums in dem betreffenden Drittland zu schützen, kann die FMA für dieses Drittland für die Berechnung der Kapitalpufferanforderung an den antizyklischen Kapitalpuffer durch Kreditinstitute und Kreditinstitutsgruppen eine andere Pufferquote festsetzen.“
  * § 23b Abs 3 Satz 2: „Beabsichtigt die FMA einen von einer Drittlandsbehörde festgesetzten antizyklischen Kapitalpuffer anzuwenden oder zu erhöhen, hat sie dies vorab dem Finanzmarktstabilitätsgremium anzuzeigen und eine Empfehlung dieses Gremiums einzuholen.“
  * § 23b Abs 4: „Macht die FMA von der Befugnis gemäß Abs. 3 Gebrauch, darf sie die Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer nicht unter dem von der zuständigen Drittlandsbehörde festgelegten Wert ansetzen, es sei denn, die Pufferquote beträgt mehr als 2,5 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags der Kreditinstitute und Kreditinstitutsgruppen, die in dem betreffenden Drittland Kreditrisikopositionen halten.“
  * § 23b Abs 5 Satz 1: „Setzt die FMA für dieses Drittland gemäß Abs. 2 oder 3 eine über die geltende Pufferquote hinausgehende Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer fest, so legt sie auch das Datum fest, ab dem Kreditinstitute und Kreditinstitutsgruppen diese Pufferquote für die Berechnung ihres antizyklischen Kapitalpuffers anzuwenden haben.“
  * § 23b Abs 5 Satz 2: „Dieses Datum darf nicht mehr als zwölf Monate nach dem Datum liegen, an dem die Pufferquote gemäß § 23a Abs. 4 bekanntgegeben wurde.“
  * § 23b Abs 5 Satz 3: „Liegen zwischen dem betreffenden Datum und der Bekanntgabe weniger als zwölf Monate, so muss diese kürzere Frist für die Anwendung durch außergewöhnliche Umstände gerechtfertigt sein.“
* **§ 23c BWG:**
  * § 23c Abs 1 Satz 1: „Die FMA hat auf konsolidierter Basis Global Systemrelevante Institute mit Sitz im Inland zu ermitteln und einer Teilkategorie zuzuordnen.“
  * § 23c Abs 1 Satz 2: „Die FMA hat das Finanzmarktstabilitätsgremium auf Global Systemrelevante Institute, die im Inland tätig sind, und deren Tochterunternehmen mit Sitz im Inland, die diesen Global Systemrelevanten Instituten zugewiesenen Kapitalpufferanforderungen und gegebenenfalls Anpassungen der Kapitalpufferanforderungen hinzuweisen.“
  * § 23c Abs 1 Satz 3: „Das Finanzmarktstabilitätsgremium kann der FMA empfehlen, einen Kapitalpuffer für Global Systemrelevante Institute mit Sitz im Inland vorzuschreiben.“
  * § 23c Abs 1 Satz 4: „Kommt die FMA dieser Empfehlung nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23c Abs 1 Satz 5: „Die FMA hat Kreditinstitute und Kreditinstitutsgruppen per Bescheid als Global Systemrelevante Institute einzustufen.“
  * § 23c Abs 2: „Die FMA ist die zuständige Behörde für die Zwecke des Art. 131 Abs. 1 der Richtlinie 2013/36/EU.“
  * § 23c Abs 3 Satz 1: „Die Festlegung und Einstufung von Global Systemrelevanten Instituten mit Sitz im Inland und deren Zuordnung zu einer Teilkategorie kann auf Basis der jeweils auf quantifizierbaren Indikatoren beruhenden einfachen oder zusätzlichen Methode erfolgen:“
  * § 23c Abs 3 Z 1 Satz 1: „Die einfache Methode berücksichtigt die gleich zu gewichtenden Kriterien“
  * § 23c Abs 3 Z 1 lit a: „Größe der Kreditinstitutsgruppe,“
  * § 23c Abs 3 Z 1 lit b: „Verflechtung der Kreditinstitutsgruppe mit dem Finanzsystem,“
  * § 23c Abs 3 Z 1 lit c: „Ersetzbarkeit der von der Kreditinstitutsgruppe erbrachten Finanzdienstleistungen oder der zur Verfügung gestellten Finanzinfrastruktur,“
  * § 23c Abs 3 Z 1 lit d: „Komplexität der Kreditinstitutsgruppe und“
  * § 23c Abs 3 Z 1 lit e: „grenzüberschreitende Aktivitäten der Kreditinstitutsgruppe mit anderen Mitgliedstaaten und Drittländern.“
  * § 23c Abs 3 Z 2: „Die zusätzliche Methode berücksichtigt, ergänzend zu den in Z 1 lit. a bis d genannten Kriterien als weiteres, ebenfalls gleich zu gewichtendes Kriterium, die grenzüberschreitenden Tätigkeiten der Kreditinstitutsgruppe, mit Ausnahme der Tätigkeiten der Gruppe in anderen teilnehmenden Mitgliedstaaten des Einheitlichen Aufsichtsmechanismus im Sinne von Art. 4 der Verordnung (EU) Nr. 806/2014.“
  * § 23c Abs 3 Schlussteil: „Anhand der einfachen und zusätzlichen Methode ist von der FMA ein Gesamtbewertungsergebnis zu ermitteln, das die Festlegung und Zuordnung von Global Systemrelevanten Instituten zu einer Teilkategorie ermöglicht.“
  * § 23c Abs 4 Satz 1: „Global Systemrelevante Institute sind in fünf Teilkategorien einzuteilen.“
  * § 23c Abs 4 Satz 2: „Die Untergrenze und die Grenzen zwischen den einzelnen Teilkategorien werden durch die Bewertungsergebnisse der Methode gemäß Abs. 3 Z 1 bestimmt.“
  * § 23c Abs 4 Satz 3: „Die Grenzwerte für den Übergang von einer Teilkategorie zur nächsten haben eindeutig definiert zu werden und dem Grundsatz, dass die Systemrelevanz von einer Teilkategorie zur nächsten ansteigt, zu folgen, was einem linearen Anstieg der Anforderungen an zusätzlichem harten Kernkapital, ausgenommen in der Teilkategorie fünf und jeder hinzugefügten Teilkategorie, zu entsprechen hat.“
  * § 23c Abs 4 Satz 4: „Für die Zwecke dieses Absatzes gilt als Systemrelevanz die erwartete Auswirkung einer Schieflage des Global Systemrelevanten Instituts auf den globalen Finanzmarkt.“
  * § 23c Abs 4 Satz 5: „Der niedrigsten Teilkategorie der Global Systemrelevanten Institute entspricht eine Kapitalpufferanforderung von 1 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags.“
  * § 23c Abs 4 Satz 6: „Der Puffer steigt für jede folgende Teilkategorie in Schritten von mindestens 0,5 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags an.“
  * § 23c Abs 5 Satz 1: „Unbeschadet der Abs. 1 und 4 und unter Verwendung der in Abs. 4 genannten Teilkategorien und Grenzwerte kann die FMA“
  * § 23c Abs 5 Z 1: „die Neueinstufung eines Global Systemrelevanten Instituts von einer niedrigeren Teilkategorie in eine höhere Teilkategorie vornehmen;“
  * § 23c Abs 5 Z 2: „ein Unternehmen gemäß Abs. 1, dessen Gesamtbewertungsergebnis gemäß Abs. 3 Z 1 niedriger ist als der Grenzwert für die niedrigste Teilkategorie, in diese oder in eine höhere Teilkategorie und damit als Global Systemrelevantes Institut einstufen;“
  * § 23c Abs 5 Z 3: „unter Berücksichtigung des einheitlichen Abwicklungsmechanismus und auf der Grundlage des Gesamtbewertungsergebnisses gemäß Abs. 3 Z 2 die Neueinstufung eines Global Systemrelevanten Instituts von einer höheren Teilkategorie in eine niedrigere Teilkategorie vornehmen.“
  * § 23c Abs 6 Satz 1: „Global Systemrelevante Institute haben einen aus hartem, nicht anderweitig verwendeten Kernkapital bestehenden Kapitalpuffer auf konsolidierter Ebene zu halten (Kapitalpufferanforderung für Global Systemrelevante Institute), der der Teilkategorie entspricht, in die es eingestuft wurde.“
  * § 23c Abs 6 Satz 2: „Bei der Festsetzung des Kapitalpuffers ist die Subkategorie, der ein Global Systemrelevantes Institut zugeordnet wird, zu berücksichtigen.“
  * § 23c Abs 6 Satz 3: „Die FMA hat durch Verordnung unter Berücksichtigung relevanter Vorgaben der EBA und des ESRB mit Zustimmung des Bundesministers für Finanzen Global Systemrelevante Institute mit Sitz im Inland einer Teilkategorie zuzuordnen und eine Kapitalpufferanforderung vorzuschreiben.“
  * § 23c Abs 7: „Unterliegt eine Kreditinstitutsgruppe auf konsolidierter Basis einer Kapitalpufferanforderung für Global Systemrelevante Institute und einer Kapitalpufferanforderung für Systemrelevante Institute, so hat sie die jeweils höhere Pufferanforderung zu erfüllen.“
  * § 23c Abs 8 Satz 1: „Hat ein Kreditinstitut oder eine Kreditinstitutsgruppe eine Kapitalpufferanforderung für den Systemrisikopuffer gemäß § 23e zu erfüllen, so gilt dieser Puffer zusätzlich zu einer gegebenenfalls zu erfüllenden Kapitalpufferanforderung für Systemrelevante Institute gemäß § 23d Abs. 5 oder einer gegebenenfalls zu erfüllenden Kapitalpufferanforderung für Global Systemrelevante Institute gemäß Abs. 6.“
  * § 23c Abs 8 Satz 2: „Übersteigt die Summe aus der für die Zwecke von § 23e Abs. 7 bis 10 berechneten Kapitalpufferanforderung für den Systemrisikopuffer und der Kapitalpufferanforderung für Global Systemrelevante Institute oder der Kapitalpufferanforderung für Systemrelevante Institute, der dasselbe Kreditinstitut oder dieselbe Kreditinstitutsgruppe unterliegt, erstmalig oder erneut 5 vH, hat die FMA das Verfahren gemäß § 23d Abs. 6 anzuwenden.“
  * § 23c Abs 8 Satz 3: „Bleibt eine Kapitalpufferanforderung von über 5 vH hingegen unverändert oder wird diese abgesenkt, ist das Verfahren gemäß § 23d Abs. 6 nicht anzuwenden.“
  * § 23c Abs 9 Satz 1: „Die FMA hat dem ESRB eine Liste mit den Namen der Global Systemrelevante Institute und Systemrelevanten Institute mit Sitz im Inland sowie die jeweilige Teilkategorie, in die jedes Global Systemrelevantes Institut eingestuft ist, anzuzeigen.“
  * § 23c Abs 9 Satz 2: „Der Anzeige ist eine Begründung für die Ausübung oder Nichtausübung des aufsichtlichen Ermessens gemäß Abs. 5 Z 1 bis 3 beizulegen.“
  * § 23c Abs 9 Satz 3: „Die FMA hat diese Anzeige jährlich zu aktualisieren.“
  * § 23c Abs 10: „Für die Zwecke des Abs. 1 hat die FMA eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen der nötigen Nachweise und Voraussetzungen einholen.“
* **§ 23d BWG:**
  * § 23d Abs 1 Satz 1: „Die FMA hat auf Einzelbasis, subkonsolidierter und konsolidierter Basis Systemrelevante Institute mit Sitz im Inland zu ermitteln.“
  * § 23d Abs 1 Satz 2: „Die FMA hat das Finanzmarktstabilitätsgremium über Systemrelevante Institute, die im Inland tätig sind, diesen Systemrelevanten Instituten zugewiesene Kapitalpufferanforderungen, gegebenenfalls Anpassungen ihrer Kapitalpufferanforderungen und ausgenutzte Anwendungsspielräume hinzuweisen.“
  * § 23d Abs 1 Satz 3: „Das Finanzmarktstabilitätsgremium kann die FMA auf Kreditinstitute und Kreditinstitutsgruppen hinweisen, die möglicherweise als Systemrelevantes Institut einzustufen oder nicht mehr einzustufen sind, und der FMA empfehlen, einen Kapitalpuffer für Systemrelevante Institute mit Sitz im Inland vorzuschreiben.“
  * § 23d Abs 1 Satz 4: „Kommt die FMA dieser Empfehlung nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23d Abs 1 Satz 5: „Die FMA hat Kreditinstitute und Kreditinstitutsgruppen per Bescheid als Systemrelevantes Institut einzustufen.“
  * § 23d Abs 2: „Die FMA ist zuständige Behörde für die Zwecke des Art. 131 Abs. 1 der Richtlinie 2013/36/EU.“
  * § 23d Abs 3 Satz 1: „Die FMA hat die Einstufung als Systemrelevantes Institut gemäß Abs. 1 durch Bescheid festzustellen.“
  * § 23d Abs 3 Satz 2: „Die Systemrelevanz hat auf der Grundlage mindestens eines der folgenden Kriterien unter Berücksichtigung einschlägiger EU-Vorgaben bewertet zu werden:“
  * § 23d Abs 3 Z 1: „Größe,“
  * § 23d Abs 3 Z 2: „Relevanz für die Wirtschaft der Europäischen Union oder Österreichs,“
  * § 23d Abs 3 Z 3: „Bedeutung der grenzüberschreitenden Aktivitäten,“
  * § 23d Abs 3 Z 4: „Verflechtungen des Kreditinstituts oder der Kreditinstitutsgruppe mit dem Finanzsystem.“
  * § 23d Abs 4: „Für die Zwecke des Abs. 1 hat die FMA eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen der nötigen Nachweise und Voraussetzungen einzuholen.“
  * § 23d Abs 5: „Die FMA kann Systemrelevante Institute dazu verpflichten, einen aus hartem, nicht anderweitig verwendetem Kernkapital bestehenden Kapitalpuffer zwischen 0 vH und 3 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags unter Berücksichtigung der Kriterien gemäß Abs. 3 und der ergänzenden Voraussetzung gemäß Abs. 6 auf Einzelbasis, konsolidierter oder teilkonsolidierter Basis vorzuhalten (Kapitalpufferanforderung für Systemrelevante Institute).“
  * § 23d Abs 6 Satz 1: „Die FMA kann Systemrelevante Institute gemäß Abs. 1 auch dazu verpflichten, einen aus hartem, nicht anderweitig verwendetem Kernkapital bestehenden Kapitalpuffer von mehr als 3 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags unter Berücksichtigung der Kriterien gemäß Abs. 3 auf Einzelbasis, konsolidierter oder teilkonsolidierter Basis vorzuhalten (Kapitalpufferanforderung für Systemrelevante Institute).“
  * § 23d Abs 6 Satz 2: „Ergänzende Voraussetzung der Vorschreibung einer Kapitalpufferanforderung über 3 vH ist der Erlass eines Rechtsaktes seitens der Europäischen Kommission gemäß Art. 131 Abs. 5a Unterabs.“
  * § 23d Abs 6 Satz 3: „3 der Richtlinie 2013/36/EU oder das Verstreichen der in Art. 131 Abs. 5a dritter Unterabsatz der Richtlinie 2013/36/EU genannten Frist.“
  * § 23d Abs 7: „Die FMA hat durch Verordnung unter Berücksichtigung relevanter Vorgaben der EBA und des ESRB mit Zustimmung des Bundesministers für Finanzen Systemrelevanten Instituten mit Sitz im Inland eine Kapitalpufferanforderung gemäß Abs. 5 oder 6 vorzuschreiben.“
  * § 23d Abs 8 Satz 1: „Voraussetzung für das Vorschreiben einer Kapitalpufferanforderung gemäß Abs. 5 oder 6 seitens der FMA ist:“
  * § 23d Abs 8 Z 1: „Die Kapitalpufferanforderung für Systemrelevante Institute darf nicht zu unangemessenen negativen Auswirkungen auf den Finanzmarkt der Europäischen Union oder die Finanzmärkte anderer Mitgliedstaaten in Form eines Hindernisses für das reibungslose Funktionieren des Binnenmarktes führen;“
  * § 23d Abs 8 Z 2: „die FMA hat die Einstufung als Systemrelevantes Institut und die Angemessenheit der Pufferanforderung zumindest einmal jährlich zu überprüfen und die Vorschreibung einer Kapitalpufferanforderung für Systemrelevante Institute gemäß Abs. 5 oder 6 gegebenenfalls anzupassen;“
  * § 23d Abs 8 Z 3: „für Systemrelevante Institute, die durch den Output-Floor gemäß § 70b Abs. 13 gebunden sind, hat die FMA spätestens zum Zeitpunkt der Überprüfung gemäß Z 2 die Angemessenheit der Kalibrierung für die Kapitalpufferanforderung zu überprüfen.“
  * § 23d Abs 9 Satz 1: „Die FMA hat einen Monat vor der Veröffentlichung gemäß § 69b Abs. 1 Z 8 einer erstmalig festgesetzten oder nachträglich angepassten Entscheidung über eine Kapitalpufferanforderung für Systemrelevante Institute gemäß Abs. 5 und drei Monate vor Veröffentlichung der Entscheidung über eine Kapitalpufferanforderung für Systemrelevante Institute gemäß Abs. 6 dem ESRB diese Absicht anzuzeigen und folgende Informationen beizulegen:“
  * § 23d Abs 9 Z 1: „Die Annahmen, die dazu geführt haben, dass eine Pufferanforderung gemäß Abs. 5 oder 6 als effektive und angemessene Maßnahme zur Adressierung systemischen Risikos betrachtet wird;“
  * § 23d Abs 9 Z 2: „eine Einschätzung der möglichen positiven und negativen Effekte durch die Pufferanforderung gemäß Abs. 5 oder 6 auf den Binnenmarkt und“
  * § 23d Abs 9 Z 3: „die Quote der Kapitalpuffer-Anforderung für Systemrelevante Institute, die die FMA festzusetzen beabsichtigt.“
  * § 23d Abs 10 Satz 1: „Ist ein Systemrelevantes Institut Tochterunternehmen eines Global Systemrelevanten Instituts oder eines Systemrelevanten Instituts, das entweder ein Kreditinstitut oder eine Kreditinstitutsgruppe ist, an dessen Spitze ein EU-Mutterinstitut steht und für das eine Kapitalpufferanforderung für Systemrelevante Institute auf konsolidierter Basis gilt, so hat die Kapitalpufferanforderung, die auf Einzelbasis oder auf teilkonsolidierter Basis für das Systemrelevante Institut gilt, nicht den niedrigeren der folgenden Beträge zu überschreiten:“
  * § 23d Abs 10 Z 1: „Die Summe aus der höheren der beiden für die Kreditinstitutsgruppe auf konsolidierter Basis geltenden Quoten der Kapitalpufferanforderung für Global Systemrelevante Institute oder für Systemrelevante Institute und 1 vH des nach Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags und“
  * § 23d Abs 10 Z 2: „3 vH des gemäß Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 berechneten Gesamtrisikobetrags oder der von der Europäischen Kommission gemäß Abs. 6 für die Kreditinstitutsgruppe auf konsolidierter Basis genehmigte Quote.“
* **Anlage zu § 23a BWG:**
  * Z 1 Satz 1: „Die Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer ist der gewichtete Durchschnitt der Quoten
    der Kapitalpufferanforderungen für den antizyklischen Kapitalpuffer, die in den Rechtsräumen, in denen die wesentlichen
    Kreditrisikopositionen des Kreditinstituts oder der Kreditinstitutsgruppe belegen sind, gelten, oder die aufgrund des § 23b
    Abs. 2 oder 3 anzuwenden sind.“
  * Z 2 (Auszug): „Setzt die FMA gemäß § 23 Abs. 9 für die Kapitalpufferanforderung für den antizyklischen Kapitalpuffer eine Quote
    von über 2,5 vH […] fest, gilt […] für die wesentlichen Kreditrisikopositionen im Inland: a) Kreditinstitute mit Sitz im Inland
    haben die über 2,5 vH des Gesamtrisikobetrags hinausgehende Pufferquote anzuwenden; b) Kreditinstitute, die im Wege der
    Niederlassungs- oder Dienstleistungsfreiheit im Inland tätig sind, haben eine Quote […] von 2,5 vH […] anzuwenden, sofern die
    Behörde […] des Mitgliedstaats, in dem sie zugelassen wurden, die über 2,5 % hinausgehende Pufferquote nicht […] anerkannt hat“
  * Z 3 (Auszug): „Überschreitet die von einer benannten Behörde gemäß § 136 Abs. 1 der Richtlinie 2013/36/EU für den betreffenden
    Mitgliedstaat festgesetzte Pufferquote 2,5 vH […], gilt […] für die wesentlichen Kreditrisikopositionen in diesem Drittland“
  * Z 7 lit a: „gilt eine Quote […] ab dem Datum, das in der gemäß § 23a Abs. 4 lit. e oder § 23 Abs. 5 veröffentlichten
    Information angegeben ist, wenn die Entscheidung der FMA eine Anhebung der Pufferquote zur Folge hat;“
  * Z 7 lit b (Auszug): „zwölf Monate nach dem Datum, an dem die zuständige Drittlandsbehörde eine Änderung der Pufferquote
    bekanntgegeben hat, […] wenn diese Entscheidung eine Anhebung der Pufferquote zur Folge hat;“
  * Z 7 lit d: „gilt eine Quote der Kapitalpufferanforderung für den antizyklischen Kapitalpuffer unmittelbar, wenn diese
    Entscheidung eine Absenkung der Pufferquote zur Folge hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 23c (ab 30. Oktober 2026 in der Fassung BGBl. I Nr. 93/2026, § 107 Abs 123 nennt § 23c Abs 8) und
§ 23d (§ 107 Abs 123: Abs 8 Z 2 und 3) gelten in dieser Fassung seit dem 30. Oktober 2026. Die übrigen Paragrafen sind älter.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. Treffer nur zu § 22 (Justiz 1, VwGH 6), § 22a (VwGH 1) und § 23 (Justiz 12, VwGH 8). Sie betreffen die Fassungen vor dem BGBl. I Nr. 184/2013
(Solvabilität und Eigenmittel), nicht die Kapitalpuffer, und sind nicht übernommen. §§ 23a bis 23d: keine Treffer.

## Spannungen

### Verweise in der Anlage zu § 23a gehen ins Leere

**Art:** Wortlaut

**Wortlaut:** Z 2 der Anlage verweist auf „§ 23 Abs. 9“ (§ 23 hat keinen Abs 9; die höhere Quote regelt § 23a Abs 9). Z 7 lit a nennt
„§ 23a Abs. 4 lit. e“ und „§ 23 Abs. 5“: § 23a Abs 4 hat Ziffern, keine Buchstaben (der Tag der Anhebung steht in Z 5), und § 23
Abs 5 gibt es nicht (das Datum für Drittländer regelt § 23b Abs 5). Z 3 nennt „§ 136 Abs. 1 der Richtlinie“, gemeint ist offenbar
Art. 136. So steht es auch im Bundesgesetzblatt (BGBl. I Nr. 98/2021).

**Rechtsprechung:** Keine.

**Modell:** Für die Quoten wird die gemeinte Stelle verwendet; die Verweise selbst werden nicht gerechnet.

### Anlage zu § 23a Z 3: Mitgliedstaat oder Drittland

**Art:** Wortlaut

**Wortlaut:** Z 3 spricht von der Quote „für den betreffenden Mitgliedstaat“, ordnet sie aber „für die wesentlichen Kreditrisikopositionen
in diesem Drittland“ an. Z 4 regelt die Drittländer. So steht es auch im Bundesgesetzblatt (BGBl. I Nr. 98/2021).

**Rechtsprechung:** Keine.

**Modell:** `anzuwendendeQuote` wendet die Grenze von 2,5 vH bei jedem Rechtsraum außerhalb Österreichs an; für Mitgliedstaat und
Drittland ergibt sich dasselbe.

### Weitere Erhöhung von über 5 vH aus (§ 23c Abs 8)

**Art:** Wortlaut

**Wortlaut:** Satz 2 verlangt das Verfahren, wenn die Summe „erstmalig oder erneut 5 vH“ übersteigt. Satz 3 nimmt aus, was „unverändert“
bleibt oder „abgesenkt“ wird. Steigt eine Summe, die schon über 5 vH liegt, weiter an, trifft keiner der beiden Sätze genau zu. Für das
Verfahren spricht, dass Satz 3 nur Gleichbleiben und Senken ausnimmt; dagegen, dass die Schwelle nicht neu überschritten wird.

**Rechtsprechung:** Keine.

**Modell:** `verfahrenUeberFuenf` gibt dafür `offen`.

## Befunde

Keine.

**Annahmen:** Quoten in Basispunkten (250 sind 2,5 vH), Beträge in Cent. Verglichen wird ohne Rundung (Quote mal
Gesamtrisikobetrag gegen Zehntausendfaches des Kapitals). Ob ein Institut systemrelevant ist und welche Quote gilt, legt die FMA mit
Bescheid und Verordnung fest; beides ist Eingabe. Für bedeutende Institute kann nach § 77d BWG und Art. 4 Abs 1 und Art. 5 der
Verordnung (EU) Nr. 1024/2013 die Europäische Zentralbank zuständig sein. Bei § 23b Abs 4 ist „die Pufferquote“ als die der
Drittlandsbehörde gelesen (Art. 139 Abs 3 der Richtlinie 2013/36/EU, über CELLAR gelesen, ist ebenso mehrdeutig). Bei § 23d Abs 10
ersetzt eine von der Kommission genehmigte Quote die 3 vH.

## Nicht modelliert

* @nicht-modelliert p22/abs1/satz3: Anmerkung im Gesamttext zur Aufhebung des Abs 2.
* @nicht-modelliert p23a/abs1/satz2: Hinweis und Empfehlung des Finanzmarktstabilitätsgremiums.
* @nicht-modelliert p23a/abs1/satz3: Begründungspflicht der FMA gegenüber dem Gremium.
* @nicht-modelliert p23a/abs2: Behördenzuständigkeit.
* @nicht-modelliert p23a/abs3: Verordnungsermächtigung; die Höhe der Quote ist Eingabe, ihre Grenzen rechnet `quoteFestlegbar`.
* @nicht-modelliert p23a/abs4: Veröffentlichungspflichten der FMA.
* @nicht-modelliert p23a/abs5: Veröffentlichungspflichten der FMA.
* @nicht-modelliert p23a/abs7: Berechnung des Puffer-Richtwerts durch die FMA.
* @nicht-modelliert p23a/abs8: vierteljährliche Überprüfung durch die FMA.
* @nicht-modelliert p23a/abs11: nicht bindender Zeitraum nach einer Senkung.
* @nicht-modelliert p23b/abs1: Anerkennung im Ermessen der FMA samt Anzeige an das Gremium; ob anerkannt ist, ist Eingabe.
* @nicht-modelliert p23b/abs2: Festsetzung im Ermessen der FMA samt Anzeige.
* @nicht-modelliert p23b/abs3: Festsetzung im Ermessen der FMA samt Anzeige.
* @nicht-modelliert p23c/abs1: Ermittlung und Einstufung durch die FMA und Hinweise an das Gremium.
* @nicht-modelliert p23c/abs2: Behördenzuständigkeit.
* @nicht-modelliert p23c/abs3: Bewertungsmethoden der FMA.
* @nicht-modelliert p23c/abs4/satz2, p23c/abs4/satz4: Bestimmung der Grenzen aus den Bewertungsergebnissen und Begriffserklärung.
* @nicht-modelliert p23c/abs5: Ermessen der FMA bei der Neueinstufung.
* @nicht-modelliert p23c/abs6/satz2, p23c/abs6/satz3: Berücksichtigung der Teilkategorie und Verordnungsermächtigung.
* @nicht-modelliert p23c/abs9: Anzeigen der FMA an den ESRB.
* @nicht-modelliert p23c/abs10: Gutachten der Nationalbank.
* @nicht-modelliert p23d/abs1: Ermittlung und Einstufung durch die FMA.
* @nicht-modelliert p23d/abs2: Behördenzuständigkeit.
* @nicht-modelliert p23d/abs3: Kriterien der Bescheide der FMA.
* @nicht-modelliert p23d/abs4: Gutachten der Nationalbank.
* @nicht-modelliert p23d/abs7: Verordnungsermächtigung.
* @nicht-modelliert p23d/abs8/z2, p23d/abs8/z3: jährliche Überprüfung durch die FMA.
* @nicht-modelliert p23d/abs9/z1, p23d/abs9/z2, p23d/abs9/z3: Inhalt der Anzeige an den ESRB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 23d BWG, Anlage zu § 23a: Höhe der Kapitalpuffer, Gewichtung, Fristen und Deckel | `bwg_kombinierte_anforderung`, `bwg_antizyklisch`, `bwg_gsri_stufen`, `bwg_sri_deckel`

namespace AustrianLawLean.BWG.Kapitalpuffer

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-! ## Kapitalerhaltungspuffer und kombinierte Anforderung -/

/-- Die Quoten der Puffer in Basispunkten des Gesamtrisikobetrags; 0, wenn der Puffer nicht gilt. -/
structure Quoten where
  /-- Antizyklischer Puffer (gewichteter Durchschnitt). -/
  antizyklisch : Nat
  /-- Puffer für Global Systemrelevante Institute (nur auf konsolidierter Ebene). -/
  global : Nat
  /-- Puffer für Systemrelevante Institute. -/
  systemrelevant : Nat
  /-- Systemrisikopuffer. -/
  systemrisiko : Nat
  deriving DecidableEq, Repr

/-- Beispielwerte ohne Puffer außer dem Erhaltungspuffer. -/
def musterQuoten : Quoten := ⟨0, 0, 0, 0⟩

/-- § 22 Abs 1 und § 22a Abs 1: kombinierte Anforderung in Basispunkten. Der Erhaltungspuffer (250) gilt immer; von den Puffern
    für Global Systemrelevante und Systemrelevante Institute zählt nur der höhere (§ 23c Abs 7), der Systemrisikopuffer kommt
    dazu (§ 23c Abs 8).
    * @key p22/abs1/satz1
    * @key p22/abs1/satz2
    * @key p22a/abs1
    * @key p23c/abs7
    * @key p23c/abs8/satz1 -/
def kombinierteAnforderung (q : Quoten) : Nat := 250 + q.antizyklisch + Nat.max q.global q.systemrelevant + q.systemrisiko

/-- Deckt freies hartes Kernkapital (Cent) die Quote (Basispunkte) des Gesamtrisikobetrags (Cent)? -/
def gedeckt (frei quote gesamtrisiko : Nat) : Bool := decide (quote * gesamtrisiko ≤ 10000 * frei)

/-- § 22a Abs 2: Hartes Kernkapital, das für die Mindestanforderung (Art. 92 Abs 1), die zusätzlichen Anforderungen nach §§ 70b
    und 70c oder die Verbindlichkeiten nach Art. 92a, 92b CRR und §§ 102, 103 BaSAG verwendet ist, steht für die Puffer nicht zur
    Verfügung; jeder Euro zählt nur einmal.
    * @key p22a/abs2/satz1
    * @key p22a/abs2/z1
    * @key p22a/abs2/z2
    * @key p22a/abs2/z3 -/
def freiesKernkapital (hartesKernkapital fuerMindest fuerZusatz fuerVerbindlichkeiten : Nat) : Nat :=
  hartesKernkapital - (fuerMindest + fuerZusatz + fuerVerbindlichkeiten)

/-- § 22 Abs 3, § 23a Abs 6: Unterliegt das Institut den Ausschüttungsbeschränkungen, weil das freie harte Kernkapital die
    kombinierte Anforderung nicht deckt? Wer von den §§ 22 bis 24d ausgenommen ist, unterliegt ihnen nicht. Die Folgen regeln
    §§ 24 bis 24b (`BWG/Ausschuettung`).
    * @key p22/abs3
    * @key p23a/abs6
    * @key p23c/abs6/satz1 -/
def beschraenktWegenPuffer (investment : Bool) (u : Umfang) (q : Quoten) (frei gesamtrisiko : Nat) : Wertung :=
  unter investment u .puffer (Wertung.ofBool (!gedeckt frei (kombinierteAnforderung q) gesamtrisiko))

/-- **Summe, nicht Maximum:** Ohne weitere Puffer 2,5 vH; der höhere der beiden Systemrelevanz-Puffer zählt einmal, der
    Systemrisikopuffer zusätzlich. Genau die Quote deckt, ein Cent weniger nicht, und Förder-Kreditinstitute sind ausgenommen. -/
theorem bwg_kombinierte_anforderung :
    kombinierteAnforderung musterQuoten = 250 ∧ kombinierteAnforderung ⟨50, 100, 200, 100⟩ = 600 ∧
    kombinierteAnforderung ⟨0, 300, 200, 0⟩ = 550 ∧ freiesKernkapital 100 45 10 5 = 40 ∧ freiesKernkapital 50 45 10 5 = 0 ∧
    beschraenktWegenPuffer false .keine musterQuoten 25 1000 = .nein ∧
    beschraenktWegenPuffer false .keine musterQuoten 24 1000 = .ja ∧
    beschraenktWegenPuffer false (.teilweise .foerderKreditinstitut) musterQuoten 24 1000 = .nein ∧
    beschraenktWegenPuffer true .keine musterQuoten 24 1000 = .offen ∧
    beschraenktWegenPuffer true .keine musterQuoten 25 1000 = .nein := by
  decide

/-! ## Antizyklischer Puffer -/

/-- Gewichtung nach der Anlage zu § 23a Z 1: Liste aus (Quote in Basispunkten, Eigenmittelanforderung der wesentlichen
    Kreditrisikopositionen im Rechtsraum). Ergebnis: Summe der Produkte und Summe der Anforderungen. -/
def gewichtet (l : List (Nat × Nat)) : Nat × Nat := ((l.map (fun p => p.1 * p.2)).sum, (l.map (fun p => p.2)).sum)

/-- § 23a Abs 1: Deckt das Kernkapital den Gesamtrisikobetrag mal gewichteter Quote? Ohne wesentliche Positionen `offen`.
    * @key p23a/abs1/satz1 -/
def antizyklischGedeckt (l : List (Nat × Nat)) (kernkapital gesamtrisiko : Nat) : Wertung :=
  if (gewichtet l).2 = 0 then .offen
  else Wertung.ofBool (decide ((gewichtet l).1 * gesamtrisiko ≤ 10000 * (gewichtet l).2 * kernkapital))

/-- Wo die Kreditrisikoposition liegt und wer sie hält (Anlage zu § 23a Z 2 bis 4). -/
inductive Lage where
  /-- Position im Inland, Institut mit Sitz im Inland. -/
  | inlandsinstitut
  /-- Position im Inland, Institut aus einem anderen Mitgliedstaat im Wege der Niederlassungs- oder Dienstleistungsfreiheit. -/
  | inlandUeberFreiheit
  /-- Position in einem anderen Mitgliedstaat oder Drittland. -/
  | ausland
  deriving DecidableEq, Repr

/-- Welche Quote ist anzuwenden, wenn die festgesetzte Quote `festgesetzt` ist? `anerkannt`: die Behörde, auf die es ankommt
    (Heimatstaat bzw. FMA), hat die Quote über 2,5 vH anerkannt. Bis 250 Basispunkte gilt sie immer, darüber nur für
    Inlandsinstitute oder bei Anerkennung, sonst 250. -/
def anzuwendendeQuote (lage : Lage) (festgesetzt : Nat) (anerkannt : Bool) : Nat :=
  if festgesetzt ≤ 250 then festgesetzt
  else match lage with
    | .inlandsinstitut => festgesetzt
    | .inlandUeberFreiheit => if anerkannt then festgesetzt else 250
    | .ausland => if anerkannt then festgesetzt else 250

/-- **Gewichtung und Deckel:** Zwei gleich große Rechtsräume mit 100 und 200 Basispunkten ergeben 150; eine Quote über 2,5 vH wird
    ohne Anerkennung auf 2,5 vH begrenzt, nur nicht für Inlandsinstitute im Inland. -/
theorem bwg_antizyklisch :
    gewichtet [(100, 5), (200, 5)] = (1500, 10) ∧ antizyklischGedeckt [(100, 5), (200, 5)] 15 1000 = .ja ∧
    antizyklischGedeckt [(100, 5), (200, 5)] 14 1000 = .nein ∧ antizyklischGedeckt [] 100 1000 = .offen ∧
    anzuwendendeQuote .inlandsinstitut 300 false = 300 ∧ anzuwendendeQuote .inlandUeberFreiheit 300 false = 250 ∧
    anzuwendendeQuote .inlandUeberFreiheit 300 true = 300 ∧ anzuwendendeQuote .ausland 300 false = 250 ∧
    anzuwendendeQuote .ausland 300 true = 300 ∧ anzuwendendeQuote .ausland 250 false = 250 ∧
    anzuwendendeQuote .ausland 225 false = 225 ∧ anzuwendendeQuote .ausland 251 false = 250 ∧
    gedeckt 10000 10001 10000 = false ∧ antizyklischGedeckt [(10001, 1)] 10000 10000 = .nein := by
  decide

/-- § 23a Abs 9: Darf die FMA diese Quote festsetzen? Von 0 bis 250 in Schritten von 25 Basispunkten; darüber nur mit
    Rechtfertigung, und ob die Schritte dann gelten, sagt der Text nicht.
    * @key p23a/abs9/satz1
    * @key p23a/abs9/satz2 -/
def quoteFestlegbar (basispunkte : Nat) (hoehereGerechtfertigt : Bool) : Wertung :=
  if basispunkte ≤ 250 then Wertung.ofBool (basispunkte % 25 == 0)
  else if !hoehereGerechtfertigt then .nein
  else if basispunkte % 25 == 0 then .ja
  else .offen

/-- § 23a Abs 10, § 23b Abs 5: Zulässiger Tag, ab dem eine angehobene Quote gilt. Höchstens zwölf Monate nach der Bekanntgabe, früher nur
    bei außergewöhnlichen Umständen; vor der Bekanntgabe `offen`.
    * @key p23a/abs10/satz1
    * @key p23a/abs10/satz2
    * @key p23a/abs10/satz3
    * @key p23b/abs5/satz1
    * @key p23b/abs5/satz2
    * @key p23b/abs5/satz3 -/
def anwendungstagZulaessig (bekanntgabe anwendung : Datum) (aussergewoehnlich : Bool) : Wertung :=
  if Datum.lt anwendung bekanntgabe then .offen
  else if Datum.lt (Datum.plusMonate bekanntgabe 12) anwendung then .nein
  else if Datum.lt anwendung (Datum.plusMonate bekanntgabe 12) then Wertung.ofBool aussergewoehnlich
  else .ja

/-- Art der Änderung nach Z 7 der Anlage zu § 23a. -/
inductive Aenderung where
  /-- Anhebung mit von der FMA veröffentlichtem Datum (lit a, c). -/
  | anhebungMitDatum (datum : Datum)
  /-- Anhebung durch eine Drittlandsbehörde ohne Festsetzung oder Anerkennung der FMA (lit b). -/
  | anhebungDrittland
  /-- Absenkung (lit d). -/
  | absenkung
  deriving DecidableEq, Repr

/-- Ab wann gilt die neue Quote? `bekanntgabe`: Bekanntgabe der Entscheidung (bei Drittländern Veröffentlichung nach dortigem Recht). -/
def giltAb (a : Aenderung) (bekanntgabe : Datum) : Datum :=
  match a with
  | .anhebungMitDatum d => d
  | .anhebungDrittland => Datum.plusMonate bekanntgabe 12
  | .absenkung => bekanntgabe

/-- § 23b Abs 4: Darf die FMA für ein Drittland diese Quote ansetzen? Nicht unter der Quote der Drittlandsbehörde, außer diese
    liegt über 2,5 vH.
    * @key p23b/abs4 -/
def fmaDrittlandQuoteZulaessig (fma drittland : Nat) : Bool := decide (250 < drittland) || decide (drittland ≤ fma)

/-- **Quoten und Fristen:** 25er-Schritte bis 2,5 vH, darüber nur gerechtfertigt; höchstens zwölf Monate Vorlauf, der Tag danach
    ist zu spät; Anhebungen aus Drittländern gelten nach zwölf Monaten, Senkungen sofort. -/
theorem bwg_quoten_und_tage :
    quoteFestlegbar 251 true = .offen ∧ quoteFestlegbar 0 false = .ja ∧ quoteFestlegbar 250 false = .ja ∧ quoteFestlegbar 240 false = .nein ∧
    quoteFestlegbar 275 false = .nein ∧ quoteFestlegbar 275 true = .ja ∧ quoteFestlegbar 260 true = .offen ∧
    anwendungstagZulaessig ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ false = .ja ∧
    anwendungstagZulaessig ⟨2027, 1, 15⟩ ⟨2028, 1, 16⟩ true = .nein ∧
    anwendungstagZulaessig ⟨2027, 1, 15⟩ ⟨2028, 1, 14⟩ false = .nein ∧
    anwendungstagZulaessig ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ true = .ja ∧
    anwendungstagZulaessig ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ true = .offen ∧
    giltAb .anhebungDrittland ⟨2027, 2, 28⟩ = ⟨2028, 2, 28⟩ ∧ giltAb .absenkung ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧
    giltAb (.anhebungMitDatum ⟨2027, 9, 1⟩) ⟨2027, 3, 1⟩ = ⟨2027, 9, 1⟩ ∧
    fmaDrittlandQuoteZulaessig 100 200 = false ∧ fmaDrittlandQuoteZulaessig 200 200 = true ∧
    fmaDrittlandQuoteZulaessig 100 250 = false ∧ fmaDrittlandQuoteZulaessig 100 251 = true := by
  decide +kernel

/-! ## Global Systemrelevante Institute -/

/-- § 23c Abs 4: Passen die Quoten der Teilkategorien (Basispunkte, aufsteigend) zum Gesetz? Mindestens fünf, die niedrigste 100,
    jeder Schritt mindestens 50, und die ersten vier Stufen steigen linear.
    * @key p23c/abs4/satz1
    * @key p23c/abs4/satz3
    * @key p23c/abs4/satz5
    * @key p23c/abs4/satz6 -/
def gsriStufenZulaessig (l : List Nat) : Bool :=
  decide (5 ≤ l.length) && l.head? == some 100 && (l.zip l.tail).all (fun p => decide (p.1 + 50 ≤ p.2)) &&
    l.getD 1 0 - l.getD 0 0 == l.getD 2 0 - l.getD 1 0 && l.getD 2 0 - l.getD 1 0 == l.getD 3 0 - l.getD 2 0

/-- § 23c Abs 8 Satz 2 und 3: Muss die FMA das Verfahren nach § 23d Abs 6 anwenden, weil Systemrisikopuffer und
    Systemrelevanz-Puffer zusammen erstmals oder erneut über 5 vH steigen? Unverändert oder gesenkt über 5 vH nicht. Eine weitere
    Erhöhung von über 5 vH aus nennt keiner der beiden Sätze: `offen` (Spannung).
    * @key p23c/abs8/satz2
    * @key p23c/abs8/satz3 -/
def verfahrenUeberFuenf (summeAlt summeNeu : Nat) : Wertung :=
  if summeNeu ≤ 500 then .nein
  else if summeAlt ≤ 500 then .ja
  else if summeNeu ≤ summeAlt then .nein else .offen

/-- **Stufen und Verfahren:** Die Werte 100, 150, 200, 250, 350 passen; vier Stufen, Start bei 150, ein Schritt von 40 oder eine
    ungleiche erste Stufe nicht. Das Überschreiten von 5 vH löst das Verfahren aus, Gleichbleiben und Senken darüber nicht; eine
    weitere Erhöhung bleibt offen. -/
theorem bwg_gsri_stufen :
    gsriStufenZulaessig [100, 150, 200, 250, 350] = true ∧ gsriStufenZulaessig [100, 150, 200, 250] = false ∧
    gsriStufenZulaessig [150, 200, 250, 300, 400] = false ∧ gsriStufenZulaessig [100, 150, 200, 250, 290] = false ∧
    gsriStufenZulaessig [100, 160, 210, 260, 360] = false ∧ gsriStufenZulaessig [100, 150, 210, 260, 360] = false ∧
    gsriStufenZulaessig [100, 150, 200, 260, 360] = false ∧ gsriStufenZulaessig [100, 200, 300, 400, 450, 500] = true ∧
    verfahrenUeberFuenf 450 500 = .nein ∧ verfahrenUeberFuenf 450 501 = .ja ∧ verfahrenUeberFuenf 500 501 = .ja ∧
    verfahrenUeberFuenf 501 502 = .offen ∧ verfahrenUeberFuenf 600 700 = .offen ∧
    verfahrenUeberFuenf 600 600 = .nein ∧ verfahrenUeberFuenf 700 600 = .nein ∧
    gsriStufenZulaessig [100, 149, 198, 247, 300] = false ∧ gsriStufenZulaessig [100, 160, 210, 260, 310] = false ∧
    gsriStufenZulaessig [100, 150, 210, 260, 320] = false ∧ gsriStufenZulaessig [100, 150, 200, 260, 320] = false := by
  decide

/-! ## Systemrelevante Institute -/

/-- § 23d Abs 5, 6 und 8 Z 1: Darf die FMA diesen Puffer (Basispunkte) vorschreiben? Bis 3 vH ohne weiteres, darüber nur mit
    Rechtsakt der Kommission oder nach Ablauf ihrer Frist; nie bei unangemessenen Auswirkungen auf den Binnenmarkt.
    * @key p23d/abs5
    * @key p23d/abs6/satz1
    * @key p23d/abs6/satz2
    * @key p23d/abs6/satz3
    * @key p23d/abs8/satz1
    * @key p23d/abs8/z1 -/
def sriQuoteZulaessig (basispunkte : Nat) (kommissionsAktOderFrist : Bool) (binnenmarktHindernis : Wertung) : Wertung :=
  (Wertung.ofBool (decide (basispunkte ≤ 300) || kommissionsAktOderFrist)).und binnenmarktHindernis.nicht

/-- § 23d Abs 9: Wie früh vor der Veröffentlichung muss die FMA die Absicht dem ESRB anzeigen? Ein Monat, über 3 vH drei Monate.
    * @key p23d/abs9/satz1 -/
def esrbAnzeigeRechtzeitig (ueberDreiProzent : Bool) (anzeige veroeffentlichung : Datum) : Bool :=
  Datum.le (Datum.plusMonate anzeige (if ueberDreiProzent then 3 else 1)) veroeffentlichung

/-- § 23d Abs 10: Höchstbetrag (Basispunkte) des Puffers einer Tochter auf Einzel- oder teilkonsolidierter Basis; `none`, wenn die
    Grenze nicht gilt (keine Tochter eines Global oder Systemrelevanten Instituts im Sinne des Abs 10). `gruppeGlobal` und
    `gruppeSystemrelevant`: Quoten der Gruppe; `kommission`: von der Kommission genehmigte Quote.
    * @key p23d/abs10/satz1
    * @key p23d/abs10/z1
    * @key p23d/abs10/z2 -/
def sriTochterDeckel (tochter : Bool) (gruppeGlobal gruppeSystemrelevant : Nat) (kommission : Option Nat) : Option Nat :=
  if tochter then some (Nat.min (Nat.max gruppeGlobal gruppeSystemrelevant + 100) (kommission.getD 300)) else none

/-- **Deckel:** Der niedrigere aus höherer Gruppenquote plus 1 vH und 3 vH (oder der genehmigten Quote) gilt nur für Töchter.
    Über 3 vH braucht es den Akt, ein Hindernis für den Binnenmarkt schließt aus. -/
theorem bwg_sri_deckel :
    sriTochterDeckel true 150 100 none = some 250 ∧ sriTochterDeckel true 100 150 none = some 250 ∧
    sriTochterDeckel true 250 0 none = some 300 ∧ sriTochterDeckel true 250 0 (some 400) = some 350 ∧
    sriTochterDeckel false 250 0 none = none ∧ sriQuoteZulaessig 300 false .nein = .ja ∧
    sriQuoteZulaessig 301 false .nein = .nein ∧ sriQuoteZulaessig 301 true .nein = .ja ∧
    sriQuoteZulaessig 200 true .ja = .nein ∧ sriQuoteZulaessig 200 true .offen = .offen ∧
    esrbAnzeigeRechtzeitig false ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    esrbAnzeigeRechtzeitig false ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = false ∧
    esrbAnzeigeRechtzeitig true ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = true ∧
    esrbAnzeigeRechtzeitig true ⟨2027, 1, 2⟩ ⟨2027, 4, 1⟩ = false := by
  decide +kernel

end AustrianLawLean.BWG.Kapitalpuffer
