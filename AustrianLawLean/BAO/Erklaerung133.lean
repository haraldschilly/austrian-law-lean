import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Zahlungsfolgen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenerklärungen: wer, wie, bis wann (§§ 133 bis 137 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 133 (`NOR40246293`)
seit 20. Juli 2022, § 134 (`NOR40263545`) seit 20. Juli 2024, § 134a (`NOR40258397`) seit 1. Jänner 2024, § 135
(`NOR40043933`), § 136 (`NOR40034351`), § 137 (`NOR12056397`). Vorfassung (historisch): § 134 (`NOR40254849`).

Ab wann was gilt (§ 323 BAO): § 134a ist erstmals auf Erklärungen für Veranlagungszeiträume anzuwenden, die nach dem
31. Dezember 2022 enden (Abs 77 und 82). § 134 Abs 2 in der heutigen Fassung gilt seit dem Tag nach der Kundmachung des
BGBl. I Nr. 113/2024 (Abs 83); die Vorfassung sagte ‚nicht stattgegeben‘ statt ‚abgewiesen‘, die Nachfrist von
mindestens einer Woche gab es auch damals.

Geltungsgrenze des § 134 Abs 1: Die Fristen April und Juni samt der Feststellung der Einkünfte (§ 188) stehen in der am
1. Jänner 2010 geltenden Fassung (`NOR40104658`); davor lautete die Vorschrift anders (bis mindestens Juni 2002 Ende März
ohne elektronische Verlängerung, `NOR12043908`; um 2004 ohne die Feststellung, `NOR40047409`). Das Modell rechnet ab dem
Veranlagungsjahr 2009 (Frist 2010); frühere Jahre sind nicht erfasst.

## Quotenregelungsverordnung (BGBl. II Nr. 370/2023, Gesetzesnummer `20012431`)

Verordnung nach § 134a Abs 5 BAO; § 1 (`NOR40262391`), § 4 (`NOR40257597`), § 6 (`NOR40262395`), Fassung vom 26. Dezember
2026. Die Prozentsätze sind Anteile aller Quotenerklärungen eines Vertreters bei einem Finanzamt (§ 4 Abs 1), nicht einer
einzelnen Person zugewiesen; für Erklärungen mit betrieblicher Feststellung gilt aber: 100 % bis 31. Jänner (§ 4 Abs 3),
daher muss jede davon bis dahin eingereicht sein.

* **§ 4 Abs 2 Z 1 QuotenRV:** „a) bis zum 31. Oktober (Abgabetermin 1): 20% der Quotenerklärungen; b) bis zum 30. November (Abgabetermin 2): 40% der Quotenerklärungen.“
* **§ 4 Abs 2 Z 2 QuotenRV:** „a) bis zum 31. Jänner (Abgabetermin 3): 60% der Quotenerklärungen; b) bis zum letzten Tag im Februar (Abgabetermin 4): 80% der Quotenerklärungen; c) bis zum 31. März (Abgabetermin 5): 100% der Quotenerklärungen.“
* **§ 4 Abs 3 Satz 1 QuotenRV:** „Von den Quotenerklärungen, die eine Abgabenerklärung für die Feststellung betrieblicher Einkünfte enthalten, sind mindestens 50% bis zum Abgabetermin 2 und 100% bis zum Abgabetermin 3 einzureichen.“

Zitate:
* **§ 133 Abs 1 Satz 1 BAO:** „Die Abgabenvorschriften bestimmen, wer zur Einreichung einer Abgabenerklärung verpflichtet ist.“
* **§ 133 Abs 1 Satz 2 BAO:** „Zur Einreichung ist ferner verpflichtet, wer hiezu von der Abgabenbehörde aufgefordert wird.“
* **§ 133 Abs 1 Satz 3 BAO:** „Die Aufforderung kann auch durch Zusendung von Vordrucken der Abgabenerklärungen erfolgen.“
* **§ 133 Abs 2 Satz 1 BAO:** „Sind amtliche Vordrucke für Abgabenerklärungen aufgelegt, so sind die Abgabenerklärungen unter Verwendung dieser Vordrucke abzugeben.“
* **§ 133 Abs 2 Satz 2 BAO:** „Soweit Abgabenerklärungen, für die die Einreichung im Wege automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise zugelassen ist, in einer solchen Weise eingereicht werden, entfällt die Verpflichtung zur Verwendung der amtlichen Vordrucke.“
* **§ 133 Abs 2 Satz 3 BAO:** „Die Versicherungsnummer (§ 30c Abs. 1 Z 1 ASVG), die Firmenbuchnummer (§ 30 Firmenbuchgesetz) und die Melderegisterzahl (§ 16 Meldegesetz 1991), sofern diese bekannt ist, sind anzugeben, wenn dies für die Abgabenerklärungen vorgesehen ist.“
* **§ 134 Abs 1 Satz 1 BAO:** „Die Abgabenerklärungen für die Einkommensteuer, die Körperschaftsteuer, die Umsatzsteuer sowie für die Feststellung der Einkünfte (§ 188) sind bis zum Ende des Monates April jeden Folgejahres einzureichen.“
* **§ 134 Abs 1 Satz 2 BAO:** „Diese Abgabenerklärungen sind bis Ende des Monates Juni einzureichen, wenn die Übermittlung elektronisch erfolgt.“
* **§ 134 Abs 1 Satz 3 BAO:** „Der Bundesminister für Finanzen kann diese Fristen bei Vorliegen außergewöhnlicher Umstände, die eine längere Frist rechtfertigen, mit Verordnung erstrecken.“
* **§ 134 Abs 2 Satz 1 BAO:** „Die Abgabenbehörde kann im Einzelfall auf begründeten Antrag die in Abgabenvorschriften bestimmte Frist zur Einreichung einer Abgabenerklärung verlängern.“
* **§ 134 Abs 2 Satz 2 BAO:** „Wird ein Antrag auf Verlängerung der Frist zur Einreichung der Abgabenerklärung abgewiesen, so ist für die Einreichung der Abgabenerklärung eine Nachfrist von mindestens einer Woche zu setzen.“
* **§ 134a Abs 1 Satz 1 BAO:** „Abgabenerklärungen im Sinne des § 134 Abs. 1 sowie Jahresabgabenerklärungen für die Kraftfahrzeugsteuer, die Elektrizitätsabgabe, die Erdgasabgabe und die Kohleabgabe von Abgabepflichtigen, die einen berufsmäßigen Parteienvertreter mit aufrechter Vertretungsvollmacht mit der Einreichung von Abgabenerklärungen beauftragt haben, können im Rahmen einer automationsunterstützten Quotenregelung spätestens bis zum 31. März des auf den Veranlagungszeitraum zweitfolgenden Kalenderjahres eingereicht werden.“
* **§ 134a Abs 1 Satz 2 BAO:** „An die Stelle eines berufsmäßigen Parteienvertreters kann auch ein berechtigter Revisionsverband gemäß § 19 des Genossenschaftsrevisionsgesetzes 1997 – GenRevG 1997, BGBl. I Nr. 127/1997, treten.“
* **§ 134a Abs 1 Satz 3 BAO:** „Wird diese Frist in Anspruch genommen, sind § 134 und § 135 nicht anzuwenden.“
* **§ 134a Abs 2 BAO:** „Abs. 1 ist auf Einkommensteuererklärungen, mit denen ausschließlich Einkünfte im Sinne des § 2 Abs. 3 Z 4 EStG 1988 erklärt werden, für die die Einkommensteuer durch Abzug vom Arbeitslohn (Lohnsteuer) erhoben wurde oder zu erheben gewesen wäre, nicht anzuwenden.“
* **§ 134a Abs 3 Satz 1 BAO:** „Die Frist bis zum 31. März des auf den Veranlagungszeitraum zweitfolgenden Kalenderjahres kann vom zuständigen Finanzamt einheitlich für alle bei diesem von einem berufsmäßigen Parteienvertreter oder berechtigten Revisionsverband im Rahmen der automationsunterstützten Quotenregelung noch einzureichenden Abgabenerklärungen bis zum 30. Juni des auf den Veranlagungszeitraum zweitfolgenden Kalenderjahres verlängert werden.“
* **§ 134a Abs 3 Satz 2 BAO:** „In diesem Fall sind § 134 und § 135 nicht anzuwenden.“
* **§ 134a Abs 4 BAO:** „Der Bundesminister für Finanzen kann die in Abs. 1 und Abs. 3 genannten Fristen bei Vorliegen außergewöhnlicher Umstände, die eine längere Frist rechtfertigen, mit Verordnung erstrecken.“
* **§ 134a Abs 5 Satz 1 BAO:** „Der Bundesminister für Finanzen hat mit Verordnung festzulegen:“
* **§ 134a Abs 5 Z 1 BAO:** „wer als berufsmäßiger Parteienvertreter im Sinne des Abs. 1 gilt,“
* **§ 134a Abs 5 Z 2 BAO:** „die elektronische Anmeldung von Steuernummern zur Quotenregelung und die Abmeldung von Steuernummern von der Quotenregelung,“
* **§ 134a Abs 5 Z 3 BAO:** „die prozentuelle Einreichung der Abgabenerklärungen zu bestimmten Abgabeterminen vor Ablauf der in Abs. 1 festgelegten Frist,“
* **§ 134a Abs 5 Z 4 BAO:** „die anlassbezogene Abberufung von Abgabenerklärungen im Rahmen der Quotenregelung und“
* **§ 134a Abs 5 Z 5 BAO:** „geeignete Maßnahmen bei Nichteinhaltung der Abgabetermine im Rahmen der Quotenregelung durch den berufsmäßigen Parteienvertreter oder berechtigten Revisionsverband.“
* **§ 136 BAO:** „Wenn in Abgabenerklärungen Wertangaben zu machen sind und der angegebene Wert vom Regelfall (Nennwert, Kurswert, Anschaffungs- oder Herstellungskosten) abweicht, hat der Abgabepflichtige auf Verlangen der Abgabenbehörde die Tatsachen anzuführen, die für den in der Abgabenerklärung ausgewiesenen Wert maßgebend waren.“
* **§ 137 Satz 1 BAO:** „Abgabepflichtige, die gemäß §§ 124 oder 125 zur Führung von Büchern verpflichtet sind oder Bücher ohne gesetzliche Verpflichtung führen, haben, sofern die Abgabenvorschriften nicht anderes bestimmen, auf Verlangen eine Abschrift der Vermögensübersicht (Jahresabschluß, Bilanz) und der Gewinn- und Verlustrechnung einzureichen.“
* **§ 137 Satz 2 BAO:** „Liegen Jahresberichte (Geschäftsberichte) oder Treuhandberichte (Wirtschaftsprüfungsberichte) vor, so sind auch diese auf Verlangen einzureichen.“
* **§ 135 Satz 2 BAO:** „Dies gilt sinngemäß, wenn nach den Abgabenvorschriften die Selbstberechnung einer Abgabe einem abgabenrechtlich Haftungspflichtigen obliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 26. Dezember 2026: `ris.py judikatur "BAO §134" --gericht Vwgh` (30 Treffer, Rechtssätze; ausgewählte
gelesen), `"BAO §135"` (119 Treffer, zehn gelesen). Zu § 133 und §§ 136, 137 nicht abgefragt; andere Gerichte und
Entscheidungstexte nicht durchsucht.
* **VwGH 1930/74** (ECLI:AT:VWGH:1975:1974001930.X02), ebenso 3411/79: »Der bloße Hinweis auf allgemeine Umstände (wie zB Mehrbelastung und Umstellungsschwierigkeiten iZm der Einführung der Mehrwertsteuer) ist kein begründeter Antrag iSd § 134 Abs2 BAO.« — ob ein Antrag begründet ist, ist Eingabe (`Antrag134.unerledigt`).
* **VwGH 91/13/0116** (ECLI:AT:VWGH:1992:1991130116.X01): »Ein Antrag auf Fristverlängerung iSd § 134 Abs 2 erster Satz BAO ist begrifflich nur innerhalb offener Frist möglich.«
* **VwGH Ro 2014/17/0036** (ECLI:AT:VWGH:2016:RO2014170036.J03): »Eine Verspätung ist dann entschuldbar, wenn der Abgabepflichtige die Versäumung der Frist zur Einreichung einer Abgabenerklärung weder vorsätzlich noch fahrlässig herbeigeführt hat.« — die Entschuldbarkeit ist Eingabe des Zuschlags.
* **VwGH Ra 2025/13/0016** (ECLI:AT:VWGH:2025:RA2025130016.L04): »Die Festsetzung von Verspätungszuschlägen liegt dem Grunde und der Höhe nach im Ermessen«.
* **VwGH 2010/17/0053** (ECLI:AT:VWGH:2010:2010170053.X03): »kann sie mit der Zulässigkeit der Einreichung der Abgabenerklärung bis zu dem von ihr vorgeschlagenen Endtermin rechnen« — wer innerhalb der offenen Frist um Verlängerung ansuchte und noch keine Erledigung hat (`Antrag134.unerledigt`).
* **VwGH 2006/15/0308** (ECLI:AT:VWGH:2007:2006150308.X02): »Die Verlängerung einer Frist setzt einen vor deren Ablauf gestellten Antrag voraus« — ein später Antrag verlängert von selbst nichts; eine dennoch bewilligte Verlängerung wirkt nach ECLI:AT:VWGH:2007:2006150308.X06 trotzdem.
* **VwGH 2006/15/0092** (ECLI:AT:VWGH:2010:2006150092.X01): »Erlaßmäßige Zufristungen führen zu keiner Änderung der gesetzlichen Erklärungsfrist« (zur Fassung 1972). Eine Verordnung nach § 134 Abs 1 Satz 3 ist im Modell Eingabe.
* **VwGH 2010/17/0053** (ECLI:AT:VWGH:2010:2010170053.X02): »besteht generell für alle Abgabenerklärungsfristen« zu § 134 Abs 2.

## Spannungen

**Wortlautfragen:**
* § 134a Abs 1 Satz 3 nimmt § 134 und § 135 aus, ‚wird diese Frist in Anspruch genommen‘. Ob das auch gilt, wenn die
  Frist der Quote versäumt wird, sagt der Satz nicht. Die Funktion für den Zuschlag gibt dann ‚offen‘.
* § 134 Abs 2 verlangt die Nachfrist, wenn der Antrag ‚abgewiesen‘ wird. Ob eine nur teilweise Bewilligung eine
  Abweisung ist, sagt der Text nicht.

## Befunde

* **Papier bis Ende April, elektronisch bis Ende Juni des Folgejahres (`bao_erklaerungsfrist_grenzfaelle`):** Fällt das
  Ende auf einen freien Tag, endet die Frist am nächsten Werktag (§ 108 Abs 3).
* **Mit Vertreter in der Quote bis 31. März des zweitfolgenden Jahres, bei betrieblicher Feststellung schon bis 31. Jänner
  (`bao_quotenfrist_grenzfaelle`, `bao_quotenanteil_beispiele`).**
* **Wird die Verlängerung abgewiesen, verkürzt das die gesetzliche Frist nicht (`bao_nachfrist_grenzfaelle`).**

## Annahmen

* Der Veranlagungszeitraum ist das Kalenderjahr. Freie Tage liefert der Kalender des Aufrufers.
* Auf Papier darf nach den Abgabenvorschriften (etwa § 42 Abs 1 EStG 1988) nur abgegeben werden, wenn die elektronische
  Übermittlung unzumutbar ist; das rechnet dieses Modul nicht, es rechnet nur die Frist je Übermittlungsart.
* Die Termine der Quotenregelungsverordnung werden wie die Fristen nach § 108 Abs 3 verschoben. Eine Erstreckung nach
  § 134a Abs 4 betrifft die Fristen des § 134a Abs 1 und 3, nicht die Termine der Verordnung.
* Die Nachfrist zählt ab Bekanntgabe der Abweisung (§ 109 BAO); von wann die Woche zu rechnen ist, sagt § 134 Abs 2 nicht.
* Die Fristen nach § 134 und § 134a sind Einreichungsfristen; die Verschiebung nach § 108 Abs 3 gilt für ihr Ende. Als Tag
  der Einreichung wird der Tag eingegeben, der zählt (bei der Post die Aufgabe, § 108 Abs 4 BAO, `BAO.Fristen`).
* Die Frühjahr-2020-Unterbrechung des § 323c Abs 1 BAO betrifft nur Fristen im Rechtsmittelverfahren, nicht die
  Fristen dieses Moduls.

## Nicht modelliert

* Welche Abgabenvorschrift eine Erklärung verlangt, Verordnungen zur Erstreckung (nur ihr neues Ende ist Eingabe), aus
  der Quotenregelungsverordnung die Anmeldung und Abmeldung, das Ausscheiden (§§ 2, 3, 5 und 7) und die Zwangsstrafen,
  sowie die Vordrucke.
* Ob ein Antrag auf Verlängerung als begründet gilt, ist Eingabe.

@nicht-modelliert 10003940/p135/t1/satz2: Sinngemäße Geltung für Haftungspflichtige, die selbst berechnen; die Bemessung (`bao_zuschlagsBasis`) hängt nicht davon ab, wer berechnet.
@nicht-modelliert 10003940/p134a/abs5/satz1: Verordnungsauftrag an den Bundesminister für Finanzen.
@nicht-modelliert 10003940/p134a/abs5/z1: Gegenstand der Verordnung.
@nicht-modelliert 10003940/p134a/abs5/z2: Gegenstand der Verordnung.
@nicht-modelliert 10003940/p134a/abs5/z3: Gegenstand der Verordnung.
@nicht-modelliert 10003940/p134a/abs5/z4: Gegenstand der Verordnung.
@nicht-modelliert 10003940/p134a/abs5/z5: Gegenstand der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133 bis 137, 135 Satz 2 BAO, Quotenregelungsverordnung | `bao_erklaerungsfrist_grenzfaelle`, `bao_quotenfrist_grenzfaelle`, `bao_nachfrist_grenzfaelle`, `bao_quoteVerfehlt_beispiele`, `bao_zuschlag_nach_frist`

namespace AustrianLawLean.BAO.Erklaerung133

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr verschiebe maxVerschiebung)
open AustrianLawLean.BAO.Fristen (fristEnde)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BAO.Zahlungsfolgen (Ebene Rahmen zuschlag)

/-! ## Wer muss eine Erklärung abgeben, in welcher Form (§ 133) -/

/-- § 133 Abs 1: Pflicht zur Einreichung: nach der Abgabenvorschrift, nach Aufforderung der Behörde, auch durch
    Zusendung von Vordrucken.
    @key 10003940/p133/abs1/satz1
    @key 10003940/p133/abs1/satz2
    @key 10003940/p133/abs1/satz3 -/
def bao_erklaerungspflicht (nachAbgabenvorschrift aufgefordert vordruckZugesandt : Bool) : Bool :=
  nachAbgabenvorschrift || aufgefordert || vordruckZugesandt

theorem bao_erklaerungspflicht_quellen :
    bao_erklaerungspflicht true false false = true ∧ bao_erklaerungspflicht false true false = true ∧
    bao_erklaerungspflicht false false true = true ∧ bao_erklaerungspflicht false false false = false := by decide

/-- § 133 Abs 2 Satz 1 und 2: Ist die Form gewahrt? Sind amtliche Vordrucke aufgelegt, müssen sie verwendet werden,
    außer die Erklärung wird auf einem dafür zugelassenen elektronischen oder sonstigen Weg eingereicht.
    @key 10003940/p133/abs2/satz1
    @key 10003940/p133/abs2/satz2 -/
def bao_formGewahrt (vordruckAufgelegt vordruckVerwendet aufZugelassenemWegEingereicht : Bool) : Bool :=
  !vordruckAufgelegt || vordruckVerwendet || aufZugelassenemWegEingereicht

theorem bao_erklaerungsform_beispiele :
    bao_formGewahrt true false false = false ∧ bao_formGewahrt true true false = true ∧
    bao_formGewahrt true false true = true ∧ bao_formGewahrt false false false = true := by decide

/-- Angaben nach § 133 Abs 2 Satz 3. -/
inductive Angabe133 where
  | versicherungsnummer | firmenbuchnummer | melderegisterzahl
  deriving DecidableEq, Repr

/-- § 133 Abs 2 Satz 3: Welche Kennzahlen anzugeben sind, wenn die Erklärung sie vorsieht; die Melderegisterzahl nur,
    wenn sie bekannt ist.
    @key 10003940/p133/abs2/satz3 -/
def bao_angaben133 (vorgesehen melderegisterzahlBekannt : Bool) : List Angabe133 :=
  if vorgesehen then
    [.versicherungsnummer, .firmenbuchnummer] ++ (if melderegisterzahlBekannt then [.melderegisterzahl] else [])
  else []

theorem bao_angaben133_beispiele :
    bao_angaben133 true true = [.versicherungsnummer, .firmenbuchnummer, .melderegisterzahl] ∧
    bao_angaben133 true false = [.versicherungsnummer, .firmenbuchnummer] ∧ bao_angaben133 false true = [] := by
  decide

/-! ## Die Frist (§ 134 Abs 1) -/

/-- Art der Erklärung. -/
inductive Erklaerungsart where
  | einkommensteuer | koerperschaftsteuer | umsatzsteuer | feststellung188
  /-- Jede andere Erklärung: ihre Frist steht in der jeweiligen Abgabenvorschrift. -/
  | andere
  deriving DecidableEq, Repr

/-- Spätester Tag von zwei. -/
def bao_spaeter (a b : Tag) : Tag := if a ≤ b then b else a

/-- § 134 Abs 1: letzter Tag der Einreichung für den Veranlagungszeitraum `jahr`: Ende April des Folgejahres, bei
    elektronischer Übermittlung Ende Juni, nach § 108 Abs 3 verschoben; eine Verordnung kann nur verlängern.
    `none`: Die Frist steht nicht in § 134, oder das Veranlagungsjahr liegt vor 2009 (Vorfassungen, nicht erfasst).
    @key 10003940/p134/abs1/satz1
    @key 10003940/p134/abs1/satz2
    @key 10003940/p134/abs1/satz3 -/
def bao_erklaerungsfrist (k : Kalender) (art : Erklaerungsart) (jahr : Nat) (elektronisch : Bool)
    (verordnungBis : Option Tag) : Option Tag :=
  if art == .andere || jahr < 2009 then none else
    let regel := verschiebe k maxVerschiebung (tagNr (jahr + 1) (if elektronisch then 6 else 4) 30)
    match verordnungBis with
    | none => some regel
    | some v => some (bao_spaeter regel v)

/-- Für 2026: Papier bis Freitag 30. April 2027, elektronisch bis Mittwoch 30. Juni 2027. Für 2027 wäre der
    30. April 2028 ein Sonntag, der 1. Mai ein Feiertag, daher Dienstag 2. Mai 2028 (mit diesem freien Tag im Kalender).
    Eine Verordnung mit früherem Ende verkürzt nichts. Für 2008 wird nichts gerechnet, für 2009 schon. -/
theorem bao_erklaerungsfrist_grenzfaelle :
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2026 false none = some (tagNr 2027 4 30) ∧
    bao_erklaerungsfrist kalender2026 .umsatzsteuer 2026 true none = some (tagNr 2027 6 30) ∧
    bao_erklaerungsfrist { freieTage := [tagNr 2028 5 1] } .koerperschaftsteuer 2027 false none =
      some (tagNr 2028 5 2) ∧
    bao_erklaerungsfrist kalender2026 .feststellung188 2026 false (some (tagNr 2027 5 31)) = some (tagNr 2027 5 31) ∧
    bao_erklaerungsfrist kalender2026 .feststellung188 2026 false (some (tagNr 2027 4 1)) = some (tagNr 2027 4 30) ∧
    bao_erklaerungsfrist kalender2026 .andere 2026 true none = none ∧
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2008 true none = none ∧
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2009 false none = some (tagNr 2010 4 30) := by decide

/-! ## Verlängerung auf Antrag, Nachfrist (§ 134 Abs 2) -/

/-- Was die Behörde mit dem Antrag auf Verlängerung getan hat. -/
inductive Antrag134 where
  /-- Kein Antrag. -/
  | keiner
  /-- Verlängert bis zu diesem Tag. -/
  | bewilligtBis (bis_ : Tag)
  /-- Nur teilweise verlängert, bis zu diesem Tag. -/
  | teilweiseBis (bis_ : Tag)
  /-- Abgewiesen, bekanntgegeben am `bekannt`; `nachfrist` ist das Ende der gesetzten Nachfrist. -/
  | abgewiesen (bekannt : Datum) (nachfrist : Option Tag)
  /-- Noch nicht erledigt: am `gestellt` beantragt, vorgeschlagenes Ende `vorgeschlagen`; `begruendet`: Ist der Antrag
      begründet (§ 134 Abs 2 Satz 1)? -/
  | unerledigt (gestellt vorgeschlagen : Tag) (begruendet : Wertung)
  deriving Repr

/-- Was über das Ende der Frist gesagt werden kann. -/
inductive Fristende134 where
  /-- Die Frist endet an diesem Tag. -/
  | am (tag : Tag)
  /-- Sie endet nicht früher; ob und wie viel später, ist offen. -/
  | fruehestens (tag : Tag)
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 134 Abs 2 Satz 2: Muss eine Nachfrist gesetzt werden?
    @key 10003940/p134/abs2/satz2 -/
def bao_nachfristPflicht : Antrag134 → Wertung
  | .abgewiesen .. => .ja
  | .teilweiseBis .. => .offen
  | _ => .nein

/-- § 134 Abs 2: Reicht die gesetzte Nachfrist? Mindestens eine Woche ab Bekanntgabe der Abweisung.
    @key 10003940/p134/abs2/satz2 -/
def bao_nachfristGenuegt (k : Kalender) (bekannt : Datum) (nachfrist : Tag) : Bool :=
  decide (fristEnde k (.wochen 1) bekannt ≤ nachfrist)

/-- § 134 Abs 2: das Fristende nach dem Antrag. Eine Abweisung verkürzt die gesetzliche Frist nicht: Wird sie vor dem
    Ende der Frist bekanntgegeben, endet diese nicht früher als `regel`; ohne ausreichende Nachfrist sagt der Text nicht,
    wann später. Ein vor Ablauf gestellter, noch unerledigter begründeter Antrag trägt bis zum vorgeschlagenen Ende
    (VwGH 2010/17/0053); ein unbegründeter (VwGH 1930/74) oder verspäteter Antrag trägt nichts. Bei nur teilweiser
    Bewilligung ist offen, ob noch eine Nachfrist zu setzen ist.
    @key 10003940/p134/abs2/satz1 -/
def bao_fristNachAntrag (k : Kalender) (regel : Tag) : Antrag134 → Fristende134
  | .keiner => .am regel
  | .bewilligtBis b => .am (bao_spaeter regel b)
  | .teilweiseBis b => .fruehestens (bao_spaeter regel b)
  | .unerledigt gestellt vorgeschlagen begruendet =>
    if regel < gestellt then .am regel
    else match begruendet with
      | .ja => .am (bao_spaeter regel vorgeschlagen)
      | .nein => .am regel
      | .offen => .fruehestens regel
  | .abgewiesen bekannt n =>
    let ohne : Fristende134 :=
      if tagNr bekannt.jahr bekannt.monat bekannt.tag ≤ regel then .fruehestens regel else .offen
    match n with
    | none => ohne
    | some t => if bao_nachfristGenuegt k bekannt t then .am (bao_spaeter regel t) else ohne

/-- Abweisung bekanntgegeben Montag 3. Mai 2027: Eine Woche endet Montag 10. Mai. Eine Nachfrist bis 10. Mai genügt, bis
    9. Mai nicht. Ist die Frist bei Bekanntgabe noch offen (hier bis 30. Juni), endet sie nicht früher. Eine Bewilligung
    verlängert, verkürzt aber nicht. -/
theorem bao_nachfrist_grenzfaelle :
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ (some (tagNr 2027 5 10))) =
      .am (tagNr 2027 5 10) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ (some (tagNr 2027 5 9))) = .offen ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ none) = .offen ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 6 30) (.abgewiesen ⟨2027, 3, 1⟩ none) =
      .fruehestens (tagNr 2027 6 30) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 4, 30⟩ none) =
      .fruehestens (tagNr 2027 4 30) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.bewilligtBis (tagNr 2027 6 1)) = .am (tagNr 2027 6 1) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.bewilligtBis (tagNr 2027 4 1)) = .am (tagNr 2027 4 30) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.teilweiseBis (tagNr 2027 5 15)) =
      .fruehestens (tagNr 2027 5 15) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) .keiner = .am (tagNr 2027 4 30) ∧
    bao_nachfristPflicht (.abgewiesen ⟨2027, 5, 3⟩ none) = .ja ∧ bao_nachfristPflicht (.bewilligtBis 0) = .nein ∧
    bao_nachfristPflicht (.teilweiseBis 0) = .offen ∧ bao_nachfristPflicht .keiner = .nein ∧
    bao_nachfristPflicht (.unerledigt 0 1 .ja) = .nein := by decide

/-- Unerledigter Antrag: innerhalb der Frist (letzter Tag zählt) bis zum vorgeschlagenen Ende, einen Tag später nichts
    (VwGH 2010/17/0053 und 2006/15/0308); ohne Begründung nichts, bei offener Begründung nicht früher. -/
theorem bao_unerledigt_grenzfaelle :
    bao_fristNachAntrag kalender2026 100 (.unerledigt 100 130 .ja) = .am 130 ∧
    bao_fristNachAntrag kalender2026 100 (.unerledigt 101 130 .ja) = .am 100 ∧
    bao_fristNachAntrag kalender2026 100 (.unerledigt 50 80 .ja) = .am 100 ∧
    bao_fristNachAntrag kalender2026 100 (.unerledigt 50 130 .nein) = .am 100 ∧
    bao_fristNachAntrag kalender2026 100 (.unerledigt 50 130 .offen) = .fruehestens 100 := by decide

/-! ## Quotenregelung (§ 134a) -/

/-- Erklärungen, die in die Quote können. -/
inductive Quotenerklaerung where
  | einkommensteuer | koerperschaftsteuer | umsatzsteuer | feststellung188
  | kraftfahrzeugsteuer | elektrizitaetsabgabe | erdgasabgabe | kohleabgabe
  deriving DecidableEq, Repr

/-- Die Angaben zur Quotenregelung. -/
structure Quote where
  /-- Die Erklärung. -/
  art : Quotenerklaerung
  /-- Veranlagungsjahr. -/
  jahr : Nat
  /-- Ein berufsmäßiger Parteienvertreter oder berechtigter Revisionsverband mit aufrechter Vollmacht ist mit der
      Einreichung beauftragt. -/
  vertreterBeauftragt : Bool
  /-- Die Steuernummer ist zur Quote angemeldet. -/
  angemeldet : Bool
  /-- Die Erklärung wurde aus der Quote abberufen. -/
  abberufen : Bool
  /-- Einkommensteuererklärung, mit der ausschließlich lohnsteuerpflichtige Einkünfte aus nichtselbständiger Arbeit
      erklärt werden. -/
  nurLohnsteuereinkuenfte : Bool
  /-- Das Finanzamt hat einheitlich bis 30. Juni verlängert. -/
  verlaengert : Bool
  /-- Die Quotenerklärung enthält eine Erklärung zur Feststellung betrieblicher Einkünfte. -/
  betrieblicheFeststellung : Bool
  deriving Repr

/-- § 134a Abs 1 und 2: Steht die Quote offen? Nicht für reine Lohnsteuerfälle. § 134a ist erst auf Veranlagungszeiträume
    anzuwenden, die nach dem 31. Dezember 2022 enden (§ 323 Abs 77 und 82); für frühere (`none`) sagt das Modell nichts.
    @key 10003940/p134a/abs1/satz1
    @key 10003940/p134a/abs1/satz2
    @key 10003940/p134a/abs2 -/
def bao_quoteOffen (q : Quote) : Option Bool :=
  if q.jahr < 2023 then none
  else some (q.vertreterBeauftragt && q.angemeldet && !q.abberufen &&
    !(q.art == .einkommensteuer && q.nurLohnsteuereinkuenfte))

/-- Die fünf Abgabetermine der Quotenregelung. -/
inductive Abgabetermin where
  | eins | zwei | drei | vier | fuenf
  deriving DecidableEq, Repr

/-- § 4 Abs 2 der Quotenregelungsverordnung: Tag des Abgabetermins für den Veranlagungszeitraum `jahr`, nach § 108 Abs 3
    BAO verschoben. -/
def bao_abgabetermin (k : Kalender) (jahr : Nat) (t : Abgabetermin) : Tag :=
  verschiebe k maxVerschiebung
    (match t with
     | .eins => tagNr (jahr + 1) 10 31
     | .zwei => tagNr (jahr + 1) 11 30
     | .drei => tagNr (jahr + 2) 1 31
     | .vier => tagNr (jahr + 2) 3 1 - 1
     | .fuenf => tagNr (jahr + 2) 3 31)

/-- § 4 Abs 2 und 3 der Quotenregelungsverordnung: Mindestanteil in Prozent, der bis zum Termin eingereicht sein muss;
    für Erklärungen mit betrieblicher Feststellung nennt Abs 3 nur die Termine 2 und 3. `none`: kein Anteil genannt. -/
def bao_quotenanteil (betrieblich : Bool) : Abgabetermin → Option Nat
  | .eins => if betrieblich then none else some 20
  | .zwei => some (if betrieblich then 50 else 40)
  | .drei => some (if betrieblich then 100 else 60)
  | .vier => if betrieblich then none else some 80
  | .fuenf => if betrieblich then none else some 100

set_option maxRecDepth 100000 in
/-- Für 2025: 31. Oktober 2026 ist ein Samstag (Montag, 2. November), der letzte Februartag 2027 ein Sonntag. -/
theorem bao_quotenanteil_beispiele :
    bao_quotenanteil false .eins = some 20 ∧ bao_quotenanteil false .zwei = some 40 ∧
    bao_quotenanteil false .drei = some 60 ∧ bao_quotenanteil false .vier = some 80 ∧
    bao_quotenanteil false .fuenf = some 100 ∧ bao_quotenanteil true .zwei = some 50 ∧
    bao_quotenanteil true .drei = some 100 ∧ bao_quotenanteil true .eins = none ∧
    bao_quotenanteil true .vier = none ∧ bao_quotenanteil true .fuenf = none ∧
    bao_abgabetermin kalender2026 2025 .eins = tagNr 2026 11 2 ∧
    bao_abgabetermin kalender2026 2025 .zwei = tagNr 2026 11 30 ∧
    bao_abgabetermin kalender2026 2025 .drei = tagNr 2027 2 1 ∧
    bao_abgabetermin kalender2026 2025 .vier = tagNr 2027 3 1 ∧
    bao_abgabetermin kalender2026 2025 .fuenf = tagNr 2027 3 31 := by decide

/-- Termine ohne Verschiebung, für 2027: Alle vier fallen auf Werktage (Februar 2029 hat 28 Tage). -/
theorem bao_abgabetermin_unverschoben :
    bao_abgabetermin { freieTage := [] } 2027 .eins = tagNr 2028 10 31 ∧
    bao_abgabetermin { freieTage := [] } 2027 .zwei = tagNr 2028 11 30 ∧
    bao_abgabetermin { freieTage := [] } 2027 .drei = tagNr 2029 1 31 ∧
    bao_abgabetermin { freieTage := [] } 2027 .vier = tagNr 2029 2 28 := by decide

/-- Was das Finanzamt tut, wenn die Quote zu einem Termin nicht vollständig erfüllt ist. -/
inductive Quotenfolge where
  /-- Verwarnung des Vertreters. -/
  | verwarnung
  /-- Androhung der Abberufung aller noch einzureichenden Erklärungen. -/
  | androhungAbberufung
  /-- Abberufung mit Frist bis zu diesem Termin. -/
  | abberufungBis (termin : Abgabetermin)
  /-- Einheitliche Nachfrist bis 30. Juni des zweitfolgenden Jahres samt Abberufung. -/
  | nachfristUndAbberufungBisJuni
  deriving DecidableEq, Repr

/-- § 6 der Quotenregelungsverordnung: die Folge eines verfehlten Termins. `malInFolge` zählt die aufeinanderfolgenden
    Verfehlungen samt dieser; `schonAbberufen`: nach der jeweils vorangehenden Regel ist schon abberufen. Eine
    Zwangsstrafe kann zusätzlich angedroht werden. `none`: § 6 nennt für diesen Fall keine Folge. -/
def bao_quoteVerfehlt (betrieblich : Bool) (termin : Abgabetermin) (malInFolge : Nat) (schonAbberufen : Bool) :
    Option Quotenfolge :=
  if betrieblich then
    match termin with
    | .zwei => some (.abberufungBis .drei)
    | .drei => if schonAbberufen then none else some (.abberufungBis .vier)
    | _ => none
  else
    let stufe (naechster : Abgabetermin) : Option Quotenfolge :=
      if malInFolge == 1 || malInFolge == 2 then some .verwarnung
      else if malInFolge == 3 then some .androhungAbberufung
      else if malInFolge == 4 then some (.abberufungBis naechster)
      else none
    match termin with
    | .eins => stufe .zwei
    | .zwei => stufe .drei
    | .drei => stufe .vier
    | .vier => stufe .fuenf
    | .fuenf => if schonAbberufen then none else some .nachfristUndAbberufungBisJuni

theorem bao_quoteVerfehlt_beispiele :
    bao_quoteVerfehlt false .eins 1 false = some .verwarnung ∧ bao_quoteVerfehlt false .eins 2 false = some .verwarnung ∧
    bao_quoteVerfehlt false .zwei 3 false = some .androhungAbberufung ∧
    bao_quoteVerfehlt false .eins 4 false = some (.abberufungBis .zwei) ∧
    bao_quoteVerfehlt false .zwei 4 false = some (.abberufungBis .drei) ∧
    bao_quoteVerfehlt false .drei 4 false = some (.abberufungBis .vier) ∧
    bao_quoteVerfehlt false .vier 4 false = some (.abberufungBis .fuenf) ∧
    bao_quoteVerfehlt false .eins 0 false = none ∧ bao_quoteVerfehlt false .eins 5 false = none ∧
    bao_quoteVerfehlt false .fuenf 1 false = some .nachfristUndAbberufungBisJuni ∧
    bao_quoteVerfehlt false .fuenf 1 true = none ∧
    bao_quoteVerfehlt true .zwei 1 false = some (.abberufungBis .drei) ∧
    bao_quoteVerfehlt true .drei 1 false = some (.abberufungBis .vier) ∧
    bao_quoteVerfehlt true .drei 1 true = none ∧ bao_quoteVerfehlt true .fuenf 1 false = none := by decide

/-- § 134a Abs 1 und 3, mit Verordnung nach Abs 4: letzter Tag in der Quote: 31. März, mit einheitlicher Verlängerung
    30. Juni des zweitfolgenden Jahres; eine Verordnung kann nur verlängern. Enthält die Quotenerklärung eine
    betriebliche Feststellung, ist sie bis zum Abgabetermin 3 (31. Jänner) einzureichen (§ 4 Abs 3 der
    Quotenregelungsverordnung). `none`: keine Quote oder nicht erfasst.
    @key 10003940/p134a/abs1/satz1
    @key 10003940/p134a/abs3/satz1
    @key 10003940/p134a/abs4 -/
def bao_quotenfrist (k : Kalender) (q : Quote) (verordnungBis : Option Tag) : Option Tag :=
  if bao_quoteOffen q != some true then none
  else if q.betrieblicheFeststellung then some (bao_abgabetermin k q.jahr .drei)
  else
    let regel := verschiebe k maxVerschiebung
      (if q.verlaengert then tagNr (q.jahr + 2) 6 30 else tagNr (q.jahr + 2) 3 31)
    match verordnungBis with
    | none => some regel
    | some v => some (bao_spaeter regel v)

/-- Muster: Einkommensteuer 2025, vertreten, angemeldet. -/
def bao_quoteMuster : Quote :=
  { art := .einkommensteuer, jahr := 2025, vertreterBeauftragt := true, angemeldet := true, abberufen := false,
    nurLohnsteuereinkuenfte := false, verlaengert := false, betrieblicheFeststellung := false }

set_option maxRecDepth 100000 in
/-- Für 2025 bis Mittwoch 31. März 2027, mit Verlängerung bis Mittwoch 30. Juni 2027; mit betrieblicher Feststellung bis
    Montag, 1. Februar 2027 (der 31. Jänner ist ein Sonntag), auch bei Verlängerung. -/
theorem bao_quotenfrist_grenzfaelle :
    bao_quotenfrist kalender2026 bao_quoteMuster none = some (tagNr 2027 3 31) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with verlaengert := true } none = some (tagNr 2027 6 30) ∧
    bao_quotenfrist kalender2026 bao_quoteMuster (some (tagNr 2027 9 30)) = some (tagNr 2027 9 30) ∧
    bao_quotenfrist kalender2026 bao_quoteMuster (some (tagNr 2027 1 31)) = some (tagNr 2027 3 31) ∧
    bao_quotenfrist kalender2026
      { bao_quoteMuster with art := .feststellung188, betrieblicheFeststellung := true } none = some (tagNr 2027 2 1) ∧
    bao_quotenfrist kalender2026
      { bao_quoteMuster with art := .feststellung188, betrieblicheFeststellung := true, verlaengert := true }
      (some (tagNr 2027 9 30)) = some (tagNr 2027 2 1) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with jahr := 2022 } none = none := by decide

/-- Für 2022 und früher sagt das Modell nichts; ab 2023 nur mit Vertreter und Anmeldung, nicht nach Abberufung und
    nicht für reine Lohnsteuerfälle; bei anderen Steuern schadet der Lohnsteuerschalter nicht. -/
theorem bao_quote_grenzfaelle :
    bao_quoteOffen { bao_quoteMuster with jahr := 2022 } = none ∧
    bao_quoteOffen { bao_quoteMuster with jahr := 2023 } = some true ∧
    bao_quoteOffen { bao_quoteMuster with vertreterBeauftragt := false } = some false ∧
    bao_quoteOffen { bao_quoteMuster with angemeldet := false } = some false ∧
    bao_quoteOffen { bao_quoteMuster with abberufen := true } = some false ∧
    bao_quoteOffen { bao_quoteMuster with nurLohnsteuereinkuenfte := true } = some false ∧
    bao_quoteOffen { bao_quoteMuster with art := .umsatzsteuer, nurLohnsteuereinkuenfte := true } = some true := by decide

/-! ## Verspätung und Zuschlag (§§ 134 bis 135) -/

/-- Stand der Einreichung am Stichtag. -/
inductive Einreichung where
  | rechtzeitig | fristLaeuft | verspaetet
  deriving DecidableEq, Repr

/-- § 135 Satz 1: Wurde die Frist gewahrt? -/
def bao_einreichung (ende : Tag) (eingereicht : Option Tag) (stichtag : Tag) : Einreichung :=
  match eingereicht with
  | some t => if t ≤ ende then .rechtzeitig else .verspaetet
  | none => if stichtag ≤ ende then .fristLaeuft else .verspaetet

theorem bao_einreichung_grenzfaelle :
    bao_einreichung 100 (some 100) 200 = .rechtzeitig ∧ bao_einreichung 100 (some 101) 200 = .verspaetet ∧
    bao_einreichung 100 none 100 = .fristLaeuft ∧ bao_einreichung 100 none 101 = .verspaetet := by decide

/-- § 134a Abs 1 Satz 3 und Abs 3 Satz 2: Wird die Quotenfrist in Anspruch genommen, ist § 135 nicht anzuwenden.
    Ob das auch gilt, wenn die Quotenfrist versäumt wird, sagt der Text nicht (`none`).
    @key 10003940/p134a/abs1/satz3
    @key 10003940/p134a/abs3/satz2 -/
def bao_zuschlagBeiQuote (inQuote : Einreichung) : Option Bool :=
  match inQuote with
  | .rechtzeitig => some false
  | .fristLaeuft => some false
  | .verspaetet => none

theorem bao_quote_ohne_zuschlag :
    bao_zuschlagBeiQuote .rechtzeitig = some false ∧ bao_zuschlagBeiQuote .fristLaeuft = some false ∧
    bao_zuschlagBeiQuote .verspaetet = none := by decide

/-- § 135 Satz 1 und 3 nach einer Frist des § 134: der Rahmen des Zuschlags aus `BAO.Zahlungsfolgen`, verspätet nach
    dem Fristende. -/
def bao_zuschlagNachFrist (ende : Tag) (eingereicht : Option Tag) (stichtag : Tag) (entschuldbar : Option Bool)
    (abgabeCent : Nat) : Rahmen :=
  zuschlag .bund (bao_einreichung ende eingereicht stichtag == .verspaetet) entschuldbar abgabeCent

/-- Ein Tag zu spät, nicht entschuldbar, 1 000 Euro Abgabe: Ermessen bis 100 Euro; am letzten Tag keiner. -/
theorem bao_zuschlag_nach_frist :
    bao_zuschlagNachFrist 100 (some 101) 200 (some false) 100000 = .ermessen 100000 ∧
    bao_zuschlagNachFrist 100 (some 100) 200 (some false) 100000 = .ausgeschlossen ∧
    bao_zuschlagNachFrist 100 (some 101) 200 (some true) 100000 = .ausgeschlossen := by decide

/-- § 135 Satz 1 Halbsatz 2: Bemessung des Zuschlags: solange die Selbstberechnung ohne Festsetzung gegeben ist, der
    selbst berechnete Betrag, sonst der festgesetzte.
    @key 10003940/p135/t1/satz1 -/
def bao_zuschlagsBasis (selbstberechnungOhneFestsetzung : Bool) (selbstBerechnet festgesetzt : Option Nat) :
    Option Nat :=
  if selbstberechnungOhneFestsetzung then selbstBerechnet else festgesetzt

theorem bao_zuschlagsBasis_beispiele :
    bao_zuschlagsBasis true (some 1) (some 2) = some 1 ∧ bao_zuschlagsBasis false (some 1) (some 2) = some 2 ∧
    bao_zuschlagsBasis true none (some 2) = none := by decide

/-! ## Wertangaben und Abschlüsse (§§ 136, 137) -/

/-- § 136: Sind die Tatsachen für den ausgewiesenen Wert anzugeben? Wertangaben, Abweichung vom Regelfall und Verlangen
    der Behörde.
    @key 10003940/p136/t1 -/
def bao_wertbegruendung (wertangabeNoetig weichtVomRegelfallAb verlangt : Bool) : Bool :=
  wertangabeNoetig && weichtVomRegelfallAb && verlangt

theorem bao_wert_beispiele :
    bao_wertbegruendung true true true = true ∧ bao_wertbegruendung false true true = false ∧
    bao_wertbegruendung true false true = false ∧ bao_wertbegruendung true true false = false := by decide

/-- Unterlagen nach § 137. -/
inductive Unterlage137 where
  | vermoegensuebersicht | gewinnUndVerlustrechnung | jahresbericht | treuhandbericht
  deriving DecidableEq, Repr

/-- § 137: Was auf Verlangen einzureichen ist: Bilanz und Gewinn- und Verlustrechnung, dazu vorhandene Jahres- und
    Treuhandberichte; nur von Buchführungspflichtigen (§§ 124, 125) oder freiwillig Buchführenden und nur, wenn die
    Abgabenvorschriften nichts anderes bestimmen.
    @key 10003940/p137/t1/satz1
    @key 10003940/p137/t1/satz2 -/
def bao_unterlagen137 (buchfuehrungspflichtig freiwilligeBuecher anderesBestimmt verlangt jahresbericht
    treuhandbericht : Bool) : List Unterlage137 :=
  if (buchfuehrungspflichtig || freiwilligeBuecher) && !anderesBestimmt && verlangt then
    [.vermoegensuebersicht, .gewinnUndVerlustrechnung] ++ (if jahresbericht then [.jahresbericht] else []) ++
      (if treuhandbericht then [.treuhandbericht] else [])
  else []

theorem bao_unterlagen137_beispiele :
    bao_unterlagen137 true false false true false false = [.vermoegensuebersicht, .gewinnUndVerlustrechnung] ∧
    bao_unterlagen137 false true false true true true =
      [.vermoegensuebersicht, .gewinnUndVerlustrechnung, .jahresbericht, .treuhandbericht] ∧
    bao_unterlagen137 false false false true true true = [] ∧ bao_unterlagen137 true true true true true true = [] ∧
    bao_unterlagen137 true true false false true true = [] := by decide

end AustrianLawLean.BAO.Erklaerung133
