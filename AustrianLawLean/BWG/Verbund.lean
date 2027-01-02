import AustrianLawLean.BWG.SorgfaltGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kreditinstitute-Verbund und Freistellungen in der Gruppe (§§ 30a bis 30d BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 30a (`NOR40234580`), § 30b (`NOR40156203`), § 30c (`NOR40156204`), § 30d (`NOR40234581`).

Zitate:
* **§ 30a BWG:**
  * § 30a Abs 1 Satz 1: „Kreditinstitute mit Sitz im Inland, die einem Kreditinstitut mit Sitz im Inland als Zentralorganisation ständig zugeordnet sind, können gemeinsam mit der Zentralorganisation einen Kreditinstitute-Verbund bilden, wenn“
  * § 30a Abs 1 Z 1: „die Zentralorganisation ein Kreditinstitut gemäß § 1 Abs. 1 ist und“
  * § 30a Abs 1 Z 2: „die Anforderungen des Art. 10 Abs. 1 der Verordnung (EU) Nr. 575/2013 erfüllt werden.“
  * § 30a Abs 1 Schlussteil Satz 1: „Der Kreditinstitute-Verbund entsteht durch Abschluss eines Vertrags zwischen der Zentralorganisation und den zugeordneten Kreditinstituten.“
  * § 30a Abs 1 Schlussteil Satz 2: „Ein solcher Vertrag bedarf zu seiner Gültigkeit in allen beteiligten Gesellschaften der Zustimmung der Haupt- oder Generalversammlung mit der für eine Änderung der Satzung erforderlichen Mehrheit.“
  * § 30a Abs 1 Schlussteil Satz 3: „Die Gesellschaften haben außerdem ihre Satzung entsprechend anzupassen.“
  * § 30a Abs 2: „Ein Kreditinstitute-Verbund ist keine Kreditinstitutsgruppe gemäß § 30 Abs. 1.“
  * § 30a Abs 3 Satz 1: „Die Bildung eines Kreditinstitute-Verbundes bedarf der Bewilligung der FMA; antragsberechtigt ist die Zentralorganisation namens der Zentralorganisation und der zugeordneten Kreditinstitute.“
  * § 30a Abs 3 Satz 2: „Dem Antrag sind Unterlagen anzuschließen, welche insbesondere die Steuerungs-, Kontroll- und Risikomanagementprozesse, die dauerhafte Erfüllbarkeit der aufsichtsrechtlichen Anforderungen durch den Verbund und andere wesentliche Sachverhalte darlegen.“
  * § 30a Abs 4 Satz 1: „Die FMA hat bei Vorliegen der Voraussetzungen gemäß Abs. 1 die Bildung des Kreditinstitute-Verbundes zu bewilligen.“
  * § 30a Abs 4 Satz 2: „Der Bewilligungsbescheid kann entsprechende Bedingungen und Auflagen enthalten.“
  * § 30a Abs 4 Satz 3: „Der Bewilligungsbescheid ist innerhalb von drei Monaten ab dem Zeitpunkt, zu dem der FMA alle zur Beurteilung erforderlichen Unterlagen übermittelt und Auskünfte erteilt wurden, zu erlassen.“
  * § 30a Abs 4 Satz 4: „Der Bescheid ist der Zentralorganisation zuzustellen.“
  * § 30a Abs 4 Satz 5: „Mit der Zustellung an die Zentralorganisation gilt der Bescheid als an alle Mitglieder des Kreditinstitute-Verbundes zugestellt.“
  * § 30a Abs 4 Satz 6: „Die Zentralorganisation hat den Bescheid unverzüglich allen zugeordneten Kreditinstituten zur Kenntnis zu bringen.“
  * § 30a Abs 4 Satz 7: „Die FMA kann einen Termin vorschreiben, bis zu dem die beabsichtigte Bildung eines Kreditinstitute-Verbundes abgeschlossen sein muss.“
  * § 30a Abs 5 Satz 1: „Vorbehaltlich des Abs. 5a sind Änderungen in der Zusammensetzung der Mitglieder des Kreditinstitute-Verbundes der FMA unter Beifügung der Unterlagen gemäß Abs. 3 von der Zentralorganisation vor der Durchführung schriftlich anzuzeigen.“
  * § 30a Abs 5 Satz 2: „Bei Wegfall der Voraussetzungen gemäß Abs. 1 oder wenn der Kreditinstitute-Verbund dauerhaft nicht mehr in der Lage ist, den Aufsichtsanforderungen gemäß Abs. 7 zu genügen, hat die FMA mit Bescheid festzustellen, dass und ab welchem Zeitpunkt ein Kreditinstitute-Verbund nicht mehr vorliegt.“
  * § 30a Abs 5 Satz 3: „Die Zusammensetzung des Kreditinstitute-Verbundes und deren Änderung sind auf der Internet-Seite der Zentralorganisation zu veröffentlichen.“
  * § 30a Abs 5 Satz 4: „Hinsichtlich des Wegfalls der Voraussetzungen gemäß Abs. 1 oder, wenn der Kreditinstitute-Verbund nicht mehr in der Lage ist, den Aufsichtsanforderungen gemäß Abs. 7 zu genügen, ist dies von der Zentralorganisation der FMA schriftlich anzuzeigen.“
  * § 30a Abs 5a Satz 1: „Der Austritt eines Mitglieds des Kreditinstitute-Verbundes aus dem Kreditinstitute-Verbund darf nur unter Einhaltung der ordentlichen Kündigungsfristen gemäß den vertraglichen Vereinbarungen zwischen der Zentralorganisation und den zugeordneten Kreditinstituten erfolgen und bedarf der Bewilligung der FMA; antragsberechtigt ist das austretende zugeordnete Kreditinstitut innerhalb eines Jahres vor dem Zeitpunkt des geplanten Austritts.“
  * § 30a Abs 5a Satz 2: „Die Bewilligung ist zu erteilen, wenn die Einhaltung der Aufsichtsanforderungen gemäß Abs. 7 durch den Kreditinstitute-Verbund auch nach dem Zeitpunkt des Austritts des zugeordneten Kreditinstitutes sichergestellt ist.“
  * § 30a Abs 5a Satz 3: „Die FMA kann die Zentralorganisation auffordern, binnen angemessener Frist alle Unterlagen vorzulegen, die sie im Rahmen des Bewilligungsverfahrens als Grundlage für ihre Entscheidung benötigt.“
  * § 30a Abs 5a Satz 4: „Wird der Zentralorganisation durch ein zugeordnetes Kreditinstitut unter Einhaltung der ordentlichen Kündigungsfristen gemäß den vertraglichen Vereinbarungen zwischen der Zentralorganisation und den zugeordneten Kreditinstituten die Absicht eines Austritts angezeigt, so hat die Zentralorganisation im Rahmen der ihr nach diesem Bundesgesetz und der Verordnung (EU) Nr. 575/2013 zugewiesenen Aufgaben alle geeigneten Maßnahmen zu setzen, damit die Einhaltung der Aufsichtsanforderungen gemäß Abs. 7 durch den Kreditinstitute-Verbund zum Zeitpunkt des geplanten Austritts auch ohne das austretende zugeordnete Kreditinstitut sichergestellt ist.“
  * § 30a Abs 6 Satz 1: „Auf die zugeordneten Kreditinstitute finden die Bestimmungen der §§ 4 Abs. 3 Z 3 und 4, 5 Abs. 1 Z 5, 10, 16, 22 bis 23f, 24 bis 24d, 39 Abs. 2, 39a, 69 Abs. 3, 70 Abs. 4a, 70b bis 70d und die Teile 2 bis 4, sowie die Teile 5 bis 8 der Verordnung (EU) Nr. 575/2013 keine Anwendung.“
  * § 30a Abs 6 Satz 2: „Die zugeordneten Kreditinstitute haben im verbleibenden Anwendungsbereich dieses Bundesgesetzes und der Verordnung (EU) Nr. 575/2013 vorrangig die Interessen des Kreditinstitute-Verbundes zu wahren.“
  * § 30a Abs 6 Satz 3: „Für die Zwecke des Art. 405 Abs. 2 der Verordnung (EU) Nr. 575/2013 gelten die Zentralorganisation als EWR-Mutterkreditinstitut und die zugeordneten Kreditinstitute als nachgeordnete Institute.“
  * § 30a Abs 6 Satz 4: „Die zugeordneten Kreditinstitute sind von jenen Anzeige- und Meldepflichten (§§ 73 bis 75) befreit, die ausschließlich der Überwachung dieser Bestimmungen dienen.“
  * § 30a Abs 6 Satz 5: „Abweichend von den sonstigen Bestimmungen dieses Absatzes sind § 69 Abs. 3 und die zur Überwachung dieser Bestimmung erforderlichen Meldebestimmungen gemäß § 74 auf zugeordnete Kreditinstitute, die Bausparkassen gemäß § 1 Abs. 1 BSpG sind, anzuwenden.“
  * § 30a Abs 7 Satz 1: „Der Kreditinstitute-Verbund hat die Bestimmungen von § 39a und die Teile 2 bis 4, sowie die Teile 5 bis 8 der Verordnung (EU) Nr. 575/2013 auf Grundlage der konsolidierten Finanzlage zu erfüllen.“
  * § 30a Abs 7 Satz 2: „Die Zentralorganisation hat hierzu einen Konzernabschluss (§ 59, § 59a) aufzustellen.“
  * § 30a Abs 7 Satz 3: „Die für gemäß Abs. 6 verantwortliche Unternehmen und Kreditinstitutsgruppen geltenden Anzeige- und Meldepflichten (§§ 73 bis 75) sowie die Meldungen gemäß § 4a BaSAG hat die Zentralorganisation für den Kreditinstitute-Verbund zu erfüllen.“
  * § 30a Abs 7 Satz 4: „Für Zwecke der §§ 38, 39, 42, 69 Abs. 3 und 93a dieses Bundesgesetzes sowie § 2 Abs. 3 Eigenkapitalersatz-Gesetz – EKEG, BGBl. I Nr. 92/2003, und für die Verarbeitung gemäß Art. 4 Z 2 der Verordnung (EU) 2016/679 gilt der Kreditinstitute-Verbund als ein Kreditinstitut.“
  * § 30a Abs 8 Satz 1: „Für die Zwecke der Vollkonsolidierung ist die Zentralorganisation als übergeordnetes Institut und jedes zugeordnete Kreditinstitut sowie jeder einbringende Rechtsträger gemäß § 92 Abs. 9 dieses Bundesgesetzes oder § 8a Abs. 10 KWG, der gemäß § 92 Abs. 9 dieses Bundesgesetzes oder § 8a Abs. 10 KWG mit seinem gesamten Vermögen für ein zugeordnetes Kreditinstitut haftet, einer einheitlichen Leitung mit dem zugeordneten Kreditinstitut unterliegt und dessen Tätigkeit auf die Anteilsverwaltung beschränkt ist, als nachgeordnetes Institut zu behandeln.“
  * § 30a Abs 8 Satz 2: „Hierbei sind Anteilsrechte an zugeordneten Kreditinstituten und einbringenden Rechtsträgern, die nicht von der Zentralorganisation oder einem zugeordneten Kreditinstitut gehalten werden, weder als Fremdanteile noch als Anteile anderer Gesellschafter gemäß § 259 Abs. 1 UGB zu behandeln.“
  * § 30a Abs 8 Satz 3: „Die in den konsolidierten Abschluss einzubeziehenden Posten … Fonds für allgemeine Bankrisiken … , … Gezeichnetes Kapital … , … Kapitalrücklagen … , … Gewinnrücklagen … , … Haftrücklage … und … Bilanzgewinn/Bilanzverlust … sind unbeschadet des § 254 UGB die addierten Beträge der jeweiligen Posten sämtlicher im ersten Satz dieses Absatzes bezeichneter Unternehmen.“
  * § 30a Abs 9 Satz 1: „Für Zwecke der Bemessung der Kosten der Finanzmarktaufsicht gilt der Kreditinstitute-Verbund als ein Kreditinstitut, kostenpflichtig ist die Zentralorganisation.“
  * § 30a Abs 9 Satz 2: „Die Zentralorganisation hat die Kosten der Bankenaufsicht nach dem Berechnungsschlüssel des § 69a Abs. 2 auf die zugeordneten Kreditinstitute aufzuteilen und zu verrechnen.“
  * § 30a Abs 10 Satz 1: „Die Zentralorganisation ist für die Einhaltung der Bestimmungen dieses Bundesgesetzes und der Verordnung (EU) Nr. 575/2013, die für den Kreditinstitute-Verbund gelten, verantwortlich und hat im Rahmen dieser Verpflichtung insbesondere die Solvenz und Liquidität des Kreditinstitute-Verbundes sicherzustellen und auf der Grundlage konsolidierter Abschlüsse der Zentralorganisation sowie der zugeordneten Kreditinstitute zu überwachen.“
  * § 30a Abs 10 Satz 2: „Die Zentralorganisation hat sicherzustellen, dass die Geschäftsleiter der zugeordneten Kreditinstitute die Anforderungen gemäß § 4 Abs. 3 Z 6 erfüllen und die Erfordernisse gemäß § 5 Abs. 1 Z 6 bis 13 vorliegen sowie, dass der Kreditinstitute-Verbund über Verwaltungs-, Rechnungs- und Kontrollverfahren für die Erfassung, Beurteilung, Steuerung und Überwachung der bankgeschäftlichen und bankbetrieblichen Risiken und der Vergütungspolitik und -praktiken (§ 39 Abs. 2) verfügt.“
  * § 30a Abs 10 Satz 3: „Die dafür erforderlichen Weisungsrechte gemäß Art. 10 Abs. 1 lit. c der Verordnung (EU) Nr. 575/2013 der Zentralorganisation sind durch Vertrag und Satzung zu begründen.“
  * § 30a Abs 10 Satz 4: „Die zugeordneten Kreditinstitute gelten aufgrund dieser Weisungsrechte im Verhältnis zur Zentralorganisation nicht als Tochterunternehmen für Zwecke der §§ 51 Abs. 2, 65 Abs. 5 letzter Satz und 66 AktG.“
  * § 30a Abs 10 Satz 5: „Die Zentralorganisation gilt aufgrund dieser Weisungsrechte nicht als Mutterunternehmen der zugeordneten Kreditinstitute für Zwecke des § 66a AktG.“
  * § 30a Abs 10 Satz 6: „Dem Weisungsrecht der Zentralorganisation kann jedoch § 70 Abs. 1 oder § 84 Abs. 1 AktG nicht entgegenhalten werden.“
  * § 30a Abs 10 Satz 7: „Die Geschäftsleiter der zugeordneten Kreditinstitute sind verpflichtet, den von der Zentralorganisation zur Erfüllung der ihr nach diesem Bundesgesetz und der Verordnung (EU) Nr. 575/2013 zugewiesenen Aufgaben erteilten Weisungen unverzüglich Folge zu leisten.“
  * § 30a Abs 10 Satz 8: „Die Geschäftsleiter der Zentralorganisation sind bei der Erfüllung der ihnen nach diesem Bundesgesetz und der Verordnung (EU) Nr. 575/2013 zugewiesenen Aufgaben an keine Weisungen gebunden.“
  * § 30a Abs 11 Satz 1: „Der Kreditinstitute-Verbund ist berechtigt, seine Tätigkeiten in den Mitgliedstaaten über eine Zweigstelle oder im Wege des freien Dienstleistungsverkehrs durch die Zentralorganisation oder durch einzelne zugeordnete Kreditinstitute auszuüben, soweit die Tätigkeiten von den Konzessionen der Zentralorganisation oder der betreffenden zugeordneten Institute gedeckt sind.“
  * § 30a Abs 11 Satz 2: „Die Anzeigen gemäß § 10 Abs. 2, 5 und 6 obliegen der Zentralorganisation, welche auch anzugeben hat, durch welche Kreditinstitute des Kreditinstitute-Verbundes die Tätigkeiten ausgeübt werden.“
  * § 30a Abs 11 Satz 3: „§ 16 ist auf den Kreditinstitute-Verbund anzuwenden.“
  * § 30a Abs 12 Satz 1: „Die Bestimmungen von Art. 400 Abs. 2 der Verordnung (EU) Nr. 575/2013 und der §§ 5 Abs. 1 Z 9a, 22 bis 23f, 24 bis 24d, 28a, 29, 30 Abs. 7, 8 erster Satz und Abs. 10, 70 Abs. 1 und 4a, 70b bis 70d und 77c sind auf einen Kreditinstitute-Verbund mit der Maßgabe anzuwenden, dass die Zentralorganisation als übergeordnetes Institut und der Kreditinstitute-Verbund als Kreditinstitutsgruppe gilt.“
  * § 30a Abs 12 Satz 2: „§ 77c ist auf einen Kreditinstitute-Verbund mit der Maßgabe anzuwenden, dass die Zentralorganisation als übergeordnetes Institut und der Kreditinstitute-Verbund als Kreditinstitutsgruppe gilt, sofern entweder der Zentralorganisation oder einem zugeordneten Institut ein Institut im Sinne des § 30 Abs. 1 und 2 mit Sitz im Ausland nachgeordnet ist.“
  * § 30a Abs 13: „Für Kreditinstitute und Kreditinstitute-Verbünde, die von § 30a in der Fassung vor dem BGBl. I Nr. 184/2013 Gebrauch gemacht haben, gilt die Bewilligung gemäß Abs. 3 als erteilt.“
* **§ 30b BWG:**
  * § 30b Abs 1: „Die Freistellung von gruppenangehörigen Kreditinstituten und Wertpapierfirmen gemäß Art. 7 der Verordnung (EU) Nr. 575/2013 auf institutsspezifischer Ebene bedarf der Bewilligung der FMA.“
  * § 30b Abs 2: „Dem Antrag eines Kreditinstitutes, einer Wertpapierfirma oder eines übergeordneten Mutterunternehmens für eine Freistellung gemäß Abs. 1 sind geeignete Unterlagen beizulegen, die das Vorliegen der Voraussetzungen für eine Freistellung nach Art. 7 der Verordnung (EU) Nr. 575/2013 belegen.“
  * § 30b Abs 3: „Die FMA hat im Verfahren gemäß Abs. 1 eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen der Voraussetzungen gemäß Art. 7 der Verordnung (EU) Nr. 575/2013 einzuholen.“
  * § 30b Abs 4: „Die Bewilligung für die Freistellung gemäß Abs. 1 ist zu erteilen, wenn die Erfüllung der Anforderungen gemäß Art. 7 der Verordnung (EU) Nr. 575/2013 ausreichend nachgewiesen wird.“
  * § 30b Abs 5 Satz 1: „Kreditinstitute, Wertpapierfirmen gemäß Abs. 1 oder übergeordnete Mutterunternehmen haben der FMA und der Oesterreichischen Nationalbank unverzüglich schriftlich den Wegfall einer oder mehrerer Voraussetzungen gemäß Art. 7 der Verordnung (EU) Nr. 575/2013 und die Nichteinhaltung von in Bescheiden festgelegten Auflagen und Bedingungen zur Sicherstellung dieser Voraussetzungen anzuzeigen und einen Plan vorzulegen, aus dem hervorgeht, dass die vorgenannten Anforderungen innerhalb eines angemessenen Zeitraumes wieder eingehalten werden.“
  * § 30b Abs 5 Satz 2: „Die FMA hat die Bewilligung gemäß Abs. 1 zu entziehen, wenn eine der in Art. 7 der Verordnung (EU) Nr. 575/2013 genannten Voraussetzungen nicht mehr vorliegt.“
* **§ 30c BWG:**
  * § 30c Abs 1: „Die Freistellung von gruppenangehörigen Kreditinstituten und Wertpapierfirmen und von Kreditinstituten und Wertpapierfirmen, die institutsbezogenen Sicherungssystemen (Art. 113 Abs. 7 der Verordnung (EU) Nr. 575/2013) angehören, gemäß Art. 8 der Verordnung (EU) Nr. 575/2013 und die Überwachung als Liquiditätsuntergruppe bedarf der Bewilligung der FMA.“
  * § 30c Abs 2: „Dem Antrag eines Kreditinstitutes, einer Wertpapierfirma oder einer übergeordneten Muttergesellschaft für eine Freistellung gemäß Abs. 1 sind geeignete Unterlagen beizulegen, die das Vorliegen der Voraussetzungen für eine Freistellung nach Art. 8 der Verordnung (EU) Nr. 575/2013 belegen.“
  * § 30c Abs 3: „Die FMA hat im Verfahren gemäß Abs. 1 eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen der Voraussetzungen gemäß Art. 8 der Verordnung (EU) Nr. 575/2013 einzuholen.“
  * § 30c Abs 4: „Die Bewilligung für die Freistellung gemäß Abs. 1 ist zu erteilen, wenn die Erfüllung der Anforderungen gemäß Art. 8 der Verordnung (EU) Nr. 575/2013 ausreichend nachgewiesen wird.“
  * § 30c Abs 5 Satz 1: „Kreditinstitute, Wertpapierfirmen gemäß Abs. 1 oder übergeordnete Muttergesellschaften haben der FMA und der Oesterreichischen Nationalbank unverzüglich schriftlich den Wegfall einer oder mehrerer Voraussetzungen gemäß Art. 8 der Verordnung (EU) Nr. 575/2013 und die Nichteinhaltung von in Bescheiden festgelegten Auflagen und Bedingungen zur Sicherstellung dieser Voraussetzungen anzuzeigen sowie einen Plan vorzulegen, aus dem hervorgeht, dass die vorgenannten Anforderungen innerhalb eines angemessenen Zeitraumes wieder eingehalten werden.“
  * § 30c Abs 5 Satz 2: „Die FMA hat die Bewilligung gemäß Abs. 1 zu entziehen, wenn eine der in Art. 8 der Verordnung (EU) Nr. 575/2013 genannten Voraussetzungen nicht mehr vorliegt.“
* **§ 30d BWG:**
  * § 30d Abs 1: „Insoweit eine gemischte Finanzholdinggesellschaft gemäß § 2 Z 15 Finanzkonglomerategesetz – FKG, BGBl. I Nr. 70/2004, insbesondere in Bezug auf die risikoorientierte Beaufsichtigung, gleichwertigen Bestimmungen dieses Bundesgesetzes oder der Verordnung (EU) Nr. 575/2013 und des FKG unterliegt, kann die FMA als konsolidierende Aufsichtsbehörde nach Konsultation der anderen für die Beaufsichtigung zuständigen Behörden beschließen, dass auf Ebene dieser gemischten Finanzholdinggesellschaft nur die entsprechende Bestimmung des FKG anzuwenden ist.“
  * § 30d Abs 2: „Insoweit eine gemischte Finanzholdinggesellschaft, insbesondere in Bezug auf die risikoorientierte Beaufsichtigung, gleichwertigen Bestimmungen dieses Bundesgesetzes oder der Verordnung (EU) Nr. 575/2013 und des Versicherungsaufsichtsgesetzes 2016 (VAG 2016), BGBl I Nr 34/2015, unterliegt, kann die FMA als konsolidierende Aufsichtsbehörde im Einvernehmen mit der für die Gruppenaufsicht zuständigen Behörde für die Versicherungsbranche beschließen, dass nur die Bestimmungen des VAG 2016 oder dieses Bundesgesetzes oder der Verordnung (EU) Nr. 575/2013 auf der Ebene dieser gemischten Finanz-Holdinggesellschaft anzuwenden sind, je nachdem welche Finanzbranche gemäß § 2 Z 7 FKG mit dem höheren durchschnittlichen Anteil vertreten ist.“
  * § 30d Abs 3: „Die FMA hat als konsolidierende Aufsichtsbehörde der EBA und der EIOPA allfällige Entscheidungen gemäß Abs. 1 und 2 mitzuteilen.“
  * § 30d Abs 4: „Ist eine Tochtergesellschaft eines Instituts, einer Finanzholdinggesellschaft gemäß Art. 4 Abs. 1 Nummer 20 der Verordnung (EU) Nr. 575/2013 oder einer gemischten Finanzholdinggesellschaft nicht in die Beaufsichtigung auf konsolidierter Basis einbezogen, kann die FMA von den zuständigen Behörden jenes Mitgliedstaats, in dem das Tochterunternehmen seinen Sitz hat, sämtliche Informationen anfordern, die eine wirksame Beaufsichtigung erleichtern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze; Justiz, VwGH, VfGH): „BWG §30a“ bis „§30d“ und „BWG 1993 §30a“ bis „§30d“. Die Volltextsuche ist nicht gemacht.
* **VwGH Ro 2016/04/0048 (zu § 30a):** Die zugeordneten Kreditinstitute haben »vorrangig die Interessen des Kreditinstitute-Verbundes zu wahren, die den Einzelinteressen der zugeordneten Kreditinstitute vorgehen«; die Weigerung, dem Verbund beizutreten, ist kein wichtiger Grund nach § 19 Abs 2 Z 2 GenRevG (nicht modelliert).

## Spannungen

Keine.

## Befunde

Keine.

**Annahmen:** Die COVID-Fristenunterbrechung 2020 ist nicht eingerechnet. Die Dreimonatsfrist der FMA läuft ab vollständiger Übermittlung aller Unterlagen und Auskünfte (Abs 4 Satz 3); sie endet mit dem Tag gleicher Zahl drei Monate später, ohne Verschiebung (Höchstfrist einer Behörde; bei Wochenenden bleibt die Verschiebung offen). „Innerhalb eines Jahres vor“ dem Austritt heißt frühestens am Tag gleicher Zahl ein Jahr davor, spätestens am geplanten Austrittstag (Lesart). Die Voraussetzungen des Art 10 Abs 1 CRR, der Art 7 und 8 CRR und die Gleichwertigkeit nach § 30d sind Eingaben.

## Nicht modelliert

* @nicht-modelliert p30a/abs1/s1/satz3: Pflicht, die Satzungen anzupassen; Folge eines Vertrags, ohne eigene Rechtsfolge hier.
* @nicht-modelliert p30a/abs3/satz2, p30a/abs4/satz2: Inhalt der Antragsunterlagen und Auflagen des Bescheids.
* @nicht-modelliert p30a/abs4/satz4, p30a/abs4/satz6, p30a/abs4/satz7: Zustellung, Information der Mitglieder und Terminvorgabe durch die FMA.
* @nicht-modelliert p30a/abs5/satz1, p30a/abs5/satz3, p30a/abs5/satz4: Anzeige von Änderungen vor Durchführung, Veröffentlichung und Anzeige des Wegfalls; Organisationspflichten der Zentralorganisation.
* @nicht-modelliert p30a/abs5a/satz3, p30a/abs5a/satz4: Vorlage von Unterlagen und Maßnahmen der Zentralorganisation vor dem Austritt.
* @nicht-modelliert p30a/abs6/satz2, p30a/abs6/satz3, p30a/abs6/satz4: Pflicht zur Wahrung der Verbundinteressen, Fiktion für Art 405 CRR und Befreiung von Anzeigepflichten.
* @nicht-modelliert p30a/abs7/satz1, p30a/abs7/satz2, p30a/abs7/satz3: Konsolidierte Erfüllung und Konzernabschluss durch die Zentralorganisation.
* @nicht-modelliert p30a/abs8/satz1, p30a/abs8/satz2, p30a/abs8/satz3: Vollkonsolidierung des Verbundes, Bilanzrecht.
* @nicht-modelliert p30a/abs9/satz1, p30a/abs9/satz2: Aufteilung der Aufsichtskosten.
* @nicht-modelliert p30a/abs10/satz1, p30a/abs10/satz2, p30a/abs10/satz3, p30a/abs10/satz4, p30a/abs10/satz5: Verantwortung der Zentralorganisation und gesellschaftsrechtliche Einordnung.
* @nicht-modelliert p30a/abs10/satz6: Ausschluss der Einreden aus § 70 Abs 1 und § 84 Abs 1 AktG gegen die Weisung; gesellschaftsrechtliche Nebenfrage.
* @nicht-modelliert p30a/abs11/satz1, p30a/abs11/satz2, p30a/abs11/satz3, p30a/abs12/satz1, p30a/abs12/satz2: Tätigkeit im EWR und Anwendung von Gruppenvorschriften auf den Verbund.
* @nicht-modelliert p30b/abs2, p30b/abs3, p30c/abs2, p30c/abs3: Unterlagen und Gutachten der OeNB.
* @nicht-modelliert p30b/abs5/satz1, p30c/abs5/satz1: Anzeige des Wegfalls und Wiederherstellungsplan.
* @nicht-modelliert p30d/abs3, p30d/abs4: Mitteilung an EBA und EIOPA, Informationsanforderung der FMA.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a bis 30d BWG: Entstehen des Kreditinstitute-Verbundes, Dreimonatsfrist der FMA, Austritt, Freistellungen nach Art 7 und 8 CRR, gemischte Finanzholding | `bwg_verbund_entsteht`, `bwg_verbund_frist`, `bwg_verbund_austritt`, `bwg_verbund_freistellung`

namespace AustrianLawLean.BWG.Verbund

open Grundlagen Grundlagen.Wertung
open Grundlagen.Datum

/-! ## Bildung (§ 30a Abs 1 bis 4) -/

/-- Können die Institute einen Kreditinstitute-Verbund bilden? `zentralorganisationKI`: die Zentralorganisation ist Kreditinstitut
    gemäß § 1 Abs 1; `alleImInland`: Zentralorganisation und zugeordnete Institute haben den Sitz im Inland und sind ihr ständig
    zugeordnet; `art10`: die Anforderungen des Art 10 Abs 1 CRR sind erfüllt.
    * @key p30a/abs1/satz1
    * @key p30a/abs1/z1
    * @key p30a/abs1/z2 -/
def bildbar (alleImInland zentralorganisationKI : Bool) (art10 : Wertung) : Wertung :=
  if alleImInland && zentralorganisationKI then art10 else .nein

/-- Ist der Verbund entstanden? Vertrag, Zustimmung der Haupt- oder Generalversammlung in **allen** beteiligten Gesellschaften mit
    satzungsändernder Mehrheit und Bewilligung der FMA.
    * @key p30a/abs1/s1/satz1
    * @key p30a/abs1/s1/satz2
    * @key p30a/abs3/satz1 -/
def entstanden (vertrag alleVersammlungenZugestimmt bewilligt : Bool) : Wertung :=
  if vertrag && alleVersammlungenZugestimmt && bewilligt then .ja else .nein

/-- Muss die FMA bewilligen? Ja, wenn die Voraussetzungen des Abs 1 vorliegen. Nennt der Satz keinen Weg ohne sie, bleibt es
    bei fehlenden Voraussetzungen beim Nein zur Pflicht.
    * @key p30a/abs4/satz1 -/
def bewilligungPflicht (voraussetzungen : Wertung) : Wertung := match voraussetzungen with | .ja => .ja | .nein => .offen | .offen => .offen

/-- Letzter Tag der Entscheidungsfrist: drei Monate ab vollständiger Übermittlung.
    * @key p30a/abs4/satz3 -/
def entscheidungsfristEnde (vollstaendig : Datum) : Datum := Datum.plusMonate vollstaendig 3

/-- Gilt der Bescheid als allen Mitgliedern zugestellt? Ja ab der Zustellung an die Zentralorganisation.
    * @key p30a/abs4/satz5 -/
def allenZugestellt (anZentralorganisationZugestellt : Bool) : Wertung := if anZentralorganisationZugestellt then .ja else .offen

/-! ## Wegfall und Austritt (Abs 5, 5a) -/

/-- Muss die FMA mit Bescheid feststellen, dass kein Verbund mehr vorliegt? Beim Wegfall der Voraussetzungen des Abs 1 oder wenn
    der Verbund dauerhaft den Aufsichtsanforderungen des Abs 7 nicht genügen kann.
    * @key p30a/abs5/satz2 -/
def wegfallFeststellen (voraussetzungenWeg dauerhaftUnfaehig : Bool) : Wertung :=
  if voraussetzungenWeg || dauerhaftUnfaehig then .ja else .offen

/-- Ist der Bewilligungsantrag des austretenden Instituts rechtzeitig gestellt? Innerhalb eines Jahres vor dem geplanten Austritt.
    * @key p30a/abs5a/satz1 -/
def antragRechtzeitig (antrag austritt : Datum) : Bool :=
  Datum.le austritt (Datum.plusMonate antrag 12) && Datum.le antrag austritt

/-- Darf das Institut austreten? Nur mit Einhaltung der ordentlichen Kündigungsfristen und Bewilligung der FMA.
    * @key p30a/abs5a/satz1 -/
def austrittZulaessig (kuendigungsfristEingehalten bewilligt : Bool) : Wertung :=
  if kuendigungsfristEingehalten && bewilligt then .ja else .nein

/-- Muss die Austrittsbewilligung erteilt werden? Wenn die Aufsichtsanforderungen auch nach dem Austritt gesichert sind.
    * @key p30a/abs5a/satz2 -/
def austrittBewilligen (anforderungenNachherGesichert : Wertung) : Wertung := match anforderungenNachherGesichert with | .ja => .ja | .nein => .offen | .offen => .offen

/-! ## Wirkungen im Verbund (Abs 6, 7, 10, 13) -/

/-- Gilt die Vorschrift für das zugeordnete Kreditinstitut? `genannt`: Abs 6 nennt sie (etwa §§ 22 bis 24d, 39 Abs 2, 39a). Dann
    nein, außer § 69 Abs 3 samt Meldungen bei Bausparkassen. Zu anderen Vorschriften sagt der Absatz nichts.
    * @key p30a/abs6/satz1
    * @key p30a/abs6/satz5 -/
def abs6Vorschrift (genannt paragraph69Abs3 bausparkasse : Bool) : Wertung :=
  if !genannt then .offen else if paragraph69Abs3 && bausparkasse then .ja else .nein

/-- Gilt der Verbund als ein Kreditinstitut? Für die Zwecke der §§ 38, 39, 42, 69 Abs 3, 93a, des § 2 Abs 3 EKEG und der
    Datenverarbeitung; für andere Zwecke sagt der Satz nichts.
    * @key p30a/abs7/satz4 -/
def alsEinKreditinstitut (genannterZweck : Bool) : Wertung := if genannterZweck then .ja else .offen

/-- Sind die Geschäftsleiter eines zugeordneten Instituts an die Weisung der Zentralorganisation gebunden, und sind die
    Geschäftsleiter der Zentralorganisation selbst weisungsgebunden (jeweils in deren Aufgaben nach BWG und CRR)?
    * @key p30a/abs10/satz7
    * @key p30a/abs10/satz8 -/
def weisungsgebunden (zentralorganisationsLeitung aufgabeNachBwgOderCrr : Bool) : Wertung :=
  if !aufgabeNachBwgOderCrr then .offen else if zentralorganisationsLeitung then .nein else .ja

/-- Gilt die Bewilligung als erteilt, weil der Verbund § 30a in der Fassung vor BGBl. I Nr. 184/2013 genutzt hat?
    * @key p30a/abs13 -/
def bewilligungFingiert (altesRechtGenutzt : Bool) : Wertung := if altesRechtGenutzt then .ja else .offen

/-! ## Freistellungen (§§ 30b, 30c) -/

/-- Art der Freistellung: nach Art 7 CRR (auf Institutsebene, § 30b) oder Art 8 CRR (Liquiditätsuntergruppe, § 30c). -/
inductive Freistellung where
  /-- § 30b, Art 7 CRR. -/
  | institutsebene
  /-- § 30c, Art 8 CRR. -/
  | liquiditaetsuntergruppe
  deriving DecidableEq, Repr

/-- Darf die Freistellung ohne Bewilligung der FMA wirken? Nein.
    * @key p30b/abs1
    * @key p30c/abs1 -/
def wirkt (_ : Freistellung) (bewilligt : Bool) : Wertung := if bewilligt then .ja else .nein

/-- Muss die Bewilligung erteilt werden? Wenn die Erfüllung der Anforderungen des Art 7 beziehungsweise 8 CRR ausreichend
    nachgewiesen ist.
    * @key p30b/abs4
    * @key p30c/abs4 -/
def erteilen (_ : Freistellung) (ausreichendNachgewiesen : Wertung) : Wertung := match ausreichendNachgewiesen with | .ja => .ja | .nein => .offen | .offen => .offen

/-- Muss die FMA die Bewilligung entziehen? Wenn eine Voraussetzung nicht mehr vorliegt.
    * @key p30b/abs5/satz2
    * @key p30c/abs5/satz2 -/
def entziehen (_ : Freistellung) (eineVoraussetzungFehlt : Wertung) : Wertung := match eineVoraussetzungFehlt with | .ja => .ja | .nein => .offen | .offen => .offen

/-! ## Gemischte Finanzholding (§ 30d) -/

/-- Darf die FMA beschließen, dass auf Ebene der gemischten Finanzholding nur die entsprechende Bestimmung des FKG gilt?
    Nur bei gleichwertigen Bestimmungen und nach Konsultation; ob sie es tut, ist Ermessen.
    * @key p30d/abs1 -/
def fkgAllein (gleichwertig : Wertung) (konsultiert : Bool) : Wertung := gleichwertig.und (if konsultiert then .offen else .nein)

/-- Die Branche, deren Recht gewählt werden darf. -/
inductive Branche where
  /-- Die Versicherungsbranche. -/
  | versicherung
  /-- Die Bankenbranche. -/
  | bank
  /-- Gleicher Anteil: Der Satz regelt es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Welches Recht im Fall des Abs 2 (Versicherungsaufsicht und Bankaufsicht gleichwertig) gewählt werden darf: das der Branche mit
    dem höheren durchschnittlichen Anteil (Anteile in Promille); bei gleichem Anteil regelt es der Satz nicht.
    * @key p30d/abs2 -/
def hoehererAnteil (versicherungPromille bankPromille : Nat) : Branche :=
  if bankPromille < versicherungPromille then .versicherung
  else if versicherungPromille < bankPromille then .bank else .offen

/-! ## Sätze -/

/-- **Entstehen:** Ohne Bewilligung, ohne Zustimmung aller Versammlungen oder ohne Vertrag kein Verbund; außerhalb Österreichs nie. -/
theorem bwg_verbund_entsteht :
    bildbar true true .ja = .ja ∧ bildbar false true .ja = .nein ∧ bildbar true false .ja = .nein ∧ bildbar true true .offen = .offen ∧
    entstanden true true true = .ja ∧ entstanden false true true = .nein ∧ entstanden true false true = .nein ∧
    entstanden true true false = .nein ∧ bewilligungPflicht .ja = .ja ∧ bewilligungPflicht .nein = .offen ∧ bewilligungPflicht .offen = .offen ∧
    allenZugestellt true = .ja ∧ allenZugestellt false = .offen ∧ bewilligungFingiert true = .ja ∧ bewilligungFingiert false = .offen := by
  decide

set_option maxRecDepth 8192 in
/-- **Fristen:** drei Monate, auch über den Jahreswechsel und am Monatsende; der Antrag auf Austritt frühestens ein Jahr vorher. -/
theorem bwg_verbund_frist :
    entscheidungsfristEnde ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩ ∧ entscheidungsfristEnde ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    antragRechtzeitig ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = true ∧ antragRechtzeitig ⟨2026, 6, 29⟩ ⟨2027, 6, 30⟩ = false ∧
    antragRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = true ∧ antragRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ = false := by
  decide

/-- **Austritt und Wirkungen.** -/
theorem bwg_verbund_austritt :
    austrittZulaessig true true = .ja ∧ austrittZulaessig false true = .nein ∧ austrittZulaessig true false = .nein ∧
    austrittBewilligen .ja = .ja ∧ austrittBewilligen .nein = .offen ∧ austrittBewilligen .offen = .offen ∧ wegfallFeststellen true false = .ja ∧
    wegfallFeststellen false true = .ja ∧ wegfallFeststellen false false = .offen ∧ abs6Vorschrift true false false = .nein ∧
    abs6Vorschrift true true true = .ja ∧ abs6Vorschrift true true false = .nein ∧ abs6Vorschrift true false true = .nein ∧
    abs6Vorschrift false false false = .offen ∧
    alsEinKreditinstitut true = .ja ∧ alsEinKreditinstitut false = .offen ∧ weisungsgebunden false true = .ja ∧
    weisungsgebunden true true = .nein ∧ weisungsgebunden false false = .offen := by
  decide

/-- **Freistellungen und Finanzholding.** -/
theorem bwg_verbund_freistellung :
    wirkt .institutsebene false = .nein ∧ wirkt .liquiditaetsuntergruppe true = .ja ∧ erteilen .institutsebene .ja = .ja ∧
    erteilen .liquiditaetsuntergruppe .nein = .offen ∧ erteilen .institutsebene .offen = .offen ∧ entziehen .institutsebene .ja = .ja ∧ entziehen .institutsebene .nein = .offen ∧ entziehen .institutsebene .offen = .offen ∧
    fkgAllein .ja true = .offen ∧ fkgAllein .nein true = .nein ∧ fkgAllein .ja false = .nein ∧
    hoehererAnteil 600 400 = .versicherung ∧ hoehererAnteil 400 600 = .bank ∧ hoehererAnteil 500 500 = .offen := by
  decide

end AustrianLawLean.BWG.Verbund
