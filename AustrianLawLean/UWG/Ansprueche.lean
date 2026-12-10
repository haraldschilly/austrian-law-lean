import AustrianLawLean.UWG.Geschaeftspraktik

/-!
# Ansprüche nach dem UWG (§§ 7, 7a, 9, 14, 15, 16 UWG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. UWG § 7 (`NOR40245450`), § 7a (`NOR40279753`), § 9
(`NOR40245451`), § 14 (`NOR40245453`), § 15 (`NOR12033588`), § 16 (`NOR40245455`).

Zitate:
* **§ 7 Abs 1 UWG:** „Wer zu Zwecken des Wettbewerbes über das Unternehmen eines anderen, über die
  Person des Inhabers oder Leiters des Unternehmens, über die Waren oder Leistungen eines anderen
  Tatsachen behauptet oder verbreitet, die geeignet sind, den Betrieb des Unternehmens oder den Kredit
  des Inhabers zu schädigen, ist, sofern die Tatsachen nicht erweislich wahr sind, dem Verletzten zum
  Schadenersatz im Sinne des § 16 Abs. 2 verpflichtet. Der Verletzte kann auch den Anspruch geltend
  machen, daß die Behauptung oder Verbreitung der Tatsachen unterbleibe. Er kann ferner den Widerruf und
  dessen Veröffentlichung verlangen.“
* **§ 7 Abs 2 UWG:** „Handelt es sich um vertrauliche Mitteilungen und hat der Mitteilende oder der
  Empfänger der Mitteilung an ihr ein berechtigtes Interesse, so ist der Anspruch auf Unterlassung nur
  zulässig, wenn die Tatsachen der Wahrheit zuwider behauptet oder verbreitet sind. Der Anspruch auf
  Schadenersatz kann nur geltend gemacht werden, wenn der Mitteilende die Unrichtigkeit der Tatsachen
  kannte oder kennen mußte.“
* **§ 7a Abs 1 bis 3 UWG:** „Wer eine rechtsmissbräuchliche Abmahnung vornimmt, kann auf Unterlassung
  und bei Verschulden auf Schadenersatz in Anspruch genommen werden.“ „Eine rechtsmissbräuchliche
  Abmahnung liegt vor, wenn 1. eine größere Zahl von inhaltlich sehr ähnlichen Abmahnungen durchgeführt
  wird, 2. keine oder im Verhältnis zu den Abmahnungen nur eine geringfügige Anzahl von Klagen erhoben
  wird, wenn eine gütliche Lösung abgelehnt wird, und 3. die Abmahnung vorwiegend dazu dient,
  wirtschaftliche Einnahmen zu erzielen, ohne die bewirkten Rechtsverletzungen konkret bekämpfen zu
  wollen.“ „Bei einer rechtsmissbräuchlichen Abmahnung steht dem Abmahnenden kein Ersatz der Kosten für
  die Abmahnung zu.“
* **§ 7a Abs 5 UWG:** „Bei Abmahnung durch eine gemäß Abs. 4 oder gemäß § 29 des Konsumentenschutzgesetzes
  (KSchG), BGBl. Nr. 140/1979, in der jeweils geltenden Fassung, klageberechtigte Einrichtung sowie eine
  gemäß den § 1 bis 3 und § 5 Abs. 5 des Qualifizierte-Einrichtungen-Gesetzes (QEG), BGBl. I Nr. 85/2024,
  klageberechtigte Qualifizierte Einrichtung liegt keine rechtsmissbräuchliche Abmahnung nach Abs. 2
  vor.“
* **§ 9 Abs 1 und 2 UWG:** „Wer im geschäftlichen Verkehr einen Namen, eine Firma, die besondere
  Bezeichnung eines Unternehmens oder eines Druckwerkes, für das § 80 des Urheberrechtsgesetzes nicht
  gilt, oder eine registrierte Marke in einer Weise benützt, die geeignet ist, Verwechslungen mit dem
  Namen, der Firma oder der besonderen Bezeichnung hervorzurufen, deren sich ein anderer befugterweise
  bedient, kann von diesem auf Unterlassung in Anspruch genommen werden.“ „Der Benützende ist dem
  Verletzten zum Ersatz des Schadens im Sinne des § 16 Abs. 2 verpflichtet, wenn er wußte oder wissen
  mußte, daß die mißbräuchliche Art der Benützung geeignet war, Verwechslungen hervorzurufen.“
* **§ 14 Abs 1 UWG:** „In den Fällen der §§ 1, 1a, 2, 2a, 3 und 10 kann der Anspruch auf Unterlassung
  von jedem Unternehmer, der Waren oder Leistungen gleicher oder verwandter Art herstellt oder in den
  geschäftlichen Verkehr bringt (Mitbewerber), oder von Vereinigungen zur Förderung wirtschaftlicher
  Interessen von Unternehmern geltend gemacht werden, soweit diese Vereinigungen Interessen vertreten,
  die durch die Handlung berührt werden. In den Fällen der §§ 1, 1a, 2 und 2a kann der Anspruch auf
  Unterlassung auch von der Bundeskammer für Arbeiter und Angestellte, der Wirtschaftskammer
  Österreich, der Präsidentenkonferenz der Landwirtschaftskammern Österreichs, vom Österreichischen
  Gewerkschaftsbund oder von der Bundeswettbewerbsbehörde geltend gemacht werden. In den Fällen
  aggressiver oder irreführender Geschäftspraktiken nach § 1 Abs. 1 Z 2, Abs. 2 bis 4, §§ 1a oder 2 kann
  der Unterlassungsanspruch auch vom Verein für Konsumenteninformation geltend gemacht werden.“
* **§ 14 Abs 2 UWG:** „Liegt der Ursprung des Verstoßes in den Fällen aggressiver oder irreführender
  Geschäftspraktiken nach § 1 Abs. 1 Z 2, Abs. 2 bis 4, §§ 1a oder 2 in Österreich, so kann der Anspruch
  auf Unterlassung auch von jeder der im Amtsblatt der Europäischen Gemeinschaften von der Kommission
  gemäß Art. 4 Abs. 3 der Richtlinie 98/27/EG über Unterlassungsklagen zum Schutz der
  Verbraucherinteressen, ABl. Nr. L 166 vom 11. Juni 1998, S 51, veröffentlichten Stellen und
  Organisationen eines anderen Mitgliedstaates der Europäischen Union geltend gemacht werden, sofern 1.
  die von dieser Einrichtung geschützten Interessen in diesem Mitgliedstaat beeinträchtigt werden und 2.
  der in der Veröffentlichung angegebene Zweck der Einrichtung diese Klagsführung rechtfertigt.“
* **§ 15 UWG:** „Der Anspruch auf Unterlassung umfaßt auch das Recht, die Beseitigung des den
  Vorschriften des Gesetzes widerstreitenden Zustandes vom Verpflichteten, soweit ihm die Verfügung
  hierüber zusteht, zu verlangen.“
* **§ 16 UWG:** „Wer eine nach Z 1 bis 31 des Anhangs aggressive oder irreführende Geschäftspraktik oder
  eine sonst nach § 1 Abs. 1 Z 2, § 1a Abs. 1 bis 3, § 2 oder § 2a unlautere Geschäftspraktik anwendet
  und hierdurch Verbraucher zu einer geschäftlichen Entscheidung veranlasst, die sie andernfalls nicht
  getroffen hätten, ist den dadurch geschädigten Verbrauchern nach den allgemeinen Vorschriften zum
  Ersatz des daraus entstehenden positiven Schadens verpflichtet.“ (Abs 1) „Wird ein Unternehmer durch
  eine Zuwiderhandlung gegen §§ 1 bis 2a, 7, 9, 13, 21 Abs. 3 und 34 Abs. 3 geschädigt, ist er berechtigt,
  Schadenersatz und den entgangenen Gewinn zu verlangen.“ (Abs 2)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "UWG §7 Abs1" --gericht Justiz --text` (zur Kernnorm § 7):
* **RS0078856 (OGH, zuletzt 4 Ob 91/24x, 25.2.2025):** „§ 7 Abs 1 UWG gewährt dem durch die Behauptung oder
  Verbreitung herabsetzender Tatsachen Verletzten einen Schadenersatzanspruch, sofern diese Tatsachen
  nicht erweislich wahr sind. Das Gesetz normiert hier eine Verschuldenshaftung mit umgekehrter
  Beweislast, also gegebenenfalls auch eine Haftung bei gutem Glauben.“ Gleichlautend RS0079042
  (Stammentscheidung OGH 4 Ob 126/89 vom 5.12.1989, SZ 62/192, `ECLI:AT:OGH0002:1989:0040OB00126.89.1205.000`).
  In beiden Stammentscheidungen folgt der Anspruch allein aus dem gescheiterten Wahrheitsbeweis, ein
  Vorbringen zum Verschulden prüft der OGH nicht: „Da den Beklagten der Wahrheitsbeweis nicht gelungen
  ist, besteht der Schadenersatzanspruch der Klägerin grundsätzlich zu Recht.“ (4 Ob 126/89) „Da der
  Beklagte in Ansehung der in Rede stehenden Behauptung zu Punkt 1.a des Klagebegehrens den
  Wahrheitsbeweis gar nicht angetreten hat, besteht der Schadenersatzanspruch der Klägerin grundsätzlich
  zu Recht.“ (4 Ob 135/90 vom 6.11.1990, `ECLI:AT:OGH0002:1990:0040OB00135.9.1106.000`) Umgesetzt in
  `schadenersatzRechtsprechung` mit dem Parameter `Entlastungsbeweis` (Spannung unten).
* **RS0079736 (OGH, 4 Ob 1089/93 vom 28.9.1993, zuletzt 6 Ob 262/10p; zu § 7 UWG und § 1330 Abs 2
  ABGB):** „Der gute Glaube reicht nicht aus, einen Verstoß gegen § 7 UWG auszuschließen. Der Verbreiter
  einer kreditschädigenden Tatsachenbehauptung muss den Wahrheitsbeweis erbringen.“ Die Stammentscheidung
  (`ECLI:AT:OGH0002:1993:0040OB01089.93.0928.000`) erging im Provisorialverfahren (Revisionsrekurs, § 528
  ZPO; die Beklagte hatte die Wahrheit nicht „bescheinigt“), nicht zum Schadenersatz: „Die Beklagte hat
  sich nur darauf berufen, daß sie die Aussage […] im guten Glauben auf die Aussage des Geschäftsführers
  der Klägerin gemacht habe.“
* **OGH 4 Ob 163/89 vom 20.2.1990** (`ECLI:AT:OGH0002:1990:0040OB00163.89.0220.000`; Klage auf
  Unterlassung und Urteilsveröffentlichung): „§ 7 UWG setzt kein Verschulden des Beklagten voraus (SZ
  50/86); es genügt, daß die wahrheitswidrig behauptete Tatsache objektiv geeignet ist, das Unternehmen
  oder den Kredit des Klägers zu schädigen (ÖBl 1984, 102). Den Verbreiter einer zur Schädigung
  geeigneten Behauptung schützt nur der Wahrheitsbeweis, nicht sein guter Glaube“. Zum Widerruf OGH
  6 Ob 2334/96w vom 27.2.1997 (`ECLI:AT:OGH0002:1997:0060OB02334.96W.0227.000`, zu § 1330 ABGB): Der
  Widerrufsanspruch ist „für den Bereich des gewerblichen Rechtsschutzes zufolge des § 15 UWG ein vom
  Unterlassungsanspruch umfaßter Beseitigungsanspruch, dort also nicht verschuldensabhängig (SZ
  63/110).“ Deshalb hat `herabsetzung` für Unterlassung und Widerruf keinen Parameter zum Verschulden.
* **OGH 4 Ob 320/77 vom 14.6.1977 (SZ 50/86,** `ECLI:AT:OGH0002:1977:0040OB00320.77.0614.000`**):** „Nach
  dieser Gesetzesstelle - welche allerdings entgegen der Meinung des Berufungsgerichtes keineswegs ein
  Verschulden des Beklagten voraussetzt - kann auf Unterlassung, Schadenersatz und Widerruf in Anspruch
  genommen werden, wer […] Tatsachen behauptet oder verbreitet, […] sofern diese Tatsachen nicht
  erweislich wahr sind.“ Für den Schadenersatz ist das ein obiter dictum: Begehrt waren nur Unterlassung
  und Widerruf („Der Kläger hat sein Unterlassungs- und Widerrufsbegehren einerseits auf § 1330 Abs. 1 und
  Abs. 2 ABGB andererseits aber auch auf § 7 UWG gestützt.“), und § 7 scheiterte schon am fehlenden
  Handeln zu Zwecken des Wettbewerbs („von vornherein der Boden entzogen“). Die spätere Rechtsprechung
  zum Schadenersatz (RS0079042, RS0078856) folgt dem nicht (Spannung unten).
* **Was der Entlastungsbeweis enthält (Analogie, keine Entscheidung des OGH gefunden):** Eine
  Entscheidung des OGH, die den Inhalt des Entlastungsbeweises nach § 7 Abs 1 UWG bestimmt, wurde nicht
  gefunden (RIS-Volltextsuche am 9.12.2026 nach „umgekehrter Beweislast“ mit UWG, nach
  Verschuldenshaftung mit „7 UWG“ und nach Anhaltspunkte mit „7 UWG“, Schadenersatz und Wahrheit: in den
  gefundenen Entscheidungen des OGH nur die Formel von RS0078856). Zu § 1330 Abs 2 ABGB, wo der Kläger die Unwahrheit
  und die Erkennbarkeit beweist, sagt **RS0031822** (`ECLI:AT:OGH0002:1971:RS0031822`, 1 Ob 87/71 = SZ
  44/45, 4 Ob 320/77 u. a.): „Sache des Beklagten ist es dann, zu behaupten, dass ihm dennoch keine grobe
  Fahrlässigkeit bei Verbreitung der unwahren Tatsachen treffe, und zu beweisen, dass er Anhaltspunkte für
  die Wahrheit der von ihm verbreiteten Tatsachen hatte.“ Ein Instanzgericht überträgt das auf § 7 UWG:
  OLG Linz 2 R 56/04z vom 29.3.2004 (`ECLI:AT:OLG0459:2004:00200R00056.04Z.0329.000`): „Nach der zu § 7
  Abs 1 UWG ergangenen Rechtsprechung besteht für den Schadenersatzanspruch Verschuldenshaftung mit
  umgekehrter Beweislast (SZ 68/177), dh der Beklagte muss beweisen, dass er wenigstens Anhaltspunkte für
  die Richtigkeit seiner Behauptung hatte und sie daher mit Grund als wahr ansehen konnte (SZ 23/354,
  44/45 uva).“ SZ 23/354 und SZ 44/45 führt OGH 4 Ob 320/77 als Entscheidungen zu § 1330 Abs 2 ABGB an.
  Das Modell lässt offen, was als `Entlastungsbeweis.keinVerschulden` genügt (Issue 27).
* **RS0079693 (OGH, zuletzt 4 Ob 138/24h u. a.; zu § 7 UWG E1):** „Der Wahrheitsbeweis ist schon dann als
  erbracht anzusehen, wenn er den Inhalt der Mitteilung im Wesentlichen bestätigt.“ Das Modell kennt nur
  die drei Stufen der Wahrheit (`Wahrheit`), nicht diese Abstufung.

Abfrage `ris.py judikatur "UWG §14" --gericht Justiz` (OGH, nur Rechtssätze zu Fragen der Fassung des
Unterlassungsgebots gefunden). Nur was im Wortlaut steht:
* **RS0037461 (OGH):** „Ein Unterlassungsgebot ist dann zu weit gefasst, wenn der Beklagte damit zu
  Unterlassungen verurteilt worden ist, zu denen er bei richtiger Auslegung des materiellen Rechtes nicht
  verpflichtet wäre.“ Das Modell enthält keine Fassung des Gebots (nicht modelliert).

## Spannungen

### Schadenersatz wegen Herabsetzung: Der Wortlaut nennt kein Verschulden, der OGH sieht eine Verschuldenshaftung mit umgekehrter Beweislast
**Art:** Einschränkung

**Wortlaut:** § 7 Abs 1 Satz 1 UWG: „Wer […] Tatsachen behauptet oder verbreitet, die geeignet sind, den
Betrieb des Unternehmens oder den Kredit des Inhabers zu schädigen, ist, sofern die Tatsachen nicht
erweislich wahr sind, dem Verletzten zum Schadenersatz im Sinne des § 16 Abs. 2 verpflichtet.“
(`NOR40245450`). Ein Verschulden nennt Abs 1 nicht, anders als Abs 2 Satz 2 („kannte oder kennen mußte“).

**Rechtsprechung:** OGH 4 Ob 126/89 (SZ 62/192), RS0079042 und RS0078856 (zuletzt 4 Ob 91/24x vom
25.2.2025, Rn 10): „Das Gesetz normiert hier eine Verschuldenshaftung mit umgekehrter Beweislast, also
gegebenenfalls auch eine Haftung bei gutem Glauben.“ Was der Mitteilende für diese Entlastung beweisen
muss, steht in keiner gefundenen Entscheidung des OGH zu § 7 (siehe Rechtsprechung oben). Früher sagte
OGH 4 Ob 320/77 (SZ 50/86) obiter, § 7 Abs 1 UWG setze „keineswegs ein Verschulden des Beklagten“ voraus,
auch für den Schadenersatz; begehrt waren dort nur Unterlassung und Widerruf, und § 7 scheiterte am
fehlenden Wettbewerbszweck. Für die Unterlassung verlangt der OGH kein Verschulden (4 Ob 163/89).

**Modell:** `herabsetzung` folgt beim Schadenersatz dem Wortlaut, `schadenersatzRechtsprechung` dem OGH
seit SZ 62/192. Ohne den Beweis, dass ihn kein Verschulden trifft, auch bei bloß gutem Glauben, stimmen
beide überein (`herabsetzung_wie_rechtsprechung`; `guter_glaube_entlastet_nicht` ist ausgewiesen); führt
der Mitteilende diesen Beweis, gibt nur der Wortlaut Schadenersatz (`herabsetzung_wortlaut_ne_rechtsprechung`).

## Befunde

* **Die Klagebefugnis hängt an der Vorschrift (`vki_nur_verbraucherfaelle`, `p14_regelt_p7_p9_nicht`):**
  Der Verein für Konsumenteninformation klagt nach § 14 nur bei aggressiven oder irreführenden
  Geschäftspraktiken (§ 1 Abs 1 Z 2, Abs 2 bis 4, §§ 1a, 2); die Wirtschaftskammer und die anderen
  Kammern nur in den Fällen der §§ 1, 1a, 2, 2a. Für §§ 7, 9 und 13 regelt § 14 die Klagebefugnis gar
  nicht: Dort gibt die Vorschrift selbst den Unterlassungsanspruch (§ 7 Abs 1 Satz 2, § 9 Abs 1), und
  `darfKlagen` liefert `none`, nicht „darf nicht klagen“.
* **Verbraucherschadenersatz für Z 1 bis 31 und die allgemeinen Tatbestände (`verbraucherersatz_nicht_z32`,
  `verbraucherersatz_faelle`):** § 16 Abs 1 nennt die Ziffern 1 bis 31 des Anhangs sowie die sonst nach
  § 1 Abs 1 Z 2, § 1a Abs 1 bis 3, § 2 oder § 2a unlauteren Praktiken. Die Z 32 (Preisparität der
  Buchungsplattform) allein begründet im Modell keinen Verbraucherschadenersatz, wohl aber, wenn die
  Praktik zugleich aggressiv nach § 1a Abs 1 oder irreführend nach § 2 ist. § 2a ist nicht modelliert.
* **Herabsetzung: Schadenersatz bei nicht erweislich wahren Tatsachen (`herabsetzung_unbewiesen_alles`,
  `herabsetzung_wortlaut_ne_rechtsprechung`):** Nach dem Wortlaut des § 7 Abs 1 genügt, dass die
  Tatsachen nicht erweislich wahr sind. Nach **OGH RS0078856** ist das aber „eine
  Verschuldenshaftung mit umgekehrter Beweislast, also gegebenenfalls auch eine Haftung bei gutem
  Glauben“ (`schadenersatzRechtsprechung`). Das Modell liest das so (Lesart des Modells, keine eigene
  Aussage des OGH; ausgewiesen in `guter_glaube_entlastet_nicht`): Wer nur seinen guten Glauben
  zeigt, nicht aber, dass ihn kein Verschulden trifft, haftet wie nach dem Wortlaut; nur der Beweis,
  dass ihn kein Verschulden trifft, entlastet vom Schadenersatz, nie von Unterlassung und Widerruf (OGH
  4 Ob 163/89, 6 Ob 2334/96w). Eine Entscheidung des OGH zu § 7, die bestimmt, was dieser Beweis
  enthalten muss, wurde nicht gefunden (RIS-Volltextsuche, siehe Rechtsprechung); zu § 1330 Abs 2 ABGB
  verlangt der OGH Anhaltspunkte für die Wahrheit (RS0031822, Analogie). Bei
  vertraulichen Mitteilungen mit berechtigtem Interesse braucht es dagegen die erwiesene Unwahrheit
  (Unterlassung) und Kennen oder Kennenmüssen (Schadenersatz): `vertraulich_unbewiesen_reicht_nicht`.
* **Abmahnung nur bei allen drei Merkmalen (`abmahnung_alle_drei`):** Fehlt eines der drei Merkmale des
  § 7a Abs 2 oder ist die Abmahnerin eine klageberechtigte Einrichtung (Abs 5), liegt keine
  rechtsmissbräuchliche Abmahnung vor.

**Annahmen:** (1) Ob die Tatsachen „geeignet sind, den Betrieb … zu schädigen“, ob eine Verwechslung zu
befürchten ist und ob die Abmahnungen „sehr ähnlich“ sind, geben Parameter vor. (2) Ob § 7 Abs 2 den
Widerrufsanspruch des Abs 1 einschränkt, sagt der Wortlaut nicht; das Modell lässt ihn unberührt.
(3) Ob der Mitteilende bewiesen hat, dass ihn kein Verschulden trifft, gibt der Parameter
`Entlastungsbeweis` vor; welche Sorgfalt bei der Prüfung der Tatsachen dafür genügt, ist offen.

## Nicht modelliert

* Die Anspruchsberechtigten nach § 7a Abs 4 (Verbände), die Unterlassung nach § 7a Abs 1 im Einzelnen,
  § 9 Abs 3 bis 5 (Geschäftsabzeichen, Verweisungen auf PatG, Verjährung nach § 1489 ABGB).
* Der Umfang des Schadens (positiver Schaden, entgangener Gewinn), das Verfahren, die Fassung des
  Unterlassungsgebots, Urteilsveröffentlichung, Verjährung, Ausland (§ 14 Abs 3).
* Wer „Mitbewerber“ ist, ist der Parameter `gleichartig` (Waren oder Leistungen gleicher oder verwandter
  Art).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UWG.Ansprueche

open Geschaeftspraktik

/-- Die Vorschriften des UWG, auf die sich Ansprüche stützen können (soweit hier modelliert). -/
inductive Vorschrift where
  /-- § 1 Abs 1 Z 1 (Wettbewerbsbeeinträchtigung). -/
  | p1Wettbewerb
  /-- § 1 Abs 1 Z 2, Abs 2 bis 4 (Verbraucherpraktiken). -/
  | p1Verbraucher
  /-- § 1a (aggressive Geschäftspraktiken). -/
  | p1a
  /-- § 2 (irreführende Geschäftspraktiken). -/
  | p2
  /-- § 2a. -/
  | p2a
  /-- § 3. -/
  | p3
  /-- § 7 (Herabsetzung eines Unternehmens). -/
  | p7
  /-- § 9 (Missbrauch von Kennzeichen). -/
  | p9
  /-- § 10. -/
  | p10
  /-- § 13. -/
  | p13
  deriving DecidableEq, Repr

/-- Wer klagen will. -/
inductive Kl where
  /-- Mitbewerber (§ 14 Abs 1 Satz 1), siehe Parameter `gleichartig`. -/
  | mitbewerber
  /-- Vereinigung zur Förderung wirtschaftlicher Interessen von Unternehmern (§ 14 Abs 1 Satz 1). -/
  | vereinigung
  /-- Bundeskammer für Arbeiter und Angestellte, Wirtschaftskammer Österreich, Präsidentenkonferenz der
      Landwirtschaftskammern, ÖGB oder Bundeswettbewerbsbehörde (§ 14 Abs 1 Satz 2). -/
  | kammerOderBehoerde
  /-- Verein für Konsumenteninformation (§ 14 Abs 1 Satz 3). -/
  | vki
  /-- Stelle eines anderen Mitgliedstaates (§ 14 Abs 2). -/
  | auslaendischeStelle
  deriving DecidableEq, Repr

/-- Parameter der Klagebefugnis. -/
structure KlContext where
  /-- Mitbewerber stellt Waren oder Leistungen gleicher oder verwandter Art her oder bringt sie in
      Verkehr (§ 14 Abs 1). -/
  gleichartig : Bool := true
  /-- Die Vereinigung vertritt Interessen, die durch die Handlung berührt werden (§ 14 Abs 1). -/
  interessenBeruehrt : Bool := true
  /-- Ursprung des Verstoßes in Österreich (§ 14 Abs 2). -/
  ursprungInOesterreich : Bool := true
  /-- Die geschützten Interessen werden im anderen Mitgliedstaat beeinträchtigt (§ 14 Abs 2 Z 1). -/
  interessenImAnderenStaat : Bool := true
  /-- Der veröffentlichte Zweck rechtfertigt die Klage (§ 14 Abs 2 Z 2). -/
  zweckRechtfertigt : Bool := true

/-- § 14 Abs 1 Satz 1: die Vorschriften, bei denen Mitbewerber und Vereinigungen klagen dürfen. -/
def mitbewerberVorschrift : Vorschrift → Bool
  | .p1Wettbewerb | .p1Verbraucher | .p1a | .p2 | .p2a | .p3 | .p10 => true
  | _ => false

/-- § 14 Abs 1 Satz 2: die Vorschriften, bei denen Kammern, ÖGB und BWB klagen dürfen. -/
def kammerVorschrift : Vorschrift → Bool
  | .p1Wettbewerb | .p1Verbraucher | .p1a | .p2 | .p2a => true
  | _ => false

/-- § 14 Abs 1 Satz 3 und Abs 2: die Verbraucherpraktiken (§ 1 Abs 1 Z 2, Abs 2 bis 4, §§ 1a, 2). -/
def verbraucherVorschrift : Vorschrift → Bool
  | .p1Verbraucher | .p1a | .p2 => true
  | _ => false

/-- Die Vorschriften, für die § 14 überhaupt die Klagebefugnis regelt. Bei §§ 7 und 9 gibt die
    Vorschrift selbst den Unterlassungsanspruch (§ 7 Abs 1 Satz 2: „Der Verletzte kann auch den
    Anspruch geltend machen“; § 9 Abs 1: „kann von diesem auf Unterlassung in Anspruch genommen
    werden“), bei § 13 gilt eine eigene Regelung; in § 14 stehen sie nicht. -/
def p14Regelt : Vorschrift → Bool
  | .p7 | .p9 | .p13 => false
  | _ => true

/-- § 14 Abs 1 und 2: Darf diese Klägerin den Anspruch auf Unterlassung wegen dieser Vorschrift
    geltend machen? `none`, wenn § 14 die Klagebefugnis für die Vorschrift nicht regelt (§§ 7, 9, 13:
    die Vorschrift selbst gibt den Anspruch); das heißt nicht „darf nicht klagen“. -/
def darfKlagen (k : KlContext) (wer : Kl) (v : Vorschrift) : Option Bool :=
  if p14Regelt v then
    some (match wer with
      | .mitbewerber => mitbewerberVorschrift v && k.gleichartig
      | .vereinigung => mitbewerberVorschrift v && k.interessenBeruehrt
      | .kammerOderBehoerde => kammerVorschrift v
      | .vki => verbraucherVorschrift v
      | .auslaendischeStelle =>
        verbraucherVorschrift v && k.ursprungInOesterreich && k.interessenImAnderenStaat &&
          k.zweckRechtfertigt)
  else none

/-- Befund: Der VKI klagt nach § 14 nur bei Verbraucherpraktiken; bei § 9 (Kennzeichenmissbrauch) regelt
    § 14 die Klagebefugnis nicht (`none`). -/
theorem vki_nur_verbraucherfaelle (k : KlContext) :
    darfKlagen k .vki .p2 = some true ∧ darfKlagen k .vki .p1a = some true ∧
    darfKlagen k .vki .p1Wettbewerb = some false ∧ darfKlagen k .vki .p9 = none := by
  simp [darfKlagen, p14Regelt, verbraucherVorschrift]

/-- Befund: Für §§ 7, 9 und 13 regelt § 14 die Klagebefugnis für keine Klägerin (`none`; die Vorschrift
    gibt den Anspruch selbst). Die Kammern, der ÖGB und die BWB sind bei § 10 nach § 14 Abs 1 Satz 2
    nicht klageberechtigt (`some false`), bei § 2 schon. -/
theorem p14_regelt_p7_p9_nicht (k : KlContext) (wer : Kl) :
    darfKlagen k wer .p9 = none ∧ darfKlagen k wer .p7 = none ∧
    darfKlagen k .kammerOderBehoerde .p10 = some false ∧
    darfKlagen k .kammerOderBehoerde .p2 = some true := by
  simp [darfKlagen, p14Regelt, kammerVorschrift]

/-- Wer nach § 14 Abs 1 Satz 2 klagen darf, darf auch als Mitbewerber klagen, wenn er diese Rolle hat:
    die Vorschriften der Kammern sind eine Teilmenge der Vorschriften des Satzes 1. -/
theorem kammer_teilmenge_mitbewerber (v : Vorschrift) (h : kammerVorschrift v = true) :
    mitbewerberVorschrift v = true := by
  cases v <;> simp_all [kammerVorschrift, mitbewerberVorschrift]

/-- § 16 Abs 1: Verbraucherschadenersatz für Ziffer des Anhangs: nur Z 1 bis 31. -/
def verbraucherersatzAnhang (z : Ziffer) : Bool :=
  match anhangArt z with
  | some .irrefuehrend => true
  | some .aggressiv => true
  | _ => false

/-- Befund: Die Z 32 des Anhangs begründet keinen Verbraucherschadenersatz nach § 16 Abs 1; die Z 20 und
    die Z 31a schon. -/
theorem verbraucherersatz_nicht_z32 :
    verbraucherersatzAnhang ⟨32, 0⟩ = false ∧ verbraucherersatzAnhang ⟨20, 0⟩ = true ∧
    verbraucherersatzAnhang ⟨31, 1⟩ = true ∧ verbraucherersatzAnhang ⟨40, 0⟩ = false := by
  decide

/-- § 16 Abs 1: Schadenersatz des Verbrauchers setzt voraus, dass er zu einer Entscheidung veranlasst
    wurde, die er sonst nicht getroffen hätte (Parameter `verbraucherEntschieden`), und eine der drei
    Gruppen der Norm: (a) eine nach Z 1 bis 31 des Anhangs aggressive oder irreführende Praktik, (b) eine
    sonst nach § 1a Abs 1 bis 3 oder § 2 unlautere Praktik (aggressiv oder irreführend nach den
    allgemeinen Tatbeständen; das gilt auch für eine Praktik der Z 32, die zugleich § 1a Abs 1 oder § 2
    erfüllt), (c) eine sonst nach § 1 Abs 1 Z 2 unlautere Praktik (sorgfaltswidrig und geeignet, das
    Verhalten des Durchschnittsverbrauchers wesentlich zu beeinflussen). Die Z 32 allein genügt nicht,
    und eine Ziffer, die es im Anhang nicht gibt, zählt nicht als Anhang (wie in `einordnung`). -/
def verbraucherersatz (p : Praktik) (verbraucherEntschieden : Bool) : Bool :=
  verbraucherEntschieden &&
    (match einordnung p with
     | .schwarzeListeIrrefuehrend | .schwarzeListeAggressiv => true
     | .schwarzeListeBuchungsplattform => aggressivNachAbs1 p || irrefuehrendNachAbs1Oder4 p
     | .irrefuehrend | .aggressiv => true
     | .sonstUnlauter => p.sorgfaltswidrig && p.beeinflusstVerbraucher
     | .keinTatbestandErfuellt => false)

/-- Eine Praktik der Z 32 (Preisparität der Buchungsplattform). -/
def z32 : Praktik := { anhangZiffer := some ⟨32, 0⟩ }

/-- Eine Praktik mit einer Ziffer, die es im Anhang nicht gibt. -/
def z99 : Praktik := { anhangZiffer := some ⟨99, 0⟩ }

/-- Befund (§ 16 Abs 1): Die Z 32 allein begründet keinen Verbraucherschadenersatz; erfüllt die Praktik
    zugleich § 1a Abs 1 oder § 2, schon. Eine sonst nach § 1 Abs 1 Z 2 unlautere Praktik begründet ihn,
    eine nur sonst unlautere ohne Sorgfaltswidrigkeit nicht; eine nicht vorhandene Ziffer ist
    unbeachtlich. -/
theorem verbraucherersatz_faelle :
    verbraucherersatz z32 true = false ∧
    verbraucherersatz { z32 with veranlasstEntscheidung := true, beeintraechtigtFreiheit := true } true
      = true ∧
    verbraucherersatz
      { sonstUnlauter := true, sorgfaltswidrig := true, beeinflusstVerbraucher := true,
        veranlasstEntscheidung := true } true = true ∧
    verbraucherersatz { sonstUnlauter := true } true = false ∧
    verbraucherersatz { z99 with unrichtigeAngabe := true, veranlasstEntscheidung := true } true
      = true := by
  decide

/-- § 16 Abs 2: Welche Zuwiderhandlungen einen Unternehmer berechtigen, Schadenersatz und den
    entgangenen Gewinn zu verlangen: §§ 1 bis 2a, 7, 9, 13 (§§ 21 Abs 3, 34 Abs 3 nicht modelliert). -/
def unternehmerersatz : Vorschrift → Bool
  | .p1Wettbewerb | .p1Verbraucher | .p1a | .p2 | .p2a | .p7 | .p9 | .p13 => true
  | .p3 | .p10 => false

/-- Befund: § 16 Abs 2 nennt § 3 und § 10 nicht, obwohl § 14 Abs 1 sie nennt. -/
theorem p3_p10_nicht_in_16_abs2 :
    unternehmerersatz .p3 = false ∧ unternehmerersatz .p10 = false ∧
    mitbewerberVorschrift .p3 = true ∧ mitbewerberVorschrift .p10 = true ∧
    unternehmerersatz .p7 = true ∧ mitbewerberVorschrift .p7 = false := by
  decide

/-- Wie sicher die behaupteten Tatsachen sind. -/
inductive Wahrheit where
  /-- Die Tatsachen sind erweislich wahr. -/
  | erweislichWahr
  /-- Die Tatsachen sind nicht erweislich wahr, aber auch nicht als unwahr erwiesen. -/
  | unbewiesen
  /-- Die Tatsachen sind der Wahrheit zuwider. -/
  | unwahr
  deriving DecidableEq, Repr

/-- Die Ansprüche aus § 7. -/
structure Herabsetzung where
  /-- Unterlassung der Behauptung oder Verbreitung (Abs 1 Satz 2). -/
  unterlassung : Bool
  /-- Schadenersatz im Sinne des § 16 Abs 2 (Abs 1 Satz 1). -/
  schadenersatz : Bool
  /-- Widerruf und dessen Veröffentlichung (Abs 1 Satz 3). -/
  widerruf : Bool
  deriving DecidableEq, Repr

/-- § 7: Ansprüche bei der Behauptung oder Verbreitung kreditschädigender Tatsachen. Der Schadenersatz
    folgt dem Wortlaut („nicht erweislich wahr“, so auch OGH SZ 50/86 obiter); die Verschuldenshaftung mit
    umgekehrter Beweislast nach OGH RS0078856 setzt `schadenersatzRechtsprechung` um, ohne Beweis, dass
    den Mitteilenden kein Verschulden trifft, stimmen beide überein (`herabsetzung_wie_rechtsprechung`).
    Unterlassung und Widerruf hängen nach dem OGH nicht am Verschulden (4 Ob 163/89, 6 Ob 2334/96w). `tatbestand`:
    zu Zwecken des Wettbewerbes über das Unternehmen eines anderen Tatsachen behauptet oder
    verbreitet, die geeignet sind, den Betrieb oder den Kredit zu schädigen (Parameter).
    `vertraulich`: vertrauliche Mitteilung, an der der Mitteilende oder der Empfänger ein berechtigtes
    Interesse hat (Abs 2). `kannteOderMusste`: der Mitteilende kannte die Unrichtigkeit oder musste
    sie kennen (Abs 2 Satz 2). -/
def herabsetzung (tatbestand : Bool) (w : Wahrheit) (vertraulich kannteOderMusste : Bool) :
    Herabsetzung :=
  if !tatbestand || w == .erweislichWahr then ⟨false, false, false⟩
  else if vertraulich then ⟨w == .unwahr, kannteOderMusste, true⟩
  else ⟨true, true, true⟩

/-- Befund: Nach dem Wortlaut des § 7 Abs 1 genügt, dass die Tatsachen nicht erweislich wahr sind: alle
    drei Ansprüche. Beim Schadenersatz ist das nach OGH RS0078856 eine Verschuldenshaftung mit
    umgekehrter Beweislast; das gilt hier, wenn der Mitteilende nicht beweist, dass ihn kein Verschulden
    trifft (`schadenersatzRechtsprechung`, `herabsetzung_wie_rechtsprechung`). -/
theorem herabsetzung_unbewiesen_alles :
    herabsetzung true .unbewiesen false false = ⟨true, true, true⟩ ∧
    herabsetzung true .unwahr false false = ⟨true, true, true⟩ := by
  decide

/-- Befund: Bei vertraulichen Mitteilungen mit berechtigtem Interesse genügt „nicht erweislich wahr“
    nicht für die Unterlassung; der Schadenersatz setzt Kennen oder Kennenmüssen voraus. -/
theorem vertraulich_unbewiesen_reicht_nicht :
    (herabsetzung true .unbewiesen true true).unterlassung = false ∧
    (herabsetzung true .unwahr true false).unterlassung = true ∧
    (herabsetzung true .unwahr true false).schadenersatz = false ∧
    (herabsetzung true .unwahr true true).schadenersatz = true := by
  decide

/-- Befund: Erweislich wahre Tatsachen lösen nie einen Anspruch aus § 7 aus. -/
theorem wahre_tatsachen_kein_anspruch (t v k : Bool) :
    herabsetzung t .erweislichWahr v k = ⟨false, false, false⟩ := by
  simp [herabsetzung]

/-- Was der Mitteilende dem Schadenersatz nach § 7 Abs 1 entgegenhält, wenn ihm der Wahrheitsbeweis nicht
    gelingt (Verschuldenshaftung mit umgekehrter Beweislast, OGH RS0078856, RS0079042). -/
inductive Entlastungsbeweis where
  /-- Kein Vorbringen zum Verschulden (wie in OGH 4 Ob 135/90: Wahrheitsbeweis „gar nicht angetreten“). -/
  | keiner
  /-- Nur der gute Glaube: Der Mitteilende hielt die Tatsachen für wahr, beweist aber nicht, dass ihn kein
      Verschulden trifft (etwa weil er einem Gerücht glaubte). -/
  | guterGlaube
  /-- Der Mitteilende beweist, dass ihn kein Verschulden trifft. Eine Entscheidung des OGH zu § 7, die
      bestimmt, was dafür genügt, wurde nicht gefunden (RIS-Volltextsuche 9. 12. 2026, siehe Kopf); zu
      § 1330 Abs 2 ABGB verlangt er Anhaltspunkte für die Wahrheit (RS0031822, nur
      Analogie; OLG Linz 2 R 56/04z überträgt das auf § 7 UWG). Offen, Parameter. -/
  | keinVerschulden
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 1 und Abs 2 Satz 2: Schadenersatz nach der Rechtsprechung des OGH seit SZ 62/192
    (4 Ob 126/89; RS0079042, RS0078856: „Verschuldenshaftung mit umgekehrter Beweislast, also
    gegebenenfalls auch eine Haftung bei gutem Glauben“). Ohne erweislich wahre Tatsachen haftet der
    Mitteilende, außer er beweist, dass ihn kein Verschulden trifft; der gute Glaube allein genügt dafür
    nicht. Bei vertraulichen Mitteilungen (Abs 2) bleibt es beim Kennen oder Kennenmüssen des Wortlauts;
    dort spielt `e` keine Rolle (`Entlastungsbeweis.keinVerschulden` zusammen mit `kannteOderMusste = true`
    wäre widersprüchlich, denn Kennenmüssen ist Verschulden). Die übrigen Parameter wie bei `herabsetzung`. -/
def schadenersatzRechtsprechung (tatbestand : Bool) (w : Wahrheit) (vertraulich kannteOderMusste : Bool)
    (e : Entlastungsbeweis) : Bool :=
  if !tatbestand || w == .erweislichWahr then false
  else if vertraulich then kannteOderMusste
  else e != .keinVerschulden

/-- Jeder Ausgang von `schadenersatzRechtsprechung` an einem Beispiel: Ohne Entlastung und bei bloß gutem
    Glauben Schadenersatz, nach dem Beweis, dass kein Verschulden vorliegt, keiner; erweislich wahre
    Tatsachen und ein fehlender Tatbestand nie; bei vertraulicher Mitteilung je nach Kennen oder
    Kennenmüssen. -/
theorem schadenersatzRechtsprechung_beispiele :
    schadenersatzRechtsprechung true .unbewiesen false false .keiner = true ∧
    schadenersatzRechtsprechung true .unbewiesen false false .guterGlaube = true ∧
    schadenersatzRechtsprechung true .unbewiesen false false .keinVerschulden = false ∧
    schadenersatzRechtsprechung true .unwahr false false .keinVerschulden = false ∧
    schadenersatzRechtsprechung true .erweislichWahr false false .keiner = false ∧
    schadenersatzRechtsprechung false .unwahr false false .keiner = false ∧
    schadenersatzRechtsprechung true .unwahr true false .keiner = false ∧
    schadenersatzRechtsprechung true .unwahr true true .keiner = true := by
  decide

/-- Wer Tatsachen, die nicht erweislich wahr sind, außerhalb einer vertraulichen Mitteilung verbreitet
    und nur seinen guten Glauben zeigt, haftet auf Schadenersatz, gleich ob die Tatsachen unbewiesen oder
    unwahr sind. Ausgewiesen: entfaltet `schadenersatzRechtsprechung`. Das „nie entlastet“ folgt aus der
    Modellierung von `Entlastungsbeweis.guterGlaube` (guter Glaube ohne den Beweis, dass kein Verschulden
    vorliegt), nicht aus dem Rechtssatz. RS0078856 sagt nur: „Das Gesetz normiert hier eine
    Verschuldenshaftung mit umgekehrter Beweislast, also gegebenenfalls auch eine Haftung bei gutem
    Glauben.“ -/
theorem guter_glaube_entlastet_nicht (w : Wahrheit) (k : Bool) (h : w ≠ .erweislichWahr) :
    schadenersatzRechtsprechung true w false k .guterGlaube = true := by
  cases w <;> simp_all [schadenersatzRechtsprechung]

/-- Befund: Ohne den Beweis, dass den Mitteilenden kein Verschulden trifft, gibt der Wortlaut
    (`herabsetzung`) denselben Schadenersatz wie die Rechtsprechung (`schadenersatzRechtsprechung`), für
    alle Eingaben. Die Annahme des Wortlautmodells „kein Entlastungsbeweis“ ist damit genau dieser Fall. -/
theorem herabsetzung_wie_rechtsprechung (t : Bool) (w : Wahrheit) (v k : Bool) (e : Entlastungsbeweis)
    (h : e ≠ .keinVerschulden) :
    (herabsetzung t w v k).schadenersatz = schadenersatzRechtsprechung t w v k e := by
  cases t <;> cases w <;> cases v <;> cases k <;> cases e <;>
    simp_all [herabsetzung, schadenersatzRechtsprechung]

/-- Spannung (Kopf, Schadenersatz wegen Herabsetzung): Beweist der Mitteilende, dass ihn kein Verschulden
    trifft, gibt der Wortlaut (so auch das obiter dictum in OGH SZ 50/86) Schadenersatz, die
    Rechtsprechung seit SZ 62/192 nicht.
    Unterlassung und Widerruf bleiben (OGH 4 Ob 163/89, 6 Ob 2334/96w). -/
theorem herabsetzung_wortlaut_ne_rechtsprechung :
    (herabsetzung true .unbewiesen false false).schadenersatz = true ∧
    schadenersatzRechtsprechung true .unbewiesen false false .keinVerschulden = false ∧
    (herabsetzung true .unbewiesen false false).unterlassung = true ∧
    (herabsetzung true .unbewiesen false false).widerruf = true := by
  decide

/-- § 7a Abs 2 und 5: Rechtsmissbräuchliche Abmahnung. Alle drei Merkmale müssen zusammentreffen, und
    eine klageberechtigte Einrichtung mahnt nie rechtsmissbräuchlich ab. -/
def missbraeuchlicheAbmahnung (vieleAehnliche wenigKlagenBeiAblehnung vorwiegendEinnahmen
    klageberechtigteEinrichtung : Bool) : Bool :=
  vieleAehnliche && wenigKlagenBeiAblehnung && vorwiegendEinnahmen && !klageberechtigteEinrichtung

/-- Folge für die Kosten der Abmahnung (§ 7a Abs 3). -/
inductive Abmahnkosten where
  /-- Rechtsmissbräuchliche Abmahnung: „kein Ersatz der Kosten für die Abmahnung“. -/
  | keinErsatz
  /-- Nicht rechtsmissbräuchlich: ob Kosten zu ersetzen sind, regelt § 7a nicht. -/
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- § 7a Abs 3. -/
def abmahnkosten (missbraeuchlich : Bool) : Abmahnkosten :=
  if missbraeuchlich then .keinErsatz else .hierNichtGeregelt

/-- Befund: Eine Abmahnung ist nur rechtsmissbräuchlich, wenn alle drei Merkmale des Abs 2 vorliegen
    und die Abmahnerin keine klageberechtigte Einrichtung ist. -/
theorem abmahnung_alle_drei (a b c e : Bool)
    (h : missbraeuchlicheAbmahnung a b c e = true) :
    a = true ∧ b = true ∧ c = true ∧ e = false := by
  cases a <;> cases b <;> cases c <;> cases e <;> simp_all [missbraeuchlicheAbmahnung]

/-- Beispiele für beide Ausgänge der Abmahnung und der Kosten. -/
example :
    missbraeuchlicheAbmahnung true true true false = true ∧
    missbraeuchlicheAbmahnung true true false false = false ∧
    missbraeuchlicheAbmahnung true true true true = false ∧
    abmahnkosten true = .keinErsatz ∧ abmahnkosten false = .hierNichtGeregelt := by
  decide

/-- Die Folgen des § 9: Unterlassung und Schadenersatz. -/
structure Kennzeichenfolgen where
  /-- Unterlassung (Abs 1). -/
  unterlassung : Bool
  /-- Schadenersatz im Sinne des § 16 Abs 2 (Abs 2). -/
  schadenersatz : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2: Benützung eines Namens, einer Firma, besonderen Bezeichnung oder registrierten
    Marke in einer Weise, die geeignet ist, Verwechslungen hervorzurufen (`verwechslungseignung`,
    Parameter), mit dem Kennzeichen eines anderen, dessen er sich befugterweise bedient
    (`andererBefugt`). Schadenersatz zusätzlich, wenn der Benützende wusste oder wissen musste, dass
    die Art der Benützung geeignet war, Verwechslungen hervorzurufen (`wussteOderMusste`). -/
def kennzeichenmissbrauch (geschaeftlicherVerkehr verwechslungseignung andererBefugt
    wussteOderMusste : Bool) : Kennzeichenfolgen :=
  let tb := geschaeftlicherVerkehr && verwechslungseignung && andererBefugt
  ⟨tb, tb && wussteOderMusste⟩

/-- Befund: Schadenersatz nach § 9 Abs 2 gibt es nur zusammen mit dem Unterlassungsanspruch. -/
theorem kennzeichen_schadenersatz_setzt_unterlassung (g v b w : Bool)
    (h : (kennzeichenmissbrauch g v b w).schadenersatz = true) :
    (kennzeichenmissbrauch g v b w).unterlassung = true := by
  cases g <;> cases v <;> cases b <;> cases w <;> simp_all [kennzeichenmissbrauch]

/-- Beispiele (Nicht-Leerheit): jeder Ausgang des § 9. -/
example :
    kennzeichenmissbrauch true true true true = ⟨true, true⟩ ∧
    kennzeichenmissbrauch true true true false = ⟨true, false⟩ ∧
    kennzeichenmissbrauch true false true true = ⟨false, false⟩ := by
  decide

/-- § 15: Der Unterlassungsanspruch umfasst die Beseitigung, soweit dem Verpflichteten die Verfügung
    über den Zustand zusteht (`verfuegungsgewalt`, Parameter). -/
def beseitigung (unterlassungsanspruch verfuegungsgewalt : Bool) : Bool :=
  unterlassungsanspruch && verfuegungsgewalt

/-- Beispiele zu § 16 Abs 1 und § 15 (Nicht-Leerheit, `true` und `false`). -/
example :
    verbraucherersatz { anhangZiffer := some ⟨20, 0⟩ } true = true ∧
    verbraucherersatz { anhangZiffer := some ⟨32, 0⟩ } true = false ∧
    verbraucherersatz { unrichtigeAngabe := true, veranlasstEntscheidung := true } true = true ∧
    verbraucherersatz { unrichtigeAngabe := true, veranlasstEntscheidung := true } false = false ∧
    beseitigung true true = true ∧ beseitigung true false = false := by
  decide

end AustrianLawLean.UWG.Ansprueche
