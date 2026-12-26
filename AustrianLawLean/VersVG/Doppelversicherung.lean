import AustrianLawLean.VersVG.Versicherungswert

/-!
# Doppelt versichert (§§ 58 bis 60 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 58 (`NOR12026477`), § 59 (`NOR12037684`), § 60 (`NOR12026479`). Frühere Fassung: § 59 (`NOR12026478`).

Zwei Versicherungen für denselben Schaden sind häufig: die eigene Reiseversicherung und die der Kreditkarte, oder die Kasko und ein Automobilklub.

* **Den Schaden gibt es nur einmal.** Man kann sich aussuchen, von wem man das Geld verlangt; jeder Versicherer zahlt bis zu dem Betrag, den er nach seinem Vertrag allein zahlen müsste.
* **Unter sich** gleichen die Versicherer aus, im Verhältnis dieser Beträge.
* **Melden:** Wer dasselbe zweimal versichert, muss es beiden Versicherern unverzüglich sagen. Vergisst man es, darf der Vertrag dafür seit 1995 nicht mehr den Schutz streichen.
* **Loswerden:** Wer ohne es zu wissen doppelt versichert ist, kann den jüngeren Vertrag beenden oder verkleinern lassen, aber erst zum Ende der Versicherungsperiode. Man muss es unverzüglich verlangen.
* **Betrug:** Ein Vertrag, den man abschließt, um doppelt zu kassieren, ist nichtig.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 58 bis 60 (Justiz), dazu Suche in den Entscheidungstexten.

*Wann eine Doppelversicherung vorliegt*

* **OGH RS0116370** (`ECLI:AT:OGH0002:2002:RS0116370`): Es zählt nicht, wer die Verträge geschlossen hat, sondern die »Identität des versicherten Interesses«. Auch eine Versicherung, die jemand anderer für einen abgeschlossen hat, zählt mit.
* **OGH RS0080257** (`ECLI:AT:OGH0002:1980:RS0080257`): Auch die Haftpflicht des Unfallgegners und die eigene Kasko wurden als Doppelversicherung angesehen.
* **OGH 7 Ob 54/23a** (`ECLI:AT:OGH0002:2023:0070OB00054.23A.0524.000`): Kreditkarte und Verein zahlten beide für dieselbe Rückholung. Jeder Versicherer schuldet, was er auch allein schulden würde.
* **OGH RS0112514** (`ECLI:AT:OGH0002:1999:RS0112514`): Eine Klausel, nach der ein Versicherer gar nicht haftet, wenn es einen anderen gibt, ist möglich.

*Zusammentreffen mit zu niedriger Summe*

* **OGH RS0127801** (`ECLI:AT:OGH0002:2012:RS0127801`): »wird jeder Vertrag für sich isoliert beurteilt«; ist ein Vertrag zu niedrig versichert, kürzt dieser Versicherer. Anders noch 7 Ob 67/02g (`ECLI:AT:OGH0002:2002:0070OB00067.02G.0429.000`), dem **OGH 7 Ob 9/12t** (`ECLI:AT:OGH0002:2012:0070OB00009.12T.0227.000`) mit dem Wortlaut des § 59 Abs 1 entgegentritt.

*Ausgleich unter den Versicherern*

* **OGH RS0116371** (`ECLI:AT:OGH0002:2002:RS0116371`): Er entsteht schon mit dem Versicherungsfall. Wer da dem Kunden nichts mehr schuldete, zahlt auch dem anderen Versicherer nichts. Wird ein Versicherer erst danach frei, bleibt er dem anderen verpflichtet (Folgerung).
* **OGH RS0128208** (`ECLI:AT:OGH0002:2012:RS0128208`): Zahlt ein Versicherer, obwohl der Kunde schon alles bekommen hat, muss er es sich vom Kunden holen.
* **OGH RS0116373** (`ECLI:AT:OGH0002:2002:RS0116373`): § 59 Abs 2 geht dem § 67 vor.

*Melden und beenden*

* **OGH RS0080738** (`ECLI:AT:OGH0002:1974:RS0080738`) (zum Recht vor 1995): Nach dem Vertrag fiel bei fehlender Meldung die ganze Leistung weg, »ohne Rücksicht auf die Kausalität«.
* **OGH RS0133018** (`ECLI:AT:OGH0002:2020:RS0133018`): Fragt der Versicherer beim Antrag nach anderen Versicherungen, gelten daneben die Regeln über falsche Angaben (`VersVG.Anzeigepflicht`).
* **OGH RS0114789** (`ECLI:AT:OGH0002:2001:RS0114789`): Entsteht die Doppelversicherung, weil zwei Gesellschaften verschmelzen, gilt § 60 sinngemäß, auch wenn man davon wusste.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 58, 59 und 68a.

## Befunde

* **Übersteigen die Summen zusammen den Wert, ist der Schaden trotz Kürzung gedeckt** (`versvg_doppel_genug`): Jeder kürzt für sich, zusammen reicht es immer.
* **Ein Vertrag weg, aber nicht sofort** (`versvg_doppel_beseitigen`): Bei der Überversicherung wirkt das Verlangen sofort (§ 51), bei der Doppelversicherung erst am Ende der Periode (§ 60). Bis dahin zahlt man beide Prämien.
* **Wer es wusste, kommt über § 60 nicht heraus** (`versvg_doppel_beseitigen`).

## Spannungen

### Folge einer verschwiegenen zweiten Versicherung: im Gesetz steht keine
**Art:** Materialien

**Wortlaut:** § 58 VersVG verlangt die Mitteilung und sagt nicht, was sonst passiert (`NOR12026477`). § 68a VersVG: „Auf eine Vereinbarung, die von den Vorschriften des § 51 Abs. 1 und 2, des § 58 und der §§ 62, 67 und 68 zum Nachteil des Versicherungsnehmers abweicht, kann sich der Versicherer nicht berufen.“ (`NOR12037687`).

**Materialien:** 1553 BlgNR XVIII. GP zu § 58: Es soll „nicht mehr möglich“ sein, die fehlende Meldung im Vertrag mit dem Verlust des Schutzes zu bestrafen. Als Ersatz war in einem Abs 3 vorgesehen, dass der Kunde bei absichtlichem Verschweigen seine Redlichkeit beweisen muss. Dieser Abs 3 steht nicht im Gesetz.

**Modell:** Ab 1995 kein Verlust des Schutzes durch eine Klausel (`schutzWeg`, Folgerung aus § 68a und den Materialien). Die geplante Vermutung wird nicht angewendet.

## Auslegung

* **Ausgleich:** im Verhältnis dessen, was jeder beim Versicherungsfall allein hätte zahlen müssen. Gerechnet wird, als verlangte der Kunde alles. Beträge in Cent, abgerundet.
* **Mehr als die Summe oder den Schaden** schuldet kein Versicherer; höhere Eingaben kürzt das Modell darauf (§§ 50, 59 Abs 1).
* **Reihenfolge:** Es zählt, was der Kunde vor der Zahlung schon von anderen bekommen hat. Nur was seinen Schaden noch deckt, wird ausgeglichen.
* **„unverzüglich“** und **Betrugsabsicht** sind Fragen des Einzelfalls; die Funktionen nehmen das Ergebnis.
* **Welcher Vertrag der jüngere ist,** entscheidet der Abschluss.

## Zeitlicher Bereich

§ 58: Es zählt der Tag des Versicherungsfalls. § 68a gilt für § 58 erst seit 1995; davor gibt es kein Ergebnis. § 59 Abs 3: Aus Verträgen vor 1995 behält der Versicherer die Prämie (§ 191b Abs 2 Z 1). Sonst gelten die Regeln seit 6. April 1959 unverändert.

## Nicht modelliert

* Klauseln, nach denen eine Versicherung nur nachrangig zahlt.
* Ob zwei Verträge wirklich dasselbe Interesse und dieselbe Gefahr decken.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58 bis 60 VersVG (Doppelversicherung: Meldung, Haftung, Ausgleich, Beseitigung), OGH RS0116370, RS0127801, RS0116371, 7 Ob 54/23a | `versvg_doppel_melden`, `versvg_doppel_kunde`, `versvg_doppel_genug`, `versvg_doppel_ausgleich`, `versvg_doppel_ueberzahlt`, `versvg_doppel_betrug`, `versvg_doppel_beseitigen`

namespace AustrianLawLean.VersVG.Doppelversicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Versicherungswert (anteilig)

/-! ## Melden -/

/-- **§ 58:** Ist die zweite Versicherung richtig gemeldet? Jedem Versicherer unverzüglich, mit Namen des anderen und mit dessen Summe.

* @key p58/abs1/satz1
* @key p58/abs2/satz1 -/
def richtigGemeldet (unverzueglich name summe : Bool) : Bool := unverzueglich && name && summe

/-- **§ 58 mit § 68a und den Materialien:** Fällt der Schutz weg, weil die zweite Versicherung nicht gemeldet wurde? `klausel`: Der Vertrag sieht das vor. `frei`: Die Beschränkungen der Vertragsfreiheit gelten für diesen Vertrag nicht (§§ 186, 187); dann kommt es auf die Klausel an, hier `offen`. Versicherungsfälle vor 1995: kein Ergebnis. -/
def schutzWeg (tag : Datum) (gemeldet klausel frei : Bool) : Option Wertung :=
  if Datum.lt tag ⟨1995, 1, 1⟩ then none
  else some (if !gemeldet && klausel && frei then .offen else .nein)

/-! ## Wer zahlt -/

/-- Ein Vertrag, der denselben Schaden deckt. -/
structure Vertrag where
  /-- Versicherungssumme in Cent. -/
  summe : Nat
  /-- Betrag in Cent, den dieser Versicherer beim Versicherungsfall allein hätte zahlen müssen, nach allen Kürzungen. 0, wenn er da schon frei oder der Vertrag beendet war. Das zählt unter den Versicherern. -/
  beimSchaden : Nat
  /-- Betrag in Cent, den er dem Kunden jetzt noch allein schuldet. Weniger als `beimSchaden`, wenn er erst danach ganz oder teilweise frei wurde. -/
  schuldet : Nat
  /-- Geschlossen, um sich durch die Doppelversicherung rechtswidrig zu bereichern. -/
  betrug : Bool
  deriving DecidableEq, Repr

/-- **§ 59 Abs 3:** Die Verträge, die gelten. Nichtig ist jeder, der in Betrugsabsicht geschlossen wurde.

* @key p59/abs3/satz1 -/
def gueltige (l : List Vertrag) : List Vertrag := l.filter (!·.betrug)

/-- **§§ 50, 59 Abs 2:** Anteil, der unter den Versicherern zählt: höchstens die Summe und der Schaden. -/
def innen (schaden : Nat) (v : Vertrag) : Nat := min v.beimSchaden (min v.summe schaden)

/-- **§§ 50, 59 Abs 1:** Was der Kunde von diesem Versicherer allein verlangen kann. -/
def aussen (schaden : Nat) (v : Vertrag) : Nat := min v.schuldet (innen schaden v)

/-- Was alle zusammen beim Versicherungsfall allein hätten zahlen müssen. -/
def zusammen (schaden : Nat) (l : List Vertrag) : Nat := (l.map (innen schaden)).sum

/-- **§ 59 Abs 1:** Liegt eine Doppelversicherung vor? Mehrere Versicherer decken denselben Schaden, und die Summen übersteigen den Wert oder die einzelnen Zahlungen den Schaden. -/
def doppelt (wert schaden : Nat) (l : List Vertrag) : Bool :=
  decide (2 ≤ l.length) && (decide (wert < (l.map (·.summe)).sum) || decide (schaden < zusammen schaden l))

/-- **§ 59 Abs 1:** Was der Kunde von allen zusammen verlangen kann: nie mehr als den Schaden.

* @key p59/abs1/satz1 -/
def kundeBekommt (schaden : Nat) (l : List Vertrag) : Nat := min schaden ((gueltige l).map (aussen schaden)).sum

/-- **§ 59 Abs 2 Satz 1 mit OGH RS0116371:** Was ein Versicherer mit dem Vertrag `v` aus der Liste am Ende selbst trägt. Es zählt der Versicherungsfall, nicht, ob er dem Kunden später frei wurde.

* @key p59/abs2/satz1 -/
def traegt (schaden : Nat) (l : List Vertrag) (v : Vertrag) : Nat :=
  if v.betrug then 0 else min schaden (zusammen schaden (gueltige l)) * innen schaden v / zusammen schaden (gueltige l)

/-- **§ 59 Abs 2 mit OGH RS0128208:** Was ein Versicherer, der `gezahlt` hat, von den anderen zurückbekommt. `vorher`: was der Kunde davor schon von anderen Versicherern bekommen hat; was darüber hinaus den Schaden übersteigt, zählt nicht. `erlaubt`: Für ihn gilt österreichisches Recht, oder sein eigenes Recht würde ihn umgekehrt auch zum Ausgleich verpflichten.

* @key p59/abs2/satz2 -/
def ausgleich (schaden : Nat) (l : List Vertrag) (v : Vertrag) (gezahlt vorher : Nat) (erlaubt : Bool) : Nat :=
  if erlaubt && !v.betrug then min gezahlt (min (aussen schaden v) (schaden - vorher)) - traegt schaden l v else 0

/-- **OGH RS0128208:** Was sich ein Versicherer vom Kunden zurückholen kann, weil dessen Schaden schon gedeckt war. -/
def vomKunden (schaden gezahlt vorher : Nat) : Nat := gezahlt - (schaden - vorher)

/-- **§ 59 Abs 3 alt:** Behält der Versicherer aus einem nichtigen Vertrag die Prämie bis zum Ende der Periode, in der er vom Betrug erfuhr? Nur in Verträgen vor 1995 und wenn er es nicht schon beim Abschluss wusste. `none`: Der Vertrag wurde nicht in Betrugsabsicht geschlossen und ist darum nicht nach § 59 Abs 3 nichtig. -/
def praemieBleibt (betrug : Bool) (vertrag : Datum) (schonBeimAbschluss : Bool) : Option Bool :=
  if betrug then some (Datum.lt vertrag ⟨1995, 1, 1⟩ && !schonBeimAbschluss) else none

/-! ## Loswerden -/

/-- Wie es zur Doppelversicherung kam. -/
inductive Grund where
  /-- Beim zweiten Vertrag wusste der Kunde nicht, dass er schon versichert ist. -/
  | unwissend
  /-- Er wusste es. -/
  | wissentlich
  /-- Der Wert ist nach dem Abschluss gesunken. Wurden die Verträge gleichzeitig oder im Einvernehmen der Versicherer geschlossen? -/
  | wertGesunken (gemeinsam : Bool)
  /-- Zwei Gesellschaften wurden verschmolzen; der übernommene Vertrag gilt als der jüngere. -/
  | verschmelzung
  deriving DecidableEq, Repr

/-- Was der Kunde verlangen kann. -/
inductive Recht where
  /-- Der jüngere Vertrag wird aufgehoben oder auf den ungedeckten Rest verkleinert. -/
  | juengerer
  /-- Alle Summen und Prämien sinken verhältnismäßig. -/
  | alleKleiner
  /-- Nichts nach § 60. -/
  | nichts
  deriving DecidableEq, Repr

/-- **§ 60 mit OGH RS0114789:** Was kann der Kunde verlangen, und ab wann gilt es? `unverzueglich`: Er verlangt es sofort, nachdem er von der Doppelversicherung erfahren hat.

* @key p60/abs1/satz1
* @key p60/abs2/satz1
* @key p60/abs2/satz2
* @key p60/abs3/satz1
* @key p60/abs3/satz2 -/
def beseitigen (g : Grund) (unverzueglich : Bool) (periodenende : Datum) : Recht × Option Datum :=
  let r : Recht := if !unverzueglich then .nichts else match g with
    | .unwissend => .juengerer
    | .wissentlich => .nichts
    | .wertGesunken false => .juengerer
    | .wertGesunken true => .alleKleiner
    | .verschmelzung => .juengerer
  (r, if r = .nichts then none else some periodenende)

/-- **§ 60 Abs 1:** Summe, auf die der jüngere Vertrag sinkt: was der ältere nicht deckt. -/
def restsumme (wert aeltere juengere : Nat) : Nat := min juengere (wert - aeltere)

/-! ## Sätze -/

/-- Beispiel: Die Kreditkarte zahlt für eine Rückholung höchstens 6.000 Euro, der Klub 12.000 Euro; die Rückholung kostet 9.000 Euro. -/
def karte : Vertrag := ⟨600000, 600000, 600000, false⟩

/-- Der Vertrag des Klubs im Beispiel. -/
def klub : Vertrag := ⟨1200000, 900000, 900000, false⟩

/-- **Melden:** Name und Summe des anderen Versicherers gehören dazu. Vergisst man es, bleibt der Schutz, auch gegen den Vertrag. -/
theorem versvg_doppel_melden :
    richtigGemeldet true true true = true ∧ richtigGemeldet false true true = false ∧ richtigGemeldet true false true = false ∧
    richtigGemeldet true true false = false ∧ schutzWeg ⟨2026, 11, 2⟩ false true false = some .nein ∧
    schutzWeg ⟨2026, 11, 2⟩ false true true = some .offen ∧ schutzWeg ⟨2026, 11, 2⟩ false false true = some .nein ∧
    schutzWeg ⟨2026, 11, 2⟩ true true true = some .nein ∧ schutzWeg ⟨1995, 1, 1⟩ false true false = some .nein ∧
    schutzWeg ⟨1994, 12, 31⟩ false true false = none := by decide

/-- **Den Schaden gibt es einmal:** 9.000 Euro, nicht 15.000. Reichen beide zusammen nicht, bekommt man, was da ist. Mehr als seine Summe zahlt keiner. -/
theorem versvg_doppel_kunde :
    kundeBekommt 900000 [karte, klub] = 900000 ∧ kundeBekommt 2000000 [karte, { klub with beimSchaden := 1200000, schuldet := 1200000 }] = 1800000 ∧
    kundeBekommt 2000000 [{ karte with beimSchaden := 700000, schuldet := 700000 }] = 600000 ∧ kundeBekommt 900000 [{ klub with schuldet := 0 }, karte] = 600000 ∧
    doppelt 900000 900000 [karte, klub] = true ∧ doppelt 900000 900000 [klub] = false ∧
    doppelt 1800000 1500000 [karte, klub] = false ∧ doppelt 1799999 1500000 [karte, klub] = true ∧ doppelt 1800000 1499999 [karte, klub] = true := by
  decide

/-- **Beide zu niedrig, zusammen genug:** Übersteigen zwei Summen zusammen den Wert, deckt die Summe der gekürzten Zahlungen den Schaden bis auf Rundungscent. -/
theorem versvg_doppel_genug (s a b w : Nat) (ha : a < w) (hb : b < w) (h : w ≤ a + b) : s ≤ anteilig s a w + anteilig s b w + 1 := by
  have hw : 0 < w := by omega
  simp only [anteilig, ha, hb, ite_true]
  have h1 := Nat.div_add_mod (s * a) w
  have h2 := Nat.div_add_mod (s * b) w
  have h3 := Nat.mod_lt (s * a) hw
  have h4 := Nat.mod_lt (s * b) hw
  have h5 : s * w ≤ s * a + s * b := by rw [← Nat.mul_add]; exact Nat.mul_le_mul_left s h
  have h6 : w * s < w * (s * a / w + s * b / w + 2) := by
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_comm w s]; omega
  have := Nat.lt_of_mul_lt_mul_left h6
  omega

/-- **Ausgleich:** Von 9.000 Euro trägt die Kreditkarte 3.600 und der Klub 5.400. Hat der Klub alles gezahlt, bekommt er 3.600 zurück, wenn auch sein eigenes Recht einen Ausgleich kennt. Wurde die Karte erst nach dem Schaden dem Kunden gegenüber frei, muss sie dem Klub trotzdem zahlen; war sie es schon davor, nicht. -/
theorem versvg_doppel_ausgleich :
    traegt 900000 [karte, klub] karte = 360000 ∧ traegt 900000 [karte, klub] klub = 540000 ∧
    ausgleich 900000 [karte, klub] klub 900000 0 true = 360000 ∧ ausgleich 900000 [karte, klub] klub 900000 0 false = 0 ∧
    ausgleich 900000 [karte, klub] karte 600000 0 true = 240000 ∧
    ausgleich 600000 [karte, klub] klub 600000 0 true = 300000 ∧
    ausgleich 900000 [{ karte with schuldet := 0 }, klub] klub 900000 0 true = 360000 ∧
    ausgleich 900000 [{ karte with beimSchaden := 0, schuldet := 0 }, klub] klub 900000 0 true = 0 ∧
    traegt 900000 [{ karte with beimSchaden := 0, schuldet := 0 }, klub] klub = 900000 ∧
    traegt 900000 [{ karte with schuldet := 0 }, klub] { karte with schuldet := 0 } = 360000 ∧
    traegt 900000 [{ karte with schuldet := 0 }, karte] karte = 450000 ∧
    ausgleich 900000 [{ karte with schuldet := 0 }, klub] { karte with schuldet := 0 } 600000 0 true = 0 := by decide

/-- **Zu viel gezahlt:** Hat der Klub den ganzen Schaden gezahlt und zahlt die Karte danach noch 6.000 Euro, bekommt sie vom Klub nichts, sondern muss das Geld vom Kunden zurückholen. Hat die Karte zuerst 3.000 gezahlt, werden nur mehr 6.000 des Klubs ausgeglichen. -/
theorem versvg_doppel_ueberzahlt :
    ausgleich 900000 [karte, klub] karte 600000 900000 true = 0 ∧ vomKunden 900000 600000 900000 = 600000 ∧
    ausgleich 900000 [karte, klub] klub 1200000 0 true = 360000 ∧ vomKunden 900000 1200000 0 = 300000 ∧
    ausgleich 900000 [karte, klub] klub 900000 300000 true = 60000 ∧ vomKunden 900000 900000 300000 = 300000 ∧
    vomKunden 900000 900000 0 = 0 := by decide

/-- **Betrug:** Nur der Vertrag, der in dieser Absicht geschlossen wurde, ist nichtig. Vor 1995 behielt der Versicherer die Prämie, wenn er nichts wusste. -/
theorem versvg_doppel_betrug :
    kundeBekommt 900000 [karte, { klub with betrug := true }] = 600000 ∧ kundeBekommt 900000 [{ karte with betrug := true }, { klub with betrug := true }] = 0 ∧
    traegt 900000 [karte, { klub with betrug := true }] { klub with betrug := true } = 0 ∧
    traegt 900000 [karte, { klub with betrug := true }] karte = 600000 ∧
    ausgleich 900000 [karte, { klub with betrug := true }] { klub with betrug := true } 900000 0 true = 0 ∧
    praemieBleibt true ⟨1994, 12, 31⟩ false = some true ∧ praemieBleibt true ⟨1995, 1, 1⟩ false = some false ∧
    praemieBleibt true ⟨1994, 12, 31⟩ true = some false ∧ praemieBleibt false ⟨1994, 12, 31⟩ false = none := by decide

/-- **Loswerden:** Wer nichts wusste, kann den jüngeren Vertrag zum Ende der Periode loswerden, wenn er sich gleich rührt. Wer es wusste, kann das nach § 60 nicht. -/
theorem versvg_doppel_beseitigen :
    let e : Datum := ⟨2027, 3, 31⟩
    beseitigen .unwissend true e = (.juengerer, some e) ∧ beseitigen .unwissend false e = (.nichts, none) ∧
    beseitigen .wissentlich true e = (.nichts, none) ∧ beseitigen (.wertGesunken false) true e = (.juengerer, some e) ∧
    beseitigen (.wertGesunken true) true e = (.alleKleiner, some e) ∧ beseitigen .verschmelzung true e = (.juengerer, some e) ∧
    restsumme 1000000 600000 700000 = 400000 ∧ restsumme 1000000 600000 300000 = 300000 := by decide

end AustrianLawLean.VersVG.Doppelversicherung
