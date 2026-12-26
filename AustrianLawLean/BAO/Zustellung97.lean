import AustrianLawLean.BAO.Anbringenweg
import AustrianLawLean.BAO.Fristen

/-!
# Wirksamkeit von Erledigungen und Zustellung (§§ 97 bis 105 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung
(Gesetzesnummer `10003940`): § 97 (`NOR40218803`, bis 31. 12. 2026; `NOR40274633`, ab 2027), § 97a (`NOR40218804`;
`NOR40274634`, ab 2027), § 98 (`NOR40269939`; `NOR40274635`, ab 2027), § 98a (`NOR40124289`; `NOR40274636`, ab 2027),
§ 99 (`NOR40274642`, erst ab 2027), § 99a (`NOR40274643`, erst ab 2027), § 100 (`NOR40211807`; `NOR40274637`, ab 2027),
§ 101 (`NOR40263543`), § 102 (`NOR40211774`), § 102a (`NOR40104651`), § 103 (`NOR40205332`), § 104 (`NOR40145055`),
§ 105 (`NOR40246289`).

Zitate:
* **§ 97 Abs 1 BAO:** „Erledigungen werden dadurch wirksam, daß sie demjenigen bekanntgegeben werden, für den sie ihrem Inhalt nach bestimmt sind.“ „bei schriftlichen Erledigungen, wenn nicht in besonderen Vorschriften die öffentliche Bekanntmachung oder die Auflegung von Listen vorgesehen ist, durch Zustellung;“ „bei mündlichen Erledigungen durch deren Verkündung.“
* **§ 97 Abs 2 BAO:** „Ist in einem Fall, in dem § 191 Abs. 4 oder § 194 Abs. 5 Anwendung findet, die Rechtsnachfolge (Nachfolge im Besitz) nach Zustellung des Bescheides an den Rechtsvorgänger (Vorgänger) eingetreten, gilt mit der Zustellung an den Rechtsvorgänger (Vorgänger) auch die Bekanntgabe des Bescheides an den Rechtsnachfolger (Nachfolger) als vollzogen.“
* **§ 97 Abs 3 BAO** (bis 31. 12. 2026): „An Stelle der Zustellung der schriftlichen Ausfertigung einer behördlichen Erledigung kann deren Inhalt auch telegraphisch oder fernschriftlich mitgeteilt werden.“
* **§ 97a BAO:** „Für Landes- und Gemeindeabgaben gilt abweichend von § 97 Abs. 3 Folgendes:“ „Schriftliche Erledigungen können im Weg automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise dann übermittelt werden, wenn die Partei (§ 78) dieser Übermittlungsart ausdrücklich zugestimmt hat.“ „Eine Übermittlung im Weg automationsunterstützter Datenübertragung oder in jeder anderen technischen Form ist weiters zulässig, wenn die Partei ein Anbringen in derselben Art eingebracht und dieser Übermittlungsart nicht gegenüber der Behörde ausdrücklich widersprochen hat, sofern die Übermittlung spätestens zwei Werktage nach Einlangen des Anbringens erfolgt.“
* **§ 98 Abs 1 und 1a BAO** (bis 31. 12. 2026): „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind Zustellungen nach dem Zustellgesetz, BGBl. Nr. 200/1982, vorzunehmen; das gilt nicht für den 3. Abschnitt des ZustG (Elektronische Zustellung).“ „Die Finanzämter haben nach Maßgabe ihrer technischen Möglichkeiten Zustellungen an Empfänger, die Teilnehmer an FinanzOnline sind, elektronisch vorzunehmen. Teilnehmer, die nicht zur Einreichung einer Umsatzsteuererklärung verpflichtet sind, können auf die elektronische Zustellung im Verfahren FinanzOnline verzichten.“
* **§ 98 Abs 2 BAO** (bis 31. 12. 2026), **§ 99 Abs 4 BAO** (ab 1. 1. 2027): „Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers gelangt sind. Im Zweifel hat die Behörde die Tatsache und den Zeitpunkt des Einlangens von Amts wegen festzustellen. Die Zustellung gilt als nicht bewirkt, wenn sich ergibt, dass der Empfänger wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte, doch wird die Zustellung mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam.“
* **§ 99 Abs 2 BAO** (ab 1. 1. 2027, Auszug): „Teilnehmer, die zur Einreichung einer Umsatzsteuererklärung verpflichtet sind, haben an der elektronischen Zustellung über FinanzOnline teilzunehmen und können auf diese nicht verzichten.“ „Teilnehmer, die“ „nicht, oder“ „ausschließlich infolge des Übergangs der Steuerschuld gemäß § 19 Abs. 1 zweiter Satz, oder Abs. 1a bis 1e UStG 1994, oder“ „ausschließlich aufgrund der Anwendung des § 11 Abs. 12 oder 14 UStG 1994“ „zur Einreichung einer Umsatzsteuererklärung verpflichtet sind, können in FinanzOnline auf die elektronische Form der Zustellung verzichten.“ „Wenn sie nicht zur Teilnahme an der elektronischen Zustellung verpflichtet sind, können berufsmäßige Parteienvertreter den Verzicht für die Zustellungen in ihren eigenen Angelegenheiten und davon getrennt für die Zustellungen in den Angelegenheiten als Parteienvertreter erklären.“
* **§ 99a BAO** (ab 1. 1. 2027): „Für Landes- und Gemeindeabgaben gilt § 99 nicht.“
* **§ 101 Abs 1 BAO:** „Ist eine schriftliche Ausfertigung an mehrere Personen gerichtet, die dieselbe abgabenrechtliche Leistung schulden oder die gemeinsam zu einer Abgabe heranzuziehen sind, und haben diese der Abgabenbehörde keinen gemeinsamen Zustellungsbevollmächtigten bekanntgegeben, so gilt mit der Zustellung einer einzigen Ausfertigung an eine dieser Personen die Zustellung an alle als vollzogen, wenn auf diese Rechtsfolge in der Ausfertigung hingewiesen wird.“
* **§ 101 Abs 3 BAO** (Auszug): „Mit der Zustellung einer einzigen Ausfertigung an diese Person gilt die Zustellung an alle Mitglieder der Personenvereinigung oder Personengemeinschaft als vollzogen, wenn auf diese Rechtsfolge in der Ausfertigung hingewiesen wird.“
* **§ 102 BAO:** „Bei Vorliegen wichtiger Gründe hat die Abgabenbehörde zu verfügen, dass schriftliche Ausfertigungen mit Zustellnachweis zuzustellen sind. Liegen besonders wichtige Gründe vor, hat sie die Zustellung zu eigenen Handen des Empfängers zu verfügen.“ „Im Falle einer elektronischen Zustellung kann die Abgabenbehörde bei Vorliegen wichtiger Gründe die Zustellung mit Zustellnachweis (§ 35 ZustG) verfügen.“
* **§ 103 Abs 1 bis 3 BAO:** „Ungeachtet einer Zustellungsbevollmächtigung sind Vorladungen (§ 91) dem Vorgeladenen zuzustellen.“ „Im Einhebungsverfahren ergehende Erledigungen können aus Gründen der Zweckmäßigkeit, insbesondere zur Vereinfachung und Beschleunigung des Verfahrens, trotz Vorliegens einer Zustellungsbevollmächtigung wirksam dem Vollmachtgeber unmittelbar zugestellt werden.“ „ausdrücklich auf nur einige dem Vollmachtgeber zugedachte Erledigungen eingeschränkt ist, die im Zuge eines Verfahrens ergehen, oder“ „ausdrücklich auf nur einige jener Abgaben eingeschränkt ist, deren Gebarung gemäß § 213 zusammengefasst verbucht wird.“ „Ungeachtet einer Zustellungsbevollmächtigung sind Vorabinformationen betreffend die Entrichtung von Abgaben im Wege der Einziehung (§ 211 Abs. 1 Z 2) dem Vollmachtgeber zuzustellen.“
* **§ 104 BAO:** „Abgabenbehörden gegenüber besteht die Verpflichtung zur Mitteilung im Sinne des § 8 Abs. 1 des Zustellgesetzes für Abgabepflichtige auch so lange, als von ihnen Abgaben, ausgenommen durch Einbehaltung im Abzugswege zu entrichtende, wiederkehrend zu erheben sind.“
* **§ 105 BAO:** „§ 25 Abs. 1 ZustG gilt mit der Maßgabe, dass an die Stelle der Kundmachung an der Amtstafel einer Einrichtung der Bundesfinanzverwaltung die elektronische Veröffentlichung auf der Website des Bundesministeriums für Finanzen tritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §101`, `BAO §103`, `BAO §98 Abs2`) am 26. Dezember 2026; gelesen wurden jeweils
die ersten zehn Treffer (von 115, 56 und 15). Zu §§ 97, 97a, 100, 102, 104 und 105 wurde nichts eigens abgefragt.

* VwGH Ra 2023/13/0007 (ECLI:AT:VWGH:2023:RA2023130007.L07): »Die Behörde muss von der Zustellfiktion des § 101 Abs. 3 BAO nicht Gebrauch machen.«
* VwGH Ro 2024/13/0007 (ECLI:AT:VWGH:2024:RO2024130007.J07): »Für in der Erledigung nicht genannte Personen könnte aber auch die Aufnahme eines Hinweises nach § 101 Abs. 3 BAO zu keiner Wirkung führen.«
* VwGH Ra 2020/15/0013 (ECLI:AT:VWGH:2022:RA2020150013.L01): »so berührt dies die Wirksamkeit des Bescheides gegenüber den anderen Gesamtschuldnern nicht«.
* VwGH Ro 2026/15/0002 (ECLI:AT:VWGH:2026:RO2026150002.J05): »Bei FinanzOnline ist das der Zeitpunkt der Einbringung der Daten in die Databox, zu der der Empfänger Zugang hat«.
* VwGH Ro 2026/15/0002 (ECLI:AT:VWGH:2026:RO2026150002.J06): »Eine Abwesenheit der steuerlichen Vertretung über das Wochenende bewirkt nicht, dass der Empfänger wegen seiner Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte.«
* VwGH Ra 2019/13/0047 (ECLI:AT:VWGH:2022:RA2019130047.L01): »Daher können auch Zustellungen im Haftungsverfahren aus Zweckmäßigkeitsgründen trotz aufrechter Zustellvollmacht wirksam an den Vollmachtgeber persönlich erfolgen«.
* VwGH 2000/13/0162 (ECLI:AT:VWGH:2005:2000130162.X01): »Es ist dem Abgabepflichtigen durch die Bestimmung des § 103 Abs. 2 BAO nicht verwehrt, sich "steuerlich" durch mehrere Wirtschaftstreuhänder vertreten zu lassen«.

## Befunde

* **Befund:** Wer zur Umsatzsteuererklärung verpflichtet ist, kann auf die elektronische Zustellung in FinanzOnline nicht verzichten; ab 2027 gilt das nicht, wenn die Pflicht nur
  aus dem Übergang der Steuerschuld oder aus § 11 Abs 12 oder 14 UStG stammt (`bao_verzicht_beispiele`).
* **Ein Dokument in der Databox ist zugestellt, sobald es dort ankommt, ob man nachsieht oder nicht; bei Abwesenheit wirkt die Zustellung erst am Tag nach der Rückkehr (`bao_elektronisch_zugestellt`).**
* **Befund:** Ab 1. Jänner 2027 wird an FinanzOnline-Teilnehmer ohne wirksamen Verzicht elektronisch über FinanzOnline zugestellt; für Landes- und Gemeindeabgaben gilt das
  nicht (`bao_zustellweg_fassungen`).

## Annahmen und Lesarten

* Der Tag, an dem ein Dokument in den Verfügungsbereich gelangt, ist Eingabe; ob die Abwesenheit rechtzeitige Kenntnis
  verhindert hat, ebenfalls.
* ‚Spätestens zwei Werktage nach Einlangen‘ zählt das Modell als Zahl der Werktage, die vom Aufrufer bestimmt wird.
* Ob mit Wegfall des § 97 Abs 3 ab 2027 die Mitteilung per Fernschreiben unzulässig wird, sagt der Text nicht; ab 2027
  gibt das Modell `offen`.

## Nicht modelliert

* Die Ausgestaltung der elektronischen Zustellung durch Verordnung und das Zustellgesetz selbst (`ZustG.Zustellung`).

@nicht-modelliert p103/abs3/satz2: Aufhebungsvermerk zu Abs 4
@nicht-modelliert p98/abs2/satz2: Ermittlung von Amts wegen im Zweifel (Verfahren), ebenso § 99 Abs 4 Satz 2
@nicht-modelliert p99a/t1: § 99a (ab 2027) nimmt Landes- und Gemeindeabgaben von § 99 aus; die Abgabenart ist kein Eingang dieses Moduls
@nicht-modelliert p99/abs4/satz2: Ermittlung von Amts wegen im Zweifel (Verfahren)
@nicht-modelliert p99/abs5: Benachrichtigung per E-Mail und Verzicht darauf, ohne Zustellwirkung
@nicht-modelliert p99/abs6: fehlende oder falsche E-Mail-Adresse hindert die Wirksamkeit nicht; die Zustellung hängt im Modell nicht davon ab
@nicht-modelliert p97/abs3/satz2: Verordnungsermächtigung (bis 2026)
@nicht-modelliert p97/abs3/satz3: Anforderungen an die Verordnung (bis 2026)
@nicht-modelliert p97/abs3/satz4: Verantwortung des Empfängers für die Datensicherheit, ohne Zustellwirkung
@nicht-modelliert p97/abs3/satz5: Verweis auf § 96 Abs 2 (`BAO.Bescheid91`)
@nicht-modelliert p97a/z1/satz2: Verantwortung für die Datensicherheit
@nicht-modelliert p97a/z1/satz3: Verweis auf § 96 Abs 2
@nicht-modelliert p97a/z2/satz2: Verweis auf § 96 Abs 2
@nicht-modelliert p104/t1/satz2: sinngemäße Anwendung des § 8 Abs 2 ZustG (Zustellung ohne Zustellversuch), hier nicht gerechnet
@nicht-modelliert p98/abs1a/satz3: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97, 97a, 98, 98a, 99, 99a, 100, 101, 102, 102a, 103, 104, 105 BAO (Wirksamkeit, elektronische Zustellung, Zustellfiktion, Zustellungsbevollmächtigte) | `bao_elektronisch_zugestellt`, `bao_verzicht_beispiele`, `bao_zustellweg_fassungen`, `bao_einzige_ausfertigung`

namespace AustrianLawLean.BAO.Zustellung97

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)

/-- Die beiden Fassungen: bis 31. Dezember 2026 und ab 1. Jänner 2027. -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-! ## Wirksamkeit (§ 97) -/

/-- Wie eine Erledigung bekanntgegeben wird. -/
inductive Bekanntgabe where
  | zustellung
  | verkuendung
  /-- Öffentliche Bekanntmachung oder Listen nach besonderen Vorschriften. -/
  | bekanntmachung
  deriving DecidableEq, Repr

/-- § 97 Abs 1: Wodurch wird die Erledigung bekanntgegeben?
    @key 10003940/p97/abs1/satz1
    @key 10003940/p97/abs1/satz2
    @key 10003940/p97/abs1/lita
    @key 10003940/p97/abs1/litb -/
def bekanntgabe (muendlich bekanntmachungVorgesehen : Bool) : Bekanntgabe :=
  if muendlich then .verkuendung else if bekanntmachungVorgesehen then .bekanntmachung else .zustellung

/-- § 97 Abs 2: Gilt die Zustellung an den Rechtsvorgänger auch für den Nachfolger? Nur im Fall der §§ 191 Abs 4, 194 Abs 5,
    wenn die Nachfolge nach der Zustellung eingetreten ist; sonst sagt der Absatz nichts.
    @key 10003940/p97/abs2 -/
def giltAuchNachfolger (fallP191oderP194 nachfolgeNachZustellung : Bool) : Option Bool :=
  if fallP191oderP194 && nachfolgeNachZustellung then some true else none

/-- § 97 Abs 3 Satz 1 (bis 2026): Darf der Inhalt statt durch Zustellung telegraphisch oder fernschriftlich mitgeteilt werden?
    Ab 2027 ist der Absatz weggefallen (`offen`).
    @key 10003940/p97/abs3/satz1 -/
def fernschriftlichMitteilbar (f : Fassung) : Wertung :=
  match f with
  | .bis2026 => .ja
  | .ab2027 => .offen

/-- § 97a: Darf eine schriftliche Erledigung bei Landes- und Gemeindeabgaben technisch übermittelt werden? Mit ausdrücklicher
    Zustimmung, oder wenn die Partei in derselben Art eingebracht, nicht widersprochen hat und höchstens zwei Werktage seit dem
    Einlangen vergangen sind.
    @key 10003940/p97a/t1/satz1
    @key 10003940/p97a/z1/satz1
    @key 10003940/p97a/z2/satz1 -/
def laenderUebermittlungZulaessig (zugestimmt anbringenSelbeArt widersprochen : Bool) (werktageSeitEinlangen : Nat) : Bool :=
  zugestimmt || (anbringenSelbeArt && !widersprochen && werktageSeitEinlangen ≤ 2)

theorem bao_wirksamkeit_beispiele :
    bekanntgabe true false = .verkuendung ∧ bekanntgabe true true = .verkuendung ∧ bekanntgabe false false = .zustellung ∧
    bekanntgabe false true = .bekanntmachung ∧ giltAuchNachfolger true true = some true ∧ giltAuchNachfolger true false = none ∧
    giltAuchNachfolger false true = none ∧ fernschriftlichMitteilbar .bis2026 = .ja ∧
    fernschriftlichMitteilbar .ab2027 = .offen ∧ laenderUebermittlungZulaessig true false true 9 = true ∧
    laenderUebermittlungZulaessig false true false 2 = true ∧ laenderUebermittlungZulaessig false true false 3 = false ∧
    laenderUebermittlungZulaessig false true true 0 = false ∧ laenderUebermittlungZulaessig false false false 0 = false := by
  decide

/-! ## Elektronische Zustellung (§§ 98, 98a, 99, 99a, 100) -/

/-- Woraus die Pflicht zur Umsatzsteuererklärung stammt (§ 99 Abs 2 ab 2027). -/
inductive UstPflicht where
  /-- Keine Pflicht. -/
  | keine
  /-- Ausschließlich infolge des Übergangs der Steuerschuld (§ 19 Abs 1 Satz 2, Abs 1a bis 1e UStG). -/
  | nurSteuerschuldUebergang
  /-- Ausschließlich nach § 11 Abs 12 oder 14 UStG. -/
  | nurP11Abs12oder14
  | sonstige
  deriving DecidableEq, Repr

/-- Wer zugestellt bekommt. -/
structure Empfaenger where
  finanzOnlineTeilnehmer : Bool
  ust : UstPflicht
  verzichtet : Bool
  deriving DecidableEq, Repr

/-- § 98 Abs 1a Satz 2 (bis 2026), § 99 Abs 2 (ab 2027): Kann auf die elektronische Zustellung verzichtet werden? Wer zur
    Umsatzsteuererklärung verpflichtet ist, nicht; ab 2027 doch, wenn die Pflicht nur aus dem Übergang der Steuerschuld oder aus
    § 11 Abs 12 oder 14 UStG stammt.
    @key 10003940/p98/abs1a/satz2
    @key 10003940/p99/abs2/satz1
    @key 10003940/p99/abs2/satz2
    @key 10003940/p99/abs2/z1
    @key 10003940/p99/abs2/z2
    @key 10003940/p99/abs2/z3
    @key 10003940/p99/abs2/s1/satz1 -/
def verzichtMoeglich (f : Fassung) : UstPflicht → Bool
  | .keine => true
  | .nurSteuerschuldUebergang | .nurP11Abs12oder14 => f == .ab2027
  | .sonstige => false

/-- § 99 Abs 2 Schlussteil Satz 2 (ab 2027): Kann ein berufsmäßiger Parteienvertreter, der nicht zur Teilnahme verpflichtet ist, den
    Verzicht für eigene und vertretene Angelegenheiten getrennt erklären? Sonst sagt der Satz nichts (`none`).
    @key 10003940/p99/abs2/s1/satz2 -/
def getrennterVerzichtMoeglich (f : Fassung) (berufsmaessigerVertreter zurTeilnahmeVerpflichtet : Bool) : Option Bool :=
  if f == .ab2027 && berufsmaessigerVertreter && !zurTeilnahmeVerpflichtet then some true else none

/-- Wer zustellt. -/
inductive Behoerde where
  | finanzamt
  /-- Etwa Zollamt, Länder, Gemeinden. -/
  | andere
  deriving DecidableEq, Repr

/-- § 98 Abs 1a Satz 1 (Fassung von 1. September 2025 bis 31. Dezember 2026): Haben Finanzämter elektronisch zuzustellen? An
    FinanzOnline-Teilnehmer ohne wirksamen Verzicht, nach Maßgabe der technischen Möglichkeiten. Für andere Behörden und Tage
    außerhalb dieser Fassung sagt das Modell nichts (`none`).
    @key 10003940/p98/abs1a/satz1 -/
def elektronischZuzustellen (tag : Datum) (behoerde : Behoerde) (technischMoeglich : Bool) (e : Empfaenger) : Option Bool :=
  if Datum.lt tag ⟨2025, 9, 1⟩ || !Datum.lt tag AustrianLawLean.BAO.Anbringenweg.neueFassungAb || behoerde != .finanzamt then none
  else some (technischMoeglich && e.finanzOnlineTeilnehmer && !(e.verzichtet && verzichtMoeglich .bis2026 e.ust))

/-- **Befund:** Der Verzicht wirkt nur ohne Umsatzsteuererklärungspflicht; ab 2027 auch in den beiden Ausnahmefällen. -/
theorem bao_verzicht_beispiele :
    verzichtMoeglich .bis2026 .sonstige = false ∧ verzichtMoeglich .bis2026 .keine = true ∧
    verzichtMoeglich .bis2026 .nurSteuerschuldUebergang = false ∧ verzichtMoeglich .bis2026 .nurP11Abs12oder14 = false ∧
    verzichtMoeglich .ab2027 .nurSteuerschuldUebergang = true ∧ verzichtMoeglich .ab2027 .nurP11Abs12oder14 = true ∧
    verzichtMoeglich .ab2027 .sonstige = false ∧ getrennterVerzichtMoeglich .ab2027 true false = some true ∧
    getrennterVerzichtMoeglich .ab2027 true true = none ∧ getrennterVerzichtMoeglich .ab2027 false false = none ∧
    getrennterVerzichtMoeglich .bis2026 true false = none ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .finanzamt true ⟨true, .sonstige, true⟩ = some true ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .finanzamt true ⟨true, .keine, true⟩ = some false ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .finanzamt true ⟨true, .keine, false⟩ = some true ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .finanzamt true ⟨false, .keine, false⟩ = some false ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .finanzamt false ⟨true, .sonstige, false⟩ = some false ∧
    elektronischZuzustellen ⟨2025, 9, 1⟩ .finanzamt true ⟨true, .keine, false⟩ = some true ∧
    elektronischZuzustellen ⟨2025, 8, 31⟩ .finanzamt true ⟨true, .keine, false⟩ = none ∧
    elektronischZuzustellen ⟨2027, 1, 1⟩ .finanzamt true ⟨true, .keine, false⟩ = none ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .andere true ⟨true, .keine, false⟩ = none ∧
    elektronischZuzustellen ⟨2026, 12, 26⟩ .finanzamt true ⟨true, .nurSteuerschuldUebergang, true⟩ = some true := by
  decide

/-- § 98 Abs 2 Satz 1 und 3 (bis 2026), § 99 Abs 4 (ab 2027): An welchem Tag wirkt die elektronische Zustellung? Am Tag des
    Gelangens in den Verfügungsbereich; konnte der Empfänger wegen Abwesenheit nicht rechtzeitig Kenntnis erlangen
    (`rueckkehr`), am Tag nach der Rückkehr.
    @key 10003940/p98/abs2/satz1
    @key 10003940/p98/abs2/satz3
    @key 10003940/p99/abs4/satz1
    @key 10003940/p99/abs4/satz3 -/
def zustellTag (einlangen : Tag) (rueckkehr : Option Tag) : Tag :=
  match rueckkehr with
  | none => einlangen
  | some r => Nat.max einlangen (r + 1)

/-- **Befund:** Ohne Abwesenheit zählt das Einlangen; die Rückkehr verschiebt auf den Folgetag, aber nie vor das Einlangen. -/
theorem bao_elektronisch_zugestellt (d r : Tag) : zustellTag d none = d ∧ zustellTag d (some r) = Nat.max d (r + 1) ∧
    d ≤ zustellTag d (some r) := ⟨rfl, rfl, Nat.le_max_left _ _⟩

/-- § 98 Abs 1 und § 98a, § 100 Abs 1: Wann gilt der 3. Abschnitt des Zustellgesetzes (elektronische Zustellung)? Für Landes- und
    Gemeindeabgaben immer; für das Bundesministerium und die Finanzämter, wenn FinanzOnline nicht möglich ist oder mit
    Zustellnachweis zugestellt werden soll; sonst nicht.
    @key 10003940/p98/abs1
    @key 10003940/p98a/t1
    @key 10003940/p100/abs1 -/
def dritterAbschnittZustG (landesOderGemeindeabgabe bmfOderFinanzamt finanzOnlineUnmoeglich mitNachweis : Bool) : Bool :=
  landesOderGemeindeabgabe || (bmfOderFinanzamt && (finanzOnlineUnmoeglich || mitNachweis))

/-- § 100 Abs 2: Über welches System? Nur ein Zustellsystem nach § 28 Abs 3 ZustG.
    @key 10003940/p100/abs2 -/
def zustellsystemZulaessig (istZustellsystem fall100Abs1 : Bool) : Option Bool :=
  if fall100Abs1 then some istZustellsystem else none

/-- Wie ab 2027 elektronisch zugestellt wird (§§ 99, 99a). -/
inductive Zustellweg where
  | finanzOnline
  /-- Über FinanzOnline; daneben ist eine durch Verordnung zugelassene Weise möglich. -/
  | finanzOnlineOderVerordnet
  /-- Nur die durch Verordnung zugelassene Weise kommt in Betracht. -/
  | verordnetMoeglich
  /-- § 99 gilt nicht (Landes- und Gemeindeabgaben); für sie gilt § 98a. -/
  | nichtNachP99
  /-- Vorsteuererstattung in einem anderen Mitgliedstaat ohne FinanzOnline: physisch. -/
  | physisch
  deriving DecidableEq, Repr

/-- § 99 Abs 1, 3 und § 99a (ab 2027): Auf welchem Weg wird elektronisch zugestellt? An Teilnehmer ohne wirksamen Verzicht über
    FinanzOnline. Ohne Teilnahme oder nach wirksamem Verzicht sagt § 99 nichts (`none`), außer eine Verordnung lässt eine andere
    Weise zu. Bis 2026 gibt es die Regel nicht (`none`).
    @key 10003940/p99/abs1
    @key 10003940/p99/abs3/satz1
    @key 10003940/p99/abs3/satz2 -/
def zustellweg (f : Fassung) (landesOderGemeindeabgabe vorsteuerAusland : Bool) (e : Empfaenger) (verordnungZugelassen : Bool) :
    Option Zustellweg :=
  match f with
  | .bis2026 => none
  | .ab2027 =>
    if landesOderGemeindeabgabe then some .nichtNachP99
    else if vorsteuerAusland then some (if e.finanzOnlineTeilnehmer then .finanzOnline else .physisch)
    else if e.finanzOnlineTeilnehmer && !(e.verzichtet && verzichtMoeglich f e.ust) then
      some (if verordnungZugelassen then .finanzOnlineOderVerordnet else .finanzOnline)
    else if verordnungZugelassen then some .verordnetMoeglich else none

/-- **Befund:** Erst ab 2027 gibt es die allgemeine Regel des § 99; für Länder und Gemeinden nicht. -/
theorem bao_zustellweg_fassungen :
    let t : Empfaenger := ⟨true, .keine, false⟩
    let v : Empfaenger := ⟨true, .keine, true⟩
    let u : Empfaenger := ⟨true, .sonstige, true⟩
    let n : Empfaenger := ⟨false, .keine, false⟩
    zustellweg .bis2026 false false t false = none ∧ zustellweg .ab2027 false false t false = some .finanzOnline ∧
    zustellweg .ab2027 false false t true = some .finanzOnlineOderVerordnet ∧ zustellweg .ab2027 false false v false = none ∧
    zustellweg .ab2027 false false v true = some .verordnetMoeglich ∧ zustellweg .ab2027 false false u false = some .finanzOnline ∧
    zustellweg .ab2027 false false n false = none ∧ zustellweg .ab2027 false false n true = some .verordnetMoeglich ∧
    zustellweg .ab2027 true false t false = some .nichtNachP99 ∧ zustellweg .ab2027 false true n false = some .physisch ∧
    zustellweg .ab2027 false true v false = some .finanzOnline := by
  decide

theorem bao_dritter_abschnitt_beispiele :
    dritterAbschnittZustG true false false false = true ∧ dritterAbschnittZustG false true true false = true ∧
    dritterAbschnittZustG false true false true = true ∧ dritterAbschnittZustG false true false false = false ∧
    dritterAbschnittZustG false false true true = false ∧ zustellsystemZulaessig true true = some true ∧
    zustellsystemZulaessig false true = some false ∧ zustellsystemZulaessig false false = none := by
  decide

/-! ## Eine Ausfertigung für mehrere (§ 101) -/

/-- In welcher Lage mehrere Personen betroffen sind. -/
inductive Mehrheit where
  /-- Sie schulden dieselbe Leistung oder werden gemeinsam herangezogen, ohne gemeinsamen Zustellungsbevollmächtigten
      (Abs 1). -/
  | gesamtschuldner
  /-- Feststellungsverfahren an eine Personenvereinigung ohne Rechtspersönlichkeit, auch nach ihrer Beendigung an die, denen
      Einkünfte zugeflossen sind (Abs 3, 4); `anVertreter`: an eine vertretungsbefugte Person (§ 81) oder einen
      Zustellungsbevollmächtigten. -/
  | personenvereinigung (anVertreter : Bool)
  /-- Gesamtschuldner, die einen gemeinsamen Zustellungsbevollmächtigten bekanntgegeben haben. -/
  | gemeinsamerBevollmaechtigter
  deriving DecidableEq, Repr

/-- § 101 Abs 1, 3, 4: Gilt die Zustellung einer einzigen Ausfertigung für eine Person? Nur mit Hinweis auf diese Folge und wenn sie
    in der Erledigung genannt ist (`genannt`; VwGH Ro 2024/13/0007, dort zu Abs 3 und vorsichtig formuliert). Bei gemeinsamem
    Zustellungsbevollmächtigten sagt der Paragraf nichts (`none`).
    @key 10003940/p101/abs1
    @key 10003940/p101/abs3/satz1
    @key 10003940/p101/abs3/satz2
    @key 10003940/p101/abs4/satz1
    @key 10003940/p101/abs4/satz2 -/
def giltFuerAlle (m : Mehrheit) (hinweis genannt : Bool) : Option Bool :=
  match m with
  | .gesamtschuldner => some (hinweis && genannt)
  | .personenvereinigung anVertreter => some (anVertreter && hinweis && genannt)
  | .gemeinsamerBevollmaechtigter => none

/-- **Befund (§ 101):** Ohne Hinweis in der Ausfertigung oder für nicht Genannte wirkt die Fiktion nicht. -/
theorem bao_einzige_ausfertigung :
    giltFuerAlle .gesamtschuldner true true = some true ∧ giltFuerAlle .gesamtschuldner false true = some false ∧
    giltFuerAlle .gesamtschuldner true false = some false ∧
    giltFuerAlle (.personenvereinigung true) true true = some true ∧ giltFuerAlle (.personenvereinigung true) false true = some false ∧
    giltFuerAlle (.personenvereinigung true) true false = some false ∧
    giltFuerAlle (.personenvereinigung false) true true = some false ∧ giltFuerAlle .gemeinsamerBevollmaechtigter true true = none := by
  decide

/-! ## Zustellnachweis, Bevollmächtigte, Änderungsmeldung, öffentliche Bekanntmachung (§§ 102 bis 105) -/

/-- Wie zugestellt werden muss. -/
inductive Zustellart where
  | mitNachweis
  | eigeneHand
  deriving DecidableEq, Repr

/-- § 102 Abs 1 und 2, § 102a: Was hat die Behörde zu verfügen? Bei wichtigen Gründen Zustellnachweis, bei besonders wichtigen
    eigene Hand; ohne wichtige Gründe sagt der Paragraf nichts (`none`). Bei elektronischer Zustellung darf sie (nicht: muss) den
    Nachweis verfügen (`none` als Pflicht); für Landes- und Gemeindeabgaben gilt der Paragraf nicht.
    @key 10003940/p102/abs1
    @key 10003940/p102/abs2
    @key 10003940/p102a/t1 -/
def zustellartPflicht (landesOderGemeindeabgabe elektronisch wichtig besondersWichtig : Bool) : Option Zustellart :=
  if landesOderGemeindeabgabe || elektronisch then none
  else if besondersWichtig then some .eigeneHand
  else if wichtig then some .mitNachweis else none

/-- Wem zuzustellen ist. -/
inductive Adressat where
  | bevollmaechtigter
  | vollmachtgeber
  deriving DecidableEq, Repr

/-- Art der Erledigung für § 103. -/
inductive Sache where
  | vorladung
  | einhebung
  | einziehungsInformation
  | sonstige
  deriving DecidableEq, Repr

/-- § 103 Abs 1 und 3: Wem ist trotz Zustellungsvollmacht zuzustellen? Vorladungen und Vorabinformationen zur Einziehung dem
    Vollmachtgeber; im Einhebungsverfahren kann die Behörde dem Vollmachtgeber zustellen (`unmittelbarGewaehlt`). Ist die
    Zustellungsvollmacht unwirksam (`unwirksam`, `bevollmaechtigungUnwirksam`), ist dem Vollmachtgeber zuzustellen.
    @key 10003940/p103/abs1/satz1
    @key 10003940/p103/abs1/satz2
    @key 10003940/p103/abs3/satz1 -/
def zustellungsAdressat (unwirksam : Bool) (s : Sache) (unmittelbarGewaehlt : Bool) : Adressat :=
  if unwirksam then .vollmachtgeber else match s with
  | .vorladung | .einziehungsInformation => .vollmachtgeber
  | .einhebung => if unmittelbarGewaehlt then .vollmachtgeber else .bevollmaechtigter
  | .sonstige => .bevollmaechtigter

/-- § 103 Abs 2: Ist die Zustellungsbevollmächtigung unwirksam? Wenn sie ausdrücklich auf nur einige Erledigungen oder nur einige
    zusammengefasst verbuchte Abgaben eingeschränkt ist.
    @key 10003940/p103/abs2/satz1
    @key 10003940/p103/abs2/lita
    @key 10003940/p103/abs2/litb -/
def bevollmaechtigungUnwirksam (auchNurEinigeErledigungen nurEinigeAbgaben : Bool) : Bool :=
  auchNurEinigeErledigungen || nurEinigeAbgaben

/-- § 104: Besteht die Pflicht zur Mitteilung der neuen Abgabestelle (§ 8 Abs 1 ZustG) noch? Solange Abgaben wiederkehrend zu
    erheben sind, außer sie werden durch Abzug einbehalten.
    @key 10003940/p104/t1/satz1 -/
def aenderungsmeldungPflicht (wiederkehrend imAbzugsweg : Bool) : Option Bool :=
  if wiederkehrend && !imAbzugsweg then some true else none

/-- § 105: Wo wird die Kundmachung nach § 25 Abs 1 ZustG für die Bundesfinanzverwaltung veröffentlicht? -/
inductive Kundmachungsort where
  | websiteBmf
  | amtstafel
  deriving DecidableEq, Repr

/-- § 105: Für Einrichtungen der Bundesfinanzverwaltung tritt die Website des BMF an die Stelle der Amtstafel.
    @key 10003940/p105/t1 -/
def kundmachungsort (bundesfinanzverwaltung : Bool) : Kundmachungsort :=
  if bundesfinanzverwaltung then .websiteBmf else .amtstafel

theorem bao_zustellungsbevollmaechtigte_beispiele :
    zustellartPflicht false false false false = none ∧ zustellartPflicht false false true false = some .mitNachweis ∧
    zustellartPflicht false false true true = some .eigeneHand ∧ zustellartPflicht false true true true = none ∧
    zustellartPflicht true false true true = none ∧ zustellungsAdressat false .vorladung false = .vollmachtgeber ∧
    zustellungsAdressat false .einziehungsInformation false = .vollmachtgeber ∧ zustellungsAdressat false .einhebung true = .vollmachtgeber ∧
    zustellungsAdressat false .einhebung false = .bevollmaechtigter ∧ zustellungsAdressat false .sonstige true = .bevollmaechtigter ∧
    zustellungsAdressat true .sonstige false = .vollmachtgeber ∧
    bevollmaechtigungUnwirksam false false = false ∧ bevollmaechtigungUnwirksam true false = true ∧
    bevollmaechtigungUnwirksam false true = true ∧ aenderungsmeldungPflicht true false = some true ∧
    aenderungsmeldungPflicht true true = none ∧ aenderungsmeldungPflicht false false = none ∧
    kundmachungsort true = .websiteBmf ∧ kundmachungsort false = .amtstafel := by
  decide

end AustrianLawLean.BAO.Zustellung97
