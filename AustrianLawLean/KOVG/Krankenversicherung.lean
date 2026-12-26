import AustrianLawLean.KOVG.Frist
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Krankenversicherung der Kriegshinterbliebenen (§§ 68 bis 75 KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 68 (`NOR40210397`), § 69 (`NOR40035579`), § 70 (`NOR12094365`), § 71
(`NOR40035580`), § 72 (`NOR12113148`), § 73 (`NOR40210398`), § 74 (`NOR40210399`), § 75 (`NOR40210400`). Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 68, 73, 74 Abs 6 und 75 in der heutigen Fassung seit 1. 1. 2020 (§ 115 Abs 18), §§ 69 Abs 2, 71 Abs 2 zweiter Satz
und 74 Abs 5 erster Satz seit 1. 1. 2003 (§ 115 Abs 7). Die Funktionen mit Stichtag geben vor dem 1. 1. 2020 `none`;
`teilbetragHundertstelCent` und `teilbetragTermine` prüfen keinen. § 74 Abs 1 hat in
der Vergangenheit mehrmals gewechselt (§ 115 Abs 3, 8, 12); die früheren Sätze sind nicht gerechnet.

Zitate:
* **§ 71 Abs 1 KOVG:** „Die freiwillige Versicherung (§ 69) beginnt mit dem ersten Tage des Monates, der auf die Anmeldung
  des Beitrittes folgt.“
* **§ 74 Abs 1 KOVG:** „Die Pflichtversicherten (§ 68) haben einen Versicherungsbeitrag in Höhe von 3,9 vH des jeweiligen
  Betrages der gebührenden Hinterbliebenenrente zu entrichten.“
* **§ 74 Abs 3 KOVG:** „kommen für die Versicherung nur Waisen in Betracht, so gilt die jüngste Waise als
  Hauptversicherter.“

## Rechtsprechung

* **VwGH 81/09/0111** (ECLI:AT:VWGH:1982:1981090111.X01, zu § 74 Abs 5): »Zwischen der pflichtwidrigen Unterlassung der
  Anzeige und dem Schaden muss ein ursächlicher Zusammenhang bestehen.« Er fehlt, wenn die Änderung aus einer im Akt
  liegenden öffentlichen Urkunde ersichtlich ist.

Abfragen beim VwGH und OGH am 26. 12. 2026: `KOVG §74` (1 Treffer beim VwGH), `§68`, `§69` (je 0 beim OGH).

## Befunde

* **Ein einziger Beitrag je Haushalt bei Pflichtversicherten (`haushalt_ein_beitrag`).**
* **Die Beiträge der freiwilligen Versicherung stehen nur in den Anmerkungen des RIS (2020 bis 2026).**

**Annahmen:** (0) `andersVersichert` meint die Versicherung bei einem Träger der gesetzlichen Krankenversicherung (§ 70, § 71 Abs 2);
eine Krankenfürsorgeeinrichtung ist damit nicht geprüft.
(1) Der Beitrag von 3,9 vH wird nicht gerundet (§ 74 nennt keine Rundung; § 67 betrifft Leistungen, nicht
Beiträge); das Modell rechnet in Tausendsteln eines Cents. (2) Eingetragene Partner stehen Ehegatten gleich (§ 111 Abs 2);
die Personen der §§ 68 und 69 sind entsprechend zu lesen. (3) Bei einer Anzeige durch die Post ist `anzeige` der Tag der
Übergabe an den Zustelldienst (§ 33 Abs 3 AVG).

## Nicht modelliert

* § 69 Abs 2 (Antragstellung durch den Beschädigten), § 74 Abs 4 (Einbehaltung von der Rente, Nichtabsetzbarkeit), Abs 6
  (Meldung an die ÖGK), § 75 (Zuständigkeit und ASG-Verfahren).
* § 73 Abs 1 Satz 3 und 4 (Ausgleich und Weiterleitung), Abs 2 (Verweis auf § 30 Abs 3), Abs 3 (Pauschbeträge).
* Von § 54 (§ 74 Abs 5 Satz 2) die Dreijahresgrenze (Abs 1) und Aufrechnung, Stundung und Raten (Abs 2) samt den
  folgenden Absätzen.

@nicht-modelliert 10008166/p69/abs2: Antragstellung durch den Beschädigten.
@nicht-modelliert 10008166/p73/abs2: Sinngemäße Anwendung des § 30 Abs 3 (Verfahren zwischen Träger und Bund).
@nicht-modelliert 10008166/p74/abs4: Einbehaltung von der Rente und Nichtabsetzbarkeit.
@nicht-modelliert 10008166/p74/abs6: Meldepflicht des Bundesamts an die ÖGK.
@nicht-modelliert 10008166/p73/abs3: Verordnungsermächtigung zu Pauschbeträgen.
@nicht-modelliert 10008166/p72: Leistungsumfang: alle Leistungen des ASVG außer Kranken- und Wochengeld, ohne eigene Rechnung.
@nicht-modelliert 10008166/p75: Zuständigkeit und Verfahrensweg.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68 bis 75 KOVG, Krankenversicherung der Kriegshinterbliebenen | `kovg_gruppen`, `hauptversicherter_faelle`, `kovg_anzeige_faelle`
namespace AustrianLawLean.KOVG.Krankenversicherung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Der erste Tag, für den das Modell die Regeln dieses Abschnitts rechnet. -/
def stand : Datum := ⟨2020, 1, 1⟩

/-- Die Personen der §§ 68 und 69. -/
inductive Person where
  /-- § 68 Z 1: Witwe oder Witwer (§ 35 Abs 2, § 36). -/
  | witwe
  /-- § 68 Z 2: Waise (§ 39, § 40 Abs 1, § 41 Abs 1). -/
  | waise
  /-- § 68 Z 3: Elternteil (§ 44). -/
  | elternteil
  /-- § 69 Abs 1 Z 1: Kind oder Ehegatte eines Schwerbeschädigten, der für sie Familienzulage bezieht. -/
  | angehoeriger (familienzulageBezogen : Bool)
  /-- § 69 Abs 1 Z 2: nicht nur vorübergehend pflegende Person eines Zulagenempfängers (unentgeltlich, erhalten, bedürftig). -/
  | pflegeperson (nichtVoruebergehend unentgeltlich erhalten beduerftig : Bool)

/-- Die Art der Versicherung. -/
inductive Art where
  | pflicht
  | freiwillig
  | keine
  deriving DecidableEq, Repr

/-- §§ 68, 69 Abs 1 und 70 KOVG: Pflichtversichert, freiwillig beitrittsfähig oder ausgeschlossen. Wer auf Grund anderer
gesetzlicher Vorschriften bei einem Träger der gesetzlichen Krankenversicherung versichert ist (`andersVersichert`), ist ausgenommen
(§ 70). `none` vor dem 1. 1. 2020.
@key 10008166/p68/t1
@key 10008166/p68/z1
@key 10008166/p68/z2
@key 10008166/p68/z3
@key 10008166/p69/abs1
@key 10008166/p70 -/
def versicherung (stichtag : Datum) (p : Person) (andersVersichert : Bool) : Option Art :=
  if Datum.lt stichtag stand then none
  else if andersVersichert then some .keine
  else match p with
    | .witwe => some .pflicht
    | .waise => some .pflicht
    | .elternteil => some .pflicht
    | .angehoeriger fz => some (if fz then .freiwillig else .keine)
    | .pflegeperson a b c d => some (if a && b && c && d then .freiwillig else .keine)

/-- §§ 68 bis 70: je Gruppe ein Fall; eine andere Versicherung schließt aus. -/
theorem kovg_gruppen :
    versicherung ⟨2026, 1, 1⟩ .witwe false = some .pflicht ∧ versicherung ⟨2026, 1, 1⟩ .waise true = some .keine ∧
    versicherung ⟨2026, 1, 1⟩ (.angehoeriger true) false = some .freiwillig ∧
    versicherung ⟨2026, 1, 1⟩ (.angehoeriger false) false = some .keine ∧
    versicherung ⟨2026, 1, 1⟩ (.pflegeperson true true true true) false = some .freiwillig ∧
    versicherung ⟨2026, 1, 1⟩ (.pflegeperson true true true false) false = some .keine ∧
    versicherung ⟨2019, 12, 31⟩ .witwe false = none := by decide

/-! ## Beginn und Ende (§ 71) -/

/-- § 71 Abs 1 Satz 1 KOVG: Die Pflichtversicherung beginnt mit dem Tag des Anfalls der Hinterbliebenenrente.
@key 10008166/p71/abs1/satz1 -/
def beginnPflicht (anfall : Datum) : Option Datum := if Datum.lt anfall stand then none else some anfall

/-- § 71 Abs 1 Satz 2 KOVG: Die freiwillige Versicherung beginnt am Ersten des Monats nach der Anmeldung des Beitritts.
@key 10008166/p71/abs1/satz2 -/
def beginnFreiwillig (anmeldung : Datum) : Option Datum :=
  if Datum.lt anmeldung stand then none else some (Datum.plusMonate ⟨anmeldung.jahr, anmeldung.monat, 1⟩ 1)

/-- § 71 Abs 2 KOVG: Vorläufige Versicherung ab dem Ersten des Monats, in dem die Bescheinigung beantragt wurde, wenn der
Anspruch wahrscheinlich begründet ist (vorausgesetzt ist der Antrag auf die Hinterbliebenenversorgung); nicht, wenn schon auf Grund
anderer Vorschriften bei einem Träger der gesetzlichen Krankenversicherung (`andersVersichert`) oder auf
Grund des § 69 (`nach69Versichert`) versichert. `none` bei offener Wahrscheinlichkeit
oder vor dem 1. 1. 2020.
@key 10008166/p71/abs2 -/
def beginnVorlaeufig (antrag : Datum) (wahrscheinlich : Wertung) (andersVersichert nach69Versichert : Bool) :
    Option (Option Datum) :=
  if Datum.lt antrag stand then none
  else if andersVersichert || nach69Versichert then some none
  else match wahrscheinlich with
    | .ja => some (some ⟨antrag.jahr, antrag.monat, 1⟩)
    | .nein => some none
    | .offen => none

/-- § 71 Abs 3 KOVG: Die Versicherung endet mit dem Ablauf des Monats, in dem die Voraussetzungen weggefallen sind: der
letzte Tag dieses Monats.
@key 10008166/p71/abs3 -/
def ende (wegfall : Datum) : Option Datum :=
  if Datum.lt wegfall stand then none
  else some (Datum.vortag (Datum.plusMonate ⟨wegfall.jahr, wegfall.monat, 1⟩ 1))

/-- § 71: die Grenzen; der Jahreswechsel und ein Februar. -/
theorem beginn_ende_grenzen :
    beginnFreiwillig ⟨2026, 3, 31⟩ = some ⟨2026, 4, 1⟩ ∧ beginnFreiwillig ⟨2026, 3, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    beginnFreiwillig ⟨2026, 12, 15⟩ = some ⟨2027, 1, 1⟩ ∧
    beginnVorlaeufig ⟨2026, 3, 31⟩ .ja false false = some (some ⟨2026, 3, 1⟩) ∧
    beginnVorlaeufig ⟨2026, 3, 31⟩ .ja true false = some none ∧ beginnVorlaeufig ⟨2026, 3, 31⟩ .ja false true = some none ∧
    beginnVorlaeufig ⟨2026, 3, 31⟩ .offen false false = none ∧
    ende ⟨2028, 2, 1⟩ = some ⟨2028, 2, 29⟩ ∧ ende ⟨2027, 2, 28⟩ = some ⟨2027, 2, 28⟩ ∧
    ende ⟨2026, 12, 3⟩ = some ⟨2026, 12, 31⟩ ∧ beginnPflicht ⟨2026, 3, 15⟩ = some ⟨2026, 3, 15⟩ ∧
    ende ⟨2019, 12, 3⟩ = none := by decide +kernel

/-! ## Beiträge (§§ 73, 74) -/

/-- § 74 Abs 1 Satz 1 KOVG: der Beitrag der Pflichtversicherten: 3,9 vH der gebührenden Hinterbliebenenrente, in
Tausendsteln eines Cents (keine Rundung im Text). Gehören mehrere Versicherte einem gemeinsamen Haushalt an
(`mehrereImHaushalt`), leistet nur der Hauptversicherte (`hauptversicherter`, Abs 3); wer allein versichert lebt, zahlt selbst.
@key 10008166/p74/abs1 -/
def beitragPflichtTausendstelCent (stichtag : Datum) (renteCent : Nat) (mehrereImHaushalt hauptversicherter : Bool) : Option Nat :=
  if Datum.lt stichtag stand then none else some (if mehrereImHaushalt && !hauptversicherter then 0 else renteCent * 39)

/-- § 74 Abs 1 Satz 2: im gemeinsamen Haushalt zahlt nur die Hauptversicherte; wer allein lebt, zahlt selbst. -/
theorem haushalt_ein_beitrag :
    beitragPflichtTausendstelCent ⟨2026, 1, 1⟩ 100000 true true = some 3900000 ∧
    beitragPflichtTausendstelCent ⟨2026, 1, 1⟩ 100000 true false = some 0 ∧
    beitragPflichtTausendstelCent ⟨2026, 1, 1⟩ 100000 false false = some 3900000 ∧
    beitragPflichtTausendstelCent ⟨2019, 12, 31⟩ 100000 true true = none := by decide

/-- § 74 Abs 2 KOVG mit den Anmerkungen des RIS: Monatsbeitrag in Cent, den der Beschädigte in der freiwilligen
Versicherung für den Hauptversicherten (`haupt`) oder einen Zusatzversicherten entrichtet. 2020 bis 2026, sonst `none`.
@key 10008166/p74/abs2 -/
def beitragFreiwilligCent (stichtag : Datum) (haupt : Bool) : Option Nat :=
  let w : Option (Nat × Nat) := match stichtag.jahr with
    | 2020 => some (5160, 970) | 2021 => some (5340, 1000) | 2022 => some (5500, 1030)
    | 2023 => some (5820, 1090) | 2024 => some (6380, 1200) | 2025 => some (6670, 1260)
    | 2026 => some (6850, 1290) | _ => none
  w.map fun (h, z) => if haupt then h else z

/-- § 74 Abs 2: die Werte 2025 und 2026 und die Grenzen des Zeitraums. -/
theorem freiwillig_werte :
    beitragFreiwilligCent ⟨2026, 1, 1⟩ true = some 6850 ∧ beitragFreiwilligCent ⟨2026, 1, 1⟩ false = some 1290 ∧
    beitragFreiwilligCent ⟨2025, 6, 1⟩ true = some 6670 ∧ beitragFreiwilligCent ⟨2020, 1, 1⟩ false = some 970 ∧
    beitragFreiwilligCent ⟨2019, 12, 31⟩ true = none ∧ beitragFreiwilligCent ⟨2027, 1, 1⟩ true = none := by decide

/-- Ein Mitglied eines gemeinsamen Haushalts für § 74 Abs 3. `alterTage`: das Alter in Tagen. -/
structure Mitglied where
  renteCent : Nat
  alterTage : Nat
  waise : Bool
  deriving DecidableEq

/-- Die höchste Rente, bei Gleichstand der Älteste (§ 74 Abs 3 Satz 1 erster Halbsatz). -/
def besser (a b : Mitglied) : Mitglied :=
  if a.renteCent < b.renteCent then b
  else if b.renteCent < a.renteCent then a
  else if a.alterTage < b.alterTage then b else a

/-- § 74 Abs 3 KOVG: der Hauptversicherte eines gemeinsamen Haushalts: höchste Rente, bei gleicher Höhe der älteste;
kommen nur Waisen in Betracht, die jüngste, unabhängig von der Rentenhöhe.
`none` für die leere Liste und vor dem 1. 1. 2020.
@key 10008166/p74/abs3 -/
def hauptversicherter (stichtag : Datum) : List Mitglied → Option Mitglied
  | [] => none
  | m :: rest =>
    if Datum.lt stichtag stand then none
    else
      let alle := m :: rest
      if alle.all (·.waise) then some (rest.foldl (fun a b => if b.alterTage < a.alterTage then b else a) m)
      else some (rest.foldl besser m)

/-- § 74 Abs 3: höchste Rente vor Alter, bei Gleichstand der älteste; nur Waisen: die jüngste, auch bei höherer Rente der
älteren. -/
theorem hauptversicherter_faelle :
    hauptversicherter ⟨2026, 1, 1⟩ [⟨50000, 30000, false⟩, ⟨90000, 10000, true⟩] = some ⟨90000, 10000, true⟩ ∧
    hauptversicherter ⟨2026, 1, 1⟩ [⟨50000, 30000, false⟩, ⟨50000, 10000, true⟩] = some ⟨50000, 30000, false⟩ ∧
    hauptversicherter ⟨2026, 1, 1⟩ [⟨50000, 10000, true⟩, ⟨50000, 30000, false⟩] = some ⟨50000, 30000, false⟩ ∧
    hauptversicherter ⟨2026, 1, 1⟩ [⟨50000, 3000, true⟩, ⟨50000, 2000, true⟩] = some ⟨50000, 2000, true⟩ ∧
    hauptversicherter ⟨2026, 1, 1⟩ [⟨60000, 3000, true⟩, ⟨50000, 2000, true⟩] = some ⟨50000, 2000, true⟩ ∧
    hauptversicherter ⟨2026, 1, 1⟩ [] = none ∧
    hauptversicherter ⟨2019, 1, 1⟩ [⟨60000, 3000, false⟩] = none := by decide

/-- § 74 Abs 5 Satz 1 KOVG: Änderungen sind binnen zwei Wochen anzuzeigen. Ob das Ende auf einem freien Tag rückt, ist
offen. `none` vor dem 1. 1. 2020.
@key 10008166/p74/abs5/satz1 -/
def anzeigeRechtzeitig (aenderung anzeige : Datum) : Option Wertung :=
  if Datum.lt aenderung stand || Frist.beruehrt2020 aenderung (Datum.plusTage aenderung 14) then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aenderung 14) anzeige)

/-- § 74 Abs 5 Satz 2 KOVG: Schadenersatz für den aus der unterlassenen Anzeige entstandenen Schaden. `ursaechlich`: der
Schaden ist aus der Unterlassung entstanden (VwGH 81/09/0111: nicht, wenn die Änderung aus einer öffentlichen Urkunde im
Akt ersichtlich ist). Sinngemäß nach § 54 Abs 1 letzter Satz: kein Ersatz, wenn den Empfänger kein Verschulden trifft und
die Leistung in gutem Glauben empfangen wurde. Liefert, ob Ersatz dem Grunde nach geschuldet ist; zur Höhe siehe „Nicht
modelliert“. `none` vor dem 1. 1. 2020.
@key 10008166/p74/abs5/satz2 -/
def ersatzpflicht (stichtag : Datum) (unterlassen ursaechlich : Bool) (ohneVerschulden gutglaeubig : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag stand then none
  else some (Wertung.und (Wertung.ofBool (unterlassen && ursaechlich))
    (Wertung.nicht (Wertung.und ohneVerschulden gutglaeubig)))

/-- § 74 Abs 5: die Frist von 14 Tagen am Rand und der Ersatz. -/
theorem kovg_anzeige_faelle :
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = some .offen ∧
    ersatzpflicht ⟨2026, 1, 1⟩ true true .nein .ja = some .ja ∧
    ersatzpflicht ⟨2026, 1, 1⟩ true true .ja .ja = some .nein ∧
    ersatzpflicht ⟨2026, 1, 1⟩ true true .ja .offen = some .offen ∧
    ersatzpflicht ⟨2026, 1, 1⟩ true false .nein .nein = some .nein ∧
    ersatzpflicht ⟨2026, 1, 1⟩ false true .nein .nein = some .nein ∧
    ersatzpflicht ⟨2019, 12, 31⟩ true true .nein .nein = none := by decide +kernel

/-- § 73 Abs 1 Satz 2 KOVG: Vorschuss in zwei Teilbeträgen (bis 1. April und 1. Oktober) von je 40 vH des Aufwands des
zweitvorangegangenen Kalenderjahres, in Hundertsteln eines Cents (`aufwandCent * 40`).
@key 10008166/p73/abs1 -/
def teilbetragHundertstelCent (aufwandZweitVorjahrCent : Nat) : Nat := aufwandZweitVorjahrCent * 40

/-- § 73 Abs 1: Die Vorschüsse decken zusammen 80 vH; der Rest ist Gegenstand des Ausgleichs. -/
theorem vorschuss_achtzig :
    2 * teilbetragHundertstelCent 1000000 = 80 * 1000000 := by decide

/-- § 73 Abs 1 Satz 2: Die zwei Teilbeträge sind bis 1. April und 1. Oktober zu überweisen. -/
def teilbetragTermine (jahr : Nat) : List Datum := [⟨jahr, 4, 1⟩, ⟨jahr, 10, 1⟩]

/-- § 73 Abs 1: Termine. -/
theorem termine_zwei : teilbetragTermine 2026 = [⟨2026, 4, 1⟩, ⟨2026, 10, 1⟩] := by decide

/-! Grenztage und Randwerte -/
example : beitragPflichtTausendstelCent ⟨2020, 1, 1⟩ 100 false true = some 3900 := by decide +kernel

end AustrianLawLean.KOVG.Krankenversicherung
