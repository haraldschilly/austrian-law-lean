import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Systemrisikopuffer, Anerkennung und nationale Maßnahmen (§§ 23, 23e bis 23g, 23i BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 23 (`NOR40234569`), § 23e (`NOR40281355`), § 23f (`NOR40281356`), § 23g (`NOR40234624`), § 23i (`NOR40275924`),
Anl. 2 (`NOR40281385`).

Zitate:
* **§ 23 BWG:**
  * § 23 Abs 1 Satz 1: „Beabsichtigt die FMA in ihrer Funktion als zuständige Behörde im Sinne der §§ 23a Abs. 2, 23c Abs. 2, 23d Abs. 2, 23e Abs. 2 und 23h Abs. 2 dieses Bundesgesetzes gemäß Art. 5 Abs. 3 der Verordnung (EU) Nr. 1024/2013 vorzugehen, so hat sie das Finanzmarktstabilitätsgremium (§ 13 Finanzmarktaufsichtsbehördengesetz – FMABG, BGBl. I Nr. 97/2001) davon rechtzeitig im Vorhinein unter Beilage der maßgeblichen Unterlagen zu informieren und ihm Gelegenheit zur Abgabe einer Empfehlung binnen angemessener Frist zu geben.“
  * § 23 Abs 1 Satz 2: „Kommt die FMA einer solchen Empfehlung nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23 Abs 2 Satz 1: „Informiert die Europäische Zentralbank gemäß Art. 5 Abs. 4 der Verordnung (EU) Nr. 1024/2013 die FMA in ihrer Funktion als zuständige Behörde gemäß §§ 23a Abs. 2, 23c Abs. 2, 23d Abs. 2, 23e Abs. 2 und 23h Abs. 2 dieses Bundesgesetzes über eine geplante Beschlussfassung gemäß Art. 5 Abs. 2 der Verordnung (EU) Nr. 1024/2013, so hat die FMA das Finanzmarktstabilitätsgremium und den Bundesminister für Finanzen davon umgehend unter Beilage der maßgeblichen Unterlagen zu informieren.“
  * § 23 Abs 2 Satz 2: „Das Finanzmarktstabilitätsgremium kann unter Beachtung der Frist gemäß Art. 5 Abs. 4 der Verordnung (EU) Nr. 1024/2013 der FMA empfehlen, Einwände gegen den geplanten Beschluss der EZB zu erheben.“
  * § 23 Abs 2 Satz 3: „Eine solche Empfehlung ist durch das Finanzmarktstabilitätsgremium zu begründen.“
  * § 23 Abs 2 Satz 4: „Kommt die FMA dieser Empfehlung nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23 Abs 3: „Erhebt die Europäische Zentralbank Einwände gemäß Art. 5 Abs. 1 der Verordnung (EU) Nr. 1024/2013 gegen geplante Entscheidungen der FMA gemäß §§ 23a, 23c, 23b, 23d, 23e oder 23h dieses Bundesgesetzes, so hat die FMA das Finanzmarktstabilitätsgremium davon umgehend unter Beilage der maßgeblichen Unterlagen zu informieren.“
* **§ 23e BWG:**
  * § 23e Abs 1 Satz 1: „Die FMA kann einen Systemrisikopuffer aus hartem Kernkapital für den gesamten oder Teile des Bankensektors für sämtliche oder eine Teilgruppe von Risikopositionen gemäß Z 2 der Anlage zu § 23e festsetzen, um nicht von der Verordnung (EU) Nr. 575/2013 oder von den §§ 23a bis 23d erfasste systemische Risiken einschließlich Makroaufsichtsrisiken oder Systemrisiken aufgrund des Klimawandels, die in einer Weise ausgeprägt sind, dass es zu einer Störung des Finanzsystems mit möglicherweise bedeutenden nachteiligen Auswirkungen auf das Finanzsystem und die Realwirtschaft im Inland kommen könnte, zu vermeiden oder zu mindern (Kapitalpufferanforderung für den Systemrisikopuffer).“
  * § 23e Abs 1 Satz 2: „Das Finanzmarktstabilitätsgremium kann die FMA auf Risikopositionen oder Teile von Risikopositionen hinweisen, deren Ausprägung zu systemischem Risiko mit möglicherweise bedeutenden negativen Auswirkungen auf das nationale Finanzsystem und die Realwirtschaft im Inland führt und empfehlen, eine Kapitalpufferanforderung für den Systemrisikopuffer für den ganzen oder Teile des Bankensektors vorzuschreiben.“
  * § 23e Abs 1 Satz 3: „Kommt die FMA dieser Empfehlung des Finanzmarktstabilitätsgremiums nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23e Abs 2: „Die FMA ist die zuständige Behörde für die Zwecke des Art. 133 Abs. 1 der Richtlinie 2013/36/EU.“
  * § 23e Abs 3: „Für die Zwecke des Abs. 1 kann die FMA eine gutachtliche Äußerung der Oesterreichischen Nationalbank einholen und Kreditinstituten und Kreditinstitutsgruppen unter Berücksichtigung relevanter Empfehlungen und Richtlinien der EBA mit Zustimmung des Bundesministers für Finanzen durch Verordnung vorschreiben, auf Einzelbasis, auf konsolidierter oder teilkonsolidierter Basis eine aus hartem Kernkapital bestehende Kapitalpufferanforderung für den Systemrisikopuffer, der gemäß Z 1 der Anlage zu § 23e berechnet wird, vorzuhalten.“
  * § 23e Abs 4 Satz 1: „Eine Kapitalpufferanforderung für den Systemrisikopuffer hat für alle Risikopositionen oder eine Teilgruppe von Risikopositionen gemäß Z 2 der Anlage zu § 23e eines Teils oder aller Kreditinstitute des Bankensektors Anwendung zu finden und wird in Schritten von 0,5 vH oder deren Vielfachem angepasst.“
  * § 23e Abs 4 Satz 2: „Für die verschiedenen Teilgruppen der Kreditinstitute und Kreditinstitutsgruppen und Risikopositionen können unterschiedliche Anforderungen vorgesehen werden.“
  * § 23e Abs 5 Satz 1: „Die Kapitalpufferanforderung für den Systemrisikopuffer hat keine Risiken abzudecken, die bereits durch die §§ 23a bis 23d oder durch die in Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 dargelegte Berechnung vollständig abgedeckt werden, und darf keine unverhältnismäßigen nachteiligen Auswirkungen für die Gesamtheit oder Teile des Finanzsystems anderer Mitgliedstaaten oder für das Finanzsystem der Union insgesamt im Sinne eines Hindernisses für das reibungslose Funktionieren des Binnenmarkts nach sich ziehen.“
  * § 23e Abs 5 Satz 2: „Die FMA hat die Angemessenheit der Kapitalpufferanforderung für den Systemrisikopuffer zumindest alle zwei Jahre zu überprüfen.“
  * § 23e Abs 5a: „Die FMA hat spätestens zum Zeitpunkt der in Abs. 5 zweiter Satz genannten zweijährlichen Überprüfung die Angemessenheit der Kalibrierung der Kapitalpufferanforderung für den Gesamtrisikobetrag eines Kreditinstituts oder einer Kreditinstitutsgruppe, die durch den Output-Floor gemäß § 70b Abs. 13 gebunden sind, zu überprüfen.“
  * § 23e Abs 6 Satz 1: „Die FMA hat vor Veröffentlichung der Entscheidung über die Festsetzung oder Neufestsetzung von Kapitalpufferanforderungen für den Systemrisikopuffer gemäß Abs. 11 eine Notifikation dieser Entscheidung dem ESRB zu übermitteln.“
  * § 23e Abs 6 Satz 2: „Gilt eine Kapitalpufferanforderung für den Systemrisikopuffer für in Drittländern belegene Risikopositionen, so hat die FMA dies ebenfalls dem ESRB anzuzeigen.“
  * § 23e Abs 6 Satz 3: „Die Notifikation hat folgende Informationen zu umfassen:“
  * § 23e Abs 6 Z 1: „Die im Inland bestehenden systemischen Risiken;“
  * § 23e Abs 6 Z 2: „die Gründe, weshalb diese systemischen Risiken die Stabilität des Finanzsystems im Inland in einem Ausmaß gefährden, das die Quote des Puffers rechtfertigt;“
  * § 23e Abs 6 Z 3: „die Begründung der Annahme, dass die Kapitalpufferanforderung für den Systemrisikopuffer voraussichtlich zu einer wirksamen und angemessenen Verringerung des Risikos führen wird;“
  * § 23e Abs 6 Z 4: „eine Bewertung der voraussichtlichen positiven oder negativen Auswirkungen der Kapitalpufferanforderung für den Systemrisikopuffer auf den Binnenmarkt;“
  * § 23e Abs 6 Z 5: „die Quote oder Quoten der Kapitalpufferanforderung für den Systemrisikopuffer, die die FMA vorzuschreiben beabsichtigt, sowie für welche Risikopositionen diese Quoten gelten und welche Kreditinstitute diesen Quoten zu unterliegen haben;“
  * § 23e Abs 6 Z 6: „falls die Kapitalpufferanforderung für den Systemrisikopuffer für alle Risikopositionen gilt, eine Begründung dafür, weshalb die FMA der Ansicht ist, dass sich die Kapitalpufferanforderung für den Systemrisikopuffer nicht mit der Kapitalpufferanforderung für Systemrelevante Institute gemäß § 23d überschneidet.“
  * § 23e Abs 6 Schlussteil: „Führt die Entscheidung über die Festsetzung der Kapitalpufferanforderung für den Systemrisikopuffer zu einem Rückgang oder zu keiner Änderung gegenüber der zuvor festgesetzten Kapitalpufferanforderung für den Systemrisikopuffer kann die FMA die Festsetzung der Kapitalpufferanforderung unmittelbar nach Übermittlung der Notifikation an den ESRB veröffentlichen.“
  * § 23e Abs 7 Satz 1: „Führt die Festsetzung einer Kapitalpufferanforderung für den oder die Systemrisikopuffer für sämtliche Risikopositionen oder für eine Teilgruppe von Risikopositionen gemäß Z 2 der Anlage zu § 23e, zu einer kombinierten Kapitalpufferanforderung für den Systemrisikopuffer bis zu 3vH und handelt es sich dabei um eine Neufestsetzung oder eine Erhöhung der geltenden Kapitalpufferanforderung für jedwede dieser Risikopositionen, so hat die FMA dies im Einklang mit Abs. 6 einen Monat vor Veröffentlichung der Festsetzung dem ESRB anzuzeigen.“
  * § 23e Abs 7 Satz 2: „Bei der Berechnung, ob der Schwellenwert erreicht wird, ist die Anerkennung einer von einem anderen Mitgliedstaat festgesetzten Kapitalpufferanforderung für den Systemrisikopuffer gemäß § 23f nicht anzurechnen.“
  * § 23e Abs 8 Satz 1: „Führt die Festsetzung oder Neufestsetzung einer Kapitalpufferanforderung für den oder die Systemrisikopuffer für sämtliche Risikopositionen oder für eine Teilgruppe von Risikopositionen gemäß Z 2 der Anlage zu § 23e, zu einer kombinierten Kapitalpufferanforderung für den Systemrisikopuffer zwischen 3 vH und 5 vH für jedwede dieser Risikopositionen und ist das Kreditinstitut oder die Kreditinstitutsgruppe kein Tochterunternehmen eines in einem anderen Mitgliedstaat niedergelassenen Mutterunternehmens, hat die FMA in der Notifikation gemäß Abs. 6 die Europäische Kommission um eine Stellungnahme zu ersuchen.“
  * § 23e Abs 8 Satz 2: „Liegt eine Stellungnahme der Europäischen Kommission vor, kann die FMA dieser Stellungnahme Folge leisten.“
  * § 23e Abs 8 Satz 3: „Folgt sie der Stellungnahme nicht, hat sie zu begründen, weshalb sie dies nicht tut.“
  * § 23e Abs 9 Satz 1: „Führt die Festsetzung oder Neufestsetzung einer Kapitalpufferanforderung für den oder die Systemrisikopuffer für sämtliche Risikopositionen oder für eine Teilgruppe von Risikopositionen gemäß Z 2 der Anlage zu § 23e zu einer kombinierten Kapitalpufferanforderung für den Systemrisikopuffer zwischen 3 vH und 5 vH für jedwede dieser Risikopositionen, hat die FMA in der Notifikation gemäß Abs. 6 die Europäische Kommission und den ESRB um eine Stellungnahme zu ersuchen.“
  * § 23e Abs 9 Satz 2: „Liegt zwei Monate nach Eingang dieser Notifikation keine oder eine zustimmende Stellungnahme der Europäischen Kommission vor, kann die FMA die Kapitalpufferanforderung für den oder die Systemrisikopuffer erlassen.“
  * § 23e Abs 9 Satz 3: „Wird die EBA mit einer Angelegenheit gemäß Art. 19 der Verordnung (EU) Nr. 1093/2010 befasst, hat die FMA, gegebenenfalls abweichend von der im zweiten Satz vorgesehenen Frist, die Festsetzung der Kapitalpufferhöhe auszusetzen, bis die EBA einen sich auf diesen Sachverhalt beziehenden Beschluss gefasst hat.“
  * § 23e Abs 9 Satz 4: „Im Falle einer ablehnenden Stellungnahme der Europäischen Kommission kann die FMA dieser Stellungnahme Folge leisten oder hat zu begründen, warum sie der Stellungnahme nicht folgt.“
  * § 23e Abs 9 Satz 5: „Für die Zwecke dieses Absatzes wird die Anerkennung einer von einem anderen Mitgliedstaat gemäß Art. 134 der Richtlinie 2013/36/EU festgesetzten Systemrisikopufferquote nicht auf den im ersten Satz genannten Schwellenwert angerechnet.“
  * § 23e Abs 10 Satz 1: „Führt die Festsetzung oder Neufestsetzung einer Kapitalpufferanforderung für den oder die Systemrisikopuffer für eine der Risikopositionen oder für eine Teilgruppe von Risikopositionen gemäß Z 2 der Anlage zu § 23e zu einer kombinierten Kapitalpufferanforderung für den Systemrisikopuffer über 5 vH, hat die FMA vor Festsetzung der Kapitalpufferanforderung die Zustimmung der Europäischen Kommission einzuholen.“
  * § 23e Abs 10 Satz 2: „Für die Zwecke dieses Absatzes wird die Anerkennung einer von einem anderen Mitgliedstaat gemäß Art. 134 der Richtlinie 2013/36/EU festgesetzten Systemrisikopufferquote nicht auf den im ersten Satz genannten Schwellenwert angerechnet.“
  * § 23e Abs 11 Satz 1: „Hat die FMA eine oder mehrere Kapitalpufferanforderungen für den Systemrisikopuffer festgesetzt oder neu festgesetzt, so hat sie dies unter Angabe zumindest folgender Informationen durch Veröffentlichung auf ihrer Website bekannt zu machen:“
  * § 23e Abs 11 Z 1: „Die Kapitalpufferanforderung für den oder die Systemrisikopuffer;“
  * § 23e Abs 11 Z 2: „die Kreditinstitute und Kreditinstitutsgruppen, für die die Kapitalpufferanforderung für den Systemrisikopuffer gilt;“
  * § 23e Abs 11 Z 3: „die Risikopositionen, für die die Kapitalpufferanforderung für den oder die Systemrisikopuffer gilt;“
  * § 23e Abs 11 Z 4: „eine Begründung der Festsetzung oder Neufestsetzung einer Kapitalpufferanforderung für den oder die Systemrisikopuffer;“
  * § 23e Abs 11 Z 5: „der Zeitpunkt, ab dem die Kreditinstitute oder Kreditinstitutsgruppen die festgesetzten oder angehobenen Kapitalpufferanforderungen für den Systemrisikopuffer anzuwenden haben, und“
  * § 23e Abs 11 Z 6: „die Namen der Staaten, wenn die in diesen Staaten belegenen Risikopositionen in die Kapitalpufferanforderung für den Systemrisikopuffer einfließen.“
  * § 23e Abs 11 Schlussteil: „Wenn die Veröffentlichung der Angaben gemäß Z 4 die Stabilität des Finanzsystems in einem oder mehreren Mitgliedstaaten gefährden könnte, dürfen die Informationen der Z 4 nicht veröffentlicht werden.“
  * § 23e Abs 12 Satz 1: „Erfüllt ein Kreditinstitut oder eine Kreditinstitutsgruppe die Kapitalpufferanforderung für den Systemrisikopuffer gemäß Abs. 1 nicht vollständig, so sind die Ausschüttungsbeschränkungen gemäß § 24 anzuwenden.“
  * § 23e Abs 12 Satz 2: „Erhöht sich durch die Anwendung der Ausschüttungsbeschränkungen das harte Kernkapital eines Kreditinstituts oder einer Kreditinstitutsgruppe im Hinblick auf das einschlägige systemische Risiko nicht in zufriedenstellendem Maße, kann die FMA Maßnahmen gemäß § 70 Abs. 4 und 4a, § 70b bis § 70d ergreifen.“
  * § 23e Abs 13: „Trifft die FMA die Entscheidung, auf Grundlage der in anderen Mitgliedstaaten belegenen Risikopositionen eine Kapitalpufferanforderung für den Systemrisikopuffer festzusetzen, so ist dieser für alle in der Union belegenen Risikopositionen gleichermaßen festzusetzen, es sei denn, der Puffer wird festgesetzt, um die von einem anderen Mitgliedstaat festgelegte Kapitalpufferanforderung für den Systemrisikopuffer gemäß § 23f anzuerkennen.“
  * § 23e Abs 14: „Die FMA kann den ESRB auf Basis des Art. 134 Abs. 5 der Richtlinie 2013/36/EU ersuchen, eine Empfehlung im Sinne des Art. 16 der Verordnung (EU) Nr. 1092/2010 an einen oder mehrere Mitgliedstaaten zu richten, eine von der FMA gemäß Abs. 1 festgesetzte Kapitalpufferanforderung anzuerkennen.“
* **§ 23f BWG:**
  * § 23f Abs 1 Satz 1: „Die FMA kann nach Art. 133 der Richtlinie 2013/36/EU festgesetzte Kapitalpufferanforderungen für den Systemrisikopuffer anderer Mitgliedstaaten anerkennen und diese durch Verordnung bei im Inland zugelassenen Kreditinstituten oder bei Kreditinstitutsgruppen auf jene Risikopositionen anwenden, die in dem Mitgliedstaat belegen sind, der diese Quote festsetzt.“
  * § 23f Abs 1 Satz 2: „Beabsichtigt die FMA, einen von einem anderen Mitgliedstaat festgesetzte Kapitalpufferanforderung für den Systemrisikopuffer anzuwenden, hat sie dies vorab dem Finanzmarktstabilitätsgremium anzuzeigen und eine Empfehlung des Finanzmarktstabilitätsgremiums einzuholen.“
  * § 23f Abs 2: „Erkennt die FMA eine Kapitalpufferanforderung für den Systemrisikopuffer für Kreditinstitute oder Kreditinstitutsgruppen mit Sitz im Inland gemäß Abs. 1 an, so hat sie dies dem ESRB anzuzeigen.“
  * § 23f Abs 3: „Bei ihrer Entscheidung über die Anerkennung einer Kapitalpufferanforderung für den Systemrisikopuffer gemäß Abs. 1 hat die FMA den Informationen Rechnung zu tragen, die der Mitgliedstaat, der diese Quote festsetzt, auf Basis von Art. 133 Abs. 9 und 13 der Richtlinie 2013/36/EU vorzulegen hat.“
  * § 23f Abs 4 Satz 1: „Erkennt die FMA eine Kapitalpufferanforderung für den Systemrisikopuffer für Kreditinstitute oder Kreditinstitutsgruppen mit Sitz im Inland an, so kann diese Kapitalpufferanforderung zusätzlich zu einer gemäß Art. 133 der Richtlinie 2013/36/EU angewandten Kapitalpufferanforderung für den Systemrisikopuffer gelten, sofern die Puffer unterschiedliche Risiken abdecken.“
  * § 23f Abs 4 Satz 2: „Decken die Puffer dasselbe Risiko ab, so ist nur der höhere Puffer anzuwenden.“
  * § 23f Abs 5: „Ist ein Kreditinstitut oder eine Kreditinstitutsgruppe mit Sitz im Inland ein Tochterunternehmen eines in einem anderen Mitgliedstaat niedergelassenen Mutterunternehmens, soll nach Auffassung der Behörde oder Stelle gemäß § 77 Abs. 5 Z 6 des Mutterunternehmens eine oder mehrere Kapitalpufferanforderung für den Systemrisikopuffer für dieses Tochterunternehmen gelten und teilt die FMA diese Ansicht nicht, kann die FMA die Angelegenheit gemäß Art. 19 der Verordnung (EU) Nr. 1093/2010 der EBA vorlegen.“
  * § 23f Abs 6: „Hat die EBA einen Beschluss gemäß Art. 19 der Verordnung (EU) Nr. 1093/2010 getroffen, durch den die FMA verpflichtet wird, die Entscheidung über die Festsetzung von Kapitalpufferanforderungen für den oder die Systemrisikopuffer durch einen anderen Mitgliedstaat gemäß Art. 133 der Richtlinie 2013/36/EU anzuerkennen, hat die FMA das Finanzmarktstabilitätsgremium darüber zu informieren und eine Verordnung, in der die Entscheidung der EBA anerkannt wird, zu erlassen.“
* **§ 23g BWG:**
  * § 23g Abs 1 Satz 1: „Das Finanzmarktstabilitätsgremium kann der FMA empfehlen, nationale Maßnahmen im Sinne des Art. 458 Abs. 2 Buchstabe d der Verordnung (EU) Nr. 575/2013 für alle oder mehrere von ihr beaufsichtigten Kreditinstitute und Kreditinstitutsgruppen zu ergreifen, wenn die folgenden Voraussetzungen vorliegen:“
  * § 23g Abs 1 Z 1: „Systemisches Risiko liegt vor und ist in einer Weise ausgeprägt, dass es möglicherweise zu bedeutenden negativen Auswirkungen auf das Finanzsystem und die Realwirtschaft im Inland kommen könnte und“
  * § 23g Abs 1 Z 2: „andere makroprudenzielle Instrumente gemäß der Verordnung (EU) Nr. 575/2013 oder diesem Bundesgesetz sind nicht oder weniger wirksam.“
  * § 23g Abs 2: „Die FMA ist die zuständige Behörde im Sinne des Art. 458 Abs. 1 der Verordnung (EU) Nr. 575/2013.“
  * § 23g Abs 3 Satz 1: „Auf Basis der Empfehlung des Finanzmarktstabilitätsgremiums gemäß Abs. 1 kann die FMA eine Verordnung mit nationalen Maßnahmen im Sinne des Art. 458 Abs. 2 Buchstabe d der Verordnung (EU) Nr. 575/2013 für die Dauer von bis zu zwei Jahren oder bis das systemische Risiko entsprechend gemindert wurde oder nicht mehr besteht, falls dies früher der Fall ist, erlassen, wenn diese nationalen Maßnahmen geeignet sind, die Ausprägung des systemischen Risikos effektiv abzusenken oder das Risiko zu eliminieren.“
  * § 23g Abs 3 Satz 2: „Kommt die FMA der Empfehlung des Finanzmarktstabilitätsgremiums nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23g Abs 3 Satz 3: „Die FMA kann den ESRB im Sinne des Art. 458 Abs. 8 der Verordnung (EU) Nr. 575/2013 ersuchen, andere Mitgliedstaaten aufzufordern, von der FMA gesetzte nationale Maßnahmen auf im Inland tätige Zweigstellen oder im Inland belegene Forderungen von Kreditinstituten und Kreditinstitutsgruppen im Zuständigkeitsbereich dieser Mitgliedstaaten auszuweiten.“
  * § 23g Abs 4 Satz 1: „Der Erlass einer Verordnung der FMA gemäß Abs. 3 setzt Folgendes voraus:“
  * § 23g Abs 4 Z 1: „Das Erbringen der nötigen quantitativen und qualitativen Nachweise gemäß Art. 458 Abs. 2 Buchstaben a bis f der Verordnung (EU) Nr. 575/2013;“
  * § 23g Abs 4 Z 2: „die Übermittlung der Notifikation an die Europäische Kommission und den ESRB gemäß Art. 458 Abs. 2 erster Unterabsatz der Verordnung (EU) Nr. 575/2013;“
  * § 23g Abs 4 Z 3: „das Verstreichen der Frist des Art. 458 Abs. 4 der Verordnung (EU) Nr. 575/2013, ohne dass der Rat der Europäischen Union einen Durchführungsbeschluss zur Ablehnung der beabsichtigten nationalen Maßnahmen erlassen hat und“
  * § 23g Abs 4 Z 4: „das Vorliegen einer Zustimmung des Bundesministers für Finanzen zur Verordnung der FMA.“
  * § 23g Abs 5 Satz 1: „Die FMA überprüft die gemäß Abs. 3 gesetzten nationalen Maßnahmen vor Ablauf der in Art. 458 Abs. 9 der Verordnung (EU) Nr. 575/2013 vorgesehenen Frist in Abstimmung mit der EBA und dem ESRB.“
  * § 23g Abs 5 Satz 2: „Liegen die Voraussetzungen für den Erlass nationaler Maßnahmen weiterhin vor, kann die FMA die Verordnung gemäß Abs. 3 erforderlichenfalls überarbeiten und die nationalen Maßnahmen jeweils um bis zu zwei Jahre verlängern.“
  * § 23g Abs 5 Satz 3: „Die FMA hat vor Verlängerung dieser Maßnahmen eine Empfehlung des Finanzmarktstabilitätsgremiums einzuholen, wobei die Voraussetzungen des Abs. 4 einzuhalten sind.“
  * § 23g Abs 5 Satz 4: „Weicht die FMA von dieser Empfehlung ab, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23g Abs 6 Satz 1: „Die FMA kann vor Erlass oder Anpassung bestehender nationaler Maßnahmen mit Verordnung gemäß Abs. 3 eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen und die Ausprägung des systemischen Risikos und die Eignung nationaler Maßnahmen zur effektiven Absenkung oder Eliminierung des systemischen Risikos einholen.“
  * § 23g Abs 6 Satz 2: „Die FMA hat vor Anerkennung der von einem anderen Mitgliedstaat gesetzten nationalen Maßnahmen gemäß Abs. 7 und vor Erlass von Maßnahmen gemäß Abs. 8 eine gutachtliche Äußerung der Oesterreichischen Nationalbank einzuholen.“
  * § 23g Abs 7 Satz 1: „Die FMA kann die gemäß Art. 458 der Verordnung (EU) Nr. 575/2013 von anderen Mitgliedstaaten erlassenen Maßnahmen mit Wirkung für Zweigstellen gemäß § 10 oder Forderungen von im Inland konzessionierten Kreditinstituten unter Berücksichtigung der Kriterien gemäß Art. 458 Abs. 4 der Verordnung (EU) Nr. 575/2013 vollständig oder teilweise anerkennen und hat diese Anerkennung dem Rat der Europäischen Union, der Europäischen Kommission, der EBA, dem ESRB und dem Mitgliedstaat, der diese Maßnahmen erlassen hat, mitzuteilen.“
  * § 23g Abs 7 Satz 2: „Die FMA hat vor der Anerkennung solcher Maßnahmen eine Empfehlung des Finanzmarktstabilitätsgremiums einzuholen.“
  * § 23g Abs 7 Satz 3: „Weicht die FMA von dieser Empfehlung ab, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23g Abs 8: „Unabhängig vom Verfahren des Art. 458 Abs. 3 bis 9 der Verordnung (EU) Nr. 575/2013 und sofern die Bedingungen und Anzeigepflichten von Abs. 1, 3 und 4 in Verbindung mit Art. 458 Abs. 2 der Verordnung (EU) Nr. 575/2013 eingehalten werden, kann die FMA unter Berücksichtigung einer Vorlaufzeit von sechs Monaten mit Verordnung die in Art. 458 Abs. 10 der Verordnung (EU) Nr. 575/2013 angeführten Maßnahmen für eine Zeitdauer von bis zu zwei Jahren oder bis das systemische Risiko nicht mehr besteht, ergreifen, wenn diese Maßnahmen geeignet sind, die Intensität des systemischen Risikos zu senken.“
* **§ 23i BWG:**
  * § 23i Satz 1: „Die FMA hat im Rahmen ihrer Begründungen zu den Verordnungen gemäß den §§ 23a, 23c, 23d, 23e, 23g und 23h auch die zu erwartenden Auswirkungen auf die Realwirtschaft sowohl für den Fall der Nichtdurchführung der beabsichtigten Maßnahmen als auch für den Fall der Durchführung der beabsichtigten Maßnahmen zu erörtern und dies zu veröffentlichen.“
  * § 23i Satz 2: „Die Oesterreichische Nationalbank hat der FMA zu diesem Zwecke in ihren gutachtlichen Äußerungen gemäß den §§ 23a, 23c, 23d, 23e, 23g und 23h entsprechende Informationen zur Verfügung zu stellen.“
* **Anlage zu § 23e BWG:**
  * Z 1: „Kreditinstitute haben die Kapitalpufferanforderung für den Systemrisikopuffer wie folgt zu berechnen“; die Formel steht
    als Bild im RIS und lautet dort B_SR = r_T × E_T + Σ r_i × E_i.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** §§ 23e und 23f in der Fassung BGBl. I Nr. 93/2026 seit dem 30. Oktober 2026 (§ 107 Abs 123).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. § 23: Treffer zur früheren Eigenmittelregel (vor BGBl. I Nr. 184/2013), nicht übernommen. §§ 23e, 23f, 23g und 23i:
keine Treffer.

## Spannungen

### § 23e Abs 8 und 9 nennen dieselbe Spanne

**Art:** Wortlaut

**Wortlaut:** Abs 8 verlangt bei einer kombinierten Quote zwischen 3 vH und 5 vH die Stellungnahme der Europäischen Kommission nur,
wenn das Institut „kein Tochterunternehmen“ eines in einem anderen Mitgliedstaat niedergelassenen Mutterunternehmens ist. Abs 9 regelt
dieselbe Spanne ohne diese Einschränkung und verlangt die Stellungnahme der Kommission und des ESRB. Art. 133 Abs 11 der Richtlinie
2013/36/EU in der Fassung der Richtlinie (EU) 2019/878 sieht den zweiten Weg nur für Töchter vor.

**Rechtsprechung:** Keine.

**Modell:** `srbSchritt` ist bei Töchtern für Kommission und ESRB `ja`, sonst für den zweiten Weg `offen`.

## Befunde

Keine.

**Annahmen:** Quoten in Basispunkten, Beträge in Cent. „Bis zu 3 vH“ (Abs 7) schließt 300 ein; bei genau 300 ist nur der Weg des
Abs 7 sicher. „Über 5 vH“ (Abs 10) beginnt nach 500. „Zwischen 3 vH und 5 vH“ ist als über 300 bis einschließlich 500
gelesen (so Art. 133 Abs 11 der Richtlinie: über 3 bis 5). Bei § 23e Abs 9 Satz 2 ist der letzte Tag der zwei Monate `offen`.
Für bedeutende Institute kann die Europäische Zentralbank zuständig sein (§ 77d BWG).

## Nicht modelliert

* @nicht-modelliert p23e/abs8/satz2, p23e/abs8/satz3: Ob die FMA der Stellungnahme der Kommission folgt und die Begründung, wenn nicht.
* @nicht-modelliert p23/abs1, p23/abs2, p23/abs3: Unterrichtung zwischen FMA, Europäischer Zentralbank und Finanzmarktstabilitätsgremium.
* @nicht-modelliert p23e/abs1/satz2, p23e/abs1/satz3: Hinweis, Empfehlung und Begründungspflicht gegenüber dem Gremium.
* @nicht-modelliert p23e/abs2: Behördenzuständigkeit.
* @nicht-modelliert p23e/abs3: Verordnungsermächtigung.
* @nicht-modelliert p23e/abs4/satz2: unterschiedliche Anforderungen in der Verordnung.
* @nicht-modelliert p23e/abs5, p23e/abs5a: Abgrenzung und Überprüfung durch die FMA beim Erlass.
* @nicht-modelliert p23e/abs6: Inhalt und Zeitpunkt der Notifikation an den ESRB.
* @nicht-modelliert p23e/abs11: Veröffentlichung durch die FMA.
* @nicht-modelliert p23e/abs12/satz2: weitere Maßnahmen nach §§ 70 bis 70d im Ermessen der FMA.
* @nicht-modelliert p23e/abs13: Gestaltung der Verordnung bei Positionen in anderen Mitgliedstaaten.
* @nicht-modelliert p23e/abs14: Ersuchen der FMA an den ESRB.
* @nicht-modelliert p23f/abs1: Anerkennung im Ermessen der FMA durch Verordnung samt Anzeige.
* @nicht-modelliert p23f/abs2, p23f/abs3: Anzeige und Berücksichtigung durch die FMA.
* @nicht-modelliert p23f/abs5, p23f/abs6: Streit zwischen Behörden vor der EBA.
* @nicht-modelliert p23g/abs1, p23g/abs2, p23g/abs5, p23g/abs6, p23g/abs7: Empfehlung, Zuständigkeit, Überprüfung, Gutachten und Anerkennung durch die FMA.
* @nicht-modelliert p23g/abs3/satz2, p23g/abs3/satz3: Begründungspflicht und Ersuchen an den ESRB.
* @nicht-modelliert p23i/t1: Begründung und Veröffentlichung der Verordnungen durch FMA und Nationalbank.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23e bis 23g BWG, Anlage zu § 23e: Berechnung, Schwellen 3 und 5 vH, Anerkennung, nationale Maßnahmen | `bwg_srb_schwellen`, `bwg_srb_anerkennung`, `bwg_nationale_massnahmen`

namespace AustrianLawLean.BWG.Systemrisikopuffer

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-! ## Höhe -/

/-- § 23e Abs 4 Satz 1: Eine Anpassung muss in Schritten von 50 Basispunkten erfolgen.
    * @key p23e/abs4/satz1 -/
def srbSchrittZulaessig (alt neu : Nat) : Bool := (Nat.max alt neu - Nat.min alt neu) % 50 == 0

/-- Anlage zu § 23e Z 1: B_SR = r_T × E_T + Σ r_i × E_i, in Basispunkten mal Cent (durch 10000 ergibt Cent). -/
def srbBetrag (rGesamt eGesamt : Nat) (teile : List (Nat × Nat)) : Nat := rGesamt * eGesamt + (teile.map (fun p => p.1 * p.2)).sum

/-- § 23e Abs 1 Satz 1, Abs 3 und Abs 12 Satz 1: Unterliegt das Institut den Ausschüttungsbeschränkungen nach § 24, weil das
    harte Kernkapital (Cent) den Puffer nicht deckt? Wer von den §§ 22 bis 24d ausgenommen ist, unterliegt ihnen nicht.
    * @key p23e/abs1/satz1
    * @key p23e/abs12/satz1 -/
def beschraenktWegenSrb (investment : Bool) (u : Umfang) (kernkapital rGesamt eGesamt : Nat) (teile : List (Nat × Nat)) :
    Wertung :=
  unter investment u .puffer (Wertung.ofBool (decide (10000 * kernkapital < srbBetrag rGesamt eGesamt teile)))

/-! ## Schwellen des Verfahrens -/

/-- Die Schritte, die die FMA je nach Höhe der kombinierten Quote zu setzen hat. -/
inductive Schritt where
  /-- Abs 7: Anzeige an den ESRB einen Monat vor der Veröffentlichung. -/
  | esrbEinMonatVorher
  /-- Abs 8: Ersuchen um Stellungnahme der Europäischen Kommission. -/
  | kommissionStellungnahme
  /-- Abs 9: Ersuchen um Stellungnahme der Kommission und des ESRB. -/
  | kommissionUndEsrb
  /-- Abs 10: Zustimmung der Europäischen Kommission vor der Festsetzung. -/
  | kommissionZustimmung
  deriving DecidableEq, Repr

/-- § 23e Abs 7 bis 10: Ist der Schritt bei der neuen kombinierten Quote `neu` (Basispunkte) zu setzen? `erhoehung`: Neufestsetzung
    oder Erhöhung; `tochter`: Tochterunternehmen eines Mutterunternehmens in einem anderen Mitgliedstaat. Anerkannte Quoten
    anderer Mitgliedstaaten zählen in `neu` nicht mit (Abs 7 Satz 2, Abs 9 Satz 5, Abs 10 Satz 2).
    * @key p23e/abs7/satz1
    * @key p23e/abs7/satz2
    * @key p23e/abs8/satz1
    * @key p23e/abs9/satz1
    * @key p23e/abs9/satz5
    * @key p23e/abs10/satz1
    * @key p23e/abs10/satz2 -/
def srbSchritt (s : Schritt) (neu : Nat) (erhoehung tochter : Bool) : Wertung :=
  match s with
  | .esrbEinMonatVorher => Wertung.ofBool (decide (neu ≤ 300) && erhoehung)
  | .kommissionStellungnahme => Wertung.ofBool (decide (300 < neu) && decide (neu ≤ 500) && !tochter)
  | .kommissionUndEsrb =>
    if decide (300 < neu) && decide (neu ≤ 500) then (if tochter then .ja else .offen) else .nein
  | .kommissionZustimmung => Wertung.ofBool (decide (500 < neu))

/-- § 23e Abs 9 Satz 2 und 4: Darf die FMA bei 3 bis 5 vH erlassen? Bei anhängiger EBA-Sache nicht. Bei ablehnender
    Stellungnahme der Kommission nur mit Begründung (Satz 4). Sonst nach Ablauf von zwei Monaten ab Eingang der Notifikation.
    * @key p23e/abs9/satz2
    * @key p23e/abs9/satz3
    * @key p23e/abs9/satz4 -/
def srbErlassBeiStellungnahme (ebaAnhaengig ablehnend begruendet : Bool) (eingang heute : Datum) : Wertung :=
  if ebaAnhaengig then .nein
  else if ablehnend then Wertung.ofBool begruendet
  else if Datum.lt (Datum.plusMonate eingang 2) heute then .ja
  else if heute == Datum.plusMonate eingang 2 then .offen
  else .nein

/-- **Schwellen 3 und 5:** Genau 3 vH noch Anzeige an den ESRB, darüber Kommission, genau 5 vH noch ohne Zustimmung, erst darüber
    mit Zustimmung; Töchter haben den zweiten Weg sicher. Anpassung nur in 0,5-Schritten. -/
theorem bwg_srb_schwellen :
    srbSchritt .esrbEinMonatVorher 300 true false = .ja ∧ srbSchritt .esrbEinMonatVorher 300 false false = .nein ∧
    srbSchritt .esrbEinMonatVorher 301 true false = .nein ∧ srbSchritt .kommissionStellungnahme 300 true false = .nein ∧
    srbSchritt .kommissionStellungnahme 301 true false = .ja ∧ srbSchritt .kommissionStellungnahme 500 true false = .ja ∧
    srbSchritt .kommissionStellungnahme 501 true false = .nein ∧ srbSchritt .kommissionStellungnahme 400 true true = .nein ∧
    srbSchritt .kommissionUndEsrb 400 true true = .ja ∧ srbSchritt .kommissionUndEsrb 400 true false = .offen ∧
    srbSchritt .kommissionUndEsrb 300 true true = .nein ∧ srbSchritt .kommissionUndEsrb 501 true true = .nein ∧
    srbSchritt .kommissionZustimmung 500 true false = .nein ∧ srbSchritt .kommissionZustimmung 501 false false = .ja ∧
    srbSchrittZulaessig 100 150 = true ∧ srbSchrittZulaessig 150 100 = true ∧ srbSchrittZulaessig 100 175 = false ∧
    srbSchrittZulaessig 175 100 = false ∧ srbSchrittZulaessig 100 100 = true ∧ srbSchrittZulaessig 10 60 = true ∧
    srbSchritt .kommissionUndEsrb 301 true true = .ja ∧ srbSchritt .kommissionUndEsrb 500 true true = .ja := by
  decide

/-- **Fristen beim Erlass:** Zwei Monate ohne Ablehnung; der letzte Tag bleibt offen; eine EBA-Sache hält an. -/
theorem bwg_srb_erlass :
    srbErlassBeiStellungnahme false false false ⟨2027, 1, 10⟩ ⟨2027, 3, 11⟩ = .ja ∧
    srbErlassBeiStellungnahme false false false ⟨2027, 1, 10⟩ ⟨2027, 3, 10⟩ = .offen ∧
    srbErlassBeiStellungnahme false false false ⟨2027, 1, 10⟩ ⟨2027, 3, 9⟩ = .nein ∧
    srbErlassBeiStellungnahme true false false ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ = .nein ∧
    srbErlassBeiStellungnahme false true true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = .ja ∧
    srbErlassBeiStellungnahme false true false ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ = .nein := by
  decide +kernel

/-- **Formel:** Gesamtanteil und Teilgruppen werden addiert; das Kapital muss den Betrag genau decken. -/
theorem bwg_srb_formel :
    srbBetrag 100 1000 [(200, 500), (50, 100)] = 205000 ∧ srbBetrag 100 1000 [] = 100000 ∧
    beschraenktWegenSrb false .keine 21 100 1000 [(200, 500), (50, 100)] = .nein ∧
    beschraenktWegenSrb false .keine 20 100 1000 [(200, 500), (50, 100)] = .ja ∧
    beschraenktWegenSrb false .keine 1 10001 1 [] = .ja ∧
    beschraenktWegenSrb false .keine 10 100 1000 [] = .nein ∧ beschraenktWegenSrb false .keine 9 100 1000 [] = .ja ∧
    beschraenktWegenSrb false .ganz 0 100 1000 [] = .nein ∧ beschraenktWegenSrb true .keine 0 100 1000 [] = .offen := by
  decide

/-! ## Anerkennung -/

/-- § 23f Abs 4: Wie hoch ist der Systemrisikopuffer, wenn eine fremde Quote zur eigenen anerkannt wird? Verschiedene Risiken:
    Summe; dasselbe Risiko: nur die höhere; unklar: nur wenn beide Lesarten dasselbe ergeben.
    * @key p23f/abs4/satz1
    * @key p23f/abs4/satz2 -/
def srbMitAnerkennung (eigen fremd : Nat) : Wertung → Option Nat
  | .ja => some (Nat.max eigen fremd)
  | .nein => some (eigen + fremd)
  | .offen => if eigen = 0 ∨ fremd = 0 then some (eigen + fremd) else none

/-- **Anerkennung:** Dasselbe Risiko zählt einmal, verschiedene addieren sich. -/
theorem bwg_srb_anerkennung :
    srbMitAnerkennung 100 200 .ja = some 200 ∧ srbMitAnerkennung 100 200 .nein = some 300 ∧
    srbMitAnerkennung 100 200 .offen = none ∧ srbMitAnerkennung 0 200 .offen = some 200 ∧
    srbMitAnerkennung 100 0 .offen = some 100 := by
  decide

/-! ## Nationale Maßnahmen -/

/-- § 23g Abs 3 Satz 1: Verordnung mit nationalen Maßnahmen für höchstens 24 Monate.
    * @key p23g/abs3/satz1 -/
def massnahmenDauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 24)

/-- § 23g Abs 4: notwendige Voraussetzungen der Verordnung. Fehlt eine, `nein`; sind alle da, bleibt `offen`, weil die
    Verordnung im Ermessen liegt.
    * @key p23g/abs4/satz1
    * @key p23g/abs4/z1
    * @key p23g/abs4/z2
    * @key p23g/abs4/z3
    * @key p23g/abs4/z4 -/
def nationaleVerordnungZulaessig (nachweise notifikation keineRatsablehnungNachFrist bmfZustimmung : Bool) : Wertung :=
  if nachweise && notifikation && keineRatsablehnungNachFrist && bmfZustimmung then .offen else .nein

/-- § 23g Abs 8: Maßnahmen außerhalb des Verfahrens des Art. 458 Abs 3 bis 9 CRR: höchstens zwei Jahre, sechs Monate Vorlauf.
    * @key p23g/abs8 -/
def art458Abs10ZeitrahmenGewahrt (monate : Nat) (bekanntgabe wirksam : Datum) : Bool :=
  massnahmenDauerZulaessig monate && Datum.le (Datum.plusMonate bekanntgabe 6) wirksam

/-- **Nationale Maßnahmen:** 24 Monate ja, 25 nicht; ohne jede der vier Voraussetzungen `nein`, mit allen nur `offen`. -/
theorem bwg_nationale_massnahmen :
    massnahmenDauerZulaessig 24 = true ∧ massnahmenDauerZulaessig 25 = false ∧
    art458Abs10ZeitrahmenGewahrt 24 ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = true ∧ art458Abs10ZeitrahmenGewahrt 24 ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    art458Abs10ZeitrahmenGewahrt 25 ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = false ∧
    nationaleVerordnungZulaessig true true true true = .offen ∧ nationaleVerordnungZulaessig false true true true = .nein ∧
    nationaleVerordnungZulaessig true false true true = .nein ∧ nationaleVerordnungZulaessig true true false true = .nein ∧
    nationaleVerordnungZulaessig true true true false = .nein := by
  decide +kernel

end AustrianLawLean.BWG.Systemrisikopuffer
