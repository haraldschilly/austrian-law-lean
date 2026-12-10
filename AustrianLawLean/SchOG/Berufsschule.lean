/-!
# Berufsschule: Unterrichtsformen, Lehrgangsdauer und Mindestumfang (§§ 48, 49 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer 10009265):
§ 48 (`NOR40197603`), § 49 (`NOR40197649`); eine kundgemachte künftige Fassung gibt es nicht (Abfrage mit `--datum 2030-01-01`
liefert dieselben Dokumentnummern).

Zitate:
* **§ 48 Abs 1 SchOG (Grundsatzbestimmung):** „Die Berufsschulen umfassen so viele Schulstufen (Schuljahre), wie es der Dauer des
  Lehrverhältnisses (Ausbildungsverhältnisses) entspricht, wobei jeder Schulstufe – soweit es die Schülerzahl zuläßt – eine Klasse
  zu entsprechen hat.“
* **§ 49 Abs 2 SchOG (Grundsatzbestimmung):** „Die Berufsschulen sind – bei gleichem Unterrichtsausmaß – zu führen: a) als
  ganzjährige Berufsschulen mit mindestens einem vollen Schultag oder mindestens zwei halben Schultagen in der Woche; oder b)
  als lehrgangsmäßige Berufsschulen mit einem in jeder Schulstufe mindestens acht – in Schulstufen, die einem halben Jahr des
  Lehrverhältnisses entsprechen, mindestens vier – Wochen dauernden Unterricht; die dem halben Jahr des Lehrverhältnisses
  entsprechende Unterrichtszeit kann auch auf die vorhergehenden Schulstufen aufgeteilt werden; oder c) als saisonmäßige
  Berufsschulen mit einem auf eine bestimmte Jahreszeit zusammengezogenen Unterricht.“
* **§ 49 Abs 4 SchOG (Grundsatzbestimmung):** „Im Falle einer Unterbrechung des Lehrganges an einer lehrgangsmäßigen Berufsschule
  aus Anlass von Ferien oder aus sonstigen organisatorischen Gründen ist die volle Gesamtdauer des lehrplanmäßig vorgesehenen
  Unterrichtes anzustreben; keinesfalls darf die im Lehrplan vorgesehene Zahl der Unterrichtsstunden für die jeweilige Schulstufe um
  mehr als ein Zehntel unterschritten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH und VfGH zu `SchOG §49` (je null Treffer). Zu den Zahlen von § 49 gibt es keine Entscheidung im RIS.

## Grundsatz und Ausführung

§§ 48 und 49 sind Grundsatzbestimmungen für die öffentlichen Berufsschulen (siehe `SchOG.Grundsatz`); die Ausführungsgesetze der Länder
setzen sie um und sind nicht modelliert. Die Zahlen unten sind daher die Grundsätze des Bundes, nicht das, was in einem Bundesland
im Einzelnen gilt.

## Befunde

* **Ganzjährig, lehrgangsmäßig, saisonmäßig (`unterrichtsform_beispiele`):** Die ganzjährige Berufsschule braucht mindestens einen
  vollen oder zwei halbe Schultage je Woche; die lehrgangsmäßige in jeder Schulstufe mindestens acht Wochen, in einer Schulstufe für
  ein halbes Jahr des Lehrverhältnisses mindestens vier Wochen.
* **Ein Zehntel Spielraum (`stunden_grenze`):** Bei 200 vorgesehenen Unterrichtsstunden sind 180 noch zulässig, 179 nicht mehr.
  Die Grenze ist eine Untergrenze: Wer mehr als das Lehrplanausmaß unterrichtet, unterschreitet sie nicht (`mehr_ist_zulaessig`).

**Annahmen:** (1) „mindestens zwei halben Schultagen in der Woche“ ist als Zahl der halben Schultage gelesen, die an den Tagen der Woche anfallen. (2)
Die Stundenrechnung ist `10 · tatsächlich ≥ 9 · vorgesehen` (Fehlbetrag höchstens ein Zehntel, ohne Rundung); wie das Gesetz mit
einem Zehntel, das keine ganze Stunde ist, umgeht, sagt es nicht. (3) § 49 Abs 4 gilt nach seinem Wortlaut für den Fall einer Unterbrechung des Lehrganges an einer
lehrgangsmäßigen Berufsschule; `stundenZulaessig` rechnet nur die Grenze und prüft die Unterbrechung und die Schulform nicht. Wer sie auf eine ganzjährige oder
saisonmäßige Berufsschule anwendet, wendet sie über den Wortlaut hinaus an.

## Nicht modelliert

* Ob eine Unterbrechung vorliegt und ob die Schule lehrgangsmäßig ist (Abs 4), die Verteilung auf vorhergehende Schulstufen (Abs 2 lit b zweiter Halbsatz), der blockmäßige Unterricht (Abs 3), die Dauer des
  Lehrverhältnisses selbst (Berufsausbildungsgesetz), die Klassenzahl je Schulstufe (§ 48 Abs 1: soweit die Schülerzahl es zulässt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Berufsschule

/-- § 49 Abs 2 lit a: Eine ganzjährige Berufsschule hat mindestens einen vollen Schultag oder mindestens zwei halbe Schultage in
    der Woche. -/
def ganzjaehrigZulaessig (volleTage halbeTage : Nat) : Bool := decide (1 ≤ volleTage ∨ 2 ≤ halbeTage)

/-- § 49 Abs 2 lit b: Ein lehrgangsmäßiger Unterricht dauert in jeder Schulstufe mindestens acht Wochen, in einer Schulstufe, die einem
    halben Jahr des Lehrverhältnisses entspricht, mindestens vier. -/
def lehrgangZulaessig (halbjahresStufe : Bool) (wochen : Nat) : Bool :=
  if halbjahresStufe then decide (4 ≤ wochen) else decide (8 ≤ wochen)

/-- § 49 Abs 4: Darf die Zahl der tatsächlich erteilten Unterrichtsstunden die vorgesehene um nicht mehr als ein Zehntel unterschreiten? Das Gesetz sagt das für den
    Fall einer Unterbrechung des Lehrganges an einer lehrgangsmäßigen Berufsschule; die Funktion rechnet nur die Grenze (Annahme 3). -/
def stundenZulaessig (vorgesehen tatsaechlich : Nat) : Bool := decide (9 * vorgesehen ≤ 10 * tatsaechlich)

/-- Befund (beidseitig): Ein voller Schultag genügt; zwei halbe auch; ein halber allein nicht. Acht Wochen sind in der Regel genug,
    sieben nicht; in einer Halbjahresstufe vier, drei nicht. -/
theorem unterrichtsform_beispiele :
    ganzjaehrigZulaessig 1 0 = true ∧ ganzjaehrigZulaessig 0 2 = true ∧ ganzjaehrigZulaessig 0 1 = false ∧
    lehrgangZulaessig false 8 = true ∧ lehrgangZulaessig false 7 = false ∧
    lehrgangZulaessig true 4 = true ∧ lehrgangZulaessig true 3 = false := by decide

/-- Befund (beidseitig): Bei 200 vorgesehenen Stunden sind 180 noch zulässig, 179 nicht; bei 100: 90 und 89. -/
theorem stunden_grenze :
    stundenZulaessig 200 180 = true ∧ stundenZulaessig 200 179 = false ∧
    stundenZulaessig 100 90 = true ∧ stundenZulaessig 100 89 = false := by decide

/-- Befund: Wer mindestens so viele Stunden erteilt wie vorgesehen, unterschreitet das Ausmaß nicht. -/
theorem mehr_ist_zulaessig (v t : Nat) (h : v ≤ t) : stundenZulaessig v t = true := by
  simp only [stundenZulaessig, decide_eq_true_eq]
  omega

end AustrianLawLean.SchOG.Berufsschule
