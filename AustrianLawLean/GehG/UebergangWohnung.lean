import AustrianLawLean.GehG.Hilfeleistungen
import AustrianLawLean.GehG.Ausland

/-!
# Bundesbeamte: Übergangsrecht zu Dienst- und Naturalwohnungen, auch im Ausland (§§ 112c bis 112h GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 112c (`NOR12117422`), § 112d (`NOR12114599`), § 112e (`NOR40060392`), § 112f (`NOR40274341`), § 112h (`NOR40274342`).

Personenkreis: Beamtinnen und Beamte des Bundes (bei §§ 112c, 112f, 112h auch im Ruhestand und Hinterbliebene), nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.
§ 112g gibt es im Gesetz nicht.

Zitate:
* **§ 112c Abs 1 GehG:** „Grundvergütungen, die vor dem 1. Jänner 1987 für Dienst- oder Naturalwohnungen mit rechtskräftigem Bescheid festgelegt worden sind, bleiben für Beamte des Dienststandes unverändert.“
* **§ 112e Abs 3 GehG:** Die Wohnnutzfläche „wird für den Beamten mit 60 m 2 bestimmt und erhöht sich für den in der Wohnung mitwohnenden Ehegatten des Beamten um 21 m 2 sowie für jedes in der Wohnung mitwohnende Kind des Beamten um 12 m 2“. Nach § 5 gilt das sinngemäß für eingetragene Partnerinnen und Partner (`GehG.Grundsaetze.partnerschaftSinngemaess`).
* **§ 112e Abs 8 GehG:** „Dieser Eigenanteil ist mit 40% des Entgeltes für einen Hausangestellten in Österreich und unter Anwendung des § 21b zu bemessen.“

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Bloße Wortlautfragen:**
* § 112e Abs 8 verlangt die „Anwendung des § 21b“. Gerechnet ist der Kaufkrafthundertsatz als Zuschlag auf die 40 %, ohne festgesetzten Satz bleibt es bei 40 % (`eigenanteilHausangestellte`).
* § 112e Abs 6 und 7 sagen nichts für den Fall, dass Grundvergütung und Pauschbeträge die Leistungen nach § 21 übersteigen; das Modell gibt dann keinen Betrag aus.

## Annahmen

* Beträge in Cent je Monat, Flächen in Quadratmetern. Mietzinse, Marktwert und Einkommen sind Eingaben.

## Nicht modelliert

* Die Wertsicherung selbst (§ 24a, siehe `GehG.Hilfeleistungen`) und die Betriebskosten-Pauschbeträge nach § 24b Abs 5 (Höhe als Eingabe).

@nicht-modelliert 10008163/p112e/abs5/satz2: Vorleistung und Abrechnung nach § 24c

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`. Alle gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 112c bis 112h GehG (Übergang Dienst- und Naturalwohnungen, Auslandsdienstwohnung) | `gehg_uebergang_flaeche_waechst`, `gehg_uebergang_eigenanteil_ohne_satz`

namespace AustrianLawLean.GehG.UebergangWohnung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open GehG.Hilfeleistungen (Wohnart)

/-! ## Grundvergütung aus der Zeit vor 1987 (§ 112c) -/

/-- § 112c Abs 1: Bleibt die Grundvergütung unverändert? Vor dem 1. Jänner 1987 rechtskräftig festgelegt und Beamtin oder Beamter im Dienststand; für andere sagt der
    Absatz nichts. @key 10008163/p112c/abs1 -/
def bleibtUnveraendert (bescheidVor1987 imDienststand : Bool) : Wertung := if bescheidVor1987 && imDienststand then .ja else .offen

example : bleibtUnveraendert true true = .ja ∧ bleibtUnveraendert true false = .offen ∧ bleibtUnveraendert false true = .offen := by decide

/-- § 112c Abs 2: Der Tag, dessen Bemessungsgrundlagen gelten, wenn die Wohnung vor 1987 überlassen wurde und bis zum 1. Jänner 1987 kein rechtskräftiger Bescheid
    erging. `none`: der Absatz greift nicht. @key 10008163/p112c/abs2 -/
def bemessungsTag (ueberlassen : Datum) (bescheidBis1987 : Bool) : Option Datum :=
  if Datum.lt ueberlassen ⟨1987, 1, 1⟩ && !bescheidBis1987 then some ueberlassen else none

example : bemessungsTag ⟨1986, 12, 31⟩ false = some ⟨1986, 12, 31⟩ ∧ bemessungsTag ⟨1987, 1, 1⟩ false = none ∧ bemessungsTag ⟨1980, 5, 5⟩ true = none := by decide +kernel

/-- Wertsicherung, für die die alte Grundvergütung die Basis bildet. -/
inductive Wertsicherung where
  | abs4 | abs4und4a | abs5und6
  deriving DecidableEq, Repr

/-- § 112c Abs 3: Für welche Wertsicherung ist die nach Abs 1 oder 2 ermittelte Grundvergütung am Tag `tag` die Basis? `none` vor dem Stichtag.
    @key 10008163/p112c/abs3/satz1 @key 10008163/p112c/abs3/z1 @key 10008163/p112c/abs3/z2 @key 10008163/p112c/abs3/z3 @key 10008163/p112c/abs3/s1 -/
def wertsicherung (tag : Datum) : Option Wertsicherung :=
  if Datum.lt tag ⟨1987, 1, 1⟩ then none
  else if Datum.le tag ⟨1998, 3, 31⟩ then some .abs4
  else if Datum.le tag ⟨1998, 6, 30⟩ then some .abs4und4a
  else some .abs5und6

example : wertsicherung ⟨1986, 12, 31⟩ = none ∧ wertsicherung ⟨1987, 1, 1⟩ = some .abs4 ∧ wertsicherung ⟨1998, 3, 31⟩ = some .abs4 ∧
    wertsicherung ⟨1998, 4, 1⟩ = some .abs4und4a ∧ wertsicherung ⟨1998, 6, 30⟩ = some .abs4und4a ∧ wertsicherung ⟨1998, 7, 1⟩ = some .abs5und6 ∧
    wertsicherung ⟨2027, 1, 1⟩ = some .abs5und6 := by decide +kernel

/-- § 112c Abs 4: Ab wann ist neu zu bemessen, wenn Abs 1 oder 2 anzuwenden war, die Person aus dem Dienststand ausscheidet (oder stirbt) und die Benützung
    ihr oder den Hinterbliebenen gestattet wird? Ab dem folgenden Monatsersten (`GehG.Hilfeleistungen.neubemessungAb`). `none`: der Absatz greift nicht.
    @key 10008163/p112c/abs4 -/
def neubemessungAbs4 (abs1Oder2Anwendbar gestattet : Bool) (ausscheidenOderTod : Datum) : Option Datum :=
  if abs1Oder2Anwendbar && gestattet then some (GehG.Hilfeleistungen.neubemessungAb ausscheidenOderTod) else none

example : neubemessungAbs4 true true ⟨2027, 3, 31⟩ = some ⟨2027, 4, 1⟩ ∧ neubemessungAbs4 true true ⟨2027, 4, 1⟩ = some ⟨2027, 5, 1⟩ ∧
    neubemessungAbs4 false true ⟨2027, 3, 31⟩ = none ∧ neubemessungAbs4 true false ⟨2027, 3, 31⟩ = none := by decide

/-! ## Militärische Rücksichten (§ 112d) -/

/-- § 112d: Bemessungsgrundlage bei einer vom Bund gemieteten Wohnung: Solange militärische Rücksichten es erfordern, der gemittelte Wert statt des regulären.
    `none`: offen, ob sie es erfordern. Nicht vom Bund gemietet: der reguläre Wert. @key 10008163/p112d -/
def bemessungsgrundlageMiete (vomBundGemietet : Bool) (militaerisch : Wertung) (gemittelt regulaer : Nat) : Option Nat :=
  if !vomBundGemietet then some regulaer
  else match militaerisch with
    | .ja => some gemittelt
    | .nein => some regulaer
    | .offen => none

example : bemessungsgrundlageMiete true .ja 70000 90000 = some 70000 ∧ bemessungsgrundlageMiete true .nein 70000 90000 = some 90000 ∧
    bemessungsgrundlageMiete true .offen 70000 90000 = none ∧ bemessungsgrundlageMiete false .ja 70000 90000 = some 90000 := by decide

/-! ## Dienstwohnung im Ausland (§ 112e) -/

/-- § 112e Abs 1 und 3: Wohnnutzfläche in m², die der Bemessung zugrunde liegt: 60, plus 21 für die mitwohnende Ehegattin, den mitwohnenden Ehegatten oder die
    eingetragene Partnerin oder den Partner (§ 5), plus 12 je mitwohnendem Kind. Gilt, wenn während einer Verwendung nach § 21 eine Dienst- oder Naturalwohnung im Ausland
    zugewiesen ist. @key 10008163/p112e/abs1 @key 10008163/p112e/abs3 -/
def wohnnutzflaeche (partnerMitwohnt : Bool) (kinderMitwohnend : Nat) : Nat := 60 + (if partnerMitwohnt then 21 else 0) + 12 * kinderMitwohnend

example : wohnnutzflaeche false 0 = 60 ∧ wohnnutzflaeche true 0 = 81 ∧ wohnnutzflaeche false 2 = 84 ∧ wohnnutzflaeche true 1 = 93 := by decide

/-- Befund: Jedes mitwohnende Kind erhöht die Fläche um 12 m². -/
theorem gehg_uebergang_flaeche_waechst (p : Bool) (k : Nat) : wohnnutzflaeche p (k + 1) = wohnnutzflaeche p k + 12 := by
  unfold wohnnutzflaeche
  omega

/-- § 112e Abs 2 und § 24a Abs 3: Grundvergütung im Dienststand für die Auslandswohnung: Anteil des Inlandswerts (`inlandswert` für die Fläche nach Abs 3) nach
    der Wohnart (`GehG.Hilfeleistungen.grundverguetung`). @key 10008163/p112e/abs2 -/
def grundverguetungAusland (w : Wohnart) (inlandswert : Nat) : Option Nat :=
  GehG.Hilfeleistungen.grundverguetung .dienststand w false none inlandswert

example : grundverguetungAusland .naturalwohnung 80000 = some 60000 ∧ grundverguetungAusland .dienstwohnung 80000 = some 40000 := by decide

/-- § 112e Abs 5 Satz 1: Anteil an den Nebenkosten (Heizung, Beleuchtung und so fort) im Verhältnis der Fläche nach Abs 3 zur Gesamtfläche. `none`: die Fläche nach
    Abs 3 ist größer als die Wohnung oder die Gesamtfläche ist 0. @key 10008163/p112e/abs5/satz1 -/
def nebenkostenanteil (kosten flaeche gesamtflaeche : Nat) : Option Nat :=
  if gesamtflaeche = 0 || gesamtflaeche < flaeche then none else some (rundeKaufm (kosten * flaeche) gesamtflaeche)

example : nebenkostenanteil 30000 60 120 = some 15000 ∧ nebenkostenanteil 30000 120 120 = some 30000 ∧ nebenkostenanteil 30000 121 120 = none ∧
    nebenkostenanteil 30000 0 0 = none := by decide

/-- § 112e Abs 4, 6 und 7: Was von den Leistungen nach § 21 nach der Anrechnung bleibt. Mit Wohnung (Abs 6) werden Grundvergütung und Pauschbeträge abgezogen; ohne
    zugewiesene Wohnung (Abs 7) nur, wenn der Bund nach § 21c Abs 1 die Kosten trägt, der entsprechende Gegenwert. `none`: ohne Wohnung und ohne Kostentragung greift der Absatz
    nicht, oder die Abzüge übersteigen die Leistungen (nicht geregelt). @key 10008163/p112e/abs4 @key 10008163/p112e/abs6 @key 10008163/p112e/abs7 -/
def nachAnrechnung (wohnungZugewiesen bundTraegtKosten21c : Bool) (leistungen21 grundverguetung pauschalen : Nat) : Option Nat :=
  if !wohnungZugewiesen && !bundTraegtKosten21c then none
  else if leistungen21 < grundverguetung + pauschalen then none
  else some (leistungen21 - (grundverguetung + pauschalen))

example : nachAnrechnung true false 200000 60000 5000 = some 135000 ∧ nachAnrechnung false true 200000 60000 5000 = some 135000 ∧
    nachAnrechnung false false 200000 60000 5000 = none ∧ nachAnrechnung true false 64999 60000 5000 = none ∧ nachAnrechnung true false 65000 60000 5000 = some 0 := by decide

/-- § 112e Abs 8 Satz 2: Eigenanteil für eine Hausangestellte im Ausland: 40 % des Entgelts in Österreich, mit dem Kaufkrafthundertsatz (Zehntelprozent) nach § 21b
    als Zuschlag (`GehG.Ausland.kaufkraftzulage`). @key 10008163/p112e/abs8/satz2 -/
def eigenanteilHausangestellte (entgeltOesterreich : Nat) (kaufkraftZehntel : Option Nat) : Nat :=
  let b := rundeKaufm (entgeltOesterreich * 40) 100
  b + GehG.Ausland.kaufkraftzulage kaufkraftZehntel b 0 0

example : eigenanteilHausangestellte 200000 none = 80000 ∧ eigenanteilHausangestellte 200000 (some 100) = 88000 ∧
    eigenanteilHausangestellte 200000 (some 500) = 120000 := by decide

/-- Befund: Ohne festgesetzten Hundertsatz ist der Eigenanteil 40 % (Beispiel). -/
theorem gehg_uebergang_eigenanteil_ohne_satz : eigenanteilHausangestellte 100000 none = 40000 := by decide

/-- § 112e Abs 8 Satz 1: Ersatz der notwendigen Kosten abzüglich des Eigenanteils, wenn die Aufnahme von Hausangestellten zur Reinigung und Pflege der Dienstwohnung
    im Ausland oder für die Funktion aufgetragen war. `none`: nicht aufgetragen (der Absatz greift nicht). @key 10008163/p112e/abs8/satz1 -/
def ersatzHausangestellte (aufgetragen : Bool) (notwendigeKosten eigenanteil : Nat) : Option Nat :=
  if aufgetragen then some (notwendigeKosten - eigenanteil) else none

example : ersatzHausangestellte true 150000 80000 = some 70000 ∧ ersatzHausangestellte true 50000 80000 = some 0 ∧ ersatzHausangestellte false 150000 80000 = none := by decide

/-! ## Naturalwohnungen im Ruhestand (§§ 112f, 112h) -/

/-- § 112f Abs 1: Ab wann ist die Grundvergütung neu zu bemessen, wenn die Benützung vor dem 1. Juli 1998 Beamtinnen oder Beamten des Ruhestandes oder Hinterbliebenen
    gestattet wurde? Wirksamkeit 1. Juli 1998; `none`: der Absatz greift nicht. @key 10008163/p112f/abs1 -/
def neubemessung1998 (ruhestandOderHinterbliebene : Bool) (gestattet : Datum) : Option Datum :=
  if ruhestandOderHinterbliebene && Datum.lt gestattet ⟨1998, 7, 1⟩ then some ⟨1998, 7, 1⟩ else none

example : neubemessung1998 true ⟨1998, 6, 30⟩ = some ⟨1998, 7, 1⟩ ∧ neubemessung1998 true ⟨1998, 7, 1⟩ = none ∧ neubemessung1998 false ⟨1990, 1, 1⟩ = none := by decide +kernel

/-- § 112f Abs 2: Kann bei der Neubemessung mit Zustimmung ein niedrigerer Hundertsatz angesetzt werden? Nur wenn die Grundvergütung mehr als 25 % des
    Haushaltseinkommens ist (Ermessen: offen); sonst nicht. @key 10008163/p112f/abs2 -/
def niedrigererSatz1998 (neubemessung : Bool) (grundverguetung haushaltseinkommen : Nat) : Wertung :=
  if neubemessung && decide (haushaltseinkommen < grundverguetung * 4) then .offen else .nein

example : niedrigererSatz1998 true 25001 100000 = .offen ∧ niedrigererSatz1998 true 25000 100000 = .nein ∧ niedrigererSatz1998 false 90000 100000 = .nein := by decide

/-- § 112h: Kann für die Zeit vom 1. Juli 1998 bis 31. März 2005 bei Gestattung ab dem 1. Juli 1998 und vor dem 1. April 2005 mit Zustimmung ein niedrigerer
    Hundertsatz angesetzt werden, wenn die Grundvergütung 25 % des Haushaltseinkommens übersteigt? Innerhalb: offen (Ermessen), sonst nein.
    @key 10008163/p112h -/
def niedrigererSatzBis2005 (gestattet tag : Datum) (grundverguetung haushaltseinkommen : Nat) : Wertung :=
  if Datum.le ⟨1998, 7, 1⟩ gestattet && Datum.lt gestattet ⟨2005, 4, 1⟩ && Datum.le ⟨1998, 7, 1⟩ tag && Datum.le tag ⟨2005, 3, 31⟩ &&
    decide (haushaltseinkommen < grundverguetung * 4) then .offen else .nein

example : niedrigererSatzBis2005 ⟨1998, 7, 1⟩ ⟨2005, 3, 31⟩ 30000 100000 = .offen ∧ niedrigererSatzBis2005 ⟨2005, 3, 31⟩ ⟨2005, 3, 31⟩ 30000 100000 = .offen ∧
    niedrigererSatzBis2005 ⟨1998, 6, 30⟩ ⟨2000, 1, 1⟩ 30000 100000 = .nein ∧ niedrigererSatzBis2005 ⟨2005, 4, 1⟩ ⟨2005, 3, 31⟩ 30000 100000 = .nein ∧
    niedrigererSatzBis2005 ⟨2000, 1, 1⟩ ⟨2005, 4, 1⟩ 30000 100000 = .nein ∧ niedrigererSatzBis2005 ⟨2000, 1, 1⟩ ⟨1998, 6, 30⟩ 30000 100000 = .nein ∧
    niedrigererSatzBis2005 ⟨2000, 1, 1⟩ ⟨1998, 7, 1⟩ 30000 100000 = .offen ∧ niedrigererSatzBis2005 ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ 25000 100000 = .nein := by decide +kernel

end AustrianLawLean.GehG.UebergangWohnung
