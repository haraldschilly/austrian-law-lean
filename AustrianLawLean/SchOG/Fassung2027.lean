import AustrianLawLean.Grundlagen.Datum

/-!
# Sonderformen der AHS und Semestrierung: geltende Fassung und die Fassung ab 2027 (§§ 6, 35, 37, 40, 45 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 und kundgemachte Fassungen ab 1. August und 1. September 2027 (CC BY 4.0).
Schulorganisationsgesetz (SchOG, Gesetzesnummer 10009265):
* § 6: geltend ab 1. Juli 2022 (`NOR40244961`), ab 1. August 2027 `NOR40275483`.
* § 35: geltend ab 1. September 2010 (`NOR40119287`), ab 1. September 2027 `NOR40275490`.
* § 37: geltend ab 1. November 2022 (`NOR40247630`), ab 1. September 2027 `NOR40275491`.
* § 40: geltend ab 1. November 2022 (`NOR40247631`), ab 1. September 2027 `NOR40275493`.
* § 45: geltend ab 17. Februar 2006 (`NOR40074657`), ab 1. September 2027 `NOR40275494`.
* § 39: geltend `NOR40279922`, ab 1. September 2027 `NOR40279923` (siehe unten, nicht modelliert).
* § 131 (Inkrafttreten, `NOR40279924`): Abs 52 Z 3 und 4 für BGBl. I Nr. 2/2026.

Zitate (geltende Fassung):
* **§ 37 Abs 1 SchOG (bis 31. August 2027):** „Sonderformen der allgemeinbildenden höheren Schulen sind: 1. das Aufbaugymnasium und das
  Aufbaurealgymnasium, 2. das Gymnasium für Berufstätige, das Realgymnasium für Berufstätige und das Wirtschaftskundliche Realgymnasium
  für Berufstätige, 3. allgemeinbildende höhere Schulen unter besonderer Berücksichtigung der musischen, der sportlichen oder der
  englischsprachigen Ausbildung, wobei die musische oder sportliche Ausbildung auch englischsprachig geführt werden kann, 4. das
  Werkschulheim.“
* **§ 37 Abs 2 Satz 1 SchOG (bis 31. August 2027):** „Das Aufbaugymnasium und das Aufbaurealgymnasium umfassen eine vierjährige Oberstufe;
  eine einjährige Übergangsstufe kann eingerichtet werden.“
* **§ 37 Abs 6 SchOG (bis 31. August 2027):** „Das Werkschulheim umfasst eine fünfjährige Oberstufe, in der neben der höheren Allgemeinbildung
  eine Handwerksausbildung zu vermitteln ist.“

Zitate (Fassung ab 1. September 2027):
* **§ 37 Abs 1 SchOG (ab 1. September 2027):** „Sonderformen der allgemeinbildenden höheren Schulen sind: 1. das Werkschulheim, 2. das Gymnasium für
  Berufstätige, das Realgymnasium für Berufstätige und das Wirtschaftskundliche Realgymnasium für Berufstätige, 3. allgemeinbildende
  höhere Schulen unter besonderer Berücksichtigung der musischen, der sportlichen oder der englischsprachigen Ausbildung, wobei die
  musische oder sportliche Ausbildung auch englischsprachig geführt werden kann.“
* **§ 37 Abs 2 SchOG (ab 1. September 2027):** „Das Werkschulheim umfasst eine fünfjährige Oberstufe, in der neben der höheren Allgemeinbildung
  eine Handwerksausbildung zu vermitteln ist.“
* **§ 131 Abs 52 Z 3 und 4 SchOG:** „§ 6 Abs. 2, 2a und 2b tritt mit 1. August 2027 in Kraft; 4. § 35 Abs. 4, § 37 Abs. 1, 2 und 4, § 39 Abs. 5, § 40
  Abs. 6 und § 45 Abs. 2 treten mit 1. September 2027 in Kraft; gleichzeitig tritt § 37 Abs. 6 außer Kraft“
* **§ 6 Abs 2b SchOG (ab 1. August 2027):** „Wenn die Änderung eines für eine Schule zur Anwendung gelangenden Lehrplans gemäß Abs. 1 eine neuerliche
  Semestrierung durch die Schulleitung gemäß Abs. 2a erfordert, ist die Verordnung über die Semestrierung bis spätestens 1. Februar desjenigen
  Schuljahres, das dem Schuljahr vorangeht, in dem die Änderung des betreffenden Lehrplans in der 10. Schulstufe erstmals zur Anwendung
  gelangen soll, zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH zu `SchOG §35` (fünf Rechtssätze, darunter VwGH Ro 2023/10/0014 zur Übergangsstufe, siehe `SchOG.Schulstufen`),
`SchOG §37` (zwei, siehe `SchOG.Erwachsene`) und `SchOG §6` (zwei Rechtssätze, VwGH 2012/12/0074 und 95/04/0083, zum Lehrplan; keiner zur
Semestrierung). Keine Entscheidung zur Neufassung ab 2027.

## Befunde

* **Das Aufbaugymnasium entfällt zum 1. September 2027 (`aufbau_entfaellt`):** Bis 31. August 2027 sind das Aufbaugymnasium und das
  Aufbaurealgymnasium Sonderformen der AHS (§ 37 Abs 1 Z 1), ab 1. September 2027 nicht mehr; die anderen drei Sonderformen bleiben
  (`neue_sonderformen_waren_alt`). Das Werkschulheim dauert in beiden Fassungen fünf Jahre (`werkschulheim_gleich`).
* **Verweise folgen (Wortlaut, nicht modelliert):** § 40 Abs 6 verweist ab 2027 für die Sonderformen mit sinngemäßer Geltung der Abs 1 bis 4 auf „§ 37 Abs. 1 Z 1 und 3“
  statt „Z 3 und 4“ (das Werkschulheim ist ab 2027 Z 1); der Satz über die Aufnahme in das Aufbaugymnasium entfällt.
* **Semestrierung: 1. Februar vor dem Schuljahr (`semestrierungsfrist_beispiel`):** Ab 1. August 2027 ist die Verordnung zur Semestrierung bis zum 1.
  Februar des Schuljahres zu erlassen, das dem vorangeht, in dem die Lehrplanänderung erstmals in der 10. Schulstufe gilt; zum Schuljahr 2028/29
  also der 1. Februar 2028. Vor dem 1. August 2027 gibt es die Frist nicht (`none`).

**Annahmen:** (1) Der Wortlaut „desjenigen Schuljahres, das dem Schuljahr vorangeht, in dem die Änderung des betreffenden Lehrplans in der 10. Schulstufe erstmals zur Anwendung gelangen soll“ wird so gelesen, dass das Schuljahr, in dem die Änderung erstmals in der 10. Schulstufe gilt, im
September `jahr` beginnt; das vorangehende Schuljahr liegt im Februar im Kalenderjahr `jahr`. (2) Für die Fassung gilt das Kalenderdatum (§ 131
Abs 52), nicht das Schuljahr; für klassenweise aufsteigendes Inkrafttreten (§ 39 Abs 1, siehe unten) gilt das nicht.

## Nicht modelliert

* § 39 (Lehrplan der AHS): Die geltende Fassung (`NOR40279922`) und die Fassung ab 1. September 2027 (`NOR40279923`) unterscheiden sich (a) in der
  Aufzählung der Pflichtgegenstände in Abs 1 und (b) in Abs 5: Der Verweis auf das Werkschulheim lautet ab 2027 „§ 37 Abs. 2“ statt „§ 37 Abs. 6“ (Wortlaut,
  nicht modelliert). Für Abs 1 gilt nach § 131 Abs 53 (BGBl. I Nr. 76/2026) ein gestaffeltes Inkrafttreten: die Fassung der Z 1 mit Ablauf des Tages der
  Kundmachung, die der Z 2 klassenweise aufsteigend (5. Klassen am 1. September 2027, 6. Klassen am 1. September 2028, weitere jeweils am
  1. September der Folgejahre), die der Z 3 am 1. September 2027. Welche Zeile der RIS-Fassung ab 1. September 2027 welcher Z entspricht, ist nicht
  untersucht. Die Pflichtgegenstände sind kein Gegenstand des Pakets.
* § 35 Abs 4, § 40 Abs 6 und § 45 Abs 2 in der Fassung ab 2027 nur insoweit, als sie den Wegfall des Aufbaugymnasiums nachvollziehen (Bezeichnungen,
  Aufnahme nach § 40 Abs 6 Satz 1), die Übergangsregeln für Schüler, die am 1. September 2027 im Aufbaugymnasium sind (keine gefunden).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Fassung2027

open AustrianLawLean.Grundlagen

/-- Die Fassung der Sonderformen der AHS: bis 31. August 2027 oder ab 1. September 2027 (§ 131 Abs 52 Z 4: §§ 35 Abs 4, 37, 39 Abs 5, 40 Abs 6, 45 Abs 2). Für die
    Semestrierung gilt der 1. August 2027 (§ 131 Abs 52 Z 3, § 6 Abs 2 bis 2b; `semestrierungsfrist`), nicht diese Grenze. -/
inductive Fassung where
  | bis2027
  | ab2027
  deriving DecidableEq, Repr

/-- Welche Fassung gilt am Tag `d`? Die neue ab 1. September 2027. -/
def fassungAm (d : Datum) : Fassung := if Datum.lt d ⟨2027, 9, 1⟩ then .bis2027 else .ab2027

/-- Sonderformen der allgemeinbildenden höheren Schulen nach § 37 Abs 1. -/
inductive Sonderform where
  | aufbaugymnasium
  | berufstaetige
  | musischSportlichEnglisch
  | werkschulheim
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Sonderformen in der jeweiligen Fassung. Bis 31. August 2027 mit dem Aufbaugymnasium und dem Aufbaurealgymnasium (Z 1), ab 1.
    September 2027 ohne. -/
def sonderformen : Fassung → List Sonderform
  | .bis2027 => [.aufbaugymnasium, .berufstaetige, .musischSportlichEnglisch, .werkschulheim]
  | .ab2027 => [.werkschulheim, .berufstaetige, .musischSportlichEnglisch]

/-- § 37 Abs 2 und 6 (bis 31. August 2027) bzw. Abs 2 (ab 1. September 2027): Dauer der Oberstufe in Jahren, soweit das Gesetz sie nennt:
    Aufbaugymnasium vier (nur bis 2027), Werkschulheim fünf. Für die übrigen Sonderformen `none` (Berufstätige: acht Semester,
    Abs 3 beziehungsweise Abs 3; Sonderformen nach Abs 5: dieselbe Zahl wie die Formen des § 36). -/
def oberstufeJahre : Fassung → Sonderform → Option Nat
  | .bis2027, .aufbaugymnasium => some 4
  | .bis2027, .werkschulheim => some 5
  | .ab2027, .werkschulheim => some 5
  | _, _ => none

/-- Befund: Das Aufbaugymnasium ist bis 31. August 2027 eine Sonderform und ab 1. September 2027 nicht mehr. -/
theorem aufbau_entfaellt :
    Sonderform.aufbaugymnasium ∈ sonderformen .bis2027 ∧ Sonderform.aufbaugymnasium ∉ sonderformen .ab2027 := by decide

/-- Befund: Jede Sonderform der neuen Fassung gab es schon in der alten; die Neufassung nimmt nur eine weg. -/
theorem neue_sonderformen_waren_alt : ∀ s ∈ sonderformen .ab2027, s ∈ sonderformen .bis2027 := by decide

/-- Befund: Die Zahl der Sonderformen sinkt von vier auf drei. -/
theorem anzahl_sonderformen : (sonderformen .bis2027).length = 4 ∧ (sonderformen .ab2027).length = 3 := by decide

/-- Befund: Das Werkschulheim hat in beiden Fassungen eine fünfjährige Oberstufe; das Aufbaugymnasium hat ab 2027 keine Dauer mehr. -/
theorem werkschulheim_gleich :
    oberstufeJahre .bis2027 .werkschulheim = some 5 ∧ oberstufeJahre .ab2027 .werkschulheim = some 5 ∧
    oberstufeJahre .bis2027 .aufbaugymnasium = some 4 ∧ oberstufeJahre .ab2027 .aufbaugymnasium = none := by decide

/-- Beidseitig am Stichtag: Der 31. August 2027 ist noch die alte, der 1. September 2027 schon die neue Fassung. -/
theorem fassung_grenze :
    fassungAm ⟨2027, 8, 31⟩ = .bis2027 ∧ fassungAm ⟨2027, 9, 1⟩ = .ab2027 := by decide

/-- Ob ein Aufbaugymnasium am Tag `d` noch Sonderform ist (Aufnahme in das Aufbaugymnasium: § 40 Abs 6 in der Fassung bis 31. August 2027, nicht modelliert). -/
def aufbauAm (d : Datum) : Bool := decide (Sonderform.aufbaugymnasium ∈ sonderformen (fassungAm d))

/-- Beispiel: Am 31. August 2027 ist das Aufbaugymnasium noch eine Sonderform, am 1. September 2027 nicht mehr. -/
theorem aufbau_am_stichtag : aufbauAm ⟨2027, 8, 31⟩ = true ∧ aufbauAm ⟨2027, 9, 1⟩ = false := by decide

/-- § 6 Abs 2b (ab 1. August 2027): Frist für die Verordnung über die Semestrierung, wenn die Lehrplanänderung im Schuljahr, das im September
    `jahr` beginnt, erstmals in der 10. Schulstufe gilt: 1. Februar `jahr`. Vor dem 1. August 2027 (am `stichtag`) gilt die Regelung nicht (`none`). -/
def semestrierungsfrist (stichtag : Datum) (jahr : Nat) : Option Datum :=
  if Datum.lt stichtag ⟨2027, 8, 1⟩ then none else some ⟨jahr, 2, 1⟩

/-- Beispiel (beidseitig): Am 1. August 2027 gilt die Frist (für 2028/29: 1. Februar 2028), am 31. Juli 2027 noch nicht. -/
theorem semestrierungsfrist_beispiel :
    semestrierungsfrist ⟨2027, 8, 1⟩ 2028 = some ⟨2028, 2, 1⟩ ∧ semestrierungsfrist ⟨2027, 7, 31⟩ 2028 = none := by decide

end AustrianLawLean.SchOG.Fassung2027
