import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verknüpfung von Schienenbahnen: Anschluss und Mitbenützung (§§ 53a bis 53f EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027, CC BY 4.0. § 53a (`NOR40241083`), § 53b (`NOR40051638`), § 53c (`NOR40079013`), § 53d (`NOR40051640`), § 53f (`NOR40051642`).

* **Pflicht zum Anschluss:** Ein Eisenbahnunternehmen muss anderen Anschluss und Mitbenützung gegen angemessenen Kostenersatz und branchenübliches Entgelt diskriminierungsfrei einräumen, in schriftlichem Vertrag.
* **Prüffahrten:** Ein Infrastrukturunternehmen räumt Herstellern und anderen Genannten die Mitbenützung gegen Kostenersatz ein.
* **Beschwerde** an die Schienen-Control Kommission nach Ablehnung oder wenn nach drei Monaten keine Einigung besteht.

Zitate:
* **§ 53c Abs 1 EisbG** (Satz 1): „Wird das Begehren von Anschluss- und Mitbenützungsberechtigten auf Abschluss eines schriftlichen Vertrages über den Anschluss oder die Mitbenützung abgelehnt oder kommt eine Einigung zwischen dem Eisenbahnunternehmen und dem Anschluss- und Mitbenützungsberechtigten längstens binnen drei Monaten ab Einlangen des Begehrens beim Eisenbahnunternehmen nicht zustande, kann der Anschluss- oder Mitbenützungsberechtigte Beschwerde an die Schienen-Control Kommission erheben.“
* **§ 53d EisbG:** „Das Eisenbahnunternehmen ist verpflichtet, abgeschlossene Verträge über den Anschluss oder die Mitbenützung innerhalb eines Monats nach Vertragsabschluss zur Gänze der Schienen-Control GmbH vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Normzusatz, nur Rechtssätze, Stand 2. Jänner 2027): VwGH und VfGH `EisenbahnG 1957 §N`, Justiz `EisbG §N`. Treffer: § 53a VwGH 2; § 53c VwGH 1; §§ 53b, 53d, 53f keine (VfGH und Justiz 0).
* **VwGH 2010/03/0004:** Die Anschluss-, Mitbenützungs- und Zugangsrechte dienen dem öffentlichen Verkehr und dem Wettbewerb auf dem Schienenverkehrsmarkt.
* **Nicht übernommen:** 2011/07/0094 (§ 53c gegenüber dem Abfallrecht).

## Annahmen

* Die Dreimonatsfrist ist eine Wartezeit: Die Beschwerde ist ab dem Tag nach dem Tag gleicher Zahl drei Monate nach dem Einlangen möglich; ein freier Tag verlängert sie nicht. Eine Frist für die Beschwerde selbst nennt § 53c nicht.
* Die Vorlage nach § 53d ist eine Frist für eine Handlung: Fällt der letzte Tag auf einen freien Tag, ist der folgende Werktag offen.
* Die Fristenunterbrechung 2020 (COVID-19) wird nicht berücksichtigt; gerechnet werden nur Fristen, die heute laufen.

## Nicht modelliert

* @nicht-modelliert 10011302/p53c/abs6: Klarstellung, dass der Bescheid einen späteren schriftlichen Vertrag nicht hindert; keine Bedingung und keine eigene Rechtsfolge.
* @nicht-modelliert 10011302/p53f/abs2: Die Zuständigkeiten des Kartellgerichtes bleiben unberührt; das EisbG ordnet damit nichts Zusätzliches an.
* Der Inhalt des Vertrages und des Bescheids im Einzelnen (administrative, technische, finanzielle Modalitäten) und die Höhe des Kostenersatzes und Entgelts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53a bis 53f EisbG: Anschluss, Mitbenützung, Prüffahrten, Beschwerde nach drei Monaten, Vorlage der Verträge, Aufsicht | `eisbg_beschwerde_nach_drei_monaten`, `eisbg_prueffahrt_nur_kostenersatz`

namespace AustrianLawLean.EisbG.Verknuepfung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Anschluss- und Mitbenützungspflicht (§ 53a) -/

/-- Wofür die Mitbenützung begehrt wird. -/
inductive Anschlussfall where
  /-- Abs 1: Verknüpfung mit der eigenen Bahn eines anderen Eisenbahnunternehmens. -/
  | verknuepfungAnderesUnternehmen
  /-- Abs 2 Z 1: Prüffahrten eines Erzeugers von Schienenfahrzeugen. -/
  | pruefFahrtErzeuger
  /-- Abs 2 Z 2: Prüffahrten eines Antragstellers im Verfahren zur Genehmigung für das Inverkehrbringen. -/
  | pruefFahrtAntragsteller
  /-- Abs 2 Z 3: Prüffahrten eines Eisenbahnunternehmens vor dem Einsatz im Verwendungsgebiet. -/
  | pruefFahrtEisenbahnunternehmen
  /-- Keiner dieser Fälle. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Was verlangt werden darf. -/
inductive Gegenleistung where
  /-- Angemessener Kostenersatz und branchenübliches Entgelt (Abs 1). -/
  | kostenersatzUndEntgelt
  /-- Nur Kostenersatz (Abs 2). -/
  | kostenersatz
  deriving DecidableEq, Repr

/-- § 53a Abs 1 und 2: Muss das Unternehmen einräumen, und gegen was? Abs 1 trifft jedes Eisenbahnunternehmen, Abs 2 nur das Infrastrukturunternehmen. `none` heißt: Keine Pflicht aus § 53a.
    * @key 10011302/p53a/abs1
    * @key 10011302/p53a/abs2/satz1
    * @key 10011302/p53a/abs2/z1
    * @key 10011302/p53a/abs2/z2
    * @key 10011302/p53a/abs2/z3 -/
def einraeumungspflicht (f : Anschlussfall) (istInfrastrukturunternehmen : Bool) : Option Gegenleistung :=
  match f with
  | .verknuepfungAnderesUnternehmen => some .kostenersatzUndEntgelt
  | .pruefFahrtErzeuger => if istInfrastrukturunternehmen then some .kostenersatz else none
  | .pruefFahrtAntragsteller => if istInfrastrukturunternehmen then some .kostenersatz else none
  | .pruefFahrtEisenbahnunternehmen => if istInfrastrukturunternehmen then some .kostenersatz else none
  | .sonstiges => none

/-- **Prüffahrten:** Nur Kostenersatz, kein Entgelt, und nur vom Infrastrukturunternehmen. -/
theorem eisbg_prueffahrt_nur_kostenersatz :
    einraeumungspflicht .pruefFahrtErzeuger true = some .kostenersatz ∧ einraeumungspflicht .pruefFahrtAntragsteller true = some .kostenersatz ∧
    einraeumungspflicht .pruefFahrtEisenbahnunternehmen true = some .kostenersatz ∧ einraeumungspflicht .pruefFahrtErzeuger false = none := by decide

example : einraeumungspflicht .verknuepfungAnderesUnternehmen false = some .kostenersatzUndEntgelt ∧ einraeumungspflicht .sonstiges true = none ∧
    einraeumungspflicht .pruefFahrtAntragsteller false = none ∧ einraeumungspflicht .pruefFahrtEisenbahnunternehmen false = none := by decide

/-- § 53a Abs 2 Schlussteil: Die Prüffahrenden haben die Pflichten nach § 19 sinngemäß einzuhalten.
    * @key 10011302/p53a/abs2/s1 -/
def pflichtenNachParagraf19 (f : Anschlussfall) : Bool :=
  match f with
  | .pruefFahrtErzeuger | .pruefFahrtAntragsteller | .pruefFahrtEisenbahnunternehmen => true
  | .verknuepfungAnderesUnternehmen | .sonstiges => false

example : pflichtenNachParagraf19 .pruefFahrtErzeuger = true ∧ pflichtenNachParagraf19 .pruefFahrtAntragsteller = true ∧
    pflichtenNachParagraf19 .verknuepfungAnderesUnternehmen = false := by decide

/-- § 53a Abs 3: Ist die Einräumung in der richtigen Form? Schriftlicher Vertrag mit allen Bedingungen (oder, nach § 53c Abs 5, ein Bescheid, der ihn ersetzt).
    * @key 10011302/p53a/abs3 -/
def einraeumungInForm (schriftlich alleBedingungen : Bool) : Bool := schriftlich && alleBedingungen

example : einraeumungInForm true true = true ∧ einraeumungInForm true false = false ∧ einraeumungInForm false true = false := by decide

/-! ## Behandlung des Begehrens (§ 53b) -/

/-- Wie das Unternehmen über ein schriftliches Begehren entschieden hat. -/
inductive Antwort where
  | vertrag
  /-- Ablehnung, schriftlich und begründet. -/
  | ablehnungSchriftlichBegruendet
  /-- Ablehnung ohne Schrift oder Begründung. -/
  | ablehnungOhneForm
  deriving DecidableEq, Repr

/-- § 53b: Jedes Eisenbahnunternehmen prüft schriftliche Begehren und verhandelt (Satz 1); entschieden wird in Vertragsform oder durch schriftlich begründete Ablehnung (Satz 2).
    * @key 10011302/p53b/t1/satz1
    * @key 10011302/p53b/t1/satz2 -/
def antwortInForm (geprueftUndVerhandelt : Bool) : Antwort → Bool
  | .vertrag => geprueftUndVerhandelt
  | .ablehnungSchriftlichBegruendet => geprueftUndVerhandelt
  | .ablehnungOhneForm => false

example : antwortInForm true .vertrag = true ∧ antwortInForm true .ablehnungSchriftlichBegruendet = true ∧ antwortInForm true .ablehnungOhneForm = false ∧
    antwortInForm false .vertrag = false := by decide

/-! ## Beschwerde an die Schienen-Control Kommission (§ 53c) -/

/-- § 53c Abs 1 Satz 1: Kann der Berechtigte heute Beschwerde erheben? `berechtigt`: Er ist Anschluss- oder Mitbenützungsberechtigter und hat den Abschluss eines schriftlichen Vertrages begehrt. Nach Ablehnung sofort, sonst erst, wenn die drei Monate ab Einlangen des Begehrens ohne Einigung verstrichen sind.
    * @key 10011302/p53c/abs1/satz1 -/
def beschwerdeMoeglich (berechtigt : Bool) (einlangen heute : Datum) (abgelehnt einigungErzielt : Bool) : Bool :=
  berechtigt && !einigungErzielt && Datum.le einlangen heute && (abgelehnt || Datum.lt (Datum.plusMonate einlangen 3) heute)

/-- **Drei Monate abwarten:** Bei Einlangen am 15. Februar 2027 ist die Beschwerde ohne Ablehnung am 15. Mai noch nicht, am 16. Mai schon möglich. -/
theorem eisbg_beschwerde_nach_drei_monaten :
    beschwerdeMoeglich true ⟨2027, 2, 15⟩ ⟨2027, 5, 15⟩ false false = false ∧ beschwerdeMoeglich true ⟨2027, 2, 15⟩ ⟨2027, 5, 16⟩ false false = true ∧
    beschwerdeMoeglich true ⟨2027, 2, 15⟩ ⟨2027, 2, 20⟩ true false = true ∧ beschwerdeMoeglich true ⟨2027, 2, 15⟩ ⟨2027, 5, 16⟩ false true = false ∧
    beschwerdeMoeglich true ⟨2027, 2, 15⟩ ⟨2027, 2, 14⟩ true false = false := by decide +kernel

/-- Beschwerde am Tag des Einlangens bei Ablehnung möglich. -/
example : beschwerdeMoeglich true ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ true false = true ∧ beschwerdeMoeglich false ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ true false = false := by decide +kernel

/-- § 53c Abs 1 Satz 2: Die Beschwerde ist schriftlich und enthält einen Antrag samt dem wesentlichen Inhalt des angestrebten Vertrages.
    * @key 10011302/p53c/abs1/satz2 -/
def beschwerdeInForm (schriftlich antrag wesentlicherInhalt : Bool) : Bool := schriftlich && antrag && wesentlicherInhalt

example : beschwerdeInForm true true true = true ∧ beschwerdeInForm false true true = false ∧ beschwerdeInForm true false true = false ∧
    beschwerdeInForm true true false = false := by decide

/-- § 53c Abs 2: Die Unterlagen sind binnen einer Woche nach Anforderung vorzulegen.
    * @key 10011302/p53c/abs2 -/
def unterlagenRechtzeitig (angefordert vorgelegt : Datum) : Wertung :=
  if Datum.lt vorgelegt angefordert then .offen else rechtzeitigMitOderOhneVerschiebung (Datum.plusTage angefordert 7) vorgelegt

example : unterlagenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ unterlagenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    unterlagenRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 15⟩ = .offen ∧ unterlagenRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 5⟩ = .offen := by decide +kernel

/-- Vorlage am Tag der Anforderung ist rechtzeitig. -/
example : unterlagenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-- Wozu die Kommission die Angaben aus den Unterlagen verwenden will. -/
inductive Verwendungszweck where
  | beschwerdeEntscheidung
  | andererZweck
  deriving DecidableEq, Repr

/-- § 53c Abs 3: Die Angaben in den Unterlagen dürfen nur für die Entscheidung über die Beschwerde verwendet werden.
    * @key 10011302/p53c/abs3 -/
def unterlagenVerwendungZulaessig (z : Verwendungszweck) : Bool := z == .beschwerdeEntscheidung

/-- § 53c Abs 4 und 5: Entspricht ein stattgebender Bescheid dem Gesetz? Die Kommission hört das Unternehmen und die Berechtigten an, entscheidet mit Bescheid und gibt der Beschwerde bei Vorliegen der gesetzlichen Voraussetzungen statt; der Bescheid ersetzt den schriftlichen Vertrag und enthält alle Bedingungen. `false` sagt nichts über die Wirkung eines fehlerhaften Bescheids.
    * @key 10011302/p53c/abs4
    * @key 10011302/p53c/abs5 -/
def stattgebungGesetzmaessig (angehoert voraussetzungenLiegenVor alleBedingungen : Bool) : Bool := angehoert && voraussetzungenLiegenVor && alleBedingungen

example : unterlagenVerwendungZulaessig .andererZweck = false ∧ unterlagenVerwendungZulaessig .beschwerdeEntscheidung = true ∧ stattgebungGesetzmaessig true true true = true ∧
    stattgebungGesetzmaessig false true true = false ∧ stattgebungGesetzmaessig true false true = false ∧ stattgebungGesetzmaessig true true false = false := by decide

/-! ## Vorlage der Verträge (§ 53d) und Aufsicht (§ 53f) -/

/-- § 53d: Ist der Vertrag binnen eines Monats nach Abschluss zur Gänze der Schienen-Control GmbH vorgelegt?
    * @key 10011302/p53d/t1 -/
def vertragRechtzeitigVorgelegt (abschluss vorgelegt : Datum) (zurGaenze : Bool) : Wertung :=
  if !zurGaenze then .nein
  else if Datum.lt vorgelegt abschluss then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate abschluss 1) vorgelegt

example : vertragRechtzeitigVorgelegt ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ true = .ja ∧ vertragRechtzeitigVorgelegt ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ true = .nein ∧
    vertragRechtzeitigVorgelegt ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ false = .nein ∧ vertragRechtzeitigVorgelegt ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ true = .offen ∧
    vertragRechtzeitigVorgelegt ⟨2027, 2, 13⟩ ⟨2027, 3, 15⟩ true = .offen := by decide +kernel

/-- Vorlage am Tag des Abschlusses ist rechtzeitig. -/
example : vertragRechtzeitigVorgelegt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ true = .ja := by decide +kernel

/-- Die Befugnisse der Kommission nach § 53f Abs 1. -/
inductive Massnahme where
  /-- Z 1: nichtdiskriminierendes Verhalten auferlegen oder das diskriminierende untersagen. -/
  | verhaltenAuferlegenOderUntersagen
  /-- Z 2: diskriminierende Verträge ganz oder teilweise für unwirksam erklären. -/
  | vertragUnwirksamErklaeren
  deriving DecidableEq, Repr

/-- § 53f Abs 1: Was hat die Kommission von Amts wegen zu tun? Bei diskriminierendem Verhalten oder Vertrag; sonst nichts.
    * @key 10011302/p53f/abs1/satz1
    * @key 10011302/p53f/abs1/z1
    * @key 10011302/p53f/abs1/z2 -/
def aufsichtsmassnahmen (diskriminierendesVerhalten diskriminierenderVertrag : Bool) : List Massnahme :=
  (if diskriminierendesVerhalten then [.verhaltenAuferlegenOderUntersagen] else []) ++
  (if diskriminierenderVertrag then [.vertragUnwirksamErklaeren] else [])

example : aufsichtsmassnahmen true true = [.verhaltenAuferlegenOderUntersagen, .vertragUnwirksamErklaeren] ∧ aufsichtsmassnahmen false true = [.vertragUnwirksamErklaeren] ∧
    aufsichtsmassnahmen false false = [] := by decide

end AustrianLawLean.EisbG.Verknuepfung
