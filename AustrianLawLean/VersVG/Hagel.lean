import AustrianLawLean.VersVG.Feuer

/-!
# Hagelversicherung und Kündigung nach einem Schaden (§ 108 Abs 1, §§ 109 bis 115a VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 108 (`NOR12037691`), § 109 (`NOR12026531`), § 110 (`NOR12026532`), § 111 (`NOR12026533`), § 112 (`NOR12026534`), § 113 (`NOR12037692`), § 114 (`NOR12026536`), § 115 (`NOR12026537`), § 115a (`NOR12037693`). Frühere Fassungen: § 113 (`NOR12026535`), § 115a (`NOR12026538`).

Die Hagelversicherung deckt Schäden an Feldfrüchten, Obst und Wein.

* **Melden:** Vier Tage nach dem Hagel genügen, es zählt das Absenden.
* **Weiterarbeiten:** Bis der Schaden festgestellt ist, darf man auf dem Feld nur tun, was nicht warten kann.
* **Zweiter Hagel in derselben Versicherungsperiode:** Gedeckt ist nur noch, was von der Summe übrig ist.
* **Kündigen nach einem Schaden:** beide Seiten, der Versicherer aber nur zum Ende der Versicherungsperiode.
* **Ernte verkauft oder Feld verpachtet:** Der Vertrag geht mit; wird das nicht gemeldet, kann der Schutz mit dem Ende der Periode wegfallen.
* **Klauseln:** Wer das Kündigungsrecht nach einem Schaden ändert, muss es für beide Seiten gleich ändern. Das gilt auch in der Feuerversicherung.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 108 bis 115a (Justiz), dazu Suche in den Entscheidungstexten. Zur Hagelversicherung selbst fand sich nichts.

* **OGH RS0117830** (`ECLI:AT:OGH0002:2003:RS0117830`): Eine Klausel, die das Kündigungsrecht des Kunden zu stark einschränkt, ist »trotz formaler Gleichheit« ungültig (§ 879 Abs 3 ABGB). Ergangen zu Bedingungen der Haftpflichtversicherung.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 108, 113 und 115a.

## Befunde

* **Gleich ist nicht immer genug** (`versvg_hagel_klausel`): Steht eine Klausel in den Bedingungen, kann sie auch dann ungültig sein, wenn sie beide Seiten gleich behandelt.
* **Beim Hagel ist die Summe in der nächsten Versicherungsperiode wieder voll** (`versvg_hagel_zweiter`), bei der Feuerversicherung nicht (Folgerung: § 112 kürzt nur in „derselben Versicherungsperiode“).

## Auslegung

* **Meldung:** Endet die Frist an einem freien Tag, genügt der nächste Werktag (§ 903 ABGB). Wer erst später vom Hagel erfährt, muss unverzüglich melden (§ 33).
* **Versicherer erfährt vom Verkauf am letzten Tag der Periode:** Er konnte noch kündigen, der Schutz bleibt (Folgerung; § 114 verlangt keine Kündigungsfrist).
* **Zu strenge Klauseln:** Was RS0117830 zur Haftpflichtversicherung sagt, überträgt das Modell auf Feuer und Hagel (Analogie; eine Entscheidung dazu fehlt). Für ausgehandelte Klauseln gilt § 879 Abs 3 ABGB nicht.
* **Erbschaft:** kein Übergang im Sinn des § 114 (Folgerung aus OGH 7 Ob 5/25y zu § 69, siehe `VersVG.Veraeusserung`).

## Zeitlicher Bereich

§ 108 Abs 1 und § 115a Abs 3 gelten für Verträge ab 1995 (§ 191b Abs 2 Z 1). In älteren musste die Klausel nicht für beide Seiten gleich sein. Dort zahlte der Kunde nach einer Kündigung wegen des Schadens die Prämie bis zum Ende der Periode (§ 113 Satz 2 alt). Sonst seit 6. April 1959.

## Nicht modelliert

* Welche Feldfrüchte und welcher Ertrag versichert sind.
* Wie der Widerspruch gegen eine abweichende Polizze wirkt (`VersVG.Versicherungsschein`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 108 Abs 1, §§ 109 bis 115a VersVG (Hagelversicherung, Kündigung nach dem Schaden, Klauseln dazu), OGH RS0117830 | `versvg_hagel_gedeckt`, `versvg_hagel_melden`, `versvg_hagel_feld`, `versvg_hagel_zweiter`, `versvg_hagel_kuendigung`, `versvg_hagel_verkauf`, `versvg_hagel_klausel`

namespace AustrianLawLean.VersVG.Hagel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Feuer (restsumme)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)
open AustrianLawLean.VersVG.Praemienverzug (tageNach)

/-- **§ 109:** Ist der Schaden gedeckt?

* @key p109/t1/satz1 -/
def gedeckt (durchHagel versicherteFrucht : Bool) : Bool := durchHagel && versicherteFrucht

/-- **§ 110:** Ist der Hagel rechtzeitig gemeldet? Wie bei `Feuer.rechtzeitigGemeldet`, aber mit vier Tagen.

* @key p110/t1/satz1
* @key p110/t1/satz2 -/
def rechtzeitigGemeldet (hagel abgesandt : Datum) (unverzueglich : Bool) (k : Fristkalender := argKalender) : Wertung :=
  (inFrist k (tageNach hagel 4) abgesandt).oder (Wertung.ofBool unverzueglich)

/-- **§ 111:** Darf der Kunde auf dem Feld etwas ändern? `kannNichtWarten`: Es lässt sich bei ordentlicher Wirtschaft nicht aufschieben.

* @key p111/t1/satz1 -/
def darfAendern (festgestellt einwilligung kannNichtWarten : Bool) : Bool := festgestellt || einwilligung || kannNichtWarten

/-- **§ 113:** Kann zu diesem Tag nach einem Schaden gekündigt werden? Nicht vor dem Hagel. Der Versicherer nur zum Ende der Periode, in der es gehagelt hat, der Kunde spätestens dann.

* @key p113/t1/satz1 -/
def kuendigungZu (versicherer : Bool) (hagel termin periodenende : Datum) : Bool :=
  Datum.le hagel termin && if versicherer then termin = periodenende else Datum.le termin periodenende

/-- **§ 113 Satz 2 alt, § 40:** Prämie für die laufende Periode, wenn der Kunde nach dem Schaden kündigt. -/
def praemieNachKuendigung (vertrag : Datum) (praemie vergangen periode : Nat) : Option Nat :=
  if Datum.lt vertrag ⟨1995, 1, 1⟩ then some praemie else Praemie.verdiente vertrag false praemie vergangen periode

/-- Wie jemand anderer zu der Ernte kommt. -/
inductive Erwerb where
  /-- Kauf, Tausch oder Schenkung der Ernte. -/
  | veraeusserung
  /-- Zwangsversteigerung. -/
  | versteigerung
  /-- Pacht, Fruchtgenuss oder Ähnliches. -/
  | pacht
  /-- Erbschaft: Der Erbe tritt ganz an die Stelle des Verstorbenen. -/
  | erbschaft
  deriving DecidableEq, Repr

/-- **§ 114 Abs 1, § 115:** Kann der Versicherer dem neuen Berechtigten deswegen zu diesem Tag kündigen? `periodenende`: Ende der Periode, in der er vom Übergang erfuhr.

* @key p114/abs1/satz1
* @key p115/t1/satz1 -/
def kuendigungErwerber (e : Erwerb) (termin periodenende : Datum) : Bool := e ≠ .erbschaft && termin = periodenende

/-- **§ 114 Abs 2:** Verliert der Erwerber den Schutz, weil der Übergang nicht rechtzeitig gemeldet wurde? `periodenende`: Ende der Periode, in der die Meldung hätte ankommen müssen; `kenntnis`: Tag, an dem der Versicherer sonst davon erfuhr.

* @key p114/abs2/satz1
* @key p114/abs2/satz2 -/
def schutzVerloren (rechtzeitigGemeldet : Bool) (periodenende schaden : Datum) (kenntnis : Option Datum) : Bool :=
  !rechtzeitigGemeldet && Datum.lt periodenende schaden && !(kenntnis.any fun t => Datum.le t periodenende)

/-! ## Klauseln -/

/-- **§ 115a Abs 1:** Kann sich der Versicherer auf eine Klausel berufen, die zum Nachteil des Kunden oder Erwerbers von §§ 110, 114 oder 115 abweicht? `frei` wie bei `Gefahrerhoehung.klauselHaelt`.

* @key p115a/abs1/satz1 -/
def klausel (v : Vergleich) (frei : Bool) : Bool := klauselHaelt v frei

/-- **§ 115a Abs 2:** Darf die Frist für den Widerspruch gegen die Polizze so viele Tage dauern? In der Hagelversicherung mindestens eine Woche.

* @key p115a/abs2/satz1 -/
def widerspruchsfristErlaubt (tage : Nat) : Bool := decide (7 ≤ tage)

/-- **§ 108 Abs 1, § 115a Abs 3 mit OGH RS0117830:** Gilt eine Klausel, die das Kündigungsrecht nach einem Schaden ändert, in der Feuer- oder Hagelversicherung? `gleich`: Es ist für beide Seiten gleich. `inBedingungen`: Die Klausel steht in Versicherungsbedingungen oder einem Vertragsformblatt, sie ist also nicht ausgehandelt; `zuStreng`: Sie schränkt den Kunden so stark ein, dass sie ihn gröblich benachteiligt. Nur dann, wenn beides zutrifft, greift § 879 Abs 3 ABGB. `frei`: Für diesen Vertrag gelten die zwingenden Regeln nicht (§ 187), etwa bei einer laufenden Versicherung.

* @key p108/abs1/satz1
* @key p115a/abs3/satz1 -/
def kuendigungsklausel (vertrag : Datum) (gleich inBedingungen zuStreng frei : Bool) : Bool :=
  !(inBedingungen && zuStreng) && (gleich || frei || Datum.lt vertrag ⟨1995, 1, 1⟩)

/-! ## Sätze -/

/-- **Gedeckt** ist nur Hagel an versicherten Früchten. -/
theorem versvg_hagel_gedeckt : gedeckt true true = true ∧ gedeckt false true = false ∧ gedeckt true false = false := by decide

/-- **Melden:** Hagel am Montag, dem 6. Juli: Absenden bis Freitag genügt, später nur, wenn man früher nichts wusste. -/
theorem versvg_hagel_melden :
    rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 10⟩ false = .ja ∧ rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 11⟩ false = .nein ∧
    rechtzeitigGemeldet ⟨2026, 7, 6⟩ ⟨2026, 7, 20⟩ true = .ja := by decide +kernel

/-- **Auf dem Feld** darf man vor der Feststellung nur tun, was nicht warten kann oder was der Versicherer erlaubt. -/
theorem versvg_hagel_feld :
    darfAendern false false false = false ∧ darfAendern false false true = true ∧ darfAendern false true false = true ∧ darfAendern true false false = true := by decide

/-- **Zweiter Hagel:** In derselben Periode bleibt nur der Rest der Summe, danach ist sie wieder voll. -/
theorem versvg_hagel_zweiter :
    restsumme .hagel true 3000000 2000000 = 1000000 ∧ restsumme .hagel false 3000000 2000000 = 3000000 ∧ restsumme .feuer false 3000000 2000000 = 1000000 := by decide

/-- **Kündigen nach dem Schaden:** der Versicherer genau zum Ende der Periode, der Kunde auch früher. In Verträgen vor 1995 zahlt der Kunde trotzdem die ganze Prämie. -/
theorem versvg_hagel_kuendigung :
    let h : Datum := ⟨2026, 7, 6⟩
    let e : Datum := ⟨2026, 12, 31⟩
    kuendigungZu true h e e = true ∧ kuendigungZu true h ⟨2026, 9, 1⟩ e = false ∧ kuendigungZu false h ⟨2026, 9, 1⟩ e = true ∧ kuendigungZu false h e e = true ∧
    kuendigungZu false h h e = true ∧ kuendigungZu false h ⟨2026, 7, 5⟩ e = false ∧ kuendigungZu true ⟨2027, 1, 4⟩ e e = false ∧
    kuendigungZu false h ⟨2027, 1, 1⟩ e = false ∧ praemieNachKuendigung ⟨1994, 12, 31⟩ 40000 182 364 = some 40000 ∧
    praemieNachKuendigung ⟨1995, 1, 1⟩ 40000 182 364 = some 20000 := by decide

/-- **Ernte verkauft, nicht gemeldet:** Bis zum Ende der Periode bleibt der Schutz, danach nur, wenn der Versicherer noch vor ihrem Ende davon erfuhr. Kündigen kann er dem Käufer oder Pächter nur zum Ende der Periode. -/
theorem versvg_hagel_verkauf :
    let e : Datum := ⟨2026, 12, 31⟩
    schutzVerloren false e ⟨2027, 6, 14⟩ none = true ∧ schutzVerloren true e ⟨2027, 6, 14⟩ none = false ∧ schutzVerloren false e e none = false ∧
    schutzVerloren false e ⟨2027, 6, 14⟩ (some e) = false ∧ schutzVerloren false e ⟨2027, 6, 14⟩ (some ⟨2027, 1, 1⟩) = true ∧
    kuendigungErwerber .veraeusserung e e = true ∧ kuendigungErwerber .versteigerung e e = true ∧ kuendigungErwerber .pacht e e = true ∧
    kuendigungErwerber .pacht ⟨2026, 11, 30⟩ e = false ∧ kuendigungErwerber .erbschaft e e = false := by decide

/-- **Klauseln:** Das Kündigungsrecht nach einem Schaden darf nur für beide Seiten gleich geändert werden und den Kunden nicht zu stark binden. -/
theorem versvg_hagel_klausel :
    kuendigungsklausel ⟨2026, 1, 1⟩ true true false false = true ∧ kuendigungsklausel ⟨2026, 1, 1⟩ false true false false = false ∧
    kuendigungsklausel ⟨2026, 1, 1⟩ true true true false = false ∧ kuendigungsklausel ⟨2026, 1, 1⟩ true false true false = true ∧ kuendigungsklausel ⟨1995, 1, 1⟩ false true false false = false ∧
    kuendigungsklausel ⟨1994, 12, 31⟩ false true false false = true ∧ kuendigungsklausel ⟨2026, 1, 1⟩ false true false true = true ∧
    klausel .schlechter false = false ∧ klausel .mindestensGleich false = true ∧ widerspruchsfristErlaubt 7 = true ∧ widerspruchsfristErlaubt 6 = false := by decide

end AustrianLawLean.VersVG.Hagel
