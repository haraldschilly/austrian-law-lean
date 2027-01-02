import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.GehG.Gehaltsschema

/-!
# GehG 1956 §§ 18 bis 20e: Zulagen, Aufwandsentschädigung, Fahrtkostenzuschuss, Jubiläumszuwendung, Jobrad

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 18 (`NOR40274322`), § 19 (`NOR40047524`), § 19a (`NOR40274323`), § 19b (`NOR40274324`), § 20 (`NOR12104570`), § 20a (`NOR40274325`), § 20b (`NOR40274326`), § 20c (`NOR40265636`), § 20d (`NOR40274327`), § 20e (`NOR40249981`).

Zitate:
* **§ 18 GehG** (`p18/abs1`): „Dem Beamten, der eine in fachlicher Hinsicht zumindest gute Leistung erbringt, die – bezogen auf eine Zeiteinheit – in mengenmäßiger Hinsicht erheblich über der Normalleistung liegt, gebührt eine Mehrleistungszulage.“
* **§ 20 GehG** (`p20/abs1`): „Der Beamte hat Anspruch auf Ersatz des Mehraufwandes, der ihm in Ausübung des Dienstes oder aus Anlaß der Ausübung des Dienstes notwendigerweise entstanden ist.“
* **§ 20b GehG** (`p20b/abs1`): „Dem Beamten, der durch Erklärung beim Arbeitgeber einen Pauschbetrag gemäß § 16 Abs. 1 Z 6 lit. c, d oder e EStG 1988 in Anspruch nimmt, gebührt ab dem Tag der Abgabe dieser Erklärung bei seiner Dienstbehörde, frühestens ab 1. Jänner 2008, ein Fahrtkostenzuschuss.“
* **§ 20c GehG** (`p20c/abs1/satz1`): „Der Beamtin oder dem Beamten kann aus Anlass der Vollendung einer Dienstzeit von 25 Jahren sowie von 40 Jahren für treue Dienste eine Jubiläumszuwendung gewährt werden.“
* **§ 20c GehG** (`p20c/abs6/satz1`): „Wird das Dienstverhältnis der Beamtin oder des Beamten durch den Tod gelöst, so gebührt den Hinterbliebenen eine Zuwendung im Ausmaß von 1,5 Referenzbeträgen gemäß § 3 Abs. 4.“
* **§ 20e GehG** (`p20e/abs3/satz1`): „Der Antrag gemäß Abs. 1 hat auf eine bestimmte Dauer der Zurverfügungstellung zu lauten, die vier Jahre nicht unterschreiten und acht Jahre nicht überschreiten darf.“

Die Beträge des § 20b stehen in den Anmerkungen des RIS: BGBl. II Nr. 422/2023 (ab 1. Jänner 2024) und BGBl. II Nr. 175/2025 (ab 1. August 2025). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §20" --gericht Vwgh --text` (174 Treffer, die ersten sechs gelesen; die Abfrage erfasst auch die Buchstabenparagrafen nicht). §§ 18, 19, 19a, 19b, 20a bis 20e nicht abgefragt.
* **VwGH 2010/12/0039 (ECLI:AT:VWGH:2013:2010120039.X01):** Der Mehraufwand muss durch besondere dienstliche Gegebenheiten bedingt sein; stellt der Dienstgeber die Mittel in natura zur Verfügung, ist ein Ersatz ausgeschlossen. Als Eingabe `naturalbeigestellt` gerechnet.

## Annahmen

Personenkreis: Beamtinnen und Beamte des Bundes; für Vertragsbedienstete verweist § 22 VBG (`VBG.Nebengebuehren`). Beträge in Cent, kaufmännisch gerundet. Bei Fahrten nach § 20b Abs 2 Z 3 werden zwei Drittel und ein Drittel ab- und aufgerundet ausgegeben. Der Fahrtkostenzuschuss vor 2024 wird nicht gerechnet.

## Nicht modelliert

@nicht-modelliert 10008163/p18/abs2/satz1: Bemessung nach dem Verhältnis der Mehrleistung zur Normalleistung ist Ermessen ohne Satz
@nicht-modelliert 10008163/p18/abs2/satz2: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers zur Bemessung
@nicht-modelliert 10008163/p19a/abs2/satz1: Bemessung nach Art und Ausmaß der Erschwernis ohne Satz
@nicht-modelliert 10008163/p19a/abs2/satz2: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers
@nicht-modelliert 10008163/p19b/abs2/satz1: Bemessung nach Art und Ausmaß der Gefahr ohne Satz
@nicht-modelliert 10008163/p19b/abs2/satz2: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers
@nicht-modelliert 10008163/p20/abs2: Mehraufwand durch auswärtige Dienstverrichtung oder Versetzung regelt ein besonderes Bundesgesetz (Reisegebührenvorschrift 1955)
@nicht-modelliert 10008163/p20a/abs2/satz2: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers
@nicht-modelliert 10008163/p20b/abs2/s1/satz2: Anpassung der Beträge nach dem VPI 2005 mit 5-%-Schwelle; Indexwerte sind hier nicht geführt, gerechnet werden die kundgemachten Beträge
@nicht-modelliert 10008163/p20b/abs2/s1/satz3: Wirksamwerden der Indexbeträge mit dem übernächsten Monatsersten nach Verlautbarung; folgt aus den kundgemachten Beträgen
@nicht-modelliert 10008163/p20b/abs2/s1/satz4: Kundmachungspflicht der Bundeskanzlerin oder des Bundeskanzlers
@nicht-modelliert 10008163/p20b/abs5/satz2: Hereinbringen nicht gebührender Beträge ohne Rechenregel (§ 13a)
@nicht-modelliert 10008163/p20c/abs2/z2/satz1: Übergang der Vorrückungsstichtage vor 2015; die Zeiten der Z 2 sind Eingabe
@nicht-modelliert 10008163/p20c/abs2/z2/lita: Zeiten der Z 2 lit a sind Teil der Eingabe
@nicht-modelliert 10008163/p20c/abs2/z2/litb: Zeiten der Z 2 lit b sind Teil der Eingabe
@nicht-modelliert 10008163/p20c/abs2/z2/litc: Zeiten der Z 2 lit c sind Teil der Eingabe
@nicht-modelliert 10008163/p20c/abs2/z2/litd: Zeiten der Z 2 lit d sind Teil der Eingabe
@nicht-modelliert 10008163/p20c/abs2/z2/lite: Zeiten der Z 2 lit e sind Teil der Eingabe
@nicht-modelliert 10008163/p20c/abs3/satz1: Anmerkung zur Aufhebung von Abs 4 ohne Normtext; der Satz 1 des Abs 3 ist bei vorzeitigVierhundert gerechnet
@nicht-modelliert 10008163/p20d/abs2/satz1: Einordnung als Erschwerniszulage ohne eigene Rechnung
@nicht-modelliert 10008163/p20d/abs2/satz3: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers
@nicht-modelliert 10008163/p20e/abs4/satz3: Steuerliche Einordnung der Gehaltsumwandlung ohne dienstrechtliche Rechenregel
@nicht-modelliert 10008163/p20e/abs5/satz2: Haftung nach bürgerlichem Recht für Schäden; Schadenersatzrecht, hier nicht gerechnet

Mutation (`tools/mutiere.py`): Nach den Beispielen zu den Nachbarfällen bleiben gleichwertige Mutanten (bei Gleichheit dasselbe Ergebnis oder die
erste Bedingung greift früher).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 20e GehG 1956, VwGH 2010/12/0039 | `gehg_fahrtkostenzuschuss_2027`, `gehg_jubilaeum_hinterbliebene`

namespace AustrianLawLean.GehG.Zulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-! ## Mehrleistung, Belohnung, Erschwernis, Gefahr (§§ 18 bis 19b) -/

/-- § 18 Abs 1: Mehrleistungszulage gebührt bei mindestens guter fachlicher Leistung, die mengenmäßig (je Zeiteinheit) erheblich über der
    Normalleistung liegt. @key 10008163/p18/abs1 -/
def mehrleistungszulage (fachlichGut mengeErheblichUeberNormal : Wertung) : Wertung := fachlichGut.und mengeErheblichUeberNormal

example : mehrleistungszulage .ja .ja = .ja ∧ mehrleistungszulage .ja .nein = .nein ∧ mehrleistungszulage .nein .ja = .nein ∧
    mehrleistungszulage .ja .offen = .offen := by decide

/-- § 19: Belohnungen „können“ nach Maßgabe der Mittel für besondere Leistungen gewährt werden, die nicht nach anderen Vorschriften abzugelten sind.
    Ein Anspruch folgt nicht (`offen`); ohne besondere Leistung oder mit anderer Abgeltung ausgeschlossen. @key 10008163/p19/t1 -/
def belohnung (besondereLeistung anderweitigAbzugelten mittelVorhanden : Bool) : Wertung :=
  if !besondereLeistung || anderweitigAbzugelten || !mittelVorhanden then .nein else .offen

example : belohnung true false true = .offen ∧ belohnung false false true = .nein ∧ belohnung true true true = .nein ∧
    belohnung true false false = .nein := by decide

/-- § 19a Abs 1: Erschwerniszulage bei Dienst unter besonderen körperlichen Anstrengungen oder sonst besonders erschwerten Umständen.
    @key 10008163/p19a/abs1 -/
def erschwerniszulage (koerperlicheAnstrengung sonstigeErschwernis : Wertung) : Wertung := koerperlicheAnstrengung.oder sonstigeErschwernis

/-- § 19b Abs 1: Gefahrenzulage für Dienste, die mit besonderen Gefahren für Gesundheit und Leben verbunden sind.
    @key 10008163/p19b/abs1 -/
def gefahrenzulage (verrichtetDienst : Bool) (besondereGefahr : Wertung) : Wertung := if verrichtetDienst then besondereGefahr else .nein

example : erschwerniszulage .nein .ja = .ja ∧ erschwerniszulage .nein .nein = .nein ∧ erschwerniszulage .offen .nein = .offen ∧
    erschwerniszulage .ja .nein = .ja ∧ gefahrenzulage true .ja = .ja ∧ gefahrenzulage true .offen = .offen ∧ gefahrenzulage false .ja = .nein := by decide

/-! ## Aufwands- und Fehlgeldentschädigung (§§ 20, 20a) -/

/-- § 20 Abs 1: Ersatz des Mehraufwands, der in Ausübung oder aus Anlass des Dienstes notwendigerweise entstanden ist. Stellt der Dienstgeber die
    Mittel in natura bereit, gibt es keinen Ersatz (VwGH 2010/12/0039). Auswärtige Dienstverrichtung und Versetzung regelt ein anderes Gesetz
    (Abs 2): `offen`. @key 10008163/p20/abs1 -/
def aufwandsentschaedigung (dienstbezogen naturalbeigestellt auswaertigOderVersetzung : Bool) (notwendig : Wertung) : Wertung :=
  if auswaertigOderVersetzung then .offen
  else if !dienstbezogen || naturalbeigestellt then .nein else notwendig

example : aufwandsentschaedigung true false false .ja = .ja ∧ aufwandsentschaedigung true false false .offen = .offen ∧
    aufwandsentschaedigung true true false .ja = .nein ∧ aufwandsentschaedigung false false false .ja = .nein ∧
    aufwandsentschaedigung true false true .ja = .offen := by decide

/-- § 20a Abs 1: Fehlgeldentschädigung bei in erheblichem Ausmaß Beschäftigung mit Bargeld, Wertzeichen oder Wertpapieren und Zinsscheinen, zum
    Ausgleich von Verlusten durch entschuldbare Fehlleistungen. Bemessung nach Billigkeit (Abs 2 Satz 1): kein Betrag im Gesetz.
    @key 10008163/p20a/abs1 @key 10008163/p20a/abs2/satz1 -/
def fehlgeldentschaedigung (bargeldWertzeichenOderPapiere : Bool) (erheblich : Wertung) : Wertung :=
  if bargeldWertzeichenOderPapiere then erheblich else .nein

example : fehlgeldentschaedigung true .ja = .ja ∧ fehlgeldentschaedigung true .offen = .offen ∧ fehlgeldentschaedigung false .ja = .nein := by decide

/-! ## Fahrtkostenzuschuss (§ 20b) -/

/-- Welcher Pauschbetrag nach § 16 Abs 1 Z 6 EStG erklärt ist. -/
inductive Pendlerpauschale where
  /-- lit c: kleines Pendlerpauschale. -/
  | litC
  /-- lit d: großes Pendlerpauschale. -/
  | litD
  deriving DecidableEq, Repr

/-- § 20b Abs 2 Z 1 und 2: Monatsbetrag in Cent nach Entfernung zwischen Wohnung und Arbeitsstätte (volle Kilometer): lit c ab 20 km, lit d ab 2 km;
    40 und 60 km gehören noch zur unteren Stufe. Beträge ab 1. Jänner 2024 und ab 1. August 2025; vorher `none`. Unter der Mindestentfernung
    gibt es den Pauschbetrag nicht (`none`). @key 10008163/p20b/abs2/satz1 @key 10008163/p20b/abs2/z1 @key 10008163/p20b/abs2/z2
    @key 10008163/p20b/abs6/satz4 -/
def monatsbetrag (tag : Datum) (p : Pendlerpauschale) (km : Nat) : Option Nat :=
  if Datum.lt tag ⟨2024, 1, 1⟩ then none
  else
    let neu := Datum.le ⟨2025, 8, 1⟩ tag
    match p with
    | .litC =>
        if km < 20 then none else if km ≤ 40 then some (if neu then 2669 else 2539)
        else if km ≤ 60 then some (if neu then 5278 else 5022) else some (if neu then 7889 else 7506)
    | .litD =>
        if km < 2 then none else if km ≤ 20 then some (if neu then 1453 else 1382) else if km ≤ 40 then some (if neu then 5762 else 5482)
        else if km ≤ 60 then some (if neu then 10030 else 9543) else some (if neu then 14324 else 13628)

/-- Befund: Die Beträge für 2027 (seit 1. August 2025) je Stufe, beidseitig an den Kilometergrenzen. -/
theorem gehg_fahrtkostenzuschuss_2027 :
    monatsbetrag ⟨2027, 1, 1⟩ .litC 19 = none ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litC 20 = some 2669 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litC 40 = some 2669 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litC 41 = some 5278 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litC 60 = some 5278 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litC 61 = some 7889 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 1 = none ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 2 = some 1453 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 20 = some 1453 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 21 = some 5762 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 40 = some 5762 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 41 = some 10030 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 60 = some 10030 ∧
    monatsbetrag ⟨2027, 1, 1⟩ .litD 61 = some 14324 := by decide +kernel

example : monatsbetrag ⟨2023, 12, 31⟩ .litC 25 = none ∧ monatsbetrag ⟨2025, 7, 31⟩ .litC 25 = some 2539 ∧
    monatsbetrag ⟨2025, 8, 1⟩ .litC 25 = some 2669 ∧ monatsbetrag ⟨2025, 7, 31⟩ .litC 50 = some 5022 ∧
    monatsbetrag ⟨2025, 7, 31⟩ .litC 70 = some 7506 ∧ monatsbetrag ⟨2025, 7, 31⟩ .litD 10 = some 1382 ∧
    monatsbetrag ⟨2025, 7, 31⟩ .litD 30 = some 5482 ∧ monatsbetrag ⟨2025, 7, 31⟩ .litD 50 = some 9543 ∧
    monatsbetrag ⟨2025, 7, 31⟩ .litD 70 = some 13628 := by decide +kernel

/-- § 20b Abs 2 Z 3: Anteil beim Pauschbetrag nach lit e EStG (Fahrten an bestimmten Tagen im Monat): an 8 bis 10 Tagen zwei Drittel, an 4 bis 7 Tagen
    ein Drittel des Monatsbetrags nach Z 1 oder 2 (abgerundet, aufgerundet). Bei mehr als 10 oder weniger als 4 Tagen sagt Z 3 nichts (`none`).
    @key 10008163/p20b/abs2/z3 @key 10008163/p20b/abs2/s1/satz1 -/
def anteilLitE (tage monatsbetragZ1Oder2 : Nat) : Option (Nat × Nat) :=
  if 8 ≤ tage ∧ tage ≤ 10 then some (monatsbetragZ1Oder2 * 2 / 3, (monatsbetragZ1Oder2 * 2 + 2) / 3)
  else if 4 ≤ tage ∧ tage ≤ 7 then some (monatsbetragZ1Oder2 / 3, (monatsbetragZ1Oder2 + 2) / 3)
  else none

example : anteilLitE 8 3000 = some (2000, 2000) ∧ anteilLitE 10 3000 = some (2000, 2000) ∧ anteilLitE 7 3000 = some (1000, 1000) ∧
    anteilLitE 4 3001 = some (1000, 1001) ∧ anteilLitE 3 3000 = none ∧ anteilLitE 11 3000 = none ∧ anteilLitE 9 3001 = some (2000, 2001) := by decide

/-- § 20b Abs 1: Anspruchsbeginn: der Tag der Abgabe der Erklärung bei der Dienstbehörde, frühestens der 1. Jänner 2008. Rückwirkend nach § 113i Abs 6 und 7 rechnet
    das Modul `GehG.UebergangBezuege`.
    @key 10008163/p20b/abs1 -/
def beginn (abgabe : Datum) : Datum := if Datum.lt abgabe ⟨2008, 1, 1⟩ then ⟨2008, 1, 1⟩ else abgabe

example : beginn ⟨2007, 5, 2⟩ = ⟨2008, 1, 1⟩ ∧ beginn ⟨2027, 3, 4⟩ = ⟨2027, 3, 4⟩ := by decide +kernel

/-- § 20b Abs 3 und Abs 6 Satz 2, 3: Letzter Anspruchstag. Die Voraussetzungen nach § 16 Abs 1 Z 6 lit c, d oder e EStG fallen weg (Ablauf dieses
    Tages, `wegfall`), oder es kommt ab 1. Jänner 2025 mit Zustimmung eine Zuwendung nach § 26 Z 5 lit b EStG zu (Jobticket, `zuwendung`):
    dann endet er vor dem folgenden Monatsersten, bei Zuwendung an einem Monatsersten schon an diesem Tag. `none`: kein Ende nach diesen Regeln.
    @key 10008163/p20b/abs3 @key 10008163/p20b/abs6/satz2 @key 10008163/p20b/abs6/satz3 -/
def letzterTag (wegfall zuwendung : Option Datum) : Option Datum :=
  let z := (zuwendung.filter fun d => Datum.le ⟨2025, 1, 1⟩ d).map fun d =>
    if d.tag = 1 then d else Datum.vortag (GehG.Bezuege.folgemonatserster d)
  match wegfall, z with
  | some a, some b => some (if Datum.le a b then a else b)
  | some a, none => some a
  | none, b => b

example : letzterTag (some ⟨2027, 3, 14⟩) none = some ⟨2027, 3, 14⟩ ∧ letzterTag none (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 31⟩ ∧
    letzterTag none (some ⟨2027, 3, 1⟩) = some ⟨2027, 3, 1⟩ ∧ letzterTag none (some ⟨2024, 12, 31⟩) = none ∧
    letzterTag (some ⟨2027, 4, 30⟩) (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 31⟩ ∧
    letzterTag (some ⟨2027, 2, 10⟩) (some ⟨2027, 3, 14⟩) = some ⟨2027, 2, 10⟩ ∧ letzterTag none none = none := by decide +kernel

/-- § 20b Abs 4: Ruhen: nach § 15 Abs 5 (`ruhtNachAbs5`), während Anspruch auf Leistungen nach §§ 22 oder 34 der Reisegebührenvorschrift 1955, und während
    die Bezüge entfallen. @key 10008163/p20b/abs4/satz1 @key 10008163/p20b/abs4/satz2 -/
def ruht (ruhtNachAbs5 leistungRgv22Oder34 bezuegeEntfallen : Bool) : Bool := ruhtNachAbs5 || leistungRgv22Oder34 || bezuegeEntfallen

example : ruht false false false = false ∧ ruht true false false = true ∧ ruht false true false = true ∧ ruht false false true = true := by decide

/-- § 20b Abs 5 Satz 1, Abs 6 Satz 1: Auszahlung im Voraus mit dem Monatsbezug; der Zuschuss gilt als Aufwandsentschädigung. Auszahlungstag wie
    `GehG.Nebengebuehren.auszahlung`. @key 10008163/p20b/abs5/satz1 @key 10008163/p20b/abs6/satz1 -/
def auszahlung (arbeitstag : Datum → Bool) (jahr monat : Nat) : Datum := Nebengebuehren.auszahlung arbeitstag jahr monat

/-! ## Jubiläumszuwendung (§ 20c) -/

/-- § 20c Abs 1: Bei 25 Jahren 200 %, bei 40 Jahren 400 % des Monatsbezugs; sonst kein Anlass (`none`). @key 10008163/p20c/abs1/satz2 -/
def jubilaeumProzent (jahre : Nat) : Option Nat := if jahre = 25 then some 200 else if jahre = 40 then some 400 else none

/-- § 20c Abs 1 Satz 1: Die Zuwendung „kann“ für treue Dienste gewährt werden: ohne Anlass nein, mit Anlass ohne treue Dienste nein, sonst offen
    (Ermessen). @key 10008163/p20c/abs1/satz1 -/
def jubilaeumGewaehrbar (jahre : Nat) (treueDienste : Wertung) : Wertung :=
  if jubilaeumProzent jahre = none then .nein else treueDienste.und .offen

example : jubilaeumProzent 25 = some 200 ∧ jubilaeumProzent 40 = some 400 ∧ jubilaeumProzent 24 = none ∧ jubilaeumProzent 35 = none ∧
    jubilaeumGewaehrbar 25 .ja = .offen ∧ jubilaeumGewaehrbar 40 .nein = .nein ∧ jubilaeumGewaehrbar 30 .ja = .nein := by decide

/-- § 20c Abs 1 Satz 2: Betrag in Cent: Prozentsatz des Monatsbezugs der besoldungsrechtlichen Stellung, die mit Vollendung der Dienstzeit erreicht
    wird (bei Abs 3 Schlussteil: der vollen Stellung im Zeitpunkt des Ausscheidens). -/
def jubilaeumBetrag (prozent monatsbezug : Nat) : Nat := rundeKaufm (monatsbezug * prozent) 100

example : jubilaeumBetrag 200 300000 = 600000 ∧ jubilaeumBetrag 400 312345 = 1249380 := by decide

/-- § 20c Abs 2 Z 1 bis 3 und Schlussteil: Dienstzeit in Monaten. Bei Besoldungsdienstalter nach § 12 Abs 5 (ab 12. Februar 2015): Besoldungsdienstalter
    und die vom Vorbildungsausgleich betroffenen Zeiten (Z 1). Sonst die Zeiten der Z 2 (bei Neufestsetzung nach § 169f mit Vergleichsstichtag, Z 3),
    als Summe eingegeben. Zeiten, die schon einen Anspruch auf eine vergleichbare Jubiläumszuwendung bewirkt haben oder bewirken werden, zählen
    nicht. @key 10008163/p20c/abs2/satz1 @key 10008163/p20c/abs2/z1 @key 10008163/p20c/abs2/z3 @key 10008163/p20c/abs2/s1 -/
def dienstzeitMonate (nachNeuemBda : Bool) (bda vorbildungsausgleich zeitenZ2 anderswoAbgegolten : Nat) : Nat :=
  (if nachNeuemBda then bda + vorbildungsausgleich else zeitenZ2) - anderswoAbgegolten

example : dienstzeitMonate true 280 20 999 0 = 300 ∧ dienstzeitMonate false 280 20 250 0 = 250 ∧ dienstzeitMonate true 280 20 0 12 = 288 ∧
    dienstzeitMonate false 0 0 5 12 = 0 := by decide

/-- § 20c Abs 3: 400 % schon ab 35 Jahren, wenn durch Tod ausgeschieden (Z 1) oder mit Ablauf des Monats der Vollendung des 65. Lebensjahres oder später
    durch Erklärung in den Ruhestand übertreten oder versetzt (Z 2). „kann“: erfüllt `offen`, sonst `nein`. @key 10008163/p20c/abs3/z1
    @key 10008163/p20c/abs3/z2 @key 10008163/p20c/abs3/s1 -/
def vorzeitigVierhundert (dienstjahre : Nat) (durchTod ruhestandDurchErklaerungAb65 : Bool) : Wertung :=
  if dienstjahre < 35 then .nein else if durchTod || ruhestandDurchErklaerungAb65 then .offen else .nein

example : vorzeitigVierhundert 34 true false = .nein ∧ vorzeitigVierhundert 35 true false = .offen ∧ vorzeitigVierhundert 35 false true = .offen ∧
    vorzeitigVierhundert 39 false false = .nein := by decide

/-- § 20c Abs 5: Auszahlungsmonat als `(Jahr, Monat)`: der nächste Jänner oder Juli, der dem Monat der Vollendung (Tag nach Vollendung der
    Dienstzeit, Z 1) oder des Ausscheidens nach Abs 3 (Z 2) folgt. @key 10008163/p20c/abs5/satz1 @key 10008163/p20c/abs5/z1
    @key 10008163/p20c/abs5/z2 @key 10008163/p20c/abs5/s1/satz1 -/
def auszahlungsmonat (anlass : Datum) : Nat × Nat :=
  if anlass.monat < 7 then (anlass.jahr, 7) else (anlass.jahr + 1, 1)

example : auszahlungsmonat ⟨2027, 1, 15⟩ = (2027, 7) ∧ auszahlungsmonat ⟨2027, 6, 30⟩ = (2027, 7) ∧ auszahlungsmonat ⟨2027, 7, 1⟩ = (2028, 1) ∧
    auszahlungsmonat ⟨2027, 12, 2⟩ = (2028, 1) := by decide

/-- § 20c Abs 5 Satz 2: Scheidet die Person aus dem Dienstverhältnis aus, wird ein allfälliger Anspruch spätestens mit dem Ausscheiden fällig: der
    frühere der beiden Termine. @key 10008163/p20c/abs5/s1/satz2 -/
def faelligSpaetestens (auszahlungstag : Datum) (ausscheiden : Option Datum) : Datum :=
  match ausscheiden with
  | some a => if Datum.lt a auszahlungstag then a else auszahlungstag
  | none => auszahlungstag

example : faelligSpaetestens ⟨2027, 7, 1⟩ (some ⟨2027, 3, 31⟩) = ⟨2027, 3, 31⟩ ∧ faelligSpaetestens ⟨2027, 7, 1⟩ (some ⟨2027, 9, 30⟩) = ⟨2027, 7, 1⟩ ∧
    faelligSpaetestens ⟨2027, 7, 1⟩ none = ⟨2027, 7, 1⟩ := by decide +kernel

/-- § 20c Abs 6: Endet das Dienstverhältnis durch Tod, gebührt den Hinterbliebenen eine Zuwendung von 1,5 Referenzbeträgen (aus dem Gehalt A 2
    Stufe 8); mehreren gebührt sie zur ungeteilten Hand (ein Betrag, nicht je Person). Ohne Tod oder ohne Hinterbliebene nichts aus diesem Absatz.
    @key 10008163/p20c/abs6/satz1 @key 10008163/p20c/abs6/satz2 -/
def hinterbliebenenzuwendung (durchTod : Bool) (hinterbliebene a2Stufe8 : Nat) : Option Nat :=
  if !durchTod || hinterbliebene = 0 then none else some (rundeKaufm (GehG.Gehaltsschema.referenzbetrag a2Stufe8 * 3) 2)

/-- Befund: Die Zuwendung an Hinterbliebene ist ein gemeinsamer Betrag, gleich wie viele Hinterbliebene es sind. -/
theorem gehg_jubilaeum_hinterbliebene (n : Nat) (h : 0 < n) : hinterbliebenenzuwendung true n 335270 = some 528353 := by
  unfold hinterbliebenenzuwendung
  simp [show n ≠ 0 by omega]
  decide

example : hinterbliebenenzuwendung false 1 335270 = none ∧ hinterbliebenenzuwendung true 0 335270 = none ∧
    hinterbliebenenzuwendung true 1 335270 = some 528353 := by decide

/-! ## Vergütung nach § 23 VoGrG (§ 20d) -/

/-- § 20d Abs 1 und 5: Monatliche Vergütung auf Antrag für Beschäftigung bei einer Dienststelle der Anlage 2 zum Volksgruppengesetz mit
    beherrschter und tatsächlich verwendeter Volksgruppensprache; nicht bei Dienstzulage nach § 59a Abs 2 und nicht, wer die Sprache nur als
    bestellte Dolmetscherin oder Übersetzer verwendet. @key 10008163/p20d/abs1 @key 10008163/p20d/abs5 -/
def volksgruppenverguetung (antrag anlageZwei beherrscht tatsaechlichVerwendet dienstzulage59a2 nurDolmetscher : Bool) : Bool :=
  antrag && anlageZwei && beherrscht && tatsaechlichVerwendet && !dienstzulage59a2 && !nurDolmetscher

example : volksgruppenverguetung true true true true false false = true ∧ volksgruppenverguetung false true true true false false = false ∧
    volksgruppenverguetung true false true true false false = false ∧ volksgruppenverguetung true true false true false false = false ∧
    volksgruppenverguetung true true true false false false = false ∧ volksgruppenverguetung true true true true true false = false ∧
    volksgruppenverguetung true true true true false true = false := by decide

/-- § 20d Abs 2 Satz 2: Höhe in Prozent der Dienstzulage nach § 59a Abs 2 (`hundertsatz` in Prozent nach Art und Umfang der Verwendung).
    @key 10008163/p20d/abs2/satz2 -/
def volksgruppenBetrag (dienstzulage59a2 hundertsatz : Nat) : Nat := rundeKaufm (dienstzulage59a2 * hundertsatz) 100

example : volksgruppenBetrag 20000 30 = 6000 := by decide

/-- § 20d Abs 3: Anspruch und Ruhen nach § 15 Abs 5 und 6 sinngemäß. @key 10008163/p20d/abs3 -/
def volksgruppenRuhen (beginnAbwesenheit letzterTag : Datum) (ausgenommen : Nat) : Option (Datum × Datum) :=
  Nebengebuehren.ruhenszeitraum beginnAbwesenheit letzterTag ausgenommen

/-- § 20d Abs 4: Bei erheblichen Änderungen der Bemessungsvoraussetzungen im Kalenderjahr Neufestsetzung mit Beginn des Folgejahres.
    @key 10008163/p20d/abs4 -/
def neufestsetzungAb (erheblicheAenderung : Bool) (jahr : Nat) : Option Datum := if erheblicheAenderung then some ⟨jahr + 1, 1, 1⟩ else none

example : neufestsetzungAb true 2027 = some ⟨2028, 1, 1⟩ ∧ neufestsetzungAb false 2027 = none := by decide

/-! ## Jobrad (§ 20e) -/

/-- Angaben zum Antrag auf ein Jobrad. -/
structure JobradAntrag where
  antrag : Bool
  /-- Dienstlich veranlasste, wiederkehrende, verhältnismäßig kurze Wegstrecken (Wohnung–Dienststelle zählt nicht). -/
  dienstlicheWege : Bool
  fahrradOderKraftradNullGramm : Bool
  jahre : Nat
  keineEntgegenstehendenDienstinteressen : Wertung
  mittelVorhanden : Wertung
  verwahrungUndInstandhaltung : Wertung
  nutzungsAusmassAbgewogen : Wertung
  persoenlicheEignung : Wertung
  deutlichUeberdimensioniert : Bool

/-- § 20e Abs 1 bis 3: Die Zurverfügungstellung ist möglich (`offen`, Ermessen „kann“), ausgeschlossen bei fehlendem Antrag, ohne dienstliche Wege
    (der Arbeitsweg zählt nicht), bei Überdimensionierung oder Dauer außerhalb von vier bis acht Jahren oder einem verneinten Punkt der Z 1 bis 5.
    @key 10008163/p20e/abs1/satz1 @key 10008163/p20e/abs1/satz2 @key 10008163/p20e/abs2/satz1 @key 10008163/p20e/abs2/z1
    @key 10008163/p20e/abs2/z2 @key 10008163/p20e/abs2/z3 @key 10008163/p20e/abs2/z4 @key 10008163/p20e/abs2/z5 @key 10008163/p20e/abs2/s1
    @key 10008163/p20e/abs3/satz1 -/
def jobrad (a : JobradAntrag) : Wertung :=
  if !a.antrag || !a.dienstlicheWege || !a.fahrradOderKraftradNullGramm || a.deutlichUeberdimensioniert || a.jahre < 4 || 8 < a.jahre then .nein
  else (a.keineEntgegenstehendenDienstinteressen.und (a.mittelVorhanden.und (a.verwahrungUndInstandhaltung.und
    (a.nutzungsAusmassAbgewogen.und a.persoenlicheEignung)))).und .offen

/-- Ausgangsfall des Beispiels. -/
def musterAntrag : JobradAntrag := ⟨true, true, true, 5, .ja, .ja, .ja, .ja, .ja, false⟩

example : jobrad musterAntrag = .offen ∧ jobrad { musterAntrag with jahre := 3 } = .nein ∧ jobrad { musterAntrag with jahre := 4 } = .offen ∧
    jobrad { musterAntrag with jahre := 8 } = .offen ∧ jobrad { musterAntrag with jahre := 9 } = .nein ∧
    jobrad { musterAntrag with antrag := false } = .nein ∧ jobrad { musterAntrag with dienstlicheWege := false } = .nein ∧
    jobrad { musterAntrag with fahrradOderKraftradNullGramm := false } = .nein ∧ jobrad { musterAntrag with deutlichUeberdimensioniert := true } = .nein ∧
    jobrad { musterAntrag with keineEntgegenstehendenDienstinteressen := .nein } = .nein ∧ jobrad { musterAntrag with mittelVorhanden := .nein } = .nein ∧
    jobrad { musterAntrag with verwahrungUndInstandhaltung := .nein } = .nein ∧ jobrad { musterAntrag with nutzungsAusmassAbgewogen := .nein } = .nein ∧
    jobrad { musterAntrag with persoenlicheEignung := .nein } = .nein := by decide

/-- § 20e Abs 3 Satz 2, 3: Rückgabe mit Ablauf der Dauer; vorzeitiger Widerruf ist zwingend, wenn die Voraussetzungen des Abs 2 nicht mehr gegeben
    sind. @key 10008163/p20e/abs3/satz2 @key 10008163/p20e/abs3/satz3 -/
def widerrufNoetig (zurVerfuegungGestellt voraussetzungenNochGegeben : Bool) : Bool := zurVerfuegungGestellt && !voraussetzungenNochGegeben

/-- § 20e Abs 4 Satz 1, 2: Der Aufwandsbeitrag ist die Hälfte der Anschaffungs- und die Hälfte der voraussichtlichen Instandhaltungskosten, gleichmäßig
    auf die Monate der Dauer verteilt und durch Verminderung der Bruttobezüge für die Dauer der tatsächlichen Zurverfügungstellung eingebracht
    (abgerundet, aufgerundet je Monat). `monate` 0: `none`. @key 10008163/p20e/abs4/satz1 @key 10008163/p20e/abs4/satz2 -/
def monatsbeitrag (anschaffung instandhaltung monate : Nat) : Option (Nat × Nat) :=
  if monate = 0 then none
  else some ((anschaffung + instandhaltung) / (2 * monate), (anschaffung + instandhaltung + 2 * monate - 1) / (2 * monate))

example : monatsbeitrag 120000 24000 48 = some (1500, 1500) ∧ monatsbeitrag 100000 0 48 = some (1041, 1042) ∧ monatsbeitrag 100 100 0 = none ∧
    widerrufNoetig true false = true ∧ widerrufNoetig true true = false ∧ widerrufNoetig false false = false := by decide

/-- § 20e Abs 5 Satz 1: Sachgemäße und rechtstreue Handhabung sowie Schutz vor Zugriff Unberechtigter, auch außerhalb der dienstlichen Nutzung;
    ein Verstoß führt zur Haftung (Satz 2, nicht gerechnet). @key 10008163/p20e/abs5/satz1 -/
def pflichtenErfuellt (sachgemaess rechtstreu geschuetzt : Bool) : Bool := sachgemaess && rechtstreu && geschuetzt

example : pflichtenErfuellt true true true = true ∧ pflichtenErfuellt false true true = false ∧ pflichtenErfuellt true false true = false ∧
    pflichtenErfuellt true true false = false := by decide

/-! ## Nachbarfälle -/

example : monatsbetrag ⟨2024, 1, 1⟩ .litC 25 = some 2539 ∧ beginn ⟨2007, 12, 31⟩ = ⟨2008, 1, 1⟩ ∧ beginn ⟨2008, 6, 1⟩ = ⟨2008, 6, 1⟩ ∧
    letzterTag none (some ⟨2025, 1, 1⟩) = some ⟨2025, 1, 1⟩ ∧ letzterTag none (some ⟨2025, 6, 15⟩) = some ⟨2025, 6, 30⟩ ∧
    anteilLitE 8 2000 = some (1333, 1334) ∧ monatsbeitrag 97 0 48 = some (1, 2) ∧ monatsbeitrag 96 0 48 = some (1, 1) ∧
    auszahlung (fun _ => true) 2027 3 = ⟨2027, 3, 1⟩ := by decide +kernel

end AustrianLawLean.GehG.Zulagen
