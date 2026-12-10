import AustrianLawLean.UbG.Voraussetzungen

/-!
# Freiheitsbeschränkung im Heim: Anwendungsbereich, Begriff, Zulässigkeit, Anordnung, Dokumentation, Verständigung (§§ 2 bis 7 HeimAufG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer 20003231): § 2 (`NOR40192834`), § 3 (`NOR40192835`), § 4 (`NOR40116527`), § 5 (`NOR40192836`),
§ 6 (`NOR40050320`), § 7 (`NOR40116529`). Alle sechs lauten auch in der Fassung vom 1. Jänner 2030 gleich (`--datum 2030-01-01`, geprüft für §§ 4, 5, 12, 13, 15, 19); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 2 Abs 1 HeimAufG:** „Dieses Bundesgesetz regelt allein die Voraussetzungen und die Überprüfung von Freiheitsbeschränkungen in Alten- und Pflegeheimen, Behindertenheimen sowie in anderen Einrichtungen, in denen wenigstens drei
  psychisch kranke oder geistig behinderte Menschen ständig betreut oder gepflegt werden können. In Krankenanstalten ist dieses Bundesgesetz nur auf Personen anzuwenden, die dort wegen ihrer psychischen Krankheit oder geistigen Behinderung der
  ständigen Pflege oder Betreuung bedürfen.“ **Abs 2:** „Dieses Bundesgesetz ist auf Krankenanstalten oder Abteilungen für Psychiatrie sowie auf Anstalten für geistig abnorme und entwöhnungsbedürftige Rechtsbrecher nicht anzuwenden.“
* **§ 3 Abs 1 HeimAufG:** „Eine Freiheitsbeschränkung im Sinn dieses Bundesgesetzes liegt vor, wenn eine Ortsveränderung einer betreuten oder gepflegten Person (im Folgenden Bewohner) gegen oder ohne ihren Willen mit physischen Mitteln,
  insbesondere durch mechanische, elektronische oder medikamentöse Maßnahmen, oder durch deren Androhung unterbunden wird.“ **Abs 1a:** „Eine alterstypische Freiheitsbeschränkung an einem Minderjährigen ist keine Freiheitsbeschränkung im Sinn
  dieses Bundesgesetzes.“ **Abs 2:** „Eine Freiheitsbeschränkung liegt nicht vor, wenn der entscheidungsfähige Bewohner einer Unterbindung der Ortsveränderung, insbesondere im Rahmen eines Vertrages über die ärztliche Behandlung, zugestimmt hat. Diese
  Zustimmung kann nur der Bewohner selbst erteilen.“
* **§ 4 HeimAufG:** „Eine Freiheitsbeschränkung darf nur vorgenommen werden, wenn 1. der Bewohner psychisch krank oder geistig behindert ist und im Zusammenhang damit sein Leben oder seine Gesundheit oder das Leben oder die Gesundheit anderer
  ernstlich und erheblich gefährdet, 2. sie zur Abwehr dieser Gefahr unerlässlich und geeignet sowie in ihrer Dauer und Intensität im Verhältnis zur Gefahr angemessen ist sowie 3. diese Gefahr nicht durch andere Maßnahmen, insbesondere
  schonendere Betreuungs- oder Pflegemaßnahmen, abgewendet werden kann.“
* **§ 5 Abs 1 HeimAufG:** „Eine Freiheitsbeschränkung darf nur auf Grund der Anordnung einer dazu befugten Person vorgenommen werden. Anordnungsbefugt sind 1. für Freiheitsbeschränkungen durch medikamentöse oder sonstige dem Arzt gesetzlich vorbehaltene
  Maßnahmen und alle damit in unmittelbarem Zusammenhang erforderlichen Freiheitsbeschränkungen ein Arzt; 2. für Freiheitsbeschränkungen durch Maßnahmen im Rahmen der Pflege ein mit der Anordnung derartiger freiheitsbeschränkender Maßnahmen von der Einrichtung
  betrauter Angehöriger des gehobenen Dienstes für Gesundheits- und Krankenpflege und 3. für Freiheitsbeschränkungen durch Maßnahmen im Rahmen der Betreuung in Einrichtungen der Behindertenhilfe und in Einrichtungen zur Pflege und Erziehung Minderjähriger die mit der
  pädagogischen Leitung betraute Person und deren Vertreter.“ **Abs 2 Satz 1:** „Sofern der Bewohner länger als 48 Stunden dauernd oder über diesen Zeitraum hinaus wiederholt in seiner Freiheit beschränkt wird, hat der Leiter der Einrichtung unverzüglich ein
  ärztliches Gutachten, ein ärztliches Zeugnis (§ 55 Ärztegesetz 1998) oder sonstige ärztliche Aufzeichnungen (§ 51 Ärztegesetz 1998) darüber einzuholen, dass der Bewohner psychisch krank oder geistig behindert ist und im Zusammenhang damit sein Leben oder
  seine Gesundheit oder das Leben oder die Gesundheit anderer ernstlich und erheblich gefährdet.“
* **§ 6 Abs 1 HeimAufG:** „Der Grund, die Art, der Beginn und die Dauer der Freiheitsbeschränkung sind schriftlich zu dokumentieren. Ärztliche Zeugnisse und der Nachweis über die notwendigen Verständigungen sind diesen Aufzeichnungen anzuschließen.“
* **§ 7 Abs 1 HeimAufG:** „Die anordnungsbefugte Person hat den Bewohner über den Grund, die Art, den Beginn und die voraussichtliche Dauer der Freiheitsbeschränkung auf geeignete, seinem Zustand entsprechende Weise aufzuklären. Zudem hat sie von der
  Freiheitsbeschränkung, von deren Aufhebung und von einer mit dem Willen des Bewohners vorgenommenen Einschränkung seiner persönlichen Freiheit unverzüglich den Leiter der Einrichtung zu verständigen.“ **Abs 2 Satz 1:** „Der Leiter der Einrichtung hat von der
  Freiheitsbeschränkung und von deren Aufhebung unverzüglich den Vertreter und die Vertrauensperson des Bewohners zu verständigen und diesen Gelegenheit zur Stellungnahme einzuräumen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "HeimAufG §3" --gericht Justiz --text` (14 Treffer, die ersten zehn gelesen), `"HeimAufG §4"` (5 Treffer) und `"HeimAufG §5"` (6 Treffer).
* **OGH RS0121662** (ECLI:AT:OGH0002:2006:RS0121662): „Eine Freiheitsbeschränkung iSd HeimAufG liegt immer dann vor, wenn es einer Person unmöglich gemacht wird, ihren Aufenthalt nach ihrem freien Willen zu verändern.“ Im Rechtssatz heißt es weiter: „Der räumliche Umfang der
  Beschränkung spielt für die Freiheitsbeschränkung keine Rolle.“
* **OGH RS0121227** (ECLI:AT:OGH0002:2006:RS0121227): „Eine Freiheitsbeschränkung durch medikamentöse Mittel ist nur zu bejahen, wenn die Behandlung unmittelbar die Unterbindung des Bewegungsdranges bezweckt, nicht jedoch bei unvermeidlichen bewegungsdämpfenden Nebenwirkungen, die sich bei der
  Verfolgung anderer therapeutischer Ziele ergeben können.“ Das Modell hat dafür den Konstruktor `Mittel.medikamentoes` mit einem Parameter; es ist ein Rechtsprechungssatz, der den Wortlaut „medikamentöse Maßnahmen“ einschränkt.
* **OGH RS0121221** (ECLI:AT:OGH0002:2006:RS0121221): „Wenn eine Bewohnerin auf Grund ihrer fortgeschrittenen Altersdemenz und der daraus resultierenden Orientierungslosigkeit zu einer selbständigen Fortbewegung nicht mehr in der Lage ist, bedarf die Anbringung von Seitengittern am Bett der betroffenen
  Bewohnerin einer gerichtlichen Kontrolle.“
* **OGH RS0135232** (ECLI:AT:OGH0002:2024:RS0135232): „Der nicht einschlägig ausgebildete Einrichtungsleiter einer Behinderteneinrichtung hat keine Anordnungsbefugnis für rein pflegerische freiheitsbeschränkende Maßnahmen.“
* **OGH 7Ob141/24x** (23. 10. 2024, ECLI:AT:OGH0002:2024:0070OB00141.24X.1023.000, Entscheidung zu § 5 Abs 1 HeimAufG; Rechtssatz RS0135232 betrifft nur den Einrichtungsleiter, die Rz 17 und 21 stehen in den Entscheidungsgründen): siehe Annahmen zur Anordnungsbefugnis (Issue #131).
* **OGH RS0123874** (ECLI:AT:OGH0002:2008:RS0123874): siehe Spannungen.
* **OGH RS0075908** (zum UbG, siehe `UbG.Voraussetzungen`): Beim UbG genügt die geistige Behinderung allein nicht; nach § 4 Z 1 HeimAufG genügt sie (`behinderung_genuegt_nur_im_heim`).

## Befunde

* **Geistige Behinderung genügt im Heim, in der Psychiatrie nicht (`behinderung_genuegt_nur_im_heim`):** § 4 Z 1 verlangt „psychisch krank oder geistig behindert“; § 3 UbG nennt nur die psychische Krankheit, und der OGH fordert dort für Behinderte zusätzlich Symptome einer psychischen Erkrankung (RS0075908).
  Dieselbe Person mit einer geistigen Behinderung ohne psychische Krankheit, die sich ernstlich und erheblich gefährdet und nicht anders geschützt werden kann, darf im Heim nach den Regeln des Gesetzes in ihrer Freiheit beschränkt werden, in einer psychiatrischen Abteilung nicht untergebracht werden.
* **Keine Beschränkung ist nicht „erlaubt“ (`keine_beschraenkung_nie_zulaessig`):** Wo keine Freiheitsbeschränkung im Sinn des § 3 vorliegt (kein physisches Mittel, keine Unterbindung, Zustimmung des entscheidungsfähigen Bewohners, alterstypisch bei einem Minderjährigen), sagt das Modell nicht „zulässig“,
  sondern „keine Freiheitsbeschränkung“ (`Beurteilung.keineFreiheitsbeschraenkung`); das HeimAufG regelt sie dann nicht (Abs 3 des § 2: keine Regelung der Pflege im Übrigen).
* **Zustimmung nur des entscheidungsfähigen Bewohners (`zustimmung_schliesst_beschraenkung_aus`):** Nach § 3 Abs 2 schließt nur die Zustimmung des entscheidungsfähigen Bewohners selbst den Begriff aus; die Zustimmung eines Vertreters genügt nicht („kann nur der Bewohner selbst erteilen“). Das Modell hat dafür genau einen Parameter, die Zustimmung des entscheidungsfähigen Bewohners.
* **Wer anordnen darf, hängt von der Art der Maßnahme ab (`pflege_nur_dgkp_mit_betrauung`):** Für Maßnahmen im Rahmen der Pflege nur ein dazu betrauter Angehöriger des gehobenen Dienstes für Gesundheits- und Krankenpflege, nicht ein Arzt, nicht eine Heimhilfe, nicht der nicht einschlägig ausgebildete Einrichtungsleiter (RS0135232);
  für ärztlich vorbehaltene Maßnahmen ein Arzt; für die Behindertenhilfe die pädagogische Leitung und ihr Vertreter. Der Arzt ist in Z 2 nicht genannt; er ist für rein pflegerische Maßnahmen nicht anordnungsbefugt (Issue #131, gestützt durch die Gründe von OGH 7Ob141/24x, 23. 10. 2024, Rz 17, ECLI:AT:OGH0002:2024:0070OB00141.24X.1023.000, RIS JJT_20241023_OGH0002_0070OB00141_24X0000_000: „Es wird damit ein gleichberechtigtes, nebeneinander bestehendes und sich gegenseitig ausschließendes Anordnungsrecht der bezeichneten Berufsgruppen begründet, das an die konkret zu setzende Maßnahme anknüpft.“ Der OGH gibt damit die einhellige Lehre wieder und stützt sich zusätzlich auf ErläutRV 601 BlgNR XXIV. GP 20; Rz 21: Bei Beschränkungen, die dem ärztlichen oder pflegerischen Bereich zuzuordnen sind, obliegt die Anordnungskompetenz den Ärzten bzw den Angehörigen des gehobenen Dienstes. Entschieden wurde dort der Fall der nicht einschlägig ausgebildeten Einrichtungsleiterin, nicht der eines Arztes; die Rz 17 und 21 geben die einhellige Lehre wieder und tragen die Lesart des Modells, binden aber nicht als Rechtssatz. Die Sätze entfalten die Tabelle `anordnungsbefugt`. Die Zuordnung einer Maßnahme zum ärztlichen oder pflegerischen Bereich bleibt Parameter `Massnahmeart`; nach den Erläuterungen richtet sie sich nach § 2 ÄrzteG 1998 bzw. § 14 GuKG).
* **48 Stunden bis zum ärztlichen Dokument (`dokument_ab_48_stunden`):** Wird der Bewohner länger als 48 Stunden dauernd oder über diesen Zeitraum hinaus wiederholt beschränkt, muss der Leiter unverzüglich ein ärztliches Dokument einholen; genau 48 Stunden genügen nicht (`dokument_bei_genau_48_stunden`). Die 48 Stunden laufen ab der erstmaligen Vornahme der Freiheitsbeschränkung, die Einzelmaßnahmen werden nicht zusammengezählt (`dokument_nicht_addiert`, Issue #130 gelöst, siehe Annahmen).

**Issue #130 gelöst (Materialien): Zählung bei „über diesen Zeitraum hinaus wiederholt“.** Der Wortlaut sagt nicht, ob kurze Beschränkungen zusammengezählt werden. Der Bericht des Justizausschusses 608 BlgNR XXIV. GP (Abänderungsantrag zu § 5 Abs 2, die Fassung BGBl. I Nr. 18/2010) sagt es ausdrücklich: „Dabei kommt es nicht darauf an, ob die Einzelmaßnahmen zeitlich ‚addiert‘ 48 Stunden überschreiten, sondern ob seit der erstmaligen Vornahme der Freiheitsbeschränkung 48 Stunden vergangen sind.“ Und weiter: Ist die Maßnahme „auch in weiterer Folge – also hier in der Nacht von Montag auf Dienstag oder auch erst später – zu setzen, muss vom Einrichtungsleiter [...] ebenfalls unverzüglich ein ärztliches Dokument [...] eingeholt werden.“ Einen Bezugszeitraum (je Woche, je Monat) gibt es nach dieser Quelle nicht: Maßgeblich ist die Zeit seit der ersten Vornahme. Wann eine viel spätere Beschränkung als neue „erstmalige Vornahme“ zählt (etwa nach längerer Zeit ohne Beschränkung), sagen die Materialien nicht („oder auch erst später“); das Modell zählt stets ab der ersten Vornahme (Lesart). Das Modell hat dies übernommen (`aerztlichesDokumentNoetig`: Stunden seit der erstmaligen Vornahme und Parameter, ob der Bewohner danach weiter oder wieder beschränkt wird). Quelle sind Materialien, keine Rechtsprechung: eine OGH-Entscheidung zur Zählung wurde im RIS nicht gefunden (Abfrage `HeimAufG §5`, Justiz). Ob „länger als 48 Stunden“ bei der Zählung ab der ersten Vornahme genau 48 Stunden einschließt, sagen die Materialien („längstens bis Montagmorgen“) nicht genau; das Modell folgt dem Wortlaut (mehr als 48 Stunden). Die Stundenangaben zählen ganze Stunden: 48 heißt genau 48 Stunden (Zwischenwerte hat das Modell nicht: alles über 48 Stunden zählt wie 49, alles unter 48 Stunden wie 47). Als Mittel der Freiheitsbeschränkung gelten mechanische, elektronische und
medikamentöse Maßnahmen sowie deren Androhung; weitere Mittel sind nicht modelliert. Welche Einrichtung als „andere Einrichtung“ mit mindestens drei Plätzen gilt, ist ein Zahlenparameter.

## Spannungen

### Rechtssatz von 2008: 24 Stunden für die Anordnung durch den Arzt, geltender Wortlaut: 48 Stunden für das ärztliche Dokument
**Art:** Novelle

**Wortlaut:** § 5 Abs 2 HeimAufG „Sofern der Bewohner länger als 48 Stunden dauernd oder über diesen Zeitraum hinaus wiederholt in seiner Freiheit beschränkt wird […]“ (`NOR40192836`); § 22 Abs 2 HeimAufG: „§ 5 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 18/2010 ist auf Freiheitsbeschränkungen anzuwenden, die nach dem 30. Juni 2010 vorgenommen werden“ (`NOR40254169`). Die Fassung bis 30. Juni 2010 (RIS, Abfrage mit `--datum 2008-06-01`) lautete in § 5 Abs 2: „Wenn eine Freiheitsbeschränkung voraussichtlich länger als 24 Stunden oder wiederholt erforderlich sein wird, darf sie nur von einem Arzt angeordnet werden.“

**Rechtsprechung:** OGH 2 Ob 77/08z, 29. Mai 2008 (RS0123874): „Bei einer voraussichtlich länger als 24Stunden dauernden oder wiederholt erforderlichen (sonstigen) Freiheitsbeschränkung muss deren Anordnung nicht für jede dieser Einzelmaßnahmen gesondert erfolgen, sondern genügt die einmalige Anordnung durch den Arzt.“ Der Rechtssatz trägt im RIS auch 7 Ob 235/11a (25. Jänner 2012); dessen Entscheidungstext wurde nicht gelesen.

**Modell:** Das Modell nimmt die 48 Stunden des geltenden Wortlauts (`aerztlichesDokumentNoetig`). Der Rechtssatz knüpft an die frühere Fassung des § 5 Abs 2 an (24 Stunden, Anordnung nur durch einen Arzt), die die Novelle BGBl. I Nr. 18/2010 (Inkrafttreten 1. Juli 2010, § 22 Abs 2) durch die Anordnungsbefugnis nach Abs 1 Z 1 bis 3 und das ärztliche Dokument nach 48 Stunden ersetzt hat; ob der Rechtssatz darüber hinaus noch eine Aussage zur geltenden Fassung enthält, ist offen. `dokument_bei_30_stunden` zeigt den Unterschied im Zahlenwert: Bei 30 Stunden ununterbrochener Beschränkung braucht der Leiter nach dem Wortlaut noch kein Dokument.

## Nicht modelliert

* Ob die Gefährdung ernstlich und erheblich ist, ob eine Maßnahme unerlässlich, geeignet und angemessen ist und ob eine Maßnahme zur Abwehr nicht anders möglich ist (Wertungen, Parameter), ob der Bewohner entscheidungsfähig ist, wie lange ein Dokument „aktuell“ ist (§ 5 Abs 2 Satz 2), die Durchführung nach fachgemäßen Standards (§ 5 Abs 3), die sofortige Aufhebung bei Wegfall der Voraussetzungen (§ 5 Abs 4).
* Die Dokumentation der Einschränkung mit Willen des Bewohners (§ 6 Abs 2), die Aufklärung des Bewohners im Einzelnen und die Datensicherheit bei der Kommunikation (§ 7 Abs 3), die Vertretung und die Bewohnervertreter (§§ 8 bis 10 HeimAufG: der Verein ist kraft Gesetzes Vertreter, sobald eine Freiheitsbeschränkung vorgenommen oder in Aussicht gestellt wird), das gerichtliche Verfahren
  (siehe `HeimAufG.Gericht`), Freiheitsbeschränkungen durch Sicherheitsdienste (RS0129749, ohne gesetzliche Grundlage), das Unterlassen als Freiheitsbeschränkung (RS0132279), COVID-19-Isolierung (RS0133272).
* Alterstypische Beschränkung beim Minderjährigen: ob sie „alterstypisch“ ist, ist ein Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HeimAufG.Freiheitsbeschraenkung

open AustrianLawLean.UbG.Voraussetzungen (Aufnahmeart)

/-! ## Anwendungsbereich (§ 2) -/

/-- Die Art der Einrichtung, in der die Person betreut oder gepflegt wird. -/
inductive Einrichtung where
  /-- Alten- oder Pflegeheim (§ 2 Abs 1 Satz 1). -/
  | altenPflegeheim
  /-- Behindertenheim (§ 2 Abs 1 Satz 1). -/
  | behindertenheim
  /-- Eine andere Einrichtung; `plaetze` ist die Zahl der psychisch kranken oder geistig behinderten Menschen, die dort ständig betreut oder gepflegt werden können (§ 2 Abs 1 Satz 1: wenigstens drei). -/
  | andereEinrichtung (plaetze : Nat)
  /-- Krankenanstalt (außerhalb der psychiatrischen Abteilung); wegenPsychischerKrankheitOderBehinderung heißt: Die Person bedarf dort wegen ihrer psychischen Krankheit oder geistigen Behinderung der ständigen Pflege oder Betreuung (§ 2 Abs 1 Satz 2). -/
  | krankenanstalt (wegenPsychischerKrankheitOderBehinderung : Bool)
  /-- Krankenanstalt oder Abteilung für Psychiatrie (§ 2 Abs 2): Hier gilt das Unterbringungsgesetz. -/
  | psychiatrischeAbteilung
  /-- Anstalt für geistig abnorme und entwöhnungsbedürftige Rechtsbrecher (§ 2 Abs 2). -/
  | rechtsbrecheranstalt
  deriving DecidableEq, Repr

/-- Ob das Heimaufenthaltsgesetz gilt, und wenn nicht, warum. -/
inductive Geltung where
  /-- Das Gesetz gilt. -/
  | gilt
  /-- Weniger als drei Plätze in einer anderen Einrichtung (§ 2 Abs 1 Satz 1). -/
  | wenigerAlsDreiPlaetze
  /-- Krankenanstalt, aber kein ständiger Pflege- oder Betreuungsbedarf wegen psychischer Krankheit oder geistiger Behinderung (§ 2 Abs 1 Satz 2). -/
  | krankenanstaltOhnePflegebedarf
  /-- Psychiatrische Abteilung: Es gilt das UbG (§ 2 Abs 2). -/
  | psychiatrischeAbteilungGiltUbG
  /-- Rechtsbrecheranstalt (§ 2 Abs 2). -/
  | rechtsbrecheranstalt
  deriving DecidableEq, Repr

/-- § 2 HeimAufG: Der Anwendungsbereich nach der Art der Einrichtung. -/
def geltung : Einrichtung → Geltung
  | .altenPflegeheim => .gilt
  | .behindertenheim => .gilt
  | .andereEinrichtung plaetze => if 3 ≤ plaetze then .gilt else .wenigerAlsDreiPlaetze
  | .krankenanstalt b => if b = true then .gilt else .krankenanstaltOhnePflegebedarf
  | .psychiatrischeAbteilung => .psychiatrischeAbteilungGiltUbG
  | .rechtsbrecheranstalt => .rechtsbrecheranstalt

/-! ## Begriff der Freiheitsbeschränkung (§ 3) -/

/-- Das Mittel, mit dem eine Ortsveränderung unterbunden wird. -/
inductive Mittel where
  /-- Mechanische Maßnahme (etwa Gurte, Seitengitter, Tische vor dem Stuhl). -/
  | mechanisch
  /-- Elektronische Maßnahme (§ 3 Abs 1). -/
  | elektronisch
  /-- Medikamentöse Maßnahme; bezwecktUnterbindungDesBewegungsdranges heißt, dass die Behandlung unmittelbar die Unterbindung des Bewegungsdranges bezweckt (OGH RS0121227). -/
  | medikamentoes (bezwecktUnterbindungDesBewegungsdranges : Bool)
  /-- Androhung physischer Mittel (§ 3 Abs 1). -/
  | androhung
  /-- Kein physisches Mittel (§ 3 Abs 1: „mit physischen Mitteln“). -/
  | keinPhysischesMittel
  deriving DecidableEq, Repr

/-- Ein physisches Mittel im Sinn des § 3 Abs 1: mechanisch, elektronisch, eine medikamentöse Maßnahme, die unmittelbar den Bewegungsdrang unterbinden soll (RS0121227), oder die Androhung. -/
def physisch : Mittel → Bool
  | .mechanisch => true
  | .elektronisch => true
  | .medikamentoes b => b
  | .androhung => true
  | .keinPhysischesMittel => false

/-- Die Maßnahme, deren Begriff geprüft wird. -/
structure Massnahme where
  /-- Mit welchem Mittel. -/
  mittel : Mittel
  /-- Die Ortsveränderung des Bewohners wird dadurch tatsächlich unterbunden (§ 3 Abs 1). -/
  ortsveraenderungUnterbunden : Bool
  /-- Eine alterstypische Beschränkung an einem Minderjährigen (§ 3 Abs 1a). -/
  alterstypischBeiMinderjaehrigem : Bool
  /-- Der entscheidungsfähige Bewohner selbst hat der Unterbindung zugestimmt (§ 3 Abs 2); die Zustimmung eines Vertreters genügt nicht. -/
  zustimmungDesEntscheidungsfaehigenBewohners : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Begriffs. -/
inductive Begriff where
  /-- Eine Freiheitsbeschränkung im Sinn des § 3. -/
  | freiheitsbeschraenkung
  /-- Alterstypisch bei einem Minderjährigen (§ 3 Abs 1a): keine Freiheitsbeschränkung im Sinn des Gesetzes. -/
  | alterstypisch
  /-- Eine medikamentöse Maßnahme ohne die Absicht, den Bewegungsdrang zu unterbinden (RS0121227): keine Freiheitsbeschränkung. -/
  | medikamentoesOhneZweckDerUnterbindung
  /-- Kein physisches Mittel (§ 3 Abs 1): keine Freiheitsbeschränkung. -/
  | keinPhysischesMittel
  /-- Die Ortsveränderung wird nicht unterbunden: keine Freiheitsbeschränkung. -/
  | nichtUnterbunden
  /-- Der entscheidungsfähige Bewohner hat zugestimmt (§ 3 Abs 2): keine Freiheitsbeschränkung. -/
  | zugestimmt
  deriving DecidableEq, Repr

/-- § 3 HeimAufG: Liegt eine Freiheitsbeschränkung vor? -/
def begriff (m : Massnahme) : Begriff :=
  if m.alterstypischBeiMinderjaehrigem = true then .alterstypisch
  else if m.mittel = .medikamentoes false then .medikamentoesOhneZweckDerUnterbindung
  else if physisch m.mittel = false then .keinPhysischesMittel
  else if m.ortsveraenderungUnterbunden = false then .nichtUnterbunden
  else if m.zustimmungDesEntscheidungsfaehigenBewohners = true then .zugestimmt
  else .freiheitsbeschraenkung

/-- § 3: Eine Freiheitsbeschränkung liegt genau dann vor, wenn die Beschränkung nicht alterstypisch bei einem Minderjährigen ist, ein physisches Mittel eingesetzt wird, die Ortsveränderung unterbunden wird und der entscheidungsfähige Bewohner nicht zugestimmt hat
    (ausgewiesen: entfaltet `begriff`). -/
theorem begriff_iff (m : Massnahme) :
    begriff m = .freiheitsbeschraenkung ↔
      m.alterstypischBeiMinderjaehrigem = false ∧ physisch m.mittel = true ∧ m.ortsveraenderungUnterbunden = true ∧
        m.zustimmungDesEntscheidungsfaehigenBewohners = false := by
  obtain ⟨mi, o, a, z⟩ := m
  cases mi with
  | medikamentoes b => cases b <;> cases o <;> cases a <;> cases z <;> simp [begriff, physisch]
  | _ => cases o <;> cases a <;> cases z <;> simp [begriff, physisch]

/-- OGH RS0121227: Eine medikamentöse Maßnahme, die nicht unmittelbar den Bewegungsdrang unterbinden soll, ist nie eine Freiheitsbeschränkung, auch wenn der Bewohner tatsächlich weniger beweglich ist (ausgewiesen: entfaltet `begriff`). -/
theorem medikament_ohne_zweck_nie (o a z : Bool) :
    begriff ⟨.medikamentoes false, o, a, z⟩ ≠ .freiheitsbeschraenkung := by
  cases a <;> simp [begriff]

/-- § 3 Abs 2: Nur die Zustimmung des entscheidungsfähigen Bewohners selbst schließt die Freiheitsbeschränkung aus: Ohne diese Zustimmung ist ein physisches Mittel, das die Ortsveränderung unterbindet, eine Freiheitsbeschränkung (bei Erwachsenen und bei nicht alterstypischer Beschränkung). -/
theorem zustimmung_schliesst_beschraenkung_aus (mi : Mittel) (hp : physisch mi = true) :
    begriff ⟨mi, true, false, false⟩ = .freiheitsbeschraenkung ∧ begriff ⟨mi, true, false, true⟩ = .zugestimmt := by
  cases mi with
  | medikamentoes b => cases b <;> simp_all [begriff, physisch]
  | _ => simp_all [begriff, physisch]

/-! ## Zulässigkeit (§ 4) -/

/-- Der Sachverhalt für § 4 HeimAufG; alle Wertungen sind Parameter, die Felder haben keine Voreinstellung. -/
structure Sachverhalt where
  /-- Der Bewohner ist psychisch krank. -/
  psychischKrank : Bool
  /-- Der Bewohner ist geistig behindert. -/
  geistigBehindert : Bool
  /-- Er gefährdet im Zusammenhang damit Leben oder Gesundheit (seine oder die anderer) ernstlich und erheblich (§ 4 Z 1). -/
  gefaehrdungImZusammenhang : Bool
  /-- Die Freiheitsbeschränkung ist zur Abwehr dieser Gefahr unerlässlich und geeignet (§ 4 Z 2). -/
  unerlaesslichUndGeeignet : Bool
  /-- Sie ist in ihrer Dauer und Intensität im Verhältnis zur Gefahr angemessen (§ 4 Z 2). -/
  angemessen : Bool
  /-- Die Gefahr kann durch andere Maßnahmen, insbesondere schonendere Betreuungs- oder Pflegemaßnahmen, abgewendet werden (§ 4 Z 3). -/
  anderweitigAbwendbar : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 4. -/
inductive Zulaessigkeit where
  /-- Alle Voraussetzungen liegen vor. -/
  | zulaessig
  /-- § 4 Z 1: weder psychisch krank noch geistig behindert. -/
  | keineKrankheitOderBehinderung
  /-- § 4 Z 1: keine ernstliche und erhebliche Gefährdung im Zusammenhang damit. -/
  | keineErnstlicheGefaehrdung
  /-- § 4 Z 2: nicht unerlässlich oder nicht geeignet. -/
  | nichtUnerlaesslichOderGeeignet
  /-- § 4 Z 2: in Dauer oder Intensität nicht angemessen. -/
  | unangemessen
  /-- § 4 Z 3: Die Gefahr kann durch andere Maßnahmen abgewendet werden. -/
  | anderweitigAbwendbar
  deriving DecidableEq, Repr

/-- § 4 HeimAufG: Die Zulässigkeitsvoraussetzungen einer Freiheitsbeschränkung (in der Reihenfolge des Gesetzes). -/
def zulaessigkeit (s : Sachverhalt) : Zulaessigkeit :=
  if s.psychischKrank = false ∧ s.geistigBehindert = false then .keineKrankheitOderBehinderung
  else if s.gefaehrdungImZusammenhang = false then .keineErnstlicheGefaehrdung
  else if s.unerlaesslichUndGeeignet = false then .nichtUnerlaesslichOderGeeignet
  else if s.angemessen = false then .unangemessen
  else if s.anderweitigAbwendbar = true then .anderweitigAbwendbar
  else .zulaessig

/-- § 4: Zulässig genau dann, wenn alle drei Ziffern erfüllt sind (ausgewiesen: entfaltet `zulaessigkeit`). -/
theorem zulaessigkeit_iff (s : Sachverhalt) :
    zulaessigkeit s = .zulaessig ↔
      (s.psychischKrank = true ∨ s.geistigBehindert = true) ∧ s.gefaehrdungImZusammenhang = true ∧ s.unerlaesslichUndGeeignet = true ∧
        s.angemessen = true ∧ s.anderweitigAbwendbar = false := by
  obtain ⟨a, b, c, d, e, f⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp [zulaessigkeit]

/-- Eine geistige Behinderung ohne psychische Krankheit genügt im Heim, in der psychiatrischen Abteilung (UbG) nicht: Dieselbe Person (nicht krank, geistig behindert, ernstlich und erheblich gefährdet, nicht anders zu schützen)
    ist nach § 4 HeimAufG zulässig, nach § 3 UbG fehlt die psychische Krankheit (OGH RS0075908). -/
theorem behinderung_genuegt_nur_im_heim :
    zulaessigkeit ⟨false, true, true, true, true, false⟩ = .zulaessig ∧
    UbG.Voraussetzungen.pruefe ⟨false, true, false⟩ = .keinePsychischeKrankheit := by
  decide

/-! ## Gesamtbeurteilung -/

/-- Gesamtergebnis für eine Maßnahme in einer Einrichtung. -/
inductive Beurteilung where
  /-- Das Gesetz gilt für die Einrichtung nicht (mit dem Grund). -/
  | ausserhalbAnwendungsbereich (grund : Geltung)
  /-- Keine Freiheitsbeschränkung im Sinn des § 3 (mit dem Grund): Das HeimAufG sagt dazu nichts, es erklärt die Maßnahme weder für zulässig noch für unzulässig. -/
  | keineFreiheitsbeschraenkung (grund : Begriff)
  /-- Eine Freiheitsbeschränkung, die die Voraussetzungen des § 4 erfüllt. -/
  | zulaessig
  /-- Eine Freiheitsbeschränkung, die eine Voraussetzung des § 4 nicht erfüllt. -/
  | unzulaessig (grund : Zulaessigkeit)
  deriving DecidableEq, Repr

/-- Anwendungsbereich (§ 2), Begriff (§ 3) und Zulässigkeit (§ 4) hintereinander. -/
def beurteile (e : Einrichtung) (m : Massnahme) (s : Sachverhalt) : Beurteilung :=
  if geltung e ≠ .gilt then .ausserhalbAnwendungsbereich (geltung e)
  else if begriff m ≠ .freiheitsbeschraenkung then .keineFreiheitsbeschraenkung (begriff m)
  else if zulaessigkeit s = .zulaessig then .zulaessig
  else .unzulaessig (zulaessigkeit s)

/-- Wo keine Freiheitsbeschränkung vorliegt (oder das Gesetz nicht gilt), lautet das Ergebnis nie „zulässig“ (ausgewiesen: entfaltet `beurteile`). -/
theorem keine_beschraenkung_nie_zulaessig (e : Einrichtung) (m : Massnahme) (s : Sachverhalt) (h : begriff m ≠ .freiheitsbeschraenkung) :
    beurteile e m s ≠ .zulaessig := by
  unfold beurteile
  by_cases hg : geltung e ≠ .gilt
  · simp [hg]
  · simp [hg, h]

/-- „Zulässig“ heißt: Das Gesetz gilt, es liegt eine Freiheitsbeschränkung vor und die Voraussetzungen des § 4 sind erfüllt (ausgewiesen: entfaltet `beurteile`). -/
theorem zulaessig_nur_wenn_alles (e : Einrichtung) (m : Massnahme) (s : Sachverhalt) (h : beurteile e m s = .zulaessig) :
    geltung e = .gilt ∧ begriff m = .freiheitsbeschraenkung ∧ zulaessigkeit s = .zulaessig := by
  unfold beurteile at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · refine ⟨by simp_all, by simp_all, by assumption⟩
      · simp at h

/-! ## Anordnung (§ 5) -/

/-- Die Art der Maßnahme für die Frage, wer sie anordnen darf (§ 5 Abs 1 Z 1 bis 3). -/
inductive Massnahmeart where
  /-- Medikamentöse oder sonstige dem Arzt gesetzlich vorbehaltene Maßnahmen und alle damit in unmittelbarem Zusammenhang erforderlichen (Z 1). -/
  | aerztlichVorbehalten
  /-- Maßnahmen im Rahmen der Pflege (Z 2). -/
  | pflege
  /-- Maßnahmen im Rahmen der Betreuung in Einrichtungen der Behindertenhilfe und in Einrichtungen zur Pflege und Erziehung Minderjähriger (Z 3). -/
  | betreuungBehindertenhilfe
  deriving DecidableEq, Repr

/-- Wer die Maßnahme anordnet. -/
inductive Anordnender where
  /-- Ein Arzt. -/
  | arzt
  /-- Ein Angehöriger des gehobenen Dienstes für Gesundheits- und Krankenpflege, den die Einrichtung mit der Anordnung solcher Maßnahmen betraut hat. -/
  | gehobenerDienstMitBetrauung
  /-- Ein Angehöriger des gehobenen Dienstes für Gesundheits- und Krankenpflege ohne diese Betrauung. -/
  | gehobenerDienstOhneBetrauung
  /-- Die mit der pädagogischen Leitung betraute Person. -/
  | paedagogischeLeitung
  /-- Der Vertreter der pädagogischen Leitung. -/
  | vertreterPaedagogischeLeitung
  /-- Ein nicht einschlägig ausgebildeter Einrichtungsleiter (OGH RS0135232: keine Anordnungsbefugnis für rein pflegerische Maßnahmen). -/
  | einrichtungsleiterOhneAusbildung
  /-- Eine andere Person (etwa eine Heimhilfe). -/
  | andere
  deriving DecidableEq, Repr

/-- § 5 Abs 1 HeimAufG: Ist die Person für diese Art der Maßnahme anordnungsbefugt? `false` heißt: Die Freiheitsbeschränkung darf auf Grund dieser Anordnung nicht vorgenommen werden. Wen die Ziffer nicht nennt, hat keine Befugnis; das gilt auch für den Arzt bei rein pflegerischen Maßnahmen (OGH 7Ob141/24x, Rz 17: sich gegenseitig ausschließendes Anordnungsrecht; Issue #131, gestützt durch die Gründe, nicht durch einen Rechtssatz). -/
def anordnungsbefugt : Massnahmeart → Anordnender → Bool
  | .aerztlichVorbehalten, .arzt => true
  | .pflege, .gehobenerDienstMitBetrauung => true
  | .betreuungBehindertenhilfe, .paedagogischeLeitung => true
  | .betreuungBehindertenhilfe, .vertreterPaedagogischeLeitung => true
  | _, _ => false

/-- § 5 Abs 1 Z 2: Für Maßnahmen im Rahmen der Pflege sind nur die dazu betrauten Angehörigen des gehobenen Dienstes befugt; ein nicht betrauter Angehöriger des gehobenen Dienstes, ein nicht einschlägig ausgebildeter Einrichtungsleiter
    und jede andere Person nicht (RS0135232 für den Einrichtungsleiter). Dass auch ein Arzt nicht anordnen darf, ist die Lesart des Modells, gestützt durch die Gründe von OGH 7Ob141/24x, Rz 17 (sich gegenseitig ausschließendes Anordnungsrecht der Berufsgruppen, je nach Maßnahme). Ausgewiesen: entfaltet die Tabelle `anordnungsbefugt`. -/
theorem pflege_nur_dgkp_mit_betrauung (a : Anordnender) :
    anordnungsbefugt .pflege a = true ↔ a = .gehobenerDienstMitBetrauung := by
  cases a <;> simp [anordnungsbefugt]

/-- § 5 Abs 2 Satz 1 HeimAufG: Muss der Leiter der Einrichtung ein ärztliches Dokument einholen? Der Bewohner wird „länger als 48 Stunden dauernd oder über diesen Zeitraum hinaus wiederholt“ beschränkt. Nach dem Bericht des Justizausschusses 608 BlgNR XXIV. GP zählt nicht die Summe der Einzelmaßnahmen, sondern ob seit der erstmaligen Vornahme der Freiheitsbeschränkung 48 Stunden vergangen sind (mehr als 48, genau 48 genügt nicht) und die Beschränkung danach andauert oder wieder vorgenommen wird (`weiterBeschraenkt`). -/
def aerztlichesDokumentNoetig (stundenSeitErstmaligerVornahme : Nat) (weiterBeschraenkt : Bool) : Bool :=
  decide (48 < stundenSeitErstmaligerVornahme) && weiterBeschraenkt

/-- § 5 Abs 2: Sind seit der erstmaligen Vornahme mehr als 48 Stunden vergangen und wird der Bewohner weiter oder wieder beschränkt, ist das Dokument nötig. -/
theorem dokument_ab_48_stunden (n : Nat) (h : 48 < n) : aerztlichesDokumentNoetig n true = true := by
  simp [aerztlichesDokumentNoetig, h]

/-- Genau 48 Stunden seit der erstmaligen Vornahme: Das Dokument ist nach dem Wortlaut noch nicht nötig. -/
theorem dokument_bei_genau_48_stunden : aerztlichesDokumentNoetig 48 true = false := by
  decide

/-- Bei 30 Stunden seit der erstmaligen Vornahme braucht der Leiter nach dem Wortlaut kein Dokument (siehe Spannungen: Der Rechtssatz von 2008 spricht von 24 Stunden). -/
theorem dokument_bei_30_stunden : aerztlichesDokumentNoetig 30 true = false := by
  decide

/-- Issue #130 (Justizausschuss 608 BlgNR XXIV. GP): Die Einzelmaßnahmen werden nicht zeitlich addiert. Dreimal 20 Stunden, nie länger als 48 Stunden am Stück: Liegt die dritte Beschränkung 72 Stunden nach der ersten (auch Monate später; Lesart, denn die Materialien sagen „oder auch erst später“ und nennen keine Grenze), ist das Dokument nötig; läge sie schon 40 Stunden nach der ersten, nicht. Ohne weitere Beschränkung nach Ablauf der 48 Stunden ist es nie nötig. -/
theorem dokument_nicht_addiert :
    aerztlichesDokumentNoetig 72 true = true ∧ aerztlichesDokumentNoetig 40 true = false ∧
    aerztlichesDokumentNoetig 8760 true = true ∧ aerztlichesDokumentNoetig 72 false = false := by
  decide

/-! ## Dokumentation (§ 6 Abs 1) -/

/-- Die Angaben der Dokumentation einer Freiheitsbeschränkung. -/
structure Dokumentation where
  /-- Der Grund ist schriftlich dokumentiert. -/
  grund : Bool
  /-- Die Art ist schriftlich dokumentiert. -/
  art : Bool
  /-- Der Beginn ist schriftlich dokumentiert. -/
  beginn : Bool
  /-- Die Dauer ist schriftlich dokumentiert. -/
  dauer : Bool
  /-- Ärztliche Zeugnisse sind angeschlossen. -/
  zeugnisseAngeschlossen : Bool
  /-- Der Nachweis über die notwendigen Verständigungen ist angeschlossen. -/
  verstaendigungsnachweisAngeschlossen : Bool
  deriving DecidableEq, Repr

/-- Die erste Lücke der Dokumentation oder „vollständig“. -/
inductive DokuErgebnis where
  /-- Alle Angaben und Anlagen sind vorhanden. -/
  | vollstaendig
  /-- Eine der vier Angaben (Grund, Art, Beginn, Dauer) fehlt. -/
  | angabeFehlt
  /-- Ein Zeugnis oder der Verständigungsnachweis ist nicht angeschlossen. -/
  | anlageFehlt
  deriving DecidableEq, Repr

/-- § 6 Abs 1 HeimAufG: Grund, Art, Beginn und Dauer sind schriftlich zu dokumentieren; Zeugnisse und Nachweis der Verständigungen sind anzuschließen. -/
def dokumentation (d : Dokumentation) : DokuErgebnis :=
  if d.grund = false ∨ d.art = false ∨ d.beginn = false ∨ d.dauer = false then .angabeFehlt
  else if d.zeugnisseAngeschlossen = false ∨ d.verstaendigungsnachweisAngeschlossen = false then .anlageFehlt
  else .vollstaendig

/-! ## Verständigung (§ 7) -/

/-- Anlass einer Verständigung. -/
inductive Anlass where
  /-- Eine Freiheitsbeschränkung wird vorgenommen. -/
  | beginn
  /-- Eine Freiheitsbeschränkung wird aufgehoben. -/
  | aufhebung
  deriving DecidableEq, Repr

/-- Wer zu verständigen oder aufzuklären ist. -/
inductive Empfaenger where
  /-- Der Bewohner wird aufgeklärt (Abs 1 Satz 1, nur bei Beginn). -/
  | bewohnerAufklaerung
  /-- Der Leiter der Einrichtung, durch die anordnungsbefugte Person (Abs 1 Satz 2). -/
  | leiterDerEinrichtung
  /-- Der Vertreter des Bewohners, durch den Leiter (Abs 2 Satz 1; zum Bewohnervertreter §§ 8 ff., nicht modelliert). -/
  | vertreter
  /-- Die Vertrauensperson des Bewohners, durch den Leiter (Abs 2 Satz 1). -/
  | vertrauensperson
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2 HeimAufG: Wer bei Beginn und bei Aufhebung zu verständigen ist (unverzüglich), beim Beginn dazu der Bewohner zur Aufklärung. -/
def zuVerstaendigen : Anlass → List Empfaenger
  | .beginn => [.bewohnerAufklaerung, .leiterDerEinrichtung, .vertreter, .vertrauensperson]
  | .aufhebung => [.leiterDerEinrichtung, .vertreter, .vertrauensperson]

/-- § 7: Bei Beginn und bei Aufhebung sind der Leiter, der Vertreter und die Vertrauensperson zu verständigen; nur beim Beginn ist der Bewohner aufzuklären (ausgewiesen: entfaltet `zuVerstaendigen`). -/
theorem leiter_vertreter_vertrauensperson_immer (a : Anlass) :
    Empfaenger.leiterDerEinrichtung ∈ zuVerstaendigen a ∧ Empfaenger.vertreter ∈ zuVerstaendigen a ∧
      Empfaenger.vertrauensperson ∈ zuVerstaendigen a := by
  cases a <;> simp [zuVerstaendigen]

/-! ## Beispiele (jeder Ausgang) -/

/-- Alle Ausgänge von § 2. -/
theorem geltung_beispiele :
    geltung .altenPflegeheim = .gilt ∧ geltung .behindertenheim = .gilt ∧
    geltung (.andereEinrichtung 3) = .gilt ∧ geltung (.andereEinrichtung 2) = .wenigerAlsDreiPlaetze ∧
    geltung (.krankenanstalt true) = .gilt ∧ geltung (.krankenanstalt false) = .krankenanstaltOhnePflegebedarf ∧
    geltung .psychiatrischeAbteilung = .psychiatrischeAbteilungGiltUbG ∧ geltung .rechtsbrecheranstalt = .rechtsbrecheranstalt := by
  decide

/-- Alle Ausgänge von § 3: Seitengitter am Bett, das Aufstehen verhindert, ohne Zustimmung: Freiheitsbeschränkung; alterstypisch bei einem Minderjährigen; Medikament ohne Zweck der Unterbindung; kein physisches Mittel; nicht unterbunden; zugestimmt. -/
theorem begriff_beispiele :
    begriff ⟨.mechanisch, true, false, false⟩ = .freiheitsbeschraenkung ∧
    begriff ⟨.mechanisch, true, true, false⟩ = .alterstypisch ∧
    begriff ⟨.medikamentoes false, true, false, false⟩ = .medikamentoesOhneZweckDerUnterbindung ∧
    begriff ⟨.medikamentoes true, true, false, false⟩ = .freiheitsbeschraenkung ∧
    begriff ⟨.keinPhysischesMittel, true, false, false⟩ = .keinPhysischesMittel ∧
    begriff ⟨.elektronisch, false, false, false⟩ = .nichtUnterbunden ∧
    begriff ⟨.androhung, true, false, true⟩ = .zugestimmt := by
  decide

/-- Alle Ausgänge von § 4. -/
theorem zulaessigkeit_beispiele :
    zulaessigkeit ⟨true, false, true, true, true, false⟩ = .zulaessig ∧
    zulaessigkeit ⟨false, false, true, true, true, false⟩ = .keineKrankheitOderBehinderung ∧
    zulaessigkeit ⟨true, false, false, true, true, false⟩ = .keineErnstlicheGefaehrdung ∧
    zulaessigkeit ⟨true, false, true, false, true, false⟩ = .nichtUnerlaesslichOderGeeignet ∧
    zulaessigkeit ⟨true, false, true, true, false, false⟩ = .unangemessen ∧
    zulaessigkeit ⟨true, false, true, true, true, true⟩ = .anderweitigAbwendbar := by
  decide

/-- Alle Ausgänge der Gesamtbeurteilung. -/
theorem beurteile_beispiele :
    beurteile .psychiatrischeAbteilung ⟨.mechanisch, true, false, false⟩ ⟨true, false, true, true, true, false⟩ =
      .ausserhalbAnwendungsbereich .psychiatrischeAbteilungGiltUbG ∧
    beurteile .altenPflegeheim ⟨.mechanisch, true, false, true⟩ ⟨true, false, true, true, true, false⟩ = .keineFreiheitsbeschraenkung .zugestimmt ∧
    beurteile .altenPflegeheim ⟨.mechanisch, true, false, false⟩ ⟨true, false, true, true, true, false⟩ = .zulaessig ∧
    beurteile .altenPflegeheim ⟨.mechanisch, true, false, false⟩ ⟨true, false, true, true, true, true⟩ = .unzulaessig .anderweitigAbwendbar := by
  decide

/-- Alle Ausgänge der Anordnungsbefugnis, jeweils einmal ja und nein. -/
theorem anordnungsbefugt_beispiele :
    anordnungsbefugt .aerztlichVorbehalten .arzt = true ∧ anordnungsbefugt .aerztlichVorbehalten .gehobenerDienstMitBetrauung = false ∧
    anordnungsbefugt .pflege .gehobenerDienstMitBetrauung = true ∧ anordnungsbefugt .pflege .arzt = false ∧
    anordnungsbefugt .pflege .gehobenerDienstOhneBetrauung = false ∧ anordnungsbefugt .pflege .einrichtungsleiterOhneAusbildung = false ∧
    anordnungsbefugt .pflege .andere = false ∧
    anordnungsbefugt .betreuungBehindertenhilfe .paedagogischeLeitung = true ∧
    anordnungsbefugt .betreuungBehindertenhilfe .vertreterPaedagogischeLeitung = true ∧
    anordnungsbefugt .betreuungBehindertenhilfe .arzt = false := by
  decide

/-- Das ärztliche Dokument: 49 Stunden seit der ersten Vornahme und weiter beschränkt ja, 48 nein; ohne weitere Beschränkung nein. -/
theorem dokument_beispiele :
    aerztlichesDokumentNoetig 49 true = true ∧ aerztlichesDokumentNoetig 48 true = false ∧
    aerztlichesDokumentNoetig 49 false = false := by
  decide

/-- Alle Ausgänge der Dokumentation. -/
theorem dokumentation_beispiele :
    dokumentation ⟨true, true, true, true, true, true⟩ = .vollstaendig ∧
    dokumentation ⟨true, true, true, false, true, true⟩ = .angabeFehlt ∧
    dokumentation ⟨true, true, true, true, true, false⟩ = .anlageFehlt := by
  decide

end AustrianLawLean.HeimAufG.Freiheitsbeschraenkung
