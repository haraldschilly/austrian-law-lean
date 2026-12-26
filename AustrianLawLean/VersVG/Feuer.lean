import AustrianLawLean.VersVG.Praemie
import AustrianLawLean.VersVG.Praemienverzug

/-!
# Feuerversicherung: Schaden, Wert, Meldung, Zinsen (§§ 81 bis 96 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 81 (`NOR12026501`), § 82 (`NOR12026502`), § 83 (`NOR12026503`), § 84 (`NOR12026504`), § 85 (`NOR12026505`), § 86 (`NOR12026506`), § 87 (`NOR12026507`), § 88 (`NOR12026508`), § 89 (`NOR12026509`), § 90 (`NOR12026510`), § 92 (`NOR12026512`), § 93 (`NOR12026513`), § 94 (`NOR12026514`), § 95 (`NOR12026515`). § 91 (Mahnfrist bei Gebäuden) steht in `VersVG.Praemienverzug`. Dazu § 96 Abs 3 in der Fassung bis 1994 (`NOR12026516`); § 96 heute steht in `VersVG.Beendigung`.

* **Was gedeckt ist:** Schäden durch Brand, Explosion und Blitz, auch durch das Löschen, Ausräumen oder Verschwinden von Sachen beim Brand. Nicht bei Erdbeben und militärischen Maßnahmen im Krieg oder nach Erklärung des Kriegszustandes.
* **Wer mitversichert ist:** Bei einem ganzen Haushalt oder Betrieb auch die Sachen der Familie und der Angestellten, wenn sie mitwohnen oder dort arbeiten.
* **Wie viel:** Nach dem Gesetz der Zeitwert. Den Neuwert gibt es nur, wenn der Vertrag ihn verspricht.
* **Melden:** Drei Tage nach dem Brand genügen, es zählt das Absenden.
* **Nichts verändern:** Bis der Schaden am Gebäude festgestellt ist, darf man nur tun, was den Schaden klein hält oder im öffentlichen Interesse nötig ist.
* **Zinsen:** Einen Monat nach der Meldung beginnen vier Prozent im Jahr, auch wenn das Geld noch nicht fällig ist.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 81 bis 96 (Justiz), dazu Suche in den Entscheidungstexten.

* **OGH RS0118379** (`ECLI:AT:OGH0002:2003:RS0118379`): Kein Schadenfeuer ist es, »solange das Feuer entsprechend dem menschlichen Willen innerhalb des dafür bestimmt gewesenen Herdes bleibt«.
* **OGH RS0080909** (`ECLI:AT:OGH0002:1950:RS0080909`): Haben Kriegsfolgen den Schaden nur vergrößert, entfällt nur dieser Teil.
* **OGH RS0080806** (`ECLI:AT:OGH0002:1970:RS0080806`): Versichert ist grundsätzlich das Interesse des Eigentümers. Ist das nicht der Kunde, gilt die Versicherung als für ihn genommen, »falls der Wille des Versicherungsnehmers darauf gerichtet ist«.
* **OGH RS0080919** (`ECLI:AT:OGH0002:1994:RS0080919`): Bei voller Neuwertversicherung gehört die Umsatzsteuer dazu, außer man bekommt sie zurück.
* **OGH RS0121307** (`ECLI:AT:OGH0002:2006:RS0121307`): § 94 ist »subsidiär«; wer nach einer anderen Regel mehr Zinsen bekommt, bekommt diese. **OGH RS0128573** (`ECLI:AT:OGH0002:2012:RS0128573`): Vor der Fälligkeit gibt es nur die vier Prozent.
* **OGH RS0080951** (`ECLI:AT:OGH0002:1985:RS0080951`): Dass die Summe nach einem Schaden kleiner wird (§ 95), gilt nur in der Feuerversicherung, nicht in anderen Sachversicherungen.
* **OGH RS0119833** (`ECLI:AT:OGH0002:2005:RS0119833`): Das Kündigungsrecht nach einem Schaden (§ 96) gilt sinngemäß für die ganze Sachversicherung. **OGH RS0127809** (`ECLI:AT:OGH0002:2012:RS0127809`): Nicht für den Rechtsschutz.
* **OGH RS0017289** (`ECLI:AT:OGH0002:1969:RS0017289`): Gehört das Haus zweien, kann jeder nur seinen Teil der Summe verlangen.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 96 und 108.

## Befunde

* **Nach dem Brand ist man nach dem Gesetz weniger hoch versichert** (`versvg_feuer_rest`): Vom nächsten Brand ist nur gedeckt, was von der Summe übrig ist. Dafür sinkt ab der nächsten Periode auch die Prämie. Der Vertrag kann es anders regeln. Bei anderen Schäden am Haus gilt das nach dem Gesetz nicht.
* **Zinsen vor der Fälligkeit** (`versvg_feuer_zinsen`): Der Versicherer zahlt schon ab dem zweiten Monat nach der Meldung Zinsen, auch wenn er noch prüft.
* **Drei Tage ab dem Brand, nicht ab dem Entdecken** (`versvg_feuer_melden`): Wer erst später davon erfährt, muss unverzüglich melden.

## Auslegung

* **Absenden an einem freien Tag:** Endet die Frist von drei Tagen am Wochenende, genügt der nächste Werktag (§ 903 ABGB).
* **Antrag:** Die zwei Wochen gelten auch gegenüber Anwesenden; sie laufen dann ab dem Tag des Antrags (Folgerung). Ist statt ihrer eine unbestimmte Frist vereinbart, bleiben die zwei Wochen (so der deutsche BGH, RS0103892).
* **Antrag auf dem Formular des Versicherers:** Eine längere Frist als sechs Wochen muss dort im Einzelnen ausgehandelt sein (§ 1a, `Abschluss.gebunden`); das prüft `angenommen` nicht.
* **Blitz und Krieg:** § 84 nennt nur Brand und Explosion. Beim Blitzschlag schließt das Modell darum nichts aus.
* **Taxe für Möbel und andere bewegliche Sachen:** Sie sagt nur, was die Sache beim Abschluss wert war. Wie daraus der Wert beim Brand folgt, regelt das Gesetz nicht.
* **Verzögerung durch den Kunden:** Sie hält nur den Monat vor dem Beginn der Zinsen auf (§ 94 Abs 2). Beginnt sie erst danach, laufen die Zinsen weiter.
* **Zinsen:** nach Tagen, das Jahr mit 365 Tagen, in Cent abgerundet. Ein anderer Zinssatz zählt erst ab der Fälligkeit.

## Zeitlicher Bereich

Seit 6. April 1959, § 96 Abs 3 nur für Verträge vor 1995.

## Nicht modelliert

* Welche Feuerschäden die Bedingungen ausschließen, etwa Sengschäden.
* Ab wann ein Minderwert abzuziehen ist und wie hoch er ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81 bis 90, 92 bis 95, § 96 Abs 3 alt VersVG (Feuerversicherung: Antrag, gedeckte Schäden, Wert, Anzeige, Zinsen, Restsumme), OGH RS0118379, RS0121307, RS0128573, RS0080951 | `versvg_feuer_antrag`, `versvg_feuer_gedeckt`, `versvg_feuer_krieg`, `versvg_feuer_mitversichert`, `versvg_feuer_wert`, `versvg_feuer_taxe`, `versvg_feuer_melden`, `versvg_feuer_veraendern`, `versvg_feuer_zinsen`, `versvg_feuer_rest`, `versvg_feuer_praemie_alt`

namespace AustrianLawLean.VersVG.Feuer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)
open AustrianLawLean.VersVG.Praemienverzug (tageNach)

/-! ## Antrag -/

/-- Wie lange der Versicherer den Antrag annehmen kann. -/
inductive Annahmefrist where
  /-- Nichts vereinbart. -/
  | gesetzlich
  /-- Eine feste Zahl von Tagen. -/
  | tage (n : Nat)
  /-- Eine Frist ohne festes Ende, etwa die Zeit, die der Versicherer zur Prüfung braucht. -/
  | unbestimmt
  deriving DecidableEq, Repr

/-- Die Antwort des Versicherers. -/
structure Annahme where
  /-- Tag, an dem sie ankommt. -/
  zugang : Datum
  /-- Der Kunde musste erkennen, dass sie rechtzeitig abgesandt wurde. -/
  rechtzeitigAbgesandt : Bool
  /-- Er hat dem Versicherer unverzüglich gesagt, dass er nicht mehr will. -/
  abgelehnt : Bool
  deriving DecidableEq, Repr

/-- **§ 81:** Kommt der Vertrag zustande? `antrag`: Tag, an dem der Antrag gestellt oder abgesandt wurde.

* @key p81/abs1/satz1
* @key p81/abs1/satz2
* @key p81/abs2/satz1
* @key p81/abs3/satz1
* @key p81/abs3/satz2 -/
def angenommen (antrag : Datum) (f : Annahmefrist) (a : Annahme) (k : Fristkalender := argKalender) : Wertung :=
  let n := match f with
    | .tage n => n
    | .gesetzlich | .unbestimmt => 14
  (inFrist k (tageNach antrag n) a.zugang).oder (Wertung.ofBool (a.rechtzeitigAbgesandt && !a.abgelehnt))

/-! ## Gedeckte Schäden -/

/-- Was passiert ist. -/
inductive Ursache where
  /-- Feuer. `imHerd`: Es blieb dort, wo es nach dem Willen der Menschen brennen sollte. -/
  | feuer (imHerd : Bool)
  /-- Explosion. -/
  | explosion
  /-- Blitzschlag. -/
  | blitz
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wie die versicherte Sache Schaden nahm. -/
inductive Folge where
  /-- Durch das Feuer, die Explosion oder den Blitz selbst. -/
  | einwirkung
  /-- Als unvermeidliche Folge. -/
  | unvermeidlich
  /-- Durch Löschen, Niederreißen oder Ausräumen. -/
  | loeschen
  /-- Sie ist dabei abhandengekommen. -/
  | abhanden
  /-- Anders. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§§ 82, 83:** Ist dieser Schaden gedeckt?

* @key p82/t1/satz1
* @key p83/abs1/satz1
* @key p83/abs1/satz2
* @key p83/abs2/satz1 -/
def gedeckt (u : Ursache) (f : Folge) : Bool :=
  (match u with
    | .feuer imHerd => !imHerd
    | .explosion | .blitz => true
    | .anderes => false) && f ≠ .sonst

/-- Erdbeben und Krieg. -/
inductive Ausschluss where
  /-- Weder noch. -/
  | keiner
  /-- Das Ereignis wurde durch ein Erdbeben verursacht oder durch Maßnahmen, die ein militärischer Befehlshaber im Krieg oder nach Erklärung des Kriegszustandes angeordnet hat. -/
  | verursacht
  /-- Krieg hat den Schaden nur um diesen Betrag vergrößert. -/
  | vergroessert (mehr : Nat)
  deriving DecidableEq, Repr

/-- **§ 84 mit OGH RS0080909:** Teil des Schadens, für den der Versicherer haftet.

* @key p84/t1/satz1 -/
def haftung (u : Ursache) (f : Folge) (a : Ausschluss) (schaden : Nat) : Nat :=
  if !gedeckt u f then 0
  else match a with
    | .keiner => schaden
    | .verursacht => if u = .blitz then schaden else 0
    | .vergroessert mehr => schaden - mehr

/-- Wem eine Sache in der Wohnung oder im Betrieb des Kunden gehört. -/
structure Eigentuemer where
  /-- Er gehört zur Familie des Kunden. -/
  familie : Bool
  /-- Er steht in einem Dienstverhältnis zum Kunden. -/
  angestellt : Bool
  /-- Er wohnt mit dem Kunden zusammen. -/
  imHaushalt : Bool
  /-- Er arbeitet an dem versicherten Ort. -/
  arbeitetDort : Bool
  deriving DecidableEq, Repr

/-- **§ 85:** Sind seine Sachen mitversichert? `inbegriff`: Versichert ist eine Gesamtheit, etwa der Hausrat. Dann gelten für ihn die Regeln der Versicherung für jemand anderen (`VersVG.FremdeRechnung`).

* @key p85/t1/satz1
* @key p85/t1/satz2 -/
def mitversichert (inbegriff : Bool) (e : Eigentuemer) : Bool :=
  inbegriff && (e.familie || e.angestellt) && (e.imHaushalt || e.arbeitetDort)

/-! ## Wert -/

/-- **§§ 86, 88:** Wert einer Sache oder eines Gebäudes. `neu`: Kosten der Anschaffung oder ortsüblicher Bauwert; `abzug`: Minderwert durch Alter und Abnützung. Den Neuwert gibt es nur, wenn er vereinbart ist.

* @key p86/t1/satz1
* @key p88/t1/satz1 -/
def wert (neuwertVereinbart : Bool) (neu abzug : Nat) : Nat := if neuwertVereinbart then neu else neu - abzug

/-- Für welchen Tag ein fester Wert vereinbart ist. -/
inductive TaxeFuer where
  /-- Für den Abschluss des Vertrags. -/
  | abschluss
  /-- Für den Tag des Schadens. -/
  | schaden
  deriving DecidableEq, Repr

/-- **§ 87, § 89 Abs 1:** Gilt ein fester Wert? `gewinn`: Versichert ist entgehender Gewinn; sonst eine bewegliche Sache.

* @key p87/t1/satz1
* @key p87/t1/satz2
* @key p89/abs1/satz1 -/
def taxeGilt (gewinn : Bool) (t : TaxeFuer) (vielZuHoch : Bool) : Bool := !gewinn && t = .abschluss && !vielZuHoch

/-- **§ 89 Abs 2:** Ersatz für entgangenen Gewinn. `berechnet`: Ergebnis nach den genehmigten Bedingungen, falls es solche gibt.

* @key p89/abs2/satz1
* @key p89/abs2/satz2 -/
def gewinnErsatz (berechnet : Option Nat) (wirklich : Nat) : Nat := min (berechnet.getD wirklich) wirklich

/-- **§ 90:** Ist die zweite Versicherung richtig gemeldet, wenn eine den Gewinn und eine andere den sonstigen Schaden deckt? Wie bei § 58.

* @key p90/abs1/satz1
* @key p90/abs2/satz1 -/
def zweiteGemeldet (unverzueglich name summe : Bool) : Bool := unverzueglich && name && summe

/-! ## Meldung, Veränderungen -/

/-- **§ 92 Abs 1:** Ist der Brand rechtzeitig gemeldet? `abgesandt`: Tag des Absendens. Auch später genügt es, wenn der Kunde unverzüglich gemeldet hat, nachdem er davon erfuhr (§ 33).

* @key p92/abs1/satz1
* @key p92/abs1/satz2 -/
def rechtzeitigGemeldet (brand abgesandt : Datum) (unverzueglich : Bool) (k : Fristkalender := argKalender) : Wertung :=
  (inFrist k (tageNach brand 3) abgesandt).oder (Wertung.ofBool unverzueglich)

/-- **§ 92 Abs 2:** Kann sich der Versicherer auf eine andere Meldefrist im Vertrag berufen? `frei` wie bei `Gefahrerhoehung.klauselHaelt`.

* @key p92/abs2/satz1 -/
def meldeklausel (v : Vergleich) (frei : Bool) : Bool := klauselHaelt v frei

/-- Warum der Kunde am beschädigten Gebäude etwas ändert. -/
inductive Anlass where
  /-- Um den Schaden klein zu halten (§ 62). -/
  | rettung
  /-- Weil es im öffentlichen Interesse nötig ist, etwa bei Einsturzgefahr. -/
  | oeffentlich
  /-- Aus einem anderen Grund. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 93:** Darf er das?

* @key p93/t1/satz1 -/
def darfVeraendern (festgestellt einwilligung : Bool) (a : Anlass) : Bool := festgestellt || einwilligung || a ≠ .sonst

/-! ## Zinsen -/

/-- Zeit, in der der Schaden durch Verschulden des Kunden nicht festgestellt werden konnte. -/
structure Verzoegerung where
  /-- Erster Tag, nach der Meldung. -/
  ab : Datum
  /-- Zahl der Tage. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- **§ 94:** Erster Tag, für den Zinsen zu zahlen sind: nach einem Monat ab der Meldung. Eine Verzögerung schiebt ihn hinaus, wenn sie beginnt, solange der Monat noch läuft.

* @key p94/abs1/satz1
* @key p94/abs2/satz1 -/
def zinsenAb (gemeldet : Datum) (verzoegert : Option Verzoegerung) : Datum :=
  let ende := gemeldet.plusMonate 1
  let still := match verzoegert with
    | none => 0
    | some v => if Datum.le v.ab ende then v.tage else 0
  tageNach ende (still + 1)

/-- **§ 94 mit OGH RS0121307, RS0128573:** Zinssatz an einem Tag in Hundertstel Prozent. `faellig`: Tag, ab dem die Entschädigung fällig ist; `anderer`: Satz nach einer anderen Regel, etwa bei Verzug zwischen Unternehmern. -/
def zinssatz (gemeldet : Datum) (verzoegert : Option Verzoegerung) (faellig : Option Datum) (anderer : Nat) (tag : Datum) : Nat :=
  let grund := if Datum.le (zinsenAb gemeldet verzoegert) tag then 400 else 0
  if faellig.any fun f => Datum.lt f tag then max grund anderer else grund

/-- Zinsen in Cent für `tage` Tage mit einem Satz in Hundertstel Prozent. -/
def zinsen (betrag satz tage : Nat) : Nat := betrag * satz * tage / (10000 * 365)

/-! ## Nach dem Schaden -/

/-- Zweige der Sachversicherung. -/
inductive Zweig where
  /-- Feuer. -/
  | feuer
  /-- Hagel. -/
  | hagel
  /-- Andere, etwa Sturm oder Leitungswasser. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 95 Satz 1, § 112 mit OGH RS0080951:** Summe, die für einen weiteren Schaden bleibt. `gezahlt`: schon bezahlte Entschädigung. Beim Hagel nur in derselben Versicherungsperiode.

* @key p95/t1/satz1
* @key p112/t1/satz1 -/
def restsumme (z : Zweig) (gleichePeriode : Bool) (summe gezahlt : Nat) : Nat :=
  match z with
  | .feuer => summe - gezahlt
  | .hagel => if gleichePeriode then summe - gezahlt else summe
  | .andere => summe

/-- **§ 95 Satz 2:** Prämie in den folgenden Perioden, im Verhältnis der Restsumme.

* @key p95/t1/satz2 -/
def praemieDanach (praemie summe gezahlt : Nat) : Nat := praemie * restsumme .feuer false summe gezahlt / summe

/-- **§ 96 Abs 3 alt:** Prämie für die laufende Periode nach einer Kündigung wegen des Schadens, in Verträgen vor 1995. Kündigt der Kunde, bleibt sie ganz. Kündigt der Versicherer, bleibt sie für den verbrauchten Teil der Summe ganz und für den Rest nach Tagen. Ab 1995 gilt § 40 (`Praemie.verdiente`). -/
def praemieNachKuendigung (vertrag : Datum) (kundeKuendigt : Bool) (praemie summe gezahlt vergangen periode : Nat) : Option Nat :=
  if Datum.lt vertrag ⟨1995, 1, 1⟩ then
    if kundeKuendigt then some praemie
    else
      let verbraucht := praemie * min gezahlt summe / summe
      some (verbraucht + (praemie - verbraucht) * min vergangen periode / periode)
  else Praemie.verdiente vertrag false praemie vergangen periode

/-! ## Sätze -/

/-- **Antrag:** Nach zwei Wochen ist er erloschen, außer eine andere feste Frist ist vereinbart. Eine Annahme, die erkennbar rechtzeitig abgesandt wurde, gilt trotzdem, wenn der Kunde nicht gleich ablehnt. -/
theorem versvg_feuer_antrag :
    let a : Annahme := ⟨⟨2026, 10, 15⟩, false, false⟩
    angenommen ⟨2026, 10, 1⟩ .gesetzlich a = .ja ∧ angenommen ⟨2026, 10, 1⟩ .gesetzlich { a with zugang := ⟨2026, 10, 16⟩ } = .nein ∧
    angenommen ⟨2026, 10, 1⟩ .unbestimmt { a with zugang := ⟨2026, 10, 16⟩ } = .nein ∧ angenommen ⟨2026, 10, 1⟩ (.tage 15) { a with zugang := ⟨2026, 10, 16⟩ } = .ja ∧
    angenommen ⟨2026, 10, 1⟩ (.tage 7) a = .nein ∧ angenommen ⟨2026, 10, 1⟩ .gesetzlich ⟨⟨2026, 10, 20⟩, true, false⟩ = .ja ∧
    angenommen ⟨2026, 10, 1⟩ .gesetzlich ⟨⟨2026, 10, 20⟩, true, true⟩ = .nein := by decide +kernel

/-- **Gedeckt** sind auch Löschwasser und Sachen, die beim Ausräumen verschwinden. Verbrennt etwas im Ofen, in dem es brennen soll, ist das kein Brand. -/
theorem versvg_feuer_gedeckt :
    gedeckt (.feuer false) .einwirkung = true ∧ gedeckt (.feuer true) .einwirkung = false ∧ gedeckt (.feuer false) .loeschen = true ∧
    gedeckt (.feuer false) .abhanden = true ∧ gedeckt .blitz .unvermeidlich = true ∧ gedeckt .explosion .einwirkung = true ∧
    gedeckt (.feuer false) .sonst = false ∧ gedeckt .anderes .einwirkung = false := by decide

/-- **Erdbeben und Krieg:** Hat der Krieg den Brand verursacht, zahlt der Versicherer nichts; hat er ihn nur vergrößert, entfällt nur dieser Teil. -/
theorem versvg_feuer_krieg :
    haftung (.feuer false) .einwirkung .keiner 500000 = 500000 ∧ haftung (.feuer false) .einwirkung .verursacht 500000 = 0 ∧
    haftung .explosion .einwirkung .verursacht 500000 = 0 ∧ haftung .blitz .einwirkung .verursacht 500000 = 500000 ∧
    haftung (.feuer false) .einwirkung (.vergroessert 200000) 500000 = 300000 ∧ haftung .anderes .einwirkung .keiner 500000 = 0 := by decide

/-- **Mitversichert:** das Kind im Haushalt und der Angestellte im Betrieb, nicht der Freund zu Besuch und nicht das Kind mit eigener Wohnung. -/
theorem versvg_feuer_mitversichert :
    mitversichert true ⟨true, false, true, false⟩ = true ∧ mitversichert true ⟨false, true, false, true⟩ = true ∧
    mitversichert true ⟨false, false, true, false⟩ = false ∧ mitversichert true ⟨true, false, false, false⟩ = false ∧
    mitversichert false ⟨true, false, true, false⟩ = false := by decide

/-- **Wert:** Ein Dach für 40.000 Euro neu, 15.000 Euro abgenützt: 25.000 Euro, außer der Neuwert ist vereinbart. Beim Gewinn zählt höchstens der wirkliche Ausfall. -/
theorem versvg_feuer_wert :
    wert false 4000000 1500000 = 2500000 ∧ wert true 4000000 1500000 = 4000000 ∧ gewinnErsatz none 300000 = 300000 ∧
    gewinnErsatz (some 400000) 300000 = 300000 ∧ gewinnErsatz (some 200000) 300000 = 200000 := by decide

/-- **Fester Wert:** bei beweglichen Sachen nur für den Abschluss, beim Gewinn nie. -/
theorem versvg_feuer_taxe :
    taxeGilt false .abschluss false = true ∧ taxeGilt false .abschluss true = false ∧ taxeGilt false .schaden false = false ∧ taxeGilt true .abschluss false = false ∧
    zweiteGemeldet true true true = true ∧ zweiteGemeldet false true true = false ∧ zweiteGemeldet true false true = false ∧ zweiteGemeldet true true false = false := by
  decide

/-- **Melden:** Brand am Montag: Absenden bis Donnerstag genügt immer, später nur, wenn man früher nichts wusste. Endet die Frist am Sonntag, genügt der Montag. Eine kürzere Frist im Vertrag hilft dem Versicherer nicht. -/
theorem versvg_feuer_melden :
    rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 8⟩ false = .ja ∧ rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 9⟩ false = .nein ∧
    rechtzeitigGemeldet ⟨2026, 10, 5⟩ ⟨2026, 10, 19⟩ true = .ja ∧ rechtzeitigGemeldet ⟨2026, 10, 8⟩ ⟨2026, 10, 12⟩ false = .ja ∧
    meldeklausel .schlechter false = false ∧ meldeklausel .mindestensGleich false = true ∧ meldeklausel .schlechter true = true := by decide +kernel

/-- **Nichts verändern,** bis der Schaden festgestellt ist, außer der Versicherer stimmt zu oder es ist nötig. -/
theorem versvg_feuer_veraendern :
    darfVeraendern false false .sonst = false ∧ darfVeraendern false false .rettung = true ∧ darfVeraendern false false .oeffentlich = true ∧
    darfVeraendern true false .sonst = true ∧ darfVeraendern false true .sonst = true := by decide

/-- **Zinsen:** Gemeldet am 5. Oktober: ab 6. November vier Prozent. Ist die Zahlung fällig, gilt ein höherer anderer Satz. Hält der Kunde die Prüfung im Oktober zehn Tage auf, beginnen die Zinsen zehn Tage später, im Jänner ändert das nichts mehr. 100.000 Euro bringen in 73 Tagen 800 Euro. -/
theorem versvg_feuer_zinsen :
    zinsenAb ⟨2026, 10, 5⟩ none = ⟨2026, 11, 6⟩ ∧ zinsenAb ⟨2026, 10, 5⟩ (some ⟨⟨2026, 10, 20⟩, 10⟩) = ⟨2026, 11, 16⟩ ∧
    zinsenAb ⟨2026, 10, 5⟩ (some ⟨⟨2026, 11, 5⟩, 10⟩) = ⟨2026, 11, 16⟩ ∧ zinsenAb ⟨2026, 10, 5⟩ (some ⟨⟨2026, 11, 6⟩, 10⟩) = ⟨2026, 11, 6⟩ ∧
    zinsenAb ⟨2026, 10, 5⟩ (some ⟨⟨2027, 1, 11⟩, 10⟩) = ⟨2026, 11, 6⟩ ∧
    zinssatz ⟨2026, 10, 5⟩ none none 920 ⟨2026, 11, 5⟩ = 0 ∧ zinssatz ⟨2026, 10, 5⟩ none none 920 ⟨2026, 11, 6⟩ = 400 ∧
    zinssatz ⟨2026, 10, 5⟩ none (some ⟨2026, 12, 1⟩) 920 ⟨2026, 12, 1⟩ = 400 ∧ zinssatz ⟨2026, 10, 5⟩ none (some ⟨2026, 12, 1⟩) 920 ⟨2026, 12, 2⟩ = 920 ∧
    zinssatz ⟨2026, 10, 5⟩ none (some ⟨2026, 12, 1⟩) 0 ⟨2026, 12, 2⟩ = 400 ∧ zinsen 10000000 400 73 = 80000 := by decide

/-- **Rest:** Von 200.000 Euro Summe sind nach 50.000 Euro Brandschaden noch 150.000 übrig, die Prämie sinkt auf drei Viertel. Beim Hagel gilt das nur bis zum Ende der Periode, bei anderen Sachschäden gar nicht. -/
theorem versvg_feuer_rest :
    restsumme .feuer true 20000000 5000000 = 15000000 ∧ restsumme .feuer false 20000000 5000000 = 15000000 ∧
    restsumme .hagel true 20000000 5000000 = 15000000 ∧ restsumme .hagel false 20000000 5000000 = 20000000 ∧
    restsumme .andere true 20000000 5000000 = 20000000 ∧ praemieDanach 40000 20000000 5000000 = 30000 := by decide

/-- **Alte Verträge:** Kündigt der Kunde nach dem Schaden, zahlt er die ganze Prämie; kündigt der Versicherer nach einem halben Jahr und einem Schaden von einem Viertel der Summe, bleiben ihm fünf Achtel. Seit 1995 zahlt man nur für die abgelaufene Zeit. -/
theorem versvg_feuer_praemie_alt :
    praemieNachKuendigung ⟨1994, 12, 31⟩ true 40000 20000000 5000000 182 364 = some 40000 ∧
    praemieNachKuendigung ⟨1994, 12, 31⟩ false 40000 20000000 5000000 182 364 = some 25000 ∧
    praemieNachKuendigung ⟨1994, 12, 31⟩ false 40000 20000000 30000000 182 364 = some 40000 ∧
    praemieNachKuendigung ⟨1994, 12, 31⟩ false 40000 20000000 5000000 400 364 = some 40000 ∧
    praemieNachKuendigung ⟨1995, 1, 1⟩ true 40000 20000000 5000000 182 364 = some 20000 := by decide

end AustrianLawLean.VersVG.Feuer
