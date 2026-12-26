import AustrianLawLean.VersVG.Praemie

/-!
# Die versicherte Sache gibt es nicht mehr, und zwingende Regeln (§§ 68, 68a VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 68 (`NOR12037686`), § 68a (`NOR12037687`). Frühere Fassungen: § 68 (`NOR12026487`), § 68a (`NOR12026488`).

Das Auto ist verschrottet, der Betrieb zugesperrt, das Haus abgerissen: Es gibt nichts mehr zu versichern.

* **Prämie nur, bis der Versicherer davon weiß.** Es lohnt sich also, es gleich zu sagen.
* **Nie entstanden:** Kommt es gar nicht zum versicherten Vorhaben, zahlt man keine Prämie, nur eine angemessene Gebühr.
* **Vorübergehend reicht nicht:** Ein abgemeldetes oder stillgelegtes Auto bleibt versichert.
* **Zwingend:** Einige Regeln darf der Vertrag nicht zum Nachteil des Kunden ändern (§ 68a).

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 68, 68a (Justiz), dazu Suche in den Entscheidungstexten.

* **OGH RS0080547** (`ECLI:AT:OGH0002:1985:RS0080547`): Nötig ist der »Wegfall jedes versicherten Interesses […] und zwar für dauernd«. Dass ein Schaden unwahrscheinlicher wird oder das Auto nicht mehr fährt, genügt nicht.
* **OGH RS0080552** (`ECLI:AT:OGH0002:1960:RS0080552`): Die Abmeldung des Fahrzeugs ist nur eine »zeitweise Gefahrminderung«.
* **OGH RS0080717** (`ECLI:AT:OGH0002:1980:RS0080717`): Auch ein zugesperrter Betrieb lässt das Interesse des Hauseigentümers an seinen Glasscheiben bestehen.
* **OGH 7 Ob 4/24z** (`ECLI:AT:OGH0002:2024:0070OB00004.24Z.0306.000`): Bei einer Rechtsschutzversicherung für eine Mietwohnung fällt das Risiko weg, wenn die Miete endet.
* **OGH RS0080581** (`ECLI:AT:OGH0002:1955:RS0080581`): Der Schutz endet sofort, die Pflicht zur Prämie erst, wenn der Versicherer davon weiß.
* **OGH RS0128802** (`ECLI:AT:OGH0002:2013:RS0128802`): Eine Klausel, nach der dann der ganze Rabatt für lange Laufzeit zurückzuzahlen ist, war unzulässig.
* **OGH RS0081231** (`ECLI:AT:OGH0002:1978:RS0081231`): Von § 67 darf der Vertrag zugunsten des Kunden abweichen.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 58, 68 und 68a.

## Befunde

* **Wer es nicht meldet, zahlt weiter für nichts** (`versvg_interesse_praemie`): Der Schutz ist weg, die Prämie läuft bis zur Kenntnis des Versicherers.
* **Rückzahlung erst nach Kriegsende** (`versvg_interesse_rueckzahlung`): § 68 Abs 4 schiebt die Rückzahlung auch für den gewöhnlichen Fall des Abs 2 bis nach Kriegsende auf. Das passt nur, wenn Krieg ist.

## Spannungen

### Prämie nach einem Totalschaden: bis zur Kenntnis oder gar nicht mehr
**Art:** Materialien

**Wortlaut:** § 68 Abs 2 VersVG: Dem Versicherer gebührt die Prämie, „die er hätte erheben können, wenn die Versicherung nur bis zu dem Zeitpunkt beantragt worden wäre, in welchem der Versicherer vom Wegfall des Interesses Kenntnis erlangt“ (`NOR12037686`). Eine Ausnahme für den Wegfall durch den Versicherungsfall steht nicht da; der frühere Abs 5 (Prämie für die ganze Periode) ist aufgehoben.

**Materialien:** 1553 BlgNR XVIII. GP zu § 68: Nach dem Wegfall des Interesses durch den Versicherungsfall soll der Kunde „auch keine Prämie mehr zu zahlen haben“, weil der Versicherer nichts mehr deckt.

**Modell:** Beide Tage als Bereich (`praemieBis`), bis eine Entscheidung vorliegt.

## Auslegung

* **Höhe der Prämie:** Es zählt der Tarif für die kürzere Dauer, nicht einfach der Anteil nach Tagen; der kann höher sein. Das Modell nennt darum den Tag, bis zu dem gerechnet wird. § 40 gilt hier nicht (`Praemie.verdiente` mit `sonderregel`).
* **Rückzahlung ohne Krieg:** Das Modell schiebt sie nicht auf (Folgerung aus dem Zweck).
* **Abweichende Klauseln:** Vor- und Nachteile werden verglichen wie bei § 34a (Folgerung).

## Zeitlicher Bereich

§ 68 in der neuen Fassung gilt für Verträge ab 1995 (§ 191b Abs 2 Z 1). In älteren Verträgen behält der Versicherer nach einem Totalschaden die Prämie der ganzen Periode. § 68a schützt § 58 seit 1995, die anderen Regeln seit 6. April 1959.

## Nicht modelliert

* @nicht-modelliert p68/abs5: aufgehoben durch BGBl. Nr. 509/1994; kein geltender Text. Für Verträge vor 1995 rechnet `praemieBis` ihn noch.
* Wie hoch eine angemessene Gebühr oder der Tarif für die kürzere Dauer ist.
* Eine Vertragsstrafe nach § 40, wenn der Kunde den Totalschaden veranlasst hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68, 68a VersVG (Wegfall des versicherten Interesses, Prämie, zwingende Regeln), OGH RS0080547, RS0080581, 7 Ob 4/24z | `versvg_interesse_weg`, `versvg_interesse_praemie`, `versvg_interesse_rueckzahlung`, `versvg_interesse_zwingend`

namespace AustrianLawLean.VersVG.Interessewegfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)

/-- **OGH RS0080547:** Ist das versicherte Interesse weg? Nur, wenn jedes Interesse des Kunden und der Versicherten wegfällt und das auf Dauer. -/
def weggefallen (jedes aufDauer : Bool) : Bool := jedes && aufDauer

/-- Wie das versicherte Interesse fehlt. -/
inductive Fehlt where
  /-- Es bestand bei Beginn nicht oder ist nie entstanden, etwa weil das geplante Unternehmen nicht zustande kam. -/
  | vonAnfang
  /-- Es ist am Tag `weg` weggefallen; der Versicherer erfuhr davon am Tag `kenntnis`. -/
  | spaeter (weg kenntnis : Datum)
  /-- Es ist durch einen Krieg oder Maßnahmen im Krieg weggefallen. -/
  | krieg (weg : Datum)
  /-- Es ist durch den Versicherungsfall selbst weggefallen, etwa beim Totalschaden. -/
  | totalschaden (weg kenntnis periodenende : Datum)
  deriving DecidableEq, Repr

/-- Was der Versicherer an Prämie bekommt. -/
inductive Praemienanspruch where
  /-- Keine Prämie, nur eine angemessene Geschäftsgebühr. -/
  | nurGebuehr
  /-- Prämie für die Zeit bis zu diesem Tag. -/
  | bis (d : Datum)
  /-- Prämie bis zu einem Tag zwischen diesen beiden; nicht entschieden. -/
  | zwischen (a b : Datum)
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 bis 3, Abs 5 alt:** Bis wann ist Prämie zu zahlen? Kenntnis vor dem Wegfall zählt erst ab dem Wegfall.

* @key p68/abs1/satz1
* @key p68/abs2/satz1
* @key p68/abs3/satz1 -/
def praemieBis (vertrag : Datum) : Fehlt → Praemienanspruch
  | .vonAnfang => .nurGebuehr
  | .spaeter weg kenntnis => .bis (if Datum.lt kenntnis weg then weg else kenntnis)
  | .krieg weg => .bis weg
  | .totalschaden weg kenntnis periodenende =>
    if Datum.lt vertrag ⟨1995, 1, 1⟩ then .bis periodenende
    else if Datum.lt weg kenntnis then .zwischen weg kenntnis else .bis weg

/-- Ob Krieg ist. -/
inductive Krieg where
  /-- Kein Krieg. -/
  | keiner
  /-- Er dauert noch an. -/
  | laeuft
  /-- Er war am Tag `d` zu Ende. -/
  | beendet (d : Datum)
  deriving DecidableEq, Repr

/-- **§ 68 Abs 4:** Ab wann muss der Versicherer zu viel bezahlte Prämie zurückzahlen? Ist Krieg, erst wenn er vorbei ist. `none`: Der Krieg dauert an, der Tag steht noch nicht fest.

* @key p68/abs4/satz1 -/
def rueckzahlungAb (endeDerPraemie : Datum) : Krieg → Option Datum
  | .keiner => some endeDerPraemie
  | .laeuft => none
  | .beendet k => some (if Datum.lt endeDerPraemie k then k else endeDerPraemie)

/-- Regeln, die § 68a nennt. -/
inductive Regel where
  /-- § 51 Abs 1 und 2: Überversicherung. -/
  | ueberversicherung
  /-- § 58: Meldung einer zweiten Versicherung. -/
  | zweiteVersicherung
  /-- § 62: Schaden klein halten. -/
  | rettung
  /-- § 67: Rückgriff. -/
  | rueckgriff
  /-- § 68: Wegfall des Interesses. -/
  | wegfall
  /-- Eine andere Regel der §§ 49 bis 68, etwa § 61 oder § 63. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 68a:** Kann sich der Versicherer am Tag `tag` auf eine Klausel berufen, die von dieser Regel abweicht? `none`: § 68a sagt dazu nichts; andere Gesetze gelten trotzdem, etwa § 879 ABGB, und §§ 57 und 64 sind selbst zwingend. `frei` wie bei `Gefahrerhoehung.klauselHaelt`.

* @key p68a/t1/satz1 -/
def klausel (tag : Datum) (r : Regel) (v : Vergleich) (frei : Bool) : Option Bool :=
  match r with
  | .andere => none
  | .zweiteVersicherung => if Datum.lt tag ⟨1995, 1, 1⟩ then none else some (klauselHaelt v frei)
  | _ => some (klauselHaelt v frei)

/-! ## Sätze -/

/-- **Weg** ist das Interesse nur ganz und auf Dauer. Das abgemeldete Auto zählt nicht. -/
theorem versvg_interesse_weg : weggefallen true true = true ∧ weggefallen true false = false ∧ weggefallen false true = false := by decide

/-- **Prämie:** Das Auto ist am 10. März verschrottet, der Versicherer erfährt es am 22. Juni: So lange läuft die Prämie. Nach einem Totalschaden ist umstritten, ob sie schon mit dem Schaden endet. -/
theorem versvg_interesse_praemie :
    let v : Datum := ⟨2020, 1, 1⟩
    praemieBis v (.spaeter ⟨2026, 3, 10⟩ ⟨2026, 6, 22⟩) = .bis ⟨2026, 6, 22⟩ ∧ praemieBis v (.spaeter ⟨2026, 3, 10⟩ ⟨2026, 3, 2⟩) = .bis ⟨2026, 3, 10⟩ ∧
    praemieBis v .vonAnfang = .nurGebuehr ∧ praemieBis v (.krieg ⟨2026, 3, 10⟩) = .bis ⟨2026, 3, 10⟩ ∧
    praemieBis v (.totalschaden ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ ⟨2026, 12, 31⟩) = .zwischen ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ ∧
    praemieBis v (.totalschaden ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 12, 31⟩) = .bis ⟨2026, 3, 10⟩ ∧
    praemieBis ⟨1994, 12, 31⟩ (.totalschaden ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ ⟨2026, 12, 31⟩) = .bis ⟨2026, 12, 31⟩ ∧
    praemieBis ⟨1995, 1, 1⟩ (.totalschaden ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ ⟨2026, 12, 31⟩) = .zwischen ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ := by
  decide

/-- **Rückzahlung:** Im Krieg erst danach, sonst gleich. -/
theorem versvg_interesse_rueckzahlung :
    rueckzahlungAb ⟨2026, 6, 22⟩ .keiner = some ⟨2026, 6, 22⟩ ∧ rueckzahlungAb ⟨2026, 6, 22⟩ (.beendet ⟨2028, 1, 1⟩) = some ⟨2028, 1, 1⟩ ∧
    rueckzahlungAb ⟨2026, 6, 22⟩ (.beendet ⟨2026, 1, 1⟩) = some ⟨2026, 6, 22⟩ ∧ rueckzahlungAb ⟨2026, 6, 22⟩ .laeuft = none := by decide

/-- **Zwingend:** Schlechtere Klauseln gelten bei diesen Regeln nicht, bessere schon. Für die Meldung einer zweiten Versicherung gilt das erst seit 1995, für § 61 oder § 63 gar nicht. -/
theorem versvg_interesse_zwingend :
    klausel ⟨2026, 1, 1⟩ .wegfall .schlechter false = some false ∧ klausel ⟨2026, 1, 1⟩ .rueckgriff .mindestensGleich false = some true ∧
    klausel ⟨2026, 1, 1⟩ .rettung .zweifelhaft false = some false ∧ klausel ⟨2026, 1, 1⟩ .ueberversicherung .schlechter true = some true ∧
    klausel ⟨1995, 1, 1⟩ .zweiteVersicherung .schlechter false = some false ∧ klausel ⟨1994, 12, 31⟩ .zweiteVersicherung .schlechter false = none ∧
    klausel ⟨1994, 12, 31⟩ .wegfall .schlechter false = some false ∧ klausel ⟨2026, 1, 1⟩ .andere .schlechter false = none := by decide

end AustrianLawLean.VersVG.Interessewegfall
