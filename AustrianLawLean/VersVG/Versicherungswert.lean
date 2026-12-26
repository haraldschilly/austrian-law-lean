import AustrianLawLean.VersVG.Gefahrerhoehung

/-!
# Was die Versicherung bei einem Schaden zahlt: Wert, Summe, Unter- und Überversicherung (§§ 49 bis 57 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 49 (`NOR12026468`), § 50 (`NOR12026469`), § 51 (`NOR12037683`), § 52 (`NOR12026471`), § 53 (`NOR12026472`), § 54 (`NOR12026473`), § 55 (`NOR12026474`), § 56 (`NOR12026475`), § 57 (`NOR12026476`). Frühere Fassung: § 51 (`NOR12026470`).

Diese Regeln gelten für alle Schadensversicherungen, also etwa für Haushalt, Gebäude und Kasko, nicht für Leben oder feste Beträge nach einem Unfall.

* **Nie mehr als der Schaden, nie mehr als die Versicherungssumme.**
* **Zu niedrig versichert:** Ist die Summe niedriger als der Wert der versicherten Sachen, zahlt der Versicherer auch einen kleinen Schaden nur anteilig. Wer Sachen für 100.000 Euro nur mit 60.000 Euro versichert, bekommt von 10.000 Euro Schaden 6.000 Euro.
* **Erstes Risiko:** Ist das vereinbart, wird nicht gekürzt.
* **Zu hoch versichert:** Das bringt im Schadensfall nichts. Beide Seiten können verlangen, dass Summe und Prämie sofort sinken.
* **Fester Wert (Taxe):** Er gilt bei einem Totalschaden, solange er den wirklichen Wert nicht erheblich übersteigt.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 49 bis 57 (Justiz), dazu Suche in den Entscheidungstexten. Zu §§ 49 und 53 fand sich nichts Tragendes.

*Zu niedrig versichert*

* **OGH RS0114944** (`ECLI:AT:OGH0002:2001:RS0114944`): »Entschädigung = Versicherungssumme x Schaden, dividiert durch den Versicherungswert (Versicherungsersatzwert).«
* **OGH RS0116375** (`ECLI:AT:OGH0002:2002:RS0116375`): Die Unterversicherung und die Zahlen dazu muss der Versicherer beweisen.
* **OGH RS0127799** (`ECLI:AT:OGH0002:2012:RS0127799`): Beim ersten Risiko entschädigt der Versicherer »jeden Schaden bis zur Höhe der Versicherungssumme voll. Die Proportionalitätsregel des § 56 VersVG wird ausgeschaltet.«
* **OGH RS0132843** (`ECLI:AT:OGH0002:2019:RS0132843`): Hat der Vertrag mehrere Positionen mit eigener Summe, wird jede so behandelt, »als würde ein eigener Versicherungsvertrag vorliegen.«

*Zu hoch versichert*

* **OGH RS0080476** (`ECLI:AT:OGH0002:1985:RS0080476`): Es genügt zu sagen, dass eine Überversicherung vorliegt. Summe und Prämie sinken »ab Zugang dieser Willenserklärung beim Vertragspartner«. Das gilt auch, wenn der Wert erst später gesunken ist.
* **OGH RS0080498** (`ECLI:AT:OGH0002:1985:RS0080498`): Wer sein Auto stilllegt, zahlt nicht automatisch weniger.

*Fester Wert*

* **OGH RS0111473** (`ECLI:AT:OGH0002:1998:RS0111473`): Der Kunde muss bei einer Taxe die Höhe des Schadens nicht beweisen. Dass sie den wirklichen Wert erheblich übersteigt, muss der Versicherer beweisen.
* **OGH RS0111475** (`ECLI:AT:OGH0002:1998:RS0111475`): »§ 57 VersVG ist absolut zwingend.« Eine Taxe, die nie angefochten werden darf, gibt es nicht.
* **OGH RS0132627** (`ECLI:AT:OGH0002:2019:RS0132627`): Fällt ein Betrieb nur teilweise aus, wird nicht die Taxe ersetzt, sondern der wirklich entgangene Ertrag.

*Was versichert ist*

* **OGH RS0080528** (`ECLI:AT:OGH0002:1987:RS0080528`): Im Zweifel ist das Interesse des Eigentümers versichert.
* **OGH RS0080539** (`ECLI:AT:OGH0002:1986:RS0080539`): Bei einer ganzen Einrichtung sind »die jeweils zu dem Inbegriff gehörenden Sachen« versichert.

**Materialien:** 1553 BlgNR XVIII. GP zu § 51.

## Befunde

* **Ein kleiner Schaden wird auch gekürzt** (`versvg_wert_unterversicherung`): Die Kürzung trifft nicht nur Schäden über der Summe.
* **Eine zu hohe Position hilft einer zu niedrigen nicht** (`versvg_wert_positionen`): Jede wird für sich gerechnet.
* **Zu hohe Taxe, noch niedrigere Summe** (`versvg_wert_taxe`): Gekürzt wird im Verhältnis zur Taxe, auch wenn sie sonst nicht gilt. Die überhöhte Taxe schadet dann dem Kunden doppelt.
* **Der Kunde bekommt die zu viel bezahlte Prämie erst am Ende der Periode zurück** (`versvg_wert_rueckzahlung`).

## Auslegung

* **„erheblich“:** Das Gesetz nennt keine Zahl. Die Funktionen fragen danach.
* **Teilschaden bei einer Taxe:** Wie er zu rechnen ist, sagt § 57 nicht. Für den Ertragsausfall eines Betriebs folgt das Modell RS0132627. Für Sachen gibt es kein Ergebnis, wenn Taxe und wirklicher Wert verschieden sind.
* **Beträge** in Cent, abgerundet. Der Selbstbehalt steht im Vertrag, nicht im Gesetz, und ist nicht abgezogen.
* **Wert:** der Wert, den der Vertrag ersetzt, also je nach Vertrag Zeitwert oder Neuwert.
* **Erstes Risiko und Taxe** sind Vereinbarungen; ohne sie gelten §§ 55, 56.

## Zeitlicher Bereich

§ 51 Abs 4 wurde 1995 geändert. Die Übergangsregel nimmt ältere Verträge hier nicht aus, anders als bei der gleichen Änderung in § 59 Abs 3 (§ 191b Abs 2 Z 1). Wer vor 1995 in Betrugsabsicht überversichert hat und 1995 aufgeflogen ist: `offen` (`praemieTrotzBetrug`). § 51 Abs 5 (Anfechtung wegen Irrtums) kam 1995 neu dazu. Alles andere in §§ 49 bis 57 gilt seit 6. April 1959 unverändert.

## Nicht modelliert

* @nicht-modelliert p49/t1/satz1: Der Versicherer ersetzt in Geld, nicht durch Reparatur; alle Beträge hier sind Geld.
* @nicht-modelliert p51/abs5/satz1: Der Kunde kann den Vertrag außerdem wegen Irrtums anfechten (§ 871 ABGB), etwa wenn ihn der Agent zu hoch eingeschätzt hat.
* Klauseln über Wiederaufbau, Neuwert und Selbstbehalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49 bis 57 VersVG (Versicherungswert, Unter- und Überversicherung, Taxe, Positionen), OGH RS0114944, RS0127799, RS0132843, RS0111475 | `versvg_wert_was_gedeckt`, `versvg_wert_unterversicherung`, `versvg_wert_nie_mehr`, `versvg_wert_taxe`, `versvg_wert_positionen`, `versvg_wert_ueberversicherung`, `versvg_wert_rueckzahlung`, `versvg_wert_betrug`

namespace AustrianLawLean.VersVG.Versicherungswert

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Was gedeckt ist -/

/-- Worum es bei einem Schaden geht. -/
inductive Posten where
  /-- Eine Sache aus einer als Ganzes versicherten Gruppe, etwa dem Hausrat. War sie beim Abschluss dabei, gehört sie beim Schaden dazu? -/
  | sacheAusGruppe (beiAbschluss beimSchaden : Bool)
  /-- Entgangener Gewinn. Ist er besonders vereinbart? -/
  | gewinn (vereinbart : Bool)
  deriving DecidableEq, Repr

/-- **§§ 53, 54:** Ist das mitversichert? Bei einer Gruppe zählt der Bestand beim Schaden, nicht der beim Abschluss.

* @key p53/t1/satz1
* @key p54/t1/satz1 -/
def gedeckt : Posten → Bool
  | .sacheAusGruppe _ beimSchaden => beimSchaden
  | .gewinn vereinbart => vereinbart

/-- **§ 52:** Der Versicherungswert einer Sache. `anders`: anderer Wert, der sich aus den Umständen ergibt, etwa weil nur das Interesse eines Mieters versichert ist.

* @key p52/t1/satz1 -/
def versicherungswert (sachwert : Nat) (anders : Option Nat) : Nat := anders.getD sachwert

/-! ## Unterversicherung und Taxe -/

/-- Ein vereinbarter fester Wert. -/
structure Taxe where
  /-- Vereinbarter Betrag. -/
  betrag : Nat
  /-- Bewiesen: Sie übersteigt den wirklichen Wert beim Schaden erheblich. -/
  vielZuHoch : Bool
  deriving DecidableEq, Repr

/-- Wie weit der Schaden geht. -/
inductive Umfang where
  /-- Alles ist zerstört oder verloren, oder der Betrieb steht ganz. -/
  | ganz
  /-- Eine Sache ist nur beschädigt. -/
  | teilSache
  /-- Ein Betrieb bringt nur weniger Ertrag. -/
  | teilErtrag
  deriving DecidableEq, Repr

/-- Eine versicherte Position beim Schaden. Beträge in Cent. -/
structure Position where
  /-- Versicherungssumme. -/
  summe : Nat
  /-- Wirklicher Wert beim Versicherungsfall. -/
  wert : Nat
  /-- Fester Wert, falls vereinbart. -/
  taxe : Option Taxe
  /-- Auf erstes Risiko versichert. -/
  erstesRisiko : Bool
  /-- Wie weit der Schaden geht. -/
  umfang : Umfang
  /-- Wirklicher Schaden. -/
  schaden : Nat
  deriving DecidableEq, Repr

/-- **§ 57 Satz 2, § 55:** Höhe des Schadens vor einer Kürzung. `none`: nicht geklärt.

* @key p55/t1/satz1
* @key p57/t1/satz1
* @key p57/t1/satz2 -/
def schadensbetrag (p : Position) : Option Nat :=
  let wirklich := min p.schaden p.wert
  match p.taxe with
  | none => some wirklich
  | some t =>
    if t.vielZuHoch then some wirklich
    else match p.umfang with
      | .ganz => some t.betrag
      | .teilErtrag => some wirklich
      | .teilSache => if t.betrag = p.wert then some wirklich else none

/-- **§ 56, § 57 Satz 3:** Kürzung bei zu niedriger Summe: im Verhältnis der Summe zum Wert.

* @key p56/t1/satz1 -/
def anteilig (betrag summe wert : Nat) : Nat := if summe < wert then betrag * summe / wert else betrag

/-- **§ 57 Satz 3:** Wert, an dem die Summe gemessen wird. Eine Taxe zählt hier auch, wenn sie viel zu hoch ist.

* @key p57/t1/satz3 -/
def messwert (p : Position) : Nat := (p.taxe.map (·.betrag)).getD p.wert

/-- **§§ 50, 55 bis 57:** Was der Versicherer für eine Position zahlt.

* @key p50/t1/satz1 -/
def entschaedigung (p : Position) : Option Nat :=
  (schadensbetrag p).map fun s => min p.summe (if p.erstesRisiko then s else anteilig s p.summe (messwert p))

/-- **OGH RS0132843:** Mehrere Positionen: Jede wird für sich gerechnet, dann wird zusammengezählt. -/
def entschaedigungGesamt : List Position → Option Nat
  | [] => some 0
  | p :: l => match entschaedigung p, entschaedigungGesamt l with
    | some a, some b => some (a + b)
    | _, _ => none

/-! ## Überversicherung -/

/-- **§ 51 Abs 1, 2 mit OGH RS0080476:** Ab wann gelten die niedrigere Summe und Prämie? `zugang`: Tag, an dem das Verlangen beim anderen ankommt. `krieg`: Tag, an dem die Überversicherung durch einen Krieg entstand; das hilft nur dem Kunden. `none`: gar nicht, weil die Summe den Wert nicht erheblich übersteigt.

* @key p51/abs1/satz1
* @key p51/abs2/satz1 -/
def herabgesetztAb (summe wert : Nat) (erheblich verlangtKunde : Bool) (zugang : Datum) (krieg : Option Datum) : Option Datum :=
  if !(erheblich && decide (wert < summe)) then none
  else match krieg with
    | some k => if verlangtKunde && Datum.le k zugang then some k else some zugang
    | none => some zugang

/-- **§ 51 Abs 1:** Die neue Jahresprämie, im selben Verhältnis gesenkt wie die Summe. `ab`: Ergebnis von `herabgesetztAb`; ohne erhebliche Überversicherung und ohne Verlangen bleibt die Prämie. -/
def neuePraemie (ab : Option Datum) (praemie summe wert : Nat) : Nat := if ab.isSome && wert < summe then praemie * wert / summe else praemie

/-- **§ 51 Abs 3:** Was der Kunde von der schon bezahlten Prämie zurückbekommt und wann: für die restlichen Tage, aber erst am Ende der Versicherungsperiode. `ab` wie bei `neuePraemie`.

* @key p51/abs3/satz1 -/
def rueckzahlung (ab : Option Datum) (praemie summe wert restTage periodentage : Nat) (periodenende : Datum) : Nat × Datum :=
  ((praemie - neuePraemie ab praemie summe wert) * min restTage periodentage / periodentage, periodenende)

/-- **§ 51 Abs 4:** Hat der Kunde überversichert, um sich rechtswidrig zu bereichern, ist der Vertrag nichtig. Behält der Versicherer trotzdem nach § 51 Abs 4 alt die Prämie bis zum Ende der Periode, in der er davon erfuhr? `none`: keine solche Absicht, der Vertrag ist nicht nach § 51 Abs 4 nichtig. `erfahren`: Tag, an dem der Versicherer davon erfuhr; `schonBeimAbschluss`: Er wusste es da schon.

* @key p51/abs4/satz1 -/
def praemieTrotzBetrug (absicht schonBeimAbschluss : Bool) (vertrag erfahren : Datum) : Option Wertung :=
  if !absicht then none
  else if schonBeimAbschluss || Datum.le ⟨1995, 1, 1⟩ vertrag then some .nein
  else if Datum.lt erfahren ⟨1995, 1, 1⟩ then some .ja else some .offen

/-! ## Sätze -/

/-- Beispiel: Hausrat für 100.000 Euro, versichert mit 60.000 Euro, Schaden 10.000 Euro. -/
def hausrat : Position := ⟨6000000, 10000000, none, false, .teilSache, 1000000⟩

/-- **Mitversichert** ist, was beim Schaden dazugehört, auch wenn es später gekauft wurde. Entgangener Gewinn nur, wenn es im Vertrag steht. -/
theorem versvg_wert_was_gedeckt :
    gedeckt (.sacheAusGruppe false true) = true ∧ gedeckt (.sacheAusGruppe true false) = false ∧ gedeckt (.gewinn false) = false ∧
    gedeckt (.gewinn true) = true ∧ versicherungswert 500 none = 500 ∧ versicherungswert 500 (some 200) = 200 := by decide

/-- **Zu niedrig versichert:** Von 10.000 Euro Schaden bleiben 6.000 Euro. Bei erstem Risiko oder ausreichender Summe gibt es alles, beim Totalschaden höchstens die Summe. -/
theorem versvg_wert_unterversicherung :
    entschaedigung hausrat = some 600000 ∧ entschaedigung { hausrat with erstesRisiko := true } = some 1000000 ∧
    entschaedigung { hausrat with summe := 10000000 } = some 1000000 ∧ entschaedigung { hausrat with summe := 12000000 } = some 1000000 ∧
    entschaedigung { hausrat with umfang := .ganz, schaden := 10000000 } = some 6000000 ∧
    entschaedigung { hausrat with erstesRisiko := true, umfang := .ganz, schaden := 10000000 } = some 6000000 ∧
    entschaedigung { hausrat with summe := 12000000, schaden := 11000000 } = some 10000000 := by decide

/-- **Nie mehr als die Summe,** und ohne Taxe nie mehr als der Schaden, egal welche Zahlen. -/
theorem versvg_wert_nie_mehr (p : Position) (z : Nat) (h : entschaedigung p = some z) : z ≤ p.summe ∧ (p.taxe = none → z ≤ p.schaden) := by
  have hz : ∃ s, schadensbetrag p = some s ∧ z = min p.summe (if p.erstesRisiko then s else anteilig s p.summe (messwert p)) := by
    unfold entschaedigung at h
    cases hs : schadensbetrag p with
    | none => simp [hs] at h
    | some s => exact ⟨s, rfl, by simpa [hs] using h.symm⟩
  obtain ⟨s, hs, rfl⟩ := hz
  refine ⟨Nat.min_le_left _ _, fun ht => ?_⟩
  have h1 : s ≤ p.schaden := by
    simp only [schadensbetrag, ht, Option.some.injEq] at hs
    exact hs ▸ Nat.min_le_left _ _
  refine Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans ?_ h1)
  split
  · exact Nat.le_refl _
  · unfold anteilig
    split
    · rename_i hlt
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.le_of_lt hlt))
    · exact Nat.le_refl _

/-- **Fester Wert:** Beim Totalschaden gilt die Taxe von 1.200 Euro statt des Werts von 1.000 Euro. Ist sie viel zu hoch, zählt der wirkliche Schaden; ist dann auch die Summe niedriger als die Taxe, wird zusätzlich im Verhältnis zur Taxe gekürzt. -/
theorem versvg_wert_taxe :
    let p : Position := ⟨120000, 100000, some ⟨120000, false⟩, false, .ganz, 100000⟩
    entschaedigung p = some 120000 ∧ entschaedigung { p with taxe := some ⟨120000, true⟩ } = some 100000 ∧
    entschaedigung { p with summe := 200000, taxe := some ⟨400000, true⟩ } = some 50000 ∧
    entschaedigung { p with summe := 60000 } = some 60000 ∧ entschaedigung { p with umfang := .teilSache, schaden := 30000 } = none ∧
    entschaedigung { p with taxe := some ⟨100000, false⟩, umfang := .teilSache, schaden := 30000 } = some 30000 ∧
    entschaedigung { p with taxe := some ⟨120000, true⟩, umfang := .teilSache, schaden := 30000 } = some 30000 ∧
    entschaedigung { p with umfang := .teilErtrag, schaden := 30000 } = some 30000 ∧
    entschaedigung { p with summe := 100000, taxe := some ⟨90000, false⟩ } = some 90000 := by decide

/-- **Positionen:** Der Schmuck ist zu hoch versichert, die Möbel zu niedrig. Zusammen würde die Summe reichen, trotzdem werden die Möbel gekürzt. -/
theorem versvg_wert_positionen :
    let moebel : Position := ⟨200000, 400000, none, false, .teilSache, 100000⟩
    let schmuck : Position := ⟨300000, 100000, none, false, .teilSache, 0⟩
    entschaedigungGesamt [moebel, schmuck] = some 50000 ∧ entschaedigung ⟨500000, 500000, none, false, .teilSache, 100000⟩ = some 100000 ∧
    entschaedigungGesamt [moebel, { schmuck with schaden := 70000 }] = some 120000 ∧
    entschaedigungGesamt [moebel, { schmuck with taxe := some ⟨120000, false⟩, schaden := 70000 }] = none := by decide

/-- **Zu hoch versichert:** Summe und Prämie sinken ab dem Tag, an dem das Verlangen ankommt. Nach einem Krieg wirkt das Verlangen des Kunden zurück, das des Versicherers nicht. -/
theorem versvg_wert_ueberversicherung :
    let t : Datum := ⟨2026, 11, 2⟩
    herabgesetztAb 200000 120000 true true t none = some t ∧ herabgesetztAb 200000 120000 false true t none = none ∧
    herabgesetztAb 120000 120000 true true t none = none ∧ herabgesetztAb 200000 120000 true true t (some ⟨2026, 5, 4⟩) = some ⟨2026, 5, 4⟩ ∧
    herabgesetztAb 200000 120000 true false t (some ⟨2026, 5, 4⟩) = some t ∧ herabgesetztAb 200000 120000 true true t (some ⟨2026, 11, 3⟩) = some t ∧
    neuePraemie (some t) 50000 200000 120000 = 30000 ∧ neuePraemie (some t) 50000 120000 200000 = 50000 ∧ neuePraemie none 50000 200000 120000 = 50000 := by decide

/-- **Rückzahlung:** Von 500 Euro Prämie wären nur 300 nötig gewesen. Ist noch die halbe Periode übrig, gibt es 100 Euro zurück, aber erst am Ende der Periode. Ohne wirksames Verlangen gibt es nichts zurück. -/
theorem versvg_wert_rueckzahlung :
    let ab : Option Datum := some ⟨2026, 10, 1⟩
    rueckzahlung ab 50000 200000 120000 182 364 ⟨2027, 3, 31⟩ = (10000, ⟨2027, 3, 31⟩) ∧
    rueckzahlung none 50000 200000 120000 182 364 ⟨2027, 3, 31⟩ = (0, ⟨2027, 3, 31⟩) ∧
    rueckzahlung ab 50000 200000 120000 400 364 ⟨2027, 3, 31⟩ = (20000, ⟨2027, 3, 31⟩) := by decide

/-- **Betrug:** Wer überversichert, um sich zu bereichern, hat keinen Vertrag. In Verträgen ab 1995 behält der Versicherer die Prämie nicht mehr nach dieser Sonderregel. -/
theorem versvg_wert_betrug :
    praemieTrotzBetrug true false ⟨2026, 1, 1⟩ ⟨2026, 11, 2⟩ = some .nein ∧ praemieTrotzBetrug false false ⟨2026, 1, 1⟩ ⟨2026, 11, 2⟩ = none ∧
    praemieTrotzBetrug true false ⟨1995, 1, 1⟩ ⟨1996, 1, 1⟩ = some .nein ∧ praemieTrotzBetrug true false ⟨1994, 12, 31⟩ ⟨1995, 1, 1⟩ = some .offen ∧
    praemieTrotzBetrug true false ⟨1990, 1, 1⟩ ⟨1994, 12, 31⟩ = some .ja ∧ praemieTrotzBetrug true true ⟨1990, 1, 1⟩ ⟨1994, 12, 31⟩ = some .nein := by
  decide

end AustrianLawLean.VersVG.Versicherungswert
