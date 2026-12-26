import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beistand der Behörden und Notare, Registerabfragen und Unbedenklichkeitsbescheinigung (§§ 158 bis 160 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 158
(`NOR40254850`), bis 31. Dezember 2026, § 159 (`NOR12043933`), § 160 (`NOR40258393`) seit 1. Jänner 2024.

Ab 1. Jänner 2027 gilt die neue Fassung § 158 (`NOR40279882`); sie fügt Abs 4h an (§ 323 Abs 92 BAO).

Zitate:
* **§ 158 Abs 1 Satz 1 BAO:** „Die Abgabenbehörden sind für Zwecke der Abgabenerhebung berechtigt, mit allen Dienststellen der Körperschaften des öffentlichen Rechtes (soweit sie nicht als gesetzliche Berufsvertretungen tätig sind) und mit der Oesterreichischen Nationalbank (in ihrer Eigenschaft als Überwachungsstelle für die Devisenbewirtschaftung) unmittelbares Einvernehmen durch Ersuchschreiben zu pflegen.“
* **§ 158 Abs 1 Satz 2 BAO:** „Derartigen Ersuchschreiben ist mit möglichster Beschleunigung zu entsprechen oder es sind die entgegenstehenden Hindernisse sogleich bekanntzugeben; erforderlichenfalls ist Akteneinsicht zu gewähren.“
* **§ 158 Abs 2 BAO:** „Die Beantwortung von Ersuchschreiben gemäß Abs. 1 darf mit dem Hinweis auf gesetzliche Verpflichtungen zur Verschwiegenheit nur dann abgelehnt werden, wenn diese Verpflichtungen Abgabenbehörden gegenüber ausdrücklich auferlegt sind.“
* **§ 158 Abs 3 Satz 1 BAO:** „Die Dienststellen der Gebietskörperschaften sind ferner verpflichtet, den Abgabenbehörden jede zur Durchführung der Abgabenerhebung dienliche Hilfe zu leisten.“
* **§ 158 Abs 3 Satz 2 BAO:** „Insbesondere haben die Gerichte Abschriften von abgabenrechtlich bedeutsamen Urteilen, Beschlüssen oder sonstigen Aktenstücken nach näherer Anordnung des Bundesministeriums für Justiz, die im Einvernehmen mit dem Bundesministerium für Finanzen zu treffen ist, den zuständigen Abgabenbehörden zu übermitteln.“
* **§ 158 Abs 4 Satz 1 BAO:** „Für Zwecke der Abgabenerhebung sind die Abgabenbehörden berechtigt, auf automationsunterstütztem Weg Einsicht zu nehmen“
* **§ 158 Abs 4 Z 1 BAO:** „in das automationsunterstützt geführte Grundbuch; die Berechtigung zur Einsicht in das Grundbuch umfasst auch die Einsichtnahme in das Personenverzeichnis des Grundbuchs;“
* **§ 158 Abs 4 Z 2 BAO:** „in das automationsunterstützt geführte Firmenbuch; die Berechtigung zur Einsicht in das Firmenbuch umfasst auch die bundesweite Suche nach im Zusammenhang mit den Rechtsträgern gespeicherten Personen;“
* **§ 158 Abs 4 Z 3 Satz 1 BAO:** „in das zentrale Melderegister.“
* **§ 158 Abs 4 Z 3 Satz 2 BAO:** „Die Berechtigung zur Einsicht in das Zentrale Melderegister umfasst auch Verknüpfungsanfragen im Sinne des § 16a Abs. 3 des Meldegesetzes 1991;“
* **§ 158 Abs 4 Z 4 BAO:** „in das automationsunterstützt geführte Gewerbeinformationssystem Austria – GISA;“
* **§ 158 Abs 4 Z 5 BAO:** „in das automationsunterstützt geführte zentrale Vereinsregister;“
* **§ 158 Abs 4 Z 6 BAO:** „in das automationsunterstützt geführte zentrale Zulassungsregister für Kraftfahrzeuge gemäß § 47 Abs. 4 und § 47 Abs. 4a des Kraftfahrgesetzes 1967 – KFG 1967;“
* **§ 158 Abs 4 Z 7 BAO:** „in die automationsunterstützt geführten KFZ-Genehmigungs- und -Informationsregister der Landesregierungen oder der von den Landesregierungen beauftragten Stellen für Fahrzeuge gemäß §§ 28, 28a, 28b, 29, 31 bis 35 KFG 1967. Die Einsichtnahme in die KFZ-Genehmigungs- und -Informationsregister der Landesregierungen oder der von ihnen beauftragten Stellen umfasst auch eine automationsunterstützte Weitergabe der Bescheiddaten (Name, Adresse, KFZ-Marke, Type, Fahrgestellnummer und Fahrzeugidentifikationsnummer);“
* **§ 158 Abs 4 Z 8 BAO:** „in das automationsunterstützt geführte Unternehmensregister (§ 25 des Bundesstatistikgesetzes 2000);“
* **§ 158 Abs 4 Z 9 BAO:** „in die Transparenzdatenbank im Rahmen einer Transparenzportalabfrage gemäß § 32 Abs. 5 Transparenzdatenbankgesetz 2012, BGBl. I Nr. 99/2012.“
* **§ 158 Abs 4a Satz 1 BAO:** „Der Bundesminister für Inneres ist verpflichtet, dem Bundesminister für Finanzen zum Zweck der Erhebung von Abgaben in geeigneter elektronischer Form aus dem Zentralen Melderegister einmal die Identitätsdaten sowie die personenbezogenen Daten zur Unterkunft aller im Bundesgebiet Angemeldeten und danach periodisch die Änderungen dieser personenbezogenen Daten zu übermitteln.“
* **§ 158 Abs 4a Satz 2 BAO:** „Personenbezogene Daten, die für die Vollziehung der Abgabengesetze nicht mehr benötigt werden, sind im Datenbestand des Bundesministers für Finanzen sofort zu löschen.“
* **§ 158 Abs 4b BAO:** „Das Bundesministerium für Inneres ist verpflichtet, in geeigneter elektronischer Form die im Kraftfahrzeugzentralregister nach Kraftfahrgesetz 1967 gespeicherten Daten über die Zulassung von Kraftfahrzeugen im Bundesgebiet dem Bundesministerium für Finanzen vierteljährlich zum Zwecke der Erhebung von Abgaben zu übermitteln.“
* **§ 158 Abs 4c BAO:** „Der Verband der Versicherungsunternehmen Österreichs ist verpflichtet, in geeigneter elektronischer Form die in der Genehmigungsdatenbank und der Zulassungsevidenzdatenbank nach Kraftfahrgesetz 1967 geführten Daten über die Zulassung von Kraftfahrzeugen im Bundesgebiet dem Bundesministerium für Finanzen zum Zwecke der Erhebung von Abgaben vierteljährlich zu übermitteln.“
* **§ 158 Abs 4d BAO:** „Zum Zweck der Durchführung von Abgaben- oder Monopolverfahren sind die Kriminalpolizei, die Staatsanwaltschaften und die Gerichte ermächtigt, nach der Strafprozeßordnung 1975 – StPO ermittelte personenbezogene Daten, die für solche Verfahren bedeutsam sind, an die Abgabenbehörde zu übermitteln, wenn Grund zur Annahme besteht, dass Abgabenvorschriften oder Monopolvorschriften verletzt worden sind oder sein können.“
* **§ 158 Abs 4e Satz 1 BAO:** „Die Stammzahlenregisterbehörde (§ 7 E-Government-Gesetz) ist verpflichtet, dem Bundesminister für Finanzen zum Zweck der Erhebung von Abgaben über eine elektronische Schnittstelle“
* **§ 158 Abs 4e Z 1 BAO:** „auf dessen Anfrage zu bestimmten, nicht zuordenbaren, bereichsspezifischen Personenkennzeichen Steuern und Abgaben (bPK-SA) die dazugehörigen im Ergänzungsregister gemäß Ergänzungsregisterverordnung 2022 – ERegV 2022, BGBl. I Nr. 241/2022, für natürliche Personen gespeicherten personenbezogenen Daten gemäß § 2 Z 1 lit. a und b ERegV 2022 sowie“
* **§ 158 Abs 4e Z 2 BAO:** „periodisch Änderungen der im Ergänzungsregister für natürliche Personen eingetragenen personenbezogenen Daten gemäß § 2 Z 1 lit. a und b ERegV 2022 (einschließlich der Neuanlage oder Löschung einer Person oder der Übernahme einer Person in das Melderegister gemäß § 16 des Meldegesetzes 1991, BGBl. Nr. 9/1992)“
* **§ 158 Abs 4e Schlussteil Satz 1 BAO:** „zu übermitteln.“
* **§ 158 Abs 4e Schlussteil Satz 2 BAO:** „Der Bundesminister für Finanzen ist zur Eintragung von personenbezogenen Daten gemäß § 2 ERegV 2022 im Ergänzungsregister für natürliche Personen berechtigt.“
* **§ 158 Abs 4f Satz 1 BAO:** „Wird für die Erbringung einer Leistung als Dolmetscher, Übersetzer oder Sachverständiger gegenüber einer Körperschaft öffentlichen Rechts ein Entgelt bezahlt, ist die Buchhaltungsagentur des Bundes, soweit sie für die Zahlungsabwicklung zuständig ist, verpflichtet, dem Bundesminister für Finanzen für Zwecke der Abgabenerhebung folgende Informationen laufend auf elektronischem Weg zu übermitteln:“
* **§ 158 Abs 4f Z 1 BAO:** „Vor- und Familienname, Firma oder sonstige Bezeichnung des Zahlungsempfängers,“
* **§ 158 Abs 4f Z 2 BAO:** „bei einer natürlichen Person das Geburtsdatum des Zahlungsempfängers,“
* **§ 158 Abs 4f Z 3 BAO:** „Wohnsitz oder Sitz des Zahlungsempfängers,“
* **§ 158 Abs 4f Z 4 BAO:** „die Umsatzsteuer-Identifikationsnummer des Zahlungsempfängers, sofern sie der Buchhaltungsagentur des Bundes bekannt ist,“
* **§ 158 Abs 4f Z 5 BAO:** „die Abgabenkontonummer des Zahlungsempfängers, sofern sie der Buchhaltungsagentur des Bundes bekannt ist,“
* **§ 158 Abs 4f Z 6 BAO:** „der ausbezahlte Betrag,“
* **§ 158 Abs 4f Z 7 BAO:** „die Umsatzsteuer, sofern sie auf der Rechnung ausgewiesen ist,“
* **§ 158 Abs 4f Z 8 BAO:** „das Datum der Zahlungsanweisung und“
* **§ 158 Abs 4f Z 9 BAO:** „das Datum der der Zahlung zugrunde liegenden Verrechnungsunterlage.“
* **§ 158 Abs 4f Schlussteil BAO:** „Die Buchhaltungsagentur des Bundes hat dem Bundesminister für Finanzen auf dessen Anforderung für Zwecke der Abgabenerhebung auch die den Auszahlungen zu Grunde liegenden Verrechnungsunterlagen auf elektronischem Weg zur Verfügung zu stellen.“
* **§ 158 Abs 4g Satz 1 BAO:** „Die Abgabenbehörden des Bundes sind berechtigt, automationsunterstützt in die Daten der Finanzstrafbehörden Einsicht zu nehmen und diese zu verarbeiten für Zwecke der“
* **§ 158 Abs 4g Z 1 BAO:** „Vorbereitung und Kontrolle von Buchungen auf Abgabenkonten;“
* **§ 158 Abs 4g Z 2 BAO:** „Vorbereitung und Durchführung von Nachschauen und Außenprüfungen nach § 99 Abs. 2 FinStrG;“
* **§ 158 Abs 4g Z 3 BAO:** „Beurteilung von Vorfragen;“
* **§ 158 Abs 4g Z 4 BAO:** „Einhebung, Sicherung und Einbringung von Abgaben und von nach dem FinStrG festgesetzten Geldstrafen, Wertersätzen, Kosten des Strafverfahrens sowie Zwangs- und Ordnungsstrafen;“
* **§ 158 Abs 4g Z 5 BAO:** „Vorbereitung der Geltendmachung einer Haftung.“
* **§ 158 Abs 4h Satz 1 BAO** (`NOR40279882`, ab 1. Jänner 2027): „Der Bundesminister für Justiz ist verpflichtet, spätestens am ersten Werktag nach der Grundbuchseintragung dem Bundesminister für Finanzen zum Zweck der Erhebung von Abgaben einschließlich des automationsunterstützten Risikomanagements über eine elektronische Schnittstelle Änderungen von Grundbuchseintragungen im Sinn des § 80 Abs. 5 Z 1 BewG 1955 oder von Pfandrechten, vorbehaltenen Pfandrechten oder Wohnungseigentum in strukturierter Form mitzuteilen.“
* **§ 158 Abs 5 BAO:** „Die Vorschriften zum Schutz des Brief-, Post- und Fernmeldegeheimnisses bleiben unberührt.“
* **§ 159 Satz 1 BAO:** „§ 158 Abs. 1 gilt auch für Ersuchschreiben an Notare, soweit sich das Ersuchen auf die Tätigkeit der Notare im Rahmen ihres gesetzlichen Wirkungskreises als Gerichtskommissäre oder auf Notariatsakte mit Ausnahme der noch nicht kundgemachten letztwilligen Anordnungen bezieht.“
* **§ 159 Satz 2 BAO:** „Die Beantwortung solcher Ersuchschreiben darf nicht mit dem Hinweis auf gesetzliche Verpflichtungen zur Verschwiegenheit abgelehnt werden.“
* **§ 160 Abs 1 Satz 1 BAO:** „Eintragungen in das Grundbuch, denen Rechtsvorgänge über den Erwerb von Grundstücken zugrunde liegen, mit Ausnahme von Vormerkungen sowie von Eintragungen gemäß § 13, 15 und 16 des Liegenschaftsteilungsgesetzes, dürfen erst dann vorgenommen werden, wenn eine Bescheinigung des Finanzamtes vorliegt, dass der Eintragung hinsichtlich der Grunderwerbsteuer sowie der Stiftungseingangssteuer Bedenken nicht entgegenstehen.“
* **§ 160 Abs 1 Satz 2 BAO:** „Solche Eintragungen dürfen auch vorgenommen werden, wenn eine Erklärung gemäß § 12 des Grunderwerbsteuergesetzes 1987 oder § 3 Abs. 4 des Stiftungseingangssteuergesetzes vorliegt.“
* **§ 160 Abs 3 BAO:** „Löschungen von Aktiengesellschaften, Gesellschaften mit beschränkter Haftung, Flexiblen Kapitalgesellschaften, Erwerbs- und Wirtschaftsgenossenschaften und Privatstiftungen dürfen im Firmenbuch erst vorgenommen werden, wenn eine Bescheinigung des für die Erhebung der Körperschaftsteuer zuständigen Finanzamtes vorliegt, daß der Löschung steuerliche Bedenken nicht entgegenstehen.“
* **§ 160 Abs 4 Satz 1 BAO:** „Das Finanzamt hat die Bescheinigung gemäß Abs. 1 oder 3 zu erteilen, wenn die maßgebenden Abgaben entrichtet worden sind, wenn Sicherheit geleistet oder wenn Abgabenfreiheit gegeben ist.“
* **§ 160 Abs 4 Satz 2 BAO:** „Es kann die Bescheinigung auch in anderen Fällen erteilen, wenn die Abgabenforderung nicht gefährdet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 26. Dezember 2026, jeweils `ris.py judikatur "BAO §…" --gericht …`, nur Rechtssätze: § 158 VwGH (2 Treffer,
beide ohne Bezug zu den Regeln hier), § 160 VwGH (15 Treffer, zehn gelesen) und OGH/OLG/LG (11 Treffer, ausgewählte
gelesen). § 159 nicht abgefragt, Entscheidungstexte nicht durchsucht.
* **VwGH 89/16/0211** (ECLI:AT:VWGH:1990:1989160211.X02): »kein Bescheid, sondern eine bloße, der Rechtskraft nicht fähige Mitteilung an das Grundbuchsgericht« (zur Unbedenklichkeitsbescheinigung).
* **VwGH 93/16/0031** (ECLI:AT:VWGH:1995:1993160031.X01): »Stellt die Abgabenbehörde zunächst eine Unbedenklichkeitsbescheinigung aus, so ist sie dennoch berechtigt, nachträglich Grunderwerbsteuer vorzuschreiben«.
* **OGH RS0122483** (6 Ob 146/06y, ECLI:AT:OGH0002:2007:RS0122483): »Die Löschung der in ihrem Heimatstaat rechtlich nicht mehr bestehenden ausländischen Gesellschaft setzt nicht das Vorliegen der Unbedenklichkeitsbescheinigung nach §160 Abs 3 BAO voraus.«
* **OGH RS0130134** (6 Ob 230/14p, ECLI:AT:OGH0002:2015:RS0130134): »diesem Antrag ist zwingend eine Unbedenklichkeitsbescheinigung des zuständigen Finanzamtes beizulegen« (Löschung der Privatstiftung).
* **OGH RS0119024** (5 Ob 281/03i, ECLI:AT:OGH0002:2004:RS0119024): »Bei Identität des Rechtsträgers kommt ein Erwerbsvorgang nicht zustande.« — ob ein Erwerb zugrunde liegt, ist Eingabe.
* **OGH RS0004542** (ECLI:AT:OGH0002:1977:RS0004542): »Dem Antrag auf Einverleibung des Eigentumsrechtes an einer Liegenschaft nach §350 EO kann nur dann stattgegeben werden, wenn eine Unbedenklichkeitsbescheinigung des Finanzamtes vorgelegt wird.«

## Befunde

* **Eintragungen über den Erwerb von Grundstücken brauchen die Bescheinigung oder eine Erklärung der
  Selbstberechnung, Löschungen von Kapitalgesellschaften, Genossenschaften und Privatstiftungen die Bescheinigung
  (`bao_grundbuch160_grenzfaelle`, `bao_firmenbuch160_grenzfaelle`).**
* **Sind die Abgaben entrichtet, besichert oder ist Abgabenfreiheit gegeben, muss das Finanzamt bescheinigen; sonst kann es,
  wenn die Forderung nicht gefährdet ist (`bao_bescheinigung160_grenzfaelle`).**

## Annahmen

* Welche Gesellschaft der § 160 Abs 3 nennt, folgt der Rechtsform; für die Europäische Gesellschaft, die der Text nicht
  nennt, sagt das Modell nichts. Die Flexible Kapitalgesellschaft gibt es erst ab 2024; davor ist die Frage nicht
  gestellt.
* ‚Werktag‘ im Abs 4h kann den Samstag einschließen oder nicht; führen die Lesarten zu Verschiedenem, sagt das Modell
  offen.

## Nicht modelliert

* Protokollierung von Abfragen: § 158 selbst nennt keine. Die Übermittlungen der Abs 4a bis 4f sind nicht erfasst.

@nicht-modelliert p160/abs1/satz3: Nur die Anmerkung, dass Abs 2 aufgehoben ist.

@nicht-modelliert p158/abs1/satz2: ‚mit möglichster Beschleunigung‘ und ‚erforderlichenfalls‘ sind Maßstäbe ohne Frist.

@nicht-modelliert p158/abs3: Abstrakte Hilfepflicht; die Übermittlung der Urteile und Beschlüsse hängt an Anordnungen der Justiz.

@nicht-modelliert p158/abs5: Vorbehalt des Brief-, Post- und Fernmeldegeheimnisses.

@nicht-modelliert p158/abs4a, p158/abs4b, p158/abs4c, p158/abs4d, p158/abs4e, p158/abs4f: Übermittlungspflichten anderer Stellen an das Finanzministerium und Ermächtigungen zur Übermittlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 158 bis 160 BAO | `bao_grundbuch160_grenzfaelle`, `bao_firmenbuch160_grenzfaelle`, `bao_bescheinigung160_grenzfaelle`, `bao_notar159_grenzfaelle`

namespace AustrianLawLean.BAO.Beistand158

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr werktagMoSa werktagMoFr)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ersuchschreiben (§§ 158, 159) -/

/-- § 158 Abs 2: Darf die Antwort mit Hinweis auf eine gesetzliche Verschwiegenheit abgelehnt werden? Nur dann, wenn die
    Verpflichtung gegenüber Abgabenbehörden ausdrücklich auferlegt ist. Das ist eine notwendige Bedingung: Ohne sie nein,
    mit ihr sagt der Satz nicht, dass die Ablehnung schon begründet ist (offen).
    @key p158/abs1/satz1
    @key p158/abs2 -/
def bao_ablehnung158 (ausdruecklichGegenueberAbgabenbehoerden : Bool) : Wertung :=
  if ausdruecklichGegenueberAbgabenbehoerden then .offen else .nein

theorem bao_ablehnung158_beispiele : bao_ablehnung158 true = .offen ∧ bao_ablehnung158 false = .nein := by decide

/-- Art des Ersuchens an einen Notar. -/
inductive NotarSache where
  | gerichtskommissaer
  | notariatsakt
  /-- Notariatsakt einer noch nicht kundgemachten letztwilligen Anordnung. -/
  | nichtKundgemachteLetztwillige
  | sonstiges
  deriving DecidableEq, Repr

/-- § 159: Gilt § 158 Abs 1 auch für Ersuchschreiben an Notare, ohne Ablehnung wegen Verschwiegenheit?
    @key p159/t1/satz1
    @key p159/t1/satz2 -/
def bao_notarpflicht159 : NotarSache → Bool
  | .gerichtskommissaer | .notariatsakt => true
  | .nichtKundgemachteLetztwillige | .sonstiges => false

theorem bao_notar159_grenzfaelle :
    bao_notarpflicht159 .gerichtskommissaer = true ∧ bao_notarpflicht159 .notariatsakt = true ∧
    bao_notarpflicht159 .nichtKundgemachteLetztwillige = false ∧ bao_notarpflicht159 .sonstiges = false := by decide

/-! ## Registereinsicht (§ 158 Abs 4) -/

/-- Register in Abs 4. -/
inductive Register where
  | grundbuch | firmenbuch | melderegister | gisa | vereinsregister | zulassungsregister | kfzGenehmigung
  | unternehmensregister | transparenzdatenbank
  /-- Ein anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 158 Abs 4: Dürfen Abgabenbehörden für Zwecke der Abgabenerhebung automationsunterstützt Einsicht nehmen? Die
    Transparenzdatenbank nur im Rahmen der Transparenzportalabfrage. `none`: Abs 4 gibt diese Einsicht nicht; andere
    Vorschriften bleiben offen.
    @key p158/abs4/satz1
    @key p158/abs4/z1
    @key p158/abs4/z2
    @key p158/abs4/z3/satz1
    @key p158/abs4/z3/satz2
    @key p158/abs4/z4
    @key p158/abs4/z5
    @key p158/abs4/z6
    @key p158/abs4/z7
    @key p158/abs4/z8
    @key p158/abs4/z9 -/
def bao_einsicht158 (abgabenerhebung : Bool) (r : Register) (transparenzportalabfrage : Bool) : Option Bool :=
  if abgabenerhebung && r != .anderes && (r != .transparenzdatenbank || transparenzportalabfrage) then some true
  else none

theorem bao_register158_beispiele :
    bao_einsicht158 true .grundbuch false = some true ∧ bao_einsicht158 true .firmenbuch false = some true ∧
    bao_einsicht158 true .melderegister false = some true ∧ bao_einsicht158 true .gisa false = some true ∧
    bao_einsicht158 true .vereinsregister false = some true ∧
    bao_einsicht158 true .zulassungsregister false = some true ∧
    bao_einsicht158 true .kfzGenehmigung false = some true ∧
    bao_einsicht158 true .unternehmensregister false = some true ∧
    bao_einsicht158 true .transparenzdatenbank false = none ∧
    bao_einsicht158 true .transparenzdatenbank true = some true ∧ bao_einsicht158 false .grundbuch false = none ∧
    bao_einsicht158 true .anderes false = none := by decide

/-- Zwecke der Einsicht in Daten der Finanzstrafbehörden (§ 158 Abs 4g Z 1 bis 5). -/
inductive Zweck4g where
  | buchungen | nachschauUndAussenpruefung99 | vorfragen | einhebungSicherungEinbringung | haftung
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 158 Abs 4g: Dürfen Abgabenbehörden des Bundes die Daten der Finanzstrafbehörden einsehen und verarbeiten?
    `none`: Abs 4g gibt diese Einsicht nicht.
    @key p158/abs4g/satz1
    @key p158/abs4g/z1
    @key p158/abs4g/z2
    @key p158/abs4g/z3
    @key p158/abs4g/z4
    @key p158/abs4g/z5 -/
def bao_einsichtFinanzstrafdaten (bundesbehoerde : Bool) (zweck : Zweck4g) : Option Bool :=
  if bundesbehoerde && zweck != .anderer then some true else none

theorem bao_finanzstrafdaten_beispiele :
    bao_einsichtFinanzstrafdaten true .buchungen = some true ∧
    bao_einsichtFinanzstrafdaten true .nachschauUndAussenpruefung99 = some true ∧
    bao_einsichtFinanzstrafdaten true .vorfragen = some true ∧
    bao_einsichtFinanzstrafdaten true .einhebungSicherungEinbringung = some true ∧
    bao_einsichtFinanzstrafdaten true .haftung = some true ∧ bao_einsichtFinanzstrafdaten true .anderer = none ∧
    bao_einsichtFinanzstrafdaten false .buchungen = none := by decide

/-! ## Abs 4h: Meldung der Grundbuchseintragung ab 2027 -/

/-- Erster Tag der neuen Fassung. -/
def bao_ab2027 : Tag := tagNr 2027 1 1

/-- Erster Werktag nach dem Tag der Eintragung. -/
def bao_naechsterWerktag (k : Kalender) (werktag : Kalender → Tag → Bool) (eintragung : Tag) : Tag :=
  ((List.range 20).map (fun i => eintragung + 1 + i) |>.find? (werktag k)).getD (eintragung + 21)

/-- Art der Änderung im Grundbuch (§ 158 Abs 4h). -/
inductive Aenderung4h where
  /-- Änderung von Grundbuchseintragungen im Sinn des § 80 Abs 5 Z 1 BewG 1955. -/
  | eintragungBewG
  | pfandrecht | vorbehaltenesPfandrecht | wohnungseigentum
  /-- Eine andere Änderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 158 Abs 4h Satz 1: Wurde rechtzeitig übermittelt? Spätestens am ersten Werktag nach der Grundbuchseintragung.
    `none`: keine Pflicht nach Satz 1 (vor 2027 oder andere Änderung; weitere kann eine Verordnung vorsehen). Die Lesarten ‚Werktag ist auch Samstag‘ und ‚nur Montag bis Freitag‘ werden
    verglichen. -/
def bao_meldung158_4h (k : Kalender) (aenderung : Aenderung4h) (eintragung uebermittelt : Tag) : Option Wertung :=
  if eintragung < bao_ab2027 || aenderung == .sonstige then none
  else
    let sa := decide (uebermittelt ≤ bao_naechsterWerktag k werktagMoSa eintragung)
    let fr := decide (uebermittelt ≤ bao_naechsterWerktag k werktagMoFr eintragung)
    some (if sa == fr then Wertung.ofBool sa else .offen)

/-- Eintragung Freitag, 8. Jänner 2027: Samstag, 9. Jänner, oder Montag, 11. Jänner. -/
theorem bao_meldung158_grenzfaelle :
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2027 1 8) (tagNr 2027 1 9) = some .ja ∧
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2027 1 8) (tagNr 2027 1 11) = some .offen ∧
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2027 1 8) (tagNr 2027 1 12) = some .nein ∧
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2027 1 11) (tagNr 2027 1 12) = some .ja ∧
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2026 12 30) (tagNr 2027 1 8) = none ∧
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2026 12 31) (tagNr 2027 1 8) = none ∧
    bao_meldung158_4h kalender2026 .pfandrecht (tagNr 2027 1 1) (tagNr 2027 1 2) = some .ja ∧
    bao_meldung158_4h kalender2026 .eintragungBewG (tagNr 2027 1 11) (tagNr 2027 1 12) = some .ja ∧
    bao_meldung158_4h kalender2026 .wohnungseigentum (tagNr 2027 1 11) (tagNr 2027 1 14) = some .nein ∧
    bao_meldung158_4h kalender2026 .vorbehaltenesPfandrecht (tagNr 2027 1 11) (tagNr 2027 1 14) = some .nein ∧
    bao_meldung158_4h kalender2026 .sonstige (tagNr 2027 1 11) (tagNr 2027 1 14) = none := by decide

/-! ## Unbedenklichkeit (§ 160) -/

/-- Eine Eintragung in das Grundbuch. -/
structure Grundbuchseintrag where
  /-- Ihr liegt ein Erwerb von Grundstücken zugrunde. -/
  erwerbVonGrundstuecken : Bool
  /-- Vormerkung oder Eintragung nach § 13, 15 oder 16 LiegTeilG. -/
  ausgenommen : Bool
  /-- Bescheinigung nach Abs 1 liegt vor. -/
  bescheinigung : Bool
  /-- Erklärung nach § 12 GrEStG oder § 3 Abs 4 StiftEG liegt vor. -/
  selbstberechnungsErklaerung : Bool
  deriving Repr

/-- § 160 Abs 1: Darf die Eintragung vorgenommen werden?
    @key p160/abs1/satz1
    @key p160/abs1/satz2 -/
def bao_eintragung160 (e : Grundbuchseintrag) : Bool :=
  !e.erwerbVonGrundstuecken || e.ausgenommen || e.bescheinigung || e.selbstberechnungsErklaerung

/-- Muster: Kauf ohne Nachweise. -/
def bao_eintragMuster : Grundbuchseintrag :=
  { erwerbVonGrundstuecken := true, ausgenommen := false, bescheinigung := false, selbstberechnungsErklaerung := false }

theorem bao_grundbuch160_grenzfaelle :
    bao_eintragung160 bao_eintragMuster = false ∧
    bao_eintragung160 { bao_eintragMuster with bescheinigung := true } = true ∧
    bao_eintragung160 { bao_eintragMuster with selbstberechnungsErklaerung := true } = true ∧
    bao_eintragung160 { bao_eintragMuster with ausgenommen := true } = true ∧
    bao_eintragung160 { bao_eintragMuster with erwerbVonGrundstuecken := false } = true := by decide

/-- Rechtsträger, der gelöscht werden soll. -/
inductive Rechtstraeger where
  | ag | gmbh | flexco | genossenschaft | privatstiftung
  /-- Europäische Gesellschaft oder Genossenschaft: in Abs 3 nicht genannt. -/
  | europaeisch
  /-- Ausländische Gesellschaft, die in ihrem Heimatstaat rechtlich nicht mehr besteht (OGH RS0122483). -/
  | auslaendischErloschen
  /-- Etwa OG, KG oder Einzelunternehmer. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ab diesem Tag steht die Flexible Kapitalgesellschaft in Abs 3 (§ 323 Abs 81). -/
def bao_flexcoAb : Tag := tagNr 2024 1 1

/-- § 160 Abs 3: Sperrt die fehlende Bescheinigung des Finanzamtes die Löschung im Firmenbuch? `some false` heißt nur:
    Abs 3 hindert nicht. `none`: Frage nicht geregelt (Europäische Gesellschaft) oder unmöglich (Flexible
    Kapitalgesellschaft vor 2024).
    @key p160/abs3 -/
def bao_loeschungGesperrt160 (tag : Tag) (r : Rechtstraeger) (bescheinigungKst : Bool) : Option Bool :=
  match r with
  | .ag | .gmbh | .genossenschaft | .privatstiftung => some (!bescheinigungKst)
  | .flexco => if tag < bao_flexcoAb then none else some (!bescheinigungKst)
  | .anderer | .auslaendischErloschen => some false
  | .europaeisch => none

theorem bao_firmenbuch160_grenzfaelle :
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .ag false = some true ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .gmbh false = some true ∧
    bao_loeschungGesperrt160 (tagNr 2024 1 1) .flexco false = some true ∧
    bao_loeschungGesperrt160 (tagNr 2023 12 31) .flexco false = none ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .genossenschaft false = some true ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .privatstiftung false = some true ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .gmbh true = some false ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .anderer false = some false ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .auslaendischErloschen false = some false ∧
    bao_loeschungGesperrt160 (tagNr 2027 1 1) .europaeisch false = none := by decide

/-- Wie das Finanzamt bei der Bescheinigung steht. -/
inductive Erteilung where
  | mussErteilen | kannErteilen | darfNicht | offen
  deriving DecidableEq, Repr

/-- § 160 Abs 4: Muss die Bescheinigung erteilt werden? Bei Entrichtung, Sicherheit oder Abgabenfreiheit; sonst kann sie
    erteilt werden, wenn die Forderung nicht gefährdet ist.
    @key p160/abs4/satz1
    @key p160/abs4/satz2 -/
def bao_erteilung160 (entrichtet sicherheit abgabenfrei : Bool) (nichtGefaehrdet : Wertung) : Erteilung :=
  if entrichtet || sicherheit || abgabenfrei then .mussErteilen
  else match nichtGefaehrdet with
    | .ja => .kannErteilen
    | .nein => .darfNicht
    | .offen => .offen

theorem bao_bescheinigung160_grenzfaelle :
    bao_erteilung160 true false false .nein = .mussErteilen ∧ bao_erteilung160 false true false .nein = .mussErteilen ∧
    bao_erteilung160 false false true .offen = .mussErteilen ∧ bao_erteilung160 false false false .ja = .kannErteilen ∧
    bao_erteilung160 false false false .nein = .darfNicht ∧ bao_erteilung160 false false false .offen = .offen := by decide

end AustrianLawLean.BAO.Beistand158
