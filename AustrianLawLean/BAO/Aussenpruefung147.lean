import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Außenprüfung: Auftrag, Wiederholungsverbot, Ankündigung, Schlussbesprechung, Bericht (§§ 147 bis 151, 153 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 147 (`NOR40047410`)
seit 20. Dezember 2003, § 148 (`NOR40246296`) seit 1. Jänner 2023, § 149 (`NOR40047413`), § 150 (`NOR40047414`), § 151
(`NOR40047415`) seit 1. März 2004, § 153 (`NOR12043927`). Vorfassung (historisch): § 148 (`NOR40246295`); sie hatte
noch keine lit e in Abs 3 (§ 323 Abs 73 BAO: ab 1. Jänner 2023).

Zitate:
* **§ 147 Abs 1 BAO:** „Bei jedem, der zur Führung von Büchern oder von Aufzeichnungen oder zur Zahlung gegen Verrechnung mit der Abgabenbehörde verpflichtet ist, kann die Abgabenbehörde jederzeit alle für die Erhebung von Abgaben bedeutsamen tatsächlichen und rechtlichen Verhältnisse prüfen (Außenprüfung).“
* **§ 147 Abs 2 BAO:** „Auf Prüfungen, die nur den Zweck verfolgen, die Zahlungsfähigkeit eines Abgabepflichtigen und deren voraussichtliche Entwicklung festzustellen, finden die Bestimmungen des § 148 Abs. 3 und die §§ 149 und 150 keine Anwendung.“
* **§ 148 Abs 1 BAO:** „Die von der Abgabenbehörde mit der Vornahme von Außenprüfungen beauftragten Organe haben sich zu Beginn der Amtshandlung unaufgefordert über ihre Person auszuweisen und den Auftrag der Abgabenbehörde auf Vornahme der Prüfung (Prüfungsauftrag) vorzuweisen.“
* **§ 148 Abs 2 Satz 1 BAO:** „Der Prüfungsauftrag hat den Gegenstand der vorzunehmenden Prüfung zu umschreiben.“
* **§ 148 Abs 2 Satz 2 BAO:** „Soweit es sich nicht um eine unter § 147 Abs. 2 fallende Prüfung handelt, hat der Prüfungsauftrag die den Gegenstand der Prüfung bildenden Abgabenarten und Zeiträume zu bezeichnen.“
* **§ 148 Abs 3 Satz 1 BAO:** „Für einen Zeitraum, für den eine Außenprüfung bereits vorgenommen worden ist, darf ein neuerlicher Prüfungsauftrag ohne Zustimmung des Abgabepflichtigen nur erteilt werden“
* **§ 148 Abs 3 lit a BAO:** „zur Prüfung von Abgabenarten, die in einem früheren Prüfungsauftrag nicht enthalten waren;“
* **§ 148 Abs 3 lit b BAO:** „zur Prüfung, ob die Voraussetzungen für eine Wiederaufnahme des Verfahrens (§ 303) gegeben sind;“
* **§ 148 Abs 3 lit c BAO:** „im Beschwerdeverfahren auf Veranlassung (§ 269 Abs. 2) des Verwaltungsgerichtes, jedoch nur zur Prüfung der Begründung der Bescheidbeschwerde (§ 250 Abs. 1 lit. d) oder neuer Tatsachen und Beweise (§ 270);“
* **§ 148 Abs 3 lit d BAO:** „zur Durchführung der noch erforderlichen Ermittlungen nach einer Aufhebung und Zurückverweisung der Sache gemäß § 278 Abs. 1;“
* **§ 148 Abs 3 lit e BAO:** „aufgrund eines Amts- oder Rechtshilfeersuchens oder einer grenzüberschreitenden Zusammenarbeit nach dem Recht der Europäischen Union.“
* **§ 148 Abs 3a Satz 1 BAO:** „Für ein Veranlagungsjahr bzw. – bei nicht zu veranlagenden Abgaben – für ein Kalenderjahr, für das ein Bescheid gemäß § 153d gilt, darf ein Prüfungsauftrag ohne Zustimmung des Abgabepflichtigen nur erteilt werden“
* **§ 148 Abs 3a Z 1 BAO:** „zur Prüfung von Abgabenarten, die nicht von einem Auftrag zur begleitenden Kontrolle (§ 153f Abs. 3) umfasst waren,“
* **§ 148 Abs 3a Z 2 BAO:** „aufgrund eines Amts- oder Rechtshilfeersuchens oder einer grenzüberschreitenden Zusammenarbeit nach dem Recht der Europäischen Union,“
* **§ 148 Abs 3a Z 3 BAO:** „im Zuge einer Gegenberichtigung anlässlich einer Verrechnungspreiskorrektur,“
* **§ 148 Abs 3a Z 4 BAO:** „zur Überprüfung von Nachrichten im Sinne des § 114 Abs. 1 zweiter Satz,“
* **§ 148 Abs 3a Z 5 BAO:** „in den Fällen des § 148 Abs. 3 lit. c und d,“
* **§ 148 Abs 3a Z 6 BAO:** „in den Fällen des § 99 Abs. 2 FinStrG sowie“
* **§ 148 Abs 3a Z 7 BAO:** „im Falle einer Selbstanzeige gemäß § 29 FinStrG.“
* **§ 148 Abs 4 BAO:** „Gegen den Prüfungsauftrag ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 148 Abs 5 BAO:** „Außenprüfungen sind dem Abgabepflichtigen oder seinem Bevollmächtigten tunlichst eine Woche vorher anzukündigen, sofern hiedurch der Prüfungszweck nicht vereitelt wird.“
* **§ 149 Abs 1 Satz 1 BAO:** „Nach Beendigung der Außenprüfung ist über deren Ergebnis eine Besprechung abzuhalten (Schlußbesprechung).“
* **§ 149 Abs 1 Satz 2 BAO:** „Zu dieser sind der Abgabepflichtige und, wenn bei der Abgabenbehörde ein bevollmächtigter Vertreter ausgewiesen ist, auch dieser unter Setzung einer angemessenen Frist vorzuladen.“
* **§ 149 Abs 1 Satz 3 BAO:** „Über die Schlußbesprechung ist eine Niederschrift aufzunehmen.“
* **§ 149 Abs 2 BAO:** „Die Schlußbesprechung kann entfallen, wenn sich nach dem Prüfungsergebnis entweder keine Änderung der ergangenen Bescheide oder keine Abweichung gegenüber den eingereichten Erklärungen ergibt oder wenn der Abgabepflichtige oder sein Vertreter in einer eigenhändig unterfertigten Erklärung auf die Schlußbesprechung verzichtet oder wenn trotz Vorladung weder der Abgabepflichtige noch dessen Vertreter zur Schlußbesprechung erscheint.“
* **§ 150 Satz 1 BAO:** „Über das Ergebnis der Außenprüfung ist ein schriftlicher Bericht zu erstatten.“
* **§ 150 Satz 2 BAO:** „Die Abgabenbehörde hat dem Abgabepflichtigen eine Abschrift des Prüfungsberichtes zu übermitteln.“
* **§ 151 BAO:** „Die §§ 148 bis 150 gelten nicht für Prüfungen der nach den Verbrauchsteuervorschriften zu führenden Aufzeichnungen.“
* **§ 153 BAO:** „In Abgabenvorschriften geregelte Befugnisse zu besonderen Prüfungsmaßnahmen bleiben unberührt.“
* **§ 99 Abs 2 FinStrG** (`NOR40278433`): „Die einschränkenden Bestimmungen des § 148 Abs. 3 und 5 BAO gelten für Prüfungen gemäß diesem Absatz nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 26. Dezember 2026, jeweils `ris.py judikatur "BAO §…" --gericht Vwgh`, nur Rechtssätze: § 147 (72 Treffer),
§ 149 (20) und § 150 (45), je die ersten zehn gelesen; § 148 (45 Treffer, abgerufen, ausgewählte gelesen). § 151 nicht
abgefragt. Entscheidungstexte und andere Gerichte nicht durchsucht.
* **VwGH 2007/15/0140** (ECLI:AT:VWGH:2011:2007150140.X04): »Auch eine nach § 99 Abs. 2 FinStrG durchgeführte Prüfung hat in dieser Norm nur ihren Veranlassungsgrund, nicht aber ihre verfahrensrechtliche Grundlage, welche sie unverändert in den Bestimmungen der §§ 147 ff BAO findet«.
* **VwGH Ro 2019/13/0014** (ECLI:AT:VWGH:2019:RO2019130014.J00): »Ein Prüfungsauftrag nach § 148 BAO ist ein Bescheid«.
* **VwGH Ra 2023/13/0159** (ECLI:AT:VWGH:2024:RA2023130159.L01): »Die Verletzung des Verbotes der wiederholten Prüfung des gleichen Zeitraumes ist an sich sanktionslos und lediglich bei der Ermessenprüfung, ob tatsächlich eine Wiederaufnahme des Verfahrens vorgenommen werden soll, berücksichtigbar«.
* **VwGH Ra 2018/13/0006** (ECLI:AT:VWGH:2019:RA2018130006.L04): »Dass ein Verstoß gegen das Mehrfachprüfungsverbot kein Beweisverwertungsverbot begründet, entspricht der Rechtsprechung des Verwaltungsgerichtshofes«.
* **VwGH Ra 2025/15/0111** (ECLI:AT:VWGH:2026:RA2025150111.L01), ebenso Ra 2025/15/0041: »Die Anordnung, daß das Prüfungsorgan den Auftrag der Abgabebehörde auf Vornahme der Prüfung vorzuweisen hat, stellt eine das Prüfungsverfahren regelnde Ordnungsvorschrift dar« — deren Verletzung macht die Ergebnisse nicht unverwertbar; das Modell sagt darum nur, ob beim Beginn ordnungsgemäß vorgegangen wurde.
* **VwGH Ra 2019/16/0205** (ECLI:AT:VWGH:2020:RA2019160205.L03): »Die Ankündigung einer Außenprüfung iSd § 148 Abs. 5 BAO stellt eine "Anmeldung" einer in § 29 Abs. 6 FinStrG genannten Maßnahme dar« — Folgen für die Selbstanzeige (§ 29 Abs 6 FinStrG) rechnet `FinStrG.Selbstanzeige`.
* **VwGH 2001/13/0229** (ECLI:AT:VWGH:2004:2001130229.X01): »stellt keinen Selbstzweck dar, sondern dient der Wahrung des Parteiengehörs.« (zur Schlussbesprechung)
* **VwGH 2008/13/0105** (ECLI:AT:VWGH:2011:2008130105.X02): »Es bildet keinen Verfahrensmangel, wenn dem Abgabepflichtigen bei Unterlassen der Schlussbesprechung auf andere Weise die erforderlichen Auskünfte über die Feststellungen des Prüfers, damit über die Ergebnisse der Prüfung gegeben werden«.

## Befunde

* **Ein Zeitraum, der schon geprüft ist, darf nur mit Zustimmung oder aus den Gründen der lit a bis e neu geprüft werden
  (`bao_wiederholung_grenzfaelle`); für Jahre in der begleitenden Kontrolle gelten die Gründe der Z 1 bis 7
  (`bao_kontrolljahr_grenzfaelle`).**
* **Für die Prüfung im Auftrag der Finanzstrafbehörde gelten weder das Wiederholungsverbot noch die Ankündigung
  (`bao_auftrag_zusammen_beispiele`, `bao_ankuendigung_grenzfaelle`).**
* **Ein Verstoß macht die Ergebnisse nach der Rechtsprechung nicht unverwertbar (VwGH Ra 2018/13/0006); das Modell sagt
  darum nur, ob der Auftrag erteilt werden darf.**
* **Die Ankündigung soll ‚tunlichst eine Woche vorher‘ erfolgen und darf unterbleiben, wenn sie den Zweck vereitelt
  (`bao_ankuendigung_grenzfaelle`).**

## Annahmen

* Die Woche des § 148 Abs 5 ist ein Mindestabstand von sieben Kalendertagen; eine Verschiebung wegen freier Tage sieht
  der Text nicht vor. Weil er nur ‚tunlichst‘ sagt, ist ein kürzerer Abstand kein Verstoß, sondern ‚kürzer‘.
* Ob ein Zeitraum schon geprüft ist, welche Abgabenarten ein Auftrag umfasst und ob eine Prüfung eine nach § 147 Abs 2,
  § 151 oder § 99 Abs 2 FinStrG ist, sind Eingaben.
* Bei Verbrauchsteuerprüfungen (§ 151) gelten die §§ 148 bis 150 nicht; die Funktionen geben dann ‚nicht anwendbar‘
  (`none` oder einen eigenen Ausgang), weder ja noch nein.
* Für Prüfungen nach § 99 Abs 2 FinStrG gelten § 148 Abs 3 und 5 nicht (ebenso `FinStrG.Auskunft`), die übrigen
  Bestimmungen der §§ 147 bis 150 schon (VwGH 2007/15/0140).
* Treffen für ein Jahr sowohl die frühere Prüfung als auch ein Bescheid nach § 153d zu, müssen beide Regeln erfüllt sein.

## Nicht modelliert

* Die Folgen für die Verjährung (§ 209 BAO, `BAO.Verjaehrung`), der Inhalt von Niederschrift und Bericht, die
  Befugnisse bei der Prüfung selbst (§§ 138, 141 und 143) und die Wiederaufnahme (`BAO.Wiederaufnahme`).

@nicht-modelliert p153/t1: Vorbehaltsklausel für besondere Prüfungsbefugnisse anderer Vorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 147 bis 151, 153 BAO | `bao_wiederholung_grenzfaelle`, `bao_kontrolljahr_grenzfaelle`, `bao_ankuendigung_grenzfaelle`, `bao_schlussbesprechung_grenzfaelle`

namespace AustrianLawLean.BAO.Aussenpruefung147

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gilt lit e in § 148 Abs 3 (§ 323 Abs 73). -/
def bao_litEAb : Tag := tagNr 2023 1 1

/-! ## Wer geprüft werden darf (§ 147) -/

/-- § 147 Abs 1: Wer zur Führung von Büchern oder Aufzeichnungen oder zur Zahlung gegen Verrechnung verpflichtet ist,
    kann geprüft werden (Ermessen).
    @key p147/abs1 -/
def bao_pruefungMoeglich (buecherOderAufzeichnungen zahlungGegenVerrechnung : Bool) : Bool :=
  buecherOderAufzeichnungen || zahlungGegenVerrechnung

theorem bao_pruefung147_beispiele :
    bao_pruefungMoeglich true false = true ∧ bao_pruefungMoeglich false true = true ∧
    bao_pruefungMoeglich false false = false := by decide

/-- Art der Prüfung. -/
inductive Pruefungsart where
  /-- Außenprüfung. -/
  | aussenpruefung
  /-- Nur Zahlungsfähigkeit und ihre Entwicklung (§ 147 Abs 2). -/
  | zahlungsfaehigkeit
  /-- Aufzeichnungen nach den Verbrauchsteuervorschriften (§ 151). -/
  | verbrauchsteuer
  /-- Prüfung nach § 99 Abs 2 FinStrG für die Finanzstrafbehörde. -/
  | finanzstrafpruefung
  deriving DecidableEq, Repr

/-- § 147 Abs 2, § 151 und § 99 Abs 2 FinStrG: Gilt § 148 Abs 3 (Wiederholungsverbot)? Nicht bei reinen Prüfungen der
    Zahlungsfähigkeit, nicht für Verbrauchsteueraufzeichnungen, nicht für die Finanzstrafprüfung.
    @key p147/abs2 -/
def bao_wiederholungsregelGilt (a : Pruefungsart) : Bool := a == .aussenpruefung

/-- § 151 und § 147 Abs 2: Gelten die §§ 149 und 150 (Schlussbesprechung, Bericht)?
    @key p151/t1 -/
def bao_abschlussregelnGelten (a : Pruefungsart) : Bool := a == .aussenpruefung || a == .finanzstrafpruefung

theorem bao_ausnahmen147_beispiele :
    bao_wiederholungsregelGilt .zahlungsfaehigkeit = false ∧ bao_wiederholungsregelGilt .aussenpruefung = true ∧
    bao_wiederholungsregelGilt .verbrauchsteuer = false ∧ bao_wiederholungsregelGilt .finanzstrafpruefung = false ∧
    bao_abschlussregelnGelten .aussenpruefung = true ∧ bao_abschlussregelnGelten .finanzstrafpruefung = true ∧
    bao_abschlussregelnGelten .zahlungsfaehigkeit = false ∧ bao_abschlussregelnGelten .verbrauchsteuer = false := by
  decide

/-! ## Prüfungsauftrag (§ 148 Abs 1, 2, 4) -/

/-- § 148 Abs 2: Ist der Auftrag vollständig? Gegenstand immer, Abgabenarten und Zeiträume außer bei Prüfungen nach
    § 147 Abs 2. `none`: § 148 gilt nicht (§ 151).
    @key p148/abs2/satz1
    @key p148/abs2/satz2
    @key p151/t1 -/
def bao_auftragVollstaendig (a : Pruefungsart) (gegenstand abgabenartenUndZeitraeume : Bool) : Option Bool :=
  if a == .verbrauchsteuer then none
  else some (gegenstand && (a == .zahlungsfaehigkeit || abgabenartenUndZeitraeume))

/-- § 148 Abs 1: Bei Beginn ausweisen und den Auftrag vorweisen. `none`: § 148 gilt nicht (§ 151).
    @key p148/abs1 -/
def bao_beginnOrdnungsgemaess (a : Pruefungsart) (ausgewiesen auftragVorgewiesen : Bool) : Option Bool :=
  if a == .verbrauchsteuer then none else some (ausgewiesen && auftragVorgewiesen)

/-- § 148 Abs 4: Ist gegen den Prüfungsauftrag ein abgesondertes Rechtsmittel zulässig? Nein, soweit § 148 gilt
    (VwGH Ro 2019/13/0014: der Auftrag ist ein Bescheid; ein Antrag nach § 299 ist kein Rechtsmittel in diesem Sinn und
    bleibt außer Betracht). `none`: § 148 gilt nicht (§ 151).
    @key p148/abs4 -/
def bao_abgesondertesRechtsmittel148 (a : Pruefungsart) : Option Bool :=
  if a == .verbrauchsteuer then none else some false

theorem bao_auftrag148_beispiele :
    bao_auftragVollstaendig .aussenpruefung true true = some true ∧
    bao_auftragVollstaendig .aussenpruefung true false = some false ∧
    bao_auftragVollstaendig .zahlungsfaehigkeit true false = some true ∧
    bao_auftragVollstaendig .zahlungsfaehigkeit false false = some false ∧
    bao_auftragVollstaendig .finanzstrafpruefung true false = some false ∧
    bao_auftragVollstaendig .verbrauchsteuer true true = none ∧
    bao_beginnOrdnungsgemaess .aussenpruefung true true = some true ∧
    bao_beginnOrdnungsgemaess .aussenpruefung true false = some false ∧
    bao_beginnOrdnungsgemaess .finanzstrafpruefung false true = some false ∧
    bao_beginnOrdnungsgemaess .verbrauchsteuer true true = none ∧
    bao_abgesondertesRechtsmittel148 .aussenpruefung = some false ∧
    bao_abgesondertesRechtsmittel148 .verbrauchsteuer = none := by decide

/-! ## Wiederholungsverbot (§ 148 Abs 3 und 3a) -/

/-- Gründe nach Abs 3 lit a bis e. -/
inductive GrundAbs3 where
  | neueAbgabenart | wiederaufnahmeVoraussetzungen
  /-- Veranlassung des Verwaltungsgerichts; die lit c erlaubt nur die Prüfung der Beschwerdebegründung oder neuer
      Tatsachen und Beweise. -/
  | veranlassungVerwaltungsgericht (nurBegruendungOderNeueTatsachen : Bool)
  | nachZurueckverweisung
  | amtshilfeOderEuZusammenarbeit
  deriving DecidableEq, Repr

/-- § 148 Abs 3: Darf für einen bereits geprüften Zeitraum ein neuer Auftrag erteilt werden? Mit Zustimmung, sonst nur
    aus lit a bis e; die lit c nur für die Begründung der Beschwerde oder neue Tatsachen, lit e erst für Aufträge ab
    1. Jänner 2023. `none`: Abs 3 gilt für diese Prüfung nicht (§§ 147 Abs 2 und 151, § 99 Abs 2 FinStrG).
    @key p148/abs3/satz1
    @key p148/abs3/lita
    @key p148/abs3/litb
    @key p148/abs3/litc
    @key p148/abs3/litd
    @key p148/abs3/lite -/
def bao_neuerlicherAuftrag (a : Pruefungsart) (auftragTag : Tag) (zustimmung : Bool) (grund : Option GrundAbs3) :
    Option Bool :=
  if !bao_wiederholungsregelGilt a then none
  else some (zustimmung ||
    (match grund with
     | none => false
     | some .amtshilfeOderEuZusammenarbeit => decide (bao_litEAb ≤ auftragTag)
     | some (.veranlassungVerwaltungsgericht nur) => nur
     | some _ => true))

/-- Muster: Auftrag am 1. Jänner 2027 ohne Zustimmung. -/
theorem bao_wiederholung_grenzfaelle :
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) false none = some false ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) true none = some true ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) false (some .neueAbgabenart) = some true ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) false (some .wiederaufnahmeVoraussetzungen) = some true ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) false (some (.veranlassungVerwaltungsgericht true)) =
      some true ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) false (some (.veranlassungVerwaltungsgericht false)) =
      some false ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2027 1 1) false (some .nachZurueckverweisung) = some true ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2023 1 1) false (some .amtshilfeOderEuZusammenarbeit) = some true ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2022 12 31) false (some .amtshilfeOderEuZusammenarbeit) =
      some false ∧
    bao_neuerlicherAuftrag .aussenpruefung (tagNr 2022 12 31) false (some .neueAbgabenart) = some true ∧
    bao_neuerlicherAuftrag .verbrauchsteuer (tagNr 2027 1 1) false none = none ∧
    bao_neuerlicherAuftrag .finanzstrafpruefung (tagNr 2027 1 1) false none = none := by decide

/-- Gründe nach Abs 3a Z 1 bis 7. -/
inductive GrundAbs3a where
  | nichtVomKontrollauftragUmfasst | amtshilfeOderEuZusammenarbeit | gegenberichtigungVerrechnungspreise
  | ueberpruefungVonNachrichten
  /-- Z 5 mit lit c: nur für die Beschwerdebegründung oder neue Tatsachen. -/
  | veranlassungVerwaltungsgericht (nurBegruendungOderNeueTatsachen : Bool)
  | nachZurueckverweisung | finstrg99Abs2
  | selbstanzeige
  deriving DecidableEq, Repr

/-- § 148 Abs 3a: Für Jahre mit Bescheid nach § 153d nur mit Zustimmung oder aus Z 1 bis 7 (Z 5 sind die lit c und d
    des Abs 3, die lit c mit ihrer Beschränkung). Eine Prüfung nach § 99 Abs 2 FinStrG fällt unter Z 6. `none`: § 148
    gilt nicht (§ 151).
    @key p148/abs3a/satz1
    @key p148/abs3a/z1
    @key p148/abs3a/z2
    @key p148/abs3a/z3
    @key p148/abs3a/z4
    @key p148/abs3a/z5
    @key p148/abs3a/z6
    @key p148/abs3a/z7 -/
def bao_auftragKontrolljahr (a : Pruefungsart) (zustimmung : Bool) (grund : Option GrundAbs3a) : Option Bool :=
  if a == .verbrauchsteuer then none
  else some (zustimmung || a == .finanzstrafpruefung ||
    (match grund with
     | none => false
     | some (.veranlassungVerwaltungsgericht nur) => nur
     | some _ => true))

theorem bao_kontrolljahr_grenzfaelle :
    bao_auftragKontrolljahr .aussenpruefung false none = some false ∧
    bao_auftragKontrolljahr .aussenpruefung true none = some true ∧
    bao_auftragKontrolljahr .aussenpruefung false (some .selbstanzeige) = some true ∧
    bao_auftragKontrolljahr .aussenpruefung false (some .finstrg99Abs2) = some true ∧
    bao_auftragKontrolljahr .aussenpruefung false (some (.veranlassungVerwaltungsgericht false)) = some false ∧
    bao_auftragKontrolljahr .aussenpruefung false (some (.veranlassungVerwaltungsgericht true)) = some true ∧
    bao_auftragKontrolljahr .finanzstrafpruefung false none = some true ∧
    bao_auftragKontrolljahr .verbrauchsteuer true none = none := by decide

/-- Alle Voraussetzungen zusammen: Die frühere Prüfung und das Jahr in der begleitenden Kontrolle werden je für sich
    geprüft. `none`: § 148 gilt nicht (§ 151). -/
def bao_auftragZulaessig (art : Pruefungsart) (auftragTag : Tag) (zustimmung zeitraumGeprueft kontrolljahr : Bool)
    (grund3 : Option GrundAbs3) (grund3a : Option GrundAbs3a) : Option Bool :=
  if art == .verbrauchsteuer then none
  else some
    ((!zeitraumGeprueft || bao_neuerlicherAuftrag art auftragTag zustimmung grund3 != some false) &&
      (!kontrolljahr || bao_auftragKontrolljahr art zustimmung grund3a == some true))

theorem bao_auftrag_zusammen_beispiele :
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 1) false false false none none = some true ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 1) false true false none none = some false ∧
    bao_auftragZulaessig .zahlungsfaehigkeit (tagNr 2027 1 1) false true false none none = some true ∧
    bao_auftragZulaessig .finanzstrafpruefung (tagNr 2027 1 1) false true false none none = some true ∧
    bao_auftragZulaessig .finanzstrafpruefung (tagNr 2027 1 1) false true true none none = some true ∧
    bao_auftragZulaessig .verbrauchsteuer (tagNr 2027 1 1) false true false none none = none ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 1) false false true none none = some false ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 1) false true true (some .neueAbgabenart) none = some false ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 1) false true true (some .neueAbgabenart)
      (some .selbstanzeige) = some true := by decide

/-! ## Ankündigung (§ 148 Abs 5) -/

/-- Wie die Ankündigung steht. -/
inductive Ankuendigung where
  /-- Unterbleiben erlaubt, der Zweck wäre vereitelt. -/
  | entbehrlich
  /-- Mindestens eine Woche vorher. -/
  | eineWocheVorher
  /-- Kürzer oder gar nicht; ‚tunlichst‘ macht das nicht schon zum Verstoß. -/
  | kuerzer
  /-- Ob der Zweck vereitelt würde, ist offen, und die Woche wurde nicht gewahrt. -/
  | offen
  /-- § 148 Abs 5 gilt für diese Prüfung nicht (§ 151, § 99 Abs 2 FinStrG). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 148 Abs 5: Stand der Ankündigung.
    @key p148/abs5 -/
def bao_ankuendigung (a : Pruefungsart) (angekuendigt : Option Tag) (beginn : Tag) (zweckVereitelt : Wertung) :
    Ankuendigung :=
  if a == .verbrauchsteuer || a == .finanzstrafpruefung then .nichtAnwendbar
  else if zweckVereitelt == .ja then .entbehrlich
  else if angekuendigt.any (fun t => decide (t + 7 ≤ beginn)) then .eineWocheVorher
  else if zweckVereitelt == .nein then .kuerzer else .offen

theorem bao_ankuendigung_grenzfaelle :
    bao_ankuendigung .aussenpruefung (some 100) 107 .nein = .eineWocheVorher ∧
    bao_ankuendigung .aussenpruefung (some 101) 107 .nein = .kuerzer ∧
    bao_ankuendigung .aussenpruefung none 107 .nein = .kuerzer ∧
    bao_ankuendigung .aussenpruefung none 107 .ja = .entbehrlich ∧
    bao_ankuendigung .aussenpruefung (some 101) 107 .offen = .offen ∧
    bao_ankuendigung .aussenpruefung (some 100) 107 .offen = .eineWocheVorher ∧
    bao_ankuendigung .zahlungsfaehigkeit none 107 .nein = .kuerzer ∧
    bao_ankuendigung .finanzstrafpruefung none 107 .nein = .nichtAnwendbar ∧
    bao_ankuendigung .verbrauchsteuer (some 100) 107 .nein = .nichtAnwendbar := by decide

/-! ## Schlussbesprechung und Bericht (§§ 149, 150) -/

/-- Was nach Ende der Prüfung geschehen kann. -/
structure Ergebnis149 where
  /-- Art der Prüfung. -/
  art : Pruefungsart
  /-- Das Ergebnis ändert keine ergangenen Bescheide. -/
  keineBescheidaenderung : Bool
  /-- Keine Abweichung gegenüber den Erklärungen. -/
  keineAbweichung : Bool
  /-- Eigenhändig unterfertigter Verzicht des Pflichtigen oder Vertreters. -/
  verzichtUnterschrieben : Bool
  /-- Vorgeladen und weder Pflichtiger noch Vertreter erschienen. -/
  trotzVorladungNiemand : Bool
  deriving Repr

/-- Was zur Schlussbesprechung gilt. -/
inductive Besprechung where
  | nichtAnwendbar | abzuhalten | kannEntfallen
  deriving DecidableEq, Repr

/-- § 149 Abs 1 und 2: Schlussbesprechung; sie kann entfallen (Ermessen), wenn sich keine Bescheidänderung oder keine
    Abweichung ergibt, bei eigenhändig unterfertigtem Verzicht oder wenn niemand erscheint.
    @key p149/abs1/satz1
    @key p149/abs2 -/
def bao_schlussbesprechung (e : Ergebnis149) : Besprechung :=
  if !bao_abschlussregelnGelten e.art then .nichtAnwendbar
  else if e.keineBescheidaenderung || e.keineAbweichung || e.verzichtUnterschrieben || e.trotzVorladungNiemand then
    .kannEntfallen
  else .abzuhalten

/-- Muster: Außenprüfung mit Änderung und Abweichung. -/
def bao_ergebnisMuster : Ergebnis149 :=
  { art := .aussenpruefung, keineBescheidaenderung := false, keineAbweichung := false,
    verzichtUnterschrieben := false, trotzVorladungNiemand := false }

theorem bao_schlussbesprechung_grenzfaelle :
    bao_schlussbesprechung bao_ergebnisMuster = .abzuhalten ∧
    bao_schlussbesprechung { bao_ergebnisMuster with keineBescheidaenderung := true } = .kannEntfallen ∧
    bao_schlussbesprechung { bao_ergebnisMuster with keineAbweichung := true } = .kannEntfallen ∧
    bao_schlussbesprechung { bao_ergebnisMuster with verzichtUnterschrieben := true } = .kannEntfallen ∧
    bao_schlussbesprechung { bao_ergebnisMuster with trotzVorladungNiemand := true } = .kannEntfallen ∧
    bao_schlussbesprechung { bao_ergebnisMuster with art := .verbrauchsteuer } = .nichtAnwendbar := by decide

/-- § 149 Abs 1 Satz 2 und 3: Die Ladung ist ordnungsgemäß, wenn Pflichtiger und (soweit ausgewiesen) Vertreter mit
    angemessener Frist vorgeladen sind, und über die Besprechung wird eine Niederschrift aufgenommen.
    @key p149/abs1/satz2
    @key p149/abs1/satz3 -/
def bao_ladung149 (pflichtigerGeladen vertreterAusgewiesen vertreterGeladen niederschrift : Bool)
    (fristAngemessen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (pflichtigerGeladen && (!vertreterAusgewiesen || vertreterGeladen) && niederschrift))
    fristAngemessen

theorem bao_ladung149_beispiele :
    bao_ladung149 true false false true .ja = .ja ∧ bao_ladung149 true true false true .ja = .nein ∧
    bao_ladung149 true true true true .ja = .ja ∧ bao_ladung149 false false false true .ja = .nein ∧
    bao_ladung149 true false false false .ja = .nein ∧ bao_ladung149 true false false true .offen = .offen := by decide

/-- § 150: Über das Ergebnis ist schriftlich zu berichten und eine Abschrift zu übermitteln.
    `none`: § 150 gilt nicht (§ 147 Abs 2, § 151).
    @key p150/t1/satz1
    @key p150/t1/satz2 -/
def bao_berichtUndAbschrift (a : Pruefungsart) : Option Bool :=
  if bao_abschlussregelnGelten a then some true else none

theorem bao_bericht150_beispiele :
    bao_berichtUndAbschrift .aussenpruefung = some true ∧ bao_berichtUndAbschrift .finanzstrafpruefung = some true ∧
    bao_berichtUndAbschrift .zahlungsfaehigkeit = none ∧ bao_berichtUndAbschrift .verbrauchsteuer = none := by decide

end AustrianLawLean.BAO.Aussenpruefung147
