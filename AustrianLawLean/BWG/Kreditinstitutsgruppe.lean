import AustrianLawLean.BWG.SorgfaltGeltung

/-!
# Kreditinstitutsgruppe: wann sie vorliegt, wer verantwortlich ist, wer konsolidiert beaufsichtigt (§ 30 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 30 (`NOR40281359`).

Zitate:
* **§ 30 BWG:**
  * § 30 Abs 1 Satz 1: „Eine Kreditinstitutsgruppe liegt vor, wenn ein übergeordnetes Kreditinstitut, eine übergeordnete Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft mit Sitz im Inland bei einem oder mehreren Kreditinstituten, in einem Mitgliedstaat oder Drittland zugelassenen CRR-Kreditinstituten, Finanzinstituten, CRR-Finanzinstituten, Wertpapierfirmen, CRR-Wertpapierfirmen oder Anbietern von Nebendienstleistungen (nachgeordnete Institute) mit Sitz im Inland oder Ausland“
  * § 30 Abs 1 Z 1: „die gesetzlichen Voraussetzungen gemäß § 244 Abs. 1 UGB für die Erstellung eines Konzernabschlusses erfüllt,“
  * § 30 Abs 1 Z 2: „über die Mehrheit der Stimmrechte der Gesellschaft verfügt,“
  * § 30 Abs 1 Z 3: „das Recht besitzt, die Mehrheit der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans zu bestellen oder abzuberufen, und gleichzeitig Gesellschafter ist,“
  * § 30 Abs 1 Z 5: „beherrschenden Einfluss ausüben kann oder tatsächlich ausübt,“
  * § 30 Abs 1 Z 6: „auf Grund eines Vertrages mit einem oder mehreren Gesellschaftern des Unternehmens das Recht zur Entscheidung besitzt, wie Stimmrechte der Gesellschafter, soweit sie mit seinen eigenen Stimmrechten zur Erreichung der Mehrheit aller Stimmen erforderlich sind, bei Bestellung oder Abberufung der Mehrheit der Mitglieder des Leitungs- oder eines Aufsichtsorgans auszuüben sind, oder“
  * § 30 Abs 1 Z 7: „eine Beteiligung gemäß Art. 4 Abs. 1 Nummer 35 der Verordnung (EU) Nr. 575/2013 am nachgeordneten Institut hält, und diese Beteiligung von einem gruppenangehörigen Unternehmen gemeinsam mit einem oder mehreren Unternehmen geleitet wird, die nicht der Kreditinstitutsgruppe angehören, wenn die Haftung der betreffenden Unternehmen auf ihren Kapitalanteil beschränkt ist.“
  * § 30 Abs 1 Schlussteil Satz 1: „Als Finanzinstitute im Sinne dieser Bestimmung gelten auch Unternehmen, die als gemeinnützige Bauvereinigungen anerkannt sind, und Unternehmen, die gemäß Art. 2 Abs. 5 der Richtlinie 2013/36/EU dauernd von der Anwendung der für Kreditinstitute geltenden Richtlinien ausgeschlossen sind.“
  * § 30 Abs 1 Schlussteil Satz 2: „Zentralbanken der Mitgliedstaaten gelten nicht als Finanzinstitute.“
  * § 30 Abs 2 Satz 1: „Ergänzend zu Abs. 1 liegt eine Kreditinstitutsgruppe vor, wenn“
  * § 30 Abs 2 Z 1 Satz 1: „eine Mutterfinanzholdinggesellschaft, gemischte Mutterfinanzholdinggesellschaft, EU-Mutterfinanzholdinggesellschaft oder gemischte EU-Mutterfinanzholdinggesellschaft ihren Sitz in einem anderen Mitgliedstaat hat und“
  * § 30 Abs 2 Z 1 lit a: „dieser Gesellschaft mindestens ein CRR-Kreditinstitut mit Sitz im Inland nachgeordnet ist (Abs. 1 Z 1 bis 7), und“
  * § 30 Abs 2 Z 1 lit b: „das nachgeordnete CRR-Kreditinstitut mit Sitz im Inland oder die nachgeordneten CRR-Kreditinstitute mit Sitz im Inland gemeinsam eine höhere Bilanzsumme hat oder haben, als die in einem anderen Mitgliedstaat zugelassenen gruppenangehörigen CRR-Kreditinstitute gemeinsam;“
  * § 30 Abs 2 Z 3 Satz 1: „eine Konsolidierung gemäß Art. 18 Abs. 3 oder 6 der Verordnung (EU) Nr. 575/2013 notwendig ist und ein gruppenangehöriges CRR-Kreditinstitut mit Sitz im Inland oder die gruppenangehörigen CRR-Kreditinstitute mit Sitz im Inland gemeinsam eine höhere Bilanzsumme hat oder haben, als die in einem anderen Mitgliedstaat zugelassenen gruppenangehörigen CRR-Kreditinstitute gemeinsam.“
  * § 30 Abs 2a Satz 1: „Auf Finanzinstitute und Anbieter von Nebendienstleistungen, die Kreditinstituten gemäß § 1 Abs. 1, auf die die Bestimmungen der Verordnung (EU) Nr. 575/2013 gemäß § 3 keine Anwendung finden, nachgeordnet sind, müssen die Bestimmungen dieses Bundesgesetzes, die für Kreditinstitutsgruppen gelten, nicht angewendet werden, wenn“
  * § 30 Abs 2a Z 1: „deren Bilanzsumme entweder kleiner ist als zehn Millionen Euro oder weniger als 1 vH der Bilanzsumme des übergeordneten Kreditinstitutes beträgt, wobei jeweils auf den kleineren der beiden Beträge abzustellen ist, oder“
  * § 30 Abs 2a Z 2: „deren Bilanzsumme weniger als 1 vH der Bilanzsumme des übergeordneten Kreditinstitutes beträgt und das betreffende Unternehmen für die Ziele der Bankaufsicht nur von untergeordneter Bedeutung ist.“
  * § 30 Abs 2a Schlussteil: „Erfüllen mehrere nachgeordnete Institute die Voraussetzungen der Z 1 oder 2 und sind diese zusammengenommen für die Ziele der Aufsicht über Kreditinstitute nicht von untergeordneter Bedeutung, so sind die Bestimmungen dieses Bundesgesetzes, die für Kreditinstitutsgruppen gelten, anzuwenden.“
  * § 30 Abs 3 Satz 1: „Mittelbar gehaltene Beteiligungen sind nur einzubeziehen, wenn sie über ein Tochterunternehmen gemäß Art. 4 Abs. 1 Nummer 16 der Verordnung (EU) Nr. 575/2013 gehalten werden.“
  * § 30 Abs 3 Satz 2: „§ 244 Abs. 4 und 5 UGB ist anzuwenden.“
  * § 30 Abs 4 Satz 1: „Eine Kreditinstitutsgruppe liegt hinsichtlich folgender übergeordneter Institute nicht vor:“
  * § 30 Abs 4 Z 1: „Das Kreditinstitut mit Sitz im Inland ist gleichzeitig einem anderen Kreditinstitut, einer anderen Finanzholdinggesellschaft oder einer anderen gemischten Finanzholdinggesellschaft, jeweils mit Sitz im Inland, nachgeordnet;“
  * § 30 Abs 4 Z 3: „das Kreditinstitut mit Sitz im Inland, ausgenommen die Zentralorganisation, ist Mitglied eines Kreditinstitute-Verbundes (§ 30a).“
  * § 30 Abs 5 Satz 1: „Übergeordnetes Kreditinstitut einer Kreditinstitutsgruppe ist jenes Kreditinstitut mit Sitz im Inland, das selbst keinem anderen gruppenangehörigen Kreditinstitut mit Sitz im Inland nachgeordnet ist.“
  * § 30 Abs 5 Satz 2: „Erfüllen mehrere Kreditinstitute diese Voraussetzung, so gilt dasjenige von ihnen als übergeordnetes Kreditinstitut, das die höchste Bilanzsumme hat.“
  * § 30 Abs 6 Satz 1: „Für die Einhaltung der Bestimmungen dieses Bundesgesetzes, die für die Kreditinstitutsgruppe gelten, ist verantwortlich:“
  * § 30 Abs 6 Z 1: „Das Kreditinstitut, das gegenüber der FMA gemäß § 7b Abs. 6 Z 4 benannt wurde,“
  * § 30 Abs 6 Z 2: „die von der FMA als konsolidierende Aufsichtsbehörde gemäß § 7b Abs. 5 konzessionierte Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft,“
  * § 30 Abs 6 Z 3: „die von der FMA als konsolidierende Aufsichtsbehörde gemäß § 7b Abs. 8 Z 4 benannte Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft oder das von der FMA als konsolidierende Behörde gemäß § 7b Abs. 8 Z 4 benannte CRR-Institut oder“
  * § 30 Abs 6 Z 4: „falls keiner der in den Z 1 bis 3 genannten Fälle vorliegt, das übergeordnete Kreditinstitut gemäß Abs. 5, wenn die FMA die konsolidierende Aufsichtsbehörde für die Kreditinstitutsgruppe ist.“
  * § 30 Abs 7 Satz 1: „Die Institute der Kreditinstitutsgruppe haben angemessene interne Verwaltungs-, Rechnungs- und Kontrollverfahren einzurichten, um dem gemäß Abs. 6 verantwortlichen Unternehmen alle für die Konsolidierung erforderlichen Unterlagen übermitteln und Auskünfte erteilen zu können.“
  * § 30 Abs 7 Satz 2: „Sie haben einander insbesondere alle erforderlich erscheinenden Informationen zu geben, um für die Kreditinstitutsgruppe und die ihr angehörenden Institute eine angemessene Risikoerfassung, -beurteilung, -begrenzung, -steuerung und -überwachung im Sinne der §§ 39 bis 39b und die bankbetrieblich erforderliche Erfassung, Ermittlung und Auswertung von Kreditrisiken sicherzustellen.“
  * § 30 Abs 7 Satz 3: „Die im ersten und zweiten Satz angeführten Anforderungen gelten nicht für Institute einer Kreditinstitutsgruppe, die nicht diesem Bundesgesetz oder der Richtlinie 2013/36/EU unterliegen und für die das gemäß Abs. 6 verantwortliche Unternehmen der FMA nachweisen kann, dass die Erfüllung dieser Anforderungen aufgrund der gesetzlichen Bestimmungen des Drittlandes, in dem das betroffene Institut seinen Sitz hat, nicht zulässig ist.“
  * § 30 Abs 7 Satz 4: „Institute der Kreditinstitutsgruppe, die nicht diesem Bundesgesetz oder der Richtlinie 2013/36/EU unterliegen, haben jedenfalls ihre branchenspezifischen Anforderungen auf Einzelbasis zu einzuhalten.“
  * § 30 Abs 7 Satz 5: „Ferner haben Unternehmen, an denen ein Kreditinstitut oder ein gemäß Abs. 6 verantwortliches Unternehmen beteiligt ist, Auskünfte über jene Beteiligungen zu erteilen, die zur Feststellung der Konsolidierungspflicht des gemäß Abs. 6 verantwortlichen Unternehmens in Bezug auf indirekte Beteiligungen erforderlich sind.“
  * § 30 Abs 7a: „Die in § 5 Abs. 1 Z 6 bis 9a, Abs. 1a und 1b sowie § 28a Abs. 3, 5 und 6 bis 6d festgelegten Anforderungen sind auch auf die Geschäftsleiter und Mitglieder des Aufsichtsrates oder des sonst nach Gesetz oder Satzung zuständigen Aufsichtsorgans von Finanzholdinggesellschaften und gemischten Finanzholdinggesellschaften anzuwenden; bei Finanzholdinggesellschaften und gemischten Finanzholdinggesellschaften, die nicht gemäß § 7b oder Art. 21a der Richtlinie 2013/36/EU konzessioniert sind, gilt dabei jedoch, dass die in § 5 Abs. 1 Z 6 bis 9a und § 28a Abs. 3 und 5 festgelegten Anforderungen unter Beachtung der Unterschiede in Bezug auf Geschäftsmodell und Organisation entsprechend anzuwenden sind.“
  * § 30 Abs 7b: „Kreditinstitute mit Sitz im Inland haben die Untergrenze gemäß Art. 92 Abs. 3 der Verordnung (EU) Nr. 575/2013 nicht auf Ebene des Einzelinstituts anzuwenden, wenn diese Untergrenze auf Basis des konsolidierten Gesamtrisikobetrags vom verantwortlichen Unternehmen gemäß Abs. 6 eingehalten wird.“
  * § 30 Abs 8 Satz 1: „Das gemäß Abs. 6 verantwortliche Unternehmen hat die Informationsübermittlung und Auskunftserteilung durch die nachgeordneten Institute, eine übergeordnete Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft sicherzustellen.“
  * § 30 Abs 8 Satz 2: „Kommt die übergeordnete Holdinggesellschaft ihrer Informationspflicht gemäß Abs. 7 nicht nach, so hat das gemäß Abs. 6 verantwortliche Unternehmen dies der FMA anzuzeigen.“
  * § 30 Abs 8 Satz 3: „Ist bei Erwerb einer konsolidierungspflichtigen Beteiligung die Übermittlung der für die Konsolidierung erforderlichen Auskünfte nicht sichergestellt, so darf das übergeordnete Institut diese Beteiligung nicht erwerben.“
  * § 30 Abs 8a: „Die auf einer konsolidierten Basis beaufsichtigten verbundenen Unternehmen mit Sitz im Ausland haben der FMA auf Verlangen alle für die konsolidierte Aufsicht erforderlichen Unterlagen zu übermitteln und Auskünfte zu erteilen, soweit dies zur Erfüllung der Aufgaben der FMA nach diesem Bundesgesetz oder nach der Verordnung (EU) Nr. 575/2013 erforderlich und nach dem Recht des anderen Staates zulässig ist.“
  * § 30 Abs 9: „Tochterunternehmen mit Sitz im Inland, die einer Konsolidierungspflicht gegenüber Finanzholdinggesellschaften, gemischten Finanzholdinggesellschaften, Kreditinstituten, CRR-Kreditinstituten, Wertpapierfirmen, CRR-Wertpapierfirmen, CRR-Finanzinstituten oder Finanzinstituten als Mutterunternehmen mit Sitz im Ausland unterliegen, haben dem Mutterunternehmen alle für die Konsolidierung erforderlichen Unterlagen zu übermitteln und Auskünfte zu erteilen; sie haben weiters dem Mutterunternehmen und den übrigen diesem nachgeordneten Instituten alle für die bankbetrieblich notwendige Erfassung, Ermittlung und Auswertung von Kreditrisiken erforderlichen Unterlagen zu übermitteln und Auskünfte zu erteilen.“
  * § 30 Abs 9a Satz 1: „Unterliegt ein Kreditinstitut, dessen Mutterunternehmen ein Institut, eine Finanzholdinggesellschaft oder eine gemischte Finanzholdinggesellschaft mit Sitz außerhalb der Europäischen Union ist, keiner Aufsicht auf konsolidierter Basis gemäß Teil 1 Titel II Kapitel 2 der Verordnung (EU) Nr. 575/2013, so“
  * § 30 Abs 9a Z 1: „hat die FMA zu prüfen, ob dieses Institut einer Aufsicht auf konsolidierter Basis durch die zuständige Behörde des Drittlandes unterliegt und diese Aufsicht den Grundsätzen dieses Bundesgesetzes und der Verordnung (EU) Nr. 575/2013 über die Beaufsichtigung auf konsolidierter Basis entspricht;“
  * § 30 Abs 9a Z 2 Satz 1: „hat die FMA, falls keine gleichwertige Beaufsichtigung stattfindet, die Bestimmungen dieses Bundesgesetzes und der Verordnung (EU) Nr. 575/2013 über die Beaufsichtigung auf konsolidierter Basis entsprechend auf das Kreditinstitut anzuwenden.“
  * § 30 Abs 9a Z 2 Satz 2: „In diesem Fall hat die FMA nach Konsultation der zuständigen Behörden eines Drittlandes und der EBA diese Überprüfung auf Wunsch des Mutterunternehmens, eines in der Gemeinschaft zugelassenen Unternehmens oder auf eigene Initiative vorzunehmen;“
  * § 30 Abs 9a Z 3 Satz 1: „kann die FMA, falls die Anwendung dieser Aufsichtstechnik angemessen ist und die zuständige Behörde des Drittlandes zustimmt, zur Erreichung der Ziele der Aufsicht auf konsolidierter Basis verlangen, dass eine Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft mit Sitz in der Europäischen Union gegründet wird und die Bestimmungen über die Aufsicht auf konsolidierter Basis auf den konsolidierten Abschluss dieser Holdinggesellschaft angewandt werden.“
  * § 30 Abs 9a Z 3 Satz 2: „Die Anwendung dieser Aufsichtstechnik ist von der FMA den zuständigen Behörden des Drittlandes, der Europäischen Kommission, der EBA und den zuständigen Behörden der anderen jeweils zuständigen Mitgliedstaaten mitzuteilen;“
  * § 30 Abs 9a Z 4: „berücksichtigt die FMA gemäß Art. 127 Abs. 2 der Richtlinie 2013/36/EU vorliegende allgemeine Orientierungen des Europäischen Bankenausschusses (EBC) und konsultiert hierzu die EBA, bevor sie entscheidet.“
  * § 30 Abs 10 Satz 1: „Unterlagen und Auskünfte gemäß Abs. 7 und 9 umfassen insbesondere folgende Bereiche der Konsolidierung und der bankbetrieblich notwendigen Erfassung, Ermittlung und Auswertung von Risiken, sowohl konsolidiert als auch bei den einzelnen Instituten:“
  * § 30 Abs 10 Z 1: „Aktiv- und Passivposten sowie Positionen der Ertragsrechnung,“
  * § 30 Abs 10 Z 2: „außerbilanzielle Geschäfte (Anhang I der Verordnung (EU) Nr. 575/2013),“
  * § 30 Abs 10 Z 3: „Derivate (Anhang II der Verordnung (EU) Nr. 575/2013),“
  * § 30 Abs 10 Z 4: „Eigenmittel (Teil 2 der Verordnung (EU) Nr. 575/2013),“
  * § 30 Abs 10 Z 5: „Großkredite (Teil 4 der Verordnung (EU) Nr. 575/2013),“
  * § 30 Abs 10 Z 6: „qualifizierte Beteiligungen (Teil 2 Titel IV der Verordnung (EU) Nr. 575/2013),“
  * § 30 Abs 10 Z 7: „Jahresabschluss samt Anhang und Lagebericht,“
  * § 30 Abs 10 Z 8: „Kreditregister und vergleichbare Einrichtungen im Ausland,“
  * § 30 Abs 10 Z 9: „Devisenpositionen,“
  * § 30 Abs 10 Z 10: „Positionen, die in die Konsolidierung eines Kurs-, Liquiditäts-, Zinsänderungs- oder Wertpapierrisikos einfließen,“
  * § 30 Abs 10 Z 11: „Unternehmenssteuerung (§ 39),“
  * § 30 Abs 10 Z 12: „kreditinstitutseigene Verfahren zur Bewertung der Eigenkapitalausstattung (§ 39a),“
  * § 30 Abs 10 Z 12a: „Grundsätze der Vergütungspolitik und -praktiken (§ 39b),“
  * § 30 Abs 10 Z 13: „Offenlegungspflichten (Teil 8 der Verordnung (EU) Nr. 575/2013),“
  * § 30 Abs 10 Z 14: „Liquidität (Teil 6 der Verordnung (EU) Nr. 575/2013) und“
  * § 30 Abs 10 Z 15: „Leverage (Teil 7 der Verordnung (EU) Nr. 575/2013).“
  * § 30 Abs 11 Satz 1: „Hat eine Kreditinstitutsgruppe gemäß diesem Paragraphen ein übergeordnetes Kreditinstitut gemäß Abs. 5, so ist die FMA die konsolidierende Aufsichtsbehörde für diese Kreditinstitutsgruppe; dies gilt jedoch nicht in den folgenden Fällen:“
  * § 30 Abs 11 Z 1 Satz 1: „Das übergeordnete Institut der Kreditinstitutsgruppe ist“
  * § 30 Abs 11 Z 1 lit a: „eine Mutterfinanzholdinggesellschaft, gemischte Mutterfinanzholdinggesellschaft, EU-Mutterfinanzholdinggesellschaft oder gemischte EU-Mutterfinanzholdinggesellschaft, jeweils mit Sitz im Inland, die kein nachgeordnetes CRR-Kreditinstitut mit Sitz im Inland hat, jedoch ein oder mehrere nachgeordnete CRR-Kreditinstitute oder CRR-Wertpapierfirmen mit Sitz in anderen Mitgliedstaaten;“
  * § 30 Abs 11 Z 1 lit b: „eine Mutterfinanzholdinggesellschaft, gemischte Mutterfinanzholdinggesellschaft, EU-Mutterfinanzholdinggesellschaft oder gemischte EU-Mutterfinanzholdinggesellschaft, jeweils mit Sitz im Inland, der ein oder mehrere CRR-Kreditinstitute in einem anderen Mitgliedstaat nachgeordnet ist oder sind, die gemeinsam eine höhere Bilanzsumme haben als alle nachgeordneten CRR-Kreditinstitute mit Sitz im Inland gemeinsam.“
  * § 30 Abs 11 Z 1 Schlussteil Satz 1: „Abweichend von lit. a und b ist die FMA die konsolidierende Aufsichtsbehörde in Fällen, in denen sie sich die Aufgaben und Zuständigkeiten im Einklang mit Art. 116 Abs. 1 Buchstabe b der Richtlinie 2013/36/EU übertragen lässt, weil die konsolidierte Beaufsichtigung durch eine andere zuständige Behörde im Hinblick auf die relative Bedeutung der Tätigkeiten eines Kreditinstitutes, einer Finanzholdinggesellschaft oder einer gemischten Finanzholdinggesellschaft in anderen Mitgliedstaaten oder im Hinblick auf die Notwendigkeit einer fortdauernden Beaufsichtigung auf konsolidierter Basis durch dieselbe zuständige Behörde zu gewährleisten, unangemessen wäre.“
  * § 30 Abs 11 Z 1 Schlussteil Satz 2: „Die FMA hat die Europäische Kommission und die EBA von einer gemäß Art. 111 Abs. 6 der Richtlinie 2013/36/EU getroffenen Entscheidung zu informieren.“
  * § 30 Abs 11 Z 2 Satz 1: „Wenn die FMA bei Kreditinstitutsgruppen von einer konsolidierten Beaufsichtigung absieht, weil diese im Hinblick auf die relative Bedeutung der Tätigkeiten eines Kreditinstitutes im Inland oder im Hinblick auf die Notwendigkeit, eine fortdauernde Überwachung auf konsolidierter Basis durch dieselbe zuständige Behörde zu gewährleisten, unangemessen wäre, und im Einklang mit § 77b Abs. 4 Z 2 die Aufgaben und Zuständigkeiten an eine andere zuständige Behörde überträgt.“
  * § 30 Abs 11 Z 2 Satz 2: „Die FMA hat dem EU-Mutterunternehmen, der EU-Mutterfinanzholdinggesellschaft, der gemischten EU-Mutterfinanzholdinggesellschaft oder dem Institut mit der höchsten Bilanzsumme vor Erlass des diesbezüglichen Bescheids Gelegenheit zur Stellungnahme zu geben.“
  * § 30 Abs 11 Z 2 Satz 3: „Die FMA hat die Europäische Kommission und die EBA von einer gemäß Art. 111 Abs. 6 der Richtlinie 2013/36/EU getroffenen Entscheidung zu informieren.“
  * § 30 Abs 12: „Soweit eine Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft gemäß § 7b Abs. 6a von der Pflicht zur Berücksichtigung im Konsolidierungskreis einer Kreditinstitutsgruppe ausgenommen wurde, so gilt diese Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft für die Geltungsdauer der Ausnahme gemäß § 7b Abs. 6a nicht mehr als Mitglied der Kreditinstitutsgruppe gemäß diesem Paragraphen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze; Justiz, VwGH, VfGH): „BWG §30“ und „BWG 1993 §30“. Die Volltextsuche ist nicht gemacht.
* **VwGH Ra 2021/02/0068:** »Gemäß § 30 Abs. 1 zweiter Satz BWG 1993 gelten gemeinnützige Bauvereinigungen als Finanzinstitute im Sinne dieser Bestimmung.« Sie sind in den Konsolidierungskreis einzubeziehen (das Modell führt sie als eigene Unternehmensart).
* **VwGH 2011/17/0187:** »§ 30 und § 2 Z 27 BWG enthalten lediglich Definitionen«; sie können allein nicht im Sinn des § 70 Abs. 4 BWG verletzt werden.
* **OGH RS0120402:** zur Zuständigkeit des Kartellgerichts für Vereinbarungen in einer Kreditinstitutsgruppe im Sinn des § 30 Abs 2a (alte Fassung, Kartellrecht; nicht modelliert).

## Spannungen

### Holding als übergeordnetes Institut eines Kreditinstituts

**Art:** Wortlaut

**Wortlaut:** § 30 Abs 11 setzt „ein übergeordnetes Kreditinstitut gemäß Abs. 5“ voraus und nimmt davon in Z 1 Fälle aus, in denen „Das übergeordnete Institut der Kreditinstitutsgruppe“ eine Mutterfinanzholdinggesellschaft ist.

**Rechtsprechung:** Keine gefunden.

**Modell:** Die Holding-Fälle werden wie geschrieben als Ausnahmen gerechnet (`fmaKonsolidierend`); ob das übergeordnete Institut dabei eine Holding ist, ist Eingabe über den Fall.

## Befunde

Keine.

**Annahmen:** Bilanzsummen in Cent; 1 vH wird abgerundet. Die Verbindungsmerkmale der Z 1 bis 7, die Sitze und die Bewertungen sind Eingaben. Die Verweise auf § 244 UGB und die CRR werden nicht nachgerechnet.

## Nicht modelliert

* @nicht-modelliert p30/abs3/satz2: Anwendung des § 244 Abs 4 und 5 UGB auf die Zurechnung; Inhalt dort.
* @nicht-modelliert p30/abs7/satz5: Auskunftspflicht beteiligter Unternehmen über indirekte Beteiligungen, Informationspflicht ohne eigene Folge im Gesetz.
* @nicht-modelliert p30/abs8/satz1: Organisationspflicht, die Auskünfte sicherzustellen; kein Maßstab.
* @nicht-modelliert p30/abs8a, p30/abs9: Auskunftspflichten von Unternehmen im Ausland und von inländischen Töchtern gegenüber ausländischen Müttern; Informationsfluss ohne Rechtsfolge im BWG.
* @nicht-modelliert p30/abs9a/z2/satz2, p30/abs9a/z3/satz1, p30/abs9a/z3/satz2, p30/abs9a/z4: Verfahren und Ermessen der FMA (Anhörung, Gründung einer Holding in der EU, Mitteilungen, Orientierungen des EBC).
* @nicht-modelliert p30/abs10/satz1, p30/abs10/z1, p30/abs10/z2, p30/abs10/z3, p30/abs10/z4, p30/abs10/z5, p30/abs10/z6, p30/abs10/z7, p30/abs10/z8, p30/abs10/z9, p30/abs10/z10, p30/abs10/z11, p30/abs10/z12, p30/abs10/z12a, p30/abs10/z13, p30/abs10/z14, p30/abs10/z15: Aufzählung („insbesondere“) der Bereiche, zu denen Unterlagen zu übermitteln sind; ohne Rechtsfolge je Punkt.
* @nicht-modelliert p30/abs11/z1/s1/satz2, p30/abs11/z2/satz2, p30/abs11/z2/satz3: Mitteilungen und Anhörung durch die FMA.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30 BWG: wann eine Kreditinstitutsgruppe vorliegt, übergeordnetes und verantwortliches Institut, konsolidierende Aufsicht | `bwg_gruppe_abs1`, `bwg_gruppe_abs2`, `bwg_gruppe_klein`, `bwg_gruppe_uebergeordnet`, `bwg_gruppe_verantwortung`, `bwg_gruppe_pflichten`

namespace AustrianLawLean.BWG.Kreditinstitutsgruppe

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.SorgfaltGeltung

/-! ## Wann eine Gruppe vorliegt (Abs 1) -/

/-- Wer an der Spitze steht. -/
inductive Spitze where
  /-- Kreditinstitut. -/
  | kreditinstitut
  /-- Finanzholdinggesellschaft oder gemischte Finanzholdinggesellschaft. -/
  | holding
  /-- Anderes Unternehmen. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Art des Unternehmens darunter. -/
inductive Nachgeordnet where
  /-- Kreditinstitut, CRR-Kreditinstitut, Finanz- oder CRR-Finanzinstitut, Wertpapierfirma oder CRR-Wertpapierfirma,
      Anbieter von Nebendienstleistungen. -/
  | genannt
  /-- Anerkannte gemeinnützige Bauvereinigung (gilt als Finanzinstitut). -/
  | bauvereinigung
  /-- Nach Art 2 Abs 5 RL 2013/36/EU dauernd ausgenommenes Unternehmen (gilt als Finanzinstitut). -/
  | richtlinienAusgenommen
  /-- Zentralbank eines Mitgliedstaats (gilt nicht als Finanzinstitut). -/
  | zentralbank
  /-- Anderes Unternehmen. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ist das Unternehmen ein nachgeordnetes Institut im Sinn des Abs 1?
    * @key p30/abs1/s1/satz1
    * @key p30/abs1/s1/satz2 -/
def istNachgeordnetesInstitut : Nachgeordnet → Bool
  | .genannt => true
  | .bauvereinigung => true
  | .richtlinienAusgenommen => true
  | .zentralbank => false
  | .sonstiges => false

/-- Die Verbindung zwischen Spitze und Unternehmen (Z 1 bis 3 und 5 bis 7). -/
structure Bande where
  /-- Z 1: Voraussetzungen des § 244 Abs 1 UGB für einen Konzernabschluss erfüllt. -/
  konzernabschluss244 : Bool
  /-- Z 2: Mehrheit der Stimmrechte. -/
  stimmrechtsmehrheit : Bool
  /-- Z 3: Recht, die Mehrheit eines Organs zu bestellen oder abzuberufen. -/
  organbestellrecht : Bool
  /-- Z 3: zugleich Gesellschafter. -/
  gesellschafter : Bool
  /-- Z 5: beherrschenden Einfluss ausüben kann oder ausübt. -/
  beherrschenderEinfluss : Bool
  /-- Z 6: vertragliches Recht, über die Stimmabgabe bei der Organbestellung zu entscheiden. -/
  stimmbindungsvertrag : Bool
  /-- Z 7: Beteiligung nach Art 4 Abs 1 Nr 35 CRR. -/
  beteiligung : Bool
  /-- Z 7: gemeinsame Leitung durch gruppenangehörige und gruppenfremde Unternehmen. -/
  gemeinsameLeitung : Bool
  /-- Z 7: Haftung auf den Kapitalanteil beschränkt. -/
  haftungBeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Keine Verbindung. -/
def keineBande : Bande := ⟨false, false, false, false, false, false, false, false, false⟩

/-- Besteht eine Verbindung nach Z 1 bis 7? Eine Ziffer genügt.
    * @key p30/abs1/z1
    * @key p30/abs1/z2
    * @key p30/abs1/z3
    * @key p30/abs1/z5
    * @key p30/abs1/z6
    * @key p30/abs1/z7 -/
def verbunden (b : Bande) : Bool :=
  b.konzernabschluss244 || b.stimmrechtsmehrheit || (b.organbestellrecht && b.gesellschafter) ||
  b.beherrschenderEinfluss || b.stimmbindungsvertrag || (b.beteiligung && b.gemeinsameLeitung && b.haftungBeschraenkt)

/-- Liegt nach Abs 1 eine Kreditinstitutsgruppe vor? `spitzeImInland`: Sitz der Spitze in Österreich.
    Liegt sie nicht vor, kann sie nach Abs 2 vorliegen, deshalb bleibt es dann `offen`. Bei `nein` der Bedingungen wird
    nur gesagt, dass Abs 1 nichts ergibt.
    * @key p30/abs1/satz1 -/
def gruppeAbs1 (spitze : Spitze) (spitzeImInland : Bool) (n : Nachgeordnet) (b : Bande) : Bool :=
  (spitze == .kreditinstitut || spitze == .holding) && spitzeImInland && istNachgeordnetesInstitut n && verbunden b

/-! ## Ergänzende Fälle (Abs 2) -/

/-- Liegt nach Abs 2 Z 1 eine Gruppe vor? Mutter-Finanzholding in einem anderen Mitgliedstaat, darunter ein CRR-Kreditinstitut
    mit Sitz im Inland, und die inländischen haben zusammen eine **höhere** Bilanzsumme als die im anderen Mitgliedstaat.
    Bilanzsummen in Cent.
    * @key p30/abs2/satz1
    * @key p30/abs2/z1/satz1
    * @key p30/abs2/z1/lita
    * @key p30/abs2/z1/litb -/
def gruppeHoldingImAusland (mutterImAnderenMitgliedstaat inlandsKiNachgeordnet : Bool) (inlandsSumme auslandsSumme : Nat) : Bool :=
  mutterImAnderenMitgliedstaat && inlandsKiNachgeordnet && decide (auslandsSumme < inlandsSumme)

/-- Liegt nach Abs 2 Z 3 eine Gruppe vor? Konsolidierung nach Art 18 Abs 3 oder 6 CRR nötig und die inländischen haben eine
    höhere Bilanzsumme.
    * @key p30/abs2/z3/satz1 -/
def gruppeKonsolidierungAbs18 (noetig inlandsKi : Bool) (inlandsSumme auslandsSumme : Nat) : Bool :=
  noetig && inlandsKi && decide (auslandsSumme < inlandsSumme)

/-- Die Kreditinstitutsgruppe insgesamt: Abs 1 oder Abs 2, aber nicht, wenn Abs 4 sie ausschließt (`ausgeschlossen4`) und nicht,
    wenn es ein Kreditinstitute-Verbund ist (§ 30a Abs 2, `verbundStattGruppe`). Nur wo § 30 für das Institut gilt.
    * @key p30/abs2/z3/satz2
    * @key p30a/abs2 -/
def liegtVor (investment : Bool) (u : Umfang) (nachAbs1 nachAbs2 ausgeschlossen4 verbundStattGruppe : Bool) : Wertung :=
  nurWennGilt investment u .gruppe
    (if (nachAbs1 || nachAbs2) && !ausgeschlossen4 && !verbundStattGruppe then .ja else .nein)

/-! ## Keine Pflicht für kleine Nachgeordnete (Abs 2a) -/

/-- Die Schwelle der Z 1: der kleinere von zehn Millionen Euro und 1 vH der Bilanzsumme des übergeordneten Kreditinstituts
    (Cent; `bilanzSpitze / 100` als 1 vH, abgerundet). -/
def schwelleZ1 (bilanzSpitze : Nat) : Nat := min 1000000000 (bilanzSpitze / 100)

/-- Dürfen die Gruppenbestimmungen für dieses nachgeordnete Finanzinstitut oder diesen Anbieter von Nebendienstleistungen
    unangewendet bleiben? `uebergeordneterOhneCrr`: Das übergeordnete Institut ist nach § 3 von der CRR ausgenommen.
    `untergeordnet`: für die Ziele der Aufsicht nur von untergeordneter Bedeutung (Z 2). `mehrereZusammenWichtig`:
    mehrere erfüllen Z 1 oder 2 und sind zusammen nicht untergeordnet (Schlussteil). Bilanzsummen in Cent.
    * @key p30/abs2a/satz1
    * @key p30/abs2a/z1
    * @key p30/abs2a/z2
    * @key p30/abs2a/s1 -/
def darfUnangewendetBleiben (uebergeordneterOhneCrr istFinanzOderNeben : Bool) (bilanz bilanzSpitze : Nat)
    (untergeordnet mehrereZusammenWichtig : Wertung) : Wertung :=
  if !(uebergeordneterOhneCrr && istFinanzOderNeben) then .nein
  else
    let z1 := decide (bilanz < schwelleZ1 bilanzSpitze)
    let z2 : Wertung := if decide (bilanz * 100 < bilanzSpitze) then untergeordnet else .nein
    ((if z1 then .ja else z2).und mehrereZusammenWichtig.nicht)

/-! ## Mittelbare Beteiligungen (Abs 3) -/

/-- Wird eine mittelbar gehaltene Beteiligung einbezogen? Nur, wenn sie über ein Tochterunternehmen gehalten wird.
    * @key p30/abs3/satz1 -/
def mittelbarEinbeziehen (ueberTochterunternehmen : Bool) : Wertung := if ueberTochterunternehmen then .offen else .nein

/-! ## Wann keine Gruppe vorliegt (Abs 4) -/

/-- Liegt nach Abs 4 hinsichtlich dieses übergeordneten Instituts keine Gruppe vor? Z 1: Es ist ein inländisches
    Kreditinstitut, das selbst einem inländischen Kreditinstitut oder einer inländischen (gemischten) Finanzholding nachgeordnet
    ist. Z 3: inländisches Kreditinstitut, nicht die Zentralorganisation, Mitglied eines Verbundes. Z 2 ist aufgehoben.
    * @key p30/abs4/satz1
    * @key p30/abs4/z1
    * @key p30/abs4/z3 -/
def ausgeschlossenAbs4 (inlandsKi selbstNachgeordnetImInland verbundMitglied zentralorganisation : Bool) : Bool :=
  inlandsKi && (selbstNachgeordnetImInland || (verbundMitglied && !zentralorganisation))

/-! ## Übergeordnetes Kreditinstitut (Abs 5) -/

/-- Ein gruppenangehöriges Kreditinstitut mit Sitz im Inland. -/
structure Mitglied where
  /-- Kennung. -/
  name : Nat
  /-- Einem anderen gruppenangehörigen inländischen Kreditinstitut nachgeordnet. -/
  nachgeordnet : Bool
  /-- Bilanzsumme in Cent. -/
  bilanzsumme : Nat
  deriving DecidableEq, Repr

/-- Die Kandidaten nach Satz 1: selbst keinem anderen inländischen Gruppeninstitut nachgeordnet. -/
def kandidaten (l : List Mitglied) : List Mitglied := l.filter (fun m => !m.nachgeordnet)

/-- Das übergeordnete Kreditinstitut: das einzige, sonst das mit der höchsten Bilanzsumme; bei gleicher Höchstsumme und ohne
    Kandidaten regelt das Gesetz nichts (`none`).
    * @key p30/abs5/satz1
    * @key p30/abs5/satz2 -/
def uebergeordnet (l : List Mitglied) : Option Nat :=
  match (kandidaten l).filter (fun m => (kandidaten l).all (fun n => decide (n.bilanzsumme ≤ m.bilanzsumme))) with
  | [m] => some m.name
  | _ => none

/-! ## Verantwortliches Unternehmen (Abs 6) -/

/-- Wer für die Gruppenbestimmungen verantwortlich ist. -/
inductive Verantwortlich where
  /-- Das nach § 7b Abs 6 Z 4 benannte Kreditinstitut (Z 1). -/
  | benanntesKreditinstitut
  /-- Die nach § 7b Abs 5 konzessionierte (gemischte) Finanzholding (Z 2). -/
  | konzessionierteHolding
  /-- Die oder das nach § 7b Abs 8 Z 4 benannte Holding oder CRR-Institut (Z 3). -/
  | nachAbs8Benannt
  /-- Das übergeordnete Kreditinstitut (Z 4). -/
  | uebergeordnetesKreditinstitut
  /-- Keine der Ziffern greift. -/
  | offen
  deriving DecidableEq, Repr

/-- Das verantwortliche Unternehmen in der Reihenfolge der Ziffern: Z 4 nur, wenn keine der Z 1 bis 3 vorliegt **und** die FMA
    die konsolidierende Aufsichtsbehörde ist.
    * @key p30/abs6/satz1
    * @key p30/abs6/z1
    * @key p30/abs6/z2
    * @key p30/abs6/z3
    * @key p30/abs6/z4 -/
def verantwortlich (z1 z2 z3 fmaKonsolidierend : Bool) : Verantwortlich :=
  if z1 then .benanntesKreditinstitut
  else if z2 then .konzessionierteHolding
  else if z3 then .nachAbs8Benannt
  else if fmaKonsolidierend then .uebergeordnetesKreditinstitut
  else .offen

/-! ## Pflichten (Abs 7, 7b, 8, 12) -/

/-- Muss das Gruppeninstitut die internen Verfahren für Auskünfte und Informationsaustausch einrichten (Sätze 1 und 2)?
    Nicht, wenn es weder dem BWG noch der Richtlinie 2013/36/EU unterliegt **und** das verantwortliche Unternehmen der FMA
    nachweisen kann, dass das Drittlandsrecht die Erfüllung nicht zulässt.
    * @key p30/abs7/satz1
    * @key p30/abs7/satz2
    * @key p30/abs7/satz3 -/
def verfahrenPflicht (unterliegtBwgOderRichtlinie : Bool) (unzulaessigNachgewiesen : Wertung) : Wertung :=
  if unterliegtBwgOderRichtlinie then .ja else unzulaessigNachgewiesen.nicht

/-- Muss das Gruppeninstitut seine branchenspezifischen Anforderungen auf Einzelbasis einhalten? Das Gesetz sagt es jedenfalls
    für Institute außerhalb von BWG und Richtlinie.
    * @key p30/abs7/satz4 -/
def branchenanforderungenEinzeln (unterliegtBwgOderRichtlinie : Bool) : Wertung :=
  if unterliegtBwgOderRichtlinie then .offen else .ja

/-- Muss das Kreditinstitut mit Sitz im Inland die Untergrenze des Art 92 Abs 3 CRR auf Einzelebene anwenden? Nein, wenn das
    verantwortliche Unternehmen sie konsolidiert einhält.
    * @key p30/abs7b -/
def untergrenzeEinzeln (konsolidiertEingehalten : Bool) : Wertung := if konsolidiertEingehalten then .nein else .offen

/-- Muss das verantwortliche Unternehmen der FMA anzeigen, dass die übergeordnete Holding ihre Informationspflicht nicht erfüllt?
    * @key p30/abs8/satz2 -/
def anzeigeHolding (holdingErfuelltNicht : Bool) : Wertung := if holdingErfuelltNicht then .ja else .offen

/-- Darf das übergeordnete Institut eine konsolidierungspflichtige Beteiligung erwerben, was die Auskünfte angeht? `nein`, wenn
    deren Übermittlung nicht sichergestellt ist; sonst offen, weil andere Regeln entscheiden (§ 20c).
    * @key p30/abs8/satz3 -/
def beteiligungErwerbbar (auskuenfteSichergestellt : Bool) : Wertung := if auskuenfteSichergestellt then .offen else .nein

/-- Ist die ausgenommene Holding noch Mitglied der Gruppe? Nicht, solange die Ausnahme nach § 7b Abs 6a gilt.
    * @key p30/abs12 -/
def holdingMitglied (ausgenommen7bAbs6a : Bool) (sonstMitglied : Bool) : Bool := sonstMitglied && !ausgenommen7bAbs6a

/-- Wie die Anforderungen an Geschäftsleiter und Aufsichtsrat auf eine Holding anzuwenden sind. -/
inductive Anwendung where
  /-- Unmittelbar. -/
  | unmittelbar
  /-- Nur entsprechend. -/
  | entsprechend
  deriving DecidableEq, Repr

/-- Gelten die Anforderungen an Geschäftsleiter und Aufsichtsrat (§ 5 Abs 1 Z 6 bis 9a, Abs 1a, 1b, § 28a Abs 3, 5, 6 bis 6d)
    auch bei einer (gemischten) Finanzholding? `konzessioniert`: nach § 7b oder Art 21a RL 2013/36/EU; sonst sind
    § 5 Abs 1 Z 6 bis 9a und § 28a Abs 3 und 5 nur entsprechend anzuwenden (`.entsprechend`).
    * @key p30/abs7a -/
def organanforderungenHolding (konzessioniert : Bool) : Anwendung := if konzessioniert then .unmittelbar else .entsprechend

/-! ## FMA als konsolidierende Behörde (Abs 11) -/

/-- Der Grund, aus dem die FMA trotz übergeordnetem Institut nicht konsolidierend ist. -/
inductive Abs11Fall where
  /-- Keine Ausnahme. -/
  | keine
  /-- Z 1 lit a: inländische Mutterholding ohne inländisches, mit CRR-Instituten in anderen Mitgliedstaaten. -/
  | holdingOhneInlandsinstitut
  /-- Z 1 lit b: inländische Mutterholding, deren Institute in einem anderen Mitgliedstaat zusammen die höhere Bilanzsumme haben. -/
  | holdingAuslandGroesser
  /-- Z 2: Die FMA sieht ab und überträgt die Aufgaben an eine andere Behörde. -/
  | uebertragen
  deriving DecidableEq, Repr

/-- Ist die FMA die konsolidierende Aufsichtsbehörde? `uebergeordnetesKi`: Die Gruppe hat ein übergeordnetes Institut nach Abs 5.
    `uebernommen`: Die FMA lässt sich die Aufgaben nach Art 116 Abs 1 Buchstabe b RL 2013/36/EU übertragen (gegen lit a und b).
    Ohne übergeordnetes Kreditinstitut und ohne eine Ziffer der Z 1 sagt Abs 11 nichts.
    * @key p30/abs11/satz1
    * @key p30/abs11/z1/satz1
    * @key p30/abs11/z1/lita
    * @key p30/abs11/z1/litb
    * @key p30/abs11/z1/s1/satz1
    * @key p30/abs11/z2/satz1 -/
def fmaKonsolidierend (uebergeordnetesKi : Bool) (fall : Abs11Fall) (uebernommen : Bool) : Wertung :=
  match fall with
  | .keine => if uebergeordnetesKi then .ja else .offen
  | .holdingOhneInlandsinstitut => if uebernommen then .ja else .nein
  | .holdingAuslandGroesser => if uebernommen then .ja else .nein
  | .uebertragen => .nein

/-! ## Gleichwertige Aufsicht im Drittland (Abs 9a) -/

/-- Muss die FMA die österreichischen Regeln über die konsolidierte Aufsicht entsprechend auf das Kreditinstitut anwenden?
    `mutterImDrittland` und `keineKonsolidierteAufsichtEU`: die Voraussetzungen des Satzes 1. `gleichwertig`: Die Drittlandaufsicht
    entspricht den österreichischen Grundsätzen.
    * @key p30/abs9a/satz1
    * @key p30/abs9a/z1
    * @key p30/abs9a/z2/satz1 -/
def eigeneKonsolidiertenRegeln (mutterImDrittland keineKonsolidierteAufsichtEU : Bool) (gleichwertig : Wertung) : Wertung :=
  if mutterImDrittland && keineKonsolidierteAufsichtEU then gleichwertig.nicht else .nein

/-! ## Sätze -/

/-- Beispiel: österreichische Bank mit Stimmenmehrheit an einer Wertpapierfirma. -/
def mehrheit : Bande := { keineBande with stimmrechtsmehrheit := true }

/-- **Gruppe nach Abs 1:** Stimmenmehrheit genügt; Organbestellrecht allein nicht, mit Gesellschafterstellung schon;
    Z 7 verlangt alle drei Merkmale; ohne inländische Spitze oder bei der Zentralbank als Untergesellschaft keine Gruppe. -/
theorem bwg_gruppe_abs1 :
    gruppeAbs1 .kreditinstitut true .genannt mehrheit = true ∧ gruppeAbs1 .holding true .bauvereinigung mehrheit = true ∧
    gruppeAbs1 .holding true .richtlinienAusgenommen mehrheit = true ∧ gruppeAbs1 .kreditinstitut true .zentralbank mehrheit = false ∧
    gruppeAbs1 .kreditinstitut true .sonstiges mehrheit = false ∧ gruppeAbs1 .sonstiges true .genannt mehrheit = false ∧
    gruppeAbs1 .kreditinstitut false .genannt mehrheit = false ∧ gruppeAbs1 .kreditinstitut true .genannt keineBande = false ∧
    verbunden { keineBande with organbestellrecht := true } = false ∧
    verbunden { keineBande with organbestellrecht := true, gesellschafter := true } = true ∧
    verbunden { keineBande with gesellschafter := true } = false ∧
    verbunden { keineBande with konzernabschluss244 := true } = true ∧
    verbunden { keineBande with beherrschenderEinfluss := true } = true ∧
    verbunden { keineBande with stimmbindungsvertrag := true } = true ∧
    verbunden { keineBande with beteiligung := true, gemeinsameLeitung := true, haftungBeschraenkt := true } = true ∧
    verbunden { keineBande with beteiligung := true, gemeinsameLeitung := true } = false ∧
    verbunden { keineBande with beteiligung := true, haftungBeschraenkt := true } = false ∧
    verbunden { keineBande with gemeinsameLeitung := true, haftungBeschraenkt := true } = false := by
  decide

/-- **Gruppe nach Abs 2 und der Verbund:** „höhere“ Bilanzsumme, gleich reicht nicht; ein Verbund ist keine Gruppe. -/
theorem bwg_gruppe_abs2 :
    gruppeHoldingImAusland true true 101 100 = true ∧ gruppeHoldingImAusland true true 100 100 = false ∧
    gruppeHoldingImAusland false true 101 100 = false ∧ gruppeHoldingImAusland true false 101 100 = false ∧
    gruppeKonsolidierungAbs18 true true 101 100 = true ∧ gruppeKonsolidierungAbs18 true true 100 100 = false ∧
    gruppeKonsolidierungAbs18 false true 101 100 = false ∧ gruppeKonsolidierungAbs18 true false 101 100 = false ∧
    liegtVor false .keine true false false false = .ja ∧ liegtVor false .keine false true false false = .ja ∧
    liegtVor false .keine false false false false = .nein ∧ liegtVor false .keine true false true false = .nein ∧
    liegtVor false .keine true false false true = .nein ∧ liegtVor false .ganz true false false false = .offen := by
  decide

/-- **Kleine Nachgeordnete:** Die Schwelle der Z 1 ist der kleinere Betrag. Bei 2 Mrd Euro Bilanzsumme der Spitze (1 vH gleich
    20 Mio) sind 10 Mio die Grenze, bei 500 Mio (1 vH gleich 5 Mio) sind es 5 Mio; „kleiner“ ist gleich nicht. Zwischen den Beträgen
    braucht es die untergeordnete Bedeutung (Z 2). Zusammen wichtige Institute heben die Ausnahme auf. -/
theorem bwg_gruppe_klein :
    schwelleZ1 200000000000 = 1000000000 ∧ schwelleZ1 50000000000 = 500000000 ∧
    darfUnangewendetBleiben true true 999999999 200000000000 .nein .nein = .ja ∧
    darfUnangewendetBleiben true true 1000000000 200000000000 .nein .nein = .nein ∧
    darfUnangewendetBleiben true true 1000000000 200000000000 .ja .nein = .ja ∧
    darfUnangewendetBleiben true true 2000000000 200000000000 .ja .nein = .nein ∧
    darfUnangewendetBleiben true true 1999000000 200000000000 .ja .nein = .ja ∧
    darfUnangewendetBleiben true true 999999999 200000000000 .nein .ja = .nein ∧
    darfUnangewendetBleiben true true 999999999 200000000000 .nein .offen = .offen ∧
    darfUnangewendetBleiben false true 1 200000000000 .ja .nein = .nein ∧
    darfUnangewendetBleiben true false 1 200000000000 .ja .nein = .nein ∧
    mittelbarEinbeziehen false = .nein ∧ mittelbarEinbeziehen true = .offen := by
  decide

/-- **Abs 4 und 5:** Das nachgeordnete Institut und das Verbundmitglied begründen keine eigene Gruppe, die Zentralorganisation
    schon; übergeordnet ist das einzige nicht nachgeordnete, sonst das größte; bei gleich großen bleibt es offen. -/
theorem bwg_gruppe_uebergeordnet :
    ausgeschlossenAbs4 true true false false = true ∧ ausgeschlossenAbs4 true false true false = true ∧
    ausgeschlossenAbs4 true false true true = false ∧ ausgeschlossenAbs4 false true true false = false ∧
    ausgeschlossenAbs4 true false false false = false ∧
    uebergeordnet [⟨1, false, 5⟩, ⟨2, true, 9⟩] = some 1 ∧ uebergeordnet [⟨1, false, 5⟩, ⟨2, false, 9⟩] = some 2 ∧
    uebergeordnet [⟨1, false, 9⟩, ⟨2, false, 9⟩] = none ∧ uebergeordnet [⟨1, true, 9⟩] = none := by
  decide

/-- **Verantwortlich und Aufsicht:** Reihenfolge Z 1 bis 4; die FMA ist bei übergeordnetem Kreditinstitut konsolidierend, bei den
    Holding-Fällen nur nach Übernahme, beim Übertragen nie; die eigenen Regeln nur ohne gleichwertige Drittlandaufsicht. -/
theorem bwg_gruppe_verantwortung :
    verantwortlich true true true true = .benanntesKreditinstitut ∧ verantwortlich false true true true = .konzessionierteHolding ∧
    verantwortlich false false true true = .nachAbs8Benannt ∧ verantwortlich false false false true = .uebergeordnetesKreditinstitut ∧
    verantwortlich false false false false = .offen ∧
    fmaKonsolidierend true .keine false = .ja ∧ fmaKonsolidierend false .keine false = .offen ∧
    fmaKonsolidierend false .holdingOhneInlandsinstitut false = .nein ∧ fmaKonsolidierend false .holdingOhneInlandsinstitut true = .ja ∧
    fmaKonsolidierend false .holdingAuslandGroesser false = .nein ∧ fmaKonsolidierend false .holdingAuslandGroesser true = .ja ∧
    fmaKonsolidierend true .uebertragen true = .nein ∧
    eigeneKonsolidiertenRegeln true true .nein = .ja ∧ eigeneKonsolidiertenRegeln true true .ja = .nein ∧
    eigeneKonsolidiertenRegeln false true .nein = .nein ∧ eigeneKonsolidiertenRegeln true false .nein = .nein := by
  decide

/-- **Pflichten der Gruppe.** -/
theorem bwg_gruppe_pflichten :
    verfahrenPflicht true .ja = .ja ∧ verfahrenPflicht false .ja = .nein ∧ verfahrenPflicht false .nein = .ja ∧
    verfahrenPflicht false .offen = .offen ∧ branchenanforderungenEinzeln false = .ja ∧ branchenanforderungenEinzeln true = .offen ∧
    untergrenzeEinzeln true = .nein ∧ untergrenzeEinzeln false = .offen ∧ anzeigeHolding true = .ja ∧ anzeigeHolding false = .offen ∧
    beteiligungErwerbbar false = .nein ∧ beteiligungErwerbbar true = .offen ∧ holdingMitglied true true = false ∧
    holdingMitglied false true = true ∧ holdingMitglied false false = false ∧
    organanforderungenHolding true = .unmittelbar ∧ organanforderungenHolding false = .entsprechend := by
  decide

end AustrianLawLean.BWG.Kreditinstitutsgruppe
