/-!
# Pensionskasse: Anwartschafts- und Leistungsberechtigte, Nachschusspflicht (§§ 5, 27, 29 PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, BGBl. Nr. 281/1990, Gesetzesnummer 10007055),
ein unmittelbar anwendbares Bundesgesetz. § 5 (`NOR40275760`, ab 19. Februar 2026), § 27 (`NOR40155838`), § 29 (`NOR40139494`).
§ 5 Z 1 bis 3, § 27 Abs 5 und § 29 Abs 1 lauten in den Fassungen vom 2. Jänner 2027 und vom 2. Jänner 2028 gleich
(mit `--datum` geprüft; geändert wird zum 1. 1. 2028 nur § 1, § 12 und § 36 Abs 4, siehe `PKG.Abfindung` und `PKG.Gemeinschaft`).

Zitate:
* **§ 5 Z 1 lit a PKG (Anwartschaftsberechtigte):** „Im Sinne dieses Bundesgesetzes sind: 1. Anwartschaftsberechtigte: diejenigen natürlichen Personen, die a) auf Grund aa) eines bestehenden oder früheren Arbeitsverhältnisses oder […] in Folge von Beiträgen des Arbeitgebers und allenfalls auch eigener Beiträge einen Anspruch auf eine zukünftige Leistung entsprechend dem Pensionskassenvertrag haben“. Die weiteren Grundlagen (§ 1 Abs 2 BPG, Vertragsbedienstetengesetz, öffentlich-rechtliches Dienstverhältnis) und lit b bis e stehen im RIS-Text.
* **§ 5 Z 2 PKG (Leistungsberechtigte):** „Leistungsberechtigte: diejenigen natürlichen Personen, denen die Pensionskasse entsprechend dem Pensionskassenvertrag bereits folgende Pensionen zu erbringen hat: a) Eigenpensionen (insbesonders Alters- und Invaliditätspension) oder b) Hinterbliebenenpensionen (Witwer-, Witwen- und Waisenpension) nach dem Ableben eines Anwartschaftsberechtigten oder Berechtigten aus einer Eigenpension“.
* **§ 5 Z 3 PKG (Nachschusspflicht):** „Nachschusspflicht: die Verpflichtung des Arbeitgebers a) unvorhergesehene Deckungslücken, die auf Grund unzutreffender Annahmen in den Rechnungsgrundlagen (§ 20 Abs. 2 Z 3) entstanden sind, binnen längstens zehn Jahren zu schließen; die Überweisung der Beiträge hat jährlich mit mindestens je einem Zehntel der ursprünglichen Deckungslücke zu erfolgen, b) andere Deckungslücken unverzüglich durch Leistung von Einmalbeiträgen zu schließen; Eine unbeschränkte Nachschusspflicht liegt vor, wenn jede Deckungslücke gemäß lit. a und b geschlossen wird“.
* **§ 27 Abs 5 Einleitung PKG:** „Wahlberechtigt für die Vertreter der Anwartschafts- und Leistungsberechtigten im Aufsichtsrat sind die Anwartschaftsberechtigten gemäß § 5 Z 1 und die Leistungsberechtigten gemäß § 5 Z 2 lit. a“.
* **§ 29 Abs 1 Satz 1 PKG:** „Zur Hauptversammlung der Pensionskasse sind auch die beitragleistenden Arbeitgeber sowie die Anwartschaftsberechtigten gemäß § 5 Z 1 und die Leistungsberechtigten gemäß § 5 Z 2 einzuladen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §5"`, `"PKG §27"` und `"PKG §29"`, je beim OGH (Justiz) und beim VwGH: 0 Treffer. Das Modell setzt nur den Wortlaut um. Nicht abgefragt: VfGH.

## Befunde

* **Hinterbliebene wählen den Aufsichtsrat nicht mit, werden aber zur Hauptversammlung eingeladen (`hinterbliebene_geladen_nicht_wahlberechtigt`):** Wer nur eine Hinterbliebenenpension bezieht und nicht zugleich Anwartschaftsberechtigter ist, ist Leistungsberechtigter nach § 5 Z 2 lit b, aber nicht nach lit a. § 27 Abs 5 nennt für die Wahl der Vertreter im Aufsichtsrat nur lit a, § 29 Abs 1 lädt alle Leistungsberechtigten nach § 5 Z 2 ein. Das ist die Aussage des Wortlauts; eine Rechtsprechung dazu wurde nicht gefunden.
* **Nachschuss in Zehnteln (`rate_deckt_luecke`, `rate_minimal`):** Die kleinste Jahresrate in ganzen Cent, die zehn Raten zur ganzen Lücke macht, ist die aufgerundete Zehntelung (`jahresrateMin`); ein Cent weniger reicht für zehn Raten nicht mehr.

**Annahmen:** Dass eine natürliche Person auf einer der Grundlagen von § 5 Z 1 lit a bis e einen Anspruch hat, ist ein Parameter (`Lage.anspruchAufZukuenftigeLeistung`), ebenso die Pension, die bereits zu erbringen ist (`Lage.bereitsZuErbringendePension`). Eine Person, die beides hat (etwa Alters- und später Hinterbliebenenpension), gilt im Modell als beides; das Gesetz sagt dazu nichts.

## Nicht modelliert

* Die einzelnen Grundlagen von § 5 Z 1 lit a sublit aa bis dd und lit b bis e, die potentiellen Anwartschaftsberechtigten (Z 2a), die Einrichtung (Z 4 bis 12).
* Wer „Beauftragter“ der Wahlberechtigten ist, die Stimmenzählung nach d'Hondt und der Betriebsrat (§ 27 Abs 5 Z 2 bis 10), die Zahl der Aufsichtsratsmitglieder (§ 27 Abs 1, 1a und 2), die Fristen der Einladung (§ 29 Abs 3).
* Wann eine Deckungslücke „unvorhergesehen“ ist und „auf Grund unzutreffender Annahmen in den Rechnungsgrundlagen“ entstanden ist (§ 5 Z 3 lit a; § 20 Abs 2 Z 3 PKG): Das ist ein Parameter der Eingabe (`Deckungsluecke`). Die Höhe der Lücke selbst folgt aus dem Geschäftsplan und den Rechnungsgrundlagen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Berechtigte

/-- Eine Pension, die eine Pensionskasse bereits zu erbringen hat (§ 5 Z 2): Eigenpension (lit a) oder
    Hinterbliebenenpension (lit b). -/
inductive Pension where
  | eigenpension
  | hinterbliebenenpension
  deriving DecidableEq, Repr

/-- Die Lage einer Person gegenüber der Pensionskasse, soweit § 5 Z 1 und 2 darauf abstellen. -/
structure Lage where
  /-- Es handelt sich um eine natürliche Person. -/
  natuerlichePerson : Bool
  /-- Die Person hat auf einer der Grundlagen von § 5 Z 1 lit a bis e einen Anspruch auf eine
      zukünftige Leistung entsprechend dem Pensionskassenvertrag (Parameter). -/
  anspruchAufZukuenftigeLeistung : Bool
  /-- Die Pension, die die Pensionskasse der Person bereits zu erbringen hat (`none`: keine). -/
  bereitsZuErbringendePension : Option Pension
  deriving DecidableEq, Repr

/-- § 5 Z 1 (vereinfacht): Anwartschaftsberechtigt ist eine natürliche Person mit einem Anspruch auf eine
    zukünftige Leistung. -/
def anwartschaftsberechtigt (l : Lage) : Bool :=
  l.natuerlichePerson && l.anspruchAufZukuenftigeLeistung

/-- § 5 Z 2: Leistungsberechtigt ist eine natürliche Person, der die Pensionskasse bereits eine Eigenpension
    (lit a) oder Hinterbliebenenpension (lit b) zu erbringen hat. -/
def leistungsberechtigt (l : Lage) : Bool :=
  l.natuerlichePerson && l.bereitsZuErbringendePension.isSome

/-- § 5 Z 2 lit a: Leistungsberechtigter mit einer Eigenpension. -/
def leistungsberechtigtEigenpension (l : Lage) : Bool :=
  l.natuerlichePerson && l.bereitsZuErbringendePension == some Pension.eigenpension

/-- § 27 Abs 5 Einleitung: Wahlberechtigt für die Vertreter der Anwartschafts- und Leistungsberechtigten im
    Aufsichtsrat sind die Anwartschaftsberechtigten nach § 5 Z 1 und die Leistungsberechtigten nach § 5 Z 2
    lit a (Eigenpensionen), nicht die nach lit b (Hinterbliebenenpensionen). -/
def wahlberechtigtAufsichtsrat (l : Lage) : Bool :=
  anwartschaftsberechtigt l || leistungsberechtigtEigenpension l

/-- § 29 Abs 1 Satz 1: Zur Hauptversammlung einzuladen sind die Anwartschaftsberechtigten nach § 5 Z 1 und die
    Leistungsberechtigten nach § 5 Z 2 (lit a und b). -/
def zurHauptversammlungEinzuladen (l : Lage) : Bool :=
  anwartschaftsberechtigt l || leistungsberechtigt l

/-- Eine Witwe mit Hinterbliebenenpension, ohne eigene Anwartschaft. -/
def witwe : Lage := ⟨true, false, some Pension.hinterbliebenenpension⟩

/-- Ein Pensionist mit Eigenpension. -/
def pensionist : Lage := ⟨true, false, some Pension.eigenpension⟩

/-- Eine Arbeitnehmerin mit Anwartschaft, ohne laufende Pension. -/
def aktive : Lage := ⟨true, true, none⟩

/-- Eine Person ohne jede Beziehung zur Pensionskasse. -/
def fremde : Lage := ⟨true, false, none⟩

/-- § 27 Abs 5 gegen § 29 Abs 1 (Wortlaut): Wer nur eine Hinterbliebenenpension bezieht und nicht zugleich
    Anwartschaftsberechtigter ist, wird zur Hauptversammlung eingeladen, ist aber nicht wahlberechtigt für die
    Vertreter im Aufsichtsrat. -/
theorem hinterbliebene_geladen_nicht_wahlberechtigt (l : Lage) (hn : l.natuerlichePerson = true)
    (ha : l.anspruchAufZukuenftigeLeistung = false)
    (hp : l.bereitsZuErbringendePension = some Pension.hinterbliebenenpension) :
    zurHauptversammlungEinzuladen l = true ∧ wahlberechtigtAufsichtsrat l = false := by
  simp [zurHauptversammlungEinzuladen, wahlberechtigtAufsichtsrat, anwartschaftsberechtigt,
    leistungsberechtigt, leistungsberechtigtEigenpension, hn, ha, hp]

/-- Nicht leer: die Annahmen des Satzes erfüllt die Witwe. -/
theorem witwe_geladen_nicht_wahlberechtigt :
    zurHauptversammlungEinzuladen witwe = true ∧ wahlberechtigtAufsichtsrat witwe = false := by decide

/-- Alle vier Ausgänge von Einladung und Wahlrecht: Pensionist und Aktive sind beides, die Fremde keines. -/
theorem einladung_und_wahlrecht_beispiele :
    (zurHauptversammlungEinzuladen pensionist = true ∧ wahlberechtigtAufsichtsrat pensionist = true) ∧
    (zurHauptversammlungEinzuladen aktive = true ∧ wahlberechtigtAufsichtsrat aktive = true) ∧
    (zurHauptversammlungEinzuladen fremde = false ∧ wahlberechtigtAufsichtsrat fremde = false) := by decide

/-- Eine juristische Person ist nie Anwartschafts- oder Leistungsberechtigte (§ 5 Z 1 und 2: „natürliche
    Personen“): ausgewiesen, folgt aus den Definitionen. -/
theorem juristische_person_nie_berechtigt (a : Bool) (p : Option Pension) :
    anwartschaftsberechtigt ⟨false, a, p⟩ = false ∧ leistungsberechtigt ⟨false, a, p⟩ = false := by
  simp [anwartschaftsberechtigt, leistungsberechtigt]

/-! ## Nachschusspflicht (§ 5 Z 3) -/

/-- Art der Deckungslücke nach § 5 Z 3: lit a (unvorhergesehen, aus unzutreffenden Annahmen in den
    Rechnungsgrundlagen) oder lit b (andere). -/
inductive Deckungsluecke where
  | unvorhergesehenUnzutreffendeRechnungsgrundlagen
  | andere
  deriving DecidableEq, Repr

/-- Wie der Arbeitgeber eine Deckungslücke bei unbeschränkter Nachschusspflicht schließt. -/
inductive Nachschuss where
  /-- lit a: zehn Jahre lang jährlich mindestens diesen Betrag (Cent). -/
  | ratenUeberZehnJahre (mindestJahresrateCent : Nat)
  /-- lit b: unverzüglich durch Einmalbeitrag in dieser Höhe (Cent). -/
  | einmalbeitragUnverzueglich (betragCent : Nat)
  deriving DecidableEq, Repr

/-- § 5 Z 3 lit a: Die kleinste Jahresrate in ganzen Cent, die mindestens ein Zehntel der ursprünglichen
    Deckungslücke ist (aufgerundet). -/
def jahresrateMin (lueckeCent : Nat) : Nat := (lueckeCent + 9) / 10

/-- § 5 Z 3: lit a: zehn Jahresraten, lit b: Einmalbeitrag. -/
def nachschuss : Deckungsluecke → Nat → Nachschuss
  | .unvorhergesehenUnzutreffendeRechnungsgrundlagen, luecke => .ratenUeberZehnJahre (jahresrateMin luecke)
  | .andere, luecke => .einmalbeitragUnverzueglich luecke

/-- Zehn Raten in der Höhe von `jahresrateMin` decken die ganze Lücke („binnen längstens zehn Jahren“). -/
theorem rate_deckt_luecke (luecke : Nat) : luecke ≤ 10 * jahresrateMin luecke := by
  unfold jahresrateMin; omega

/-- Die Rate ist die kleinste, die das leistet: eine um einen Cent kleinere Rate deckt die Lücke in zehn Jahren
    nicht (die Rate ist mindestens ein Zehntel, nicht mehr als nötig). -/
theorem rate_minimal (luecke : Nat) : 10 * jahresrateMin luecke < luecke + 10 := by
  unfold jahresrateMin; omega

/-- Grenze beidseitig: Bei einer Lücke von 10 000,00 Euro ist ein Zehntel genau 1 000,00 Euro; ein Cent mehr Lücke
    verlangt eine Rate von 1 000,01 Euro. -/
theorem rate_grenze : jahresrateMin 1000000 = 100000 ∧ jahresrateMin 1000001 = 100001 := by decide

/-- Beide Arten der Lücke erreichen ihre Rechtsfolge: Raten bei lit a, Einmalbeitrag bei lit b. -/
theorem nachschuss_beispiele :
    nachschuss .unvorhergesehenUnzutreffendeRechnungsgrundlagen 1000000 = .ratenUeberZehnJahre 100000 ∧
    nachschuss .andere 1000000 = .einmalbeitragUnverzueglich 1000000 := by decide

end AustrianLawLean.PKG.Berechtigte
