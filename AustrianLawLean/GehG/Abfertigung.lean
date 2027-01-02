import AustrianLawLean.GehG.Grundsaetze

/-!
# Bundesbeamte: Abfertigung (§§ 26 und 27 GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 26 (`NOR40249892`), § 27 (`NOR40265640`).

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1 Abs 1), nicht Vertragsbedienstete (Abfertigung nach § 84 VBG), nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 26 Abs 1 GehG:** „Dem Beamten der ohne Anspruch auf einen laufenden Ruhegenuß aus dem Dienststand ausscheidet, gebührt eine Abfertigung.“
* **§ 26 Abs 2 GehG:** „Eine Abfertigung gebührt nicht,“ bei Lösung während der Probezeit, freiwilligem Austritt (außer Abs 3), Entlassung durch Disziplinarerkenntnis und
  Ausscheiden kraft Gesetzes oder durch Tod.
* **§ 26 Abs 3 Satz 2 GehG:** „Aus dem Anlaß seiner Eheschließung kann nur einer der beiden Ehegatten - und auch das nur einmal - die Abfertigung in Anspruch nehmen.“
* **§ 27 Abs 5 Satz 2 GehG:** „Der Anspruch auf Rückerstattung der Abfertigung verjährt nach drei Jahren ab der Aufnahme in ein Dienstverhältnis zu einer inländischen Gebietskörperschaft.“

§ 26 Abs 3 ist nach § 5 auf eingetragene Partnerinnen und Partner sinngemäß anzuwenden (`GehG.Grundsaetze.partnerschaftSinngemaess`).

## Rechtsprechung

Abgefragt (VwGH, nur Rechtssätze): § 26 (24 Treffer, die ersten 10 mit Text gelesen).
* **VwGH Ro 2023/12/0086 (ECLI:AT:VWGH:2026:RO2023120086.J07):** ‚Auch eine nach ASVG und APG bemessene Pension eines Beamten nach § 1 Abs 14 PG 1965 ist ein laufender Ruhegenuss; dann gebührt keine Abfertigung nach § 26 Abs 1‘
  (Umschreibung). Das Feld `laufenderRuhegenuss` meint daher jede laufende Ruhestandsleistung aus diesem Dienstverhältnis. Ebenso Ra 2026/12/0011 und Ro 2025/12/0025.

## Spannungen

**Bloße Wortlautfragen:**
* § 27 Abs 3: Die während des Ruhestands empfangenen Ruhegenüsse sind „in die Abfertigung gemäß Abs. 2 einzurechnen“; ob als Abzug oder anders, sagt der Text nicht. Das Modell gibt dafür keine Zahl.
* § 27 Abs 2: Unter drei Jahren ruhegenussfähiger Gesamtdienstzeit nennt der Text für die Fälle des § 26 Abs 3 keinen Betrag; das Modell gibt dann keinen aus.

## Annahmen

* Die Zeiten nach § 27 Abs 1 sind in Monaten angegeben; „bis zu drei Jahren“ schließt 36 Monate ein, ‚nach einer Dauer von 3 Jahren‘ meint 36 vollendete Monate.
* Beim Austritt wegen Eheschließung oder Geburt ist der Tag des Austritts maßgebend. Ob § 33 AVG (§ 1 DVG) den Ablauf eines Endtags am freien Tag verschiebt, ist bei einem Austritt nicht entschieden; zwischen beiden Enden ist das Ergebnis offen.
* Monatsbezug ist Eingabe in Cent.

## Nicht modelliert

* § 27 Abs 3 und Abs 5 Satz 1 (Zuständigkeit für die Feststellung).

@nicht-modelliert p27/abs3: Einrechnung der im Ruhestand empfangenen Ruhegenüsse: ob Abzug, sagt der Text nicht; Folge: für wiederaufgenommene Ruhestandsbeamte gibt die Bemessung keinen Betrag aus
@nicht-modelliert p27/abs5/satz1: Zuständigkeit für den Bescheid zur Rückerstattung; ohne Rechnung

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`: 137 Mutanten, 126 gültig, 124 getötet, 2 überlebt (Deckel 100 Prozent in `zaehlendeFremdmonate`, danach durch
ein Beispiel ergänzt). `rueckanspruchNichtVerjaehrt` reicht an `Grundsaetze.nichtVerjaehrt` weiter und hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 und 27 GehG (Abfertigung) | `gehg_abfertigung_definitiv_hoeher`, `gehg_abfertigung_abs3_mit_dienstzeit_nicht_kleiner`

namespace AustrianLawLean.GehG.Abfertigung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung

/-! ## Anspruch (§ 26) -/

/-- Wie das Dienstverhältnis endet. -/
inductive Ausscheidensart where
  | freiwilligerAustritt
  /-- § 26 Abs 2 lit a: Lösung während der Probezeit (durch den Dienstgeber). -/
  | loesungProbezeit
  /-- lit c. -/
  | disziplinarEntlassung
  /-- lit d. -/
  | kraftGesetzesOderTod
  /-- Anderes Ausscheiden aus dem Dienststand, etwa Kündigung nach der Probezeit. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 26 Abs 3 Z 1 bis 4: Der Anlass eines Austritts. -/
inductive Anlass where
  | eheschliessung (tag : Datum)
  /-- Z 2: eigenes, angenommenes oder in unentgeltliche Pflege übernommenes Kind, das beim Ausscheiden noch lebt (`lebt`). -/
  | geburt (tag : Datum) (lebt : Bool)
  /-- Z 3: Austritt vor Ablauf einer Karenz nach MSchG oder VKG. -/
  | karenz (vorAblauf : Bool)
  /-- Z 4: Austritt während einer Teilzeitbeschäftigung nach MSchG oder VKG oder Herabsetzung nach § 50b Abs 1 bis 5 BDG 1979. -/
  | teilzeit (waehrend : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- § 26 Abs 3 Z 1 und Z 2: Ist der Austritt am `austritt` innerhalb von sechs Monaten nach dem Anlass? Vor dem Anlass und am Tag des Anlasses ist die
    Lage nicht „nach“ dem Anlass (am selben Tag offen).
    @key p26/abs3/z1 @key p26/abs3/z2/satz1 -/
def innerhalbSechsMonate (anlass austritt : Datum) : Wertung :=
  if lt austritt anlass then .nein
  else if austritt = anlass then .offen
  else if le austritt (plusMonate anlass 6) then .ja
  else if le austritt (Grundlagen.Fristende.fristendeAvg33 (plusMonate anlass 6)) then .offen
  else .nein

example : innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧ innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = .nein ∧
    innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = .nein ∧ innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = .offen ∧
    innerhalbSechsMonate ⟨2027, 1, 15⟩ ⟨2027, 1, 16⟩ = .ja ∧
    innerhalbSechsMonate ⟨2026, 12, 13⟩ ⟨2027, 6, 14⟩ = .offen ∧ innerhalbSechsMonate ⟨2026, 12, 13⟩ ⟨2027, 6, 15⟩ = .nein := by decide +kernel

/-- § 26 Abs 3 Z 1 bis 4: Liegt ein Tatbestand des Abs 3 vor (freiwilliger Austritt vorausgesetzt)?
    @key p26/abs3/z2/lita @key p26/abs3/z2/litb @key p26/abs3/z2/litc @key p26/abs3/z2/s1 @key p26/abs3/z3 @key p26/abs3/z4 -/
def anlassErfuellt (a : Anlass) (austritt : Datum) : Wertung :=
  match a with
  | .eheschliessung t => innerhalbSechsMonate t austritt
  | .geburt t lebt => if lebt then innerhalbSechsMonate t austritt else .nein
  | .karenz v => if v then .ja else .nein
  | .teilzeit w => if w then .ja else .nein
  | .keiner => .nein

example : anlassErfuellt (.eheschliessung ⟨2027, 1, 1⟩) ⟨2027, 2, 1⟩ = .ja ∧ anlassErfuellt (.geburt ⟨2027, 1, 1⟩ true) ⟨2027, 2, 1⟩ = .ja ∧
    anlassErfuellt (.geburt ⟨2027, 1, 1⟩ false) ⟨2027, 2, 1⟩ = .nein ∧ anlassErfuellt (.karenz true) ⟨2027, 2, 1⟩ = .ja ∧
    anlassErfuellt (.karenz false) ⟨2027, 2, 1⟩ = .nein ∧ anlassErfuellt (.teilzeit true) ⟨2027, 2, 1⟩ = .ja ∧
    anlassErfuellt (.teilzeit false) ⟨2027, 2, 1⟩ = .nein ∧ anlassErfuellt .keiner ⟨2027, 2, 1⟩ = .nein := by decide +kernel

/-- § 26 Abs 3 Satz 4 und 5: Geht der eigene Anspruch dem des anderen (Ehe- bzw. Elternteil mit Dienstverhältnis zu einer inländischen Gebietskörperschaft) vor?
    Der früher entstandene geht vor; bei gleichzeitigem Entstehen im Fall der Z 1 der ältere Ehegatte, in den Fällen der Z 2 die Mutter (Adoptiv-, Pflegemutter).
    `aelterBzwMutter`: Ich bin der ältere Ehegatte (Z 1) oder die Mutter (Z 2). `none`: der andere hat keinen Anspruch.
    @key p26/abs3/s1/satz4 @key p26/abs3/s1/satz5 -/
def eigenerAnspruchGehtVor (eigen : Datum) (anderer : Option Datum) (aelterBzwMutter : Bool) : Bool :=
  match anderer with
  | none => true
  | some a => lt eigen a || (eigen = a && aelterBzwMutter)

example : eigenerAnspruchGehtVor ⟨2027, 1, 1⟩ none false = true ∧ eigenerAnspruchGehtVor ⟨2027, 1, 1⟩ (some ⟨2027, 1, 2⟩) false = true ∧
    eigenerAnspruchGehtVor ⟨2027, 1, 2⟩ (some ⟨2027, 1, 1⟩) true = false ∧ eigenerAnspruchGehtVor ⟨2027, 1, 1⟩ (some ⟨2027, 1, 1⟩) true = true ∧
    eigenerAnspruchGehtVor ⟨2027, 1, 1⟩ (some ⟨2027, 1, 1⟩) false = false := by decide

/-- Der Sachverhalt beim Ausscheiden. -/
structure Ausscheiden where
  beamtin : Bool
  /-- Anspruch auf laufende Ruhestandsleistung, auch eine nach ASVG/APG bemessene nach § 1 Abs 14 PG 1965 (VwGH Ro 2023/12/0086). -/
  laufenderRuhegenuss : Bool
  art : Ausscheidensart
  anlass : Anlass
  austritt : Datum
  /-- Die Austretende ist (noch) in der Probezeit. -/
  inProbezeit : Bool
  /-- Für dieselbe Eheschließung oder dasselbe Kind wurde die Abfertigung schon in Anspruch genommen (auch vom Ehe- oder Elternteil). -/
  schonBezogen : Bool
  /-- Beim Austritt besteht ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft. -/
  weiteresDienstverhaeltnis : Bool
  /-- Anspruch des Ehe- oder Elternteils geht vor (siehe `eigenerAnspruchGehtVor`). -/
  andererGehtVor : Bool
  deriving DecidableEq, Repr

/-- Beamtin ohne Ruhegenussanspruch, freiwillig ausgetreten, ein Monat nach der Geburt. -/
def musterAusscheiden : Ausscheiden :=
  ⟨true, false, .freiwilligerAustritt, .geburt ⟨2027, 1, 1⟩ true, ⟨2027, 2, 1⟩, false, false, false, false⟩

/-- Nach welcher Bemessung die Abfertigung zusteht. -/
inductive Anspruch where
  /-- Nach § 26 Abs 1, Bemessung nach § 27 Abs 1. -/
  | nachAbs1
  /-- Nach § 26 Abs 3, Bemessung nach § 27 Abs 2. -/
  | nachAbs3
  | kein
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1 bis 3: Gebührt eine Abfertigung? Beim freiwilligen Austritt nur nach Abs 3; dort verbrauchen Z 1 und Z 2 den Anspruch je Ehe bzw. Kind und
    sind bei weiterem Dienstverhältnis oder vorgehendem Anspruch ausgeschlossen. Ein Abs-3-Austritt in der Probezeit ist offen. Nicht Beamte: offen.
    @key p26/abs1 @key p26/abs2/satz1 @key p26/abs2/lita @key p26/abs2/litb @key p26/abs2/litc @key p26/abs2/litd @key p26/abs3/satz1
    @key p26/abs3/s1/satz1 @key p26/abs3/s1/satz2 @key p26/abs3/s1/satz3 @key p26/abs3/s1/satz6 -/
def anspruch (f : Ausscheiden) : Anspruch :=
  if !f.beamtin then .offen
  else match f.art with
    | .loesungProbezeit | .disziplinarEntlassung | .kraftGesetzesOderTod => .kein
    | .sonstiges => if f.laufenderRuhegenuss then .kein else .nachAbs1
    | .freiwilligerAustritt =>
      match anlassErfuellt f.anlass f.austritt with
      | .nein => .kein
      | w =>
        let ziffer1oder2 := match f.anlass with | .eheschliessung _ | .geburt _ _ => true | _ => false
        if ziffer1oder2 && (f.schonBezogen || f.weiteresDienstverhaeltnis || f.andererGehtVor) then .kein
        else if f.inProbezeit || f.laufenderRuhegenuss || w = .offen then .offen
        else .nachAbs3

example : anspruch musterAusscheiden = .nachAbs3 ∧ anspruch { musterAusscheiden with anlass := .keiner } = .kein ∧
    anspruch { musterAusscheiden with art := .sonstiges } = .nachAbs1 ∧ anspruch { musterAusscheiden with art := .sonstiges, laufenderRuhegenuss := true } = .kein ∧
    anspruch { musterAusscheiden with art := .loesungProbezeit } = .kein ∧ anspruch { musterAusscheiden with art := .disziplinarEntlassung } = .kein ∧
    anspruch { musterAusscheiden with art := .kraftGesetzesOderTod } = .kein ∧ anspruch { musterAusscheiden with schonBezogen := true } = .kein ∧
    anspruch { musterAusscheiden with weiteresDienstverhaeltnis := true } = .kein ∧ anspruch { musterAusscheiden with andererGehtVor := true } = .kein ∧
    anspruch { musterAusscheiden with anlass := .karenz true, schonBezogen := true } = .nachAbs3 ∧
    anspruch { musterAusscheiden with anlass := .teilzeit true, weiteresDienstverhaeltnis := true } = .nachAbs3 ∧
    anspruch { musterAusscheiden with anlass := .eheschliessung ⟨2027, 1, 1⟩ } = .nachAbs3 ∧
    anspruch { musterAusscheiden with anlass := .eheschliessung ⟨2026, 1, 1⟩ } = .kein ∧
    anspruch { musterAusscheiden with inProbezeit := true } = .offen ∧ anspruch { musterAusscheiden with laufenderRuhegenuss := true } = .offen ∧
    anspruch { musterAusscheiden with anlass := .geburt ⟨2027, 2, 1⟩ true } = .offen ∧ anspruch { musterAusscheiden with beamtin := false } = .offen := by decide +kernel

/-! ## Bemessung (§ 27) -/

/-- § 27 Abs 1: Vielfaches des Monatsbezugs außerhalb des § 26 Abs 3. Provisorisch (nach der Probezeit): bis drei Jahre anrechenbare Dienstzeit das
    Einfache, darüber das Doppelte; definitiv: bis fünf Jahre das Neunfache, darüber das Achtzehnfache.
    @key p27/abs1/satz1 @key p27/abs1/z1/satz1 @key p27/abs1/z1/lita @key p27/abs1/z1/litb @key p27/abs1/z2/satz1 @key p27/abs1/z2/lita
    @key p27/abs1/z2/litb -/
def faktorAbs1 (definitiv : Bool) (monate : Nat) : Nat :=
  if definitiv then (if monate ≤ 60 then 9 else 18) else (if monate ≤ 36 then 1 else 2)

example : faktorAbs1 false 36 = 1 ∧ faktorAbs1 false 37 = 2 ∧ faktorAbs1 true 60 = 9 ∧ faktorAbs1 true 61 = 18 := by decide

/-- § 27 Abs 2: Vielfaches in den Fällen des § 26 Abs 3 nach der ruhegenussfähigen Gesamtdienstzeit in Monaten. `none`: unter drei Jahren nennt der Text keines.
    @key p27/abs2 -/
def faktorAbs2 (monate : Nat) : Option Nat :=
  if 300 ≤ monate then some 12 else if 240 ≤ monate then some 9 else if 180 ≤ monate then some 6 else if 120 ≤ monate then some 4
  else if 60 ≤ monate then some 3 else if 36 ≤ monate then some 2 else none

example : faktorAbs2 35 = none ∧ faktorAbs2 36 = some 2 ∧ faktorAbs2 59 = some 2 ∧ faktorAbs2 60 = some 3 ∧ faktorAbs2 119 = some 3 ∧ faktorAbs2 120 = some 4 ∧
    faktorAbs2 179 = some 4 ∧ faktorAbs2 180 = some 6 ∧ faktorAbs2 239 = some 6 ∧ faktorAbs2 240 = some 9 ∧ faktorAbs2 299 = some 9 ∧ faktorAbs2 300 = some 12 := by decide

/-- § 27 Abs 1 und 2: Die Abfertigung in Cent. `monate`: die nach § 27 maßgebende Dienstzeit (Abs 2a beachten); `warImRuhestand`: wieder in den Dienststand
    aufgenommener Ruhestandsbeamter (Abs 3, Betrag nicht modelliert). `none`: kein Betrag.
    @key p27/abs1/satz1 @key p27/abs2 -/
def betrag (a : Anspruch) (definitiv warImRuhestand : Bool) (monate monatsbezug : Nat) : Option Nat :=
  match a with
  | .nachAbs1 => some (faktorAbs1 definitiv monate * monatsbezug)
  | .nachAbs3 => if warImRuhestand then none else (faktorAbs2 monate).map (· * monatsbezug)
  | .kein => some 0
  | .offen => none

example : betrag .nachAbs1 true false 61 300000 = some 5400000 ∧ betrag .nachAbs3 false false 120 300000 = some 1200000 ∧
    betrag .nachAbs3 false true 120 300000 = none ∧ betrag .nachAbs3 false false 35 300000 = none ∧ betrag .kein false false 999 300000 = some 0 ∧
    betrag .offen true false 999 300000 = none ∧ betrag .nachAbs1 false true 12 300000 = some 300000 := by decide

/-- Befund: Außerhalb des § 26 Abs 3 ist die Abfertigung eines definitiven Beamten nie niedriger als die eines provisorischen bei gleicher Dienstzeit. -/
theorem gehg_abfertigung_definitiv_hoeher (m b : Nat) : faktorAbs1 false m * b ≤ faktorAbs1 true m * b := by
  refine Nat.mul_le_mul_right _ ?_
  unfold faktorAbs1
  split <;> split <;> simp <;> split <;> omega

/-- Befund: Nach § 26 Abs 3 sinkt das Vielfache mit längerer Dienstzeit nicht (Stichproben an allen Schwellen). -/
theorem gehg_abfertigung_abs3_mit_dienstzeit_nicht_kleiner :
    ([36, 59, 60, 119, 120, 179, 180, 239, 240, 299, 300].map faktorAbs2) =
      [some 2, some 2, some 3, some 3, some 4, some 4, some 6, some 6, some 9, some 9, some 12] := by decide

/-! ## Besoldungsdienstalter statt Gesamtdienstzeit (§ 27 Abs 2a) -/

/-- Eine Dienstzeit aus einem anderen Dienstverhältnis. -/
structure Fremdzeit where
  monate : Nat
  /-- Für den Ruhegenuss angerechnet, mit Anwartschaft oder Anspruch auf Ruhegenuss aus jenem Dienstverhältnis. -/
  ruhegenussGesperrt : Bool
  /-- Das andere Dienstverhältnis dauert noch an, sein Ende hat einen Abfertigungsanspruch erlöschen lassen, oder es wurde ein BMSVG-Beitrag geleistet. -/
  andauertErloschenOderBmsvg : Bool
  /-- Prozent der dort erhaltenen Abfertigung, die nicht rückerstattet wurden (0: keine erhalten oder vollständig rückerstattet, auch nach Abs 4). -/
  nichtRueckerstattetProzent : Nat
  deriving DecidableEq, Repr

/-- Eine unbelastete Fremdzeit. -/
def musterFremdzeit : Fremdzeit := ⟨60, false, false, 0⟩

/-- § 27 Abs 2a: Für Beamte nach § 1 Abs 14 erster Satz PG 1965 zählt statt der ruhegenussfähigen Gesamtdienstzeit das Besoldungsdienstalter; von Zeiten aus
    anderen Dienstverhältnissen zählen in Monaten nur die nach Z 1 bis 3 nicht ausgeschlossenen Teile (Z 3: Teilausmaß bei Teilrückerstattung).
    @key p27/abs2a/satz1 @key p27/abs2a/satz2 @key p27/abs2a/z1 @key p27/abs2a/z2 @key p27/abs2a/z3/satz1 @key p27/abs2a/z3/satz2 -/
def zaehlendeFremdmonate (f : Fremdzeit) : Nat :=
  if f.ruhegenussGesperrt || f.andauertErloschenOderBmsvg then 0 else f.monate * (100 - min f.nichtRueckerstattetProzent 100) / 100

example : zaehlendeFremdmonate musterFremdzeit = 60 ∧ zaehlendeFremdmonate { musterFremdzeit with ruhegenussGesperrt := true } = 0 ∧
    zaehlendeFremdmonate { musterFremdzeit with andauertErloschenOderBmsvg := true } = 0 ∧
    zaehlendeFremdmonate { musterFremdzeit with nichtRueckerstattetProzent := 25 } = 45 ∧
    zaehlendeFremdmonate { musterFremdzeit with nichtRueckerstattetProzent := 100 } = 0 ∧
    zaehlendeFremdmonate { musterFremdzeit with nichtRueckerstattetProzent := 200 } = 0 ∧
    zaehlendeFremdmonate { musterFremdzeit with monate := 200, nichtRueckerstattetProzent := 25 } = 150 ∧
    zaehlendeFremdmonate { musterFremdzeit with monate := 200, nichtRueckerstattetProzent := 100 } = 0 := by decide

/-! ## Rückerstattung (§ 27 Abs 4 und 5) -/

/-- § 27 Abs 4: Wer nach § 26 Abs 3 ausgetreten ist und innerhalb von sechs Monaten in ein öffentlich-rechtliches Dienstverhältnis zu einer inländischen
    Gebietskörperschaft aufgenommen wird, hat die erhaltene Abfertigung zurückzuerstatten. Vertragsverhältnisse und eine Aufnahme vor dem Ende nennt der Satz nicht (`offen`).
    @key p27/abs4 -/
def rueckzuerstatten (nachAbs3Erhalten oeffentlichRechtlich : Bool) (ende aufnahme : Datum) : Wertung :=
  if !nachAbs3Erhalten || !oeffentlichRechtlich || lt aufnahme ende then .offen
  else if le aufnahme (plusMonate ende 6) then .ja else .nein

example : rueckzuerstatten true true ⟨2027, 1, 31⟩ ⟨2027, 7, 31⟩ = .ja ∧ rueckzuerstatten true true ⟨2027, 1, 31⟩ ⟨2027, 8, 1⟩ = .nein ∧
    rueckzuerstatten true true ⟨2027, 1, 31⟩ ⟨2027, 1, 30⟩ = .offen ∧ rueckzuerstatten true true ⟨2027, 1, 31⟩ ⟨2027, 1, 31⟩ = .ja ∧
    rueckzuerstatten true false ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ = .offen ∧ rueckzuerstatten false true ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ = .offen := by decide

/-- § 27 Abs 5 Satz 2 und 3: Der Rückerstattungsanspruch verjährt nach drei Jahren ab der Aufnahme; § 13b Abs 4 (Hemmung und Unterbrechung) gilt sinngemäß und ist
    Eingabe. `ja`: noch nicht verjährt.
    @key p27/abs5/satz2 @key p27/abs5/satz3 -/
def rueckanspruchNichtVerjaehrt (aufnahme geltendGemacht : Datum) (hemmungOderUnterbrechung : Wertung) : Wertung :=
  GehG.Grundsaetze.nichtVerjaehrt aufnahme geltendGemacht hemmungOderUnterbrechung

example : rueckanspruchNichtVerjaehrt ⟨2027, 1, 1⟩ ⟨2029, 12, 1⟩ .nein = .ja ∧ rueckanspruchNichtVerjaehrt ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ .nein = .nein ∧
    rueckanspruchNichtVerjaehrt ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ .ja = .offen := by decide +kernel

end AustrianLawLean.GehG.Abfertigung
