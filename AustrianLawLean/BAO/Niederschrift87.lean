import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Fristen

/-!
# Niederschrift, Aktenvermerk und Akteneinsicht (§§ 87 bis 90b BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung
(Gesetzesnummer `10003940`): § 87 (`NOR40161284`), § 88 (`NOR12043861`), § 89 (`NOR40104647`), § 90 (`NOR40246286`),
§ 90a (`NOR40218800`, bis 31. 12. 2026; `NOR40274632`, ab 2027), § 90b (`NOR40218801`).

Zitate:
* **§ 87 Abs 1 und 2 BAO:** „In den Fällen der unmittelbaren oder sinngemäßen Anwendung des § 85 Abs. 3 ist das Anbringen, soweit nicht in Abgabenvorschriften anderes bestimmt ist, seinem wesentlichen Inhalt nach in einer Niederschrift festzuhalten.“ „Niederschriften sind ferner über die Einvernahme von Auskunftspersonen, Zeugen und Sachverständigen sowie über die Durchführung eines Augenscheines aufzunehmen.“
* **§ 87 Abs 3 BAO:** „Außerdem hat jede von einer Abgabenbehörde aufgenommene Niederschrift zu enthalten: a) Ort, Zeit und Gegenstand der Amtshandlung und, wenn schon frühere, darauf bezügliche Amtshandlungen vorliegen, erforderlichenfalls eine kurze Darstellung des dermaligen Standes der Sache; b) die Benennung der Abgabenbehörde und die Namen des Leiters der Amtshandlung und der sonst mitwirkenden amtlichen Organe, der anwesenden Parteien und ihrer Vertreter sowie der etwa vernommenen Auskunftspersonen, Zeugen und Sachverständigen; c) die eigenhändige Unterschrift des die Amtshandlung leitenden Organs.“
* **§ 87 Abs 4 BAO:** „Jede Niederschrift ist den vernommenen oder sonst beigezogenen Personen vorzulegen und von ihnen durch Beisetzung ihrer eigenhändigen Unterschrift zu bestätigen. Kann eine Person nicht oder nur mittels Handzeichen unterfertigen, hat sie die Unterfertigung verweigert oder sich vor Abschluß der Niederschrift oder des ihre Aussage enthaltenden Teiles der Niederschrift entfernt, so ist unter Angabe des Grundes, aus dem die Unterfertigung nicht erfolgte, die Richtigkeit der schriftlichen Wiedergabe von dem die Amtshandlung leitenden Organ ausdrücklich zu bestätigen.“
* **§ 87 Abs 6 BAO** (Auszug): „Die Behörde kann sich für die Abfassung der Niederschrift eines Schallträgers bedienen oder die Niederschrift in Kurzschrift abfassen, wenn weder von der vernommenen noch von einer sonst beigezogenen Person dagegen Einwand erhoben wird.“ „innerhalb von zwei Wochen ab Zustellung Einwendungen wegen behaupteter Unvollständigkeit oder Unrichtigkeit der Übertragung der Schallträgeraufnahme erheben. Wird eine solche Zustellung beantragt, so darf die Schallträgeraufnahme frühestens einen Monat nach Ablauf der Frist zur Erhebung von Einwendungen gelöscht werden; ansonsten darf sie frühestens einen Monat nach erfolgter Übertragung gelöscht werden.“
* **§ 87 Abs 7 BAO:** „bedürfen nicht der Unterschrift des Leiters der Amtshandlung und der beigezogenen Personen, wenn sichergestellt ist, dass auf andere Weise festgestellt werden kann, dass der Leiter der Amtshandlung den Inhalt der Niederschrift bestätigt hat.“
* **§ 87 Abs 8 BAO:** „Von der gemäß Abs. 1 aufgenommenen Niederschrift ist der Partei, von der gemäß Abs. 2 aufgenommenen Niederschrift der vernommenen Person über Verlangen eine Abschrift auszufolgen.“
* **§ 88 BAO:** „Soweit nicht Einwendungen erhoben wurden, liefert eine gemäß § 87 aufgenommene Niederschrift über den Gegenstand und den Verlauf der betreffenden Amtshandlung Beweis.“
* **§ 89 Abs 1 BAO:** „Amtliche Wahrnehmungen und Mitteilungen, die der Abgabenbehörde telephonisch zugehen, ferner mündliche Belehrungen, Aufforderungen und Anordnungen, über die keine schriftliche Ausfertigung erlassen wird, schließlich Umstände, die nur für den inneren Dienst der Abgabenbehörde in Betracht kommen, sind, wenn nicht anderes bestimmt und kein Anlaß zur Aufnahme einer Niederschrift gegeben ist, erforderlichenfalls in einem Aktenvermerk kurz festzuhalten.“
* **§ 89 Abs 2 BAO:** „Der Inhalt des Aktenvermerkes ist vom Amtsorgan durch Beisetzung von Datum und Unterschrift zu bestätigen. Vom Erfordernis der Unterschrift kann jedoch abgesehen werden, wenn sichergestellt ist, dass das Amtsorgan auf andere Weise festgestellt werden kann.“
* **§ 90 Abs 1 bis 3 BAO:** „Die Abgabenbehörde hat den Parteien die Einsicht und Abschriftnahme der ihre Sache betreffenden Akten oder Aktenteile zu gestatten.“ „Blinden oder hochgradig sehbehinderten Parteien, die nicht durch Vertreter (§§ 80 ff) vertreten sind, ist auf Verlangen der Inhalt von Akten und Aktenteilen durch Verlesung oder nach Maßgabe der vorhandenen technischen Möglichkeiten in sonst geeigneter Weise zur Kenntnis zu bringen.“ „Von der Akteneinsicht ausgenommen sind Beratungsprotokolle, Amtsvorträge, Erledigungsentwürfe und sonstige Schriftstücke (Mitteilungen anderer Behörden Meldungen, Berichte und dergleichen), deren Einsichtnahme eine Schädigung berechtigter Interessen dritter Personen herbeiführen würde.“ „Gegen die Verweigerung der Akteneinsicht ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 90a Abs 2 BAO** (bis 31. 12. 2026): „Dem Vertreter ist die gemäß Abs. 1 eingeräumte Möglichkeit zur Abfrage von personenbezogenen Daten der Partei dann unverzüglich zu verwehren, wenn die erforderliche Vertretungsbefugnis nicht (mehr) vorhanden ist oder Zweifel über deren Inhalt, Umfang oder Bestand aufkommen.“
* **§ 90a Abs 2 BAO** (ab 1. 1. 2027): „Vertretern ist die gemäß Abs. 1 eingeräumte Möglichkeit zur Abfrage von personenbezogenen Daten der Partei zu verwehren, wenn 1. sie nach den für sie geltenden berufsrechtlichen Vorschriften zur elektronischen Akteneinsicht nicht befugt sind, oder 2. die erforderliche Vertretungsbefugnis nicht (mehr) vorhanden ist oder Zweifel über deren Inhalt, Umfang oder Bestand aufgekommen sind.“
* **§ 90b BAO:** „Für Landes- und Gemeindeabgaben gilt Folgendes: Nach Maßgabe der vorhandenen technischen Möglichkeiten kann Akteneinsicht (§ 90) auch im Weg automationsunterstützter Datenverarbeitung gestattet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §90`) am 26. Dezember 2026; bei § 90 wurden die ersten zehn von 97 Treffern gelesen. Zu
§ 88 und § 89 wurde nichts eigens abgefragt.

* VwGH Ro 2017/15/0021 (ECLI:AT:VWGH:2018:RO2017150021.J01): »Wird die Akteneinsicht verweigert, so ist (spätestens) in der Begründung des das Verfahren abschließenden Bescheides nachvollziehbar darzulegen, welche Aktenteile davon betroffen sind und welche Umstände dies im konkreten Fall rechtfertigen«.
* VwGH Ro 2017/15/0021 (ECLI:AT:VWGH:2018:RO2017150021.J03): »Damit kommt es für die Berechtigung des Antrags auf Akteneinsicht auf ein gesondertes abgabenrechtliches Interesse der Partei nicht an«.
* VwGH Ra 2018/13/0006 (ECLI:AT:VWGH:2019:RA2018130006.L00): »Die Partei ist zur Akteneinsicht also nicht aufzufordern, ihr ist die Einsicht in die Akten lediglich zu gestatten«.
* VwGH Ra 2018/13/0062 (ECLI:AT:VWGH:2021:RA2018130062.L06): »Dieser Grundsatz kommt aber dann nicht zum Tragen, wenn ein die Angelegenheit abschließender Bescheid nicht in Betracht kommt.«

## Befunde

* **Wer die Übertragung einer Tonaufnahme beeinspruchen will, muss die Abschrift bis zum Ende der Amtshandlung verlangen und hat dann zwei Wochen ab Zustellung (`bao_einwendungen_frist`).**
* **Gegen die verweigerte Akteneinsicht gibt es kein abgesondertes Rechtsmittel; gibt es aber keinen abschließenden Bescheid,
  muss nach dem VwGH ein eigener Bescheid ergehen (`bao_verweigerte_einsicht`).**

## Annahmen und Lesarten

* Die Ausnahme ‚Schädigung berechtigter Interessen dritter Personen‘ bezieht das Modell nach dem Satzbau nur auf die
  ‚sonstigen Schriftstücke‘; Beratungsprotokolle, Amtsvorträge und Erledigungsentwürfe sind stets ausgenommen. Ein Rechtssatz
  zu dieser Lesart wurde nicht gefunden.
* ‚Frühestens einen Monat nach‘ ist ein bloßer Zeitablauf: Das Ende wird nicht auf einen Werktag verschoben (§ 108 Abs 3 BAO
  betrifft das Ende einer Frist, an die eine Handlung anknüpft). Der erste zulässige Löschtag ist der Tag nach dem Monatsende.

## Nicht modelliert

* Wort-für-Wort-Inhalte der Niederschrift (Abs 3 Satz 1, Abs 5: nicht auslöschen, lesbar lassen, Nachtrag), Abs 6 Satz 2 und
  Abs 6a (Übertragung und Aufbewahrung), § 90a Abs 3 und 4 (Verordnung, keine Gewähr).

@nicht-modelliert p87/abs3/satz1: Maßstab für die Abfassung, Wertung ohne eigene Folge
@nicht-modelliert p87/abs3/satz2: Einleitung der Aufzählung lit a bis c, die gerechnet ist
@nicht-modelliert p87/abs5/satz1: Verbot des Auslöschens, keine Folge im Wortlaut
@nicht-modelliert p87/abs5/satz2: Ordnungsvorschrift („sollen“)
@nicht-modelliert p87/abs5/satz3: Nachtrag zu Einwendungen, ohne eigene Rechtsfolge
@nicht-modelliert p87/abs6/satz2: Übertragungspflicht, nur in Abs 6a unterbrochen
@nicht-modelliert p87/abs6a/satz2: Aufbewahrung auf Datenträger
@nicht-modelliert p90a/abs3/satz1: Verordnungsauftrag (bis 2026)
@nicht-modelliert p90a/abs3/satz2: Ermächtigung zur Übermittlungsstelle (bis 2026)
@nicht-modelliert p90a/abs4: Gewährleistungsausschluss des Bundes

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87, 88, 89, 90, 90a, 90b BAO (Niederschrift, Tonaufnahme, Beweiskraft, Aktenvermerk, Akteneinsicht, Abfrage durch Vertreter) | `bao_einwendungen_frist`, `bao_beweis_ohne_einwendungen`, `bao_ausgenommene_schriftstuecke`, `bao_verweigerte_einsicht`

namespace AustrianLawLean.BAO.Niederschrift87

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.BAO.Fristen (Frist fristEnde rohEnde)

/-! ## Wann eine Niederschrift aufzunehmen ist (§ 87 Abs 1, 2) -/

/-- Wozu etwas aufgenommen wird. -/
inductive Anlass where
  /-- Mündliches Anbringen nach § 85 Abs 3 (unmittelbar oder sinngemäß); `andersBestimmt`: Die Abgabenvorschriften sehen
      anderes vor. -/
  | muendlichesAnbringen (andersBestimmt : Bool)
  | einvernahme
  | augenschein
  | sonstiges
  deriving DecidableEq, Repr

/-- § 87 Abs 1 und 2: Ist eine Niederschrift aufzunehmen? Außerhalb der genannten Anlässe sagt der Paragraf nichts.
    @key 10003940/p87/abs1
    @key 10003940/p87/abs2 -/
def niederschriftPflicht : Anlass → Option Bool
  | .muendlichesAnbringen anders => if anders then none else some true
  | .einvernahme => some true
  | .augenschein => some true
  | .sonstiges => none

/-- Die Pflichtangaben und Unterschriften einer Niederschrift. -/
structure Niederschrift where
  ortZeitGegenstand : Bool
  behoerdeUndNamen : Bool
  unterschriftLeiter : Bool
  /-- Elektronisch erstellt, und die Bestätigung des Leiters ist auf andere Weise feststellbar (Abs 7). -/
  andersBestaetigt : Bool
  deriving DecidableEq, Repr

/-- § 87 Abs 3 lit a bis c und Abs 7 Satz 1: Sind die Pflichtangaben vollständig?
    @key 10003940/p87/abs3/lita
    @key 10003940/p87/abs3/litb
    @key 10003940/p87/abs3/litc
    @key 10003940/p87/abs7/satz1 -/
def niederschriftVollstaendig (n : Niederschrift) : Bool :=
  n.ortZeitGegenstand && n.behoerdeUndNamen && (n.unterschriftLeiter || n.andersBestaetigt)

/-- Wie eine beigezogene Person unterschreibt. -/
inductive Unterfertigung where
  | unterschrieben
  /-- Nicht oder nur mit Handzeichen, Verweigerung oder vorzeitiges Entfernen; `grundAngegeben` und
      `vomLeiterBestaetigt`. -/
  | ohne (grundAngegeben vomLeiterBestaetigt : Bool)
  deriving DecidableEq, Repr

/-- § 87 Abs 4: Ist die Niederschrift gegenüber dieser Person ordnungsgemäß bestätigt?
    @key 10003940/p87/abs4/satz1
    @key 10003940/p87/abs4/satz2 -/
def bestaetigt : Unterfertigung → Bool
  | .unterschrieben => true
  | .ohne g l => g && l

theorem bao_niederschrift_beispiele :
    niederschriftPflicht (.muendlichesAnbringen false) = some true ∧ niederschriftPflicht (.muendlichesAnbringen true) = none ∧
    niederschriftPflicht .einvernahme = some true ∧ niederschriftPflicht .augenschein = some true ∧
    niederschriftPflicht .sonstiges = none ∧
    niederschriftVollstaendig ⟨true, true, true, false⟩ = true ∧ niederschriftVollstaendig ⟨true, true, false, true⟩ = true ∧
    niederschriftVollstaendig ⟨true, true, false, false⟩ = false ∧ niederschriftVollstaendig ⟨false, true, true, true⟩ = false ∧
    niederschriftVollstaendig ⟨true, false, true, true⟩ = false ∧ bestaetigt .unterschrieben = true ∧
    bestaetigt (.ohne true true) = true ∧ bestaetigt (.ohne false true) = false ∧ bestaetigt (.ohne true false) = false := by
  decide

/-! ## Schallträger und Abschriften (§ 87 Abs 6, 6a, 7, 8) -/

/-- § 87 Abs 6 Satz 1: Darf die Behörde einen Schallträger oder Kurzschrift verwenden? Nur ohne Einwand der vernommenen
    oder beigezogenen Personen.
    @key 10003940/p87/abs6/satz1 -/
def aufnahmeZulaessig (einwand : Bool) : Option Bool := if einwand then some false else some true

/-- § 87 Abs 6a Satz 1: Darf die Übertragung in Vollschrift unterbleiben? Wenn niemand bis zum Ende der Amtshandlung dagegen
    Einwand erhoben hat.
    @key 10003940/p87/abs6a/satz1 -/
def uebertragungDarfUnterbleiben (einwandGegenUnterbleiben : Bool) : Bool := !einwandGegenUnterbleiben

/-- § 87 Abs 6 Satz 3, Abs 7 Satz 2: Letzter Tag für Einwendungen: zwei Wochen ab Zustellung der Abschrift. Ohne Antrag auf
    Zustellung bis zum Ende der Amtshandlung gibt es keine solche Frist.
    @key 10003940/p87/abs6/satz3
    @key 10003940/p87/abs7/satz2 -/
def einwendungsFristEnde (k : Kalender) (antragBisEnde : Bool) (zustellung : Datum) : Option Tag :=
  if antragBisEnde then some (fristEnde k (.wochen 2) zustellung) else none

/-- § 87 Abs 6 Satz 4: Erster Tag, an dem die Schallträgeraufnahme gelöscht werden darf: nach Ablauf eines Monats ab Ende der
    Einwendungsfrist (mit Antrag) bzw. ab der Übertragung (ohne). Der Monat ist bloßer Zeitablauf.
    @key 10003940/p87/abs6/satz4 -/
def fruehesterLoeschtag (basis : Tag) : Tag := rohEnde (.monate 1) (Datum.ofTag basis) + 1

/-- § 87 Abs 8: Wer bekommt auf Verlangen eine Abschrift? Bei einem mündlichen Anbringen die Partei, bei Einvernahme die
    vernommene Person. Für andere sagt der Absatz nichts (`none`).
    @key 10003940/p87/abs8 -/
def abschriftBerechtigt (ausAnbringen partei vernommen verlangt : Bool) : Option Bool :=
  if verlangt && (if ausAnbringen then partei else vernommen) then some true else none

/-- **Befund:** Zwei Wochen ab Zustellung, Ende auf dem nächsten Werktag; ohne Antrag keine Frist. Ab dem Fristende
    14 Tage nach dem 4. Dezember 2026 (18. Dezember) darf frühestens am 19. Jänner 2027 gelöscht werden. -/
theorem bao_einwendungen_frist :
    einwendungsFristEnde kalender2026 true ⟨2026, 12, 4⟩ = some (tagNr 2026 12 18) ∧
    einwendungsFristEnde kalender2026 true ⟨2026, 12, 11⟩ = some (tagNr 2026 12 28) ∧
    einwendungsFristEnde kalender2026 false ⟨2026, 12, 4⟩ = none ∧
    fruehesterLoeschtag (tagNr 2026 12 18) = tagNr 2027 1 19 ∧
    fruehesterLoeschtag (tagNr 2026 12 4) = tagNr 2027 1 5 := by
  decide

theorem bao_abschrift_beispiele :
    aufnahmeZulaessig true = some false ∧ aufnahmeZulaessig false = some true ∧
    uebertragungDarfUnterbleiben false = true ∧ uebertragungDarfUnterbleiben true = false ∧
    abschriftBerechtigt true true false true = some true ∧ abschriftBerechtigt true false true true = none ∧
    abschriftBerechtigt false false true true = some true ∧ abschriftBerechtigt false true false true = none ∧
    abschriftBerechtigt true true true false = none := by
  decide

/-! ## Beweiskraft und Aktenvermerk (§§ 88, 89) -/

/-- § 88: Liefert die Niederschrift Beweis? Ohne Einwendungen ja; mit Einwendungen sagt der Satz nichts Weiteres (offen).
    Eine nicht nach § 87 aufgenommene Niederschrift ist nicht geregelt.
    @key 10003940/p88/t1 -/
def liefertBeweis (nachParagraf87 einwendungen : Bool) : Wertung :=
  if !nachParagraf87 then .offen else if einwendungen then .offen else .ja

theorem bao_beweis_ohne_einwendungen :
    liefertBeweis true false = .ja ∧ liefertBeweis true true = .offen ∧ liefertBeweis false false = .offen := by
  decide

/-- § 89 Abs 1: Ist ein Aktenvermerk zu machen? Für telefonische Mitteilungen, mündliche Anordnungen ohne Ausfertigung und
    Internes, wenn nichts anderes bestimmt ist, kein Anlass für eine Niederschrift besteht und es erforderlich ist. Außerhalb
    dieser Voraussetzungen verpflichtet der Absatz nicht; ob ein Vermerk dennoch zu machen ist, bleibt `offen`.
    @key 10003940/p89/abs1 -/
def aktenvermerkPflicht (genannterGegenstand andersBestimmt niederschriftAnlass : Bool) (erforderlich : Wertung) : Wertung :=
  if genannterGegenstand && !andersBestimmt && !niederschriftAnlass && erforderlich == .ja then .ja else .offen

/-- § 89 Abs 2: Ist der Vermerk bestätigt? Datum und Unterschrift; die Unterschrift kann entfallen, wenn das Organ sonst
    feststellbar ist.
    @key 10003940/p89/abs2/satz1
    @key 10003940/p89/abs2/satz2 -/
def vermerkBestaetigt (datum unterschrift organSonstFeststellbar : Bool) : Bool :=
  datum && (unterschrift || organSonstFeststellbar)

theorem bao_aktenvermerk_beispiele :
    aktenvermerkPflicht true false false .ja = .ja ∧ aktenvermerkPflicht false false false .ja = .offen ∧
    aktenvermerkPflicht true true false .ja = .offen ∧ aktenvermerkPflicht true false true .ja = .offen ∧
    aktenvermerkPflicht true false false .offen = .offen ∧ aktenvermerkPflicht true false false .nein = .offen ∧ vermerkBestaetigt true true false = true ∧
    vermerkBestaetigt true false true = true ∧ vermerkBestaetigt true false false = false ∧
    vermerkBestaetigt false true true = false := by
  decide

/-! ## Akteneinsicht (§§ 90, 90a, 90b) -/

/-- Art des Schriftstücks. -/
inductive Schriftstueck where
  | beratungsprotokoll
  | amtsvortrag
  | erledigungsentwurf
  /-- Sonstiges; `schadetDritten`: Die Einsicht würde berechtigte Interessen Dritter schädigen. -/
  | sonstiges (schadetDritten : Wertung)
  deriving DecidableEq, Repr

/-- § 90 Abs 2: Ist das Schriftstück von der Einsicht ausgenommen?
    @key 10003940/p90/abs2 -/
def ausgenommen : Schriftstueck → Wertung
  | .beratungsprotokoll | .amtsvortrag | .erledigungsentwurf => .ja
  | .sonstiges w => w

/-- Wie die Verweigerung der Akteneinsicht bekämpft werden kann. -/
inductive Anfechtung where
  /-- Erst im Rechtsmittel gegen den abschließenden Bescheid. -/
  | nurMitDerErledigung
  /-- Die Behörde hat über die Verweigerung einen anfechtbaren Bescheid zu erlassen. -/
  | eigenerBescheid
  deriving DecidableEq, Repr

/-- § 90 Abs 1 Satz 1: Ist Einsicht und Abschrift zu gestatten? Parteien, in Akten ihrer Sache, soweit nicht ausgenommen.
    Für Nichtparteien und fremde Sachen sagt der Satz nichts (`offen`).
    @key 10003940/p90/abs1/satz1 -/
def einsichtZuGestatten (partei eigeneSache : Bool) (s : Schriftstueck) : Wertung :=
  if partei && eigeneSache then Wertung.nicht (ausgenommen s) else .offen

/-- § 90 Abs 1 Satz 2: Ist der Inhalt vorzulesen oder sonst zugänglich zu machen? Blinde oder hochgradig sehbehinderte
    Parteien ohne Vertreter, auf Verlangen.
    @key 10003940/p90/abs1/satz2 -/
def vorlesePflicht (partei blindOderSehbehindert vertreten verlangt : Bool) : Bool :=
  partei && blindOderSehbehindert && !vertreten && verlangt

/-- § 90 Abs 3 mit VwGH Ra 2018/13/0062: Ist die Verweigerung der Einsicht selbst anfechtbar? Abgesondert nicht. Kommt aber
    kein die Angelegenheit abschließender Bescheid in Betracht, muss über die Verweigerung ein anfechtbarer Bescheid ergehen.
    @key 10003940/p90/abs3 -/
def verweigerungAnfechtbar (abschliessenderBescheidMoeglich : Bool) : Anfechtung :=
  if abschliessenderBescheidMoeglich then .nurMitDerErledigung else .eigenerBescheid

/-- **Befund:** Beratungsprotokolle, Amtsvorträge und Entwürfe sind ausgenommen; bei sonstigen Stücken entscheidet, ob Dritte
    geschädigt würden. -/
theorem bao_ausgenommene_schriftstuecke :
    ausgenommen .beratungsprotokoll = .ja ∧ ausgenommen .amtsvortrag = .ja ∧ ausgenommen .erledigungsentwurf = .ja ∧
    ausgenommen (.sonstiges .nein) = .nein ∧ einsichtZuGestatten true true (.sonstiges .nein) = .ja ∧
    einsichtZuGestatten true true .amtsvortrag = .nein ∧ einsichtZuGestatten true true (.sonstiges .offen) = .offen ∧
    einsichtZuGestatten false true (.sonstiges .nein) = .offen ∧
    einsichtZuGestatten true false (.sonstiges .nein) = .offen := by
  decide

/-- **Befund:** Das Verbot des abgesonderten Rechtsmittels gilt nach dem VwGH nicht, wenn es keinen abschließenden Bescheid
    gibt. -/
theorem bao_verweigerte_einsicht :
    verweigerungAnfechtbar true = .nurMitDerErledigung ∧ verweigerungAnfechtbar false = .eigenerBescheid := by
  decide

theorem bao_vorlesen_beispiele :
    vorlesePflicht true true false true = true ∧ vorlesePflicht true true true true = false ∧
    vorlesePflicht true true false false = false ∧ vorlesePflicht true false false true = false ∧
    vorlesePflicht false true false true = false := by
  decide

/-- Die Fassungen der §§ 90a und 90b. -/
inductive Fassung90a where
  /-- Vor dem 1. Jänner 2020: Die heutigen Regeln galten noch nicht; die älteren sind nicht modelliert. -/
  | vor2020
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-- § 323 Abs 65 BAO: §§ 90a und 90b gelten ab dem 1. Jänner 2020, die neue Fassung des § 90a ab 2027. -/
def fassung90a (tag : Datum) : Fassung90a :=
  if Datum.lt tag ⟨2020, 1, 1⟩ then .vor2020 else if Datum.lt tag ⟨2027, 1, 1⟩ then .bis2026 else .ab2027

/-- § 90a Abs 1: Kann die Behörde die Abfrage über FinanzOnline bzw. Datenübertragung ermöglichen? Bis 2026 nur, soweit durch
    Verordnung zugelassen. Die Behörde „kann“: kein Anspruch (`offen`).
    @key 10003940/p90a/abs1/satz1
    @key 10003940/p90a/abs1/satz2 -/
def abfrageMoeglich (f : Fassung90a) (durchVerordnungZugelassen : Bool) : Wertung :=
  if f == .bis2026 && !durchVerordnungZugelassen then .nein else .offen

/-- § 90a Abs 2 Satz 2: Ist dem Vertreter die Abfrage zu verwehren? Fehlende Vertretungsbefugnis oder Zweifel daran; ab 2027
    auch fehlende berufsrechtliche Befugnis zur elektronischen Akteneinsicht. Vor 2020 `none`.
    @key 10003940/p90a/abs2/satz2 -/
def abfrageVerwehren (f : Fassung90a) (befugnisFehlt zweifel berufsrechtlichUnbefugt : Bool) : Option Bool :=
  match f with
  | .vor2020 => none
  | _ => some (befugnisFehlt || zweifel || (f == .ab2027 && berufsrechtlichUnbefugt))

/-- § 90a Abs 2 Satz 1: Ist die Partei über eine dem Vertreter eingeräumte Abfrage zu verständigen? Ja, trotz einer
    Zustellungsbevollmächtigung. Vor 2020 `none`.
    @key 10003940/p90a/abs2/satz1 -/
def parteiZuVerstaendigen (f : Fassung90a) (abfrageEingeraeumt _zustellungsbevollmaechtigter : Bool) : Option Bool :=
  match f with
  | .vor2020 => none
  | _ => some abfrageEingeraeumt

/-- § 90b: Für Landes- und Gemeindeabgaben kann die Einsicht nach Maßgabe der technischen Möglichkeiten auch
    automationsunterstützt gestattet werden. Ein Anspruch folgt daraus nicht (`offen`); ohne technische Möglichkeit nein. Für
    Bundesabgaben und vor 2020 sagt § 90b nichts (`offen`).
    @key 10003940/p90b/t1 -/
def elektronischeEinsichtLaender (f : Fassung90a) (landesOderGemeindeabgabe technischMoeglich : Bool) : Wertung :=
  if f != .vor2020 && landesOderGemeindeabgabe && !technischMoeglich then .nein else .offen

theorem bao_abfrage_vertreter :
    fassung90a ⟨2019, 12, 31⟩ = .vor2020 ∧ fassung90a ⟨2020, 1, 1⟩ = .bis2026 ∧ fassung90a ⟨2026, 12, 31⟩ = .bis2026 ∧ fassung90a ⟨2027, 1, 1⟩ = .ab2027 ∧
    abfrageMoeglich .bis2026 false = .nein ∧ abfrageMoeglich .bis2026 true = .offen ∧
    abfrageMoeglich .ab2027 false = .offen ∧ abfrageMoeglich .vor2020 false = .offen ∧
    abfrageVerwehren .bis2026 false false true = some false ∧ abfrageVerwehren .ab2027 false false true = some true ∧
    abfrageVerwehren .bis2026 true false false = some true ∧ abfrageVerwehren .bis2026 false true false = some true ∧
    abfrageVerwehren .ab2027 false false false = some false ∧ abfrageVerwehren .vor2020 true true true = none ∧
    parteiZuVerstaendigen .bis2026 true true = some true ∧ parteiZuVerstaendigen .bis2026 true false = some true ∧
    parteiZuVerstaendigen .ab2027 false true = some false ∧ parteiZuVerstaendigen .vor2020 true false = none ∧
    elektronischeEinsichtLaender .bis2026 true true = .offen ∧ elektronischeEinsichtLaender .bis2026 true false = .nein ∧
    elektronischeEinsichtLaender .ab2027 true false = .nein ∧ elektronischeEinsichtLaender .bis2026 false false = .offen ∧
    elektronischeEinsichtLaender .vor2020 true false = .offen := by
  decide

end AustrianLawLean.BAO.Niederschrift87
