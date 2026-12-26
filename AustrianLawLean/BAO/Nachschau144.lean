import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachschau, Betretung, Identitätsfeststellung und besondere Überwachung (§§ 144 bis 146b, 154 bis 157 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 144
(`NOR12043918`), § 145 (`NOR12054062`), § 146 (`NOR12043920`), § 146a (`NOR40246294`) seit 20. Juli 2022, § 146b
(`NOR40217500`) seit 1. Jänner 2021, § 154 (`NOR40104660`), § 155 (`NOR40104661`), § 156 (`NOR40104662`) seit 26. März
2009, § 157 (`NOR12043931`).

Zitate:
* **§ 144 Abs 1 Satz 1 BAO:** „Für Zwecke der Abgabenerhebung kann die Abgabenbehörde bei Personen, die nach abgabenrechtlichen Vorschriften Bücher oder Aufzeichnungen zu führen haben, Nachschau halten.“
* **§ 144 Abs 1 Satz 2 BAO:** „Nachschau kann auch bei einer anderen Person gehalten werden, wenn Grund zur Annahme besteht, daß gegen diese Person ein Abgabenanspruch gegeben ist, der auf andere Weise nicht festgestellt werden kann.“
* **§ 144 Abs 2 BAO:** „In Ausübung der Nachschau (Abs. 1) dürfen Organe der Abgabenbehörde Gebäude, Grundstücke und Betriebe betreten und besichtigen, die Vorlage der nach den Abgabenvorschriften zu führenden Bücher und Aufzeichnungen sowie sonstiger für die Abgabenerhebung maßgeblicher Unterlagen verlangen und in diese Einsicht nehmen.“
* **§ 145 Abs 1 BAO:** „Für Zwecke der Erhebung der Verbrauchsteuern sowie der Eingangs- und Ausgangsabgaben unterliegen Gebäude, Grundstücke, Betriebe, Transportmittel und Transportbehältnisse auch dann der Nachschau, wenn die Vermutung besteht, daß sich dort verbrauchsteuerpflichtige, eingangs- oder ausgangsabgabepflichtige, aber diesen Abgaben nicht unterzogene Gegenstände oder daraus hergestellte Waren befinden.“
* **§ 145 Abs 2 BAO:** „Eine Nachschau ist ferner in allen Fällen zulässig, in denen durch die Verbrauchsteuervorschriften Gegenstände unter amtliche Aufsicht gestellt sind.“
* **§ 146 Satz 1 BAO:** „Die mit der Vornahme einer Nachschau beauftragten Organe haben sich zu Beginn der Amtshandlung unaufgefordert über ihre Person und darüber auszuweisen daß sie zur Vornahme einer Nachschau berechtigt sind.“
* **§ 146 Satz 2 BAO:** „Über das Ergebnis dieser Nachschau ist, soweit erforderlich eine Niederschrift aufzunehmen.“
* **§ 146 Satz 3 BAO:** „Eine Abschrift hievon ist der Partei auszufolgen.“
* **§ 146a BAO:** „Die Organe der Abgabenbehörden sind für Zwecke der Abgabenerhebung und zur Wahrnehmung anderer durch unmittelbar anwendbares Recht der Europäischen Union oder Bundesgesetz übertragener Aufgaben berechtigt, Grundstücke und Baulichkeiten, Betriebsstätten, Betriebsräume und Arbeitsstätten zu betreten und Wege zu befahren, auch wenn dies sonst der Allgemeinheit untersagt ist, wenn Grund zur Annahme besteht, dass dort Zuwiderhandlungen gegen die von den Abgabenbehörden zu vollziehenden Rechtsvorschriften begangen werden.“
* **§ 146b Abs 1 BAO:** „Die Organe der Abgabenbehörden des Bundes sind im Rahmen ihrer Aufsichts- und Kontrolltätigkeit befugt, die Identität von Personen festzustellen, bei denen Grund zur Annahme besteht, dass sie Zuwiderhandlungen gegen die von den Abgabenbehörden zu vollziehenden Rechtsvorschriften begehen, sowie Fahrzeuge und sonstige Beförderungsmittel anzuhalten und diese einschließlich der mitgeführten Güter zu überprüfen und berechtigt, von jedermann Auskunft über alle für die Erfüllung der übertragenen Aufgaben maßgebenden Tatsachen zu verlangen.“
* **§ 146b Abs 2 Satz 1 BAO:** „Die Feststellung der Identität ist das Erfassen der Namen, des Geburtsdatums und der Wohnanschrift eines Menschen in dessen Anwesenheit.“
* **§ 146b Abs 2 Satz 2 BAO:** „Sie hat mit der vom Anlass gebotenen Verlässlichkeit zu erfolgen.“
* **§ 146b Abs 2 Satz 3 BAO:** „Menschen, deren Identität festgestellt werden soll, sind hievon in Kenntnis zu setzen.“
* **§ 146b Abs 2 Satz 4 BAO:** „Jeder Betroffene ist verpflichtet, an der Feststellung seiner Identität mitzuwirken und die unmittelbare Durchsetzung der Identitätsfeststellung zu dulden.“
* **§ 154 Satz 1 BAO:** „In den im § 122 Abs. 1 bezeichneten Betrieben können verbrauchsteuerpflichtige Gegenstände und deren Umschließungen sowie Geräte, die zur Herstellung verbrauchsteuerpflichtiger Gegenstände dienen, von der Abgabenbehörde für die Dauer einer in Ausübung der amtlichen Aufsicht vorgenommenen Amtshandlung unter Verschluß gelegt werden.“
* **§ 154 Satz 2 BAO:** „Hiedurch dürfen notwendige Maßnahmen zur Sicherung der Gegenstände vor Verderb nicht behindert werden.“
* **§ 155 Abs 1 Satz 1 BAO:** „Die im § 122 Abs. 1 bezeichneten Betriebe können von der Abgabenbehörde besonderen Überwachungsmaßnahmen unterworfen werden,“
* **§ 155 Abs 1 lit a BAO:** „wenn Tatsachen vorliegen, die die verbrauchsteuerrechtliche Unzuverlässigkeit des Inhabers des Betriebes oder des verantwortlichen Betriebsleiters dartun, oder“
* **§ 155 Abs 1 lit b BAO:** „wenn im Betrieb ein Verstoß gegen die Verbrauchsteuervorschriften begangen wurde, der strafrechtlich als Finanzvergehen (mit Ausnahme einer Finanzordnungswidrigkeit) festgestellt worden ist.“
* **§ 155 Abs 2 BAO:** „Die besonderen Überwachungsmaßnahmen (Abs. 1) können darin bestehen, daß der Betrieb oder ein Teil des Betriebes unter ständige Überwachung gestellt oder angeordnet wird, daß Wegbringungen verbrauchsteuerpflichtiger Gegenstände erst nach vorheriger Anmeldung bei der zuständigen Abgabenbehörde oder nach abgabenbehördlicher Behandlung oder nach Sicherheitsleistung für die entfallenden Abgaben erfolgen dürfen.“
* **§ 155 Abs 3 BAO:** „Die Anordnung besonderer Überwachungsmaßnahmen ist aufzuheben, sobald die Umstände weggefallen sind, die für die Anordnung maßgebend waren, in den Fällen des Abs. 1 lit. b, sobald ausreichende Gewähr gegeben ist, daß Zuwiderhandlungen gegen die Verbrauchsteuervorschriften nicht mehr vorkommen.“
* **§ 156 Abs 1 Satz 1 BAO:** „Die Abgabenbehörde kann verbrauchsteuerpflichtige Gegenstände, deren Herkunft oder Erwerb ungeklärt ist, samt ihren Umschließungen in amtliche Verwahrung nehmen.“
* **§ 156 Abs 1 Satz 2 BAO:** „Befinden sich diese Gegenstände in der Gewahrsame einer Person, so ist die Übernahme in amtliche Verwahrung durch einen dieser Person zuzustellenden Bescheid anzuordnen.“
* **§ 156 Abs 2 BAO:** „Würde die amtliche Verwahrung unverhältnismäßige Kosten verursachen, ist demjenigen, der die im Abs. 1 bezeichneten Gegenstände in seiner Gewahrsame hat, ein Bescheid zuzustellen, durch den das Verbot erlassen wird, über diese Gegenstände zu verfügen.“
* **§ 156 Abs 3 BAO:** „Die gemäß Abs. 1 und 2 angeordneten Maßnahmen sind aufzuheben, wenn die Entrichtung der Verbrauchsteuern nachgewiesen oder nicht binnen zwei Wochen die Beschlagnahme der Gegenstände angeordnet wird.“
* **§ 156 Abs 4 BAO:** „Gegen die nach Abs. 1 oder 2 erlassenen Bescheide ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 157 BAO:** „In Abgabenvorschriften enthaltene Bestimmungen über besondere Überwachungsmaßnahmen bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026: `ris.py judikatur "BAO §144" --gericht Vwgh` (11 Treffer, zehn gelesen; nur Rechtssätze).
§§ 145 bis 146b und 154 bis 157 nicht abgefragt.
(`Akt144` rechnet nur § 144.)
* **VwGH 2008/13/0243** (ECLI:AT:VWGH:2012:2008130243.X01): »Eine Nachschau nach § 144 BAO dient eher nur der äußeren Kontrolle«.
* **VwGH Ra 2016/15/0030** (ECLI:AT:VWGH:2018:RA2016150030.L02): »Zu den abgabenrechtlichen Pflichten, die mittels Zwangsstrafe erzwungen werden dürfen, gehört auch die Duldung einer Nachschau iSd § 144 BAO«.
* **VwGH 85/14/0007** (ECLI:AT:VWGH:1986:1985140007.X03): »Er ist aber ohne Beschlagnahme nicht verpflichtet, die Gewahrsame darüber aufzugeben.« — Die Befugnis des § 144 Abs 2 reicht nicht zur Mitnahme (`Akt144.unterlagenMitnehmen`).

## Befunde

* **Bei Buch- und Aufzeichnungspflichtigen kann nachgeschaut werden, bei anderen nur, wenn ein Abgabenanspruch anzunehmen ist,
  der sich nicht anders feststellen lässt (`bao_nachschau144_grenzfaelle`).**
* **§ 144 Abs 2 erlaubt Betreten, Besichtigen, Vorlage verlangen und Einsicht; weder Durchsuchen noch Mitnehmen steht
  darin (`bao_befugnis144_grenzfaelle`).**
* **Verwahrte verbrauchsteuerpflichtige Gegenstände sind freizugeben, wenn die Steuer nachgewiesen ist oder nicht binnen
  zwei Wochen die Beschlagnahme angeordnet wird (`bao_verwahrung156_grenzfaelle`).**

## Annahmen

* Der Tag, ab dem die Zweiwochenfrist des § 156 Abs 3 läuft, ist Eingabe; der Text nennt ihn nicht.
* Die Frage der Hausdurchsuchung (FinStrG, Hausrechtsgesetz) ist nicht Gegenstand; ‚nicht in § 144‘ heißt nicht
  ‚unzulässig‘.
* ‚Grund zur Annahme‘, ‚auf andere Weise nicht feststellbar‘, ‚Vermutung‘, ‚Unzuverlässigkeit‘, ‚unverhältnismäßige Kosten‘
  und ‚ausreichende Gewähr‘ sind Wertungen.

## Nicht modelliert

@nicht-modelliert p146b/abs2/satz2: Maßstab der Verlässlichkeit, ‚vom Anlass gebotene‘ ist eine Wertung ohne eigene Folge.

@nicht-modelliert p154/t1/satz2: Vorbehalt zugunsten der Sicherung vor Verderb; Maßnahmen dazu sind nicht zu rechnen.

@nicht-modelliert p157/t1: Vorbehaltsklausel für Überwachungsmaßnahmen anderer Vorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 144 bis 146b, 154 bis 157 BAO | `bao_nachschau144_grenzfaelle`, `bao_befugnis144_grenzfaelle`, `bao_betretung146a_beispiele`, `bao_verwahrung156_grenzfaelle`

namespace AustrianLawLean.BAO.Nachschau144

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Fristen (fristEnde)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Nachschau (§§ 144, 145) -/

/-- § 144 Abs 1: Darf Nachschau gehalten werden? Bei Buch- oder Aufzeichnungspflichtigen jedenfalls (‚kann‘, also
    Ermessen), sonst nur bei begründeter Annahme eines anders nicht feststellbaren Abgabenanspruchs.
    @key p144/abs1/satz1
    @key p144/abs1/satz2 -/
def bao_nachschauZulaessig (fuerAbgabenerhebung buchOderAufzeichnungspflichtig : Bool)
    (anspruchAnzunehmen andersNichtFeststellbar : Wertung) : Wertung :=
  if !fuerAbgabenerhebung then .nein
  else if buchOderAufzeichnungspflichtig then .ja
  else Wertung.und anspruchAnzunehmen andersNichtFeststellbar

theorem bao_nachschau144_grenzfaelle :
    bao_nachschauZulaessig true true .nein .nein = .ja ∧ bao_nachschauZulaessig true false .ja .ja = .ja ∧
    bao_nachschauZulaessig true false .ja .nein = .nein ∧ bao_nachschauZulaessig true false .nein .ja = .nein ∧
    bao_nachschauZulaessig true false .offen .ja = .offen ∧ bao_nachschauZulaessig false true .ja .ja = .nein := by
  decide

/-- Handlungen bei der Nachschau. -/
inductive Akt144 where
  | betreten | besichtigen | unterlagenVerlangen | einsichtNehmen
  | durchsuchen | unterlagenMitnehmen
  deriving DecidableEq, Repr

/-- § 144 Abs 2: Erlaubt diese Bestimmung die Handlung? `false` heißt: nicht durch § 144.
    @key p144/abs2 -/
def bao_erlaubt144 : Akt144 → Bool
  | .betreten | .besichtigen | .unterlagenVerlangen | .einsichtNehmen => true
  | .durchsuchen | .unterlagenMitnehmen => false

theorem bao_befugnis144_grenzfaelle :
    bao_erlaubt144 .betreten = true ∧ bao_erlaubt144 .besichtigen = true ∧ bao_erlaubt144 .unterlagenVerlangen = true ∧
    bao_erlaubt144 .einsichtNehmen = true ∧ bao_erlaubt144 .durchsuchen = false ∧
    bao_erlaubt144 .unterlagenMitnehmen = false := by decide

/-- § 145: Nachschau bei vermuteten unversteuerten Gegenständen (für Zwecke der Verbrauchsteuern sowie der Eingangs- und
    Ausgangsabgaben) oder wo Gegenstände unter amtlicher Aufsicht stehen. Abs 1 sagt ‚auch dann‘: Die Vermutung genügt,
    ihr Fehlen schließt nichts aus. `none`: § 145 sagt zu diesem Fall nichts (§ 144 bleibt).
    @key p145/abs1
    @key p145/abs2 -/
def bao_nachschau145 (zweckVerbrauchOderEinAusgang unterAmtlicherAufsicht : Bool) (vermutungUnversteuert : Wertung) :
    Option Wertung :=
  if unterAmtlicherAufsicht then some .ja
  else if !zweckVerbrauchOderEinAusgang then none
  else match vermutungUnversteuert with
    | .ja => some .ja
    | .offen => some .offen
    | .nein => none

theorem bao_nachschau145_beispiele :
    bao_nachschau145 false true .nein = some .ja ∧ bao_nachschau145 true false .ja = some .ja ∧
    bao_nachschau145 true false .nein = none ∧ bao_nachschau145 true false .offen = some .offen ∧
    bao_nachschau145 false false .ja = none := by decide

/-- Pflichten bei der Nachschau (§ 146). -/
inductive Pflicht146 where
  | ausweisenPerson | berechtigungNachweisen | niederschrift | abschriftAusfolgen
  deriving DecidableEq, Repr

/-- § 146: Ausweisen zu Beginn; Niederschrift, soweit erforderlich, samt Abschrift für die Partei.
    @key p146/t1/satz1
    @key p146/t1/satz2
    @key p146/t1/satz3 -/
def bao_pflichten146 (niederschriftErforderlich : Bool) : List Pflicht146 :=
  [.ausweisenPerson, .berechtigungNachweisen] ++
    (if niederschriftErforderlich then [.niederschrift, .abschriftAusfolgen] else [])

theorem bao_pflichten146_beispiele :
    bao_pflichten146 false = [.ausweisenPerson, .berechtigungNachweisen] ∧
    bao_pflichten146 true = [.ausweisenPerson, .berechtigungNachweisen, .niederschrift, .abschriftAusfolgen] := by decide

/-! ## Betretungsrecht und Identität (§§ 146a, 146b) -/

/-- Ort oder Weg. -/
inductive Ort146a where
  | grundstueck | baulichkeit | betriebsstaette | betriebsraum | arbeitsstaette | weg
  /-- In § 146a nicht genannt. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 146a: Dürfen Organe der Abgabenbehörden betreten oder befahren, auch wo es der Allgemeinheit verboten ist? Für die
    Abgabenerhebung oder andere übertragene Aufgaben, wenn Zuwiderhandlungen anzunehmen sind. `none`: nicht in § 146a.
    @key p146a/t1 -/
def bao_betretung146a (o : Ort146a) (zweckGegeben : Bool) (zuwiderhandlungAnzunehmen : Wertung) : Option Wertung :=
  if o == .anderer then none else some (Wertung.und (Wertung.ofBool zweckGegeben) zuwiderhandlungAnzunehmen)

theorem bao_betretung146a_beispiele :
    bao_betretung146a .betriebsraum true .ja = some .ja ∧ bao_betretung146a .weg true .ja = some .ja ∧
    bao_betretung146a .grundstueck true .nein = some .nein ∧ bao_betretung146a .arbeitsstaette false .ja = some .nein ∧
    bao_betretung146a .baulichkeit true .offen = some .offen ∧ bao_betretung146a .anderer true .ja = none := by decide

/-- Die Kontrolle nach § 146b. -/
structure Kontrolle146b where
  /-- Organ einer Abgabenbehörde des Bundes. -/
  bundesorgan : Bool
  /-- Im Rahmen der Aufsichts- und Kontrolltätigkeit. -/
  inAufsicht : Bool
  /-- Zuwiderhandlungen dieser Person sind anzunehmen. -/
  zuwiderhandlungAnzunehmen : Wertung
  /-- Die Person ist anwesend. -/
  anwesend : Bool
  deriving Repr

/-- § 146b Abs 1: Darf die Identität festgestellt werden? Nur Bundesorgane in der Aufsicht, bei Verdacht gegen die Person;
    Abs 2 Satz 1: in ihrer Anwesenheit.
    @key p146b/abs1
    @key p146b/abs2/satz1 -/
def bao_identitaetsfeststellung (k : Kontrolle146b) : Wertung :=
  if k.bundesorgan && k.inAufsicht && k.anwesend then k.zuwiderhandlungAnzunehmen else .nein

/-- Was die Organe bei der Identitätsfeststellung zu tun haben. -/
inductive Organpflicht146b where
  | namenErfassen | geburtsdatumErfassen | wohnanschriftErfassen | inKenntnisSetzen | verlaesslichVorgehen
  deriving DecidableEq, Repr

/-- § 146b Abs 2: Die Pflichten der Organe, wenn die Feststellung zulässig ist. Die Information ist eine Pflicht der
    Organe; der Text knüpft an ihr Unterbleiben keine Rechtsfolge. `none`: Zulässigkeit offen.
    @key p146b/abs2/satz3 -/
def bao_pflichtenOrgane146b (k : Kontrolle146b) : Option (List Organpflicht146b) :=
  match bao_identitaetsfeststellung k with
  | .ja => some [.namenErfassen, .geburtsdatumErfassen, .wohnanschriftErfassen, .inKenntnisSetzen, .verlaesslichVorgehen]
  | .nein => some []
  | .offen => none

/-- § 146b Abs 2 Satz 4: Der Betroffene muss mitwirken und die Durchsetzung dulden, wenn die Feststellung zulässig ist.
    @key p146b/abs2/satz4 -/
def bao_mitwirkung146b (k : Kontrolle146b) : Wertung := bao_identitaetsfeststellung k

/-- Muster: Bundesorgan in der Aufsicht, anwesende und informierte Person. -/
def bao_kontrolleMuster : Kontrolle146b :=
  { bundesorgan := true, inAufsicht := true, zuwiderhandlungAnzunehmen := .ja, anwesend := true }

theorem bao_identitaet146b_beispiele :
    bao_identitaetsfeststellung bao_kontrolleMuster = .ja ∧
    bao_identitaetsfeststellung { bao_kontrolleMuster with bundesorgan := false } = .nein ∧
    bao_identitaetsfeststellung { bao_kontrolleMuster with inAufsicht := false } = .nein ∧
    bao_identitaetsfeststellung { bao_kontrolleMuster with anwesend := false } = .nein ∧
    bao_identitaetsfeststellung { bao_kontrolleMuster with zuwiderhandlungAnzunehmen := .nein } = .nein ∧
    bao_mitwirkung146b { bao_kontrolleMuster with zuwiderhandlungAnzunehmen := .offen } = .offen ∧
    (bao_pflichtenOrgane146b bao_kontrolleMuster).map List.length = some 5 ∧
    bao_pflichtenOrgane146b { bao_kontrolleMuster with anwesend := false } = some [] ∧
    bao_pflichtenOrgane146b { bao_kontrolleMuster with zuwiderhandlungAnzunehmen := .offen } = none := by decide

/-! ## Besondere Überwachung (§§ 154 bis 156) -/

/-- § 154 Satz 1: Verschluss verbrauchsteuerpflichtiger Gegenstände, Umschließungen und Geräte in Betrieben nach § 122
    Abs 1 für die Dauer einer Amtshandlung der amtlichen Aufsicht.
    @key p154/t1/satz1 -/
def bao_verschluss154 (betriebNach122 gegenstandErfasst amtshandlungDerAufsicht : Bool) : Bool :=
  betriebNach122 && gegenstandErfasst && amtshandlungDerAufsicht

theorem bao_verschluss154_beispiele :
    bao_verschluss154 true true true = true ∧ bao_verschluss154 false true true = false ∧
    bao_verschluss154 true false true = false ∧ bao_verschluss154 true true false = false := by decide

/-- § 155 Abs 1: Dürfen besondere Überwachungsmaßnahmen angeordnet werden? Bei Tatsachen, die die Unzuverlässigkeit
    dartun, oder einem strafrechtlich festgestellten Finanzvergehen im Betrieb (nicht bloße Finanzordnungswidrigkeit).
    @key p155/abs1/satz1
    @key p155/abs1/lita
    @key p155/abs1/litb -/
def bao_ueberwachung155 (betriebNach122 : Bool) (unzuverlaessig : Wertung) (vergehenImBetriebFestgestellt
    nurFinanzordnungswidrigkeit : Bool) : Wertung :=
  if !betriebNach122 then .nein
  else if vergehenImBetriebFestgestellt && !nurFinanzordnungswidrigkeit then .ja
  else unzuverlaessig

theorem bao_ueberwachung155_beispiele :
    bao_ueberwachung155 true .nein true false = .ja ∧ bao_ueberwachung155 true .nein true true = .nein ∧
    bao_ueberwachung155 true .ja false false = .ja ∧ bao_ueberwachung155 true .offen false false = .offen ∧
    bao_ueberwachung155 false .ja true false = .nein := by decide

/-- Mögliche Maßnahmen nach § 155 Abs 2. -/
inductive Massnahme155 where
  | staendigeUeberwachung | wegbringungNachAnmeldung | wegbringungNachBehandlung | wegbringungNachSicherheit
  deriving DecidableEq, Repr

/-- § 155 Abs 2: Die Maßnahmen können darin bestehen (Ermessen der Behörde).
    @key p155/abs2 -/
def bao_massnahmen155 : List Massnahme155 :=
  [.staendigeUeberwachung, .wegbringungNachAnmeldung, .wegbringungNachBehandlung, .wegbringungNachSicherheit]

/-- § 155 Abs 3: Ist die Maßnahme aufzuheben? Sobald die Gründe weggefallen sind; im Fall des Vergehens (lit b) sobald
    ausreichende Gewähr gegen weitere Zuwiderhandlungen besteht.
    @key p155/abs3 -/
def bao_aufhebung155 (wegenVergehens : Bool) (gruendeWeggefallen ausreichendeGewaehr : Wertung) : Wertung :=
  if wegenVergehens then ausreichendeGewaehr else gruendeWeggefallen

theorem bao_aufhebung155_beispiele :
    bao_aufhebung155 true .ja .nein = .nein ∧ bao_aufhebung155 true .nein .ja = .ja ∧
    bao_aufhebung155 false .ja .nein = .ja ∧ bao_aufhebung155 false .nein .ja = .nein ∧
    bao_massnahmen155.length = 4 := by decide

/-- Was mit Gegenständen ungeklärter Herkunft geschieht. -/
inductive Sicherung156 where
  /-- Keine Maßnahme nach § 156. -/
  | keine
  /-- Amtliche Verwahrung, ohne Gewahrsame eines Dritten ohne Bescheid. -/
  | verwahrung
  /-- Verwahrung durch zuzustellenden Bescheid. -/
  | verwahrungsbescheid
  /-- Verfügungsverbot durch Bescheid. -/
  | verfuegungsverbot
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 156 Abs 1 und 2: Bei verbrauchsteuerpflichtigen Gegenständen ungeklärter Herkunft oder Erwerbs kann die Behörde
    Verwahrung anordnen (Ermessen); mit Gewahrsame durch Bescheid; bei unverhältnismäßigen Kosten Verfügungsverbot an den
    Gewahrsamen.
    @key p156/abs1/satz1
    @key p156/abs1/satz2
    @key p156/abs2 -/
def bao_sicherung156 (verbrauchsteuerpflichtig herkunftOderErwerbUngeklaert gewahrsam : Bool)
    (kostenUnverhaeltnismaessig : Wertung) : Sicherung156 :=
  if !(verbrauchsteuerpflichtig && herkunftOderErwerbUngeklaert) then .keine
  else if !gewahrsam then .verwahrung
  else match kostenUnverhaeltnismaessig with
    | .ja => .verfuegungsverbot
    | .nein => .verwahrungsbescheid
    | .offen => .offen

theorem bao_sicherung156_beispiele :
    bao_sicherung156 true false true .nein = .keine ∧ bao_sicherung156 false true true .nein = .keine ∧
    bao_sicherung156 true true false .ja = .verwahrung ∧ bao_sicherung156 true true true .nein = .verwahrungsbescheid ∧
    bao_sicherung156 true true true .ja = .verfuegungsverbot ∧ bao_sicherung156 true true true .offen = .offen := by
  decide

/-- § 156 Abs 3: Sind die Maßnahmen aufzuheben? Nach Nachweis der Entrichtung, oder wenn nicht binnen zwei Wochen die
    Beschlagnahme angeordnet wird. `fristbeginn` ist der Tag, ab dem die zwei Wochen laufen; der Text nennt ihn nicht, er
    ist Eingabe.
    @key p156/abs3 -/
def bao_aufhebung156 (k : Kalender) (fristbeginn : Datum) (entrichtungNachgewiesen : Bool)
    (beschlagnahme : Option Tag) (stichtag : Tag) : Bool :=
  entrichtungNachgewiesen ||
    (match beschlagnahme with
     | some t => decide (fristEnde k (.wochen 2) fristbeginn < t)
     | none => decide (fristEnde k (.wochen 2) fristbeginn < stichtag))

/-- Fristbeginn Montag 1. März 2027: zwei Wochen enden Montag 15. März. Beschlagnahme am 15. März hält, am 16. März zu spät. -/
theorem bao_verwahrung156_grenzfaelle :
    bao_aufhebung156 kalender2026 ⟨2027, 3, 1⟩ false (some (tagNr 2027 3 15)) (tagNr 2027 4 1) = false ∧
    bao_aufhebung156 kalender2026 ⟨2027, 3, 1⟩ false (some (tagNr 2027 3 16)) (tagNr 2027 4 1) = true ∧
    bao_aufhebung156 kalender2026 ⟨2027, 3, 1⟩ false none (tagNr 2027 3 15) = false ∧
    bao_aufhebung156 kalender2026 ⟨2027, 3, 1⟩ false none (tagNr 2027 3 16) = true ∧
    bao_aufhebung156 kalender2026 ⟨2027, 3, 1⟩ true none (tagNr 2027 3 2) = true := by decide

/-- § 156 Abs 4: Gegen die Bescheide ist kein abgesondertes Rechtsmittel zulässig.
    @key p156/abs4 -/
def bao_abgesondertesRechtsmittel156 : Sicherung156 → Option Bool
  | .verwahrungsbescheid | .verfuegungsverbot => some false
  | _ => none

theorem bao_rechtsmittel156_beispiele :
    bao_abgesondertesRechtsmittel156 .verwahrungsbescheid = some false ∧
    bao_abgesondertesRechtsmittel156 .verfuegungsverbot = some false ∧
    bao_abgesondertesRechtsmittel156 .keine = none := by decide

end AustrianLawLean.BAO.Nachschau144
