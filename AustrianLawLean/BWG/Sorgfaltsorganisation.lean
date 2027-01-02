import AustrianLawLean.BWG.SorgfaltGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Sorgfalt der Geschäftsleiter, Risikoverfahren, Kontrollfunktionen, Eigenkapitalverfahren, Beschwerden, Schlüsselfunktionen (§§ 39, 39a, 39e, 39f BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 39 (`NOR40281360`), § 39a (`NOR40281361`), § 39e (`NOR40189840`), § 39f (`NOR40281401`).

Zitate:
* **§ 39 BWG:**
  * § 39 Abs 1 Satz 1: „Die Geschäftsleiter eines Kreditinstitutes oder eines gemäß § 30 Abs. 6 verantwortlichen Unternehmens haben bei ihrer Geschäftsführung die Sorgfalt eines ordentlichen und gewissenhaften Geschäftsleiters im Sinne des § 84 Abs. 1 AktG anzuwenden.“
  * § 39 Abs 1 Satz 2: „Dabei haben sie sich insbesondere über die bankgeschäftlichen und bankbetrieblichen Risiken zu informieren, diese durch angemessene Strategien und Verfahren zu steuern, zu überwachen und zu begrenzen sowie über Pläne und Verfahren gemäß § 39a zu verfügen.“
  * § 39 Abs 1 Satz 3: „Weiters haben sie auf die Gesamtertragslage des Kreditinstitutes Bedacht zu nehmen.“
  * § 39 Abs 2 Satz 1: „Die Kreditinstitute und die gemäß § 30 Abs. 6 verantwortlichen Unternehmen haben für die Erfassung, Beurteilung, Steuerung, Begrenzung und Überwachung der bankgeschäftlichen und bankbetrieblichen Risiken, darunter auch“
  * § 39 Abs 2 Z 1: „jener Risiken, die sich aus ihrem makroökonomischen Umfeld unter Berücksichtigung der Phase des jeweiligen Geschäftszyklus ergeben,“
  * § 39 Abs 2 Z 2: „des Risikos von Geldwäscherei und Terrorismusfinanzierung,“
  * § 39 Abs 2 Z 3: „des Risikos ihrer Vergütungspolitik und -praktiken,“
  * § 39 Abs 2 Z 4: „der kurz-, mittel- und langfristigen ESG-Risiken und,“
  * § 39 Abs 2 Z 5: „unter Berücksichtigung der in Art. 7a der Verordnung (EU) Nr. 648/2012 festgelegten Bedingungen, des Konzentrationsrisikos, das aus Risikopositionen gegenüber zentralen Gegenparteien erwächst,“
  * § 39 Abs 2 Schlussteil Satz 1: „über Verwaltungs-, Rechnungs- und Kontrollverfahren zu verfügen, die der Art, dem Umfang und der Komplexität der betriebenen Bankgeschäfte angemessen sind.“
  * § 39 Abs 2 Schlussteil Satz 2: „Die Verwaltungs-, Rechnungs- und Kontrollverfahren haben weitest gehend auch bankgeschäftliche und bankbetriebliche Risiken, die sich möglicherweise ergeben können, zu erfassen, darunter Risiken aus der Vergütungspolitik und den Vergütungspraktiken, kurz-, mittel- und langfristige ESG-Risiken sowie, unter Berücksichtigung der in Art. 7a der Verordnung (EU) Nr. 648/2012 festgelegten Bedingungen, das Konzentrationsrisiko, das aus Risikopositionen gegenüber zentralen Gegenparteien erwachsen kann.“
  * § 39 Abs 2 Schlussteil Satz 3: „Die Organisationsstruktur sowie die Verwaltungs-, Rechnungs- und Kontrollverfahren sind schriftlich und in nachvollziehbarer Weise zu dokumentieren.“
  * § 39 Abs 2 Schlussteil Satz 4: „Soweit Netzwerk- und Informationssysteme verwendet werden, sind diese insbesondere gemäß den Anforderungen der Verordnung (EU) 2022/2554 einzurichten und zu verwalten.“
  * § 39 Abs 2 Schlussteil Satz 5: „Die Organisationsstruktur hat durch dem Geschäftsbetrieb angemessene aufbau- und ablauforganisatorische Abgrenzungen Interessen- und Kompetenzkonflikte zu vermeiden.“
  * § 39 Abs 2 Schlussteil Satz 6: „Die Geschäftsleitung des Kreditinstituts und des gemäß § 30 Abs. 6 verantwortlichen Unternehmens haben die gemäß Abs. 1 und 2 einzurichtenden Verwaltungs-, Rechnungs- und Kontrollverfahren für die Erfassung, Beurteilung, Steuerung, Begrenzung und Überwachung der bankgeschäftlichen und bankbetrieblichen Risiken zu genehmigen und zumindest alle zwei Jahre zu überprüfen.“
  * § 39 Abs 2 Schlussteil Satz 7: „Die Zweckmäßigkeit dieser Verfahren und deren Anwendung ist von der internen Revision mindestens einmal jährlich zu prüfen.“
  * § 39 Abs 2a Satz 1: „Kreditinstitute können sich für die Entwicklung und laufende Wartung von Rating-Verfahren gemeinsamer Risikoklassifizierungseinrichtungen als Dienstleister bedienen, wenn sie dies der FMA zuvor angezeigt haben.“
  * § 39 Abs 2a Satz 2: „Die Überlassung aller für die Erfassung und Beurteilung von Risiken erforderlichen Informationen durch die teilnehmenden Kreditinstitute an die gemeinsame Risikoklassifizierungseinrichtung ist zu dem ausschließlichen Zweck zulässig, durch Verarbeitung dieser Daten Verfahren zur Risikobeurteilung und Risikobegrenzung zu entwickeln und laufend zu warten und diese Verfahren den teilnehmenden Kreditinstituten zur Verfügung zu stellen; die Übermittlung von personenbezogenen Daten durch die Risikoklassifizierungseinrichtung ist nur an das Kreditinstitut zulässig, das die zu Grunde liegenden Schuldnerdaten eingemeldet hat.“
  * § 39 Abs 2a Satz 3: „Die gemeinsame Risikoklassifizierungseinrichtung, ihre Organe, Bediensteten und sonst für sie tätigen Personen unterliegen dem Bankgeheimnis gemäß § 38.“
  * § 39 Abs 2a Satz 4: „Die FMA hat in Bezug auf die gemeinsame Risikoklassifizierungseinrichtung alle in § 70 Abs. 1 genannten Auskunfts-, Vorlage- und Prüfungsbefugnisse; § 71 ist anzuwenden.“
  * § 39 Abs 2b Satz 1: „Die Verfahren gemäß Abs. 2 haben insbesondere zu berücksichtigen:“
  * § 39 Abs 2b Z 1: „das Kreditrisiko und Gegenparteiausfallrisiko,“
  * § 39 Abs 2b Z 2: „das Konzentrationsrisiko,“
  * § 39 Abs 2b Z 3: „das Marktrisiko,“
  * § 39 Abs 2b Z 4: „das Risiko einer übermäßigen Verschuldung,“
  * § 39 Abs 2b Z 5: „das operationelle Risiko,“
  * § 39 Abs 2b Z 6: „das Verbriefungsrisiko,“
  * § 39 Abs 2b Z 7: „das Liquiditätsrisiko,“
  * § 39 Abs 2b Z 8: „das Zinsrisiko hinsichtlich sämtlicher Geschäfte, die nicht bereits unter Z 3 erfasst werden,“
  * § 39 Abs 2b Z 9: „das Restrisiko aus kreditrisikomindernden Techniken,“
  * § 39 Abs 2b Z 10: „der Belegenheitsort der Risikopositionen eines Kreditinstituts,“
  * § 39 Abs 2b Z 11: „das Risiko von Geldwäscherei und Terrorismusfinanzierung,“
  * § 39 Abs 2b Z 12: „das Risiko, das sich aus dem Geschäftsmodell eines Institutes ergibt unter Berücksichtigung der Auswirkungen von Diversifizierungsstrategien,“
  * § 39 Abs 2b Z 12a: „ESG-Risiken,“
  * § 39 Abs 2b Z 13: „die Ergebnisse von Stresstests bei Instituten, die interne Ansätze verwenden, und“
  * § 39 Abs 2b Z 14: „die Regelungen zur Unternehmensprüfung und –kontrolle von Kreditinstituten und den gemäß § 30 Abs. 6 verantwortlichen Unternehmen, ihre Unternehmenskultur und die Fähigkeit des Leitungsorgans zur Erfüllung ihrer Pflichten.“
  * § 39 Abs 2ba Satz 1: „Bei der Prüfung des Kreditrisikos haben Kreditinstitute die Angemessenheit der zur Erfassung von Kreditrisiken angewandten Ansätze unter Berücksichtigung der Art, des Umfangs und der Komplexität der von ihnen getätigten Geschäfte zu beurteilen.“
  * § 39 Abs 2ba Satz 2: „Kreditinstitute von erheblicher Bedeutung gemäß § 5 Abs. 4 haben sich darum zu bemühen, interne Kapazitäten für die Kreditrisikobewertung zu entwickeln und zur Berechnung der Eigenmittelanforderungen für das Kreditrisiko verstärkt den internen Ansatz zu verwenden, wenn ihre Risikopositionen in absoluten Zahlen bedeutend sind und sie gleichzeitig eine große Zahl bedeutender Gegenparteien haben.“
  * § 39 Abs 2ba Satz 3: „Kreditinstitute haben sich unter Berücksichtigung ihrer Größe, ihrer internen Organisation sowie der Art, des Umfangs und der Komplexität ihrer Tätigkeiten darum zu bemühen, interne Kapazitäten für die Marktrisikobewertung zu entwickeln und verstärkt interne Modelle zur Berechnung der Eigenmittelanforderungen für Portfolios von Handelsbuchpositionen zusammen mit internen Modellen zur Berechnung der Eigenmittelanforderungen für das Ausfallrisiko zu verwenden, wenn ihre Risikopositionen mit Ausfallrisiko absolut gesehen bedeutend sind und sie eine große Zahl bedeutender Positionen in gehandelten Schuldtiteln oder Aktieninstrumenten verschiedener Emittenten halten.“
  * § 39 Abs 2ba Satz 4: „Die Erfüllung der Kriterien gemäß Teil 3 Titel I Kapitel 3 Abschnitt 1 und Titel IV Kapitel 1b der Verordnung (EU) Nr. 575/2013 bleibt durch diesen Absatz unberührt.“
  * § 39 Abs 2c Satz 1: „Bei neuartigen Geschäften, über deren Risikogehalt keine Erfahrungswerte vorliegen, ist insbesondere auf die Sicherheit der dem Kreditinstitut anvertrauten fremden Gelder und die Erhaltung der Eigenmittel Bedacht zu nehmen.“
  * § 39 Abs 2c Satz 2: „Die Verfahren gemäß Abs. 2 haben die weitest mögliche Erfassung und Beurteilung der sich aus neuartigen Geschäften ergebenden Risiken sowie von Konzentrationsrisiken sicher zu stellen.“
  * § 39 Abs 2d Satz 1: „Kreditinstitute haben interne Systeme einzuführen oder die standardisierte oder vereinfachte standardisierte Methode anzuwenden, um Risiken, die sich aus möglichen Zinsänderungen oder Änderungen bei Kreditspreads bei Geschäften des Bankbuchs ergeben und sich sowohl auf den wirtschaftlichen Wert des Eigenkapitals als auch auf die Nettozinserträge bei Geschäften des Bankbuchs auswirken, zu ermitteln, zu bewerten, zu steuern und einzudämmen.“
  * § 39 Abs 2d Satz 2: „Kleine und nicht komplexe Kreditinstitute im Sinne von Art. 4 Abs. 1 Nr. 145 der Verordnung (EU) Nr. 575/2013 können zur Ermittlung des Zinsänderungsrisikos bei Geschäften des Bankbuchs die vereinfachte standardisierte Methode anwenden, wenn sich diese Methode zur ordnungsgemäßen Erfassung, Steuerung und Begrenzung des Zinsänderungsrisikos im Bankbuch eignet.“
  * § 39 Abs 2d Satz 3: „Die FMA hat die Verwendung der standardisierten Methode zur Ermittlung des Zinsänderungsrisikos vorzuschreiben, wenn die von einem Kreditinstitut eingeführten internen Systeme oder die vereinfachte standardisierte Methode zur Beurteilung des Zinsänderungsrisikos nicht geeignet sind;“
  * § 39 Abs 3 Satz 1: „Kreditinstitute haben“
  * § 39 Abs 3 Z 1: „dafür zu sorgen, ihren Zahlungsverpflichtungen jederzeit nachkommen zu können;“
  * § 39 Abs 3 Z 2: „eine unternehmensspezifische, den bankwirtschaftlichen Erfahrungssätzen entsprechende Finanz- und Liquiditätsplanung einzurichten,“
  * § 39 Abs 3 Z 3: „durch die dauernde Haltung ausreichender flüssiger Mittel für den Ausgleich künftiger Ungleichgewichte der Zahlungseingänge und Zahlungsausgänge ausreichend vorzusorgen,“
  * § 39 Abs 3 Z 4: „über Regelungen zur Überwachung und Kontrolle des Zinsrisikos sämtlicher Geschäfte zu verfügen,“
  * § 39 Abs 3 Z 5: „entsprechend der Fälligkeitsstruktur ihrer Forderungen und Verbindlichkeiten insbesondere die Zinsanpassungs- und Kündigungsmöglichkeiten so zu gestalten, dass auf mögliche Veränderungen der Marktverhältnisse Bedacht genommen wird, und“
  * § 39 Abs 3 Z 6: „über Unterlagen zu verfügen, anhand derer sich die finanzielle Lage des Kreditinstitutes jederzeit mit hinreichender Genauigkeit rechnerisch bestimmen lässt; diese Unterlagen sind versehen mit entsprechenden Kommentierungen auf Verlangen der FMA vorzulegen.“
  * § 39 Abs 4 Satz 1: „Die FMA hat Mindestanforderungen zum Zwecke der ordnungsgemäßen Erfassung, Steuerung, Überwachung und Begrenzung der Risikoarten gemäß Abs. 2b durch Verordnung festzulegen.“
  * § 39 Abs 4 Satz 2: „Die Verordnung hat hinsichtlich:“
  * § 39 Abs 4 Z 1: „des Kreditrisikos und des Gegenparteiausfallrisikos Art. 79 Richtlinie 2013/36/EU,“
  * § 39 Abs 4 Z 2: „des Konzentrationsrisikos Art. 81 der Richtlinie 2013/36/EU,“
  * § 39 Abs 4 Z 3: „des Marktrisikos Art. 83 der Richtlinie 2013/36/EU,“
  * § 39 Abs 4 Z 4: „des Risikos einer übermäßigen Verschuldung Art. 87 der Richtlinie 2013/36/EU,“
  * § 39 Abs 4 Z 5: „des operationellen Risikos Art. 85 der Richtlinie 2013/36/EU,“
  * § 39 Abs 4 Z 6: „des Verbriefungsrisikos Art. 82 der Richtlinie 2013/36/EU),“
  * § 39 Abs 4 Z 7: „des Liquiditätsrisikos Art. 86 der Richtlinie 2013/36/EU unter Berücksichtigung der Kriterien des § 39 Abs. 3,“
  * § 39 Abs 4 Z 8: „der ESG-Risiken Art. 87a der Richtlinie 2013/36/EU,“
  * § 39 Abs 4 Z 9: „des Restrisikos aus kreditrisikomindernden Techniken Art. 80 der Richtlinie 2013/36/EU“
  * § 39 Abs 4 Schlussteil Satz 1: „zu entsprechen.“
  * § 39 Abs 4 Schlussteil Satz 2: „Hinsichtlich jener Aspekte dieser Verordnung, die von den genannten Bestimmungen abweichen oder zusätzliche Anforderungen festlegen, ist die Zustimmung des Bundesministers für Finanzen einzuholen.“
  * § 39 Abs 5 Satz 1: „In Kreditinstituten jedweder Rechtsform, die von erheblicher Bedeutung im Sinne des § 5 Abs. 4 sind, ist eine vom operativen Geschäft unabhängige Risikomanagementabteilung mit direktem Zugang zu den Geschäftsleitern einzurichten, deren Kompetenzen und Ressourcen die Erfüllung folgender Aufgaben sicherstellen:“
  * § 39 Abs 5 Z 1: „Erkennung und Messung der Ausprägung von Risiken gemäß Abs. 2b,“
  * § 39 Abs 5 Z 2: „Meldung von Risiken gemäß Abs. 2b und der Risikolage an die Geschäftsleiter,“
  * § 39 Abs 5 Z 3: „Beteiligung an der Ausarbeitung der Risikostrategie des Kreditinstituts und allen wesentlichen Entscheidungen zum Risikomanagement,“
  * § 39 Abs 5 Z 4: „vollständiger Überblick über die Ausprägung der vorhandenen Risikoarten und die Risikolage des Kreditinstituts.“
  * § 39 Abs 5 Schlussteil: „Es ist sicherzustellen, dass die Risikomanagementabteilung im Bedarfsfall dem Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan unabhängig von der Geschäftsleitung und dem übrigen höheren Management des Kreditinstituts unmittelbar Bericht erstatten kann.“
  * § 39 Abs 5a Satz 1: „Mit der Leitung der Risikomanagementabteilung gemäß Abs. 5 ist eine Führungskraft zu betrauen, die eigens für diese Funktion zuständig ist.“
  * § 39 Abs 5a Satz 2: „Der Leiter der Risikomanagementabteilung hat die Anforderungen des § 5 Abs. 1 Z 6 und 7 zu erfüllen und für die Ausübung dieser Funktion fachlich geeignet zu sein und über die erforderliche Erfahrung zu verfügen.“
  * § 39 Abs 5a Satz 3: „Die FMA kann auf Antrag eines Kreditinstituts bewilligen, dass eine andere Führungskraft des Kreditinstituts diese Funktion wahrnimmt, wenn“
  * § 39 Abs 5a Z 1: „Art, Umfang und Komplexität der Geschäfte des Kreditinstituts es nicht rechtfertigen würden, ausschließlich für die Leitung der Risikomanagementabteilung eine Person zu benennen,“
  * § 39 Abs 5a Z 2: „kein Interessenkonflikt besteht,“
  * § 39 Abs 5a Z 3: „diese andere Führungskraft auch die Anforderungen des § 5 Abs. 1 Z 6 und 7 erfüllt sowie für die Ausübung der Leitung der Risikomanagementabteilung fachlich geeignet ist und über die erforderliche Erfahrung verfügt und“
  * § 39 Abs 5a Z 4: „diese andere Führungskraft über genügend Zeit verfügt, die Leitung der Risikomanagementabteilung neben ihren sonstigen Führungsaufgaben ordnungsgemäß auszuführen.“
  * § 39 Abs 5a Schlussteil: „Der Leiter der Risikomanagementabteilung kann seines Amtes nicht ohne die vorherige Zustimmung des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans enthoben werden.“
  * § 39 Abs 6 Satz 1: „Kreditinstitute haben folgende organisatorische Anforderungen zu erfüllen:“
  * § 39 Abs 6 Z 1: „Sie haben unter Berücksichtigung der Art, des Umfangs und der Komplexität ihrer Geschäftstätigkeit angemessene Grundsätze und Verfahren schriftlich festzulegen, regelmäßig zu aktualisieren und laufend einzuhalten, die darauf ausgelegt sind, Risiken einer etwaigen Missachtung der in § 69 Abs. 1 aufgelisteten Vorschriften durch ihre Geschäftsleitung, ihre Aufsichtsratsmitglieder und ihre Mitarbeiter sowie die damit verbundenen Risiken aufzudecken und diese Risiken auf ein Mindestmaß zu beschränken.“
  * § 39 Abs 6 Z 2 Satz 1: „Kreditinstitute von erheblicher Bedeutung gemäß § 5 Abs. 4 haben eine dauerhafte, wirksame und unabhängig arbeitende Compliance-Funktion mit direktem Zugang zur Geschäftsleitung einzurichten, die die ständige Überwachung und regelmäßige Bewertung der Angemessenheit und Wirksamkeit der Grundsätze und Verfahren gemäß Z 1, sowie der Maßnahmen, die zur Behebung etwaiger Mängel unternommen wurden, sowie die diesbezügliche Beratung der Geschäftsleitung zur Aufgabe hat.“
  * § 39 Abs 6 Z 2 Satz 2: „Es ist sicherzustellen, dass die Compliance-Funktion im Bedarfsfall dem Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan unabhängig von der Geschäftsleitung und dem übrigen höheren Management des Kreditinstituts unmittelbar Bericht erstatten kann.“
  * § 39 Abs 6 Z 3 Satz 1: „Mit der Leitung der Compliance-Funktion gemäß Z 2 ist eine Führungskraft zu betrauen, die eigens für diese Funktion zuständig ist.“
  * § 39 Abs 6 Z 3 Satz 2: „Der Leiter der Compliance-Funktion hat die Anforderungen des § 5 Abs. 1 Z 6 und 7 zu erfüllen und für die Ausübung dieser Funktion fachlich geeignet zu sein und über die erforderliche Erfahrung zu verfügen.“
  * § 39 Abs 6 Z 3 Satz 3: „Die FMA kann auf Antrag eines Kreditinstituts bewilligen, dass eine andere Führungskraft des Kreditinstituts diese Funktion wahrnimmt, wenn“
  * § 39 Abs 6 Z 3 lit a: „Art, Umfang und Komplexität der Geschäfte des Kreditinstituts es nicht rechtfertigen würden, ausschließlich für die Leitung der Compliance-Funktion eine Person zu benennen,“
  * § 39 Abs 6 Z 3 lit b: „kein Interessenkonflikt besteht,“
  * § 39 Abs 6 Z 3 lit c: „diese andere Führungskraft auch die Anforderungen des § 5 Abs. 1 Z 6 und 7 erfüllt sowie für die Ausübung der Leitung der Compliance-Funktion fachlich geeignet ist und über die erforderliche Erfahrung verfügt und“
  * § 39 Abs 6 Z 3 lit d: „diese andere Führungskraft über genügend Zeit verfügt, die Leitung der Compliance-Funktion neben ihren sonstigen Führungsaufgaben ordnungsgemäß auszuführen.“
  * § 39 Abs 6 Z 3 Schlussteil: „Der Leiter der Compliance-Funktion kann seines Amtes nicht ohne die vorherige Zustimmung des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans enthoben werden.“
  * § 39 Abs 7 Satz 1: „Kreditinstitute haben spezifische Pläne mit quantifizierbaren Zielen und Verfahren zu entwickeln, um die finanziellen Risiken zu überwachen und zu steuern, die sich kurz-, mittel- und langfristig aus ESG-Faktoren ergeben.“
  * § 39 Abs 7 Satz 2: „Dabei sind insbesondere auch jene Risiken zu erfassen, die sich aus dem Anpassungsprozess und den Trends bei der Transformation im Zusammenhang mit den einschlägigen regulatorischen Zielen und Rechtsakten der Union und der Mitgliedstaaten in Bezug auf ESG-Faktoren, insbesondere dem Ziel der Erreichung der Klimaneutralität, sowie, soweit diese auf international tätige Kreditinstitute anwendbar sind, im Zusammenhang mit den rechtlichen und regulatorischen Zielen von Drittländern ergeben.“
  * § 39 Abs 7 Satz 3: „Bei der Festlegung der in die Pläne aufzunehmenden quantifizierbaren Ziele und Verfahren zur Bewältigung der ESG-Risiken sind die jeweils aktuellen Berichte des Europäischen Wissenschaftlichen Beirats für Klimawandel und die von ihm vorgeschriebenen Maßnahmen zu berücksichtigen, insbesondere in Bezug auf die Erreichung der Klimaziele der Europäischen Union.“
  * § 39 Abs 7 Satz 4: „Falls das Kreditinstitut auch den Pflichten zur Nachhaltigkeitsberichterstattung gemäß UGB unterliegt, so sind die Pläne gemäß diesem Absatz mit den Plänen gemäß den §§ 243b und 267a UGB in Einklang zu bringen; dabei haben die Pläne nach diesem Absatz insbesondere Maßnahmen im Hinblick auf das Geschäftsmodell und die Strategie des Kreditinstituts zu beinhalten, die mit den Plänen gemäß den §§ 243b und 267a UGB konsistent sind.“
  * § 39 Abs 7 Satz 5: „Die Geschäftsleitung des Kreditinstituts hat diese Pläne zu genehmigen und deren Umsetzung zu überwachen.“
  * § 39 Abs 8 Satz 1: „Abweichend von Abs. 7 haben kleine und nicht komplexe Kreditinstitute lediglich grundlegende Pläne und Verfahren zur Überwachung und Steuerung der sich kurz-, mittel- und langfristig aus ESG-Faktoren ergebenden finanziellen Risiken zu erstellen, die sich an der Art, dem Umfang und der Komplexität der betriebenen Bankgeschäfte sowie der Größe und dem Risikoprofil des Kreditinstitutes zu orientieren haben.“
  * § 39 Abs 8 Satz 2: „Die Pläne sind mit etwaigen Nachhaltigkeitsberichterstattungspflichten gemäß den §§ 243b und 267a UGB in Einklang zu bringen, soweit diese anwendbar sind.“
  * § 39 Abs 8 Satz 3: „Die Geschäftsleitung des Kreditinstituts hat diese Pläne zu genehmigen und deren Umsetzung zu überwachen.“
  * § 39 Abs 9: „Kreditinstitute haben konkrete Pläne und quantifizierbare Ziele gemäß den in Art. 7a der Verordnung (EU) Nr. 648/2012 festgelegten Vorgaben zu entwickeln, um das Konzentrationsrisiko zu überwachen und zu steuern, welches aus Risikopositionen gegenüber zentralen Gegenparteien erwächst, die Dienstleistungen anbieten, die für die Union oder mindestens einen ihrer Mitgliedstaaten von wesentlicher Systemrelevanz sind.“
  * § 39 Abs 10: „Kreditinstitute und Dritte, die im Zusammenhang mit Stresstests in beratender Funktion für Kreditinstitute tätig sind, haben Tätigkeiten zu unterlassen, die einen Stresstest beeinträchtigen können, etwa Benchmarking, Informationsaustausch untereinander, Vereinbarungen über gemeinsames Verhalten oder Optimierung ihrer im Rahmen von Stresstests übermittelten Informationen.“
* **§ 39a BWG:**
  * § 39a Abs 1 Satz 1: „Die Kreditinstitute haben über wirksame Pläne und Verfahren zu verfügen, um die Höhe, die Zusammensetzung und die Verteilung des Kapitals, welches zur quantitativen und qualitativen Absicherung aller wesentlichen bankgeschäftlichen und bankbetrieblichen Risiken zur Verfügung steht, regelmäßig zu ermitteln und Kapital im erforderlichen Ausmaß zu halten.“
  * § 39a Abs 1 Satz 2: „Dabei haben die Kreditinstitute bei der Abdeckung von ESG-Risiken ausdrücklich die kurz-, mittel- und langfristige Sicht zu berücksichtigen.“
  * § 39a Abs 1 Satz 3: „Die Pläne und Verfahren haben sich an der Art, dem Umfang und der Komplexität der betriebenen Bankgeschäfte zu orientieren.“
  * § 39a Abs 2: „Die Kreditinstitute haben die Zweckmäßigkeit und Anwendung der Strategien und Verfahren gemäß Abs. 1 in regelmäßigen Abständen, jedenfalls aber jährlich umfassend zu überprüfen und gegebenenfalls anzupassen.“
  * § 39a Abs 3: „Das gemäß § 30 Abs. 6 verantwortliche Unternehmen hat der Verpflichtung gemäß Abs. 1 auf Grundlage der konsolidierten Finanzlage der Kreditinstitutsgruppe unter Beachtung der in Teil 1 Titel II Kapitel 2 Abschnitte 2 und 3 der Verordnung (EU) Nr. 575/2013 festgelegten Vorgaben nachzukommen.“
  * § 39a Abs 4: „Kreditinstitute, die ein Mutterunternehmen im Inland oder ein Tochterunternehmen haben, müssen Abs. 1 und 2 nicht auf Einzelbasis anwenden, es sei denn, Art. 19 der Verordnung (EU) Nr. 575/2013 wird angewendet.“
  * § 39a Abs 5: „Abweichend von Abs. 3 und 4 haben nachgeordnete Kreditinstitute Abs. 1 und 2 ausschließlich auf teilkonsolidierter Ebene nachzukommen, wenn diese als Tochterunternehmen Kredit- oder Finanzinstitute oder Vermögensverwaltungsgesellschaften im Sinne von Art. 2 Nummer 5 der Richtlinie 2002/87/EG mit Sitz in einem Drittland haben.“
* **§ 39e BWG:**
  * § 39e: „Die Kredit- und Finanzinstitute haben transparente und angemessene Verfahren zur Bearbeitung von Beschwerden ihrer Kunden und Geschäftspartner einzurichten, um wiederholt auftretende sowie potentielle rechtliche und operationelle Risiken feststellen, analysieren und beheben zu können.“
* **§ 39f BWG:**
  * § 39f Abs 1: „Soweit bei Kreditinstituten zusätzlich zu den Leitern interner Kontrollfunktionen gemäß § 39 Abs. 5 bis 6 und § 42 Abs. 1 weitere Inhaber von Schlüsselfunktionen benannt sind, so haben diese ebenfalls die Anforderungen des § 5 Abs. 1 Z 6 und 7 zu erfüllen, für die Ausübung ihrer jeweiligen Funktion fachlich geeignet zu sein und die dafür erforderliche Erfahrung zu besitzen.“
  * § 39f Abs 2 Satz 1: „Kreditinstitute haben die Einhaltung der Anforderungen gemäß Abs. 1, § 39 Abs. 5 bis 6 und § 42 Abs. 1 zu prüfen, bevor Inhaber von Schlüsselfunktionen ihre Funktion übernehmen; darüber hinaus haben sie die Einhaltung der Anforderungen gemäß Abs. 1, § 39 Abs. 5 bis 6 und § 42 Abs. 1 in regelmäßigen Abständen zu prüfen.“
  * § 39f Abs 2 Satz 2: „Sobald neue Tatsachen oder andere Umstände, die die Eignung der Inhaber von Schlüsselfunktionen beeinträchtigen könnten, bekannt werden, haben die Kreditinstitute die Eignung der betreffenden Inhaber von Schlüsselfunktionen neuerlich zu beurteilen.“
  * § 39f Abs 3 Satz 1: „Ergibt die Prüfung gemäß Abs. 2, dass ein Inhaber einer Schlüsselfunktion oder ein zukünftiger Inhaber einer Schlüsselfunktion die Anforderungen gemäß Abs. 1, § 39 Abs. 5 bis 6 oder § 42 Abs. 1 nicht erfüllt, so hat das Kreditinstitut“
  * § 39f Abs 3 Z 1: „sicherzustellen, dass die betroffene Person die in Betracht gezogene Schlüsselfunktion nicht übernimmt, falls die Prüfung abgeschlossen wird, bevor der zukünftige Inhaber der Schlüsselfunktion diese Funktion übernimmt,“
  * § 39f Abs 3 Z 2: „diesen Inhaber einer Schlüsselfunktion rechtzeitig abzuberufen oder“
  * § 39f Abs 3 Z 3: „rechtzeitig zusätzliche Maßnahmen zu treffen, die erforderlich sind, um zu gewährleisten, dass die betroffene Person die Anforderungen an Inhaber einer Schlüsselfunktion gemäß Abs. 1, § 39 Abs. 5 bis 6 oder § 42 Abs. 1 besitzt oder erwirbt.“
  * § 39f Abs 4: „Kreditinstitute haben sicherzustellen, dass Informationen über die Eignung der Inhaber von Schlüsselfunktionen stets aktuell sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze; Justiz, VwGH, VfGH): „BWG §39“, „§39a“, „§39e“, „§39f“ und „BWG 1993 §…“. Die Volltextsuche ist nicht gemacht.
* **VwGH Ra 2020/02/0276:** § 39 ist die »unmittelbare schadensrechtliche Grundnorm für allfällige Schadenersatzansprüche des Kreditinstitutes gegen seinen Geschäftsleiter«; eine alleinige verwaltungsstrafrechtliche Verantwortlichkeit der Geschäftsleiter enthält die Bestimmung nicht (Haftung und Strafe nicht modelliert).
* **VwGH Ro 2020/04/0037:** aus § 39 Abs 2 und anderen Pflichten ergibt sich ein berechtigtes Interesse der Bankinstitute an der Bankenwarnliste (Datenschutz, nicht modelliert).

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Die Frist „alle zwei Jahre“ beziehungsweise „jährlich“ ist gerechnet als höchstens zwei beziehungsweise ein Jahr zwischen zwei Prüfungen (dann erfüllt); liegt ein ganzes Kalenderjahr zu viel dazwischen, ist sie verletzt; dazwischen `offen`. „Von erheblicher Bedeutung“ (§ 5 Abs 4) ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10004827/p39/abs2/satz1, 10004827/p39/abs2/z1, 10004827/p39/abs2/z2, 10004827/p39/abs2/z3, 10004827/p39/abs2/z4, 10004827/p39/abs2/z5, 10004827/p39/abs2/s1/satz1, 10004827/p39/abs2/s1/satz2, 10004827/p39/abs2/s1/satz3, 10004827/p39/abs2/s1/satz4, 10004827/p39/abs2/s1/satz5: Anforderungen an die Verwaltungs-, Rechnungs- und Kontrollverfahren ohne Maßstab für den Einzelfall.
* @nicht-modelliert 10004827/p39/abs2a/satz3, 10004827/p39/abs2a/satz4: Bankgeheimnis und FMA-Befugnisse für die Risikoklassifizierungseinrichtung.
* @nicht-modelliert 10004827/p39/abs2b/satz1, 10004827/p39/abs2b/z1, 10004827/p39/abs2b/z2, 10004827/p39/abs2b/z3, 10004827/p39/abs2b/z4, 10004827/p39/abs2b/z5, 10004827/p39/abs2b/z6, 10004827/p39/abs2b/z7, 10004827/p39/abs2b/z8, 10004827/p39/abs2b/z9, 10004827/p39/abs2b/z10, 10004827/p39/abs2b/z11, 10004827/p39/abs2b/z12, 10004827/p39/abs2b/z12a, 10004827/p39/abs2b/z13, 10004827/p39/abs2b/z14: Risikoarten, die die Verfahren berücksichtigen müssen; Aufzählung ohne Maßstab.
* @nicht-modelliert 10004827/p39/abs2ba/satz1, 10004827/p39/abs2ba/satz2, 10004827/p39/abs2ba/satz3, 10004827/p39/abs2ba/satz4, 10004827/p39/abs2c/satz1, 10004827/p39/abs2c/satz2, 10004827/p39/abs2d/satz1, 10004827/p39/abs2d/satz3: Methodenvorgaben und Bemühenspflichten; Vorschreibung durch die FMA.
* @nicht-modelliert 10004827/p39/abs3/satz1, 10004827/p39/abs3/z1, 10004827/p39/abs3/z2, 10004827/p39/abs3/z3, 10004827/p39/abs3/z4, 10004827/p39/abs3/z5, 10004827/p39/abs3/z6, 10004827/p39/abs4/satz1, 10004827/p39/abs4/satz2, 10004827/p39/abs4/z1, 10004827/p39/abs4/z2, 10004827/p39/abs4/z3, 10004827/p39/abs4/z4, 10004827/p39/abs4/z5, 10004827/p39/abs4/z6, 10004827/p39/abs4/z7, 10004827/p39/abs4/z8, 10004827/p39/abs4/z9, 10004827/p39/abs4/s1/satz1, 10004827/p39/abs4/s1/satz2: Liquiditätspflichten und Verordnungsermächtigung der FMA ohne Maßstab für den Einzelfall.
* @nicht-modelliert 10004827/p39/abs5/z1, 10004827/p39/abs5/z2, 10004827/p39/abs5/z3, 10004827/p39/abs5/z4, 10004827/p39/abs5/s1, 10004827/p39/abs6/satz1, 10004827/p39/abs6/z1, 10004827/p39/abs6/z2/satz2, 10004827/p39/abs7/satz2, 10004827/p39/abs7/satz3, 10004827/p39/abs7/satz4, 10004827/p39/abs7/satz5, 10004827/p39/abs8/satz2, 10004827/p39/abs8/satz3, 10004827/p39/abs9: Aufgaben der Kontrollfunktionen, Berichtswege, Inhalt und Genehmigung der ESG- und Konzentrationsrisikopläne.
* @nicht-modelliert 10004827/p39a/abs1/satz1, 10004827/p39a/abs1/satz2, 10004827/p39a/abs1/satz3, 10004827/p39a/abs3: Kapitalverfahren (ICAAP) als Organisationspflicht; konsolidierte Anwendung.
* @nicht-modelliert 10004827/p39f/abs3/satz1, 10004827/p39f/abs4: Einleitungssatz der Maßnahmen und Aktualität der Eignungsinformationen.
* @nicht-modelliert p39/abs1/satz1, p39/abs1/satz2, p39/abs1/satz3: Sorgfaltsmaßstab des § 84 Abs 1 AktG und allgemeine Steuerungs- und Informationspflichten ohne Maßstab für den Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 39a, 39e, 39f BWG: Prüfintervalle, Risikoverfahren, Leitung der Kontrollfunktionen, ICAAP-Ebene, Beschwerden, Schlüsselfunktionen | `bwg_org_intervalle`, `bwg_org_funktionen`, `bwg_org_eignung`

namespace AustrianLawLean.BWG.Sorgfaltsorganisation

open Grundlagen.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.SorgfaltGeltung

/-- Liegt zwischen zwei Prüfungen nicht mehr als `jahre` Jahre? Innerhalb der Spanne ja; fehlt ein ganzes Kalenderjahr zu viel,
    nein; sonst hängt es an der Lesart. -/
def wenigstensAlle (jahre : Nat) (letzte naechste : Datum) : Wertung :=
  if Datum.le naechste (Datum.plusJahre letzte jahre) then .ja
  else if letzte.jahr + jahre < naechste.jahr then .nein else .offen

/-- Überprüft die Geschäftsleitung die Verfahren oft genug? Zumindest alle zwei Jahre.
    * @key p39/abs2/s1/satz6 -/
def geschaeftsleitungPrueftRechtzeitig (investment : Bool) (u : Umfang) (letzte naechste : Datum) : Wertung :=
  nurWennGilt investment u .sorgfalt (wenigstensAlle 2 letzte naechste)

/-- Prüft die interne Revision oft genug? Mindestens einmal jährlich.
    * @key p39/abs2/s1/satz7 -/
def jaehrlichGeprueft (investment : Bool) (u : Umfang) (letzte naechste : Datum) : Wertung :=
  nurWennGilt investment u .sorgfalt (wenigstensAlle 1 letzte naechste)

/-- Werden die Kapitalverfahren (ICAAP) oft genug intern überprüft? Zumindest jährlich; die Regel ist eine andere als § 39 Abs 2 und
    fällt nach § 3 öfter weg.
    * @key p39a/abs2 -/
def kapitalverfahrenGeprueft (investment : Bool) (u : Umfang) (letzte naechste : Datum) : Wertung :=
  nurWennGilt investment u .kapital (wenigstensAlle 1 letzte naechste)

/-- Darf sich das Institut für Rating-Verfahren einer gemeinsamen Risikoklassifizierungseinrichtung bedienen? Nicht ohne
    vorherige Anzeige an die FMA.
    * @key p39/abs2a/satz1 -/
def ratingEinrichtung (investment : Bool) (u : Umfang) (vorherAngezeigt : Bool) : Wertung :=
  nurWennGilt investment u .sorgfalt (if vorherAngezeigt then .offen else .nein)

/-- Darf die Einrichtung personenbezogene Daten übermitteln? Nur an das Institut, das die Schuldnerdaten eingemeldet hat.
    * @key p39/abs2a/satz2 -/
def datenAnInstitut (anMeldendesInstitut : Bool) : Wertung := if anMeldendesInstitut then .offen else .nein

/-- Dürfen kleine Institute die vereinfachte standardisierte Methode für das Zinsänderungsrisiko im Bankbuch verwenden? Wenn sie
    klein und nicht komplex sind und die Methode geeignet ist.
    * @key p39/abs2d/satz2 -/
def vereinfachteMethode (investment : Bool) (u : Umfang) (kleinNichtKomplex geeignet : Bool) : Wertung :=
  nurWennGilt investment u .zinsrisiko (if kleinNichtKomplex && geeignet then .ja else .nein)

/-- Muss eine vom operativen Geschäft unabhängige Risikomanagementabteilung eingerichtet werden? Bei Instituten von erheblicher
    Bedeutung.
    * @key p39/abs5/satz1 -/
def risikoabteilungPflicht (investment : Bool) (u : Umfang) (erheblicheBedeutung : Bool) : Wertung :=
  beiErheblicherBedeutung investment u .risikoabteilung erheblicheBedeutung

/-- Muss eine Compliance-Funktion eingerichtet werden? Bei Instituten von erheblicher Bedeutung.
    * @key p39/abs6/z2/satz1 -/
def complianceFunktionPflicht (investment : Bool) (u : Umfang) (erheblicheBedeutung : Bool) : Wertung :=
  beiErheblicherBedeutung investment u .compliance erheblicheBedeutung

/-- Wer die Leitung übernimmt. -/
structure Leitung where
  /-- Eigens für diese Funktion zuständige Führungskraft. -/
  eigens : Bool
  /-- Anforderungen des § 5 Abs 1 Z 6 und 7. -/
  zuverlaessig : Bool
  /-- Fachlich geeignet und erfahren. -/
  geeignet : Bool
  /-- Für die Doppelrolle: Art und Umfang rechtfertigen keine eigene Person. -/
  eigenePersonNichtGerechtfertigt : Bool
  /-- Kein Interessenkonflikt. -/
  keinKonflikt : Bool
  /-- Genügend Zeit neben den sonstigen Aufgaben. -/
  genugZeit : Bool
  /-- Die FMA hat auf Antrag bewilligt. -/
  bewilligt : Bool
  deriving DecidableEq, Repr

/-- Darf die Person die Risikomanagement- oder die Compliance-Funktion leiten? Zuverlässig und geeignet muss sie jedenfalls sein;
    ist sie nicht eigens dafür da, braucht es die vier Voraussetzungen und die Bewilligung der FMA.
    * @key p39/abs5a/satz1
    * @key p39/abs5a/satz2
    * @key p39/abs5a/satz3
    * @key p39/abs5a/z1
    * @key p39/abs5a/z2
    * @key p39/abs5a/z3
    * @key p39/abs5a/z4
    * @key p39/abs6/z3/satz1
    * @key p39/abs6/z3/satz2
    * @key p39/abs6/z3/satz3
    * @key p39/abs6/z3/lita
    * @key p39/abs6/z3/litb
    * @key p39/abs6/z3/litc
    * @key p39/abs6/z3/litd -/
def leitungZulaessig (investment : Bool) (u : Umfang) (r : Regelung) (l : Leitung) : Wertung :=
  nurWennGilt investment u r
    (if l.zuverlaessig && l.geeignet &&
        (l.eigens || (l.eigenePersonNichtGerechtfertigt && l.keinKonflikt && l.genugZeit && l.bewilligt)) then .ja else .nein)

/-- Darf die Leitung abberufen werden? Nicht ohne vorherige Zustimmung des Aufsichtsorgans.
    * @key p39/abs5a/s1
    * @key p39/abs6/z3/s1 -/
def enthebung (investment : Bool) (u : Umfang) (r : Regelung) (zustimmungAufsichtsratVorher : Bool) : Wertung :=
  nurWennGilt investment u r (if zustimmungAufsichtsratVorher then .offen else .nein)

/-- Welche Art von ESG-Plänen verlangt wird. -/
inductive EsgPlan where
  /-- Pläne mit quantifizierbaren Zielen (Abs 7). -/
  | mitQuantifizierbarenZielen
  /-- Grundlegende Pläne (Abs 8, kleine und nicht komplexe Institute). -/
  | grundlegend
  deriving DecidableEq, Repr

/-- Welche ESG-Pläne braucht das Institut?
    * @key p39/abs7/satz1
    * @key p39/abs8/satz1 -/
def esgPlan (kleinNichtKomplex : Bool) : EsgPlan := if kleinNichtKomplex then .grundlegend else .mitQuantifizierbarenZielen

/-- Darf so während eines Stresstests gehandelt werden? Was den Stresstest beeinträchtigen kann, nicht.
    * @key p39/abs10 -/
def stresstestTaetigkeit (kannBeeintraechtigen : Bool) : Wertung := if kannBeeintraechtigen then .nein else .offen

/-- Muss das Institut die Kapitalverfahren (§ 39a Abs 1, 2) auf Einzelbasis anwenden? Nein, wenn es ein Mutterunternehmen im
    Inland oder ein Tochterunternehmen hat, außer Art 19 CRR wird angewendet.
    * @key p39a/abs4 -/
def kapitalverfahrenEinzeln (investment : Bool) (u : Umfang) (mutterImInland hatTochter art19Angewendet : Bool) : Wertung :=
  unter investment u .kapital (if (mutterImInland || hatTochter) && !art19Angewendet then .nein else .ja)

/-- Muss ein nachgeordnetes Institut die Anforderungen nur teilkonsolidiert erfüllen? Wenn es als Tochter ein Kredit- oder
    Finanzinstitut oder eine Vermögensverwaltungsgesellschaft mit Sitz in einem Drittland hat.
    * @key p39a/abs5 -/
def nurTeilkonsolidiert (nachgeordnet tochterImDrittland : Bool) : Wertung :=
  if nachgeordnet && tochterImDrittland then .ja else .offen

/-- Muss das Institut ein Beschwerdeverfahren haben? Kredit- und Finanzinstitute.
    * @key p39e -/
def beschwerdeverfahrenPflicht (investment : Bool) (u : Umfang) (kreditOderFinanzinstitut : Bool) : Wertung :=
  unter investment u .beschwerde (if kreditOderFinanzinstitut then .ja else .offen)

/-- Darf der künftige Inhaber einer Schlüsselfunktion diese übernehmen? Nicht ohne vorherige Prüfung und nicht, wenn er die
    Anforderungen nicht erfüllt; erfüllt er sie, ist nur das Verbot nach § 39f verneint.
    * @key p39f/abs1
    * @key p39f/abs2/satz1
    * @key p39f/abs3/z1 -/
def uebernahme (investment : Bool) (u : Umfang) (vorherGeprueft : Bool) (erfuellt : Wertung) : Wertung :=
  nurWennGilt investment u .schluesselfunktion
    (if !vorherGeprueft then .nein else match erfuellt with | .nein => .nein | .ja => .offen | .offen => .offen)

/-- Was bei einem Inhaber zu tun ist, der die Anforderungen nicht erfüllt. -/
inductive Massnahme where
  /-- Die Funktion wird nicht übernommen (Z 1). -/
  | nichtUebernehmen
  /-- Rechtzeitig abberufen oder Zusatzmaßnahmen treffen (Z 2 und 3). -/
  | abberufenOderNachruesten
  deriving DecidableEq, Repr

/-- Was folgt aus der Prüfung, die eine Nichterfüllung ergibt? Vor der Übernahme: nicht übernehmen; danach: abberufen oder
    rechtzeitig zusätzliche Maßnahmen.
    * @key p39f/abs3/z2
    * @key p39f/abs3/z3 -/
def beiNichterfuellung (pruefungVorUebernahme : Bool) : Massnahme :=
  if pruefungVorUebernahme then .nichtUebernehmen else .abberufenOderNachruesten

/-- Muss die Eignung neu beurteilt werden? Ja, wenn neue Tatsachen bekannt werden, die sie beeinträchtigen könnten.
    * @key p39f/abs2/satz2 -/
def neuBeurteilen (neueTatsachen : Bool) : Wertung := if neueTatsachen then .ja else .offen

/-- **Intervalle:** zwei Jahre für die Geschäftsleitung, ein Jahr für Revision und Kapitalverfahren. -/
theorem bwg_org_intervalle :
    geschaeftsleitungPrueftRechtzeitig false .keine ⟨2027, 1, 2⟩ ⟨2029, 1, 2⟩ = .ja ∧
    geschaeftsleitungPrueftRechtzeitig false .keine ⟨2027, 1, 2⟩ ⟨2029, 1, 3⟩ = .offen ∧
    geschaeftsleitungPrueftRechtzeitig false .keine ⟨2027, 12, 31⟩ ⟨2030, 1, 1⟩ = .nein ∧
    geschaeftsleitungPrueftRechtzeitig false .ganz ⟨2027, 1, 2⟩ ⟨2029, 1, 2⟩ = .offen ∧
    jaehrlichGeprueft false .keine ⟨2027, 1, 2⟩ ⟨2028, 1, 2⟩ = .ja ∧ jaehrlichGeprueft false .keine ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .offen ∧
    jaehrlichGeprueft false .keine ⟨2027, 12, 31⟩ ⟨2029, 1, 1⟩ = .nein ∧
    jaehrlichGeprueft false (.teilweise .vorsorgekasse) ⟨2027, 12, 31⟩ ⟨2029, 1, 1⟩ = .nein ∧
    kapitalverfahrenGeprueft false (.teilweise .vorsorgekasse) ⟨2027, 12, 31⟩ ⟨2029, 1, 1⟩ = .offen ∧
    kapitalverfahrenGeprueft false .keine ⟨2027, 1, 2⟩ ⟨2028, 1, 2⟩ = .ja ∧
    kapitalverfahrenGeprueft false .keine ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .offen ∧
    kapitalverfahrenGeprueft false .keine ⟨2027, 12, 31⟩ ⟨2029, 1, 1⟩ = .nein := by
  decide

/-- Muster: geeignet, eigens zuständig. -/
def leiter : Leitung := ⟨true, true, true, false, false, false, false⟩

/-- Muster: Doppelrolle mit allen Voraussetzungen und Bewilligung. -/
def doppel : Leitung := ⟨false, true, true, true, true, true, true⟩

/-- **Funktionen:** Pflicht nur bei erheblicher Bedeutung; Doppelrolle nur mit vier Voraussetzungen und Bewilligung; Abberufung
    nur mit Zustimmung; Risikoverfahren, Kapitalverfahren. -/
theorem bwg_org_funktionen :
    risikoabteilungPflicht false .keine true = .ja ∧ risikoabteilungPflicht false .keine false = .nein ∧
    complianceFunktionPflicht false .keine true = .ja ∧ complianceFunktionPflicht false .keine false = .nein ∧
    leitungZulaessig false .keine .risikoabteilung leiter = .ja ∧ leitungZulaessig false .keine .compliance doppel = .ja ∧
    leitungZulaessig false .keine .risikoabteilung { leiter with zuverlaessig := false } = .nein ∧
    leitungZulaessig false .keine .risikoabteilung { leiter with geeignet := false } = .nein ∧
    leitungZulaessig false .keine .risikoabteilung { doppel with eigenePersonNichtGerechtfertigt := false } = .nein ∧
    leitungZulaessig false .keine .risikoabteilung { doppel with keinKonflikt := false } = .nein ∧
    leitungZulaessig false .keine .risikoabteilung { doppel with genugZeit := false } = .nein ∧
    leitungZulaessig false .keine .risikoabteilung { doppel with bewilligt := false } = .nein ∧
    enthebung false .keine .compliance false = .nein ∧ enthebung false .keine .compliance true = .offen ∧
    ratingEinrichtung false .keine false = .nein ∧ ratingEinrichtung false .keine true = .offen ∧
    datenAnInstitut false = .nein ∧ datenAnInstitut true = .offen ∧
    vereinfachteMethode false .keine true true = .ja ∧ vereinfachteMethode false .keine false true = .nein ∧
    vereinfachteMethode false .keine true false = .nein ∧ vereinfachteMethode false (.teilweise .vorsorgekasse) false true = .offen ∧
    risikoabteilungPflicht false (.teilweise .oekbAusfuhr) false = .offen ∧ complianceFunktionPflicht false (.teilweise .oekbAusfuhr) false = .offen ∧
    esgPlan true = .grundlegend ∧ esgPlan false = .mitQuantifizierbarenZielen ∧
    stresstestTaetigkeit true = .nein ∧ stresstestTaetigkeit false = .offen ∧
    kapitalverfahrenEinzeln false .keine true false false = .nein ∧ kapitalverfahrenEinzeln false .keine false true false = .nein ∧
    kapitalverfahrenEinzeln false .keine false false false = .ja ∧ kapitalverfahrenEinzeln false .keine true true true = .ja ∧
    nurTeilkonsolidiert true true = .ja ∧ nurTeilkonsolidiert false true = .offen ∧ nurTeilkonsolidiert true false = .offen := by
  decide

/-- **Beschwerden und Schlüsselfunktionen:** Verfahren für Kredit- und Finanzinstitute; Übernahme nur nach Prüfung. -/
theorem bwg_org_eignung :
    beschwerdeverfahrenPflicht false .keine true = .ja ∧ beschwerdeverfahrenPflicht false .keine false = .offen ∧
    uebernahme false .keine false .ja = .nein ∧ uebernahme false .keine true .nein = .nein ∧
    uebernahme false .keine true .ja = .offen ∧ uebernahme false .keine true .offen = .offen ∧
    beiNichterfuellung true = .nichtUebernehmen ∧ beiNichterfuellung false = .abberufenOderNachruesten ∧
    neuBeurteilen true = .ja ∧ neuBeurteilen false = .offen := by
  decide

end AustrianLawLean.BWG.Sorgfaltsorganisation
