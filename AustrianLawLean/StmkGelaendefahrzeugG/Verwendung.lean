import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Geländefahrzeugegesetz: Verwendungsverbot, Ausnahmen, Geldstrafe und Nebenstrafe

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Geländefahrzeugegesetz (Steiermark; Gesetzesnummer 20000964), Fassung in Kraft am 30. Dezember 2026, abgerufen
am 29. Dezember 2026. Dokumentnummern der modellierten Stellen (Fassung in Kraft): § 2 `LST40025414` (seit 1. Februar 2020),
§ 12 `LST40014939` (seit 1. Jänner 2014).

**§ 1 Abs 1 (sinngemäß, nicht wörtlich zitiert):** Das Gesetz regelt die Verwendung von Kraftfahrzeugen außerhalb von Straßen mit öffentlichem Verkehr oder von befestigten Fahrwegen im freien Gelände.

**§ 2 Abs 1 (Wortlaut):** „Die Verwendung von Geländefahrzeugen ist, soweit in den Abs. 2 und 3 und im § 10 nicht anderes
bestimmt ist, verboten.“

**§ 2 Abs 3 (Wortlaut, Auszug):** „Dem Verbot nach Abs. 1 unterliegt nicht die Verwendung von Geländefahrzeugen mit Ausnahme
der Motorschlitten für Fahrten … c) der Anrainer auf Wegen, die zu Wohn- und Wirtschaftsgebäuden führen.“

**§ 12 Abs 1 (Wortlaut, Auszug):** „… mit Geld bis zu 1.453 Euro, im Uneinbringlichkeitsfalle mit Arrest bis zu 4 Wochen“.

**§ 12 Abs 2 (Wortlaut, Auszug):** „Wenn der Täter bereits mehr als zweimal die gleiche Übertretung begangen hat sowie beim
Vorliegen besonders erschwerender Umstände können Geld- und Arreststrafen nebeneinander verhängt werden. Unter den gleichen
Voraussetzungen kann das Geländefahrzeug auch für verfallen erklärt werden.“

## Lesarten

* **Abschließende Zweckliste (Lesart):** Die Ausnahmen in § 2 Abs 2 und 3 sind abschließend. Ein Zweck, der nicht darin steht,
  fällt unter das Verbot (`nein`). § 2 Abs 1 verbietet die Verwendung, „soweit“ die Abs 2, 3 und § 10 nichts anderes bestimmen; daneben
  steht die Ausnahmebewilligung nach § 4 (Eingabe `bewilligt`).
* **Motorschlitten (Wortlaut):** § 2 Abs 3 nimmt die Motorschlitten ausdrücklich aus; für sie gilt die Ausnahme des Abs 3
  nie, die des Abs 2 aber schon.
* **Freies Gelände (Eingabe):** Ob die Fahrt außerhalb öffentlicher Straßen und befestigter Fahrwege stattfindet, ist eine
  Tatsache der Eingabe. Außerhalb dieses Anwendungsbereichs regelt das Gesetz nichts: `offen`, nicht `nein`.
* **Bewilligung (Eingabe):** Eine Ausnahmebewilligung nach § 4 (oder nach § 10 für Veranstaltungen) hebt das Verbot für die
  von ihr gedeckte Fahrt auf. Ob sie diese Fahrt deckt (Ort, Zeit, Zweck) und noch aufrecht ist (§ 9), ist Tatsache der Eingabe.
* **„ja“ heißt nur: das Verbot des § 2 Abs 1 greift nicht.** Die Anzeige für nicht zugelassene Fahrzeuge (§ 5), die Regeln für den
  Betrieb (§ 7) und ein Lenkverbot (§ 8 Abs 2) bleiben daneben zu beachten und sind nicht geprüft.
* **„sowie“ in § 12 Abs 2 (Lesart):** Der Wortlaut lässt offen, ob „mehr als zweimal“ und „besonders erschwerender Umstände“
  beide vorliegen müssen (kumulativ) oder eines genügt (alternativ). Die Verknüpfung ist deshalb eine Eingabe, nicht
  festgelegt. Nicht erfüllt, steht die Nebenstrafe nicht fest: `offen`, nicht `nein` (der Satz ist eine Befugnis: „können“).
* **Dienst der Organe (Tatsache):** Ob eine Person zu den Organen des Abs 2 lit a gehört, ist eine Tatsache und wird mit
  dem Zweck angegeben, nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 20000964/p2@LST40025414/abs3/litc/satz2: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000964/p12/abs3: Geldstrafen fließen dem Land zu
* § 10 (Sportveranstaltungen und Trainingsfahrten): nur über die Eingabe `bewilligt`, die Voraussetzungen sind nicht modelliert.
* § 3 (Ansuchen und Unterlagen), § 4 (Ausnahmebewilligungen: Voraussetzungen, Befristung), § 5 (Anzeige, Zulassungsbescheinigung,
  Kennummer), § 6 (Evidenz), § 7 (Betrieb), § 8 (Verwendung durch den Lenker), § 9 (Aufhebung der Ausnahmebewilligung),
  § 11 (Anhörung der Gemeinde), § 13 (Mitwirkung), § 14 bis § 14b (Übergangsbestimmungen, Bezeichnungen).
* § 2 Abs 2 lit a bis i und § 2 Abs 3 lit a bis c: nur der Zweck wird modelliert; die Ausübung im Einzelfall (Dienst, Auftrag,
  Gebäudeweg) ist Tatsache, die die Eingabe liefert.
* § 12 Abs 1: die Tatbestände sind nicht modelliert, insbesondere der Verstoß gegen § 2 Abs 1 (das Verwendungsverbot selbst),
  die Verstöße gegen § 5 Abs 1, 5 und 6, § 7, § 8 Abs 1, § 14 und die Verordnungen. Modelliert sind nur die Obergrenze der
  Geldstrafe und die Nebenstrafe nach Abs 2.
* § 12 Abs 3: Geldstrafen fließen dem Land zu; nicht modelliert.

## Geltungsbeginn

Die Funktionen mit `…Am` nehmen einen `stichtag` und geben vor dem Beginn der geprüften Fassung `offen`, nie die heutige Regel.
Die RIS-Fassung von § 2 gilt seit 1. Februar 2020 (LGBl. Nr. 4/2020; § 16 Abs 7 nennt dafür § 2 Abs 2 lit h und i). Die Fassung
von § 12 gilt seit 1. Jänner 2014 (LST40014939). Frühere Fassungen von § 2 (1989, 2006) und § 12 (2002, 2013) sind nicht
gelesen und nicht verglichen. § 16 Abs 5 (LST40025415) nennt als Inkrafttretenstag der Änderung des § 12 Abs 1 den „6. März 2103“; gemeint
ist erkennbar 2013 (Fehlerseite). Mit diesem Datum wird nicht gerechnet.

## Rechtsprechung

Die Suche im RIS nach „GeländefahrzeugeG Stmk“ ergab 13 Treffer des VwGH, einen des LVwG Steiermark, keinen des VfGH und keinen
der Justiz (Stand 29. Dezember 2026). Die Volltexte sind nicht gelesen, nur Leitsätze
gesichtet; keiner davon entscheidet § 2 oder § 12 anders als das Modell. Es ist keine Entscheidung zitiert. Das Modell folgt dem Wortlaut.

## Befunde

* **Die Ausnahme ist kein Freibrief:** `ja` sagt nur, dass das Verbot des § 2 Abs 1 nicht greift; §§ 5, 7 und 8 bleiben.
* **Anrainer auf Gebäudewegen:** Nach § 2 Abs 3 lit c darf ein Anrainer ein Geländefahrzeug (kein Motorschlitten) auf einem Weg
  verwenden, der zu Wohn- und Wirtschaftsgebäuden führt (`anrainer`). Das sagt nichts über öffentliche Straßen (§ 1), über
  Bewilligungen (§ 4) oder über andere Ausnahmen.
* **Motorschlitten:** Die Ausnahme des Abs 3 gilt für Motorschlitten nie (`motorschlitten_nie_abs3`); der Abs 2 gilt auch für sie.
* **Verfall:** Ist die Bedingung des Abs 2 erfüllt, besteht die Befugnis (`ja`), sonst `offen`.
-/

-- Modultabelle: § 2 Abs 1 bis 3 Steiermärkisches Geländefahrzeugegesetz (Verwendungsverbot, Zwecke und Ausnahmen), § 12 Abs 1 und 2 (Geldstrafe bis 1.453 Euro, Nebenstrafe bei Wiederholung oder erschwerenden Umständen) | `motorschlitten_nie_abs3`, `nebenstrafe_grenze_zwei_drei`, `gelaende_geldstrafe_grenze`

namespace AustrianLawLean.StmkGelaendefahrzeugG.Verwendung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Art des Fahrzeugs: ein Motorschlitten im Sinn des § 1 Abs 2 oder ein anderes Geländefahrzeug. -/
inductive Fahrzeug where
  | motorschlitten
  | sonstiges
  deriving DecidableEq

/-- Die Ausnahmen des § 2 Abs 2 (lit a bis i; die Person gehört zum genannten Kreis, das ist eine Tatsache der Eingabe). -/
inductive Abs2Zweck where
  /-- lit a: Dienst der Organe des Landes, des Bundesheeres, des Sicherheitsdienstes, der Zollwache, des Post- und Fernmeldedienstes, des Vermessungsdienstes, der ÖBB, der Steiermärkischen Landesbahnen und der Flugsicherung. -/
  | dienst
  /-- lit b: Einsatz des Rettungs- und Katastrophenhilfsdienstes sowie des Lawinenwarndienstes. -/
  | rettung
  /-- lit c: Bergbaubereich und gewerbliche Betriebsanlagen einschließlich der Zufahrtswege. -/
  | bergbauBetrieb
  /-- lit d: Bauhaupt- oder -nebengewerbe und Einsatz von Baugeräten durch Dienststellen der öffentlichen Verwaltung. -/
  | bau
  /-- lit e: Ausgestaltung, Pflege und Beaufsichtigung von Grundflächen für Wintersport oder Erholung. -/
  | pflegeErholung
  /-- lit f: ärztliche, geburtshilfliche, seelsorgliche und tierärztliche Versorgung. -/
  | versorgung
  /-- lit g: Errichtung und Erhaltung von Energie- und Wasserversorgungsanlagen. -/
  | energieWasser
  /-- lit h: Motorsportanlagen, die als Veranstaltungsstätte genehmigt sind. -/
  | motorsportanlage
  /-- lit i: gerichtliche Erhebungen oder Ortsaugenscheinsverhandlungen. -/
  | gericht
  deriving DecidableEq

/-- Die Ausnahmen des § 2 Abs 3 (ohne Motorschlitten). -/
inductive Abs3Zweck where
  /-- lit a: Bewirtschaftung land- und forstwirtschaftlicher Grundstücke. -/
  | landForst
  /-- lit b: Jagd- oder Fischereiwirtschaft durch den Berechtigten oder die namhaft gemachte Person (Eingabe). -/
  | jagdFischerei (durchBerechtigten : Bool)
  /-- lit c: Anrainer auf Wegen, die zu Wohn- und Wirtschaftsgebäuden führen (Eingabe, ob der Weg dorthin führt). -/
  | anrainer (fuehrtZuGebaeude : Bool)
  deriving DecidableEq

/-- Zweck einer Fahrt: eine Ausnahme nach Abs 2, eine nach Abs 3 oder ein anderer (dann gilt das Verbot). -/
inductive Zweck where
  | abs2 (a : Abs2Zweck)
  | abs3 (a : Abs3Zweck)
  | sonstig
  deriving DecidableEq

/-- Die gesetzlichen Ausnahmen nach Zweck (§ 2 Abs 2 und 3). `ja`: die Fahrt fällt unter eine Ausnahme. `nein`: keine Ausnahme
dieses Gesetzes deckt sie (Lesart der abschließenden Liste, siehe Kopf). Ausnahmebewilligungen sind nicht berücksichtigt.
@key 20000964/p2@LST40025414/abs2/satz1
@key 20000964/p2@LST40025414/abs2/lita
@key 20000964/p2@LST40025414/abs2/litb
@key 20000964/p2@LST40025414/abs2/litc
@key 20000964/p2@LST40025414/abs2/litd
@key 20000964/p2@LST40025414/abs2/lite
@key 20000964/p2@LST40025414/abs2/litf
@key 20000964/p2@LST40025414/abs2/litg
@key 20000964/p2@LST40025414/abs2/lith
@key 20000964/p2@LST40025414/abs2/liti
@key 20000964/p2@LST40025414/abs3/satz1
@key 20000964/p2@LST40025414/abs3/lita
@key 20000964/p2@LST40025414/abs3/litb
@key 20000964/p2@LST40025414/abs3/litc/satz1 -/
def gesetzlicheAusnahme : Fahrzeug → Zweck → Wertung
  | _, .abs2 _ => ja
  | .motorschlitten, .abs3 _ => nein
  | .sonstiges, .abs3 .landForst => ja
  | .sonstiges, .abs3 (.jagdFischerei b) => ofBool b
  | .sonstiges, .abs3 (.anrainer g) => ofBool g
  | _, .sonstig => nein

/-- § 2 Abs 1 bis 3: Greift das Verwendungsverbot nicht? `offen` außerhalb des Anwendungsbereichs des § 1 Abs 1 (das Gesetz
regelt dort nichts). Sonst `ja`, wenn eine Ausnahmebewilligung die Fahrt deckt, sonst die gesetzliche Ausnahme nach Zweck.
    @key 20000964/p2@LST40025414/abs1 -/
def verbotGreiftNicht (freiesGelaende : Bool) (bewilligt : Bool) (f : Fahrzeug) (z : Zweck) : Wertung :=
  if freiesGelaende = false then offen
  else if bewilligt = true then ja
  else gesetzlicheAusnahme f z

/-- Beispiele: Ein Motorschlitten auf dem Weg zum Haus ist verboten; ein anderes Geländefahrzeug auf diesem Weg ist erlaubt;
ohne Gebäudeweg ist das Verbot nicht aufgehoben; Motorschlitten im Rettungsdienst sind nach Abs 2 erlaubt; eine Bewilligung
hebt das Verbot auf. -/
theorem gelaende_beispiele :
    verbotGreiftNicht true false .motorschlitten (.abs3 (.anrainer true)) = nein ∧
    verbotGreiftNicht true false .sonstiges (.abs3 (.anrainer true)) = ja ∧
    verbotGreiftNicht true false .sonstiges (.abs3 (.anrainer false)) = nein ∧
    verbotGreiftNicht true false .motorschlitten (.abs2 .rettung) = ja ∧
    verbotGreiftNicht true true .sonstiges .sonstig = ja := by
  decide

/-- Außerhalb des freien Geländes regelt das Gesetz nichts: `offen`, nicht „nein“. -/
theorem gelaende_ausserhalb_offen :
    verbotGreiftNicht false false .sonstiges (.abs3 (.anrainer true)) = offen := by
  decide

/-- Motorschlitten sind von der Ausnahme des Abs 3 ausgenommen, für jeden Zweck dieser Art. -/
theorem motorschlitten_nie_abs3 (a : Abs3Zweck) : gesetzlicheAusnahme .motorschlitten (.abs3 a) = nein := by
  cases a <;> rfl

/-- Ein sonstiger Zweck ist nicht von der Liste erfasst: keine gesetzliche Ausnahme, für jedes Fahrzeug. -/
theorem sonstig_keine_ausnahme (f : Fahrzeug) : gesetzlicheAusnahme f .sonstig = nein := by
  cases f <;> rfl

/-- Verknüpfung der beiden Voraussetzungen des § 12 Abs 2 („sowie“), eine Lesart. -/
inductive Verknuepfung where
  /-- Lesart: eine der beiden Voraussetzungen genügt. -/
  | alternativ
  /-- Lesart: beide Voraussetzungen müssen vorliegen. -/
  | kumulativ
  deriving DecidableEq

/-- § 12 Abs 2: Die Nebenstrafe (Geld und Arrest nebeneinander, Verfall) ist eine Befugnis („können“). Sie gilt, wenn die
Bedingung erfüllt ist. Die Verknüpfung ist eine Lesart (siehe Kopf); `vorherige` ist die Zahl der bereits begangenen gleichen
Übertretungen, `erschwerend` die Wertung über besonders erschwerende Umstände. `ja`: die Befugnis steht fest. Sonst `offen`.
    @key 20000964/p12/abs2/satz1
    @key 20000964/p12/abs2/satz2 -/
def nebenstrafeMoeglich (v : Verknuepfung) (vorherige : Nat) (erschwerend : Wertung) : Wertung :=
  let wiederholt := decide (2 < vorherige)
  let bedingung := match v with
    | .alternativ => oder (ofBool wiederholt) erschwerend
    | .kumulativ => und (ofBool wiederholt) erschwerend
  match bedingung with
  | ja => ja
  | _ => offen

/-- Grenze „mehr als zweimal“: bei zwei bisherigen Übertretungen ist die Bedingung nicht erfüllt, bei drei erfüllt. -/
theorem nebenstrafe_grenze_zwei_drei :
    nebenstrafeMoeglich .alternativ 2 nein = offen ∧ nebenstrafeMoeglich .alternativ 3 nein = ja := by
  decide

/-- Beispiele: Bei kumulativer Lesart reichen die erschwerenden Umstände allein nicht; bei alternativer Lesart schon. -/
theorem nebenstrafe_lesarten :
    nebenstrafeMoeglich .kumulativ 1 ja = offen ∧ nebenstrafeMoeglich .alternativ 1 ja = ja ∧
    nebenstrafeMoeglich .kumulativ 3 ja = ja := by
  decide

/-- § 12 Abs 1: Die Geldstrafe ist höchstens 1.453 Euro, in Cent: 145 300. Fassung seit 1. Jänner 2014.
    @key 20000964/p12/abs1 -/
def geldstrafeGelaendeInRahmen (cent : Nat) : Bool := decide (cent ≤ 145300)

/-- Grenze beidseitig: 1.453 Euro sind noch im Rahmen, 1.453,01 Euro nicht mehr. -/
theorem gelaende_geldstrafe_grenze : geldstrafeGelaendeInRahmen 145300 = true ∧ geldstrafeGelaendeInRahmen 145301 = false := by
  decide

/-! ## Fassungen nach Datum

Vor dem Geltungsbeginn der geprüften Fassung steht nichts fest (`offen`), nicht die heutige Regel. -/

/-- § 2 in der Fassung seit 1. Februar 2020. -/
def verbotGreiftNichtAm (stichtag : Datum) (frei : Bool) (bewilligt : Bool) (f : Fahrzeug) (z : Zweck) : Wertung :=
  if Datum.lt stichtag ⟨2020, 2, 1⟩ then offen else verbotGreiftNicht frei bewilligt f z

/-- § 12 Abs 1 in der Fassung seit 1. Jänner 2014. -/
def geldstrafeGelaendeAm (stichtag : Datum) (cent : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then offen else ofBool (geldstrafeGelaendeInRahmen cent)

/-- § 12 Abs 2 (Nebenstrafe) in der Fassung seit 1. Jänner 2014. -/
def nebenstrafeGelaendeAm (stichtag : Datum) (v : Verknuepfung) (vorherige : Nat) (erschwerend : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then offen else nebenstrafeMoeglich v vorherige erschwerend

example : nebenstrafeGelaendeAm ⟨2013, 12, 31⟩ .alternativ 3 nein = offen ∧
    nebenstrafeGelaendeAm ⟨2014, 1, 1⟩ .alternativ 3 nein = ja := by decide

/-- Beispiele: Vor 1. Februar 2020 steht das Verbot nicht fest; am 1. Februar 2020 gilt die Regel. -/
theorem gelaende_geltungsbeginn :
    verbotGreiftNichtAm ⟨2020, 1, 31⟩ true false .sonstiges (.abs3 (.anrainer true)) = offen ∧
    verbotGreiftNichtAm ⟨2020, 2, 1⟩ true false .sonstiges (.abs3 (.anrainer true)) = ja ∧
    geldstrafeGelaendeAm ⟨2013, 12, 31⟩ 145300 = offen ∧
    geldstrafeGelaendeAm ⟨2014, 1, 1⟩ 145301 = nein := by
  decide

end AustrianLawLean.StmkGelaendefahrzeugG.Verwendung
