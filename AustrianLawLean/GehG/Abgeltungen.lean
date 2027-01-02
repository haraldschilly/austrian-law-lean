import AustrianLawLean.GehG.Funktionszulage
import AustrianLawLean.BDG.Verwaltungsdienst
import AustrianLawLean.VBG.VerwaltungBezuege
import AustrianLawLean.VBG.HochschulEntgelt

/-!
# Bundesbeamte: Funktions- und Verwendungsabgeltung, Exekutiv-, Luftfahrttechnik- und Ärztevergütung (§§ 37 bis 42 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 37 (`NOR40115001`), § 38 (`NOR40115002`), § 39 (`NOR40010705`), § 40a (`NOR40274364`), § 40b (`NOR40274365`), § 40c (`NOR40274366`), § 41 (`NOR40093441`),
§ 42 (`NOR40159150`). § 40 (besonderer Vorbildungsausgleich) steht in `GehG.Einstufung`.

Personenkreis: Beamtinnen und Beamte des Bundes; §§ 37 bis 39 nur Allgemeiner Verwaltungsdienst, §§ 40a bis 40c je nach Dienst. Nicht Vertragsbedienstete (für sie § 78 VBG, `VBG.VerwaltungBezuege`),
nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 37 Abs 1 GehG:** „Einem Beamten des Allgemeinen Verwaltungsdienstes, der vorübergehend, aber an mindestens 29 aufeinanderfolgenden Kalendertagen auf einem gegenüber
  seiner Funktionsgruppe um mindestens zwei Funktionsgruppen höher zugeordneten Arbeitsplatz verwendet wird, gebührt eine nicht ruhegenußfähige Funktionsabgeltung.“
* **§ 38 Abs 6 GehG:** „Die Verwendungsabgeltung darf die Höhe einer Verwendungszulage nach § 34 nicht übersteigen, die dem Beamten im Fall einer dauernden Verwendung auf dem
  betreffenden Arbeitsplatz gebührte.“
* **§ 40c Abs 1 GehG:** „Die Vergütung beträgt 557,7 €.“

## Rechtsprechung

Abgefragt (VwGH, nur Rechtssätze): § 38 (32 Treffer, die ersten 10 mit Text gelesen); § 37 nur Kopfdaten (31 Treffer), § 40a nicht ausgewertet.
* **VwGH 2011/12/0159 (ECLI:AT:VWGH:2014:2011120159.X01):** ‚Dauernd oder vorübergehend richtet sich danach, ob die Verwendung von vornherein befristet war‘ (Umschreibung); eine vorläufige Betrauung kann in eine dauernde übergehen. Die Eingabe `vorübergehend` ist diese Beurteilung.
* **VwGH 2011/12/0145 (ECLI:AT:VWGH:2012:2011120145.X05):** ‚Außerhalb des § 36b geht eine vorübergehende Betrauung über sechs Monate in eine dauernde über (dann § 30 oder § 34 statt §§ 37, 38)‘ (Umschreibung).

## Spannungen

**Bloße Wortlautfragen:**
* § 37 Abs 8 und § 38 Abs 8 verlangen den „verhältnismäßigen Teil“ je Kalendertag; ob je Monat mit seinen Tagen oder mit 30 Tagen zu teilen ist, sagt der Text nicht. Gerechnet sind die Tage des Monats.
* § 37 Abs 1 und 3 zählen Funktionsgruppen; die Grundlaufbahn ist als Funktionsgruppe 0 gerechnet.

## Annahmen

* Vorrückungsbetrag (§§ 37, 38) ist Eingabe in Cent. Bei § 37 Abs 5 (Funktionsgruppe 7 der Verwendungsgruppe A 1) ist der Vorrückungsbetrag des Gehalts der Verwendungsgruppe A 1 einzugeben.
* „Mindestens 29 aufeinanderfolgende Kalendertage“ zählt Beginn und Ende mit.

## Nicht modelliert

* § 40a Abs 5 mit § 82 GehG (Erhöhung um Überstunden, Anfall, Ruhen, Teilzeit): nur der volle Monatsbetrag ist gerechnet.
* § 40c Abs 6 (Ansprüche für das Jahr 1999).
* §§ 41 und 42 verweisen auf das Richter- und Staatsanwaltschaftsdienstgesetz.

@nicht-modelliert p40c/abs6: Anspruch nur für 1999 auf Antrag für Personen, die am 1. Jänner 2000 nicht mehr im Dienststand waren; betrifft heute niemanden
@nicht-modelliert p41/t1: reiner Verweis auf das RStDG; Richter und Richteramtsanwärter sind dort geregelt, hier keine Rechnung
@nicht-modelliert p42/t1: reiner Verweis auf das RStDG; Staatsanwälte sind dort geregelt, hier keine Rechnung

@nicht-modelliert p37/abs5: bei Funktionsgruppe 7 der Verwendungsgruppe A 1 ist der Vorrückungsbetrag des Gehalts A 1 einzugeben; Folge: die Funktion rechnet ihn nicht selbst
@nicht-modelliert p37/abs6a/satz3: bei Verwendungszulage nach § 34 Abs 2 ist die tatsächlich gebührende Funktionszulage statt der Einstufungszulage einzugeben; Folge: die Deckelung rechnet mit dem eingegebenen Wert
@nicht-modelliert p39/abs5/satz3: Redaktionsvermerk zur Aufhebung
@nicht-modelliert p40a/abs5: sinngemäße Anwendung von § 82 Abs 2 und 4 bis 8 (Überstundenzuschlag, Ruhen, Anfall, Teilzeit); Folge: gerechnet ist nur der volle Monatsbetrag

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`: 201 Mutanten, 183 gültig, 181 getötet, 2 überlebt, beide gleichwertig (`≤` statt `<` nach dem Fall gleicher
Ränge; `getD 1` bei stets vorhandenem Wert in `exekutivdienstzulage`). `gefaehrdungsverguetung` und `ruhen` haben keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37 bis 42 GehG (Abgeltungen, Vergütungen) | `gehg_abgeltung_funktion_nie_ueber_zulage`, `gehg_abgeltung_verwendung_nie_ueber_zulage`

namespace AustrianLawLean.GehG.Abgeltungen

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open GehG.Gehaltsschema (Verwendungsgruppe)
open GehG.Funktionszulage (rang)

/-! ## Gemeinsames: Dauer und Anteil je Kalendertag -/

/-- Die Zahl der Kalendertage von `von` bis `bis` (beide mitgezählt). -/
def kalendertage (von bis : Datum) : Nat := toTag bis + 1 - toTag von

/-- § 37 Abs 1 und 2, § 38 Abs 1 und 2: Die 29 Tage zählen ab dem ersten Tag der tatsächlichen Funktionsausübung.
    @key p37/abs2 @key p38/abs2 -/
def mindestdauer (von bis : Datum) : Bool := decide (29 ≤ kalendertage von bis)

example : mindestdauer ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ = true ∧ mindestdauer ⟨2027, 1, 1⟩ ⟨2027, 1, 28⟩ = false ∧ kalendertage ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ = 29 := by decide +kernel

/-- § 37 Abs 8 und § 38 Abs 8: Der Anteil je Kalendertag bei nur einem Teil des Monats (Tage des Monats).
    @key p37/abs8 @key p38/abs8 -/
def anteilFuerTage (betrag tage tageDesMonats : Nat) : Nat := rundeKaufm (betrag * tage) tageDesMonats

example : anteilFuerTage 31000 15 31 = 15000 ∧ anteilFuerTage 30000 30 30 = 30000 ∧ anteilFuerTage 100 0 30 = 0 := by decide

/-! ## Funktionsabgeltung (§ 37) -/

/-- § 37 Abs 4: Die Zeilen der Tabelle je Verwendungsgruppe A 5, A 4, A 3, A 2, A 1 als Funktionsgruppen (0 = Grundlaufbahn). -/
def tabelleAbs4 : List (List Nat × List Nat × List Nat × List Nat × Nat) :=
  [([1, 2], [1], [1], [1], 0), ([], [2], [2], [2], 1), ([], [], [3, 4, 5, 6], [3], 2), ([], [], [7], [4], 2), ([], [], [8], [5], 2),
   ([], [], [], [6], 2), ([], [], [], [7], 3), ([], [], [], [8], 5)]

/-- § 37 Abs 4: Welche Funktionsgruppe der höheren Verwendungsgruppe `ziel` steht in derselben Zeile wie die eigene Einstufung (`fg`, 0 = Grundlaufbahn)?
    `none`: die Tabelle nennt nichts.
    @key p37/abs4 -/
def zielFunktionsgruppe (eigene : Verwendungsgruppe) (fg : Nat) (ziel : Verwendungsgruppe) : Option Nat :=
  if rang ziel ≤ rang eigene then none
  else if fg = 0 then some 0
  else
    let spalte (z : List Nat × List Nat × List Nat × List Nat × Nat) : List Nat := match eigene with
      | .a5 => z.1 | .a4 => z.2.1 | .a3 => z.2.2.1 | .a2 => z.2.2.2.1 | _ => []
    (tabelleAbs4.find? (fun z => (spalte z).contains fg)).bind (fun z => match ziel with
      | .a4 => z.2.1.head? | .a3 => z.2.2.1.head? | .a2 => z.2.2.2.1.head? | .a1 | .a1Bachelor => some z.2.2.2.2 | _ => none)

example : zielFunktionsgruppe .a5 1 .a4 = some 1 ∧ zielFunktionsgruppe .a5 2 .a3 = some 1 ∧ zielFunktionsgruppe .a5 1 .a2 = some 1 ∧ zielFunktionsgruppe .a5 2 .a1 = some 0 ∧
    zielFunktionsgruppe .a4 2 .a3 = some 2 ∧ zielFunktionsgruppe .a4 2 .a1 = some 1 ∧ zielFunktionsgruppe .a3 2 .a2 = some 2 ∧ zielFunktionsgruppe .a3 4 .a2 = some 3 ∧
    zielFunktionsgruppe .a3 7 .a1 = some 2 ∧ zielFunktionsgruppe .a3 8 .a2 = some 5 ∧ zielFunktionsgruppe .a2 7 .a1 = some 3 ∧ zielFunktionsgruppe .a2 8 .a1 = some 5 ∧
    zielFunktionsgruppe .a2 6 .a1 = some 2 ∧ zielFunktionsgruppe .a2 1 .a1 = some 0 ∧ zielFunktionsgruppe .a7 0 .a1 = some 0 ∧
    zielFunktionsgruppe .a5 3 .a4 = none ∧ zielFunktionsgruppe .a7 1 .a1 = none ∧ zielFunktionsgruppe .a2 1 .a2 = none ∧ zielFunktionsgruppe .a1 1 .a2 = none := by decide

/-- Alle Zeilen der Tabelle ab Funktionsgruppe 3. -/
example : [3, 4, 5, 6, 7, 8].map (fun f => zielFunktionsgruppe .a3 f .a2) = [some 3, some 3, some 3, some 3, some 4, some 5] ∧
    [3, 4, 5, 6, 7, 8].map (fun f => zielFunktionsgruppe .a3 f .a1) = [some 2, some 2, some 2, some 2, some 2, some 2] ∧
    [3, 4, 5, 6, 7, 8].map (fun f => zielFunktionsgruppe .a2 f .a1) = [some 2, some 2, some 2, some 2, some 3, some 5] := by decide

/-- § 37 Abs 3: Die Zahl der halben Vorrückungsbeträge: bei zwei Funktionsgruppen Unterschied einer, je weitere Gruppe ein weiterer; darunter keiner.
    @key p37/abs3/satz1 @key p37/abs3/z1 @key p37/abs3/z2 -/
def halbeVorrueckungsbetraege (unterschied : Nat) : Nat := unterschied - 1

example : halbeVorrueckungsbetraege 0 = 0 ∧ halbeVorrueckungsbetraege 1 = 0 ∧ halbeVorrueckungsbetraege 2 = 1 ∧ halbeVorrueckungsbetraege 4 = 3 := by decide

/-- Der Sachverhalt zur Funktionsabgeltung. `eigene`/`fg`: Einstufung, bei ständiger Verwendung auf höher eingestuftem Arbeitsplatz oder bei Ergänzungs- oder Verwendungszulage
    nach § 36b bzw. § 34 Abs 7 die Einstufung jenes Arbeitsplatzes (Abs 6 und 6a). -/
structure Funktionsfall where
  avd : Bool
  vorübergehend : Bool
  von : Datum
  bis : Datum
  eigene : Verwendungsgruppe
  fg : Nat
  arbeitsplatz : Verwendungsgruppe
  arbeitsplatzFg : Nat
  /-- § 37 Abs 6a Satz 1: Anspruch auf Ergänzungszulage nach § 36b für denselben Arbeitsplatz. -/
  ergaenzung36bFuerArbeitsplatz : Bool
  /-- § 37 Abs 10. -/
  niedrigereVerwendungsgruppe : Bool
  beruecksichtigteStellvertretung : Bool
  probeweiseInAusbildungsphase : Bool
  /-- § 39 Abs 2: in der Ausbildungsphase ohne Ausnahme (`nichtDurchAusbildungsphaseAusgeschlossen`). -/
  ausbildungsphaseGesperrt : Bool
  deriving DecidableEq, Repr

def musterFunktionsfall : Funktionsfall :=
  ⟨true, true, ⟨2027, 1, 1⟩, ⟨2027, 1, 31⟩, .a2, 1, .a2, 4, false, false, false, false, false⟩

/-- § 37 Abs 1, 2, 4, 6a und 10 und § 39 Abs 2: Die Zahl der halben Vorrückungsbeträge. `some 0`: kein Anspruch; `none`: die Tabelle des Abs 4 nennt nichts oder nicht Allgemeiner Verwaltungsdienst.
    @key p37/abs1/satz1 @key p37/abs1/satz2 @key p37/abs6 @key p37/abs6a/satz1 @key p37/abs6a/satz2 @key p37/abs10/satz1 @key p37/abs10/z1 @key p37/abs10/z2 @key p37/abs10/z3 -/
def abgeltungHalbe (f : Funktionsfall) : Option Nat :=
  if !f.avd then none
  else if !f.vorübergehend || !mindestdauer f.von f.bis || f.ergaenzung36bFuerArbeitsplatz || f.niedrigereVerwendungsgruppe || f.beruecksichtigteStellvertretung
      || f.probeweiseInAusbildungsphase || f.ausbildungsphaseGesperrt then some 0
  else
    let start : Option Nat :=
      if rang f.arbeitsplatz = rang f.eigene then some f.fg
      else if rang f.eigene < rang f.arbeitsplatz then zielFunktionsgruppe f.eigene f.fg f.arbeitsplatz
      else none
    start.map (fun s => halbeVorrueckungsbetraege (f.arbeitsplatzFg - s))

example : abgeltungHalbe musterFunktionsfall = some 2 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 3 } = some 1 ∧
    abgeltungHalbe { musterFunktionsfall with arbeitsplatzFg := 2 } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with arbeitsplatz := .a1, arbeitsplatzFg := 3 } = some 2 ∧
    abgeltungHalbe { musterFunktionsfall with vorübergehend := false } = some 0 ∧ abgeltungHalbe { musterFunktionsfall with bis := ⟨2027, 1, 28⟩ } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with ergaenzung36bFuerArbeitsplatz := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with niedrigereVerwendungsgruppe := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with beruecksichtigteStellvertretung := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with probeweiseInAusbildungsphase := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with ausbildungsphaseGesperrt := true } = some 0 ∧
    abgeltungHalbe { musterFunktionsfall with arbeitsplatz := .a3 } = none ∧ abgeltungHalbe { musterFunktionsfall with avd := false } = none := by decide +kernel

/-- § 37 Abs 3: Die Abgeltung vor der Deckelung in Cent.
    @key p37/abs3/satz1 -/
def abgeltungVorDeckel (halbe vorrueckungsbetrag : Nat) : Nat := rundeKaufm (halbe * vorrueckungsbetrag) 2

example : abgeltungVorDeckel 1 5001 = 2501 ∧ abgeltungVorDeckel 2 5001 = 5001 ∧ abgeltungVorDeckel 0 5001 = 0 := by decide

/-- § 37 Abs 7 und 7b: Die Funktionsabgeltung wird so gekürzt, dass sie zusammen mit der Funktionszulage des ständigen Arbeitsplatzes und der Ergänzungszulage nach § 36
    die Funktionszulage des vorübergehenden Arbeitsplatzes nicht übersteigt. Bei Beamten nach § 36a erhöht `zulage36a` beide Seiten (gebührend bzw. bei Vergleich gebührend).
    `vergleichOhneMehrleistung`: Arbeitsplatz der Funktionsgruppe 5/6 (A 1) oder 8 (A 2) ohne Funktionszulage nach § 30 Abs 4 (Abs 7b).
    @key p37/abs7/satz1 @key p37/abs7/z1 @key p37/abs7/z2 @key p37/abs7/s1/satz1 @key p37/abs7/s1/satz2 @key p37/abs7a @key p37/abs7b -/
def deckelung (abgeltung zulageStaendig ergaenzung36 zulageVoruebergehend zulage36a zulage36aVergleich : Nat) (vergleichOhneMehrleistung : Bool) : Nat :=
  let grenze := (if vergleichOhneMehrleistung then GehG.Funktionszulage.reduzierteZulage zulageVoruebergehend else zulageVoruebergehend) + zulage36aVergleich
  min abgeltung (grenze - (zulageStaendig + ergaenzung36 + zulage36a))

example : deckelung 10000 30000 0 100000 0 0 false = 10000 ∧ deckelung 10000 95000 0 100000 0 0 false = 5000 ∧ deckelung 10000 60000 35000 100000 0 0 false = 5000 ∧
    deckelung 10000 120000 0 100000 0 0 false = 0 ∧ deckelung 10000 60000 0 100000 0 0 true = 9110 ∧ deckelung 100000 0 0 100000 20000 30000 false = 100000 ∧
    deckelung 100000 10000 0 100000 20000 30000 false = 100000 ∧ deckelung 100000 60000 0 100000 20000 10000 false = 30000 := by decide

/-- Befund: Die Abgeltung samt Zulage des ständigen Arbeitsplatzes übersteigt die Zulage des vorübergehenden Arbeitsplatzes nie, wenn die ständige diese nicht schon übersteigt. -/
theorem gehg_abgeltung_funktion_nie_ueber_zulage (a z e t : Nat) (h : z + e ≤ t) : deckelung a z e t 0 0 false + (z + e) ≤ t := by
  simp [deckelung]
  omega

/-- § 37 Abs 9 und § 38 Abs 7: Aufeinanderfolgende Vertretungen auf wechselnden Arbeitsplätzen werden wie eine durchgehende gewertet: die 29 Tage gelten für die Summe der
    Abschnitte (Tage je Arbeitsplatz, arbeitsfreie Tage zur unmittelbar vorher ausgeübten Tätigkeit). Die Höhe ist anteilsmäßig je Arbeitsplatz (`anteilFuerTage`).
    @key p37/abs9/satz1 @key p37/abs9/satz2 @key p37/abs9/satz3 @key p38/abs7/satz1 @key p38/abs7/satz2 @key p38/abs7/satz3 -/
def durchgehendeMindestdauer (abschnitte : List Nat) : Bool := decide (29 ≤ abschnitte.sum)

example : durchgehendeMindestdauer [15, 14] = true ∧ durchgehendeMindestdauer [15, 13] = false ∧ durchgehendeMindestdauer [] = false := by decide

/-! ## Verwendungsabgeltung (§ 38) -/

/-- § 38 Abs 3 und 4: Die halben Vorrückungsbeträge für den Unterschied der Verwendungsgruppen: je Stufe von A 2 oder A 3 auf die nächsthöhere zwei (ein ganzer), von A 4 bis A 7 einer; zusammengezählt.
    @key p38/abs3/satz1 @key p38/abs3/satz2 @key p38/abs3/z1 @key p38/abs3/z2 @key p38/abs4 -/
def halbeFuerGruppen (eigene arbeitsplatz : Verwendungsgruppe) : Nat :=
  (List.range' (rang eigene) (rang arbeitsplatz - rang eigene)).foldl (fun s r => s + (if 5 ≤ r then 2 else 1)) 0

example : halbeFuerGruppen .a2 .a1 = 2 ∧ halbeFuerGruppen .a3 .a2 = 2 ∧ halbeFuerGruppen .a4 .a3 = 1 ∧ halbeFuerGruppen .a7 .a6 = 1 ∧ halbeFuerGruppen .a5 .a3 = 2 ∧
    halbeFuerGruppen .a4 .a2 = 3 ∧ halbeFuerGruppen .a3 .a1 = 4 ∧ halbeFuerGruppen .a3 .a4 = 0 := by decide

/-- Der Sachverhalt zur Verwendungsabgeltung. `eigene`: bei ständig höher eingestuftem Arbeitsplatz oder Verwendungszulage nach § 34 Abs 7 dessen Verwendungsgruppe (Abs 5 und 5a). -/
structure Verwendungsfall where
  avd : Bool
  vorübergehend : Bool
  von : Datum
  bis : Datum
  eigene : Verwendungsgruppe
  arbeitsplatz : Verwendungsgruppe
  verwendungszulage34Abs7FuerArbeitsplatz : Bool
  beruecksichtigteStellvertretung : Bool
  /-- § 39 Abs 2: in der Ausbildungsphase ohne Ausnahme. -/
  ausbildungsphaseGesperrt : Bool
  deriving DecidableEq, Repr

def musterVerwendungsfall : Verwendungsfall := ⟨true, true, ⟨2027, 1, 1⟩, ⟨2027, 1, 31⟩, .a3, .a2, false, false, false⟩

/-- § 38 Abs 1 bis 9: Die Verwendungsabgeltung in Cent, gedeckelt durch die Verwendungszulage, die bei dauernder Verwendung gebührte (`verwendungszulageBeiDauer`, `GehG.Funktionszulage.verwendungszulage`).
    `vorrueckungsbetrag` ist der des Gehalts des Beamten. `none`: nicht Allgemeiner Verwaltungsdienst.
    @key p38/abs1/satz1 @key p38/abs1/satz2 @key p38/abs5 @key p38/abs5a/satz1 @key p38/abs5a/satz2 @key p38/abs6 @key p38/abs9 -/
def verwendungsabgeltung (f : Verwendungsfall) (vorrueckungsbetrag verwendungszulageBeiDauer : Nat) : Option Nat :=
  if !f.avd then none
  else if !f.vorübergehend || !mindestdauer f.von f.bis || f.verwendungszulage34Abs7FuerArbeitsplatz || f.beruecksichtigteStellvertretung
      || f.ausbildungsphaseGesperrt then some 0
  else some (min (rundeKaufm (halbeFuerGruppen f.eigene f.arbeitsplatz * vorrueckungsbetrag) 2) verwendungszulageBeiDauer)

example : verwendungsabgeltung musterVerwendungsfall 10000 100000 = some 10000 ∧ verwendungsabgeltung musterVerwendungsfall 10000 5000 = some 5000 ∧
    verwendungsabgeltung { musterVerwendungsfall with eigene := .a5, arbeitsplatz := .a4 } 10000 100000 = some 5000 ∧
    verwendungsabgeltung { musterVerwendungsfall with vorübergehend := false } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with bis := ⟨2027, 1, 28⟩ } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with verwendungszulage34Abs7FuerArbeitsplatz := true } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with beruecksichtigteStellvertretung := true } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with ausbildungsphaseGesperrt := true } 10000 100000 = some 0 ∧
    verwendungsabgeltung { musterVerwendungsfall with avd := false } 10000 100000 = none := by decide +kernel

/-- Befund: Die Verwendungsabgeltung übersteigt nie die Verwendungszulage bei dauernder Verwendung. -/
theorem gehg_abgeltung_verwendung_nie_ueber_zulage (f : Verwendungsfall) (v z b : Nat) (h : verwendungsabgeltung f v z = some b) : b ≤ z := by
  unfold verwendungsabgeltung at h
  split at h
  · cases h
  · split at h
    · injection h with h; omega
    · injection h with h; omega

/-! ## Gemeinsame Bestimmungen (§ 39) -/

/-- § 39 Abs 2: In der Ausbildungsphase gebühren Funktionszulage, Funktionsabgeltung, Verwendungszulage, Verwendungsabgeltung und Ergänzungszulage nach § 36b nur, wenn
    § 138 Abs 5 Z 1 oder 2 BDG 1979 zutrifft (Leitung, Kabinett; `BDG.Verwaltungsdienst.mussGrundlaufbahn`). `ja`: nicht ausgeschlossen.
    @key p39/abs2 -/
def nichtDurchAusbildungsphaseAusgeschlossen (inAusbildungsphase leitung kabinett : Bool) : Bool := !inAusbildungsphase || leitung || kabinett

example : nichtDurchAusbildungsphaseAusgeschlossen false false false = true ∧ nichtDurchAusbildungsphaseAusgeschlossen true false false = false ∧
    nichtDurchAusbildungsphaseAusgeschlossen true true false = true ∧ nichtDurchAusbildungsphaseAusgeschlossen true false true = true := by decide

/-- § 39 Abs 3: Von mehreren gleichzeitigen anspruchsbegründenden Verwendungen ist nur die mit dem höchsten Anspruch abzugelten (Beträge in Cent).
    @key p39/abs3/satz1 @key p39/abs3/satz2 -/
def hoechsteAbgeltung (betraege : List Nat) : Nat := betraege.foldl max 0

example : hoechsteAbgeltung [100, 300, 200] = 300 ∧ hoechsteAbgeltung [] = 0 := by decide

/-- § 39 Abs 4: Für einen Arbeitsplatz gebührt je Zeitraum nur einer Person eine der Zulagen oder Abgeltungen; bei gemeinsamer Vertretung nur derjenigen, die überwiegend vertritt.
    @key p39/abs4/satz1 @key p39/abs4/satz2 -/
def anteilBeiMehrerenVertretern (ueberwiegend : Bool) : Wertung := if ueberwiegend then .offen else .nein

/-- § 39 Abs 1 und 5: Begründet der Arbeitsplatz eine Funktions- oder Verwendungsabgeltung? Maßgebend ist die Zuordnung zum Allgemeinen Verwaltungsdienst, unabhängig davon,
    wer vertreten wird; Arbeitsplätze des Exekutiv- oder Militärischen Dienstes erfasst Abs 1.
    @key p39/abs5/satz1 @key p39/abs5/satz2 -/
def arbeitsplatzAnspruchsbegruendend (zumAllgemeinenVerwaltungsdienst exekutivOderMilitaer : Bool) : Wertung :=
  if zumAllgemeinenVerwaltungsdienst || exekutivOderMilitaer then .ja else .nein

/-- § 39 Abs 1: Auf höherwertigen Arbeitsplätzen des Exekutivdienstes oder Militärischen Dienstes richten sich die Abgeltungen in der Höhe nach den Kriterien der §§ 37 und 38.
    @key p39/abs1 -/
def sinngemaessBeiExekutivOderMilitaer (exekutivOderMilitaerArbeitsplatz voruebergehendHoeherwertig : Bool) : Wertung :=
  if exekutivOderMilitaerArbeitsplatz && voruebergehendHoeherwertig then .ja else .offen

example : anteilBeiMehrerenVertretern true = .offen ∧ anteilBeiMehrerenVertretern false = .nein ∧ arbeitsplatzAnspruchsbegruendend true false = .ja ∧
    arbeitsplatzAnspruchsbegruendend false true = .ja ∧ arbeitsplatzAnspruchsbegruendend false false = .nein ∧ sinngemaessBeiExekutivOderMilitaer true true = .ja ∧ sinngemaessBeiExekutivOderMilitaer true false = .offen := by decide

/-! ## Exekutivdienstliche Tätigkeiten (§ 40a) -/

/-- § 40a Abs 1 Z 1 bis 3: Der Personenkreis. -/
inductive Exekutivkreis where
  /-- Höherer Dienst bei den Landespolizeidirektionen und an Justizanstalten. -/
  | hoehererDienstLpdJustiz
  /-- Rechtskundiger Dienst beim BMI mit Befehls- und Zwangsgewalt nach § 5 Abs 2 Z 3 SPG. -/
  | rechtskundigBmi
  /-- Rechtskundiger Dienst beim BFA mit vom Direktor erteilter Ermächtigung. -/
  | rechtskundigBfa
  | anderer
  deriving DecidableEq, Repr

/-- § 40a Abs 1: Die ruhegenussfähige Exekutivdienstzulage in Cent (149,10 €), solange im Exekutiv-, wissenschaftlichen oder amtsärztlichen Dienst verwendet oder mit Wirtschaftspolizei
    betraut (`verwendet`), oder nach einem Dienstunfall nicht mehr einsetzbar. `some 0`: nicht.
    @key p40a/abs1/satz1 @key p40a/abs1/z1 @key p40a/abs1/z2 @key p40a/abs1/z3 @key p40a/abs1/s1/satz1 @key p40a/abs1/s1/satz2 -/
def exekutivdienstzulage (k : Exekutivkreis) (verwendet wegenDienstunfallNichtEinsetzbar : Bool) : Nat :=
  if k != .anderer && (verwendet || wegenDienstunfallNichtEinsetzbar) then (VBG.VerwaltungBezuege.exekutivdienstzulage true true).getD 0 else 0

example : exekutivdienstzulage .hoehererDienstLpdJustiz true false = 14910 ∧ exekutivdienstzulage .rechtskundigBmi false true = 14910 ∧
    exekutivdienstzulage .rechtskundigBfa true false = 14910 ∧ exekutivdienstzulage .anderer true true = 0 ∧ exekutivdienstzulage .rechtskundigBmi false false = 0 := by decide

/-- § 40a Abs 2: Von der Zulage und dem entsprechenden Teil der Sonderzahlung ist der Pensionsbeitrag zu entrichten.
    @key p40a/abs2 -/
def pensionsbeitragPflichtig (exekutivdienstzulageGebuehrt : Bool) : Wertung := if exekutivdienstzulageGebuehrt then .ja else .offen

/-- § 40a Abs 3 und 4: Die Vergütung für besondere Gefährdung in Cent an Stelle der Gefahrenzulage: 10,95 % (Höherer Dienst im leitenden Vollzugsdienst einer Justizanstalt außer Justizwachschule),
    7,48 % (rechtskundiger Dienst der LPD) oder 7,30 % (amtsärztlicher Dienst der LPD) des Referenzbetrags. Anfall, Ruhen und Teilzeit nach § 82.
    @key p40a/abs3/satz1 @key p40a/abs3/z1 @key p40a/abs3/z3 @key p40a/abs3/z4 @key p40a/abs3/s1 @key p40a/abs4/satz1 @key p40a/abs4/z1 @key p40a/abs4/z2 @key p40a/abs4/z3
    @key p40a/abs4/s1 -/
def gefaehrdungsverguetung (g : VBG.VerwaltungBezuege.Gefaehrdung) (referenzbetrag : Nat) : Nat := VBG.VerwaltungBezuege.gefaehrdungsVerguetung g referenzbetrag

example : gefaehrdungsverguetung .justizanstalt 352235 = 38570 ∧ gefaehrdungsverguetung .rechtskundigLpd 352235 = 26347 ∧ gefaehrdungsverguetung .amtsarztLpd 352235 = 25713 := by decide

example : pensionsbeitragPflichtig true = .ja ∧ pensionsbeitragPflichtig false = .offen := by decide

/-! ## Militärluftfahrttechnischer Dienst (§ 40b) -/

/-- § 40b Abs 1, 2 und 5: Die monatliche Vergütung in Cent. `berechtigt`: nach der Militärluftfahrt-Personalverordnung 2012; `aufArbeitsplatz`: Tätigkeit tatsächlich ausgeübt; `teil`/`gesamt`: Arbeitszeit bei
    Herabsetzung oder Teilzeit. `none`: nicht Allgemeiner Verwaltungsdienst.
    @key p40b/abs1/satz1 @key p40b/abs1/z1 @key p40b/abs1/z2 @key p40b/abs2/satz1 @key p40b/abs2/z1/satz1 @key p40b/abs2/z1/lita @key p40b/abs2/z1/litb
    @key p40b/abs2/z2 @key p40b/abs2/z3 @key p40b/abs2/z4 @key p40b/abs2/z5 @key p40b/abs2/z6 @key p40b/abs5/satz1 @key p40b/abs5/z1 @key p40b/abs5/z2 -/
def luftfahrtVerguetung (avd : Bool) (t : VBG.VerwaltungBezuege.Luftfahrttechnik) (berechtigt aufArbeitsplatz : Bool) (teil gesamt : Nat) : Option Nat :=
  if !avd then none
  else if berechtigt && aufArbeitsplatz then some (GehG.Bezuege.teilbezug (VBG.VerwaltungBezuege.luftfahrtBetrag t) teil gesamt) else some 0

example : luftfahrtVerguetung true .wartMitGrundbefaehigung true true 40 40 = some 25710 ∧ luftfahrtVerguetung true .leitendA2 true true 20 40 = some 28235 ∧
    luftfahrtVerguetung true .leitendA1 true true 40 40 = some 47550 ∧ luftfahrtVerguetung true .assistenzOhneBerufsausbildung false true 40 40 = some 0 ∧
    luftfahrtVerguetung true .assistenzOhneBerufsausbildung true false 40 40 = some 0 ∧ luftfahrtVerguetung false .leitendA1 true true 40 40 = none := by decide

/-- § 40b Abs 4 und § 40c Abs 3: Anfall, Änderung und Einstellung mit dem auf den maßgebenden Tag folgenden Monatsersten; am Monatsersten mit diesem; auch dann mit dem Monatsersten, wenn der Tag nicht nach
    dem ersten Arbeitstag liegt (`ersterArbeitstag`). Maßgebend ist der Tag des Ereignisses.
    @key p40b/abs4/satz1 @key p40b/abs4/satz2 @key p40b/abs4/satz3 @key p40c/abs3/satz1 @key p40c/abs3/satz2 @key p40c/abs3/satz3 -/
def verguetungWirksam (ereignis : Datum) (ersterArbeitstag : Bool) : Datum := GehG.Bezuege.anspruchsbeginn ereignis ersterArbeitstag

example : verguetungWirksam ⟨2027, 1, 4⟩ true = ⟨2027, 1, 1⟩ ∧ verguetungWirksam ⟨2027, 1, 4⟩ false = ⟨2027, 2, 1⟩ ∧ verguetungWirksam ⟨2027, 3, 1⟩ false = ⟨2027, 3, 1⟩ := by decide

/-- § 40b Abs 3 und Abs 4 Satz 4, § 40c Abs 2 und 3 Satz 4: Die Vergütung besteht nur, wenn ein Gehaltsanspruch besteht und sie nicht ruht; die Kürzung und der Entfall der Bezüge (§§ 12c bis 13) bleiben unberührt.
    @key p40b/abs3 @key p40b/abs4/satz4 @key p40c/abs2/satz1 @key p40c/abs2/z1 @key p40c/abs3/satz4 -/
def verguetungBesteht (gehaltsanspruch ruht : Bool) : Bool := gehaltsanspruch && !ruht

/-- § 40b Abs 3 und § 40c Abs 2 Z 2 mit § 15 Abs 5: Bei mehr als einmonatiger Abwesenheit bzw. unterbliebener Mitwirkung ruht die Vergütung vom letzten Tag der Frist bis zum letzten Tag (`ausgenommeneTage`: Urlaub
    mit Bezug, Dienstunfall oder Belastungsreaktion, bei § 40c auch Freistellung nach § 160 BDG mit Bezügen). `none`: kein Ruhen.
    @key p40c/abs2/z2/satz1 @key p40c/abs2/z2/lita @key p40c/abs2/z2/litb -/
def ruhen (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) := VBG.HochschulEntgelt.ruhenszeitraum beginn letzterTag ausgenommeneTage

example : verguetungBesteht true false = true ∧ verguetungBesteht false false = false ∧ verguetungBesteht true true = false ∧
    ruhen ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) := by decide +kernel

/-- § 40b Abs 5 Satz 2 und § 40c Abs 4 Schlussteil Satz 2: Die Verringerung wirkt für den Zeitraum, für den die Herabsetzung oder Teilzeit gilt, abweichend von Abs 4 bzw. Abs 3.
    @key p40b/abs5/satz2 @key p40c/abs4/s1/satz2 -/
def verringerungWirkt (von bis tag : Datum) : Bool := le von tag && le tag bis

example : verringerungWirkt ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = true ∧ verringerungWirkt ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ ⟨2027, 6, 16⟩ = false ∧
    verringerungWirkt ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ ⟨2027, 3, 14⟩ = false := by decide

/-! ## Ärztliche Aufgaben in einer öffentlichen Krankenanstalt (§ 40c) -/

/-- § 40c Abs 1 und 4: Die monatliche Vergütung in Cent für an der Universität in ärztlicher oder zahnärztlicher Verwendung stehende Beamte des Allgemeinen Verwaltungsdienstes: 557,70 €, bei Wirksamkeit einer voll ausschöpfenden
    KA-AZG-Vereinbarung 761,30 €, bei Herabsetzung oder Teilzeit anteilig. `none`: nicht dieser Kreis oder keine Mitwirkung nach § 155 Abs 5 BDG.
    @key p40c/abs1/satz1 @key p40c/abs1/satz2 @key p40c/abs1/satz3 @key p40c/abs4/satz1 @key p40c/abs4/z1 @key p40c/abs4/z2 @key p40c/abs4/z3 @key p40c/abs4/s1/satz1 -/
def aerztlicheVerguetung (universitaetsaerztlichAvd mitwirkung kaAzgVoll : Bool) (teil gesamt : Nat) : Option Nat :=
  if !universitaetsaerztlichAvd then none else VBG.VerwaltungBezuege.aerztlicheVerguetung mitwirkung kaAzgVoll teil gesamt

example : aerztlicheVerguetung true true false 40 40 = some 55770 ∧ aerztlicheVerguetung true true true 40 40 = some 76130 ∧ aerztlicheVerguetung true true false 20 40 = some 27885 ∧
    aerztlicheVerguetung true false false 40 40 = none ∧ aerztlicheVerguetung false true false 40 40 = none := by decide

end AustrianLawLean.GehG.Abgeltungen
