import AustrianLawLean.SbgGVBG.Fahrtkosten
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Reisegebühren (§ 105)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
2. Jänner 2027; für das Gehalt V/2 die Verordnung 20001604 (siehe `SbgGVBG.Fahrtkosten.gehaltV2Cent`).

Fassung: § 105 (`LSB40031477`, seit 1. August 2026). Frühere Fassungen: `LSB40031475` (16. bis 31. Juli 2026), `LSB40029177`
(1. Jänner 2025 bis 15. Juli 2026) und `LSB40013229` (2012 bis 2024).

**Abs 2.** Dienstreise, wenn der Ort außerhalb des Gemeindegebiets liegt „und die Wegstrecke von der Dienststelle zu diesem Ort
mehr als 2 Kilometer beträgt.“
**Abs 4.** „Ab einer Bahnstrecke ab 150 km (einfache Strecke) sind über Verlangen der oder des Vertragsbediensteten die Kosten für
die 1. Wagenklasse zu vergüten.“
**Abs 4a.** „1. bei Weglängen bis acht Kilometer: 2 € je Wegstrecke; 2. bei Weglängen ab acht Kilometer: je Wegstrecke für die
ersten 50 Kilometer 0,26 € je Kilometer, für die weiteren 250 Kilometer 0,13 € je Kilometer und für jeden weiteren Kilometer
0,07 €. Insgesamt darf der Beförderungszuschuss je Wegstrecke 69,30 € nicht übersteigen. Darüber hinaus darf die Summe der
Beförderungszuschüsse pro Kalenderjahr höchstens 1.400 € betragen; im Fall der Gewährung eines Jobtickets gemäß § 103 Abs 3
verringert sich dieser Betrag um die Höhe der gewährten Zuschüsse.“
**Abs 5.** Eigenes Kraftfahrzeug oder Fahrrad „nur dann, wenn die Benützung der öffentlichen Verkehrsmittel nicht zumutbar oder
nicht zweckmäßig ist und das Vorliegen dieser Voraussetzung von der bzw dem Vorgesetzten vor Antritt der Dienstreise
nachweislich bestätigt worden ist. Bei Benützung eines unentgeltlich zur Verfügung gestellten Dienstfahrzeuges gebührt keine
Reisekostenvergütung.“
**Abs 6** (seit 1. August 2026). „für Fahrräder“ 0,15 € je Fahrkilometer, „für Motorfahrräder und Motorräder“ 0,25 €,
‚für Personen- und Kombinationsfahrzeuge‘ 0,50 €, je dienstlich mitbeförderter Person 0,15 €.
**Abs 7.** „ab einer durchgehenden Ausbleibezeit von mehr als fünf Stunden 0,5 %, von mehr als sieben Stunden 0,7 %, von mehr als
neun Stunden 0,9 % und von mehr als elf Stunden 1,2 % des Gehaltes“ V/2; je unentgeltlichem Mittags- oder Abendessen um 50 %
zu kürzen; bei Ausbildungskursen mit inkludierter Verpflegung keine Vergütung.
**Abs 8.** Ohne Vereinbarung eine pauschale Nächtigungsgebühr „in der Höhe von 0,7 % des Gehaltes“ V/2.
**Abs 11.** Antrag „bei sonstigem Anspruchsverlust schriftlich bis spätestens zum Ende jenes Kalendermonates zu stellen, der der
Beendigung der Dienstreise (Dienstzuteilung, Dienstzuweisung) folgt.“ Der Bürgermeister kann die Frist verlängern.

## Geltungsbeginn

§ 105 in der Fassung LGBl Nr 114/2011 gilt seit dem 1. Jänner 2012 und nur für Reisen, die danach beendet werden
(§ 130 Abs 4 Z 2 und Abs 5). Das Modell beginnt mit 2012; `stichtag` ist der Tag der Reise. Abs 6:
seit 1. Jänner 2025 die Sätze der Novelle LGBl Nr 15/2025 (rückwirkend, § 130 Abs 28), seit 1. August 2026 die der Novelle
LGBl Nr 66/2026 (§ 130 Abs 33, Abs 5 und 6). Der Beförderungszuschuss (Abs 4a) steht in den Fassungen ab dem 16. Juli 2026.

**Frühjahr 2020:** Die Frist des Abs 11 ist eine Anspruchsfrist des Dienstrechts, keine Frist eines Verfahrens; die
Unterbrechungen der COVID-19-Gesetze sind nicht eingearbeitet.

## Lesarten

* **Weglänge genau 8 km:** „bis acht Kilometer“ (2 €) und „ab acht Kilometer“ (0,26 € je km, also 2,08 €) erfassen beide genau
  8 km (`acht_km_doppelt`); dort `none`.
* **Zählung je km:** Nur ganze Kilometer über 8 km werden gerechnet, eine Rundungsregel fehlt.
* **Reisezulage:** eine Zulage je durchgehender Ausbleibezeit; über 24 Stunden sagt das Gesetz nichts (`none`).
* **Frist Abs 11:** Ob sie sich verschiebt, wenn der Monat an einem freien Tag endet, regelt das Gesetz nicht; dazwischen `offen`.
* **Verordnung nach Abs 6 Schlussteil:** Die Titelsuche im RIS fand am 2. Jänner 2027 keine; die Sätze sind die des Gesetzes.

## Rechtsprechung

Suche am 2. Jänner 2027: ‚Gem-VBG‘ ergibt bei den Rechtssätzen der ordentlichen Gerichte neun Treffer, bei VwGH, LVwG und
VfGH keinen; ‚Gemeinde-Vertragsbedienstetengesetz Salzburg‘ ergibt nirgends einen. Soweit die neun eine Bestimmung des
Gesetzes nennen, ist es § 120 Abs 9; zu § 105 ist keine Entscheidung gefunden.

## Befunde

* Bei genau 8 km sagt Abs 4a zwei Beträge: 2 € und 2,08 €.
* Seit dem 1. August 2026 ist der Kilometersatz für Motorräder halbiert (0,25 € statt 0,50 €), und anders als in den Fassungen seit
  2012 gibt es einen für Fahrräder (0,15 €).
* Die Deckelung von 69,30 € je Wegstrecke greift ab 640 km (`deckel_ab_640`).

## Nicht modelliert

* Ausgangs- und Endpunkt der Reise (Abs 3), die tatsächlichen Fahrpreise (Abs 4), Vereinbarungen nach Abs 7 Satz 2 und Abs 9,
  die Nächtigungsauslagen bei Vereinbarung (Abs 8), Glaubhaftmachung (Abs 4a), die Reisen im Gemeindegebiet.
-/

-- Modultabelle: § 105 Gem-VBG (Salzburg): Dienstreise, Beförderungszuschuss, Kilometergeld, Verpflegung, Antragsfrist | `acht_km_doppelt`, `deckel_ab_640`

namespace AustrianLawLean.SbgGVBG.Reisegebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgGVBG.Fahrtkosten

/-- Beginn der gerechneten Fassungen. -/
def beginn : Datum := ⟨2012, 1, 1⟩

/-- § 105 Abs 2: Liegt eine Dienstreise vor? `ausserhalbGemeinde`: der Ort liegt außerhalb des Gemeindegebiets; `meter`: Strecke
von der Dienststelle.
@nicht-modelliert 20000153/p105/abs1: Grundsatz des Anspruchs; ausgeführt in Abs 2 bis 11
@key 20000153/p105/abs2
@nicht-modelliert 20000153/p105/abs3: Ausgangs- und Endpunkt der Reise nach dem Dienstauftrag; Wegstrecken sind Eingaben
@nicht-modelliert 20000153/p105/abs9: abweichende Vereinbarung im Einzelfall; das Modell nimmt an, dass keine besteht -/
def dienstreise (ausserhalbGemeinde : Bool) (meter : Nat) : Bool := ausserhalbGemeinde && decide (2000 < meter)

example : dienstreise true 2000 = false := by decide
example : dienstreise true 2001 = true := by decide
example : dienstreise false 50000 = false := by decide

/-- § 105 Abs 4: Wagenklasse, deren Kosten vergütet werden. `verlangt`: auf Verlangen der oder des Bediensteten.
@key 20000153/p105/abs4 -/
def wagenklasse (meterBahn : Nat) (verlangt : Bool) : Nat :=
  if verlangt && decide (150000 ≤ meterBahn) then 1 else 2

example : wagenklasse 150000 true = 1 := by decide
example : wagenklasse 149999 true = 2 := by decide
example : wagenklasse 400000 false = 2 := by decide

/-- § 105 Abs 4a Z 1 und 2: Beförderungszuschuss je Wegstrecke vor dem Deckel, in Cent; ganze Kilometer. `km = 8`: beide Ziffern
(siehe `acht_km_doppelt`), `none`. -/
def jeStreckeRoh (meter : Nat) : Option Nat :=
  if meter < 8000 then some 200
  else if meter % 1000 ≠ 0 ∨ meter = 8000 then none
  else
    let km := meter / 1000
    some <| if km ≤ 50 then 26 * km else if km ≤ 300 then 1300 + 13 * (km - 50) else 4550 + 7 * (km - 300)

example : jeStreckeRoh 500 = some 200 := by decide
example : jeStreckeRoh 7999 = some 200 := by decide
example : jeStreckeRoh 8000 = none := by decide
example : jeStreckeRoh 9000 = some 234 := by decide
example : jeStreckeRoh 8500 = none := by decide
example : jeStreckeRoh 50000 = some 1300 := by decide
example : jeStreckeRoh 51000 = some 1313 := by decide
example : jeStreckeRoh 300000 = some 4550 := by decide
example : jeStreckeRoh 301000 = some 4557 := by decide

/-- Die beiden Ziffern widersprechen sich bei genau 8 km: 2 € nach Z 1, 2,08 € nach Z 2. -/
theorem acht_km_doppelt : jeStreckeRoh 8000 = none ∧ (200 : Nat) ≠ 26 * 8 := by decide

/-- § 105 Abs 4a: Zuschuss je Wegstrecke in Cent, höchstens 69,30 €. `none` vor dem 16. Juli 2026 und bei nicht gerechneter Länge.
@key 20000153/p105/abs4a -/
def jeStreckeCent (stichtag : Datum) (meter : Nat) : Option Nat :=
  if Datum.lt stichtag reform then none else (jeStreckeRoh meter).map (min 6930)

example : jeStreckeCent ⟨2027, 1, 2⟩ 30000 = some 780 := by decide +kernel
example : jeStreckeCent ⟨2027, 1, 2⟩ 1000000 = some 6930 := by decide +kernel
example : jeStreckeCent ⟨2026, 7, 15⟩ 30000 = none := by decide +kernel
example : jeStreckeCent reform 30000 = some 780 := by decide +kernel

/-- Der Deckel von 69,30 € wird bei 640 km erreicht und bei 639 km noch nicht. -/
theorem deckel_ab_640 :
    jeStreckeRoh 640000 = some 6930 ∧ jeStreckeRoh 639000 = some 6923 ∧ jeStreckeRoh 641000 = some 6937 := by decide

/-- Der Zuschuss je Wegstrecke übersteigt 69,30 € für keine Länge. -/
theorem nie_ueber_deckel (stichtag : Datum) (meter cent : Nat) (h : jeStreckeCent stichtag meter = some cent) : cent ≤ 6930 := by
  unfold jeStreckeCent at h
  split at h
  · cases h
  · cases hr : jeStreckeRoh meter with
    | none => simp [hr] at h
    | some x => simp [hr] at h; omega

example : (6930 : Nat) ≤ 6930 := nie_ueber_deckel ⟨2027, 1, 2⟩ 900000 6930 (by decide +kernel)

/-- Abs 4a Satz nach der Aufzählung: noch verfügbarer Jahresbetrag in Cent. `jobticketCent`: im Kalenderjahr gewährte
Jobticket-Zuschüsse; `bisherCent`: in diesem Jahr schon gezahlte Beförderungszuschüsse. -/
def jahresRestCent (jobticketCent bisherCent : Nat) : Nat := 140000 - jobticketCent - bisherCent

example : jahresRestCent 0 0 = 140000 := by decide
example : jahresRestCent 40000 30000 = 70000 := by decide
example : jahresRestCent 200000 0 = 0 := by decide

/-- Auszahlung eines Zuschusses je Wegstrecke nach Deckel und Jahresrest. -/
def zuschussCent (stichtag : Datum) (meter jobticketCent bisherCent : Nat) : Option Nat :=
  (jeStreckeCent stichtag meter).map (min (jahresRestCent jobticketCent bisherCent))

example : zuschussCent ⟨2027, 1, 2⟩ 100000 0 0 = some 1950 := by decide +kernel
example : zuschussCent ⟨2027, 1, 2⟩ 100000 0 139000 = some 1000 := by decide +kernel
example : zuschussCent ⟨2027, 1, 2⟩ 100000 100000 40000 = some 0 := by decide +kernel

/-- Art des eigenen Fahrzeugs. -/
inductive Fahrzeug where
  /-- Fahrrad (§ 2 Abs 1 Z 22 lit a und b StVO). -/
  | fahrrad
  /-- Motorfahrrad oder Motorrad mit `hubraum` cm³. -/
  | motorrad (hubraum : Nat)
  /-- Personen- oder Kombinationskraftwagen. -/
  | pkw
  deriving DecidableEq, Repr

/-- § 105 Abs 6: Entschädigung je Fahrkilometer in Cent; `0`: für dieses Fahrzeug keine. `none` vor 2012.
@key 20000153/p105/abs6 -/
def kmSatzCent (stichtag : Datum) (f : Fahrzeug) : Option Nat :=
  if Datum.lt stichtag beginn then none
  else some <|
    if Datum.lt stichtag ⟨2025, 1, 1⟩ then
      match f with
      | .fahrrad => 0
      | .motorrad h => if h ≤ 250 then 14 else 24
      | .pkw => 42
    else if Datum.lt stichtag ⟨2026, 8, 1⟩ then
      match f with
      | .fahrrad => 0
      | _ => 50
    else
      match f with
      | .fahrrad => 15
      | .motorrad _ => 25
      | .pkw => 50

/-- Abs 6: Zuschlag je dienstlich notwendig mitbeförderter Person in Cent je km. -/
def mitfahrerSatzCent (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag beginn then none else some (if Datum.lt stichtag ⟨2025, 1, 1⟩ then 5 else 15)

example : kmSatzCent ⟨2027, 1, 2⟩ .pkw = some 50 := by decide +kernel
example : kmSatzCent ⟨2027, 1, 2⟩ (.motorrad 600) = some 25 := by decide +kernel
example : kmSatzCent ⟨2027, 1, 2⟩ .fahrrad = some 15 := by decide +kernel
example : kmSatzCent ⟨2026, 7, 31⟩ (.motorrad 600) = some 50 := by decide +kernel
example : kmSatzCent ⟨2026, 8, 1⟩ (.motorrad 600) = some 25 := by decide +kernel
example : kmSatzCent ⟨2026, 7, 31⟩ .fahrrad = some 0 := by decide +kernel
example : kmSatzCent ⟨2025, 1, 1⟩ .pkw = some 50 := by decide +kernel
example : kmSatzCent ⟨2024, 12, 31⟩ .pkw = some 42 := by decide +kernel
example : kmSatzCent ⟨2024, 12, 31⟩ (.motorrad 250) = some 14 := by decide +kernel
example : kmSatzCent ⟨2024, 12, 31⟩ (.motorrad 251) = some 24 := by decide +kernel
example : kmSatzCent ⟨2011, 12, 31⟩ .pkw = none := by decide +kernel
example : mitfahrerSatzCent ⟨2027, 1, 2⟩ = some 15 := by decide +kernel
example : mitfahrerSatzCent ⟨2024, 12, 31⟩ = some 5 := by decide +kernel
example : mitfahrerSatzCent ⟨2011, 12, 31⟩ = none := by decide +kernel

/-- § 105 Abs 5: Gebührt die besondere Entschädigung? `oeffisNichtGeeignet`: die Benützung öffentlicher Verkehrsmittel ist nicht
zumutbar oder nicht zweckmäßig (Wertung); `vorAntrittBestaetigt`: der Vorgesetzte hat das vor Reiseantritt nachweislich bestätigt;
`dienstfahrzeugGratis`: die Reise erfolgt mit einem unentgeltlich gestellten Dienstfahrzeug.
@key 20000153/p105/abs5 -/
def eigenesFahrzeug (oeffisNichtGeeignet : Wertung := .offen) (vorAntrittBestaetigt dienstfahrzeugGratis : Bool) : Wertung :=
  if dienstfahrzeugGratis || !vorAntrittBestaetigt then .nein else oeffisNichtGeeignet

example : eigenesFahrzeug .ja true false = .ja := by decide
example : eigenesFahrzeug .ja false false = .nein := by decide
example : eigenesFahrzeug .ja true true = .nein := by decide
example : eigenesFahrzeug .nein true false = .nein := by decide

/-- Ohne Bestätigung vor Antritt gibt es keine Entschädigung, wie auch immer die Wertung ausfällt. -/
theorem ohne_bestaetigung_nie (w : Wertung) (d : Bool) : eigenesFahrzeug w false d = .nein := by
  cases d <;> rfl

example : eigenesFahrzeug .ja false false = .nein := ohne_bestaetigung_nie _ _

/-- Abs 5 und 6: Entschädigung in Cent für `km` Fahrkilometer mit `mitfahrer` dienstlich nötigen Personen, wenn sie gebührt.
`none`: nicht gebührend, offen oder vor 2012. Mitfahrer zählen seit 2025 nur im Personen- oder Kombinationskraftwagen,
davor bei jedem Kraftfahrzeug. -/
def kilometergeldCent (stichtag : Datum) (f : Fahrzeug) (km mitfahrer : Nat) (gebuehrt : Wertung) : Option Nat :=
  match gebuehrt, kmSatzCent stichtag f, mitfahrerSatzCent stichtag with
  | .ja, some s, some m => some (km * s +
      (if f = .pkw ∨ (Datum.lt stichtag ⟨2025, 1, 1⟩ = true ∧ f ≠ .fahrrad) then km * mitfahrer * m else 0))
  | _, _, _ => none

example : kilometergeldCent ⟨2027, 1, 2⟩ .pkw 100 2 .ja = some 8000 := by decide +kernel
example : kilometergeldCent ⟨2027, 1, 2⟩ (.motorrad 125) 100 2 .ja = some 2500 := by decide +kernel
example : kilometergeldCent ⟨2024, 12, 31⟩ (.motorrad 600) 100 1 .ja = some 2900 := by decide +kernel
example : kilometergeldCent ⟨2025, 1, 1⟩ (.motorrad 600) 100 1 .ja = some 5000 := by decide +kernel
example : kilometergeldCent ⟨2027, 1, 2⟩ .pkw 100 0 .offen = none := by decide +kernel
example : kilometergeldCent ⟨2027, 1, 2⟩ .pkw 100 0 .nein = none := by decide +kernel

/-- § 105 Abs 7: Satz der Reisezulage für die Verpflegung in Promille des Gehalts V/2 nach der durchgehenden Ausbleibezeit in
Minuten. `none` über 24 Stunden.
@key 20000153/p105/abs7/satz1
@nicht-modelliert 20000153/p105/abs7/satz2: vereinbarte tatsächliche Verpflegskosten; das Modell nimmt keine Vereinbarung an -/
def verpflegungPromille (minuten : Nat) : Option Nat :=
  if 1440 < minuten then none
  else some <|
    if 660 < minuten then 12 else if 540 < minuten then 9 else if 420 < minuten then 7 else if 300 < minuten then 5 else 0

example : verpflegungPromille 300 = some 0 := by decide
example : verpflegungPromille 301 = some 5 := by decide
example : verpflegungPromille 420 = some 5 := by decide
example : verpflegungPromille 421 = some 7 := by decide
example : verpflegungPromille 540 = some 7 := by decide
example : verpflegungPromille 541 = some 9 := by decide
example : verpflegungPromille 660 = some 9 := by decide
example : verpflegungPromille 661 = some 12 := by decide
example : verpflegungPromille 1440 = some 12 := by decide
example : verpflegungPromille 1441 = none := by decide

/-- Abs 7 Satz 3 und 4: Kürzung um 50 % je unentgeltlichem Mittags- oder Abendessen; `kursMitVerpflegung`: Ausbildungskurs mit
inkludierter Verpflegung, dann nichts. `gratisEssen` höchstens 2, sonst `none`.
@key 20000153/p105/abs7/satz3-4 -/
def verpflegungCent (stichtag : Datum) (minuten gratisEssen : Nat) (kursMitVerpflegung : Bool) : Option Rat :=
  if 2 < gratisEssen then none
  else match verpflegungPromille minuten, gehaltV2Cent stichtag with
    | some p, some g =>
      some (if kursMitVerpflegung then 0 else (p * g * (2 - gratisEssen) : Nat) / (2000 : Rat))
    | _, _ => none

example : verpflegungCent ⟨2027, 1, 2⟩ 700 0 false = some (429744 / 100) := by decide +kernel
example : verpflegungCent ⟨2027, 1, 2⟩ 700 1 false = some (214872 / 100) := by decide +kernel
example : verpflegungCent ⟨2027, 1, 2⟩ 700 2 false = some 0 := by decide +kernel
example : verpflegungCent ⟨2027, 1, 2⟩ 700 3 false = none := by decide +kernel
example : verpflegungCent ⟨2027, 1, 2⟩ 700 0 true = some 0 := by decide +kernel
example : verpflegungCent ⟨2027, 1, 2⟩ 300 0 false = some 0 := by decide +kernel
example : verpflegungCent ⟨2025, 1, 2⟩ 700 0 false = none := by decide +kernel

/-- § 105 Abs 8 Satz 3: pauschale Nächtigungsgebühr je Nacht ohne Vereinbarung in Cent (ungerundet).
@key 20000153/p105/abs8/satz3
@nicht-modelliert 20000153/p105/abs8/satz1-2: Vereinbarung und Ersatz der nachgewiesenen Auslagen, kein Betrag im Gesetz -/
def naechtigungPauschalCent (stichtag : Datum) (vereinbarung : Bool) : Option Rat :=
  if vereinbarung then none else (gehaltV2Cent stichtag).map (fun g => (7 * g : Rat) / 1000)

example : naechtigungPauschalCent ⟨2027, 1, 2⟩ false = some (250684 / 100) := by decide +kernel
example : naechtigungPauschalCent ⟨2027, 1, 2⟩ true = none := by decide +kernel

/-- Was einer Person bei einer Dienstzuteilung oder Dienstzuweisung außerhalb der Gemeinde mindestens gebührt (Abs 10). -/
inductive Mindestanspruch where
  /-- Vergütung nach Abs 4 und 4a. -/
  | oeffentlich
  /-- Vergütung nach Abs 5 und 6. -/
  | eigenesFahrzeug
  /-- Die Vereinbarung geht vor. -/
  | vereinbart
  deriving DecidableEq, Repr

/-- § 105 Abs 10 (vor dem 16. Juli 2026 ohne Abs 4a). `oeffisZumutbar`: Wertung; `none`: offen.
@key 20000153/p105/abs10 -/
def zuteilung (vereinbarung : Bool) (oeffisZumutbar : Wertung) : Option Mindestanspruch :=
  if vereinbarung then some .vereinbart
  else match oeffisZumutbar with
    | .ja => some .oeffentlich
    | .nein => some .eigenesFahrzeug
    | .offen => none

example : zuteilung false .ja = some .oeffentlich := by decide
example : zuteilung false .nein = some .eigenesFahrzeug := by decide
example : zuteilung false .offen = none := by decide
example : zuteilung true .offen = some .vereinbart := by decide

/-- Letzter Tag des Kalendermonats, der auf das Ende der Reise folgt. -/
def folgemonatsEnde (ende : Datum) : Datum :=
  let n := Datum.plusMonate ⟨ende.jahr, ende.monat, 1⟩ 1
  ⟨n.jahr, n.monat, Datum.tageImMonat n.jahr n.monat⟩

example : folgemonatsEnde ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ := by decide +kernel
example : folgemonatsEnde ⟨2028, 1, 15⟩ = ⟨2028, 2, 29⟩ := by decide +kernel
example : folgemonatsEnde ⟨2027, 12, 1⟩ = ⟨2028, 1, 31⟩ := by decide +kernel

/-- § 105 Abs 11: Ist der Antrag am Tag `antrag` rechtzeitig? `ja` bis zum Monatsende, `nein` nach dem nächsten Werktag danach, dazwischen
`offen` (Verschiebung nicht geregelt). `verlaengertBis`: Verlängerung durch den Bürgermeister; `none` vor 2012.
@key 20000153/p105/abs11 -/
def antragRechtzeitig (ende antrag : Datum) (verlaengertBis : Option Datum)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Option Wertung :=
  if Datum.lt ende beginn then none
  else
    let letzter := folgemonatsEnde ende
    let letzter := match verlaengertBis with
      | some v => if Datum.lt letzter v then v else letzter
      | none => letzter
    some <| if Datum.le antrag letzter then .ja
      else if Datum.toTag antrag ≤ (Fristende.Regel.zivilrecht.ende k (Datum.toTag letzter)).spaet then .offen else .nein

example : antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 30⟩ none = some .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 5, 3⟩ none = some .nein := by decide +kernel
/- 31. Jänner 2027 ist ein Sonntag: der Montag, 1. Februar, bleibt offen, der Dienstag ist zu spät. -/
example : antragRechtzeitig ⟨2026, 12, 15⟩ ⟨2027, 2, 1⟩ none = some .offen := by decide +kernel
example : antragRechtzeitig ⟨2026, 12, 15⟩ ⟨2027, 2, 2⟩ none = some .nein := by decide +kernel
example : antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 6, 30⟩) = some .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 30⟩ (some ⟨2027, 4, 1⟩) = some .ja := by decide +kernel
example : antragRechtzeitig ⟨2011, 12, 31⟩ ⟨2012, 1, 1⟩ none = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Reisegebuehren
