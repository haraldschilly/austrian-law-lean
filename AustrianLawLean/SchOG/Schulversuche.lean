import AustrianLawLean.SchOG.Mindestzahlen

/-!
# Schulversuche: Dauer, Zustimmung, Anteil der Klassen (§ 7 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer 10009265):
§ 7 (`NOR40264621`, seit 23. Juli 2024). Eine kundgemachte künftige Fassung gibt es nicht (Abfrage mit `--datum 2030-01-01`
liefert dieselbe Dokumentnummer).

Zitate:
* **§ 7 Abs 1 Satz 2 SchOG:** „In Angelegenheiten, die in den schulautonomen Entscheidungsbereich fallen, dürfen keine
  Schulversuche durchgeführt werden.“
* **§ 7 Abs 3 Satz 2 und 3 SchOG:** „Die Dauer eines Schulversuches darf das Doppelte der Zahl an Schulstufen der Schule, an der
  der Schulversuch durchgeführt wird, zuzüglich zwei Schuljahre nicht übersteigen. Eine einmalige Verlängerung um zwei weitere
  Schuljahre ist zulässig.“
* **§ 7 Abs 7 Satz 1 SchOG:** „Schulversuche dürfen an einer Schule nur durchgeführt werden, wenn die Erziehungsberechtigten von
  mindestens zwei Dritteln der Schülerinnen und Schüler und mindestens zwei Drittel der Lehrerinnen und Lehrer der betreffenden
  Schule dem Schulversuch zustimmen.“
* **§ 7 Abs 7 Satz 2 SchOG:** „Ist ein Schulversuch nur für einzelne Klassen einer Schule geplant, darf ein derartiger
  Schulversuch nur eingerichtet werden, wenn die Erziehungsberechtigten von mindestens zwei Dritteln der Schülerinnen und
  Schüler, welche diese Klasse voraussichtlich besuchen werden, und mindestens zwei Drittel der Lehrerinnen und Lehrer, welche in
  dieser Klasse voraussichtlich unterrichten werden, zustimmen“
* **§ 7 Abs 8 SchOG:** „Die Anzahl der Klassen an öffentlichen und mit dem Öffentlichkeitsrecht ausgestatteten Schulen, an denen
  Schulversuche durchgeführt werden, darf 5 vH der Klassen an diesen Schulen im Bundesgebiet, soweit es sich aber um
  Schulversuche an öffentlichen Pflichtschulen und diesen entsprechenden Privatschulen mit Öffentlichkeitsrecht handelt, 5 vH
  der Klassen an diesen Schulen im jeweiligen Bundesland nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH zu `SchOG §7` (fünf Rechtssätze zu VwGH 2001/10/0121 vom 29. 3. 2005, Schulversuch „Ethik“ nach § 7 in der
Fassung 1996: Feststellungsbescheid, Kundmachung des Schulversuchsplans, Art 6 EMRK; sie betreffen die Dauer, die Zustimmung und die
Fünf-Prozent-Grenze nicht) und VfGH zu `SchOG §7` (null Treffer). Zu den hier gerechneten Zahlen gibt es keine Entscheidung.

## Befunde

* **Dauer 2n + 2, verlängert 2n + 4 (`hoechstdauer_formel`):** Eine Schule mit vier Schulstufen (Mittelschule) darf höchstens
  10 Schuljahre, mit der einmaligen Verlängerung 12 Schuljahre lang einen Schulversuch führen; eine Schule mit fünf Schulstufen
  (berufsbildende höhere Schule) 12, verlängert 14.
* **Zweidrittel ist doppelt verlangt (`schulversuch_zustimmung_beide`):** Es müssen die Erziehungsberechtigten von mindestens
  zwei Dritteln der Schüler und mindestens zwei Drittel der Lehrer zustimmen; mit nur einer der beiden Mehrheiten gibt es
  keinen Schulversuch.
* **Fünf von hundert (`klassenanteil_grenze`):** Bei 1000 Klassen sind 50 Versuchsklassen noch zulässig, 51 nicht.

**Annahmen:** (1) Die Zahl der Schulstufen ist eine Eingabe (siehe `SchOG.Schulstufen`). (2) Ein Schulversuch hat nach dem Wortlaut „nur“
bei Zustimmung beider Gruppen zu laufen; ob eine spätere Zustimmung nachträglich heilt, ist nicht modelliert. (3) „5 vH der Klassen“
heißt `100 · Versuchsklassen ≤ 5 · Klassen`; die Bezugsmenge (Bundesgebiet oder Bundesland) ist eine Eingabe. (4) An Berufsschulen tritt
an die Stelle der Zustimmung der Erziehungsberechtigten die der Schülerinnen und Schüler (Abs 7 Satz 3); das Modell rechnet in beiden
Fällen mit der Zahl der Zustimmenden.

## Nicht modelliert

* Der Schulversuchsplan (Abs 3 Satz 1), die Genehmigung und Betreuung (Abs 1, 5, 9), die Überführung in das Regelschulwesen (Abs 4), die
  Anhörung des Schulforums (Abs 6), Privatschulen mit Öffentlichkeitsrecht (Abs 2), das Verhältnis zu Schulversuchen vor 2024.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Schulversuche

open AustrianLawLean.SchOG.Mindestzahlen (zweiDrittel)

/-- § 7 Abs 3: Höchstdauer eines Schulversuchs in Schuljahren: das Doppelte der Zahl der Schulstufen zuzüglich zwei, mit der
    einmaligen Verlängerung um zwei weitere. -/
def hoechstdauer (schulstufen : Nat) (verlaengert : Bool) : Nat :=
  2 * schulstufen + 2 + (if verlaengert then 2 else 0)

/-- Befund: Die Verlängerung erhöht die Höchstdauer genau um zwei Schuljahre. *Ausgewiesen:* entfaltet die Definition. -/
theorem hoechstdauer_formel (n : Nat) :
    hoechstdauer n false = 2 * n + 2 ∧ hoechstdauer n true = hoechstdauer n false + 2 := by
  simp [hoechstdauer]

/-- § 7 Abs 3 beidseitig: Vier Schulstufen: 10 Schuljahre noch zulässig, 11 nicht; verlängert 12, nicht 13. Fünf Schulstufen: 12 und 14. -/
theorem dauer_grenze :
    hoechstdauer 4 false = 10 ∧ hoechstdauer 4 true = 12 ∧ hoechstdauer 5 false = 12 ∧ hoechstdauer 5 true = 14 ∧
    decide (11 ≤ hoechstdauer 4 false) = false ∧ decide (13 ≤ hoechstdauer 4 true) = false := by decide

/-- § 7 Abs 7: Zustimmung zum Schulversuch: Erziehungsberechtigte von mindestens zwei Dritteln der (betroffenen) Schüler und mindestens
    zwei Drittel der (betroffenen) Lehrer. -/
def zustimmung (ebZustimmend schueler lehrerZustimmend lehrer : Nat) : Bool :=
  zweiDrittel ebZustimmend schueler && zweiDrittel lehrerZustimmend lehrer

/-- Befund: Beide Mehrheiten sind nötig. Bei 30 Schülern und 12 Lehrern genügen 20 und 8 (20 · 3 = 60 ≥ 60, 8 · 3 = 24 ≥ 24); mit 19 oder
    7 nicht. -/
theorem schulversuch_zustimmung_beide :
    zustimmung 20 30 8 12 = true ∧ zustimmung 19 30 8 12 = false ∧ zustimmung 20 30 7 12 = false := by decide

/-- § 7 Abs 8: Darf der Anteil der Klassen mit Schulversuch 5 vH der Klassen der Bezugsmenge nicht übersteigen? -/
def klassenanteilZulaessig (versuchsklassen klassen : Nat) : Bool := decide (100 * versuchsklassen ≤ 5 * klassen)

/-- Befund (beidseitig): Bei 1000 Klassen sind 50 Versuchsklassen noch zulässig, 51 nicht. -/
theorem klassenanteil_grenze :
    klassenanteilZulaessig 50 1000 = true ∧ klassenanteilZulaessig 51 1000 = false := by decide

/-- Hindernisse für einen Schulversuch. -/
inductive Hindernis where
  | schulautonom
  | dauerZuLang
  | zustimmungFehlt
  | klassenanteilUeberschritten
  deriving DecidableEq, Repr

/-- Ein geplanter Schulversuch (alle Felder ohne Voreinstellung). -/
structure Schulversuch where
  /-- Die Angelegenheit fällt in den schulautonomen Entscheidungsbereich (§ 7 Abs 1 Satz 2). -/
  schulautonomeAngelegenheit : Bool
  schulstufen : Nat
  dauer : Nat
  verlaengert : Bool
  ebZustimmend : Nat
  schueler : Nat
  lehrerZustimmend : Nat
  lehrer : Nat
  versuchsklassen : Nat
  klassen : Nat

/-- § 7 Abs 1, 3, 7, 8: die Hindernisse (leer heißt: nach diesen Zahlen nicht ausgeschlossen, nicht „genehmigt“). -/
def hindernisse (v : Schulversuch) : List Hindernis :=
  (if v.schulautonomeAngelegenheit then [Hindernis.schulautonom] else []) ++
  (if v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert then [] else [Hindernis.dauerZuLang]) ++
  (if zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer then [] else [Hindernis.zustimmungFehlt]) ++
  (if klassenanteilZulaessig v.versuchsklassen v.klassen then [] else [Hindernis.klassenanteilUeberschritten])

/-- Ein Schulversuch an einer Mittelschule (vier Schulstufen), der alle Zahlen einhält. -/
def beispiel : Schulversuch :=
  { schulautonomeAngelegenheit := false, schulstufen := 4, dauer := 10, verlaengert := false, ebZustimmend := 20,
    schueler := 30, lehrerZustimmend := 8, lehrer := 12, versuchsklassen := 50, klassen := 1000 }

/-- Nicht-Leerheit und Grenzen: Das Beispiel hat kein Hindernis; ein Schuljahr mehr, eine Stimme weniger, eine Klasse mehr oder eine
    schulautonome Angelegenheit schaffen genau das jeweilige Hindernis. -/
theorem hindernisse_beispiele :
    hindernisse beispiel = [] ∧
    hindernisse { beispiel with dauer := 11 } = [.dauerZuLang] ∧
    hindernisse { beispiel with ebZustimmend := 19 } = [.zustimmungFehlt] ∧
    hindernisse { beispiel with versuchsklassen := 51 } = [.klassenanteilUeberschritten] ∧
    hindernisse { beispiel with schulautonomeAngelegenheit := true } = [.schulautonom] ∧
    hindernisse { beispiel with verlaengert := true, dauer := 12 } = [] := by decide

end AustrianLawLean.SchOG.Schulversuche
