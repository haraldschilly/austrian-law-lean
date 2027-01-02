import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.BWG.Voraussetzungen
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Vorsitz und Mitglieder des Aufsichtsrats eines Kreditinstituts (§ 28a BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 28a (`NOR40281358`).

Zitate:
* **§ 28a BWG:**
  * § 28a Abs 1: „Geschäftsleiter (§ 2 Z 1) dürfen frühestens nach Ablauf einer Periode von zwei Jahren nach Beendigung ihrer Funktion als Geschäftsleiter eine Tätigkeit als Vorsitzender des Aufsichtsrates innerhalb desselben Unternehmens aufnehmen, in dem sie zuvor als Geschäftsleiter tätig waren.“
  * § 28a Abs 2: „Nimmt ein Geschäftsleiter entgegen Abs. 1 eine Funktion als Vorsitzender des Aufsichtsrates ein, so gilt er als nicht zum Vorsitzenden gewählt.“
  * § 28a Abs 2a Satz 1: „Die Geschäftsleiter haben für die Festlegung und Überwachung der internen Grundsätze einer ordnungsgemäßen Geschäftsführung zu sorgen, die die erforderliche Sorgfalt bei der Leitung des Instituts gewährleisten, und insbesondere die Aufgabentrennung in der Organisation und die Vorbeugung von Interessenskonflikten vorsehen.“
  * § 28a Abs 2a Satz 2: „Die Geschäftsleiter haben die Wirksamkeit dieser Grundsätze regelmäßig zu bewerten und angemessene Schritte zur Behebung von Mängeln einzuleiten.“
  * § 28a Abs 2b: „Die Geschäftsleiter haben das Wirken des höheren Managements des Kreditinstitutes wirksam zu überwachen.“
  * § 28a Abs 2c: „Der Aufsichtsrat oder das sonst nach Gesetz oder Satzung zuständige Aufsichtsorgan hat mit der Geschäftsleitung die strategischen Ziele, die Risikostrategie und die internen Grundsätze einer ordnungsgemäßen Geschäftsführung zu erörtern und deren Umsetzung durch die Geschäftsleitung zu überwachen.“
  * § 28a Abs 3 Satz 1: „Unbeschadet anderer bundesgesetzlicher Bestimmungen darf die Tätigkeit eines Vorsitzenden des Aufsichtsrates bei einem Kreditinstitut nur ausüben, wer die folgenden Anforderungen dauernd erfüllt:“
  * § 28a Abs 3 Z 1: „Es liegt kein Ausschließungsgrund im Sinne des § 13 Abs. 1 bis 3, 5 und 6 GewO 1994 vor und über das Vermögen des Vorsitzenden des Aufsichtsrates oder eines anderen Rechtsträgers als einer natürlichen Person, auf deren Geschäfte dem Vorsitzenden des Aufsichtsrates maßgebender Einfluss zusteht oder zugestanden ist, wurde kein Konkurs eröffnet, es sei denn, im Rahmen des Konkursverfahrens ist es zum Abschluss eines Sanierungsplanes gekommen, der erfüllt wurde; dies gilt auch, wenn ein damit vergleichbarer Tatbestand im Ausland verwirklicht wurde;“
  * § 28a Abs 3 Z 2: „der Vorsitzende des Aufsichtsrates verfügt über geordnete wirtschaftliche Verhältnisse und es liegen keine Tatsachen vor, aus denen sich Zweifel an seiner persönlichen Zuverlässigkeit, Aufrichtigkeit und Unvoreingenommenheit für die Ausübung der Funktion als Vorsitzender des Aufsichtsrates ergeben; die Mitgliedschaft in der Geschäftsleitung oder im Aufsichtsrat oder einem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan eines einer Zentralorganisation zugeordneten Kreditinstituts stellt dabei für sich alleine keine Tatsache dar, die Zweifel an der Unvoreingenommenheit des Vorsitzenden des Aufsichtsrates rechtfertigen würde; bei der Überprüfung der Zuverlässigkeit hat die FMA auch auf die von der EBA gemäß Art. 69 Abs. 1 der Richtlinie 2013/36/EU eingerichtete Datenbank zurückzugreifen;“
  * § 28a Abs 3 Z 3: „der Vorsitzende des Aufsichtsrates ist fachlich geeignet und hat die für die Ausübung seiner Funktion erforderlichen Erfahrungen; die fachliche Eignung setzt für das betreffende Kreditinstitut angemessene Kenntnisse im Bereich des bankbetrieblichen Finanz- und Rechnungswesens voraus;“
  * § 28a Abs 4 Satz 1: „Jede Änderung in der Person des Vorsitzenden des Aufsichtsrates ist der FMA schriftlich binnen zwei Wochen unter Bescheinigung der in Abs. 3 genannten Anforderungen zur Kenntnis zu bringen.“
  * § 28a Abs 4 Satz 2: „Auf Antrag der FMA hat der zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen die Wahl des Vorsitzenden des Aufsichtsrats zu widerrufen, wenn dieser die in Abs. 3 genannten Anforderungen nicht erfüllt.“
  * § 28a Abs 4 Satz 3: „Der Antrag ist binnen vier Wochen nach der Übermittlung des Ergebnisses der Wahl zu stellen.“
  * § 28a Abs 4 Satz 4: „Bis zur rechtskräftigen Entscheidung des Gerichts ruht die Funktion des Vorsitzenden des Aufsichtsrates.“
  * § 28a Abs 4 Satz 5: „Ist ein Vorsitzender des Aufsichtsrates Geschäftsleiter eines Kreditinstituts mit Sitz in einem Mitgliedstaat, so kann die FMA von der Erfüllung der Voraussetzungen gemäß Abs. 3 Z 1 bis 4 ausgehen, sofern ihr nichts Gegenteiliges bekannt wird.“
  * § 28a Abs 5 Satz 1: „Unbeschadet anderer bundesgesetzlicher Bestimmungen und der Anforderungen nach Abs. 3 haben Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans bei einem Kreditinstitut folgende Anforderungen dauerhaft zu erfüllen:“
  * § 28a Abs 5 Z 1: „Es liegt kein Ausschließungsgrund gemäß § 13 Abs. 1 bis 3, 5 und 6 GewO 1994 vor und über das Vermögen keines der Mitglieder des Aufsichtsrates oder eines anderen Rechtsträgers als einer natürlichen Person, auf deren Geschäfte einem der Mitgliedern des Aufsichtsrates maßgebender Einfluss zusteht oder zugestanden ist, wurde ein Konkurs eröffnet, es sei denn, im Rahmen des Konkursverfahrens ist es zum Abschluss eines Sanierungsplanes gekommen, der erfüllt wurde; dies gilt auch, wenn ein damit vergleichbarer Tatbestand im Ausland verwirklicht wurde;“
  * § 28a Abs 5 Z 2: „die Mitglieder des Aufsichtsrates verfügen über geordnete wirtschaftliche Verhältnisse und es liegen keine Tatsachen vor, aus denen sich Zweifel an ihrer persönlichen Zuverlässigkeit, Aufrichtigkeit und Unvoreingenommenheit für die Ausübung der Tätigkeit als Mitglied des Aufsichtsrates ergeben; die Mitgliedschaft in der Geschäftsleitung oder im Aufsichtsrat oder einem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan eines einer Zentralorganisation zugeordneten Kreditinstituts stellt dabei für sich alleine keine Tatsache dar, die Zweifel an der Unvoreingenommenheit eines Mitglieds des Aufsichtsrates rechtfertigen würde; bei der Überprüfung der Zuverlässigkeit hat die FMA auch auf die von der EBA gemäß Art. 69 Abs. 1 der Richtlinie 2013/36/EU eingerichtete Datenbank zurückzugreifen;“
  * § 28a Abs 5 Z 3: „die Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans verfügen jederzeit über ausreichende Kenntnisse, Fähigkeiten und Erfahrungen, um gemeinsam in der Lage zu sein, die Geschäftstätigkeiten des jeweiligen Kreditinstitutes einschließlich damit verbundener kurz-, mittel- und langfristiger Risiken und der dadurch verursachten Auswirkungen, auch unter Berücksichtigung von ESG-Faktoren, soweit zu verstehen, dass sie die Entscheidungen der Geschäftsleitung überwachen und kontrollieren können;“
  * § 28a Abs 5 Z 3a: „die Zusammensetzung der Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans ist insgesamt hinreichend diversifiziert, damit ein angemessen breites Spektrum an Erfahrung vertreten ist;“
  * § 28a Abs 5 Z 5 Satz 1: „die Mitglieder des Aufsichtsrates wenden ausreichend Zeit für die Erfüllung ihrer Tätigkeit im Kreditinstitut auf; insbesondere hat ein Mitglied des Aufsichtsrates bei der Ausübung weiterer Tätigkeiten in geschäftsführender Funktion oder als Mitglied eines Aufsichtsrates die Umstände im Einzelfall und die Art, den Umfang und die Komplexität der Geschäfte des Kreditinstitutes zu berücksichtigen; falls sie nicht als Vertreter der Republik Österreich im Aufsichtsrat tätig sind, dürfen Mitglieder des Aufsichtsrates von Kreditinstituten, die von erheblicher Bedeutung im Sinne des § 5 Abs. 4 sind, insgesamt nur eine Tätigkeit in geschäftsführender Funktion in Verbindung mit zwei Tätigkeiten als Mitglied eines Aufsichtsrates oder insgesamt vier Tätigkeiten als Mitglied eines Aufsichtsrates wahrnehmen; für die Berechnung der Anzahl der Tätigkeiten gelten mehrere Tätigkeiten in geschäftsführender Funktion und als Mitglied eines Aufsichtsrates“
  * § 28a Abs 5 Z 5 lit a Satz 1: „innerhalb derselben Gruppe bestehend aus“
  * § 28a Abs 5 Z 5 lit a lit aa: „dem EU-Mutterinstitut, dessen Tochterunternehmen und eigenen Tochterunternehmen oder sonstigen Unternehmen, die derselben Kreditinstitutsgruppe angehören, soweit alle vorgenannten in die Beaufsichtigung auf konsolidierter Basis einbezogen sind oder einer zusätzlichen Beaufsichtigung gemäß § 6 Abs. 1 FKG unterliegen, oder“
  * § 28a Abs 5 Z 5 lit a lit bb: „verbundenen Unternehmen gemäß § 189a Z 8 UGB, § 245a UGB oder § 15 AktG;“
  * § 28a Abs 5 Z 5 lit b: „bei Mitgliedern desselben institutsbezogenen Sicherungssystems gemäß Art. 113 Abs. 7 der Verordnung (EU) Nr. 575/2013 oder“
  * § 28a Abs 5 Z 5 lit c: „bei Unternehmen, an denen das Kreditinstitut eine qualifizierte Beteiligung gemäß Art. 4 Abs. 1 Nummer 36 der Verordnung (EU) Nr. 575/2013 hält“
  * § 28a Abs 5 Z 5 Schlussteil Satz 1: „als nur eine Tätigkeit.“
  * § 28a Abs 5 Z 5 Schlussteil Satz 2: „Tätigkeiten in geschäftsführender Funktion oder als Mitglied eines Aufsichtsrates bei Organisationen, die nicht überwiegend gewerbliche Ziele verfolgen, oder Tätigkeiten als Mitglied eines Aufsichtsrates bei einem Kreditinstitut als Vertreter der Republik Österreich sind bei der Berechnung nicht miteinzubeziehen.“
  * § 28a Abs 5 Z 5 Schlussteil Satz 3: „Die FMA kann auf Antrag eine Überschreitung dieser Begrenzung um eine Tätigkeit als Mitglied eines Aufsichtsrates genehmigen.“
  * § 28a Abs 5a Satz 1: „Dem Aufsichtsrat oder dem sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgan eines Kreditinstituts hat oder haben“
  * § 28a Abs 5a Z 1: „mindestens ein unabhängiges Mitglied gemäß Abs. 5b,“
  * § 28a Abs 5a Z 2: „im Falle eines Kreditinstituts von erheblicher Bedeutung gemäß § 5 Abs. 4 oder eines Kreditinstituts, das übertragbare Wertpapiere ausgegeben hat, die zum Handel an einem geregelten Markt gemäß § 1 Z 2 Börsegesetz 2018 zugelassen sind, mindestens zwei unabhängige Mitglieder gemäß Abs. 5b anzugehören.“
  * § 28a Abs 5a Schlussteil Satz 1: „Mitglieder der Aufsichtsrates, die gemäß § 110 des Arbeitsverfassungsgesetzes (ArbVG), BGBl. Nr. 22/1974, in den Aufsichtsrat entsandt werden, sind für die Erreichung der Mindestanzahl an unabhängigen Mitgliedern gemäß Z 1 und 2 nicht zu berücksichtigen.“
  * § 28a Abs 5a Schlussteil Satz 2: „Die Verpflichtung gemäß Z 1 gilt nicht für Kreditinstitute, deren Anteile zu 100 vH von einem inländischen Kreditinstitut gehalten werden und die weder von erheblicher Bedeutung gemäß § 5 Abs. 4 sind, noch übertragbare Wertpapiere ausgegeben haben, die zum Handel an einem geregelten Markt gemäß § 1 Z 2 Börsegesetz 2018 zugelassen sind.“
  * § 28a Abs 5b Satz 1: „Ein Mitglied des Aufsichtsrats oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans gilt dann nicht als unabhängig, wenn es“
  * § 28a Abs 5b Z 1: „in den letzten fünf Jahren Geschäftsleiter des betreffenden Kreditinstituts oder eines Kreditinstituts innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa, der das betreffende Kreditinstitut angehört, war;“
  * § 28a Abs 5b Z 2: „ein beherrschender Anteilseigner gemäß Art. 22 Abs. 1 der Richtlinie 2013/34/EU oder ein Vertreter dessen Interessen ist, auch wenn der beherrschende Anteilseigner die Republik Österreich oder eine inländische Körperschaft öffentlichen Rechts ist;“
  * § 28a Abs 5b Z 3: „eine wesentliche finanzielle oder geschäftliche Beziehung mit dem betreffenden Kreditinstitut hat;“
  * § 28a Abs 5b Z 4: „ein Angestellter des beherrschenden Anteilseigners gemäß Z 2 ist oder eine andere wesentliche Geschäftsbeziehung mit dem beherrschenden Anteilseigner gemäß Z 2 unterhält;“
  * § 28a Abs 5b Z 5 Satz 1: „ein Angestellter des betreffenden Kreditinstituts oder eines Unternehmens innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa, der das betreffende Kreditinstitut angehört, ist, es sei denn,“
  * § 28a Abs 5b Z 5 lit a: „das Mitglied ist nicht Teil des höheren Managements gemäß § 2 Z 1b des betreffenden Kreditinstituts und“
  * § 28a Abs 5b Z 5 lit b: „das Mitglied wurde gemäß § 110 ArbVG in den Aufsichtsrat entsandt;“
  * § 28a Abs 5b Z 6: „in den letzten drei Jahren Teil des höheren Managements gemäß § 2 Z 1b innerhalb des betreffenden Kreditinstituts oder eines Unternehmens innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa, der das betreffende Kreditinstitut angehört, war;“
  * § 28a Abs 5b Z 7: „in den letzten drei Jahren Bankprüfer des betreffenden Kreditinstituts oder eines anderen Unternehmens innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa, der das betreffende Kreditinstitut angehört, war, oder den Bestätigungsvermerk unterschrieben hat oder in beratender Funktion von wesentlichem Ausmaß für das betreffende Kreditinstitut oder ein anderes Unternehmen innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa, der das betreffende Kreditinstitut angehört, tätig war;“
  * § 28a Abs 5b Z 8: „im letzten Jahr ein wesentlicher Vertragspartner des betreffenden Kreditinstituts oder eines Unternehmens innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa, der das betreffende Kreditinstitut angehört, war oder mit diesem wesentlichen Vertragspartner im letzten Jahr eine wesentliche Geschäftsbeziehung unterhalten hat;“
  * § 28a Abs 5b Z 9: „zusätzlich zu seiner Vergütung für seine Funktion als Aufsichtsratsmitglied des Kreditinstituts oder aus der finanziellen oder geschäftlichen Beziehung gemäß Z 3 weitere Zahlungen in wesentlicher Höhe oder andere wesentliche Vorteile seitens der Kreditinstituts oder eines Unternehmens innerhalb der Gruppe gemäß Abs. 5 Z 5 lit. a sublit. aa erhält;“
  * § 28a Abs 5b Z 10: „über einen Zeitraum von mindestens 12 aufeinander folgenden Jahren Geschäftsleiter oder Mitglied des Aufsichtsrats des betreffenden Kreditinstituts war;“
  * § 28a Abs 5b Z 11: „ein nahes Familienmitglied gemäß § 28 Abs. 1 Z 5 eines Geschäftsleiters des betreffenden Kreditinstituts oder einer Person der Z 1 bis 8 ist.“
  * § 28a Abs 5c Satz 1: „Das bloße Zutreffen eines der Kriterien von Abs. 5b auf ein Mitglied des Aufsichtsrats bedeutet noch nicht, dass dieses automatisch als nicht unabhängig betrachtet werden muss.“
  * § 28a Abs 5c Satz 2: „Vielmehr kann das Kreditinstitut der zuständigen Aufsichtsbehörde nachweisen, dass trotz Vorliegens der in Abs. 5b genannten Kriterien das Mitglied des Aufsichtsrats nach wie vor als unabhängig angesehen werden kann.“
  * § 28a Abs 5c Satz 3: „Diese Möglichkeit besteht nicht für das erste unabhängige Mitglied des Aufsichtsrates; dieses muss alle Kriterien der Unabhängigkeit erfüllen.“
  * § 28a Abs 6: „Das Kreditinstitut hat über angemessene personelle und finanzielle Ressourcen zu verfügen, um die Einschulung der Geschäftsleiter und Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans in ihr Amt zu erleichtern und deren laufende Schulung sicherzustellen, auch in Bezug auf ESG-Risiken und ESG-Auswirkungen sowie IKT-Risiken gemäß Art. 4 Abs. 4 Nr. 52c der Verordnung (EU) Nr. 575/2013.“
  * § 28a Abs 6a Satz 1: „Kreditinstitute haben die Einhaltung der Anforderungen gemäß Abs. 3 und 5 zu prüfen, bevor Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans ihre Funktion übernehmen; darüber hinaus haben sie die Einhaltung der Anforderungen gemäß Abs. 3 und 5 in regelmäßigen Abständen zu prüfen.“
  * § 28a Abs 6a Satz 2: „Sobald neue Tatsachen oder andere Umstände, die die Eignung der Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans beeinträchtigen könnten, bekannt werden, haben die Kreditinstitute die Eignung der betreffenden Mitglieder neuerlich zu beurteilen.“
  * § 28a Abs 6b Satz 1: „Ergibt die Prüfung gemäß Abs. 6a, dass ein Mitglied des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans oder ein zukünftiges Mitglied des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans die Anforderungen gemäß Abs. 3 oder 5 nicht erfüllt, so hat das Kreditinstitut“
  * § 28a Abs 6b Z 1: „sicherzustellen, dass das betreffende zukünftige Mitglied des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans die in Betracht gezogene Funktion nicht übernimmt, falls die Prüfung abgeschlossen wird, bevor das zukünftige Mitglied seine Funktion übernimmt,“
  * § 28a Abs 6b Z 2: „dieses Mitglied des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans rechtzeitig abzuberufen oder“
  * § 28a Abs 6b Z 3: „rechtzeitig zusätzliche Maßnahmen zu treffen, die erforderlich sind, um zu gewährleisten, dass dieses Mitglied des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans die Anforderungen gemäß Abs. 3 oder 5 besitzt oder erwirbt.“
  * § 28a Abs 6c Satz 1: „Kreditinstitute und, falls solche eingerichtet wurden, deren Nominierungsausschüsse, haben bei der Auswahl von Mitgliedern der Geschäftsleitung und des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans auf eine große Bandbreite von Eigenschaften und Fähigkeiten der betroffenen Personen zu achten und im Rahmen der Verhältnismäßigkeit Diversität und ein ausgewogenes Geschlechterverhältnis innerhalb der Geschäftsleitung und des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans zu fördern.“
  * § 28a Abs 6c Satz 2: „Zu diesem Zweck haben Kreditinstitute eine Politik der Förderung von Diversität innerhalb der Geschäftsleitung und des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans vorzusehen.“
  * § 28a Abs 6d: „Kreditinstitute haben sicherzustellen, dass Informationen über die Eignung der Mitglieder der Geschäftsleitung und des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans stets aktuell sind.“
  * § 28a Abs 7 Satz 1: „Die FMA hat die Angaben, die gemäß Art. 435 Abs. 2 lit. c der Verordnung (EU) Nr. 575/2013 veröffentlicht werden, zu erheben und diese zu nutzen, um die Methoden zur Förderung der Diversität zu vergleichen.“
  * § 28a Abs 7 Satz 2: „Die FMA hat diese Informationen der EBA zur Verfügung zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** Die Änderungen des § 28a durch BGBl. I Nr. 93/2026 gelten seit dem Tag nach der Kundmachung
(30. Oktober 2026, § 107 Abs 123); § 28a Abs 3 Z 4 und Abs 5 Z 4 sind außer Kraft. Die frühere Fassung ist nicht gerechnet.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. § 28a: keine Rechtssätze; Volltextsuche „§ 28a BWG“ (Justiz): keine Treffer.

## Spannungen

### Verweis auf eine aufgehobene Ziffer

**Art:** Wortlaut

**Wortlaut:** Abs 4 letzter Satz erlaubt der FMA, „von der Erfüllung der Voraussetzungen gemäß Abs. 3 Z 1 bis 4“ auszugehen.
  Abs 3 Z 4 ist seit BGBl. I Nr. 93/2026 aufgehoben.
**Rechtsprechung:** Keine gefunden.

**Modell:** Nicht gerechnet; die Vermutung betrifft dann die verbliebenen Z 1 bis 3.

### Ab wann ruht die Funktion?

**Art:** Wortlaut

**Wortlaut:** „Bis zur rechtskräftigen Entscheidung des Gerichts ruht die Funktion“ nennt keinen Beginn; der Satz steht nach dem
  Antrag der FMA.
**Rechtsprechung:** Keine gefunden.

**Modell:** Ab gestelltem Antrag bis zur rechtskräftigen Entscheidung `ja`; ohne Antrag `offen`.

## Befunde

Keine.

**Annahmen:** Die Fristen des Abs 4 (Anzeige, Antrag) sind als materielle Fristen mit Verschiebung nach § 903 ABGB und Art 5
EuFrÜb gerechnet (`Grundlagen.MaterielleFrist`); ob für den Antrag Verfahrensrecht gilt, ist nicht geprüft. Die Fristenunterbrechung im Frühjahr 2020 ist nicht eingerechnet. Ein Zeitraum „in den
letzten n Jahren“ (Abs 5b) ist am letzten Tag (genau n Jahre zuvor) `offen`. Ob jemand die sachlichen Anforderungen erfüllt
(Zuverlässigkeit, Eignung, Zeit), ist Eingabe. Unabhängig ist, wer keines der Merkmale des Abs 5b erfüllt; so verwendet Abs 5a das
Wort.

## Nicht modelliert

* @nicht-modelliert p28a/abs2a/satz1, p28a/abs2a/satz2, p28a/abs2b, p28a/abs2c: Sorge- und Überwachungspflichten ohne prüfbaren Maßstab.
* @nicht-modelliert p28a/abs4/satz5: Vermutung der FMA für Geschäftsleiter aus einem Mitgliedstaat (Ermessen; siehe Spannung).
* @nicht-modelliert p28a/abs5/z3, p28a/abs5/z3a: Kenntnisse und Vielfalt des gesamten Aufsichtsrats, als Bewertung.
* @nicht-modelliert p28a/abs6, p28a/abs6c/satz1, p28a/abs6c/satz2, p28a/abs6d: Ressourcen für Schulung, Diversitätspolitik, Aktualität der Angaben.
* @nicht-modelliert p28a/abs6a/satz1, p28a/abs6a/satz2: Prüfpflicht wie § 5 Abs 1a (`BWG/Voraussetzungen.pruefpflicht`).
* @nicht-modelliert p28a/abs7/satz1, p28a/abs7/satz2: Erhebungen der FMA.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28a BWG: Wartezeit vor dem Vorsitz, Anforderungen, Anzeige und Antrag, Mandatsgrenzen, unabhängige Mitglieder | `bwg_vorsitz_wartezeit`, `bwg_ar_anforderungen`, `bwg_ar_fristen`, `bwg_ar_mandate`, `bwg_ar_unabhaengige`, `bwg_ar_unabhaengig`

namespace AustrianLawLean.BWG.Aufsichtsrat

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung
open AustrianLawLean.BWG.Voraussetzungen (Funktion Mandat zaehlen massnahme Massnahme)

/-! ## Wartezeit vor dem Vorsitz (Abs 1, 2) -/

/-- § 28a Abs 1 und 2: Ist ein früherer Geschäftsleiter desselben Instituts wirksam zum Vorsitzenden gewählt? `nein`, wenn er den
    Vorsitz vor Ablauf von zwei Jahren nach dem Ende der Geschäftsleitung aufnimmt; sonst `offen` (weitere Anforderungen).
    * @key p28a/abs1
    * @key p28a/abs2 -/
def vorsitzGewaehlt (investment : Bool) (u : Umfang) (warGeschaeftsleiterHier : Bool) (ende beginn : Datum) : Wertung :=
  if gilt investment u .aufsichtsrat != .ja then .offen
  else if warGeschaeftsleiterHier && Datum.le beginn (Datum.plusMonate ende 24) then .nein else .offen

/-! ## Anforderungen (Abs 3, Abs 5 Z 1 und 2) -/

/-- Was über eine Person bekannt ist. -/
structure Eignung where
  /-- Ausschließungsgrund nach § 13 Abs 1 bis 3, 5, 6 GewO 1994. -/
  gewoAusschlussgrund : Bool
  /-- Konkurs über sein Vermögen oder über einen Rechtsträger unter seinem maßgebenden Einfluss (auch im Ausland). -/
  konkurs : Bool
  sanierungsplanErfuellt : Bool
  /-- Geordnete wirtschaftliche Verhältnisse. -/
  geordneteVerhaeltnisse : Bool
  /-- Tatsachen mit Zweifeln an Zuverlässigkeit, Aufrichtigkeit oder Unvoreingenommenheit (die Mitgliedschaft im Organ eines
      Instituts derselben Zentralorganisation allein genügt nicht). -/
  zweifel : Bool

/-- Z 1 und 2 sind erfüllt. -/
def unbedenklich (e : Eignung) : Bool :=
  !e.gewoAusschlussgrund && !(e.konkurs && !e.sanierungsplanErfuellt) && e.geordneteVerhaeltnisse && !e.zweifel

/-- § 28a Abs 3: Erfüllt der Vorsitzende die Anforderungen? `fachlich`: fachlich geeignet mit Kenntnissen im bankbetrieblichen
    Finanz- und Rechnungswesen. Ohne die Voraussetzungen `nein`, sonst `offen` (andere Bundesgesetze bleiben); ebenso
    `offen` bei Instituten, für die § 28a nach § 3 nicht gilt.
    * @key p28a/abs3/satz1
    * @key p28a/abs3/z1
    * @key p28a/abs3/z2
    * @key p28a/abs3/z3 -/
def vorsitzGeeignet (investment : Bool) (u : Umfang) (e : Eignung) (fachlich : Bool) : Wertung :=
  nurWennGilt investment u .aufsichtsrat (if unbedenklich e && fachlich then .offen else .nein)

/-- § 28a Abs 5 Z 1, 2 und 5 (Zeit): Erfüllt ein Mitglied die persönlichen Anforderungen? `genugZeit`: wendet ausreichend Zeit auf;
    `mandate`: Ergebnis von `mandateEingehalten`.
    * @key p28a/abs5/satz1
    * @key p28a/abs5/z1
    * @key p28a/abs5/z2
    * @key p28a/abs5/z5/satz1 -/
def mitgliedGeeignet (investment : Bool) (u : Umfang) (e : Eignung) (genugZeit : Bool) (mandate : Wertung) : Wertung :=
  nurWennGilt investment u .aufsichtsrat (if !unbedenklich e || !genugZeit || mandate == .nein then .nein else .offen)

/-- § 28a Abs 6b: Was hat das Institut zu tun, wenn die Prüfung nach Abs 6a Mängel ergibt? Wie § 5 Abs 1b.
    * @key p28a/abs6b/satz1
    * @key p28a/abs6b/z1
    * @key p28a/abs6b/z2
    * @key p28a/abs6b/z3 -/
def pruefungsfolge (nichtErfuellt abschlussVorAmtsantritt : Bool) : Massnahme := massnahme nichtErfuellt abschlussVorAmtsantritt

/-! ## Anzeige, Antrag und Ruhen (Abs 4) -/

/-- § 28a Abs 4 Satz 1: Ist die Änderung des Vorsitzenden rechtzeitig angezeigt? Zwei Wochen. * @key p28a/abs4/satz1 -/
def anzeigeRechtzeitig (aenderung eingang : Datum) : Wertung :=
  MaterielleFrist.inFrist (Fristende.argKalender .offen) (Datum.plusTage aenderung 14) eingang

/-- § 28a Abs 4 Satz 3: Hat die FMA den Widerruf rechtzeitig beantragt? Vier Wochen nach Übermittlung des Wahlergebnisses.
    * @key p28a/abs4/satz2
    * @key p28a/abs4/satz3 -/
def antragRechtzeitig (uebermittlung antrag : Datum) : Wertung :=
  MaterielleFrist.inFrist (Fristende.argKalender .offen) (Datum.plusTage uebermittlung 28) antrag

/-- § 28a Abs 4 Satz 4: Ruht die Funktion des Vorsitzenden an `heute`? `antrag`: Tag des Antrags; `rechtskraft`: Tag der
    rechtskräftigen Entscheidung. * @key p28a/abs4/satz4 -/
def funktionRuht (antrag rechtskraft : Option Datum) (heute : Datum) : Wertung :=
  if (match rechtskraft with | some r => Datum.le r heute | none => false) then .nein
  else match antrag with
    | some a => if Datum.le a heute then .ja else .offen
    | none => .offen

/-! ## Mandatsgrenzen (Abs 5 Z 5) -/

/-- Ein Mandat eines Aufsichtsratsmitglieds, einschließlich des Mandats, um das es geht. -/
structure Taetigkeit where
  /-- Geschäftsführend oder im Aufsichtsrat. -/
  funktion : Funktion
  /-- Kennung des Verbundes (Gruppe lit a, institutsbezogenes Sicherungssystem lit b, qualifizierte Beteiligung lit c). -/
  verbund : Option Nat
  /-- Bei einer Organisation, die nicht überwiegend gewerbliche Ziele verfolgt. -/
  nichtGewerblich : Bool
  /-- Aufsichtsrat eines Kreditinstituts als Vertreter der Republik Österreich. -/
  vertreterRepublik : Bool
  deriving DecidableEq, Repr

/-- Für die Zählung: nicht Mitzuzählendes wie bei § 5 Abs 1 Z 9a ausschließen. -/
def alsMandat (t : Taetigkeit) : Mandat := ⟨t.funktion, t.verbund, t.nichtGewerblich || t.vertreterRepublik, false, false⟩

/-- Passt eine Zuordnung in die Grenzen: ein geschäftsführendes und zwei Aufsichtsratsmandate oder vier Aufsichtsratsmandate,
    je mit `zusatz` mehr Aufsichtsratsmandaten. -/
def passt (geschaeftsfuehrend aufsicht zusatz : Nat) : Bool :=
  decide (geschaeftsfuehrend ≤ 1 ∧ aufsicht ≤ 2 + zusatz) || decide (geschaeftsfuehrend = 0 ∧ aufsicht ≤ 4 + zusatz)

/-- § 28a Abs 5 Z 5: Hält ein Mitglied die Mandatsgrenzen ein? Gilt nur bei Instituten von erheblicher Bedeutung und nicht für
    Vertreter der Republik. Verbünde mit beiden Funktionen können auf beide Seiten zählen; passt jede Zuordnung `ja`, keine
    `nein`, sonst `offen`.
    * @key p28a/abs5/z5/lita/satz1
    * @key p28a/abs5/z5/lita/litaa
    * @key p28a/abs5/z5/lita/litbb
    * @key p28a/abs5/z5/litb
    * @key p28a/abs5/z5/litc
    * @key p28a/abs5/z5/s1/satz1
    * @key p28a/abs5/z5/s1/satz2
    * @key p28a/abs5/z5/s1/satz3 -/
def mandateEingehalten (erheblicheBedeutung vertreterRepublik fmaGenehmigungZusatzmandat : Bool) (ts : List Taetigkeit) :
    Wertung :=
  if !erheblicheBedeutung || vertreterRepublik then .ja
  else
    let z := zaehlen false (ts.map alsMandat)
    let zusatz := if fmaGenehmigungZusatzmandat then 1 else 0
    let erfolge := (List.range (z.gemischt + 1)).map
      (fun k => passt (z.geschaeftsfuehrend + k) (z.aufsicht + (z.gemischt - k)) zusatz)
    if erfolge.all id then .ja else if erfolge.any id then .offen else .nein

/-! ## Unabhängige Mitglieder (Abs 5a bis 5c) -/

/-- § 28a Abs 5a: Wie viele unabhängige Mitglieder braucht der Aufsichtsrat? `tochter`: Anteile zu 100 vH bei einem inländischen
    Kreditinstitut. * @key p28a/abs5a/satz1 * @key p28a/abs5a/z1 * @key p28a/abs5a/z2 * @key p28a/abs5a/s1/satz2 -/
def unabhaengigeNoetig (erheblicheBedeutung boersennotiert tochter : Bool) : Nat :=
  if erheblicheBedeutung || boersennotiert then 2 else if tochter then 0 else 1

/-- § 28a Abs 5a: Sind genug unabhängige Mitglieder da? `ohneBetriebsrat`: Zahl der unabhängigen Mitglieder, die nicht nach § 110
    ArbVG entsandt sind. Institute, die § 3 von Abs 5a ausnimmt, brauchen keines (`ja`). * @key p28a/abs5a/s1/satz1 -/
def genugUnabhaengige (investment : Bool) (u : Umfang) (erheblicheBedeutung boersennotiert tochter : Bool)
    (ohneBetriebsrat : Nat) : Wertung :=
  (gilt investment u .unabhaengigkeit).nicht.oder
    (Wertung.ofBool (decide (unabhaengigeNoetig erheblicheBedeutung boersennotiert tochter ≤ ohneBetriebsrat)))

/-- Die Merkmale des Abs 5b. Ein Zeitraum ist der Tag, an dem die Funktion oder Beziehung endete (`none`: nie; läuft sie noch,
    ist das Ende heute). -/
structure Merkmale where
  /-- Z 1: Ende einer Geschäftsleitung beim Institut oder in der Gruppe. -/
  geschaeftsleiterBis : Option Datum
  /-- Z 2: beherrschender Anteilseigner oder Vertreter seiner Interessen. -/
  beherrschenderAnteilseigner : Bool
  /-- Z 3: wesentliche finanzielle oder geschäftliche Beziehung zum Institut. -/
  wesentlicheBeziehung : Bool
  /-- Z 4: Angestellter oder wesentliche Geschäftsbeziehung beim beherrschenden Anteilseigner. -/
  beimAnteilseigner : Bool
  /-- Z 5: Angestellter des Instituts oder der Gruppe. -/
  angestellter : Bool
  /-- Z 5 lit a: gehört zum höheren Management. -/
  hoeheresManagement : Bool
  /-- Z 5 lit b: nach § 110 ArbVG entsandt. -/
  betriebsratEntsandt : Bool
  /-- Z 6: Ende im höheren Management. -/
  hoeheresManagementBis : Option Datum
  /-- Z 7: Ende der Tätigkeit als Bankprüfer oder wesentlicher Berater. -/
  pruefungBis : Option Datum
  /-- Z 8: Ende der wesentlichen Vertragspartnerschaft. -/
  vertragspartnerBis : Option Datum
  /-- Z 9: wesentliche zusätzliche Zahlungen oder Vorteile. -/
  zusatzzahlungen : Bool
  /-- Z 10: aufeinander folgende Jahre als Geschäftsleiter oder im Aufsichtsrat. -/
  jahreImOrgan : Nat
  /-- Z 11: nahes Familienmitglied eines Geschäftsleiters oder einer Person der Z 1 bis 8. -/
  naheFamilie : Bool

/-- Lag das Ende in den letzten `jahre` Jahren? Genau `jahre` Jahre zuvor ist `offen`. -/
def inLetztenJahren (jahre : Nat) (heute : Datum) : Option Datum → Wertung
  | none => .nein
  | some ende =>
    if Datum.lt heute (Datum.plusJahre ende jahre) then .ja
    else if Datum.plusJahre ende jahre == heute then .offen else .nein

/-- § 28a Abs 5b: Trifft eines der Merkmale zu?
    * @key p28a/abs5b/satz1
    * @key p28a/abs5b/z1
    * @key p28a/abs5b/z2
    * @key p28a/abs5b/z3
    * @key p28a/abs5b/z4
    * @key p28a/abs5b/z5/satz1
    * @key p28a/abs5b/z5/lita
    * @key p28a/abs5b/z5/litb
    * @key p28a/abs5b/z6
    * @key p28a/abs5b/z7
    * @key p28a/abs5b/z8
    * @key p28a/abs5b/z9
    * @key p28a/abs5b/z10
    * @key p28a/abs5b/z11 -/
def merkmalTrifftZu (m : Merkmale) (heute : Datum) : Wertung :=
  (inLetztenJahren 5 heute m.geschaeftsleiterBis).oder
  ((inLetztenJahren 3 heute m.hoeheresManagementBis).oder
  ((inLetztenJahren 3 heute m.pruefungBis).oder
  ((inLetztenJahren 1 heute m.vertragspartnerBis).oder
  (Wertung.ofBool (m.beherrschenderAnteilseigner || m.wesentlicheBeziehung || m.beimAnteilseigner ||
    (m.angestellter && !(!m.hoeheresManagement && m.betriebsratEntsandt)) || m.zusatzzahlungen || decide (12 ≤ m.jahreImOrgan) ||
    m.naheFamilie)))))

/-- § 28a Abs 5b und 5c: Gilt das Mitglied als unabhängig? `erstes`: das erste unabhängige Mitglied; `nachweis`: der Nachweis
    gegenüber der Aufsicht ist gelungen.
    * @key p28a/abs5c/satz1
    * @key p28a/abs5c/satz2
    * @key p28a/abs5c/satz3 -/
def unabhaengig (m : Merkmale) (heute : Datum) (erstes nachweis : Bool) : Wertung :=
  match merkmalTrifftZu m heute with
  | .nein => .ja
  | .ja => if erstes then .nein else Wertung.ofBool nachweis
  | .offen => if !erstes && nachweis then .ja else .offen

/-! ## Beispiele -/

private def unbescholten : Eignung := ⟨false, false, false, true, false⟩
private def leer : Merkmale := ⟨none, false, false, false, false, false, false, none, none, none, false, 0, false⟩
private def ar : Taetigkeit := ⟨.aufsichtsrat, none, false, false⟩
private def leitung : Taetigkeit := ⟨.geschaeftsfuehrend, none, false, false⟩

/-- **Zwei Jahre:** Die Geschäftsleitung endete am 31. März 2027: Ein Vorsitz ab 31. März 2029 ist zu früh, ab 1. April 2029 nicht
    mehr. Wer dort nie Geschäftsleiter war, wartet nicht. -/
theorem bwg_vorsitz_wartezeit :
    vorsitzGewaehlt false .keine true ⟨2027, 3, 31⟩ ⟨2029, 3, 31⟩ = .nein ∧
    vorsitzGewaehlt false .keine true ⟨2027, 3, 31⟩ ⟨2029, 4, 1⟩ = .offen ∧
    vorsitzGewaehlt false .keine false ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = .offen ∧
    vorsitzGewaehlt false .ganz true ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = .offen := by
  decide +kernel

/-- **Anforderungen:** Zweifel, Konkurs ohne erfüllten Sanierungsplan oder fehlende Eignung schließen aus; sonst bleibt es offen;
    ein überschrittenes Mandat schließt ein Mitglied aus; bei der Prüfung vor Amtsantritt darf die Person nicht antreten. -/
theorem bwg_ar_anforderungen :
    vorsitzGeeignet false .keine unbescholten true = .offen ∧ vorsitzGeeignet false .keine unbescholten false = .nein ∧
    vorsitzGeeignet false .keine { unbescholten with zweifel := true } true = .nein ∧
    vorsitzGeeignet false .keine { unbescholten with konkurs := true } true = .nein ∧
    vorsitzGeeignet false .keine { unbescholten with konkurs := true, sanierungsplanErfuellt := true } true = .offen ∧
    vorsitzGeeignet false .keine { unbescholten with gewoAusschlussgrund := true } true = .nein ∧
    vorsitzGeeignet false .keine { unbescholten with geordneteVerhaeltnisse := false } true = .nein ∧
    mitgliedGeeignet false .keine unbescholten true .ja = .offen ∧ mitgliedGeeignet false .keine unbescholten false .ja = .nein ∧
    mitgliedGeeignet false .keine unbescholten true .nein = .nein ∧
    pruefungsfolge true true = .nichtUebernehmen ∧ pruefungsfolge true false = .abberufenOderZusatzmassnahmen ∧
    vorsitzGeeignet false .ganz unbescholten false = .offen ∧ mitgliedGeeignet false .ganz unbescholten false .ja = .offen := by
  decide

/-- **Anzeige und Antrag 2027:** Änderung am 20. April 2027: die zwei Wochen enden am Dienstag, 4. Mai. Fällt das Ende auf
    Christi Himmelfahrt (6. Mai), reicht der 7. Mai. Vier Wochen ab 2. März enden am 30. März. -/
theorem bwg_ar_fristen :
    anzeigeRechtzeitig ⟨2027, 4, 20⟩ ⟨2027, 5, 4⟩ = .ja ∧ anzeigeRechtzeitig ⟨2027, 4, 20⟩ ⟨2027, 5, 5⟩ = .nein ∧
    anzeigeRechtzeitig ⟨2027, 4, 22⟩ ⟨2027, 5, 7⟩ = .ja ∧ anzeigeRechtzeitig ⟨2027, 4, 22⟩ ⟨2027, 5, 10⟩ = .nein ∧
    antragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧ antragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein ∧
    funktionRuht (some ⟨2027, 3, 10⟩) none ⟨2027, 3, 10⟩ = .ja ∧ funktionRuht none none ⟨2027, 3, 10⟩ = .offen ∧
    funktionRuht (some ⟨2027, 3, 10⟩) (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ = .nein ∧
    anzeigeRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = .offen ∧ antragRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    antragRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 29⟩ = .ja ∧ antragRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 30⟩ = .nein ∧
    funktionRuht (some ⟨2027, 3, 10⟩) none ⟨2027, 3, 9⟩ = .offen := by
  decide +kernel

/-- **Mandate:** Eine Leitung und zwei Aufsichtsräte oder vier Aufsichtsräte; ein Mandat mehr mit Genehmigung; Vereine und
    Vertreter der Republik zählen nicht, Verbund-Mandate zählen einmal. -/
theorem bwg_ar_mandate :
    mandateEingehalten true false false [leitung, ar, ar] = .ja ∧ mandateEingehalten true false false [leitung, ar, ar, ar] = .nein ∧
    mandateEingehalten true false true [leitung, ar, ar, ar] = .ja ∧ mandateEingehalten true false false [ar, ar, ar, ar] = .ja ∧
    mandateEingehalten true false false [ar, ar, ar, ar, ar] = .nein ∧ mandateEingehalten true false true [ar, ar, ar, ar, ar] = .ja ∧
    mandateEingehalten true false false [leitung, leitung] = .nein ∧ mandateEingehalten true true false [ar, ar, ar, ar, ar] = .ja ∧
    mandateEingehalten false false false [ar, ar, ar, ar, ar] = .ja ∧
    mandateEingehalten true false false [ar, ar, ar, ar, { ar with nichtGewerblich := true }] = .ja ∧
    mandateEingehalten true false false [ar, ar, ar, ar, { ar with vertreterRepublik := true }] = .ja ∧
    mandateEingehalten true false false [ar, ar, ar, { ar with verbund := some 1 }, { ar with verbund := some 1 }] = .ja ∧
    mandateEingehalten true false false [ar, ar, ar, ar, { leitung with verbund := some 1 }, { ar with verbund := some 1 }] = .nein ∧
    mandateEingehalten true false false [ar, ar, { leitung with verbund := some 1 }, { ar with verbund := some 1 }] = .ja ∧
    mandateEingehalten true false false [ar, ar, ar, { leitung with verbund := some 1 }, { ar with verbund := some 1 }] = .offen ∧
    mandateEingehalten true false true [ar, ar, ar, ar, ar, ar] = .nein := by
  decide

/-- **Wie viele Unabhängige:** Bedeutende oder börsennotierte Institute zwei, 100-vH-Töchter sonst keines; der Betriebsrat zählt
    nicht mit (Eingabe); ausgenommene Institute keines. -/
theorem bwg_ar_unabhaengige :
    unabhaengigeNoetig true false true = 2 ∧ unabhaengigeNoetig false true true = 2 ∧ unabhaengigeNoetig false false true = 0 ∧
    unabhaengigeNoetig false false false = 1 ∧ genugUnabhaengige false .keine false false false 0 = .nein ∧
    genugUnabhaengige false .keine true false false 1 = .nein ∧ genugUnabhaengige false .keine true false false 2 = .ja ∧
    genugUnabhaengige false (.teilweise .wechselstube) false false false 0 = .ja ∧ genugUnabhaengige true .keine false false false 0 = .offen ∧
    genugUnabhaengige true .keine false false false 1 = .ja ∧
    genugUnabhaengige false .keine false true false 1 = .nein := by
  decide

/-- **Unabhängig:** Ohne Merkmal ja; die Frist von fünf Jahren ist am letzten Tag offen; beim ersten unabhängigen Mitglied hilft
    kein Nachweis; der Betriebsrat ohne höheres Management ist nicht schon als Angestellter ausgeschlossen. -/
theorem bwg_ar_unabhaengig :
    unabhaengig leer ⟨2027, 6, 1⟩ true false = .ja ∧
    unabhaengig { leer with geschaeftsleiterBis := some ⟨2022, 6, 1⟩ } ⟨2027, 5, 31⟩ true false = .nein ∧
    unabhaengig { leer with geschaeftsleiterBis := some ⟨2022, 6, 1⟩ } ⟨2027, 6, 1⟩ true false = .offen ∧
    unabhaengig { leer with geschaeftsleiterBis := some ⟨2022, 6, 1⟩ } ⟨2027, 6, 2⟩ true false = .ja ∧
    unabhaengig { leer with jahreImOrgan := 11 } ⟨2027, 6, 1⟩ false false = .ja ∧
    unabhaengig { leer with jahreImOrgan := 12 } ⟨2027, 6, 1⟩ false false = .nein ∧
    unabhaengig { leer with jahreImOrgan := 12 } ⟨2027, 6, 1⟩ false true = .ja ∧
    unabhaengig { leer with jahreImOrgan := 12 } ⟨2027, 6, 1⟩ true true = .nein ∧
    unabhaengig { leer with angestellter := true, betriebsratEntsandt := true } ⟨2027, 6, 1⟩ true false = .ja ∧
    unabhaengig { leer with angestellter := true } ⟨2027, 6, 1⟩ true false = .nein ∧
    unabhaengig { leer with angestellter := true, betriebsratEntsandt := true, hoeheresManagement := true } ⟨2027, 6, 1⟩ true false = .nein ∧
    unabhaengig { leer with vertragspartnerBis := some ⟨2027, 1, 1⟩ } ⟨2027, 6, 1⟩ false false = .nein ∧
    merkmalTrifftZu { leer with hoeheresManagementBis := some ⟨2024, 6, 1⟩ } ⟨2027, 5, 31⟩ = .ja ∧
    merkmalTrifftZu { leer with hoeheresManagementBis := some ⟨2024, 6, 1⟩ } ⟨2027, 6, 1⟩ = .offen ∧
    merkmalTrifftZu { leer with hoeheresManagementBis := some ⟨2024, 6, 1⟩ } ⟨2027, 6, 2⟩ = .nein ∧
    merkmalTrifftZu { leer with pruefungBis := some ⟨2024, 6, 1⟩ } ⟨2027, 5, 31⟩ = .ja ∧
    merkmalTrifftZu { leer with pruefungBis := some ⟨2024, 6, 1⟩ } ⟨2027, 6, 1⟩ = .offen ∧
    merkmalTrifftZu { leer with pruefungBis := some ⟨2024, 6, 1⟩ } ⟨2027, 6, 2⟩ = .nein ∧
    merkmalTrifftZu { leer with vertragspartnerBis := some ⟨2026, 6, 1⟩ } ⟨2027, 5, 31⟩ = .ja ∧
    merkmalTrifftZu { leer with vertragspartnerBis := some ⟨2026, 6, 1⟩ } ⟨2027, 6, 1⟩ = .offen ∧
    merkmalTrifftZu { leer with vertragspartnerBis := some ⟨2026, 6, 1⟩ } ⟨2027, 6, 2⟩ = .nein ∧
    merkmalTrifftZu { leer with beherrschenderAnteilseigner := true } ⟨2027, 6, 1⟩ = .ja ∧
    merkmalTrifftZu { leer with wesentlicheBeziehung := true } ⟨2027, 6, 1⟩ = .ja ∧
    merkmalTrifftZu { leer with beimAnteilseigner := true } ⟨2027, 6, 1⟩ = .ja ∧
    merkmalTrifftZu { leer with zusatzzahlungen := true } ⟨2027, 6, 1⟩ = .ja ∧
    merkmalTrifftZu { leer with naheFamilie := true } ⟨2027, 6, 1⟩ = .ja ∧
    unabhaengig { leer with geschaeftsleiterBis := some ⟨2022, 6, 1⟩ } ⟨2027, 6, 1⟩ false true = .ja ∧
    unabhaengig { leer with geschaeftsleiterBis := some ⟨2022, 6, 1⟩ } ⟨2027, 6, 1⟩ false false = .offen ∧
    unabhaengig { leer with geschaeftsleiterBis := some ⟨2022, 6, 1⟩ } ⟨2027, 6, 1⟩ true true = .offen := by
  decide +kernel

end AustrianLawLean.BWG.Aufsichtsrat
