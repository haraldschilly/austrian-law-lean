import AustrianLawLean.Grundlagen.Datum

/-!
# Mindestzahlen und Zweidrittelmehrheiten: Tagesbetreuung, Deutschförderung, Ethik (§§ 8d, 8h, 43 SchOG, § 130e SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer
10009265): § 8d (`NOR40197611`), § 8h (`NOR40275485`), § 43 (`NOR40228131`), § 130e (`NOR40275500`).

Zitate:
* **§ 8d Abs 1 Satz 3 SchOG:** „Für die Führung einer Klasse mit verschränkter Abfolge des Unterrichts- und des
  Betreuungsteiles ist erforderlich, daß alle Schüler einer Klasse am Betreuungsteil während der ganzen Woche angemeldet
  sind sowie daß die Erziehungsberechtigten von mindestens zwei Dritteln der betroffenen Schüler und mindestens zwei
  Drittel der betroffenen Lehrer zustimmen; in allen übrigen Fällen sind der Unterrichts- und Betreuungsteil getrennt zu
  führen.“
* **§ 8d Abs 3 SchOG (Grundsatzbestimmung):** „[…] eine klassen-, schulstufen-, schul- oder schulartenübergreifende
  Tagesbetreuung jedenfalls ab 15, bei sonstigem Nichtzustandekommen einer schulischen Tagesbetreuung auch bei
  schulartenübergreifender Führung jedenfalls ab 12 angemeldeten Schülern zu führen ist.“
* **§ 8h Abs 2 SchOG:** „Deutschförderklassen sind vom Schulleiter oder von der Schulleiterin jedenfalls ab einer
  Schülerzahl von acht Schülerinnen und Schülern (auch klassen-, schulstufen- oder schulartübergreifend) einzurichten
  […]. Sie dauern ein Semester und sind so oft, längstens jedoch vier Mal, zu besuchen, bis auf Grund der Testergebnisse
  gemäß § 18 Abs. 14 des Schulunterrichtsgesetzes eine Sprachförderung in Deutschförderkursen erfolgen kann oder der
  Unterricht ohne besondere Sprachförderung besucht werden kann. Bei einer zu geringen Schülerzahl sind die betreffenden
  Schülerinnen und Schüler in der jeweiligen Klasse grundsätzlich integrativ nach dem Deutschförderplan, sechs
  Wochenstunden jedoch parallel zum Unterricht in der Klasse zu unterrichten.“
* **§ 8h Abs 3 SchOG:** „Deutschförderkurse sind vom Schulleiter oder von der Schulleiterin jedenfalls ab einer
  Schülerzahl von acht Schülerinnen und Schülern (auch klassen-, schulstufen- oder schulartübergreifend) einzurichten
  […]. Sie dauern ein oder höchstens zwei Unterrichtsjahre […].“
* **§ 8h Abs 3b SchOG:** „Das Sprachförderkonzept gemäß Abs. 3a ist bis spätestens 31. März des vorangehenden Schuljahres
  der zuständigen Schulbehörde zur Kenntnis zu bringen“
* **§ 130e SchOG:** „Abweichend von § 8h Abs. 3b sind Sprachförderkonzepte für die schulautonome Umsetzung von
  Deutschfördermaßnahmen (§ 8h Abs. 3a) für das Schuljahr 2026/2027 der zuständigen Schulbehörde bis spätestens 15. April
  2026 zur Kenntnis zu bringen.“
* **§ 43 Abs 3 Satz 3 SchOG:** „Sind weniger als zehn Schülerinnen oder Schüler einer Klasse zur Teilnahme am Ethikunterricht
  verpflichtet, so sind sie zunächst mit Schülerinnen oder Schülern anderer Klassen der gleichen Schulstufe, dann anderer
  Klassen der Schule und schließlich anderer Schulen zusammenzuziehen, bis die Zahl mindestens zehn beträgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH und VfGH zu `SchOG §8h`, `SchOG §8d`, `SchOG §43`. VwGH Ro 2020/10/0003 (5. 10. 2020, Rechtssatz
`ECLI:AT:VWGH:2020:RO2020100003.J01`) nennt § 8h Abs 3 SchOG nur in der Normenkette, betrifft aber die Beweiskraft von
Zeugnissen von Privatschulen; VwGH Ro 2024/15/0019 (2. 9. 2026) betrifft die Umsatzsteuer der Tagesbetreuung (Rechtssatz
`ECLI:AT:VWGH:2026:RO2024150019.J04`: eine getrennte nach-schulische Tagesbetreuung ohne Annahmezwang sei „prima facie“ keine der
öffentlichen Hand vorbehaltene Tätigkeit). Zu den Mindestzahlen oder zur Frist gibt es keine Entscheidung.

## Befunde

* **Ab 15, in Notfällen ab 12 (`tagesbetreuung_grenze`):** 14 angemeldete Schüler lösen die Pflicht nach § 8d Abs 3 nicht aus,
  15 jedenfalls; 12 bis 14 nur, wenn sonst keine schulische Tagesbetreuung zustande käme (Lesart, siehe Annahme 1: Die 12 gilt hier für jede Führung). Unter 12 gibt es nach dieser Regel
  keine Pflicht. Da § 8d Abs 3 eine Grundsatzbestimmung ist, gilt für die einzelne Schule das Ausführungsgesetz des Landes (nicht modelliert).
* **Zwei Drittel sind „aufgerundet“ (`zweidrittel_grenze`):** Bei 20 betroffenen Schülern genügen 14 zustimmende
  Erziehungsberechtigte (14 sind mehr als 13,3), 13 genügen nicht.
* **Die Frist für Sprachförderkonzepte war 2026 länger (`konzept_2026_laenger`):** Für das Schuljahr 2026/27 gilt nach § 130e der
  15. April 2026, in den anderen Jahren der 31. März; ein Konzept vom 10. April 2026 war für 2026/27 rechtzeitig, für das Schuljahr
  2027/28 wäre es im April 2027 zu spät.
* **Die Ethikgruppe hat mindestens zehn (`ethik_mindestens_zehn`):** Gelingt das schrittweise Zusammenziehen (Klasse, gleiche
  Schulstufe, Schule, andere Schulen), hat die Gruppe mindestens zehn Schüler; gelingt es nicht, sagt das Modell
  `nichtErreichbar` und nicht „entfällt“ oder „zulässig“.

**Annahmen:** (1) § 8d Abs 3 wird als Mindestzahl „jedenfalls“ verstanden: ab 15 immer, ab 12 bei sonstigem Nichtzustandekommen;
unterhalb gibt es keine Pflicht aus dieser Regel (der Ausgang `nichtAusDieserRegel` heißt nicht „verboten“). Ob die Zahl 12 nur
für die schulartenübergreifende Führung gilt (Wortlaut „auch bei schulartenübergreifender Führung“), ist als Lesart
offen; das Modell wendet sie auf jede Führung an und entscheidet die Frage nicht. (2) „Zu geringe Schülerzahl“ in § 8h Abs 2 wird als „unter acht“ gelesen; das Gesetz sagt nur „jedenfalls ab acht“.
(3) „Zwei Drittel“ heißt `2 · gesamt ≤ 3 · zustimmende` (mindestens). (4) Das Sprachförderkonzept wird nach der Kalenderjahr-
Regel gerechnet: das vorangehende Schuljahr des Schuljahres, das im September `jahr` beginnt, enthält den 31. März `jahr`;
die Zählweise der Tage ist nicht geregelt, die Frist wird als Datum geprüft. Für Schuljahre vor 2026/27 ist die Frist nicht
modelliert (`none`), weil § 8h Abs 3a und 3b in dieser Form erst seit 19. Februar 2026 gelten (Fassung `NOR40275485`).

## Nicht modelliert

* Die schulautonome Abweichung von den Mindestzahlen (§ 8h Abs 3a), die Dauer der Deutschförderkurse in der Berufsschule
  (§ 8h Abs 5: höchstens vier Wochenstunden), Sprachstartgruppen und Sprachförderkurse (§ 8e, nur für die Schuljahre
  2016/17 bis 2018/19), die Festlegung der Standorte der Tagesbetreuung nach den Schulerhaltungsvorschriften, die
  Zustimmung von Lehrern und Erziehungsberechtigten im Einzelnen (nur die Zahlen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Mindestzahlen

open AustrianLawLean.Grundlagen

/-- „Mindestens zwei Drittel“: `zahl` ist mindestens zwei Drittel von `gesamt` (`2 · gesamt ≤ 3 · zahl`) und `gesamt` ist
    nicht leer. Gilt in § 8d Abs 1, § 7 Abs 7 und § 8a Abs 2. -/
def zweiDrittel (zahl gesamt : Nat) : Bool := decide (0 < gesamt) && decide (2 * gesamt ≤ 3 * zahl)

/-- § 8d Abs 1 Satz 3: Eine Klasse darf mit verschränkter Abfolge von Unterricht und Betreuung geführt werden, wenn alle
    Schüler der Klasse für die ganze Woche angemeldet sind und die Erziehungsberechtigten von mindestens zwei Dritteln der
    betroffenen Schüler und mindestens zwei Drittel der betroffenen Lehrer zustimmen. -/
def verschraenktZulaessig (alleGanzeWoche : Bool) (ebZustimmend schueler lehrerZustimmend lehrer : Nat) : Bool :=
  alleGanzeWoche && zweiDrittel ebZustimmend schueler && zweiDrittel lehrerZustimmend lehrer

/-- Befund (beidseitig): Bei 20 Schülern genügen 14 zustimmende Erziehungsberechtigte (14 · 3 = 42 ≥ 40), 13 genügen nicht
    (39 < 40); bei 9 Lehrern 6. -/
theorem zweidrittel_grenze :
    zweiDrittel 14 20 = true ∧ zweiDrittel 13 20 = false ∧ zweiDrittel 6 9 = true ∧ zweiDrittel 5 9 = false ∧
    zweiDrittel 0 0 = false := by decide

/-- Befund: Die verschränkte Führung braucht alle drei Bedingungen; eine einzige fehlende genügt, um sie auszuschließen. -/
theorem verschraenkt_alle_bedingungen :
    verschraenktZulaessig true 14 20 6 9 = true ∧ verschraenktZulaessig false 14 20 6 9 = false ∧
    verschraenktZulaessig true 13 20 6 9 = false ∧ verschraenktZulaessig true 14 20 5 9 = false := by decide

/-- Folge von § 8d Abs 3 für die Tagesbetreuung. -/
inductive Betreuung where
  /-- Die Tagesbetreuung ist jedenfalls zu führen. -/
  | jedenfallsZuFuehren
  /-- Aus dieser Regel folgt keine Pflicht (das heißt nicht: verboten). -/
  | nichtAusDieserRegel
  deriving DecidableEq, Repr

/-- § 8d Abs 3: Tagesbetreuung an einer öffentlichen allgemeinbildenden Pflichtschule jedenfalls ab 15 angemeldeten Schülern,
    bei sonstigem Nichtzustandekommen einer schulischen Tagesbetreuung jedenfalls ab 12. -/
def tagesbetreuung (angemeldet : Nat) (sonstNichtZustandegekommen : Bool) : Betreuung :=
  if 15 ≤ angemeldet then .jedenfallsZuFuehren
  else if 12 ≤ angemeldet && sonstNichtZustandegekommen then .jedenfallsZuFuehren
  else .nichtAusDieserRegel

/-- Befund (beidseitig): 15 angemeldete Schüler: jedenfalls; 14 nur im Notfall; 12 im Notfall, 11 auch dann nicht. -/
theorem tagesbetreuung_grenze :
    tagesbetreuung 15 false = .jedenfallsZuFuehren ∧ tagesbetreuung 14 false = .nichtAusDieserRegel ∧
    tagesbetreuung 14 true = .jedenfallsZuFuehren ∧ tagesbetreuung 12 true = .jedenfallsZuFuehren ∧
    tagesbetreuung 11 true = .nichtAusDieserRegel := by decide

/-- Folge von § 8h Abs 2 und 3 für die Deutschförderung. -/
inductive Gruppe where
  /-- Eine eigene Deutschförderklasse bzw. ein eigener Deutschförderkurs ist jedenfalls einzurichten. -/
  | eigeneGruppe
  /-- Keine Pflicht zur eigenen Gruppe; bei zu geringer Schülerzahl wird integrativ unterrichtet (Annahme 2). -/
  | keinePflichtZurEigenenGruppe
  deriving DecidableEq, Repr

/-- § 8h Abs 2 und 3: eigene Deutschförderklasse bzw. eigener Deutschförderkurs jedenfalls ab acht Schülern. -/
def deutschfoerderGruppe (schueler : Nat) : Gruppe :=
  if 8 ≤ schueler then .eigeneGruppe else .keinePflichtZurEigenenGruppe

/-- Befund (beidseitig): Acht Schüler: eigene Gruppe; sieben: keine Pflicht dazu. -/
theorem deutschfoerder_grenze :
    deutschfoerderGruppe 8 = .eigeneGruppe ∧ deutschfoerderGruppe 7 = .keinePflichtZurEigenenGruppe := by decide

/-- § 8h Abs 2 Satz 2: Eine Deutschförderklasse dauert ein Semester und ist „so oft, längstens jedoch vier Mal“ zu besuchen:
    Darf sie nach `bisher` Besuchen noch einmal besucht werden? -/
def klasseNochMoeglich (bisher : Nat) : Bool := decide (bisher < 4)

/-- § 8h Abs 2 beidseitig: Nach drei Semestern ist ein viertes noch möglich, nach vier nicht mehr. -/
theorem klasse_vier_mal : klasseNochMoeglich 3 = true ∧ klasseNochMoeglich 4 = false := by decide

/-- § 8h Abs 3: Dauer eines Deutschförderkurses in Unterrichtsjahren: ein oder höchstens zwei. -/
def kursDauerZulaessig (jahre : Nat) : Bool := decide (1 ≤ jahre ∧ jahre ≤ 2)

/-- § 8h Abs 3 beidseitig: Zwei Unterrichtsjahre sind noch zulässig, drei nicht, null auch nicht. -/
theorem kurs_dauer_grenze :
    kursDauerZulaessig 1 = true ∧ kursDauerZulaessig 2 = true ∧ kursDauerZulaessig 3 = false ∧
    kursDauerZulaessig 0 = false := by decide

/-- § 8h Abs 3b mit § 130e: Frist, bis zu der das Sprachförderkonzept für das Schuljahr, das im September `jahr` beginnt, der
    Schulbehörde zur Kenntnis zu bringen ist: 31. März `jahr` (§ 8h Abs 3b), für das Schuljahr 2026/27 abweichend der 15. April
    2026 (§ 130e). Für frühere Schuljahre `none` (nicht modelliert). -/
def konzeptFrist (jahr : Nat) : Option Datum :=
  if jahr < 2026 then none
  else if jahr = 2026 then some ⟨2026, 4, 15⟩
  else some ⟨jahr, 3, 31⟩

/-- Ist das Konzept am Tag `eingang` rechtzeitig für das Schuljahr, das im September `jahr` beginnt? -/
def konzeptRechtzeitig (jahr : Nat) (eingang : Datum) : Option Bool :=
  (konzeptFrist jahr).map fun f => Datum.le eingang f

/-- Befund (beidseitig): Für 2026/27 ist der 15. April 2026 noch rechtzeitig, der 16. April nicht; nach der Regel des § 8h Abs 3b allein
    wäre schon der 1. April 2026 zu spät gewesen. Für 2027/28 gilt der 31. März 2027: der 10. April 2027 ist zu spät. -/
theorem konzept_2026_laenger :
    konzeptRechtzeitig 2026 ⟨2026, 4, 15⟩ = some true ∧ konzeptRechtzeitig 2026 ⟨2026, 4, 16⟩ = some false ∧
    konzeptRechtzeitig 2026 ⟨2026, 4, 10⟩ = some true ∧ konzeptRechtzeitig 2027 ⟨2027, 3, 31⟩ = some true ∧
    konzeptRechtzeitig 2027 ⟨2027, 4, 1⟩ = some false ∧ konzeptRechtzeitig 2027 ⟨2027, 4, 10⟩ = some false ∧
    konzeptRechtzeitig 2025 ⟨2025, 3, 1⟩ = none := by decide

/-- Wo das Konzept 2026/27 am 1. April 2026 eingeht, wäre es nach § 8h Abs 3b allein (31. März) zu spät, nach § 130e nicht. -/
theorem konzept_130e_verlaengert :
    Datum.le ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ = false ∧ konzeptRechtzeitig 2026 ⟨2026, 4, 1⟩ = some true := by decide

/-- Die Stufen, in denen die Ethikgruppe zusammengezogen wird (§ 43 Abs 3 Satz 3). -/
inductive Ethikgruppe where
  | eigeneKlasse
  | mitGleicherSchulstufe
  | mitSchule
  | mitAnderenSchulen
  /-- Auch nach dem Zusammenziehen aller bleibt die Zahl unter zehn (das Gesetz sagt nicht, was dann gilt). -/
  | nichtErreichbar
  deriving DecidableEq, Repr

/-- § 43 Abs 3 Satz 3: Bei weniger als zehn Schülern der Klasse wird die Gruppe zunächst mit anderen Klassen der gleichen
    Schulstufe, dann anderen Klassen der Schule, schließlich anderen Schulen aufgefüllt, bis es mindestens zehn sind.
    Eingaben: Schüler der Klasse, weitere der gleichen Schulstufe, weitere anderer Klassen der Schule, weitere anderer Schulen. -/
def ethikGruppe (klasse gleicheStufe schule andere : Nat) : Ethikgruppe :=
  if 10 ≤ klasse then .eigeneKlasse
  else if 10 ≤ klasse + gleicheStufe then .mitGleicherSchulstufe
  else if 10 ≤ klasse + gleicheStufe + schule then .mitSchule
  else if 10 ≤ klasse + gleicheStufe + schule + andere then .mitAnderenSchulen
  else .nichtErreichbar

/-- Befund: Ist die Ethikgruppe erreicht (nicht `nichtErreichbar`), sind es mindestens zehn Schüler. -/
theorem ethik_mindestens_zehn (k g s a : Nat) (h : ethikGruppe k g s a ≠ .nichtErreichbar) :
    10 ≤ k + g + s + a := by
  unfold ethikGruppe at h
  by_cases h1 : 10 ≤ k
  · omega
  by_cases h2 : 10 ≤ k + g
  · omega
  by_cases h3 : 10 ≤ k + g + s
  · omega
  by_cases h4 : 10 ≤ k + g + s + a
  · exact h4
  · simp [h1, h2, h3, h4] at h

/-- Befund (beidseitig): Zehn in der Klasse: eigene Klasse; neun reichen nicht und werden mit der gleichen Schulstufe aufgefüllt;
    erst wenn auch dort zu wenige sind, kommt die Schule, dann andere Schulen. -/
theorem ethik_grenze :
    ethikGruppe 10 0 0 0 = .eigeneKlasse ∧ ethikGruppe 9 0 0 0 = .nichtErreichbar ∧
    ethikGruppe 9 1 0 0 = .mitGleicherSchulstufe ∧ ethikGruppe 9 0 1 0 = .mitSchule ∧
    ethikGruppe 9 0 0 1 = .mitAnderenSchulen ∧ ethikGruppe 4 3 2 1 = .mitAnderenSchulen ∧
    ethikGruppe 4 3 2 0 = .nichtErreichbar := by decide

end AustrianLawLean.SchOG.Mindestzahlen
