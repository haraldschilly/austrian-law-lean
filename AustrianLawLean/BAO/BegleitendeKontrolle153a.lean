import AustrianLawLean.BAO.Aussenpruefung147
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Begleitende Kontrolle und Begleitung einer Unternehmensübertragung (§§ 153a bis 153l BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 153a
(`NOR40217478`), § 153b (`NOR40246297`) seit 20. Juli 2022, § 153c (`NOR40217480`), § 153d (`NOR40217481`), § 153e
(`NOR40217482`), § 153f (`NOR40217483`), § 153g (`NOR40217484`) seit 1. Jänner 2021, § 153h (`NOR40262249`), § 153j
(`NOR40262251`), § 153k (`NOR40262252`), § 153l (`NOR40262253`) seit 1. Dezember 2024, § 153i (`NOR40271083`) seit
1. September 2025. Vorfassung (historisch): § 153b (`NOR40217479`), mit denselben Bedingungen und derselben
Umsatzgrenze; sie unterscheidet sich nur in Abs 3 (§ 323 Abs 63 BAO).

Übergangsrecht (§ 323 Abs 55 BAO, `NOR40279883`): § 148 Abs 3a und die §§ 153a bis 153g gelten ab 1. Jänner 2019; für Teilnehmer des
Pilotprojekts ‚Horizontal Monitoring‘ am 31. Dezember 2018 entfällt die Voraussetzung des § 153b Abs 4 Z 3, wenn der
Antrag bis 30. Juni 2019 (bei Privatstiftungen bis 31. Dezember 2019) gestellt wurde. Der Antrag vor 2019 ist nicht
erfasst.

Materialien: ErlRV 190 BlgNR 26. GP zu § 153b Abs 4 Z 3 (Umsatzerlöse ‚der letzten beiden vollendeten
Wirtschaftsjahre‘; die Grenze von 40 Millionen Euro knüpft an die Größenklasse des § 221 Abs 2 UGB an). Ob jedes Jahr
für sich oder beide zusammen, sagen sie nicht.

Zitate:
* **§ 323 Abs 55 Z 2 Satz 1 BAO:** „Für Unternehmer, die am 31. Dezember 2018 am Pilotprojekt „Horizontal Monitoring“ teilgenommen und bis zum 30. Juni 2019 einen Antrag gemäß § 153b gestellt haben, ist das Pilotprojekt so lange fortzusetzen, bis die lückenlose Überführung in die begleitende Kontrolle gewährleistet ist, falls im Zeitpunkt der Antragstellung alle Voraussetzungen der §§ 153a bis 153g vorliegen; das Erfüllen der Voraussetzung des § 153b Abs. 4 Z 3 ist nicht erforderlich.“
* **§ 323 Abs 55 Z 2 Satz 2 BAO:** „Das gilt für Privatstiftungen im Sinn des § 153b Abs. 1 Z 2 sinngemäß, wenn mindestens eine antragstellende Privatstiftung die Voraussetzung des § 153b Abs. 2 erster Satz erfüllt und der Antrag gemäß § 153b bis zum 31. Dezember 2019 gestellt worden ist.“
* **§ 153a Satz 1 BAO:** „Anstelle einer Außenprüfung gemäß § 147 Abs. 1 ist auf Antrag eine begleitende Kontrolle durchzuführen.“
* **§ 153a Satz 2 BAO:** „Die begleitende Kontrolle kann einen einzelnen Unternehmer oder einen Kontrollverbund umfassen.“
* **§ 153a Satz 3 BAO:** „Während der begleitenden Kontrolle besteht eine erhöhte Offenlegungspflicht nach Maßgabe des § 153f Abs. 1 und ein laufender Kontakt zwischen den Unternehmern und den Organen des Finanzamtes für Großbetriebe nach Maßgabe des § 153f Abs. 4.“
* **§ 153a Satz 4 BAO:** „Das Finanzamt für Großbetriebe hat dem einzelnen Unternehmer oder den Unternehmern des Kontrollverbunds Auskünfte über bereits verwirklichte oder noch nicht verwirklichte Sachverhalte zu erteilen.“
* **§ 153b Abs 1 Satz 1 BAO:** „Einen Antrag auf begleitende Kontrolle kann stellen“
* **§ 153b Abs 1 Z 1 BAO:** „ein Unternehmer gemäß § 1, 2 oder 3 UGB oder“
* **§ 153b Abs 1 Z 2 BAO:** „eine Privatstiftung, die alleine oder gemeinsam mit anderen Privatstiftungen mit mehr als 50% des Kapitals und der Stimmrechte an Unternehmern gemäß Z 1 unmittelbar beteiligt ist.“
* **§ 153b Abs 1 Schlussteil BAO:** „Voraussetzung ist, dass die Geschäftsleitung, der Sitz oder der Wohnsitz im Inland liegt oder eine inländische Betriebsstätte besteht.“
* **§ 153b Abs 2 Satz 1 BAO:** „Der Antrag kann für den Antragsteller und für einige oder alle der mit diesem im Sinne des Abs. 5 verbundenen Unternehmer mit Geschäftsleitung, Sitz oder Betriebsstätte im Inland gestellt werden (Kontrollverbund).“
* **§ 153b Abs 2 Satz 2 BAO:** „Ist einer der Unternehmer des Kontrollverbunds Gruppenträger oder Mitglied einer Unternehmensgruppe im Sinne des § 9 KStG 1988, muss der Antrag alle inländischen Mitglieder und den Gruppenträger der Unternehmensgruppe umfassen.“
* **§ 153b Abs 3 Satz 1 BAO:** „Der Antrag ist vom obersten Unternehmer der Beteiligungskette oder von der Privatstiftung im Verfahren FinanzOnline beim Finanzamt für Großbetriebe zu stellen.“
* **§ 153b Abs 3 Satz 2 BAO:** „Er ist von den gesetzlichen Vertretern aller im Antrag angeführten Unternehmer im Verfahren FinanzOnline zu bestätigen.“
* **§ 153b Abs 3 Satz 3 BAO:** „Die letzte Bestätigung bestimmt den Zeitpunkt der Antragstellung.“
* **§ 153b Abs 4 Satz 1 BAO:** „Der Antrag kann unter folgenden Voraussetzungen gestellt werden:“
* **§ 153b Abs 4 Z 1 BAO:** „Jeder im Antrag angeführte Unternehmer ist nach dem UGB oder anderen gesetzlichen Vorschriften zur Führung von Büchern verpflichtet oder führt freiwillig Bücher und hat im Inland seine Geschäftsleitung, seinen Sitz, seinen Wohnsitz oder eine Betriebsstätte.“
* **§ 153b Abs 4 Z 2 BAO:** „Über keinen im Antrag angeführten Unternehmer ist in den fünf Jahren vor der Antragstellung wegen eines in den letzten sieben Jahren vor der Antragstellung vorsätzlich oder grob fahrlässig begangenen Finanzvergehens rechtskräftig eine Strafe oder Verbandsgeldbuße verhängt worden.“
* **§ 153b Abs 4 Z 3 Satz 1 BAO:** „Mindestens einer der im Antrag angeführten Unternehmer“
* **§ 153b Abs 4 Z 3 Strich 1 BAO:** „hatte in den beiden Wirtschaftsjahren vor der Antragstellung Umsatzerlöse gemäß § 189a Z 5 UGB von mehr als 40 Millionen Euro,“
* **§ 153b Abs 4 Z 3 Strich 2 BAO:** „ist ein Kreditinstitut im Sinne des § 1 Abs. 1 BWG oder eine Zweigstelle eines CRR-Kreditinstitutes aus einem Mitgliedstaat gemäß § 9 BWG oder“
* **§ 153b Abs 4 Z 3 Strich 3 BAO:** „ist ein Versicherungsunternehmen im Sinne des § 5 Z 1 oder ein Rückversicherungsunternehmen im Sinne des § 5 Z 2 des Versicherungsaufsichtsgesetzes 2016, BGBl. I Nr. 34/2015.“
* **§ 153b Abs 4 Z 4 BAO:** „Es liegt ein Gutachten eines Wirtschaftsprüfers oder Steuerberaters vor, dass jeder im Antrag angeführte Unternehmer bzw. die antragstellende Privatstiftung von einem Steuerkontrollsystem gemäß Abs. 6 erfasst ist.“
* **§ 153b Abs 5 BAO:** „Ein verbundener Unternehmer im Sinne des Abs. 2 liegt vor, wenn an diesem entweder eine direkte oder eine indirekte Beteiligung von mehr als 50 % des Kapitals und der Stimmrechte besteht oder wenn eine finanzielle Verbindung im Sinne des § 9 Abs. 4 KStG 1988 mit Bescheid festgestellt worden ist.“
* **§ 153b Abs 6 Satz 1 BAO:** „Das Steuerkontrollsystem umfasst die Summe aller Maßnahmen (Prozesse und Prozessschritte), die gewährleisten, dass die Besteuerungsgrundlagen für die jeweilige Abgabenart in der richtigen Höhe ausgewiesen und die darauf entfallenden Steuern termingerecht und in der richtigen Höhe abgeführt werden.“
* **§ 153b Abs 6 Satz 2 BAO:** „Es leitet sich aus der Analyse aller steuerrelevanten Risiken ab und wird an geänderte Rahmenbedingungen laufend angepasst.“
* **§ 153b Abs 6 Satz 3 BAO:** „Die Risikoanalyse, die daraus folgenden Prozesse und Prozessschritte sowie die erforderlichen Kontrollmaßnahmen sind überprüfbar dokumentiert.“
* **§ 153b Abs 6 Satz 4 BAO:** „Die Dokumentation wird laufend aktualisiert.“
* **§ 153b Abs 7 Satz 1 BAO:** „Der Bundesminister für Finanzen wird ermächtigt, die Systematik, nach der bei der Erstellung des Gutachtens des Wirtschaftsprüfers oder Steuerberaters über das Steuerkontrollsystem vorzugehen ist und den Aufbau und die erforderlichen Mindestinhalte des Gutachtens des Wirtschaftsprüfers oder Steuerberaters (Abs. 4 Z 4) mit Verordnung festzulegen.“
* **§ 153b Abs 7 Satz 2 BAO:** „Das Gutachten des Wirtschaftsprüfers oder Steuerberaters ist spätestens nach einem Zeitraum von drei Jahren zu erneuern, hat mit einer qualifizierten elektronischen Signatur oder einem qualifizierten elektronischen Siegel des Wirtschaftsprüfers oder Steuerberaters versehen zu sein und ist im Verfahren FinanzOnline zu übermitteln.“
* **§ 153b Abs 7 Satz 3 BAO:** „Die erstmalige Übermittlung hat gleichzeitig mit der Antragstellung zu erfolgen.“
* **§ 153c Abs 1 Satz 1 BAO:** „Das Finanzamt für Großbetriebe hat das Vorliegen der Voraussetzungen des § 153b bei dem in Antrag angeführten Unternehmer bzw. bei den im Antrag angeführten Unternehmern zu prüfen.“
* **§ 153c Abs 1 Satz 2 BAO:** „Liegen diese Voraussetzungen vor, ist eine Außenprüfung (§ 147) des Unternehmers bzw. der Unternehmer betreffend die von § 153e Abs. 1 umfassten Abgabenarten durchzuführen, wenn für die letzten fünf Jahre vor der Antragstellung nicht bereits eine Außenprüfung stattgefunden hat.“
* **§ 153c Abs 1 Satz 3 BAO:** „Ist das Finanzamt Österreich für einen im Antrag angeführten Unternehmer zuständig, kann ein Organ des Finanzamtes für Großbetriebe die Außenprüfung im Auftrag des Finanzamtes Österreich durchführen.“
* **§ 153c Abs 2 Satz 1 BAO:** „Nach Abschluss der Außenprüfung bzw. der Außenprüfungen hat das Finanzamt für Großbetriebe zu beurteilen, ob sich der im Antrag angeführte Unternehmer bzw. die im Antrag angeführten Unternehmer als steuerlich zuverlässig erwiesen haben.“
* **§ 153c Abs 2 Satz 2 BAO:** „Bei der Beurteilung der steuerlichen Zuverlässigkeit sind insbesondere zu berücksichtigen:“
* **§ 153c Abs 2 Z 1 BAO:** „das Verhalten während der Außenprüfung gemäß Abs. 1 und die Feststellungen dieser Außenprüfung;“
* **§ 153c Abs 2 Z 2 BAO:** „die Feststellungen der in den letzten fünf Jahren vor der Antragstellung durchgeführten Außenprüfungen;“
* **§ 153c Abs 2 Z 3 Satz 1 BAO:** „das steuerliche Verhalten in den letzten fünf Jahren vor Antragstellung, insbesondere:“
* **§ 153c Abs 2 Z 3 lit a BAO:** „die bisherige Befolgung der Offenlegungs-, Wahrheits- und Anzeigepflichten,“
* **§ 153c Abs 2 Z 3 lit b BAO:** „die Anzahl der verspätet abgegebenen Abgabenerklärungen,“
* **§ 153c Abs 2 Z 3 lit c BAO:** „die Anzahl der vorgenommenen Schätzung(en) gemäß § 184,“
* **§ 153c Abs 2 Z 3 lit d BAO:** „die Häufigkeit des Umstandes, dass Abgaben nicht am Fälligkeitstag entrichtetet worden sind, deren Betrag und die Dauer der Säumnis,“
* **§ 153c Abs 2 Z 3 lit e BAO:** „die Anzahl der Ansuchen um Stundung oder Ratenzahlung,“
* **§ 153c Abs 2 Z 3 lit f BAO:** „anhängige und noch nicht rechtskräftig abgeschlossene Finanzstrafverfahren,“
* **§ 153c Abs 2 Z 3 lit g BAO:** „eine Mitteilung eines Verdachts auf Vorliegen eines Scheinunternehmens gemäß § 8 des Sozialbetrugsbekämpfungsgesetzes, BGBl. I Nr. 113/2015,“
* **§ 153c Abs 2 Z 3 lit h BAO:** „eine deutliche Verbesserung der Selbstkontrolle aus Anlass einer strafrechtlichen Verfolgung.“
* **§ 153d Abs 1 Satz 1 BAO:** „Nach Abschluss der Prüfung des Antrags auf begleitende Kontrolle für den Antragsteller und alle im Antrag angeführten Unternehmer hat das Finanzamt für Großbetriebe mit Bescheid den Wechsel in die begleitende Kontrolle für den Antragsteller und jene Unternehmer zu verfügen, die sich als steuerlich zuverlässig erwiesen haben und auch alle übrigen Voraussetzungen erfüllen.“
* **§ 153d Abs 1 Satz 2 BAO:** „Für die übrigen im Antrag angeführten Unternehmer ist der Antrag mit Bescheid abzuweisen.“
* **§ 153d Abs 1 Satz 3 BAO:** „Dieser Bescheid hat den Zeitpunkt zu enthalten, ab dem eine begleitende Kontrolle stattfindet: Das ist bei zu veranlagenden Abgaben der Beginn des der Bescheiderlassung folgenden Veranlagungsjahres, bei allen anderen Abgaben der Beginn des der Bescheiderlassung folgenden Kalenderjahres.“
* **§ 153d Abs 2 Satz 1 BAO:** „Der Bescheid ist gegenüber allen Unternehmern des Kontrollverbundes zu erlassen.“
* **§ 153d Abs 2 Satz 2 BAO:** „Mit der Zustellung des Bescheides an den Antragsteller gilt die Zustellung an alle als vollzogen, wenn auf diese Rechtsfolge in der Ausfertigung hingewiesen wird.“
* **§ 153d Abs 3 Satz 1 BAO:** „Soll nach Rechtskraft des Bescheides gemäß Abs. 1 ein weiterer Unternehmer in die begleitende Kontrolle einbezogen werden, hat der ursprüngliche Antragsteller einen Ergänzungsantrag zu stellen.“
* **§ 153d Abs 3 Satz 2 BAO:** „Dabei gelten die §§ 153b, 153c sowie Abs. 1 und 2 sinngemäß.“
* **§ 153e Abs 1 BAO:** „Die begleitende Kontrolle umfasst alle in die Zuständigkeit des Finanzamtes für Großbetriebe fallenden abgabenrechtlichen Pflichten der Unternehmer, ausgenommen jene, die von der Lohnsteuerprüfung gemäß § 86 EStG 1988 umfasst sind.“
* **§ 153e Abs 2 BAO:** „Im Rahmen der begleitenden Kontrolle kann das Finanzamt für Großbetriebe jederzeit die von der begleitenden Kontrolle umfassten Abgabenarten hinsichtlich der tatsächlichen und rechtlichen Verhältnisse prüfen, die für ihre Erhebung bedeutsam sind.“
* **§ 153f Abs 1 BAO:** „Ab der Rechtskraft des Bescheides gemäß § 153d Abs. 1 haben die Unternehmer des Kontrollverbunds unbeschadet anderer abgabenrechtlicher Offenlegungspflichten jene Umstände unaufgefordert vor Abgabe der Abgabenerklärungen offenzulegen, hinsichtlich derer ein ernsthaftes Risiko einer abweichenden Beurteilung durch das Finanzamt für Großbetriebe besteht, wenn sie nicht unwesentliche Auswirkungen auf das steuerliche Ergebnis haben können.“
* **§ 153f Abs 2 BAO:** „Ab der Rechtskraft des Bescheides gemäß § 153d Abs. 1 darf eine Außenprüfung gemäß § 147 Abs. 1 ausschließlich nach Maßgabe des § 148 Abs. 3a erfolgen.“
* **§ 153f Abs 3 Satz 1 BAO:** „Das Finanzamt für Großbetriebe hat einheitlich für alle Unternehmer des Kontrollverbunds die mit der Vornahme der begleitenden Kontrolle beauftragten Organe und die den Gegenstand der begleitenden Kontrolle bildenden Abgabenarten (Auftrag zur begleitenden Kontrolle) elektronisch im Verfahren FinanzOnline bekannt zu geben.“
* **§ 153f Abs 3 Satz 2 BAO:** „Der Antragsteller hat den Auftrag zur begleitenden Kontrolle im Namen aller Unternehmer des Kontrollverbunds im Verfahren FinanzOnline zu bestätigen.“
* **§ 153f Abs 3 Satz 3 BAO:** „Gegen den Auftrag zur begleitenden Kontrolle ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 153f Abs 4 Satz 1 BAO:** „Während der begleitenden Kontrolle haben zumindest vier Mal pro Kalenderjahr Besprechungen zwischen Vertretern der Unternehmer des Kontrollverbunds sowie Organen des Finanzamtes für Großbetriebe stattzufinden.“
* **§ 153f Abs 4 Satz 2 BAO:** „Über diese Besprechungen sind Niederschriften gemäß § 87 zu erstellen.“
* **§ 153f Abs 5 Satz 1 BAO:** „Der Antragsteller hat dafür zu sorgen, dass rechtzeitig vor Ablauf der Frist gemäß § 153b Abs. 7 oder im Fall von wesentlichen Veränderungen des Steuerkontrollsystems das Gutachten des Wirtschaftsprüfers oder Steuerberaters über die Einrichtung erneuert wird und die bzw. das mit einer qualifizierten elektronischen Signatur oder einem qualifizierten elektronischen Siegel des Wirtschaftsprüfers oder Steuerberaters versehene Gutachten im Verfahren FinanzOnline zu übermitteln.“
* **§ 153f Abs 5 Satz 2 BAO:** „Das neue Gutachten und alle weiteren müssen Aussagen über die Wirksamkeit des Steuerkontrollsystems enthalten.“
* **§ 153f Abs 5 Satz 3 BAO:** „Das Finanzamt für Großbetriebe hat das Vorliegen und die Plausibilität des Gutachtens regelmäßig zu überprüfen.“
* **§ 153g Abs 1 Satz 1 BAO:** „Stellen sämtliche Unternehmer des Kontrollverbunds den Antrag, die begleitende Kontrolle zu beenden, hat das Finanzamt für Großbetriebe einen Bescheid zu erlassen, der die Geltungsdauer des Bescheides gemäß § 153d Abs. 1“
* **§ 153g Abs 1 Z 1 BAO:** „bei zu veranlagenden Abgaben mit dem letzten veranlagten Jahr,“
* **§ 153g Abs 1 Z 2 BAO:** „bei allen anderen Abgaben mit dem zuletzt abgelaufenen Kalenderjahr“
* **§ 153g Abs 1 Schlussteil BAO:** „beendet.“
* **§ 153g Abs 2 Satz 1 BAO:** „Stellt ein einzelner Unternehmer des Kontrollverbunds den Antrag, die begleitende Kontrolle zu beenden, hat das Finanzamt für Großbetriebe den Bescheid gemäß § 153d Abs. 1 insoweit abzuändern, als die begleitende Kontrolle für den antragstellenden Unternehmer“
* **§ 153g Abs 2 Z 1 BAO:** „bei zu veranlagenden Abgaben mit dem letzten veranlagten Jahr,“
* **§ 153g Abs 2 Z 2 BAO:** „bei allen anderen Abgaben mit dem zuletzt abgelaufenen Kalenderjahr“
* **§ 153g Abs 2 Schlussteil BAO:** „geendet hat.“
* **§ 153g Abs 3 Satz 1 BAO:** „Wenn eines der Erfordernisse des § 153b oder § 153c nicht mehr erfüllt wird oder wenn ein Unternehmer des Kontrollverbundes gegen die Pflichten des § 153f verstoßen hat oder wenn das Gutachten gemäß § 153b Abs. 4 Z 4 nicht (mehr) plausibel ist, kann das Finanzamt für Großbetriebe den Bescheid gemäß § 153d Abs. 1 insoweit abändern, als die begleitende Kontrolle für den betroffenen Unternehmer“
* **§ 153g Abs 3 Z 1 BAO:** „bei zu veranlagenden Abgaben mit dem letzten veranlagten Jahr,“
* **§ 153g Abs 3 Z 2 BAO:** „bei allen anderen Abgaben mit dem zuletzt abgelaufenen Kalenderjahr“
* **§ 153g Abs 3 Schlussteil BAO:** „geendet hat.“
* **§ 153g Abs 4 BAO:** „Für Gruppenträger und sämtliche inländische Mitglieder einer Unternehmensgruppe im Sinne des § 9 KStG 1988 kann ein Antrag gemäß Abs. 2 nur gemeinsam gestellt werden und eine Abänderung des Bescheides gemäß Abs. 3 nur gemeinsam ergehen.“
* **§ 153h Abs 1 Satz 1 BAO:** „Eine natürliche Person, die angibt, innerhalb von zwei Jahren“
* **§ 153h Abs 1 Z 1 BAO:** „einen Betrieb,“
* **§ 153h Abs 1 Z 2 BAO:** „einen Teilbetrieb oder“
* **§ 153h Abs 1 Z 3 BAO:** „einen Anteil an einer Mitunternehmerschaft, an der ausschließlich Angehörige des Antragstellers beteiligt sind,“
* **§ 153h Abs 1 Schlussteil BAO:** „im Sinn des § 24 EStG 1988 an eine oder mehrere Personen aus dem Kreis ihrer Angehörigen übertragen zu wollen, kann einen Antrag auf Begleitung der Unternehmensübertragung stellen.“
* **§ 153h Abs 2 BAO:** „Während der Begleitung der Unternehmensübertragung besteht nach Maßgabe des § 153k eine erhöhte Offenlegungspflicht und ein laufender Kontakt zwischen dem voraussichtlichen Erwerber und den Organen des Finanzamtes Österreich.“
* **§ 153h Abs 3 Satz 1 BAO:** „Nach Beendigung der Begleitung einer Unternehmensübertragung gemäß § 153l Abs. 1 sind die von dieser umfassten (Teil-)Betriebe für die jeweils umfassten Zeiträume von einer Außenprüfung auszunehmen.“
* **§ 153h Abs 3 Satz 2 BAO:** „Für die Mitunternehmerschaft gilt § 148 Abs. 3a sinngemäß.“
* **§ 153i Abs 1 BAO:** „Der Antrag auf Begleitung einer Unternehmensübertragung kann gestellt werden, wenn für die Erhebung der Umsatzsteuer bzw. der Einkommensteuer des Antragstellers und sämtlicher im Antrag angeführter voraussichtlicher Erwerber – sowie gegebenenfalls für die Feststellung der Einkünfte der Mitunternehmerschaft – das Finanzamt Österreich zuständig ist.“
* **§ 153i Abs 2 BAO:** „Der Antrag ist beim Finanzamt Österreich durch Übermittlung des amtlichen elektronischen Formulars im Verfahren FinanzOnline zu stellen.“
* **§ 153i Abs 3 Satz 1 BAO:** „Als Teil des Antrags ist im Verfahren FinanzOnline eine Erklärung darüber zu übermitteln, dass an der Begleitung der Unternehmensübertragung mitgewirkt wird und dass der Offenbarung von Informationen, die der abgabenrechtlichen Geheimhaltung unterliegen, zugestimmt wird, soweit dies für die Durchführung der Begleitung der Unternehmensübertragung erforderlich ist.“
* **§ 153i Abs 3 Satz 2 BAO:** „Diese Erklärung ist vom Antragsteller sowie von allen angeführten voraussichtlichen Erwerbern und – im Fall der Übertragung eines Mitunternehmeranteils – von sämtlichen Mitunternehmern zu unterzeichnen.“
* **§ 153i Abs 3 Satz 3 BAO:** „Die Unterzeichnung kann entweder mittels qualifizierter elektronischer Signatur oder durch eine elektronische Abbildung der eigenhändigen Unterschrift erfolgen.“
* **§ 153i Abs 3 Satz 4 BAO:** „Enthält der Antrag elektronische Abbildungen einer eigenhändigen Unterschrift, ist der Antragsteller verpflichtet, das Original einer jeden betroffenen Unterschrift sieben Jahre lang zu Beweiszwecken aufzubewahren.“
* **§ 153j Abs 1 Satz 1 BAO:** „Das Finanzamt Österreich hat das Vorliegen der Voraussetzungen für die Begleitung der Unternehmensübertragung zu prüfen.“
* **§ 153j Abs 1 Satz 2 BAO:** „Liegen die Voraussetzungen vor, ist eine Außenprüfung (§ 147) des Antragstellers und gegebenenfalls der Mitunternehmerschaft, deren Anteile er zu übertragen beabsichtigt, durchzuführen.“
* **§ 153j Abs 1 Satz 3 BAO:** „Mit der Bekanntgabe des Prüfungsauftrags gegenüber dem Antragsteller gilt der Antrag als erledigt.“
* **§ 153j Abs 2 Satz 1 BAO:** „Für diese Außenprüfung gilt Folgendes:“
* **§ 153j Abs 2 Z 1 BAO:** „Sie umfasst die letzten drei Jahre vor der Antragstellung, für die bereits eine Abgabenerklärung abgegeben worden ist, wenn nicht bereits eine Außenprüfung stattgefunden hat.“
* **§ 153j Abs 2 Z 2 BAO:** „Sie ist tunlichst innerhalb von drei Monaten ab dem Zeitpunkt der Antragstellung zu beginnen.“
* **§ 153j Abs 2 Z 3 BAO:** „Sie umfasst alle in die Zuständigkeit des Finanzamtes Österreich fallenden Abgaben, ausgenommen jene, die von der Lohnsteuerprüfung gemäß § 86 EStG 1988 umfasst sind.“
* **§ 153j Abs 2 Z 4 BAO:** „Sie ist tunlichst innerhalb von sechs Monaten ab dem Beginn der Prüfung abzuschließen.“
* **§ 153j Abs 3 BAO:** „Liegen die Voraussetzungen für die Begleitung der Unternehmensübertragung nicht vor, ist der Antrag mit Bescheid abzuweisen“
* **§ 153k Abs 1 BAO:** „Ab dem Zeitpunkt der Antragstellung bis zur Beendigung der Begleitung der Unternehmensübertragung haben der Antragsteller und sämtliche im Antrag angeführten voraussichtlichen Erwerber unbeschadet anderer abgabenrechtlicher Offenlegungspflichten jene Umstände unaufgefordert vor Abgabe der Abgabenerklärungen offenzulegen, die für die abgabenrechtliche Würdigung der Übertragung des (Teil-)Betriebs oder Mitunternehmeranteils relevant sind und hinsichtlich derer ein ernsthaftes Risiko einer abweichenden Beurteilung durch das Finanzamt Österreich besteht, wenn sie nicht unwesentliche Auswirkungen auf das steuerliche Ergebnis haben können.“
* **§ 153k Abs 2 Satz 1 BAO:** „Während der Begleitung der Unternehmensübertragung können zur Klärung abgabenrechtlicher Fragen im Zusammenhang mit der Übertragung des (Teil-)Betriebs oder Mitunternehmeranteils Besprechungen zwischen dem Antragsteller und den im Antrag angeführten voraussichtlichen Erwerbern und Organen des Finanzamtes Österreich stattfinden.“
* **§ 153k Abs 2 Satz 2 BAO:** „Über diese Besprechungen sind Niederschriften gemäß § 87 zu erstellen.“
* **§ 153k Abs 3 BAO:** „Während der Begleitung der Unternehmensübertragung hat das Finanzamt Österreich einem im Antrag angeführten voraussichtlichen Erwerber Auskünfte über bereits verwirklichte oder noch nicht verwirklichte Sachverhalte zu erteilen, soweit sie mit der Übertragung des Betriebs, Teilbetriebs oder Mitunternehmeranteils in einem inhaltlichen Zusammenhang stehen und nicht die Möglichkeit zur Beantragung eines Auskunftsbescheids gemäß § 118 besteht.“
* **§ 153l Abs 1 BAO:** „Die Begleitung der Unternehmensübertragung endet im Zeitpunkt des Einlangens der letzten Abgabenerklärung, die das Kalenderjahr betrifft, in dem die Unternehmensübertragung abgeschlossen wurde.“
* **§ 153l Abs 2 Satz 1 BAO:** „Vor diesem Zeitpunkt endet die Begleitung der Unternehmensübertragung im Fall eines entsprechenden Antrags.“
* **§ 153l Abs 2 Satz 2 BAO:** „Ein solcher Antrag kann von jedem voraussichtlichen Erwerber gestellt werden, jedoch erst, nachdem sämtliche Außenprüfungen gemäß § 153j abgeschlossen sind.“
* **§ 153l Abs 2 Satz 3 BAO:** „In diesem Fall hat das Finanzamt Österreich die Begleitung der Unternehmensübertragung einzustellen, womit der Antrag als erledigt gilt.“
* **§ 153l Abs 3 Satz 1 BAO:** „Von Amts wegen kann die Begleitung der Unternehmensübertragung mit Bescheid beendet werden“
* **§ 153l Abs 3 Z 1 BAO:** „wenn der Vorgang der Unternehmensübertragung unterbrochen oder abgebrochen wird;“
* **§ 153l Abs 3 Z 2 BAO:** „wenn über das zu übertragende Unternehmen ein Insolvenzverfahren eröffnet wird oder“
* **§ 153l Abs 3 Z 3 BAO:** „wenn für die Erhebung der Umsatzsteuer bzw. der Einkommensteuer des Antragstellers oder eines der im Antrag angeführten voraussichtlichen Erwerber oder – gegebenenfalls – für die Feststellung der Einkünfte der Mitunternehmerschaft – nicht mehr das Finanzamt Österreich zuständig ist.“
* **§ 153l Abs 4 BAO:** „Die Betroffenen sind über die Beendigung der Unternehmensübertragung zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026: `ris.py judikatur "BAO §153b" --gericht Vwgh`: 0 Treffer. §§ 153a und 153c bis 153l nicht
abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 153b Abs 4 Z 3: ‚in den beiden Wirtschaftsjahren vor der Antragstellung Umsatzerlöse … von mehr als 40 Millionen Euro‘
  kann jedes Jahr für sich oder beide zusammen meinen. Näher liegt ‚jedes für sich‘ (die Größenklassen des § 221 UGB
  zählen je Stichtag); ausgesprochen ist es weder im Text noch in den Materialien. Das Modell gibt offen.

## Befunde

* **Antragen können Unternehmer oder Privatstiftungen mit Sitz, Geschäftsleitung, Wohnsitz oder Betriebsstätte im
  Inland, ohne einschlägige Strafe, mit Gutachten und mit Bank, Versicherung oder mehr als 40 Millionen Euro Umsatz; es
  braucht noch die Zuverlässigkeit und den Bescheid (`bao_antrag153b_grenzfaelle`).**
* **Ob die 40 Millionen in jedem der beiden Jahre oder zusammen erreicht sein müssen, ist offen
  (`bao_umsatz153b_grenzfaelle`).**
* **Bei der Übertragung an Angehörige prüft das Finanzamt die letzten drei Jahre mit Erklärung und begleitet bis zur
  letzten Erklärung für das Jahr des Abschlusses (`bao_pruefungsjahre153j_grenzfaelle`).**

## Annahmen

* Die Fünfjahresfrist der Strafe wird vom Antragstag zurückgerechnet, die Siebenjahresfrist vom Antragstag zur Tatzeit;
  am ersten Tag selbst und am Antragstag sagt das Modell offen. Rechtskraft oder Tat nach dem Antrag liegen nicht ‚vor
  der Antragstellung‘.
* Ob die Zuverlässigkeit gegeben ist, ob eine Offenlegungspflicht ein ernstliches Risiko betrifft und ob der Vorschlag
  des Gutachtens plausibel ist, sind Wertungen.

## Nicht modelliert

@nicht-modelliert p153c/abs2/satz2: Kriterien der Zuverlässigkeit sind nur beispielhaft (‚insbesondere‘) und ungewichtet; sie gehen als eine Wertung in `bao_bescheid153c` ein.

@nicht-modelliert p153b/abs2/satz1: Wahlrecht, für welche verbundenen Unternehmer beantragt wird; Eingabe `verbund`.

@nicht-modelliert p153a/t1/satz2, p153a/t1/satz3, p153a/t1/satz4: Überblick über Umfang, Offenlegung, Kontakt und Auskunft; die Regeln stehen in den §§ 153b und 153f.

@nicht-modelliert p153b/abs3/satz1: Wer den Antrag bei welchem Amt stellt, ist eine Verfahrensvorschrift ohne Rechenschritt.

@nicht-modelliert p153b/abs6/satz1, p153b/abs6/satz2, p153b/abs6/satz3, p153b/abs6/satz4: Beschreibung des Steuerkontrollsystems; ob es besteht, sagt das Gutachten (Eingabe `imGutachten`).

@nicht-modelliert p153b/abs7/satz1, p153b/abs7/satz3: Verordnungsermächtigung und Zeitpunkt der ersten Übermittlung.

@nicht-modelliert p153c/abs1/satz1, p153c/abs1/satz3, p153c/abs2/z1, p153c/abs2/z2, p153c/abs2/z3/satz1, p153c/abs2/z3/lita, p153c/abs2/z3/litb, p153c/abs2/z3/litc, p153c/abs2/z3/litd, p153c/abs2/z3/lite, p153c/abs2/z3/litf, p153c/abs2/z3/litg, p153c/abs2/z3/lith: Prüfpflicht, Amtshilfe bei der Prüfung und die ungewichteten Umstände der Zuverlässigkeit (eine Wertung in `bao_bescheid153c`).

@nicht-modelliert p153d/abs2/satz1, p153d/abs2/satz2, p153d/abs3/satz1, p153d/abs3/satz2: Adressaten, Zustellfiktion und Ergänzungsantrag sind Verfahrensschritte.

@nicht-modelliert p153e/abs2: Prüfungsbefugnis während der Kontrolle (‚kann jederzeit‘); Ermessen ohne Bedingung.

@nicht-modelliert p153f/abs3/satz1, p153f/abs3/satz2, p153f/abs3/satz3, p153f/abs4/satz2, p153f/abs5/satz1, p153f/abs5/satz2, p153f/abs5/satz3: Auftrag zur Kontrolle, Niederschriften und laufende Gutachtenspflichten.

@nicht-modelliert p153g/abs1/z1, p153g/abs1/z2, p153g/abs1/s1, p153g/abs2/z1, p153g/abs2/z2, p153g/abs2/s1, p153g/abs3/z1, p153g/abs3/z2, p153g/abs3/s1: Mit welchem veranlagten oder abgelaufenen Jahr der Bescheid endet (je Fall ein bloßes Datum aus dem Akt).

@nicht-modelliert p153h/abs2: Verweis auf die Offenlegung nach § 153k und auf den laufenden Kontakt.

@nicht-modelliert p153j/abs1/satz1, p153j/abs1/satz2, p153j/abs2/satz1, p153j/abs2/z2, p153j/abs2/z3, p153j/abs2/z4: Pflichten des Amtes und bloße Sollfristen (‚tunlichst‘) der Prüfung.

@nicht-modelliert p153k/abs2/satz1, p153k/abs2/satz2, p153k/abs3: Besprechungen, Niederschriften und Auskünfte an Erwerber ohne Rechenschritt.

@nicht-modelliert p153l/abs2/satz3, p153l/abs4: Einstellung durch das Amt und Verständigung.

@nicht-modelliert p153i/abs3/satz4: Aufbewahrung des Originals der Unterschrift durch sieben Jahre; den Beginn der Frist nennt der Text nicht.

* Die Zustellfiktion und die Ergänzungsanträge des § 153d, die Zuständigkeit (§ 153i Abs 1) und die Angaben im Antrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153a bis 153l BAO | `bao_antrag153b_grenzfaelle`, `bao_umsatz153b_grenzfaelle`, `bao_beendigung153g_beispiele`, `bao_pruefungsjahre153j_grenzfaelle`

namespace AustrianLawLean.BAO.BegleitendeKontrolle153a

open AustrianLawLean.AVG.Fristen (Tag Datum tagNr)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Antrag und Voraussetzungen (§§ 153a, 153b) -/

/-- § 153a mit § 148 Abs 3a und § 153d Abs 1: Tritt die begleitende Kontrolle für das Veranlagungs- oder Kalenderjahr
    `jahr` an die Stelle der Außenprüfung? Erst mit dem Bescheid und ab dem Jahr, in dem sie beginnt; Antrag und
    erfüllte Voraussetzungen genügen nicht.
    @key p153a/t1/satz1 -/
def bao_statt_aussenpruefung (bescheidNach153d : Bool) (beginnJahr jahr : Nat) : Bool :=
  bescheidNach153d && decide (beginnJahr ≤ jahr)

/-- 40 Millionen Euro in Cent. -/
def bao_schwelle153b : Nat := 4000000000

/-- § 153b Abs 4 Z 3, erster Strich: Umsatzerlöse ‚in den beiden Wirtschaftsjahren‘ über 40 Millionen Euro. Ob jedes Jahr
    für sich oder beide zusammen gemeint sind, sagt der Text nicht; führen die Lesarten zu Verschiedenem, `offen`.
    @key p153b/abs4/z3/strich1 -/
def bao_umsatz153b (vorjahr vorvorjahr : Nat) : Wertung :=
  let jeJahr := decide (bao_schwelle153b < vorjahr) && decide (bao_schwelle153b < vorvorjahr)
  let zusammen := decide (bao_schwelle153b < vorjahr + vorvorjahr)
  if jeJahr then .ja else if zusammen then .offen else .nein

theorem bao_umsatz153b_grenzfaelle :
    bao_umsatz153b 4000000001 4000000000 = .offen ∧
    bao_umsatz153b 4000000001 4000000001 = .ja ∧ bao_umsatz153b 4000000000 4000000001 = .offen ∧
    bao_umsatz153b 2000000000 2000000000 = .nein ∧ bao_umsatz153b 2000000000 2000000001 = .offen ∧
    bao_umsatz153b 5000000000 0 = .offen ∧ bao_umsatz153b 0 0 = .nein := by decide

/-- Eine rechtskräftige Strafe oder Verbandsgeldbuße wegen eines vorsätzlichen oder grob fahrlässigen Finanzvergehens. -/
structure Strafe153b where
  /-- Tag der Rechtskraft. -/
  rechtskraft : Datum
  /-- Tag der Begehung. -/
  begangen : Datum
  deriving Repr

/-- Liegt der Tag innerhalb der letzten `jahre` vor dem Antrag? Am ersten Tag und am Antragstag offen; nach dem Antrag
    nein. -/
def bao_innerhalb (antrag : Datum) (jahre : Nat) (tag : Datum) : Wertung :=
  let grenze := tagNr (antrag.jahr - jahre) antrag.monat antrag.tag
  let d := tagNr tag.jahr tag.monat tag.tag
  let a := tagNr antrag.jahr antrag.monat antrag.tag
  if d < grenze || a < d then .nein else if d == grenze || d == a then .offen else .ja

/-- § 153b Abs 4 Z 2: Schließt die Strafe aus? Rechtskraft in den letzten fünf Jahren wegen einer Tat aus den letzten
    sieben Jahren.
    @key p153b/abs4/z2 -/
def bao_strafeSchliesstAus (antrag : Datum) (s : Strafe153b) : Wertung :=
  Wertung.und (bao_innerhalb antrag 5 s.rechtskraft) (bao_innerhalb antrag 7 s.begangen)

set_option maxRecDepth 100000 in
theorem bao_strafe153b_grenzfaelle :
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2022, 3, 2⟩, begangen := ⟨2020, 3, 2⟩ } = .ja ∧
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2022, 3, 1⟩, begangen := ⟨2025, 1, 1⟩ } = .offen ∧
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2022, 2, 28⟩, begangen := ⟨2025, 1, 1⟩ } = .nein ∧
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2025, 1, 1⟩, begangen := ⟨2020, 2, 29⟩ } = .nein ∧
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2027, 3, 2⟩, begangen := ⟨2025, 1, 1⟩ } = .nein ∧
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2027, 3, 1⟩, begangen := ⟨2025, 1, 1⟩ } = .offen ∧
    bao_strafeSchliesstAus ⟨2027, 3, 1⟩ { rechtskraft := ⟨2025, 1, 1⟩, begangen := ⟨2027, 3, 2⟩ } = .nein := by
  decide

/-- Ein im Antrag angeführter Unternehmer (oder die antragstellende Privatstiftung). -/
structure Unternehmer153b where
  /-- Bücher nach Gesetz oder freiwillig. -/
  fuehrtBuecher : Bool
  /-- Geschäftsleitung, Sitz, Wohnsitz oder Betriebsstätte im Inland. -/
  inland : Bool
  /-- Strafen und Verbandsgeldbußen. -/
  strafen : List Strafe153b
  /-- Umsatzerlöse in Cent. -/
  umsatzVorjahr : Nat
  /-- Umsatzerlöse des Jahres davor in Cent. -/
  umsatzVorvorjahr : Nat
  /-- Kreditinstitut oder CRR-Zweigstelle. -/
  kreditinstitut : Bool
  /-- Versicherungs- oder Rückversicherungsunternehmen. -/
  versicherung : Bool
  /-- Vom Gutachten über ein Steuerkontrollsystem erfasst. -/
  imGutachten : Bool
  deriving Repr

/-- Teilnahme am Pilotprojekt ‚Horizontal Monitoring‘ am 31. Dezember 2018 (§ 323 Abs 55 Z 2). -/
inductive Pilot153b where
  | keine
  | unternehmer
  /-- Privatstiftungen; `eineErfuelltAbs2`: Mindestens eine antragstellende erfüllt § 153b Abs 2 erster Satz. -/
  | privatstiftungen (eineErfuelltAbs2 : Bool)
  deriving DecidableEq, Repr

/-- Ein Antrag auf begleitende Kontrolle. -/
structure Antrag153b where
  /-- Antragsteller ist Unternehmer nach §§ 1 bis 3 UGB. -/
  unternehmerUgb : Bool
  /-- Oder Privatstiftung mit mehr als 50 % an solchen Unternehmern. -/
  privatstiftungMehrheit : Bool
  /-- Geschäftsleitung, Sitz, Wohnsitz oder Betriebsstätte des Antragstellers im Inland. -/
  inland : Bool
  /-- Antragstag. -/
  tag : Datum
  /-- Alle angeführten Unternehmer. -/
  verbund : List Unternehmer153b
  /-- Ein Unternehmer des Verbunds ist Gruppenträger oder Gruppenmitglied nach § 9 KStG. -/
  gruppenbezug : Bool
  /-- Der Antrag umfasst alle inländischen Mitglieder und den Gruppenträger. -/
  alleGruppenmitglieder : Bool
  /-- Die antragstellende Privatstiftung ist vom Gutachten über ein Steuerkontrollsystem erfasst. -/
  privatstiftungImGutachten : Bool
  /-- Teilnahme am Pilotprojekt. -/
  pilot : Pilot153b
  deriving Repr

/-- § 153b Abs 4 Z 1, 2 und 4: Was jeder angeführte Unternehmer erfüllen muss. -/
def bao_jeder153b (tag : Datum) (u : Unternehmer153b) : Wertung :=
  if !(u.fuehrtBuecher && u.inland && u.imGutachten) then .nein
  else u.strafen.foldl (fun w s => Wertung.und w (Wertung.nicht (bao_strafeSchliesstAus tag s))) .ja

/-- § 153b Abs 4 Z 3: Was mindestens einer erfüllen muss. -/
def bao_einer153b (u : Unternehmer153b) : Wertung :=
  Wertung.oder (Wertung.ofBool (u.kreditinstitut || u.versicherung)) (bao_umsatz153b u.umsatzVorjahr u.umsatzVorvorjahr)

/-- § 153b Abs 2 Satz 2: Gehört ein Unternehmer des Verbunds zu einer Gruppe nach § 9 KStG, muss der Antrag alle
    inländischen Mitglieder und den Gruppenträger umfassen.
    @key p153b/abs2/satz2 -/
def bao_gruppeVollstaendig153b (inGruppe alleInlaendischenUndTraeger : Bool) : Bool :=
  !inGruppe || alleInlaendischenUndTraeger

/-- § 323 Abs 55 Z 2: Entfällt die Voraussetzung des § 153b Abs 4 Z 3 für Teilnehmer des Pilotprojekts? Unternehmer mit
    Antrag bis 30. Juni 2019, Privatstiftungen bis 31. Dezember 2019. -/
def bao_pilotOhneZ3 (tag : Datum) : Pilot153b → Bool
  | .keine => false
  | .unternehmer => decide (tagNr tag.jahr tag.monat tag.tag ≤ tagNr 2019 6 30)
  | .privatstiftungen eine => eine && decide (tagNr tag.jahr tag.monat tag.tag ≤ tagNr 2019 12 31)

/-- § 153b Abs 1, 2 und 4: Sind die Voraussetzungen erfüllt? Anträge vor 2019 sind nicht erfasst (offen).
    @key p153b/abs1/satz1
    @key p153b/abs1/z1
    @key p153b/abs1/z2
    @key p153b/abs1/s1
    @key p153b/abs4/satz1
    @key p153b/abs4/z1
    @key p153b/abs4/z3/satz1
    @key p153b/abs4/z3/strich2
    @key p153b/abs4/z3/strich3
    @key p153b/abs4/z4 -/
def bao_voraussetzungen153b (a : Antrag153b) : Wertung :=
  if tagNr a.tag.jahr a.tag.monat a.tag.tag < tagNr 2019 1 1 then .offen
  else if !((a.unternehmerUgb || a.privatstiftungMehrheit) && a.inland) then .nein
  else if !bao_gruppeVollstaendig153b a.gruppenbezug a.alleGruppenmitglieder then .nein
  else if !a.unternehmerUgb && !a.privatstiftungImGutachten then .nein
  else
    Wertung.und (a.verbund.foldl (fun w u => Wertung.und w (bao_jeder153b a.tag u)) .ja)
      (Wertung.oder (Wertung.ofBool (bao_pilotOhneZ3 a.tag a.pilot))
        (a.verbund.foldl (fun w u => Wertung.oder w (bao_einer153b u)) .nein))

/-- Muster: großer Unternehmer im Inland. -/
def bao_unternehmerMuster : Unternehmer153b :=
  { fuehrtBuecher := true, inland := true, strafen := [], umsatzVorjahr := 4000000001,
    umsatzVorvorjahr := 4000000001, kreditinstitut := false, versicherung := false, imGutachten := true }

/-- Muster: sein Antrag. -/
def bao_antragMuster : Antrag153b :=
  { unternehmerUgb := true, privatstiftungMehrheit := false, inland := true, tag := ⟨2027, 3, 1⟩,
    verbund := [bao_unternehmerMuster], gruppenbezug := false, alleGruppenmitglieder := false,
    privatstiftungImGutachten := false, pilot := .keine }

/-- Ein kleiner Unternehmer, der selbst die Schwelle nicht erreicht. -/
def bao_kleinMuster : Unternehmer153b := { bao_unternehmerMuster with umsatzVorjahr := 0, umsatzVorvorjahr := 0 }

set_option maxRecDepth 100000 in
theorem bao_antrag153b_grenzfaelle :
    bao_kleinMuster.umsatzVorjahr = 0 ∧ bao_kleinMuster.umsatzVorvorjahr = 0 ∧
    bao_voraussetzungen153b bao_antragMuster = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with unternehmerUgb := false } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with
      unternehmerUgb := false, privatstiftungMehrheit := true, privatstiftungImGutachten := true } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with unternehmerUgb := false, privatstiftungMehrheit := true } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with gruppenbezug := true } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with gruppenbezug := true, alleGruppenmitglieder := true } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with tag := ⟨2018, 12, 31⟩ } = .offen ∧
    bao_voraussetzungen153b { bao_antragMuster with tag := ⟨2019, 1, 1⟩ } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with
      tag := ⟨2019, 6, 30⟩, verbund := [bao_kleinMuster], pilot := .unternehmer } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with
      tag := ⟨2019, 7, 1⟩, verbund := [bao_kleinMuster], pilot := .unternehmer } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with
      tag := ⟨2019, 12, 31⟩, verbund := [bao_kleinMuster], pilot := .privatstiftungen true } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with
      tag := ⟨2020, 1, 1⟩, verbund := [bao_kleinMuster], pilot := .privatstiftungen true } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with
      tag := ⟨2019, 12, 31⟩, verbund := [bao_kleinMuster], pilot := .privatstiftungen false } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with inland := false } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with
      verbund := [{ bao_unternehmerMuster with fuehrtBuecher := false }] } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with
      verbund := [{ bao_unternehmerMuster with inland := false }] } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with
      verbund := [{ bao_unternehmerMuster with imGutachten := false }] } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with verbund := [bao_kleinMuster] } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with verbund := [bao_kleinMuster, bao_unternehmerMuster] } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with
      verbund := [{ bao_kleinMuster with kreditinstitut := true }] } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with
      verbund := [{ bao_kleinMuster with versicherung := true }] } = .ja ∧
    bao_voraussetzungen153b { bao_antragMuster with verbund := [] } = .nein ∧
    bao_voraussetzungen153b { bao_antragMuster with verbund :=
      [{ bao_unternehmerMuster with strafen := [{ rechtskraft := ⟨2025, 1, 1⟩, begangen := ⟨2024, 1, 1⟩ }] }] }
      = .nein := by decide

/-- § 153b Abs 3: Zeitpunkt des Antrags ist die letzte Bestätigung über FinanzOnline; ohne alle Bestätigungen gibt es
    keinen.
    @key p153b/abs3/satz2
    @key p153b/abs3/satz3 -/
def bao_antragszeitpunkt (bestaetigungen : List (Option Tag)) : Option Tag :=
  if bestaetigungen.isEmpty then none else bestaetigungen.foldl (fun acc b => do return max (← acc) (← b)) (some 0)

theorem bao_antragszeit_beispiele :
    bao_antragszeitpunkt [] = none ∧ bao_antragszeitpunkt [some 0] = some 0 ∧
    bao_antragszeitpunkt [some 5, some 9, some 7] = some 9 ∧ bao_antragszeitpunkt [some 5, none] = none ∧
    bao_gruppeVollstaendig153b true true = true ∧ bao_gruppeVollstaendig153b true false = false ∧
    bao_gruppeVollstaendig153b false false = true ∧
    bao_statt_aussenpruefung true 2028 2028 = true ∧ bao_statt_aussenpruefung true 2028 2027 = false ∧
    bao_statt_aussenpruefung false 2028 2029 = false := by decide

/-- § 153b Abs 5: Verbunden bei direkter oder indirekter Beteiligung von mehr als 50 % an Kapital und Stimmrechten oder
    bescheidmäßig festgestellter finanzieller Verbindung nach § 9 Abs 4 KStG.
    @key p153b/abs5 -/
def bao_verbunden (kapitalUeberFuenfzig stimmenUeberFuenfzig kstgFestgestellt : Bool) : Bool :=
  (kapitalUeberFuenfzig && stimmenUeberFuenfzig) || kstgFestgestellt

/-- § 153b Abs 7 und § 153f Abs 5: Ist das Gutachten noch verwendbar? Spätestens nach drei Jahren zu erneuern, bei
    wesentlichen Veränderungen des Steuerkontrollsystems schon früher, mit qualifizierter Signatur oder Siegel. Ob es
    auch plausibel ist, prüft das Finanzamt (nicht gerechnet).
    @key p153b/abs7/satz2 -/
def bao_gutachtenAktuell (erstellt heute : Datum) (qualifiziert wesentlicheAenderung : Bool) : Bool :=
  decide (tagNr heute.jahr heute.monat heute.tag ≤ tagNr (erstellt.jahr + 3) erstellt.monat erstellt.tag) &&
    qualifiziert && !wesentlicheAenderung

set_option maxRecDepth 100000 in
theorem bao_verbunden_beispiele :
    bao_verbunden true true false = true ∧ bao_verbunden true false false = false ∧
    bao_verbunden false true false = false ∧ bao_verbunden false false true = true ∧
    bao_gutachtenAktuell ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩ true false = true ∧
    bao_gutachtenAktuell ⟨2025, 3, 1⟩ ⟨2028, 3, 2⟩ true false = false ∧
    bao_gutachtenAktuell ⟨2025, 3, 1⟩ ⟨2026, 1, 1⟩ false false = false ∧
    bao_gutachtenAktuell ⟨2025, 3, 1⟩ ⟨2026, 1, 1⟩ true true = false := by decide

/-! ## Außenprüfung davor, Bescheid, Wirkungen (§§ 153c bis 153f) -/

/-- § 153c Abs 1 Satz 2: Ist vor dem Bescheid eine Außenprüfung durchzuführen? Wenn die Voraussetzungen des § 153b
    vorliegen und nicht schon eine Außenprüfung für die letzten fünf Jahre vor der Antragstellung stattgefunden hat.
    Maßgebend ist, für welche Jahre geprüft wurde, nicht wann; ist nur ein Teil geprüft, ist die Wertung offen.
    @key p153c/abs1/satz2 -/
def bao_vorherigePruefung (voraussetzungen fuerLetzteFuenfJahreGeprueft : Wertung) : Wertung :=
  Wertung.und voraussetzungen (Wertung.nicht fuerLetzteFuenfJahreGeprueft)

/-- §§ 153c und 153d: Bescheid über die begleitende Kontrolle bei erfüllten Voraussetzungen und Zuverlässigkeit.
    @key p153c/abs2/satz1
    @key p153d/abs1/satz1
    @key p153d/abs1/satz2 -/
def bao_bescheid153c (voraussetzungen zuverlaessig : Wertung) : Wertung := Wertung.und voraussetzungen zuverlaessig

/-- § 153d: Die Kontrolle beginnt mit dem folgenden Veranlagungs- oder Kalenderjahr.
    @key p153d/abs1/satz3 -/
def bao_beginn153d (bescheidJahr : Nat) : Nat := bescheidJahr + 1

theorem bao_bescheid153d_beispiele :
    bao_vorherigePruefung .ja .ja = .nein ∧ bao_vorherigePruefung .ja .nein = .ja ∧
    bao_vorherigePruefung .ja .offen = .offen ∧ bao_vorherigePruefung .nein .nein = .nein ∧
    bao_bescheid153c .ja .ja = .ja ∧ bao_bescheid153c .ja .offen = .offen ∧ bao_bescheid153c .nein .ja = .nein ∧
    bao_beginn153d 2027 = 2028 := by decide

/-- § 153e Abs 1: Umfasst sind die Pflichten in der Zuständigkeit des Finanzamtes für Großbetriebe, nicht die von der
    Lohnsteuerprüfung nach § 86 EStG erfassten.
    @key p153e/abs1 -/
def bao_umfasst153e (zustaendigFuerGrossbetriebe lohnsteuerpruefung : Bool) : Bool :=
  zustaendigFuerGrossbetriebe && !lohnsteuerpruefung

/-- § 153f Abs 1 und 2: Offenlegen ab Rechtskraft, was ein ernstliches Risiko betrifft und nicht unwesentliche
    Auswirkungen haben kann.
    @key p153f/abs1 -/
def bao_offenlegen153f (rechtskraeftig : Bool) (ernstlichesRisiko nichtUnwesentlich : Wertung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool rechtskraeftig) ernstlichesRisiko) nichtUnwesentlich

/-- § 153f Abs 4: Mindestens vier Besprechungen je Kalenderjahr.
    @key p153f/abs4/satz1 -/
def bao_besprechungenGenug (anzahl : Nat) : Bool := decide (4 ≤ anzahl)

/-- § 153f Abs 2: Ab Rechtskraft darf eine Außenprüfung nur nach § 148 Abs 3a erfolgen (verweist auf
    `Aussenpruefung147.bao_auftragKontrolljahr`).
    @key p153f/abs2 -/
def bao_auftrag153f (zustimmung : Bool) (grund : Option Aussenpruefung147.GrundAbs3a) : Bool :=
  Aussenpruefung147.bao_auftragKontrolljahr .aussenpruefung zustimmung grund == some true

theorem bao_wirkungen153f_beispiele :
    bao_umfasst153e true false = true ∧ bao_umfasst153e true true = false ∧ bao_umfasst153e false false = false ∧
    bao_offenlegen153f true .ja .ja = .ja ∧ bao_offenlegen153f false .ja .ja = .nein ∧
    bao_offenlegen153f true .nein .ja = .nein ∧ bao_offenlegen153f true .ja .offen = .offen ∧
    bao_besprechungenGenug 4 = true ∧ bao_besprechungenGenug 3 = false ∧
    bao_auftrag153f false none = false ∧ bao_auftrag153f false (some .selbstanzeige) = true := by decide

/-! ## Ende (§ 153g) -/

/-- Wer die Beendigung beantragt. -/
inductive Antrag153g where
  | keiner
  /-- Ein einzelner Unternehmer; `inGruppe`: Er ist Gruppenträger oder inländisches Gruppenmitglied. -/
  | einzelner (inGruppe : Bool)
  /-- Alle Gruppenmitglieder samt Gruppenträger gemeinsam, aber nicht der ganze Verbund. -/
  | gruppeGemeinsam
  /-- Sämtliche Unternehmer des Kontrollverbunds. -/
  | alle
  deriving DecidableEq, Repr

/-- Wie die Kontrolle endet. -/
inductive Ende153g where
  /-- Dauert an. -/
  | dauertAn
  /-- Endet für alle mit dem letzten veranlagten Jahr. -/
  | aufAntrag
  /-- Der Bescheid ist für die Antragsteller abzuändern. -/
  | fuerAntragstellerAbzuaendern
  /-- Kann von Amts wegen widerrufen werden (Ermessen). -/
  | widerrufMoeglich
  deriving DecidableEq, Repr

/-- § 153g: Der Antrag aller beendet; der Antrag eines einzelnen Unternehmers ändert den Bescheid insoweit ab, bei
    Gruppenmitgliedern nur gemeinsam (Abs 4). Ohne wirksamen Antrag kann von Amts wegen widerrufen werden, wenn die
    Voraussetzungen wegfallen, Pflichten verletzt sind oder das Gutachten nicht plausibel ist.
    @key p153g/abs1/satz1
    @key p153g/abs2/satz1
    @key p153g/abs3/satz1
    @key p153g/abs4 -/
def bao_ende153g (antrag : Antrag153g) (voraussetzungenWeg pflichtverletzung gutachtenUnplausibel : Bool) : Ende153g :=
  match antrag with
  | .alle => .aufAntrag
  | .gruppeGemeinsam | .einzelner false => .fuerAntragstellerAbzuaendern
  | .keiner | .einzelner true =>
    if voraussetzungenWeg || pflichtverletzung || gutachtenUnplausibel then .widerrufMoeglich else .dauertAn

theorem bao_beendigung153g_beispiele :
    bao_ende153g .alle false false false = .aufAntrag ∧ bao_ende153g .alle true true true = .aufAntrag ∧
    bao_ende153g (.einzelner false) false false false = .fuerAntragstellerAbzuaendern ∧
    bao_ende153g .gruppeGemeinsam false false false = .fuerAntragstellerAbzuaendern ∧
    bao_ende153g (.einzelner true) false false false = .dauertAn ∧
    bao_ende153g (.einzelner true) false true false = .widerrufMoeglich ∧
    bao_ende153g .keiner true false false = .widerrufMoeglich ∧
    bao_ende153g .keiner false true false = .widerrufMoeglich ∧
    bao_ende153g .keiner false false true = .widerrufMoeglich ∧
    bao_ende153g .keiner false false false = .dauertAn := by decide

/-! ## Übertragung an Angehörige (§§ 153h bis 153l) -/

/-- § 153h: Antrag, wenn eine natürliche Person binnen zwei Jahren Betrieb, Teilbetrieb oder Mitunternehmeranteil auf
    Angehörige übertragen will (bei Mitunternehmeranteilen nur Angehörige als Beteiligte).
    @key p153h/abs1/satz1
    @key p153h/abs1/z1
    @key p153h/abs1/z2
    @key p153h/abs1/z3
    @key p153h/abs1/s1 -/
def bao_uebertragungsantrag (natuerlichePerson gegenstandErfasst empfaengerAngehoerig : Bool) (jahreBisZurUebertragung :
    Nat) : Bool :=
  natuerlichePerson && gegenstandErfasst && empfaengerAngehoerig && decide (jahreBisZurUebertragung ≤ 2)

theorem bao_uebertragung153h_grenzfaelle :
    bao_uebertragungsantrag true true true 2 = true ∧ bao_uebertragungsantrag true true true 3 = false ∧
    bao_uebertragungsantrag false true true 0 = false ∧ bao_uebertragungsantrag true false true 1 = false ∧
    bao_uebertragungsantrag true true false 1 = false := by decide

/-- § 153i: Antrag über FinanzOnline bzw amtliches Formular, mit unterschriebener Erklärung.
    @key p153i/abs2
    @key p153i/abs3/satz1
    @key p153i/abs3/satz2 -/
def bao_antragForm153i (formGewahrt erklaerungUnterfertigt : Bool) : Bool := formGewahrt && erklaerungUnterfertigt

/-- § 153j Abs 2 Z 1: Geprüft werden die letzten drei Jahre vor dem Antrag, für die schon eine Abgabenerklärung abgegeben
    worden ist, davon die schon geprüften nicht. Gesucht wird unter den zwanzig Jahren vor dem Antrag.
    @key p153j/abs2/z1 -/
def bao_pruefungsjahre153j (mitErklaerung geprueft : Nat → Bool) (antragsjahr : Nat) : List Nat :=
  let letzte := (((List.range 20).map (fun i => antragsjahr - 1 - i)).filter mitErklaerung).take 3
  (letzte.filter (fun j => !geprueft j)).reverse

theorem bao_pruefungsjahre153j_grenzfaelle :
    bao_pruefungsjahre153j (fun _ => true) (fun _ => false) 2028 = [2025, 2026, 2027] ∧
    bao_pruefungsjahre153j (fun j => j != 2027) (fun _ => false) 2028 = [2024, 2025, 2026] ∧
    bao_pruefungsjahre153j (fun j => j != 2027) (fun j => j == 2025) 2028 = [2024, 2026] ∧
    bao_pruefungsjahre153j (fun _ => false) (fun _ => false) 2028 = [] ∧
    bao_antragForm153i true true = true ∧ bao_antragForm153i true false = false ∧
    bao_antragForm153i false true = false := by decide

/-- Erledigung des Antrags auf Begleitung. -/
inductive Erledigung153j where
  | abweisungsbescheid | erledigt | offenesVerfahren
  deriving DecidableEq, Repr

/-- Wie die Begleitung der Unternehmensübertragung endet. -/
inductive Ende153l where
  | dauertAn | mitLetzterErklaerung | aufAntragUebernehmer | vonAmtsWegenMoeglich
  deriving DecidableEq, Repr

/-- § 153l Abs 1 bis 3: Ende mit Einlangen der letzten Erklärung für das Jahr des Abschlusses; früher auf Antrag des
    Übernehmers nach Abschluss aller Prüfungen; von Amts wegen (Ermessen) bei Aufgabe, Insolvenz oder Unzuständigkeit des
    Finanzamts Österreich.
    @key p153l/abs1
    @key p153l/abs2/satz1
    @key p153l/abs2/satz2
    @key p153l/abs3/satz1
    @key p153l/abs3/z1
    @key p153l/abs3/z2
    @key p153l/abs3/z3 -/
def bao_ende153l (letzteErklaerungDa antragUebernehmer allePruefungenAbgeschlossen uebertragungAufgegebenOderInsolvenzOderUnzustaendig :
    Bool) : Ende153l :=
  if letzteErklaerungDa then .mitLetzterErklaerung
  else if antragUebernehmer && allePruefungenAbgeschlossen then .aufAntragUebernehmer
  else if uebertragungAufgegebenOderInsolvenzOderUnzustaendig then .vonAmtsWegenMoeglich
  else .dauertAn

theorem bao_ende153l_beispiele :
    bao_ende153l true false false false = .mitLetzterErklaerung ∧ bao_ende153l false true true false = .aufAntragUebernehmer ∧
    bao_ende153l false true false false = .dauertAn ∧ bao_ende153l false false true false = .dauertAn ∧
    bao_ende153l false false false true = .vonAmtsWegenMoeglich := by decide

/-- § 153h Abs 3 Satz 1: Sind die umfassten (Teil-)Betriebe für die umfassten Zeiträume von einer Außenprüfung
    auszunehmen? Erst nach der Beendigung nach § 153l Abs 1.
    @key p153h/abs3/satz1 -/
def bao_vonPruefungAusgenommen153h (ende : Ende153l) (betriebUndZeitraumUmfasst : Bool) : Bool :=
  ende == .mitLetzterErklaerung && betriebUndZeitraumUmfasst

theorem bao_ausnahme153h_beispiele :
    bao_vonPruefungAusgenommen153h .mitLetzterErklaerung true = true ∧
    bao_vonPruefungAusgenommen153h .mitLetzterErklaerung false = false ∧
    bao_vonPruefungAusgenommen153h .aufAntragUebernehmer true = false ∧
    bao_vonPruefungAusgenommen153h .vonAmtsWegenMoeglich true = false ∧
    bao_vonPruefungAusgenommen153h .dauertAn true = false := by decide

/-- § 153h Abs 3 Satz 2: Für die Mitunternehmerschaft gilt § 148 Abs 3a sinngemäß: Nach Beendigung der Begleitung darf
    für die umfassten Zeiträume ein Prüfungsauftrag nur nach Abs 3a erteilt werden. `none`: Die Vorschrift greift nicht.
    @key p153h/abs3/satz2 -/
def bao_auftragMitunternehmerschaft153h (ende : Ende153l) (zeitraumUmfasst zustimmung : Bool)
    (grund : Option Aussenpruefung147.GrundAbs3a) : Option Bool :=
  if ende == .mitLetzterErklaerung && zeitraumUmfasst then
    Aussenpruefung147.bao_auftragKontrolljahr .aussenpruefung zustimmung grund
  else none

theorem bao_mitunternehmerschaft153h_beispiele :
    bao_auftragMitunternehmerschaft153h .mitLetzterErklaerung true false none = some false ∧
    bao_auftragMitunternehmerschaft153h .mitLetzterErklaerung true true none = some true ∧
    bao_auftragMitunternehmerschaft153h .mitLetzterErklaerung true false (some .selbstanzeige) = some true ∧
    bao_auftragMitunternehmerschaft153h .mitLetzterErklaerung false false none = none ∧
    bao_auftragMitunternehmerschaft153h .aufAntragUebernehmer true false none = none := by decide

/-- § 153i Abs 1: Kann der Antrag gestellt werden? Das Finanzamt Österreich muss für Antragsteller und alle Erwerber
    (und gegebenenfalls die Mitunternehmerschaft) zuständig sein.
    @key p153i/abs1 -/
def bao_zustaendig153i (antragsteller : Bool) (erwerber : List Bool) (mitunternehmerschaft : Option Bool) : Bool :=
  antragsteller && erwerber.all id && mitunternehmerschaft.getD true

theorem bao_zustaendig153i_beispiele :
    bao_zustaendig153i true [true, true] none = true ∧ bao_zustaendig153i true [true, false] none = false ∧
    bao_zustaendig153i false [true] none = false ∧ bao_zustaendig153i true [true] (some false) = false ∧
    bao_zustaendig153i true [true] (some true) = true := by decide

/-- § 153i Abs 3 Satz 3: Qualifizierte elektronische Signatur oder Abbildung der eigenhändigen Unterschrift.
    @key p153i/abs3/satz3 -/
def bao_unterzeichnet153i (qualifizierteSignatur abbildungDerUnterschrift : Bool) : Bool :=
  qualifizierteSignatur || abbildungDerUnterschrift

theorem bao_unterschrift153i_beispiele :
    bao_unterzeichnet153i true false = true ∧ bao_unterzeichnet153i false true = true ∧
    bao_unterzeichnet153i false false = false := by decide

/-- § 153j Abs 1 und 3: Wie der Antrag erledigt wird.
    @key p153j/abs1/satz3
    @key p153j/abs3 -/
def bao_erledigung153j (voraussetzungenLiegenVor auftragBekanntgegeben : Bool) : Erledigung153j :=
  if !voraussetzungenLiegenVor then .abweisungsbescheid
  else if auftragBekanntgegeben then .erledigt else .offenesVerfahren

/-- § 153k: Offenlegung vom Antrag bis zum Ende.
    @key p153k/abs1 -/
def bao_offenlegen153k (tag antrag ende : Tag) : Bool := decide (antrag ≤ tag) && decide (tag ≤ ende)

theorem bao_offenlegung153k_grenzfaelle :
    bao_offenlegen153k 10 10 20 = true ∧ bao_offenlegen153k 20 10 20 = true ∧ bao_offenlegen153k 9 10 20 = false ∧
    bao_offenlegen153k 21 10 20 = false ∧ bao_erledigung153j false true = .abweisungsbescheid ∧
    bao_erledigung153j true true = .erledigt ∧ bao_erledigung153j true false = .offenesVerfahren := by decide

end AustrianLawLean.BAO.BegleitendeKontrolle153a
