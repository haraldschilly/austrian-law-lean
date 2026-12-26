import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ermittlungsverfahren, Auskunftsbescheid und Risikobewertung (§§ 113 bis 119 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`):
§ 113 (`NOR12043886`), § 114 (`NOR40202626`), § 115 (`NOR40196812`), § 116 (`NOR12043889`), § 118 (`NOR40254848`; ab 2027
`NOR40274640`, nur der Verweis in Abs 11 lit b ändert sich), § 118a (`NOR40143749`), § 118b (`NOR40271082`),
§ 119 (`NOR12043892`). § 117 hat keinen Text. Den Beitrag nach § 118 Abs 10 und 11 rechnet `BAO.Verwaltungskostenbeitrag`.

Zitate:
* **§ 113 BAO:** „Die Abgabenbehörden haben den Parteien, die nicht durch berufsmäßige Parteienvertreter vertreten sind, auf Verlangen die zur Vornahme ihrer Verfahrenshandlungen nötigen Anleitungen zu geben und sie über die mit ihren Handlungen oder Unterlassungen unmittelbar verbundenen Rechtsfolgen zu belehren; diese Anleitungen und Belehrungen können auch mündlich erteilt werden, worüber erforderlichenfalls ein Aktenvermerk aufzunehmen ist.“
* **§ 114 Abs 3 und 4 BAO:** „Diese Erfassung beeinträchtigt nicht die Beweiskraft, wenn sichergestellt ist, dass die so erfassten Unterlagen nachträglich nicht unbemerkbar verändert werden können.“ „soweit dies nach dem Grundsatz der Verhältnismäßigkeit zur Erfüllung ihrer Aufgaben geeignet, erforderlich und angemessen ist.“
* **§ 115 Abs 1 und 4 BAO:** „Diese Verpflichtung wird durch eine erhöhte Mitwirkungspflicht des Abgabepflichtigen, wie beispielsweise bei Auslandssachverhalten, eingeschränkt.“ „Solange die Abgabenbehörde nicht entschieden hat, hat sie auch die nach Ablauf einer Frist vorgebrachten Angaben über tatsächliche oder rechtliche Verhältnisse zu prüfen und zu würdigen.“
* **§ 116 BAO:** „Sofern die Abgabenvorschriften nicht anderes bestimmen, sind die Abgabenbehörden berechtigt, im Ermittlungsverfahren auftauchende Vorfragen, die als Hauptfragen von anderen Verwaltungsbehörden oder von den Gerichten zu entscheiden wären, nach der über die maßgebenden Verhältnisse gewonnenen eigenen Anschauung zu beurteilen (§§ 21 und 22) und diese Beurteilung ihrem Bescheid zugrunde zu legen.“ „Eine Bindung besteht nur insoweit, als in dem gerichtlichen Verfahren, in dem die Entscheidung ergangen ist, bei der Ermittlung des Sachverhaltes von Amts wegen vorzugehen war.“
* **§ 118 Abs 1, 7 bis 9 BAO** (Auszug): „wenn daran in Hinblick auf die erheblichen abgabenrechtlichen Auswirkungen ein besonderes Interesse besteht.“ „wenn der verwirklichte Sachverhalt von jenem, der dem Auskunftsbescheid zugrunde gelegt worden ist, nicht oder nur unwesentlich abweicht.“ „Der Rechtsanspruch (Abs. 7) erlischt insoweit, als sich in Folge der Aufhebung oder Änderung der dem Auskunftsbescheid zugrunde gelegten Abgabenvorschriften die abgabenrechtliche Beurteilung ändert.“ „Die abgabenrechtliche Beurteilung (Abs. 6 lit. b) ist nicht bindend, soweit sie sich zum Nachteil der Partei als nicht richtig erweist.“
* **§ 118a Abs 2 BAO:** „Der Verwaltungskostenbeitrag (§ 118 Abs. 10) beträgt 1 000 Euro. Im Fall des § 118 Abs. 11 beträgt der Verwaltungskostenbeitrag 200 Euro.“
* **§ 118b Abs 3 BAO:** „Über keinen im Antrag angeführten Unternehmer darf in den fünf Jahren vor der Antragstellung wegen eines in den letzten sieben Jahren vor der Antragstellung vorsätzlich oder grob fahrlässig begangenen Finanzvergehens rechtskräftig eine Strafe oder Verbandsgeldbuße verhängt worden sein.“
* **§ 119 Abs 1 BAO:** „Die Offenlegung muß vollständig und wahrheitsgemäß erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §115`, `BAO §116`, `BAO §119`) am 26. Dezember 2026; gelesen wurden jeweils die
ersten zehn Treffer (von 1786, 228 und 683). Zu §§ 113, 114, 118a und 118b wurde nichts eigens abgefragt; zu § 118 steht die
Abfrage in `BAO.Verwaltungskostenbeitrag`.

* VwGH Ra 2025/13/0107 (ECLI:AT:VWGH:2026:RA2025130107.L02): »Nicht nur die Abgabenbehörde, sondern auch das Bundesfinanzgericht unterliegt der amtswegigen Ermittlungspflicht«.
* VwGH Ra 2023/13/0185 (ECLI:AT:VWGH:2026:RA2023130185.L02): »Gemäß § 116 Abs. 2 BAO besteht keine Bindung der Abgabenbehörden an eine gerichtliche Entscheidung im Zivilprozess«.
* VwGH Ra 2025/16/0029 (ECLI:AT:VWGH:2026:RA2025160029.L01): »In Abgabenverfahren besteht - schon wegen der anders gearteten Beweisregeln - weder eine Bindung an ein freisprechendes Strafurteil noch an einen Einstellungsbeschluss«.
* VwGH Ro 2024/15/0005 (ECLI:AT:VWGH:2026:RO2024150005.J03): »besteht keine Bindung an diese Tatsachenfeststellungen«, wenn es im Strafverfahren darauf nicht entscheidend ankommt.
* VwGH Ra 2024/15/0078 (18. Dezember 2025, L04): »Eine Bindungswirkung iSd § 116 BAO kann nur der Spruch eines Bescheides entfalten.« und »Zudem beziehen sich die Bescheidwirkungen grundsätzlich nur auf die Parteien des Verfahrens.«
* VwGH Ra 2024/15/0065 (ECLI:AT:VWGH:2026:RA2024150065.L01): »Durch das bloße "Anbieten" der Einschau in ein umfassendes Dokumentenmanagementsystem wird der Aufforderung zur Vorlage von Belegen und damit der Nachweispflicht nicht nachgekommen«.

## Befunde

* **Ein Auskunftsbescheid bindet nur, wenn der verwirklichte Sachverhalt höchstens unwesentlich abweicht; zum Nachteil der Partei bindet eine unrichtige Beurteilung nicht (`bao_auskunft_bindung`).**
* **Ein Zivilurteil bindet die Abgabenbehörde nur, soweit das Gericht den Sachverhalt von Amts wegen ermitteln musste (`bao_vorfrage_bindung`).**
* **Eine Vorstrafe schließt die multilaterale Risikobewertung nur aus, wenn Strafe und Tat innerhalb der fünf und sieben Jahre liegen (`bao_risikobewertung_vorstrafe`).**

## Annahmen und Lesarten

* Ob ein besonderes Interesse besteht und ob eine Abweichung unwesentlich ist, sind Wertungen.
* `bindet` und `bindung` sagen, wie weit eine Entscheidung bindet, und setzen voraus, dass die Person, um die es geht, Partei ist: Eine
  Bindung entfaltet nur der Spruch, und grundsätzlich nur gegenüber den Parteien (VwGH Ra 2024/15/0078).
* §§ 118 Abs 2 und 5a gelten erst ab 2019 (Z 4 ab 2020, Abs 5a ab 1. Juli 2019; § 323 Abs 56, 58, 59 BAO); für frühere Zeiten
  antworten `themaZulaessig` und `zieltag` mit `none`.
* Die Zielfrist für den Auskunftsbescheid (‚tunlichst innerhalb von zwei Monaten‘) rechnet das Modell nach § 108 als Datum; eine
  Folge ihrer Überschreitung nennt der Text nicht.
* Die Fristen der §§ 118b Abs 3 rechnet das Modell mit gleichem Monat und Tag, fünf und sieben Jahre zurück; ‚in den fünf Jahren
  vor der Antragstellung‘ schließt den Tag vor genau fünf Jahren ein. Am 29. Februar ist diese Rechnung eine Näherung.

## Nicht modelliert

@nicht-modelliert p114/abs1/satz1: Aufsichts- und Gleichbehandlungsauftrag an die Behörde ohne eigene Rechtsfolge
@nicht-modelliert p114/abs1/satz2: Erhebungs- und Sammelauftrag ohne eigene Rechtsfolge
@nicht-modelliert p114/abs2/satz1: Erlaubnis, ein Dokumentationsregister anzulegen
@nicht-modelliert p114/abs2/satz2: Mindestinhalt des Registers
@nicht-modelliert p114/abs3/satz1: Erlaubnis zur automationsunterstützten Erfassung
@nicht-modelliert p115/abs1/satz1: Ermittlungspflicht; ihre Einschränkung ist modelliert
@nicht-modelliert p115/abs2: Parteiengehör als Auftrag, ohne eigene Rechtsfolge im Wortlaut
@nicht-modelliert p115/abs3: Würdigung auch zugunsten, ohne eigene Rechtsfolge im Wortlaut
@nicht-modelliert p118/abs4/s1: elektronische Einbringung nur bei inländischer Steuernummer, siehe `elektronischEinzubringen`
@nicht-modelliert p118/abs5/satz2: Auswahl unter mehreren zuständigen Finanzämtern nach der ersten Kenntnis (Tatsache)
@nicht-modelliert p118b/abs2/satz3: Inhalt des Antrags (Unternehmer, Steuerverwaltungen, Risiken), ohne eigene Rechtsfolge
@nicht-modelliert p118b/abs2/satz6: Kenntnisnahme der Datenverarbeitung, siehe Abs 6
@nicht-modelliert p118b/abs2/satz7: Verordnungsermächtigung
@nicht-modelliert p118b/abs4/satz1: Ermessensprüfung der Eignung
@nicht-modelliert p118b/abs4/z1: Prüfkriterium (Kooperationsbereitschaft)
@nicht-modelliert p118b/abs4/z2: Prüfkriterium (wirtschaftliche Bedeutung)
@nicht-modelliert p118b/abs4/z3: Prüfkriterium (Steuerkontrollsystem)
@nicht-modelliert p118b/abs4/z4: Prüfkriterium (§ 153c Abs 2 Z 2 und 3)
@nicht-modelliert p118b/abs4/z5: Prüfkriterium (Kapazitäten)
@nicht-modelliert p118b/abs4/z6: Prüfkriterium (teilnahmebereite Verwaltungen)
@nicht-modelliert p118b/abs5/satz1: Information des obersten Unternehmers, ohne eigene Rechtsfolge
@nicht-modelliert p118b/abs6/satz1: Kriterien der Abs 3 und 4 bei der Entscheidung (Ermessen)
@nicht-modelliert p118b/abs7/satz3: zusätzlicher einheitlicher Bericht (Ermessen)
@nicht-modelliert p118b/abs7/satz4: Sprache der Berichte
@nicht-modelliert p119/abs2: Aufzählung der Mittel der Offenlegung, ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113, 114, 115, 116, 118, 118a, 118b, 119 BAO (Belehrung, Ermittlung, Vorfragen, Auskunftsbescheid, Forschungsbestätigung, multilaterale Risikobewertung, Offenlegung) | `bao_auskunft_bindung`, `bao_vorfrage_bindung`, `bao_risikobewertung_vorstrafe`, `bao_belehrung_beispiele`

namespace AustrianLawLean.BAO.Ermittlung113

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.BAO.Fristen (fristEnde)

/-! ## Belehrung, Ermittlung und Offenlegung (§§ 113 bis 115, 119) -/

/-- § 113: Muss die Behörde anleiten und belehren? Wenn die Partei nicht berufsmäßig vertreten ist und es verlangt.
    @key 10003940/p113/t1 -/
def belehrungsPflicht (berufsmaessigVertreten verlangt : Bool) : Bool := !berufsmaessigVertreten && verlangt

theorem bao_belehrung_beispiele :
    belehrungsPflicht false true = true ∧ belehrungsPflicht true true = false ∧ belehrungsPflicht false false = false := by
  decide

/-- § 114 Abs 3 Satz 2: Bleibt die Beweiskraft erhalten? Wenn die erfassten Unterlagen nicht unbemerkbar verändert werden
    können; sonst sagt der Satz nichts.
    @key 10003940/p114/abs3/satz2 -/
def beweiskraftBleibt (nichtUnbemerkbarVeraenderbar : Bool) : Option Bool :=
  if nichtUnbemerkbarVeraenderbar then some true else none

/-- § 114 Abs 4: Dürfen Daten für Risikomanagement verarbeitet werden? Geeignet, erforderlich und angemessen.
    @key 10003940/p114/abs4 -/
def datenverarbeitungZulaessig (geeignet erforderlich angemessen : Wertung) : Wertung :=
  Wertung.und geeignet (Wertung.und erforderlich angemessen)

/-- Umfang der Ermittlungspflicht. -/
inductive Umfang where
  | voll
  /-- Eingeschränkt durch eine erhöhte Mitwirkungspflicht. -/
  | eingeschraenkt
  deriving DecidableEq, Repr

/-- § 115 Abs 1 Satz 2: Wie weit reicht die Ermittlungspflicht? Bei erhöhter Mitwirkungspflicht (etwa Auslandssachverhalte)
    eingeschränkt.
    @key 10003940/p115/abs1/satz2 -/
def ermittlungsumfang (erhoehteMitwirkungspflicht : Bool) : Umfang :=
  if erhoehteMitwirkungspflicht then .eingeschraenkt else .voll

/-- § 115 Abs 4: Sind nach Fristablauf vorgebrachte Angaben noch zu prüfen? Ja, solange nicht entschieden ist; danach sagt der
    Absatz nichts.
    @key 10003940/p115/abs4 -/
def spaeteAngabenZuPruefen (entschieden : Bool) : Option Bool := if entschieden then none else some true

/-- § 119 Abs 1: Ist die Offenlegung erfüllt? Alle bedeutsamen Umstände vollständig und wahrheitsgemäß.
    @key 10003940/p119/abs1/satz1
    @key 10003940/p119/abs1/satz2 -/
def offenlegungErfuellt (vollstaendig wahrheitsgemaess : Bool) : Bool := vollstaendig && wahrheitsgemaess

theorem bao_ermittlung_beispiele :
    beweiskraftBleibt true = some true ∧ beweiskraftBleibt false = none ∧
    datenverarbeitungZulaessig .ja .ja .ja = .ja ∧ datenverarbeitungZulaessig .nein .ja .ja = .nein ∧
    datenverarbeitungZulaessig .ja .nein .ja = .nein ∧ datenverarbeitungZulaessig .ja .ja .offen = .offen ∧
    ermittlungsumfang false = .voll ∧ ermittlungsumfang true = .eingeschraenkt ∧ spaeteAngabenZuPruefen false = some true ∧
    spaeteAngabenZuPruefen true = none ∧ offenlegungErfuellt true true = true ∧ offenlegungErfuellt false true = false ∧
    offenlegungErfuellt true false = false := by
  decide

/-! ## Vorfragen (§ 116) -/

/-- § 116 Abs 1: Darf die Behörde die Vorfrage selbst beurteilen? Ja, soweit die Abgabenvorschriften nichts anderes bestimmen.
    @key 10003940/p116/abs1 -/
def vorfrageSelbstBeurteilen (anderesBestimmt : Bool) : Bool := !anderesBestimmt

/-- § 116 Abs 2: Bindet ein Urteil über eine privatrechtliche Vorfrage? Nur, soweit das Gericht den Sachverhalt von Amts wegen
    ermitteln musste. Zu anderen Entscheidungen sagt der Absatz nichts.
    @key 10003940/p116/abs2/satz1
    @key 10003940/p116/abs2/satz2 -/
def bindet (privatrechtlicheVorfrage amtswegigZuErmitteln : Bool) : Option Bool :=
  if privatrechtlicheVorfrage then some amtswegigZuErmitteln else none

/-- **Befund (§ 116 Abs 2):** Ohne amtswegige Ermittlung im Zivilprozess keine Bindung. -/
theorem bao_vorfrage_bindung :
    bindet true true = some true ∧ bindet true false = some false ∧ bindet false true = none ∧
    vorfrageSelbstBeurteilen false = true ∧ vorfrageSelbstBeurteilen true = false := by
  decide

/-! ## Auskunftsbescheid: Antrag (§ 118 Abs 1 bis 6) -/

/-- Die Gegenstände des § 118 Abs 2. -/
inductive Thema where
  | umgruendung
  | unternehmensgruppe
  | internationalesSteuerrecht
  | umsatzsteuer
  | missbrauch
  | anderes
  deriving DecidableEq, Repr

/-- § 118 Abs 2: Kann die Rechtsfrage Gegenstand eines Auskunftsbescheids sein?
    @key 10003940/p118/abs2/satz1
    @key 10003940/p118/abs2/z1
    @key 10003940/p118/abs2/z2
    @key 10003940/p118/abs2/z3
    @key 10003940/p118/abs2/z4
    @key 10003940/p118/abs2/z5
    `tag`: Tag der Antragstellung. Die Ziffern 1 bis 3 und 5 gelten ab 1. Jänner 2019, Ziffer 4 (Umsatzsteuer) ab 1. Jänner 2020;
    vor 2019 sagt das Modell nichts (`none`). -/
def themaZulaessig (tag : Datum) (t : Thema) : Option Bool :=
  if Datum.lt tag ⟨2019, 1, 1⟩ then none
  else some <| match t with
    | .anderes => false
    | .umsatzsteuer => !Datum.lt tag ⟨2020, 1, 1⟩
    | _ => true

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  | abgabepflichtiger
  /-- Personenvereinigung ohne Rechtspersönlichkeit, für Feststellungen. -/
  | personenvereinigung
  /-- Person mit Interesse, weil die juristische Person oder Personenvereinigung, die den Sachverhalt verwirklichen soll, noch
      nicht existiert. -/
  | interessierter (nochNichtExistent : Bool) (berechtigtesInteresse : Wertung)
  deriving DecidableEq, Repr

/-- § 118 Abs 3: Ist der Antragsteller befugt?
    @key 10003940/p118/abs3/satz1
    @key 10003940/p118/abs3/lita
    @key 10003940/p118/abs3/litb
    @key 10003940/p118/abs3/litc -/
def antragsbefugt : Antragsteller → Wertung
  | .abgabepflichtiger | .personenvereinigung => .ja
  | .interessierter n i => Wertung.und (Wertung.ofBool n) i

/-- Was der Antrag nach § 118 Abs 4 enthalten muss. -/
structure Antrag where
  sachverhalt : Bool
  besonderesInteresseDargelegt : Bool
  rechtsproblem : Bool
  rechtsfragen : Bool
  rechtsansicht : Bool
  beitragsangaben : Bool
  deriving DecidableEq, Repr

/-- § 118 Abs 4: Ist der Antrag vollständig?
    @key 10003940/p118/abs4/satz1
    @key 10003940/p118/abs4/lita
    @key 10003940/p118/abs4/litb
    @key 10003940/p118/abs4/litc
    @key 10003940/p118/abs4/litd
    @key 10003940/p118/abs4/lite
    @key 10003940/p118/abs4/litf -/
def antragVollstaendig (a : Antrag) : Bool :=
  a.sachverhalt && a.besonderesInteresseDargelegt && a.rechtsproblem && a.rechtsfragen && a.rechtsansicht && a.beitragsangaben

/-- § 118 Abs 4 Schlussteil: Ist elektronisch in FinanzOnline einzubringen? Wenn eine inländische Steuernummer besteht. -/
def elektronischEinzubringen (inlaendischeSteuernummer : Bool) : Option Bool :=
  if inlaendischeSteuernummer then some true else none

/-- § 118 Abs 1: Ist über die Rechtsfrage mit Auskunftsbescheid abzusprechen? Schriftlicher Antrag eines Befugten, noch nicht
    verwirklichter Sachverhalt, zulässiges Thema und besonderes Interesse.
    @key 10003940/p118/abs1 -/
def auskunftZuErteilen (tag : Datum) (schriftlich nochNichtVerwirklicht : Bool) (t : Thema) (wer : Antragsteller)
    (besonderesInteresse : Wertung) : Wertung :=
  let thema : Wertung := match themaZulaessig tag t with | some b => Wertung.ofBool b | none => .offen
  Wertung.und (Wertung.ofBool (schriftlich && nochNichtVerwirklicht))
    (Wertung.und thema (Wertung.und (antragsbefugt wer) besonderesInteresse))

/-- Welches Finanzamt zuständig ist. -/
inductive Amt where
  | erhebendesOderFeststellendes
  | voraussichtlich
  deriving DecidableEq, Repr

/-- § 118 Abs 5 Satz 1: Zuständig ist das Finanzamt der Abgabe oder des Feststellungsbescheids, mangels eines solchen das, das bei
    Verwirklichung voraussichtlich zuständig wäre.
    @key 10003940/p118/abs5/satz1 -/
def zustaendiges (erhebendesVorhanden : Bool) : Amt := if erhebendesVorhanden then .erhebendesOderFeststellendes else .voraussichtlich

/-- § 118 Abs 5a: Zieltag für den Auskunftsbescheid, zwei Monate nach der Antragstellung (§ 108).
    Vor dem 1. Juli 2019 gibt es die Regel nicht (`none`).
    @key 10003940/p118/abs5a -/
def zieltag (k : Kalender) (antrag : Datum) : Option Tag :=
  if Datum.lt antrag ⟨2019, 7, 1⟩ then none else some (fristEnde k (.monate 2) antrag)

/-- Der Inhalt eines Auskunftsbescheids nach Abs 6. -/
structure Auskunftsbescheid where
  sachverhalt : Bool
  beurteilung : Bool
  vorschriften : Bool
  abgabenUndZeitraeume : Bool
  berichtspflichten : Bool
  deriving DecidableEq, Repr

/-- § 118 Abs 6: Hat der Auskunftsbescheid alles Nötige?
    @key 10003940/p118/abs6/satz1
    @key 10003940/p118/abs6/lita
    @key 10003940/p118/abs6/litb
    @key 10003940/p118/abs6/litc
    @key 10003940/p118/abs6/litd
    @key 10003940/p118/abs6/lite -/
def bescheidVollstaendig (b : Auskunftsbescheid) : Bool :=
  b.sachverhalt && b.beurteilung && b.vorschriften && b.abgabenUndZeitraeume && b.berichtspflichten

theorem bao_auskunft_antrag_beispiele :
    let t : Datum := ⟨2026, 12, 26⟩
    themaZulaessig t .umgruendung = some true ∧ themaZulaessig t .unternehmensgruppe = some true ∧
    themaZulaessig t .internationalesSteuerrecht = some true ∧ themaZulaessig t .umsatzsteuer = some true ∧
    themaZulaessig t .missbrauch = some true ∧ themaZulaessig t .anderes = some false ∧
    themaZulaessig ⟨2018, 12, 31⟩ .umgruendung = none ∧ themaZulaessig ⟨2019, 1, 1⟩ .umgruendung = some true ∧
    themaZulaessig ⟨2019, 12, 31⟩ .umsatzsteuer = some false ∧ themaZulaessig ⟨2020, 1, 1⟩ .umsatzsteuer = some true ∧
    antragsbefugt .abgabepflichtiger = .ja ∧ antragsbefugt .personenvereinigung = .ja ∧
    antragsbefugt (.interessierter true .ja) = .ja ∧ antragsbefugt (.interessierter false .ja) = .nein ∧
    antragVollstaendig ⟨true, true, true, true, true, true⟩ = true ∧ antragVollstaendig ⟨true, false, true, true, true, true⟩ = false ∧
    antragVollstaendig ⟨true, true, true, true, false, true⟩ = false ∧ elektronischEinzubringen true = some true ∧
    elektronischEinzubringen false = none ∧
    auskunftZuErteilen t true true .umsatzsteuer .abgabepflichtiger .ja = .ja ∧
    auskunftZuErteilen t false true .umsatzsteuer .abgabepflichtiger .ja = .nein ∧
    auskunftZuErteilen t true false .umsatzsteuer .abgabepflichtiger .ja = .nein ∧
    auskunftZuErteilen t true true .anderes .abgabepflichtiger .ja = .nein ∧
    auskunftZuErteilen t true true .umsatzsteuer .abgabepflichtiger .offen = .offen ∧
    auskunftZuErteilen ⟨2018, 12, 31⟩ true true .umgruendung .abgabepflichtiger .ja = .offen ∧
    zustaendiges true = .erhebendesOderFeststellendes ∧ zustaendiges false = .voraussichtlich ∧
    zieltag kalender2026 ⟨2026, 3, 2⟩ = some (tagNr 2026 5 4) ∧ zieltag kalender2026 ⟨2019, 6, 30⟩ = none ∧ (zieltag kalender2026 ⟨2019, 7, 1⟩).isSome = true ∧
    bescheidVollstaendig ⟨true, true, true, true, true⟩ = true ∧ bescheidVollstaendig ⟨true, true, true, true, false⟩ = false := by
  decide

/-! ## Bindung, Erlöschen, Änderung (§ 118 Abs 7 bis 9) -/

/-- Wie weit der verwirklichte vom zugrunde gelegten Sachverhalt abweicht. -/
inductive Abweichung where
  | keine
  | unwesentlich
  | wesentlich
  deriving DecidableEq, Repr

/-- § 118 Abs 7 Satz 1, Abs 8: Besteht der Anspruch auf die Beurteilung? Sachverhalt höchstens unwesentlich abweichend; die
    Vorschriften haben die Beurteilung nicht geändert; eine zum Nachteil unrichtige Beurteilung bindet nicht.
    @key 10003940/p118/abs7/satz1
    @key 10003940/p118/abs8/satz1
    @key 10003940/p118/abs8/satz2 -/
def bindung (a : Abweichung) (vorschriftenAendernBeurteilung zumNachteilUnrichtig : Bool) : Bool :=
  a != .wesentlich && !vorschriftenAendernBeurteilung && !zumNachteilUnrichtig

/-- **Befund:** Nur wesentliche Abweichung, geänderte Vorschrift oder nachteilige Unrichtigkeit lösen die Bindung. -/
theorem bao_auskunft_bindung :
    bindung .keine false false = true ∧ bindung .unwesentlich false false = true ∧ bindung .wesentlich false false = false ∧
    bindung .keine true false = false ∧ bindung .keine false true = false := by
  decide

/-- Wer sich auf die Bindung berufen kann. -/
inductive Berechtigter where
  /-- Antragsteller oder Gesamtrechtsnachfolger, `wer` den Antrag gestellt hat (§ 118 Abs 3). -/
  | antragsteller (wer : Antragsteller)
  /-- Gesellschafter einer Personenvereinigung ohne Rechtspersönlichkeit; `bescheidAnVereinigung`: Der Auskunftsbescheid erging an
      die Vereinigung. -/
  | gesellschafter (bescheidAnVereinigung : Bool)
  /-- Die neue juristische Person oder Personenvereinigung; `wer` hat den Antrag gestellt, `beginn` ihrer rechtlichen Existenz und
      Tag des Antrags `antrag`. -/
  | neuerRechtstraeger (wer : Antragsteller) (beginn antrag : Datum)
  deriving DecidableEq, Repr

/-- § 118 Abs 7 Satz 2 lit a bis c: Besteht für diese Person der Anspruch? Antragsteller nur nach Abs 3 lit a und b; Gesellschafter nur
    bei einem Bescheid an die Vereinigung; der neue Rechtsträger, wenn er ihn binnen einem Monat ab Beginn seiner Existenz beantragt
    und der Antrag von einer Person nach Abs 3 lit c stammt.
    @key 10003940/p118/abs7/satz2
    @key 10003940/p118/abs7/lita
    @key 10003940/p118/abs7/litb
    @key 10003940/p118/abs7/litc -/
def anspruchFuer (k : Kalender) : Berechtigter → Bool
  | .antragsteller (.interessierter _ _) => false
  | .antragsteller _ => true
  | .gesellschafter an => an
  | .neuerRechtstraeger (.interessierter _ _) b a => decide (a.toTag ≤ fristEnde k (.monate 1) b)
  | .neuerRechtstraeger _ _ _ => false

/-- Womit eine rückwirkende Änderung des Auskunftsbescheids einhergehen kann. -/
inductive Weg where
  | beschwerdevorentscheidung
  | beschluss
  | erkenntnis
  | antragDerPartei
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- § 118 Abs 9: Darf der unrichtige Bescheid mit rückwirkender Kraft geändert werden? Über Rechtsmittel oder Parteiantrag
    ohne Weiteres, sonst nur bei lit a bis d (`qualifiziert`).
    @key 10003940/p118/abs9/satz1
    @key 10003940/p118/abs9/satz2
    @key 10003940/p118/abs9/lita
    @key 10003940/p118/abs9/litb
    @key 10003940/p118/abs9/litc
    @key 10003940/p118/abs9/litd -/
def rueckwirkendZulaessig (unrichtig : Bool) (w : Weg) (berichtigungMoeglich offensichtlich abgeleitet strafbareTat : Bool) : Bool :=
  unrichtig &&
    (w == .beschwerdevorentscheidung || w == .beschluss || w == .erkenntnis || w == .antragDerPartei ||
      berichtigungMoeglich || offensichtlich || abgeleitet || strafbareTat)

theorem bao_auskunft_aenderung_beispiele :
    anspruchFuer kalender2026 (.antragsteller .abgabepflichtiger) = true ∧
    anspruchFuer kalender2026 (.antragsteller .personenvereinigung) = true ∧
    anspruchFuer kalender2026 (.antragsteller (.interessierter true .ja)) = false ∧
    anspruchFuer kalender2026 (.gesellschafter true) = true ∧ anspruchFuer kalender2026 (.gesellschafter false) = false ∧
    anspruchFuer kalender2026 (.neuerRechtstraeger (.interessierter true .ja) ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩) = true ∧
    anspruchFuer kalender2026 (.neuerRechtstraeger (.interessierter true .ja) ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩) = false ∧
    anspruchFuer kalender2026 (.neuerRechtstraeger .abgabepflichtiger ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩) = false ∧
    rueckwirkendZulaessig false .erkenntnis true true true true = false ∧
    rueckwirkendZulaessig true .erkenntnis false false false false = true ∧
    rueckwirkendZulaessig true .beschwerdevorentscheidung false false false false = true ∧
    rueckwirkendZulaessig true .beschluss false false false false = true ∧
    rueckwirkendZulaessig true .antragDerPartei false false false false = true ∧
    rueckwirkendZulaessig true .vonAmtsWegen false false false false = false ∧
    rueckwirkendZulaessig true .vonAmtsWegen true false false false = true ∧
    rueckwirkendZulaessig true .vonAmtsWegen false true false false = true ∧
    rueckwirkendZulaessig true .vonAmtsWegen false false true false = true ∧
    rueckwirkendZulaessig true .vonAmtsWegen false false false true = true := by
  decide

/-! ## Forschungsbestätigung (§ 118a) -/

/-- § 118a Abs 1: Gilt § 118 sinngemäß? Wenn nach dem Antrag ein Gutachten der FFG angefordert und dem Finanzamt übermittelt
    wird.
    @key 10003940/p118a/abs1/satz1
    @key 10003940/p118a/abs1/satz2 -/
def forschungsbestaetigung (gutachtenNachAntrag uebermittelt : Bool) : Bool := gutachtenNachAntrag && uebermittelt

/-- § 118a Abs 2: Der Beitrag in Cent; in den Fällen des § 118 Abs 11 200 Euro.
    @key 10003940/p118a/abs2/satz1
    @key 10003940/p118a/abs2/satz2 -/
def forschungsBeitrag (fallAbs11 : Bool) : Nat := if fallAbs11 then 20000 else 100000

theorem bao_forschung_beispiele :
    forschungsbestaetigung true true = true ∧ forschungsbestaetigung false true = false ∧
    forschungsbestaetigung true false = false ∧ forschungsBeitrag false = 100000 ∧ forschungsBeitrag true = 20000 := by
  decide

/-! ## Multilaterale Risikobewertung (§ 118b) -/

/-- In welcher Rolle das Finanzamt für Großbetriebe teilnimmt. -/
inductive Rolle where
  | leitend
  | mitwirkend
  deriving DecidableEq, Repr

/-- § 118b Abs 1: Wodurch kommt die Teilnahme zustande? Leitend auf Antrag eines Unternehmers mit Sitz in Österreich,
    mitwirkend auf Einladung der leitenden ausländischen Verwaltung.
    @key 10003940/p118b/abs1/satz1
    @key 10003940/p118b/abs1/satz2
    @key 10003940/p118b/abs1/satz3 -/
def teilnahmeAusgeloest (r : Rolle) (antragInlaendischerUnternehmer einladung : Bool) : Bool :=
  match r with
  | .leitend => antragInlaendischerUnternehmer
  | .mitwirkend => einladung

/-- § 118b Abs 2 Satz 1, 2, 4: Wer muss den Antrag stellen? Bei mehreren Abgabepflichtigen der oberste inländische Unternehmer,
    bestätigt von allen gesetzlichen Vertretern.
    @key 10003940/p118b/abs2/satz1
    @key 10003940/p118b/abs2/satz2
    @key 10003940/p118b/abs2/satz4 -/
def antragOrdnungsgemaess (mehrere vomObersten alleBestaetigt : Bool) : Bool :=
  if mehrere then vomObersten && alleBestaetigt else true

/-- § 118b Abs 2 Satz 5: Antragszeitpunkt ist die letzte Bestätigung.
    @key 10003940/p118b/abs2/satz5 -/
def antragszeitpunkt (bestaetigungen : List Tag) : Option Tag :=
  match bestaetigungen with
  | [] => none
  | t :: rest => some (rest.foldl Nat.max t)

/-- § 118b Abs 3 Satz 2: Schließt die Vorstrafe aus? Strafe höchstens fünf Jahre und Tat höchstens sieben Jahre vor der
    Antragstellung, bei Vorsatz oder grober Fahrlässigkeit.
    @key 10003940/p118b/abs3/satz2 -/
def vorstrafeSchadet (antrag strafe tat : Datum) (vorsatzOderGrob : Bool) : Bool :=
  vorsatzOderGrob && decide ((⟨antrag.jahr - 5, antrag.monat, antrag.tag⟩ : Datum).toTag ≤ strafe.toTag) &&
    decide ((⟨antrag.jahr - 7, antrag.monat, antrag.tag⟩ : Datum).toTag ≤ tat.toTag)

/-- **Befund:** Die Grenztage nach beiden Seiten. -/
theorem bao_risikobewertung_vorstrafe :
    vorstrafeSchadet ⟨2026, 3, 2⟩ ⟨2021, 3, 2⟩ ⟨2019, 3, 2⟩ true = true ∧
    vorstrafeSchadet ⟨2026, 3, 2⟩ ⟨2021, 3, 1⟩ ⟨2019, 3, 2⟩ true = false ∧
    vorstrafeSchadet ⟨2026, 3, 2⟩ ⟨2021, 3, 2⟩ ⟨2019, 3, 1⟩ true = false ∧
    vorstrafeSchadet ⟨2026, 3, 2⟩ ⟨2024, 1, 5⟩ ⟨2023, 1, 5⟩ false = false := by
  decide

/-- § 118b Abs 3 Satz 1: Sind die Voraussetzungen erfüllt? Alle Unternehmer in einem länderbezogenen Bericht des
    zweitvorangegangenen Wirtschaftsjahres und keine schädliche Vorstrafe.
    @key 10003940/p118b/abs3/satz1 -/
def antragsberechtigt (alleImBericht vorstrafe : Bool) : Bool := alleImBericht && !vorstrafe

/-- Schicksal des Antrags nach der Prüfung. -/
inductive Ausgang where
  | weiterfuehren
  /-- Keine Zustimmung in der Frist: gilt als zurückgenommen. -/
  | zurueckgenommen
  | abgewiesen
  | offen
  deriving DecidableEq, Repr

/-- § 118b Abs 5 Satz 2 und 3: Was wird aus dem Antrag? Fehlen die Voraussetzungen, Abweisung; sonst ohne Zustimmung in der
    Frist zurückgenommen.
    @key 10003940/p118b/abs5/satz2
    @key 10003940/p118b/abs5/satz3 -/
def ausgang (voraussetzungen : Wertung) (zugestimmtInFrist : Bool) : Ausgang :=
  match voraussetzungen with
  | .nein => .abgewiesen
  | .offen => .offen
  | .ja => if zugestimmtInFrist then .weiterfuehren else .zurueckgenommen

/-- § 118b Abs 6 Satz 2: Ist die Teilnahme als mitwirkende Verwaltung möglich? Ohne Kenntnisnahme aller Unternehmer nein; sonst
    entscheidet die Behörde (Abs 6 Satz 1).
    @key 10003940/p118b/abs6/satz2 -/
def mitwirkungAusgeschlossen (alleZurKenntnisGenommen : Bool) : Option Bool :=
  if alleZurKenntnisGenommen then none else some true

/-- Die Einstufung im Risikobewertungsbericht. -/
inductive Einstufung where
  | gering
  | nichtGering
  | nichtBewertbar
  deriving DecidableEq, Repr

/-- Der Bericht nach Abs 7. -/
structure Bericht where
  beteiligte : Bool
  risiken : Bool
  zeitraeume : Bool
  einstufung : Option Einstufung
  bedeutungGering : Bool
  anAlleUebermittelt : Bool
  antragstellerInformiert : Bool
  deriving DecidableEq, Repr

/-- § 118b Abs 7: Ist der Abschluss ordnungsgemäß? Bericht mit den fünf Angaben, an alle betroffenen inländischen Unternehmer
    übermittelt, Antragsteller informiert.
    @key 10003940/p118b/abs7/satz1
    @key 10003940/p118b/abs7/satz2
    @key 10003940/p118b/abs7/z1
    @key 10003940/p118b/abs7/z2
    @key 10003940/p118b/abs7/z3
    @key 10003940/p118b/abs7/z4
    @key 10003940/p118b/abs7/z5 -/
def abschlussOrdnungsgemaess (b : Bericht) : Bool :=
  b.beteiligte && b.risiken && b.zeitraeume && b.einstufung.isSome && b.bedeutungGering && b.anAlleUebermittelt &&
    b.antragstellerInformiert

/-- § 118b Abs 8: Kann die Behörde das Verfahren noch wiederaufnehmen (§ 303), und bleibt die Selbstanzeige strafbefreiend? Die
    Offenlegung in der Risikobewertung ändert an beidem nichts.
    @key 10003940/p118b/abs8 -/
def wiederaufnahmeUndSelbstanzeigeMoeglich (_offengelegtInBewertung : Bool) (sonstMoeglich : Bool) : Bool := sonstMoeglich

theorem bao_risikobewertung_beispiele :
    teilnahmeAusgeloest .leitend true false = true ∧ teilnahmeAusgeloest .leitend false true = false ∧
    teilnahmeAusgeloest .mitwirkend false true = true ∧ teilnahmeAusgeloest .mitwirkend true false = false ∧
    antragOrdnungsgemaess false false false = true ∧ antragOrdnungsgemaess true true true = true ∧
    antragOrdnungsgemaess true false true = false ∧ antragOrdnungsgemaess true true false = false ∧
    antragszeitpunkt [5, 9, 7] = some 9 ∧ antragszeitpunkt [] = none ∧ antragsberechtigt true false = true ∧
    antragsberechtigt false false = false ∧ antragsberechtigt true true = false ∧ ausgang .ja true = .weiterfuehren ∧
    ausgang .ja false = .zurueckgenommen ∧ ausgang .nein true = .abgewiesen ∧ ausgang .offen true = .offen ∧
    mitwirkungAusgeschlossen true = none ∧ mitwirkungAusgeschlossen false = some true ∧
    abschlussOrdnungsgemaess ⟨true, true, true, some .gering, true, true, true⟩ = true ∧
    abschlussOrdnungsgemaess ⟨true, true, true, none, true, true, true⟩ = false ∧
    abschlussOrdnungsgemaess ⟨true, true, true, some .nichtBewertbar, true, false, true⟩ = false ∧
    wiederaufnahmeUndSelbstanzeigeMoeglich true true = true ∧ wiederaufnahmeUndSelbstanzeigeMoeglich true false = false ∧
    wiederaufnahmeUndSelbstanzeigeMoeglich false true = true := by
  decide

end AustrianLawLean.BAO.Ermittlung113
