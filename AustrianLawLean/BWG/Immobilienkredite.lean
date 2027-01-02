import AustrianLawLean.BWG.PufferGeltung
import AustrianLawLean.Grundlagen.Datum

/-!
# Maßnahmen gegen Risiken aus der Immobilienfinanzierung (§ 23h BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 2. Jänner 2027, CC BY 4.0.
§ 23h (`NOR40234625`).

Zitate:
* **§ 23h BWG:**
  * § 23h Abs 1 Satz 1: „Stellt das Finanzmarktstabilitätsgremium Veränderungen in der Ausprägung systemischer Risiken aus Fremdkapitalfinanzierungen von Immobilien mit möglichen negativen Auswirkungen auf die Finanzmarktstabilität fest, empfiehlt das Finanzmarktstabilitätsgremium der FMA, geeignete Instrumente gemäß Abs. 2 zur Senkung der Ausprägung systemischer Risiken einzusetzen.“
  * § 23h Abs 1 Satz 2: „Bei der Feststellung ist insbesondere zu berücksichtigen, ob sich aufgrund eines Anstiegs des Neugeschäfts von Fremdkapitalfinanzierungen von Immobilien sowie von Veränderungen der in Abs. 2 genannten Kennzahlen bei neu vereinbarten Finanzierungen systemische Risiken aufbauen oder erhöhen.“
  * § 23h Abs 1 Satz 3: „Kommt die FMA dieser Empfehlung nicht nach, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen zu begründen.“
  * § 23h Abs 2 Satz 1: „Auf Basis der Empfehlung gemäß Abs. 1 hat die FMA eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen von systemischen Risiken aus Fremdkapitalfinanzierungen von Immobilien einzuholen und mit Zustimmung des Bundesministers für Finanzen eine Verordnung mit Wirksamkeit für alle oder einen Teil der Kreditinstitute für die Dauer von bis zu drei Jahren zu erlassen.“
  * § 23h Abs 2 Satz 2: „Die in der Verordnung festgelegten Maßnahmen gelten für während der Geltungsdauer der Verordnung neu vereinbarte Finanzierungen und müssen dazu geeignet sein, die festgestellten Veränderungen in der Intensität des systemischen Risikos bei Fremdkapitalfinanzierungen von Immobilien zu vermindern.“
  * § 23h Abs 2 Satz 3: „In der Verordnung ist Folgendes festzulegen:“
  * § 23h Abs 2 Z 1: „Obergrenzen für den Quotienten aus der Summe der Kreditverbindlichkeiten eines Kreditnehmers aus Fremdkapitalfinanzierungen von Immobilien gegenüber diesem Kreditinstitut, und der Summe der Marktwerte der für diese als Sicherheit dienenden Immobilien, abzüglich Vorlasten und zuzüglich sonstiger Sicherheiten (Beleihungsquote);“
  * § 23h Abs 2 Z 2: „Obergrenzen für den Quotienten aus der Summe sämtlicher aushaftender Kreditverbindlichkeiten eines Kreditnehmers und des Einkommens oder einer sonstigen geeigneten betrieblichen Kennzahl bei juristischen Personen in einem bestimmten Zeitraum (Schuldenquote);“
  * § 23h Abs 2 Z 3: „Obergrenzen für den Quotienten aus der Summe der Zins- und Tilgungsleistungen aus der Bedienung sämtlicher Kreditverbindlichkeiten des Kreditnehmers, die während eines bestimmten Zeitraums fällig werden, und des Einkommens bei natürlichen Personen oder des Cashflows oder einer sonstigen geeigneten betrieblichen Kennzahl bei juristischen Personen in diesem Zeitraum (Schuldendienstquote); bei endfälligen Finanzierungen ist dabei rechnerisch von einer laufenden Tilgung auszugehen, die auf die Laufzeit der Finanzierung gleichmäßig aufzuteilen ist;“
  * § 23h Abs 2 Z 4: „Vorgaben für die maximale Laufzeit von Fremdkapitalfinanzierungen von Immobilien (Laufzeitbeschränkung), wobei diese Laufzeitbeschränkung fünfzehn Jahre nicht unterschreiten darf;“
  * § 23h Abs 2 Z 5: „die Zeiträume, innerhalb derer ein festzulegender Anteil des an den Kreditnehmer ausbezahlten Gesamtvolumens spätestens zurückgezahlt werden muss (Amortisationsanforderung);“
  * § 23h Abs 2 Z 6: „Vorschriften zur Sicherstellung der inländischen Anwendung von Maßnahmen aus Mitgliedstaaten und Drittstaaten, die der Begrenzung systemischer Risiken aus Fremdkapitalfinanzierungen von Immobilien dienen und mit den nationalen Maßnahmen vergleichbar sind, für Risikopositionen in diesen Mitgliedstaaten und Drittstaaten.“
  * § 23h Abs 3 Satz 1: „Von den Maßnahmen gemäß Abs. 2 sind ausgenommen:“
  * § 23h Abs 3 Z 1: „Prolongationen bestehender Fremdkapitalfinanzierungen von Immobilien bis zur Höhe der jeweils aushaftenden Restkreditverbindlichkeit;“
  * § 23h Abs 3 Z 2: „Fremdkapitalfinanzierungen von Immobilien, die einer Risikopositionsklasse gemäß Art. 112 Buchstaben a bis e der Verordnung (EU) Nr. 575/2013 zuzuordnen sind;“
  * § 23h Abs 3 Z 3: „Fremdkapitalfinanzierungen von Immobilien an Kreditnehmer, die gemäß Wohnungsgemeinnützigkeitsgesetz – WGG, BGBl. Nr. 139/1979, als gemeinnützige Bauvereinigungen anerkannt sind.“
  * § 23h Abs 4 Satz 1: „Die FMA kann in der Verordnung gemäß Abs. 2, sofern Ziel, Wirksamkeit und Verhältnismäßigkeit der Maßnahmen dies erfordern,“
  * § 23h Abs 4 Z 1: „deren sachlichen und örtlichen Anwendungsbereich, insbesondere auf bestimmte Nutzungsformen von Immobilien, deren Belegenheit oder Finanzierungszwecke, einschränken;“
  * § 23h Abs 4 Z 2: „unterschiedliche Obergrenzen nach Art und Höhe der Finanzierungen festlegen;“
  * § 23h Abs 4 Z 3: „einen Anteil vom Neugeschäft für Fremdkapitalfinanzierungen von Immobilien eines Kreditinstituts festlegen, der von der Anwendung der Maßnahmen ausgenommen ist (Ausnahmekontingent);“
  * § 23h Abs 4 Z 4: „Fremdkapitalfinanzierungen von Immobilien bis zu einem festzulegenden Höchstbetrag von der Anwendung der Maßnahmen ausnehmen (Geringfügigkeitsgrenze), wobei zugleich eine Obergrenze für den Anteil der Summe der betraglich ausgenommenen Finanzierungen am Neugeschäft für Fremdkapitalfinanzierungen von Immobilien eines Kreditinstituts zu bestimmen ist.“
  * § 23h Abs 4 Schlussteil: „Die FMA hat bei Erlass der Verordnung nähere Berechnungsvorschriften festzulegen, insbesondere bezüglich der Bestandteile des Quotienten, Ausnahmekontingente, Geringfügigkeitsgrenzen und der Ausgestaltungsmerkmale des Kredites.“
  * § 23h Abs 5 Satz 1: „Der Erlass einer Verordnung der FMA gemäß Abs. 2 und 3 setzt Folgendes voraus:“
  * § 23h Abs 5 Z 1: „Das Erbringen der notwendigen Nachweise und Voraussetzungen systemischer Risiken aus Fremdkapitalfinanzierungen von Immobilien für die Gefährdung der Finanzmarktstabilität;“
  * § 23h Abs 5 Z 2: „die Information über das Vorliegen systemischer Risiken aus Fremdkapitalfinanzierungen von Immobilien an den ESRB.“
  * § 23h Abs 6 Satz 1: „Die FMA hat die gemäß Abs. 2 und 3 festgesetzten Maßnahmen vor Ablauf der vorgesehenen Frist zu überprüfen.“
  * § 23h Abs 6 Satz 2: „Liegen die Voraussetzungen für die Anwendung der gemäß Abs. 2 und 3 festgesetzten Maßnahmen weiterhin vor, kann die FMA die Verordnung erforderlichenfalls überarbeiten und jeweils um bis zu zwei Jahre verlängern.“
  * § 23h Abs 6 Satz 3: „Die FMA hat vor Verlängerung der Dauer der gesetzten Maßnahmen eine Empfehlung des Finanzmarktstabilitätsgremiums, eine gutachtliche Äußerung der Oesterreichischen Nationalbank über das Vorliegen von systemischen Risiken aus Fremdkapitalfinanzierungen von Immobilien und die Zustimmung des Bundesministers für Finanzen einzuholen.“
  * § 23h Abs 6 Satz 4: „Weicht die FMA von dieser Empfehlung ab, hat sie dies dem Finanzmarktstabilitätsgremium unter Beilage der maßgeblichen Unterlagen schriftlich zu begründen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 23h gibt nur den Rahmen. Die Kreditinstitute-Immobilienfinanzierungsmaßnahmen-Verordnung (KIM-V, BGBl. II
Nr. 230/2022) galt vom 1. August 2022 bis 30. Juni 2025; das RIS nennt bei allen ihren Bestimmungen diesen Tag als letzten
Geltungstag. Zum 1. Juli 2025 und zum 2. Jänner 2027 fand sich unter diesem Titel nichts; nach anderen Titeln wurde nicht gesucht. Ob eine Verordnung für laufende Kredite von damals noch nachwirkt, ist
hier nicht geprüft.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Rechtssätze mit Norm-Index): Justiz „BWG §…“, VwGH „BWG 1993 §…“ und „BWG §…“, VfGH „BWG §…“. § 23h: keine Treffer.

## Spannungen

Keine.

## Befunde

Das Bankwesengesetz selbst nennt keine Obergrenze für Wohnkredite; es erlaubt der FMA, eine Verordnung mit solchen Grenzen zu erlassen.

**Annahmen:** Beträge in Cent. „Bis zur Höhe der jeweils aushaftenden Restkreditverbindlichkeit“ ist als Teilbetrag gerechnet:
von einer höheren Prolongation ist der Rest ausgenommen, der Mehrbetrag nicht. Die Kreditwürdigkeitsprüfung nach § 7 VKrG und dem
HIKrG bleibt von § 23h unberührt; sie ist hier nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p23h/abs1: Feststellung und Empfehlung des Finanzmarktstabilitätsgremiums.
* @nicht-modelliert p23h/abs2/z1, p23h/abs2/z2, p23h/abs2/z3, p23h/abs2/z5: Festlegung der Quoten und Tilgungszeiträume durch Verordnung; der Text nennt keine Zahlen.
* @nicht-modelliert p23h/abs2/z6: Anwendung fremder Maßnahmen durch Verordnung.
* @nicht-modelliert p23h/abs4: Ermessen und nähere Berechnungsvorschriften der Verordnung.
* @nicht-modelliert p23h/abs6/satz1, p23h/abs6/satz3, p23h/abs6/satz4: Überprüfung, Gutachten, Zustimmung und Begründung vor einer Verlängerung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23h BWG: Rahmen einer Verordnung gegen Risiken aus Immobilienkrediten und ihre Ausnahmen | `bwg_immobilien_rahmen`, `bwg_immobilien_ausnahmen`

namespace AustrianLawLean.BWG.Immobilienkredite

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Ausnahmen (Umfang)
open AustrianLawLean.BWG.PufferGeltung

/-! ## Rahmen der Verordnung -/

/-- § 23h Abs 2 Satz 1: Dauer der Verordnung höchstens 36 Monate. * @key p23h/abs2/satz1 -/
def dauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 36)

/-- § 23h Abs 6 Satz 2: Verlängerung jeweils um höchstens 24 Monate. * @key p23h/abs6/satz2 -/
def verlaengerungZulaessig (monate : Nat) : Bool := decide (monate ≤ 24)

/-- § 23h Abs 2 Z 4: Eine Laufzeitbeschränkung darf 15 Jahre nicht unterschreiten. * @key p23h/abs2/z4 -/
def laufzeitgrenzeZulaessig (jahre : Nat) : Bool := decide (15 ≤ jahre)

/-- § 23h Abs 2 Satz 2: Die Maßnahmen gelten nur für während der Geltungsdauer neu vereinbarte Finanzierungen.
    * @key p23h/abs2/satz2 -/
def erfasstZeitlich (inKraft ausserKraft vereinbart : Datum) : Bool := Datum.le inKraft vereinbart && Datum.le vereinbart ausserKraft

/-- § 23h Abs 5: notwendige Voraussetzungen der Verordnung (Nachweise und Information an den ESRB); mit beiden nur `offen`,
    zusätzlich braucht es das Gutachten und die Zustimmung nach Abs 2.
    * @key p23h/abs2/satz3
    * @key p23h/abs5/satz1
    * @key p23h/abs5/z1
    * @key p23h/abs5/z2 -/
def verordnungZulaessig (nachweise esrbInformiert : Bool) : Wertung := if nachweise && esrbInformiert then .offen else .nein

/-! ## Ausnahmen -/

/-- Der neu vereinbarte Kredit. -/
inductive Kredit where
  /-- Prolongation einer bestehenden Finanzierung; `restschuld`: aushaftender Betrag. -/
  | prolongation (restschuld : Nat)
  /-- Forderung der Risikopositionsklasse nach Art. 112 Buchstaben a bis e CRR. -/
  | klasseAbisE
  /-- Kreditnehmer ist eine anerkannte gemeinnützige Bauvereinigung nach dem WGG. -/
  | bauvereinigung
  /-- Sonstiger neuer Immobilienkredit. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 23h Abs 3: Welcher Teil des Betrags (Cent) ist von den Maßnahmen ausgenommen?
    * @key p23h/abs3/satz1
    * @key p23h/abs3/z1
    * @key p23h/abs3/z2
    * @key p23h/abs3/z3 -/
def ausgenommenerBetrag (k : Kredit) (betrag : Nat) : Nat :=
  match k with
  | .prolongation rest => Nat.min betrag rest
  | .klasseAbisE => betrag
  | .bauvereinigung => betrag
  | .sonstiger => 0

/-- Gelten die Maßnahmen einer Verordnung für diesen Kredit des Instituts? `nein`, wenn § 3 das Institut von den §§ 22 bis 24d
    ausnimmt, der Kredit nicht während der Geltungsdauer vereinbart ist oder Abs 3 den ganzen Betrag ausnimmt; sonst `offen`,
    weil erst die Verordnung sagt, für wen und was sie gilt (Abs 2 Satz 1, Abs 4). -/
def massnahmenGelten (investment : Bool) (u : Umfang) (inKraft ausserKraft vereinbart : Datum) (k : Kredit) (betrag : Nat) : Wertung :=
  unter investment u .puffer
    (if !erfasstZeitlich inKraft ausserKraft vereinbart || decide (betrag ≤ ausgenommenerBetrag k betrag) then .nein else .offen)

/-- **Rahmen:** 36 Monate und 24 Monate Verlängerung; Laufzeitgrenzen erst ab 15 Jahren; Finanzierungen außerhalb der Dauer
    sind nicht erfasst. -/
theorem bwg_immobilien_rahmen :
    dauerZulaessig 36 = true ∧ dauerZulaessig 37 = false ∧ verlaengerungZulaessig 24 = true ∧ verlaengerungZulaessig 25 = false ∧
    laufzeitgrenzeZulaessig 15 = true ∧ laufzeitgrenzeZulaessig 14 = false ∧
    erfasstZeitlich ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2022, 8, 1⟩ = true ∧ erfasstZeitlich ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2022, 7, 31⟩ = false ∧
    erfasstZeitlich ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2025, 6, 30⟩ = true ∧ erfasstZeitlich ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2025, 7, 1⟩ = false ∧
    massnahmenGelten false .keine ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2023, 1, 1⟩ .sonstiger 100 = .offen ∧
    massnahmenGelten false .keine ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2027, 1, 1⟩ .sonstiger 100 = .nein ∧
    massnahmenGelten false .keine ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2023, 1, 1⟩ .bauvereinigung 100 = .nein ∧
    massnahmenGelten false .keine ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2023, 1, 1⟩ (.prolongation 100) 100 = .nein ∧
    massnahmenGelten false .keine ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2023, 1, 1⟩ (.prolongation 100) 101 = .offen ∧
    massnahmenGelten false .ganz ⟨2022, 8, 1⟩ ⟨2025, 6, 30⟩ ⟨2023, 1, 1⟩ .sonstiger 100 = .nein ∧
    verordnungZulaessig true true = .offen ∧ verordnungZulaessig false true = .nein ∧ verordnungZulaessig true false = .nein := by
  decide +kernel

/-- **Prolongation nur bis zur Restschuld:** Ein Mehrbetrag ist nicht ausgenommen; die Forderungsklassen und Bauvereinigungen ganz. -/
theorem bwg_immobilien_ausnahmen :
    ausgenommenerBetrag (.prolongation 100) 80 = 80 ∧ ausgenommenerBetrag (.prolongation 100) 150 = 100 ∧
    ausgenommenerBetrag .klasseAbisE 150 = 150 ∧ ausgenommenerBetrag .bauvereinigung 150 = 150 ∧
    ausgenommenerBetrag .sonstiger 150 = 0 := by
  decide

end AustrianLawLean.BWG.Immobilienkredite
