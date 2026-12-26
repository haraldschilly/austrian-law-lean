import AustrianLawLean.WrAufzG.Verfahren

/-!
# Tiroler Aufzugs- und Hebeanlagengesetz 2012: wesentliche Änderung, Abnahme, Betreuung, Prüfer, Übergang (§§ 4 bis 6, 15, 16, 23)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Fassung vom 26. Dezember 2026 (Gesetzesnummer 20000528), CC BY 4.0. § 4 (`LTI40034398`),
§ 5 (`LTI40034399`), § 6 (`LTI40034400`), § 15 (`LTI40034409`), ab 22. Dezember 2012; § 16 (`LTI40055117`) und § 23
(`LTI40055121`), ab 7. Juli 2026.

Zitate (wörtlich):
* **§ 4 Abs 2:** „Als wesentliche Änderung einer Hebeanlage gelten insbesondere folgende Änderungen: a) die Erhöhung der Anzahl
  oder der Lage der Halte- oder Ladestellen, wobei Höhenänderungen bis 0,25 m unberücksichtigt bleiben, b) die Änderung der
  Förderhöhe um mehr als 0,25 m, c) die Erhöhung der Nennlast oder der Masse des Fahrkorbes um mehr als 10 v.H., d) die Änderung
  der Betriebsgeschwindigkeit (Nenngeschwindigkeit) um mehr als 10 v.H.“
* **§ 5 Abs 3:** „Die Hebeanlage darf erst nach der Ausstellung und Hinterlegung des Prüfzeugnisses über die Abnahmeprüfung in
  Betrieb genommen werden.“
* **§ 6 Abs 2:** „mindestens einen mit dieser Hebeanlage vertrauten Hebeanlagenwärter zu bestellen oder ein
  Betreuungsunternehmen zu beauftragen und dies im Anlagen- bzw. Aufzugsbuch spätestens vor der erstmaligen Inbetriebnahme zu
  vermerken“.
* **§ 16 Abs 2 lit a:** „praktische Erfahrung im Ausmaß von zumindest 18 Monaten“ … „von zumindest 24 Monaten“ … „von
  zumindest 36 Monaten“.
* **§ 23 Abs 1:** „Rechtskräftige Bewilligungen nach früheren aufzugsrechtlichen Vorschriften sowie Prüfzeugnisse nach dem
  Tiroler Aufzugsgesetz 1998 bleiben unberührt.“

## Annahmen und Lesarten

1. **‚Insbesondere‘.** Die Liste des § 4 Abs 2 ist beispielhaft. Erfüllt eine Änderung keine Voraussetzung der genannten
   Buchstaben, ist das Ergebnis `offen`, nicht `nein`.
2. **lit b und d** stellen auf die Änderung ab (in beide Richtungen), lit c und n auf die Erhöhung. Bei lit a (‚Erhöhung‘ der Lage)
   zählt das Modell auch ein Absenken als Änderung der Lage mit (Lesart).
3. **§ 6 Abs 2.** ‚Spätestens vor der erstmaligen Inbetriebnahme‘: Ein Vermerk am Tag der Inbetriebnahme ist in Tagen nicht
   entscheidbar (`offen`).
4. **§ 5 Abs 3** nennt eine notwendige Voraussetzung; `pruefzeugnisBereit` sagt nichts über die übrigen Pflichten.

5. **Anwendungsbereich** nach § 1 ist vorausgesetzt.

## Geltungsbeginn

Das Gesetz gilt seit 22. Dezember 2012 (§ 24 Abs 1); vor diesem Tag geben die Funktionen mit Stichtag `none` (`widerruf` gibt vor 2020 wie
`prueferQualifiziert` `none`). § 4, § 5, § 6 und § 15 sind
seither unverändert. § 16 wurde mit 7. Juli 2026 geändert (Verzeichnis); die Zahlen des Abs 2 standen schon in der Fassung ab
1. Jänner 2020 (`LTI40043282`); für frühere Tage gibt `prueferQualifiziert` `none`. § 23 Abs 4 (anhängige Verfahren nach dem
Tiroler Aufzugsgesetz 1998, Fassung `LTI40039636`) steht nicht mehr im geltenden Text.

## Rechtsprechung

Abfragen ‚Aufzugs- und HebeanlagenG Tir 2012‘ und ‚AufzugsG Tir 1998‘ (Vwgh und Lvwg): je 0 Treffer.

## Spannungen

Keine bekannt.

## Befunde

* Tirol und Wien zählen ähnlich, aber nicht gleich: Eine Verringerung der Förderhöhe um mehr als 0,25 m ist in Tirol wesentlich,
  in Wien erfüllt sie § 3 Abs 4 Z 3 nicht (`tir_wien_foerderhoehe_senken`); dasselbe gilt für die Geschwindigkeit
  (`tir_wien_geschwindigkeit_senken`).

## Nicht modelliert

* § 4 Abs 2 lit e, g bis m und o bis r in ihren Bedingungen nur als genannte Änderung; die Vorprüfung nach Abs 1 ist freiwillig.
* § 5 Abs 1 lit a und b samt § 18 (Umbau), Abs 2 (Vermerke), Abs 4 steht in `TirAufzHG.Betrieb`.
* § 15 Abs 2 und 3 (Vertrag, Zentrale), § 16 Abs 3 bis 10 und 12 (Nachweise, Verzeichnisse, Aufsicht, Verzicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 6, 15, 16, 23 Tiroler Aufzugs- und Hebeanlagengesetz 2012 (wesentliche Änderung, Abnahme, Betreuung, Prüfer) | `wesentlich`, `tir_wien_foerderhoehe_senken`, `betreuungVermerkt`

namespace AustrianLawLean.TirAufzHG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Inkrafttreten (§ 24 Abs 1: mit dem Ablauf des Tages der Kundmachung). -/
def inKraft : Datum := ⟨2012, 12, 22⟩

/-- Beginn der gelesenen Fassungen des § 16 mit den Praxiszeiten. -/
def prueferAb : Datum := ⟨2020, 1, 1⟩

/-! ## Wesentliche Änderung (§ 4 Abs 2) -/

/-- Die Änderungen, die § 4 Abs 2 mit Maßen nennt, und die übrigen. Gewichte in Kilogramm, Geschwindigkeit in Millimetern je
    Sekunde, Längen in Millimetern. -/
inductive Aenderung where
  /-- lit a: Erhöhung der Anzahl der Halte- oder Ladestellen. -/
  | anzahlStellen (alt neu : Nat)
  /-- lit a: Lage einer Stelle, Höhenänderung. -/
  | stellenHoehe (mm : Nat)
  /-- lit b. -/
  | foerderhoehe (altMm neuMm : Nat)
  /-- lit c. -/
  | nennlastOderMasse (alt neu : Nat)
  /-- lit d. -/
  | geschwindigkeit (alt neu : Nat)
  /-- lit f: Abmessungen der Schachttüren, Abweichung. -/
  | schachttuerMass (abweichungMm : Nat)
  /-- lit n: Beanspruchung gegenüber den Angaben bei der Errichtung. -/
  | beanspruchung (errichtung neu : Nat)
  /-- lit g bis j und o bis r: Art der Benützung, Antriebsart, Lage der Gegengewichtsfahrbahn, Triebwerks- oder Rollenraum,
      Fahrtreppen und Fahrsteige. Bei lit e, k, l und m ist `true`, wenn die genannte Bedingung vorliegt. -/
  | genannt (bedingungErfuellt : Bool)
  /-- Eine Änderung, die die Liste nicht nennt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Erfüllt die Änderung einen der aufgezählten Buchstaben? -/
def genannteAenderung : Aenderung → Bool
  | .anzahlStellen a n => decide (n > a)
  | .stellenHoehe mm => decide (mm > 250)
  | .foerderhoehe a n => decide (n > a + 250) || decide (a > n + 250)
  | .nennlastOderMasse a n => decide (10 * n > 11 * a)
  | .geschwindigkeit a n => decide (10 * n > 11 * a) || decide (10 * n < 9 * a)
  | .schachttuerMass mm => decide (mm > 50)
  | .beanspruchung a n => decide (10 * n > 11 * a)
  | .genannt b => b
  | .sonstige => false

/-- § 4 Abs 2: `ja` bei einem aufgezählten Buchstaben, sonst `offen` (‚insbesondere‘); `none` vor dem Inkrafttreten. -/
def wesentlich (tag : Datum) (a : Aenderung) : Option Wertung :=
  if tag.lt inKraft then none else some (if genannteAenderung a then .ja else .offen)

/-! ## Abnahmeprüfung und Betreuung (§§ 5 Abs 1 und 3, 6 Abs 2, 15 Abs 1) -/

/-- § 5 Abs 1: Das Prüfzeugnis stellt fest, dass die Erfordernisse (§ 3 bzw. § 18) erfüllt sind und Mängelfreiheit besteht.
    § 5 Abs 3: Erst nach Ausstellung und Hinterlegung darf in Betrieb genommen werden. -/
def pruefzeugnisBereit (tag : Datum) (erfordernisseErfuellt maengelfrei hinterlegt : Bool) : Option Bool :=
  if tag.lt inKraft then none else some (erfordernisseErfuellt && maengelfrei && hinterlegt)

/-- § 6 Abs 2: Wärter bestellt oder Betreuungsunternehmen beauftragt und spätestens vor der erstmaligen Inbetriebnahme im Buch
    vermerkt (`vermerk` ist `none`, wenn nichts vermerkt ist). Ein Vermerk am Tag der Inbetriebnahme ist offen. -/
def betreuungVermerkt (betreut : Bool) (vermerk : Option Datum) (inbetriebnahme : Datum) : Option Wertung :=
  if inbetriebnahme.lt inKraft then none
  else some (match vermerk with
    | none => .nein
    | some v => if !betreut then .nein else if v.lt inbetriebnahme then .ja else if inbetriebnahme.lt v then .nein else .offen)

/-- § 15 Abs 1: Ein Betreuungsunternehmen kann schriftlich beauftragt werden, wenn die Anlage an ein Fernnotrufsystem
    angeschlossen ist und das Unternehmen die Voraussetzungen erfüllt. -/
def betreuungsunternehmenZulaessig (tag : Datum) (schriftlich fernnotruf geeignet : Bool) : Option Bool :=
  if tag.lt inKraft then none else some (schriftlich && fernnotruf && geeignet)

/-! ## Hebeanlagenprüfer (§ 16) -/

/-- Die Ausbildungen nach § 16 Abs 2 lit a. -/
inductive Ausbildung where
  | masterOderDiplom
  | bachelor
  | htl
  deriving DecidableEq, Repr

/-- Die zumindest verlangte praktische Erfahrung in Monaten. -/
def erfahrungMonate : Ausbildung → Nat
  | .masterOderDiplom => 18
  | .bachelor => 24
  | .htl => 36

/-- § 16 Abs 1, 2, 4 und 5: die fachliche Befähigung (oder die Bestellung nach Bundes- oder anderem Landesrecht), der
    schriftliche Antrag, die Verlässlichkeit und die wirtschaftliche Unabhängigkeit. `zusammenhang`: die Erfahrung steht in
    zeitlichem Zusammenhang mit der Ausbildung (lit b). -/
def prueferQualifiziert (tag : Datum) (ausbildung : Ausbildung) (monate : Nat) (zusammenhang andereBestellung beantragt
    verlaesslich abhaengig : Bool) : Option Bool :=
  if tag.lt prueferAb then none
  else some ((decide (erfahrungMonate ausbildung ≤ monate) && zusammenhang || andereBestellung) && beantragt && verlaesslich
    && !abhaengig)

/-- § 16 Abs 13 lit a bis c: Gründe für den Widerruf. -/
def widerruf (zuletztAusgeuebt tag : Datum) (wiederholtVerstossen voraussetzungFehlt nichtSachkundig : Bool) : Option Bool :=
  if tag.lt prueferAb then none
  else some (wiederholtVerstossen || voraussetzungFehlt || (zuletztAusgeuebt.plusJahre 2).lt tag || nichtSachkundig)

/-! ## Übergang (§ 23) -/

/-- Was § 23 Abs 1 bis 3 nennt. -/
inductive Altbestand where
  | rechtskraeftigeBewilligung
  | pruefzeugnis1998
  | bestellterAufzugspruefer
  | bestellterWaerter
  | bestellteBetreuungsperson
  | sonstiges
  deriving DecidableEq, Repr

/-- § 23 Abs 1 bis 3: bleibt bzw. gilt am Tag `tag` weiter. Vorausgesetzt ist, dass der Umstand beim Inkrafttreten bestand. `false`
    heißt: § 23 erfasst ihn nicht. `none` vor dem Inkrafttreten. -/
def giltWeiter (tag : Datum) (a : Altbestand) : Option Bool :=
  if tag.lt inKraft then none
  else some (match a with
    | .rechtskraeftigeBewilligung => true
    | .pruefzeugnis1998 => true
    | .bestellterAufzugspruefer => true
    | .bestellterWaerter => true
    | .bestellteBetreuungsperson => true
    | .sonstiges => false)

/-! ## Sätze -/

/-- § 4 Abs 2: Das Modell sagt nie, eine Änderung sei unwesentlich. -/
theorem wesentlich_nie_nein (tag : Datum) (a : Aenderung) : wesentlich tag a ≠ some .nein := by
  unfold wesentlich
  split
  · simp
  · cases genannteAenderung a <;> simp

/-- Tirol (lit b, Änderung in beide Richtungen) und Wien (§ 3 Abs 4 Z 3, nur Erhöhung): Wird die Förderhöhe um mehr als 250 mm
    verringert, ist das in Tirol wesentlich, in Wien nach Z 3 nicht. -/
theorem tir_wien_foerderhoehe_senken (tag : Datum) (alt neu : Nat) (ht : tag.lt inKraft = false)
    (hw : tag.lt WrAufzG.Verfahren.fassungAb = false) (h : neu + 250 < alt) :
    wesentlich tag (.foerderhoehe alt neu) = some .ja ∧
    WrAufzG.Verfahren.wesentlich tag (.foerderhoehe alt neu) = some false := by
  refine ⟨?_, WrAufzG.Verfahren.foerderhoehe_senken_nicht_wesentlich tag alt neu hw (by omega)⟩
  simp [wesentlich, ht, genannteAenderung]
  omega

/-- Dasselbe für die Geschwindigkeit: Eine Verringerung um mehr als 10 v.H. ist in Tirol wesentlich, in Wien nach Z 2 nicht. -/
theorem tir_wien_geschwindigkeit_senken (tag : Datum) (alt neu : Nat) (ht : tag.lt inKraft = false)
    (hw : tag.lt WrAufzG.Verfahren.fassungAb = false) (h : 10 * neu < 9 * alt) :
    wesentlich tag (.geschwindigkeit alt neu) = some .ja ∧
    WrAufzG.Verfahren.wesentlich tag (.nenngeschwindigkeit alt neu) = some false := by
  refine ⟨?_, ?_⟩
  · simp [wesentlich, ht, genannteAenderung]; omega
  · simp [WrAufzG.Verfahren.wesentlich, hw, WrAufzG.Verfahren.erfuelltZiffer]; omega

/-- § 16 Abs 2: Wer die für die höhere technische Lehranstalt verlangte Erfahrung hat, hat auch genug für die anderen Ausbildungen. -/
theorem htl_erfahrung_genuegt_immer (a : Ausbildung) (m : Nat) (h : erfahrungMonate .htl ≤ m) : erfahrungMonate a ≤ m := by
  cases a <;> simp [erfahrungMonate] at h ⊢ <;> omega

/-! ## Beispiele -/

example : wesentlich ⟨2027, 1, 1⟩ (.foerderhoehe 9000 9250) = some .offen := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.foerderhoehe 9000 8749) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.anzahlStellen 4 5) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.anzahlStellen 4 3) = some .offen := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.stellenHoehe 251) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.nennlastOderMasse 1000 1101) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.geschwindigkeit 1000 1100) = some .offen := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.geschwindigkeit 1000 899) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.schachttuerMass 51) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.beanspruchung 100 111) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.genannt true) = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ (.genannt false) = some .offen := by decide
example : wesentlich ⟨2027, 1, 1⟩ .sonstige = some .offen := by decide
example : wesentlich ⟨2012, 12, 21⟩ (.genannt true) = none := by decide
example : pruefzeugnisBereit ⟨2027, 1, 1⟩ true true true = some true := by decide
example : pruefzeugnisBereit ⟨2027, 1, 1⟩ true true false = some false := by decide
example : pruefzeugnisBereit ⟨2027, 1, 1⟩ false true true = some false := by decide
example : betreuungVermerkt true (some ⟨2027, 2, 1⟩) ⟨2027, 2, 2⟩ = some .ja := by decide
example : betreuungVermerkt true (some ⟨2027, 2, 2⟩) ⟨2027, 2, 2⟩ = some .offen := by decide
example : betreuungVermerkt true (some ⟨2027, 2, 3⟩) ⟨2027, 2, 2⟩ = some .nein := by decide
example : betreuungVermerkt false (some ⟨2027, 2, 1⟩) ⟨2027, 2, 2⟩ = some .nein := by decide
example : betreuungVermerkt true none ⟨2027, 2, 2⟩ = some .nein := by decide
example : betreuungsunternehmenZulaessig ⟨2027, 1, 1⟩ true true true = some true := by decide
example : betreuungsunternehmenZulaessig ⟨2027, 1, 1⟩ true false true = some false := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .masterOderDiplom 18 true false true true false = some true := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .masterOderDiplom 17 true false true true false = some false := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .bachelor 24 true false true true false = some true := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .htl 0 true true true true false = some true := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .htl 40 true false false true false = some false := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .htl 40 true false true true true = some false := by decide
example : prueferQualifiziert ⟨2019, 12, 31⟩ .htl 40 true false true true false = none := by decide
example : prueferQualifiziert ⟨2027, 1, 1⟩ .htl 40 false false true true false = some false := by decide
example : widerruf ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩ false false false = some false := by decide +kernel
example : widerruf ⟨2024, 5, 1⟩ ⟨2026, 5, 2⟩ false false false = some true := by decide +kernel
example : widerruf ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ false true false = some true := by decide +kernel
example : giltWeiter ⟨2027, 1, 1⟩ .pruefzeugnis1998 = some true := by decide
example : giltWeiter ⟨2027, 1, 1⟩ .bestellteBetreuungsperson = some true := by decide
example : giltWeiter ⟨2027, 1, 1⟩ .sonstiges = some false := by decide
example : giltWeiter ⟨2012, 12, 21⟩ .pruefzeugnis1998 = none := by decide

/-! Grenztage und Randwerte -/
example : giltWeiter ⟨2012, 12, 22⟩ .rechtskraeftigeBewilligung = some true ∧
    giltWeiter ⟨2027, 1, 1⟩ .bestellterAufzugspruefer = some true ∧ giltWeiter ⟨2027, 1, 1⟩ .bestellterWaerter = some true := by
  decide +kernel

end AustrianLawLean.TirAufzHG.Verfahren
