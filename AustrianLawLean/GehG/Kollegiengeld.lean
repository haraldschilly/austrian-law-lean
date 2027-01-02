import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# GehG 1956 §§ 51, 51a, 52: Kollegiengeldabgeltung und Lehrzulage an Universitäten

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 51 (`NOR40168439`),
§ 51a (`NOR40168440`), § 52 (`NOR40274371`).

Zitate:
* **§ 51 Abs 2 GehG:** „Der Grundbetrag von 3 973,2 Euro gebührt für eine tatsächliche Lehrtätigkeit von acht Semesterstunden (§ 155 Abs. 10 BDG 1979).
  Dieser Betrag erhöht sich mit 1. Oktober 2002 und jeweils mit 1. Oktober der folgenden Jahre um den Prozentsatz, um den das Gehalt der Gehaltsstufe 2
  der Dienstklasse V eines Beamten der Allgemeinen Verwaltung bzw. der Referenzbetrag nach § 3 Abs. 4, einschließlich einer allfälligen
  Teuerungszulage, in dem dem jeweiligen 1. Oktober vorangegangenen Jahr angestiegen ist.“
* **§ 51a Abs 3 GehG:** „Für eine Lehrtätigkeit von weniger als zwölf Semesterstunden gebührt keine Kollegiengeldabgeltung. Abs. 2 Z 7 ist auf
  Universitätsdozenten nicht anzuwenden.“
* **§ 52 Abs 2 GehG:** „Mit dieser Dienstzulage sind die ersten beiden Semesterstunden der Lehrtätigkeit gemäß § 180b Abs. 3 und 5 BDG 1979 abgegolten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Personenkreis: §§ 51, 51a Universitätsprofessorinnen und -professoren (§ 154 lit a BDG) und Universitätsdozentinnen und -dozenten (lit b), § 52
Universitätsassistentinnen und -assistenten (lit c), jeweils Bundesbeamte. Nicht Vertragsbedienstete (`VBG.Vertragsdozenten`).
Semesterstunden in Hundertstel (`800` = acht Stunden), Beträge in Cent.

## Rechtsprechung

Abgefragt (VwGH, Norm): §§ 51 (32 Treffer, 10 Rechtssätze gelesen), 51a (2, Kopfdaten), 52 (2, Kopfdaten). Justiz und VfGH nicht abgefragt.

* **VwGH 2005/12/0002 (auch 2005/12/0003):** Bei der Abrechnung nach § 51 sind auch Bruchteile von Semesterstunden zu berücksichtigen; das Modell
  rechnet in Hundertsteln.
* **VwGH 99/12/0255:** Die Abgeltung gebührt nur für Lehrveranstaltungen im Rahmen der Lehrbefugnis; Eingabe (`imRahmenDerBefugnis`). Lehre zu einer
  älteren Fassung des § 51.
* **VwGH 2004/12/0037:** Wer in einem wissenschaftlichen Nominalfach zusätzlich mit künstlerischen Lehrveranstaltungen betraut wurde, hatte
  (ältere Fassung) keinen zweiten Anspruch nach § 51a; die heutigen Abs 12 bis 16 regeln die Zuordnung, gerechnet in `zuordnung`.

## Spannungen

**Wortlaut:** § 51a Abs 3 nimmt Abs 2 Z 7 („ab 24 Semesterstunden“) für Dozenten aus, und Z 6 reicht nur bis 23: für Dozenten ab 24 Stunden
nennt der Text keinen Betrag. Das Modell gibt `none`. Zwischen den Stufen (etwa 13,5 Stunden) nennt Abs 2 ebenfalls keinen Betrag (`none`).

**Wortlaut:** § 52 Abs 2 sagt, welche Stunden die Lehrzulage abgilt, nur für § 180b Abs 3 und 5; Abs 1 verlangt mindestens zwei Stunden nach
Abs 3, 5 und 7. Bei weniger als zwei Stunden nach Abs 3 und 5 ist offen, welche Stunden abgegolten und welche „weitere“ sind.

## Befunde

* Die Kollegiengeldabgeltung kennt Zu- und Abschläge je Semesterstunde und einen Deckel von 140 % (Professoren) bzw. 120 % (Dozenten)
  (`gehg_kg_zu_und_abschlag`).

## Annahmen

* Die Beträge der §§ 51, 51a und 52 Abs 3, 4 steigen nach dem Text jährlich; ob die Zahlen im Text den geltenden Stand wiedergeben, sagt er nicht.
  Der geltende Betrag ist Eingabe; die Textbeträge stehen als eigene Konstanten.
* Bei § 51 Abs 6 wird der für die übernommene Lehrtätigkeit errechnete Betrag im Verhältnis der erfüllten zur übernommenen Lehre gekürzt.

## Nicht modelliert

* Die Erhöhung der Beträge zum 1. Oktober (aus der Entwicklung des Referenzbetrags) wird nicht selbst gerechnet.
@nicht-modelliert p51/abs2/satz2, p51a/abs2/satz2, p51a/abs16/satz2, p52/abs8: jährliche Erhöhung um den Prozentsatz der Gehaltsentwicklung; Folge: die geltenden Beträge sind Eingabe
@nicht-modelliert p52/abs1/satz3: § 49 Abs 2 bleibt unberührt; die Dienstzulage rechnet `GehG.Universitaetsgehalt`
@nicht-modelliert p51/abs10a, p51a/abs10a: Übergang zu Lehraufträgen bis 31. Dezember 2003; die Auslaufregel ist in `lehrauftragAbgeltung` als Datum gerechnet, die alte Bemessung nicht

Mutation (`tools/mutiere.py`): 17 Überlebende im ersten Lauf, durch Beispiele getötet, soweit unterscheidbar. Gleichwertig bleiben:
`stunden < 800` → `< 801` und `≤ 800` (beide Zweige geben bei 800 den Faktor 100000), `2400 ≤` → `2401 ≤` und `<` (bei 2400 gibt auch der
Rechenzweig die Zeile 6), `- 1199`, `/ 199` und `+ 1200` in `staffel` (im erreichbaren Bereich derselbe Wert), `nichtPersoenlich` mit
`anteiligeStunden` statt `gekuerzt` (gleiche Rechnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 51a, 52 GehG 1956, VwGH 2005/12/0002, 99/12/0255, 2004/12/0037 | `gehg_kg_zu_und_abschlag`, `gehg_kg_kunst_staffel`

namespace AustrianLawLean.GehG.Kollegiengeld

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-- Universitätsprofessor (lit a) oder Universitätsdozent (lit b). -/
inductive Rang
  | professor | dozent
  deriving DecidableEq, Repr

/-! ## Wissenschaftliche Fächer (§ 51) -/

/-- § 51 Abs 2: Grundbetrag laut Text in Cent (je Semester, für acht Semesterstunden). -/
def textGrundbetrag : Nat := 397320

/-- § 51 Abs 1 bis 4: Kollegiengeldabgeltung je Semester in Cent (ab-, aufgerundet) aus dem geltenden Grundbetrag `grund` für `stunden`
    (Hundertstel-Semesterstunden) tatsächlicher Lehrtätigkeit: 10 % Zuschlag je Stunde über acht, 12,5 % Abschlag je fehlender Stunde, unter drei
    Stunden nichts, höchstens 140 % (Professoren) bzw. 120 % (Dozenten). `imRahmenDerBefugnis`: die Lehre fällt in die Lehrbefugnis. Ohne
    Lehrveranstaltung im Semester (`stunden` 0) nichts. `mindestens3` = false unterdrückt die Untergrenze (§ 51a Abs 15 Satz 2).
    @key p51/abs1 @key p51/abs2/satz1 @key p51/abs3/satz1 @key p51/abs3/satz2 @key p51/abs4/satz1 @key p51/abs4/satz2 -/
def kollegiengeld (r : Rang) (imRahmenDerBefugnis mindestens3 : Bool) (grund stunden : Nat) : Nat × Nat :=
  if !imRahmenDerBefugnis || stunden = 0 || (mindestens3 && stunden < 300) then (0, 0)
  else
    let deckel := if r = .professor then 140000 else 120000
    let faktor := if stunden < 800 then 100000 - (800 - stunden) * 125 else min (100000 + (stunden - 800) * 100) deckel
    abUndAuf (grund * faktor) 100000

/-- § 51 Abs 6: Bei nicht vollständig erfüllter Lehrtätigkeit anteilig gekürzt (`erfuellt` von `uebernommen` Stunden); `none`: unmöglich.
    @key p51/abs6 @key p51a/abs6 -/
def gekuerzt (betrag erfuellt uebernommen : Nat) : Option (Nat × Nat) :=
  if uebernommen = 0 || uebernommen < erfuellt then none else some (abUndAuf (betrag * erfuellt) uebernommen)

/-- § 51 Abs 7: Durchschnitt der anrechenbaren Semesterstunden beider Semester, ab- und aufgerundet auf Hundertstel. @key p51/abs7 @key p51a/abs7
    @key p52/abs6 -/
def durchschnitt (winter sommer : Nat) : Nat × Nat := abUndAuf (winter + sommer) 2

/-- § 51 Abs 5: Gemeinsam abgehaltene Lehrveranstaltungen zählen anteilig (`anteil` von `teile`). @key p51/abs5 @key p51a/abs4 -/
def anteiligeStunden (stunden anteil teile : Nat) : Option (Nat × Nat) :=
  if teile = 0 || teile < anteil then none else some (abUndAuf (stunden * anteil) teile)

/-- § 51 Abs 8 und 9: Anrechenbare Stunden an der eigenen Universität: die festgesetzten (§ 165 Abs 4 BDG bei Professoren, § 172a bei Dozenten),
    andere nur bis zwei; an einer anderen Universität nur bei Bedarf nach den Studienvorschriften mit dessen Bestätigung durch das zuständige Organ.
    @key p51/abs8/satz1 @key p51/abs8/satz2 @key p51/abs9/satz1 @key p51/abs9/satz2 @key p51a/abs8/satz1 @key p51a/abs8/satz2
    @key p51a/abs9/satz1 @key p51a/abs9/satz2 -/
def anrechenbareStunden (festgesetzt andereEigene fremd : Nat) (bedarfBestaetigt : Bool) : Nat :=
  festgesetzt + min andereEigene 200 + if bedarfBestaetigt then fremd else 0

/-- § 51 Abs 10 und § 51a Abs 10: Lehraufträge einer anderen Fakultät oder Universität: Abgeltung nur, wenn sie eine vorübergehend unbesetzte
    Professur vertreten und die gesamte Lehrtätigkeit mehr als die Schwelle erreicht (Professor 12 bzw. 25, Dozent 10 bzw. 23 Semesterstunden,
    § 51 / § 51a). Anwendbar nur auf bis 31. Dezember 2003 erteilte Lehraufträge (Abs 10a); für spätere sagt der Paragraf nichts (offen).
    @key p51/abs10 @key p51a/abs10 -/
def lehrauftragAbgeltung (r : Rang) (kunst : Bool) (erteilt : Datum) (vertretungUnbesetzt : Bool) (gesamtStunden : Nat) : Wertung :=
  if lt ⟨2003, 12, 31⟩ erteilt then .offen
  else
    let schwelle := match r, kunst with
      | .professor, false => 1200 | .dozent, false => 1000 | .professor, true => 2500 | .dozent, true => 2300
    Wertung.ofBool (vertretungUnbesetzt && decide (schwelle < gesamtStunden))

/-- § 51 Abs 11 und § 51a Abs 11: Eine bis 28. Februar 1998 zuerkannte höhere Abgeltung (`zuschlag`) darf zusammen mit der nach den Abs 1 bis 8
    und 10 (`regel`) 8 047,90 € je Semester nicht übersteigen. @key p51/abs11 @key p51a/abs11 -/
def mitZuschlag (zuschlag regel : Nat) : Nat := min (zuschlag + regel) 804790

/-- Befund: Acht Stunden geben den Grundbetrag, jede weitere 10 % bis zum Deckel, fehlende Stunden kosten 12,5 %, unter drei Stunden nichts. -/
theorem gehg_kg_zu_und_abschlag :
    kollegiengeld .professor true true 100000 800 = (100000, 100000) ∧ kollegiengeld .professor true true 100000 900 = (110000, 110000) ∧
    kollegiengeld .professor true true 100000 1200 = (140000, 140000) ∧ kollegiengeld .professor true true 100000 1300 = (140000, 140000) ∧
    kollegiengeld .dozent true true 100000 1000 = (120000, 120000) ∧ kollegiengeld .dozent true true 100000 1100 = (120000, 120000) ∧
    kollegiengeld .professor true true 100000 700 = (87500, 87500) ∧ kollegiengeld .professor true true 100000 300 = (37500, 37500) ∧
    kollegiengeld .professor true true 100000 299 = (0, 0) := by decide

example : kollegiengeld .professor true false 100000 100 = (12500, 12500) ∧ kollegiengeld .professor false true 100000 800 = (0, 0) ∧
    kollegiengeld .professor true false 100000 0 = (0, 0) ∧ kollegiengeld .professor true true 100001 801 = (100101, 100102) ∧
    kollegiengeld .professor true true textGrundbetrag 800 = (397320, 397320) ∧ gekuerzt 100000 300 400 = some (75000, 75000) ∧
    gekuerzt 100001 1 3 = some (33333, 33334) ∧ gekuerzt 100000 500 400 = none ∧ gekuerzt 100000 0 0 = none ∧
    durchschnitt 700 801 = (750, 751) ∧ anteiligeStunden 300 1 2 = some (150, 150) ∧ anteiligeStunden 300 3 2 = none ∧
    anteiligeStunden 300 0 0 = none := by decide

example : anrechenbareStunden 600 300 200 true = 1000 ∧ anrechenbareStunden 600 100 200 false = 700 ∧
    lehrauftragAbgeltung .professor false ⟨2003, 12, 31⟩ true 1201 = .ja ∧ lehrauftragAbgeltung .professor false ⟨2003, 12, 31⟩ true 1200 = .nein ∧
    lehrauftragAbgeltung .professor false ⟨2003, 12, 31⟩ false 1300 = .nein ∧ lehrauftragAbgeltung .dozent false ⟨2000, 1, 1⟩ true 1001 = .ja ∧
    lehrauftragAbgeltung .professor true ⟨2000, 1, 1⟩ true 2501 = .ja ∧ lehrauftragAbgeltung .professor true ⟨2000, 1, 1⟩ true 2500 = .nein ∧
    lehrauftragAbgeltung .dozent true ⟨2000, 1, 1⟩ true 2301 = .ja ∧ lehrauftragAbgeltung .dozent true ⟨2000, 1, 1⟩ true 2300 = .nein ∧
    lehrauftragAbgeltung .professor false ⟨2004, 1, 1⟩ true 2000 = .offen ∧ mitZuschlag 400000 500000 = 804790 ∧
    mitZuschlag 100000 200000 = 300000 := by decide

example : kollegiengeld .professor true false 100000 1 = (125, 125) ∧ kollegiengeld .professor true true 100000 799 = (99875, 99875) ∧
    gekuerzt 100 5 5 = some (100, 100) ∧ anteiligeStunden 300 2 2 = some (300, 300) ∧ anteiligeStunden 300 2 3 = some (200, 200) ∧
    lehrauftragAbgeltung .dozent false ⟨2000, 1, 1⟩ true 1000 = .nein := by decide

/-! ## Künstlerische Fächer (§ 51a) -/

/-- § 51a Abs 2 Satz 1 Z 1 bis 7: Textbeträge in Cent für 12–13, 14–15, 16–17, 18–19, 20–21, 22–23 und ab 24 Semesterstunden. -/
def textBetraegeKunst : List Nat := [139070, 278110, 333740, 389370, 444990, 500610, 556250]

/-- Die Zeile der Staffel (0 bis 6) für `stunden` (Hundertstel); `none`: zwischen zwei Zeilen genannten Werten. -/
def staffel (stunden : Nat) : Option Nat :=
  if 2400 ≤ stunden then some 6
  else if stunden < 1200 then none
  else if (stunden - 1200) % 200 ≤ 100 then some ((stunden - 1200) / 200)
  else none

example : staffel 1199 = none ∧ staffel 1300 = some 0 ∧ staffel 1301 = none ∧ staffel 2399 = none := by decide

/-- § 51a Abs 1 bis 3: Abgeltung für persönlich abgehaltene künstlerische Lehrveranstaltungen aus den geltenden Beträgen `betraege` (Reihenfolge der
    Z 1 bis 7). Unter zwölf Stunden 0; für Dozenten entfällt Z 7 (ab 24 Stunden `none`); zwischen den Stufen `none`.
    @key p51a/abs1 @key p51a/abs2/satz1 @key p51a/abs3 -/
def kunstabgeltung (r : Rang) (persoenlich : Bool) (betraege : List Nat) (stunden : Nat) : Option Nat :=
  if !persoenlich || stunden < 1200 then some 0
  else match staffel stunden with
    | some 6 => if r = .dozent then none else betraege[6]?
    | some i => betraege[i]?
    | none => none

/-- Befund: Die Staffel beginnt bei zwölf Stunden, Dozenten erreichen höchstens die Stufe für 22 bis 23 Stunden. -/
theorem gehg_kg_kunst_staffel :
    kunstabgeltung .professor true textBetraegeKunst 1199 = some 0 ∧ kunstabgeltung .professor true textBetraegeKunst 1200 = some 139070 ∧
    kunstabgeltung .professor true textBetraegeKunst 2400 = some 556250 ∧ kunstabgeltung .dozent true textBetraegeKunst 2300 = some 500610 ∧
    kunstabgeltung .dozent true textBetraegeKunst 2400 = none := by decide

example : kunstabgeltung .professor true textBetraegeKunst 1300 = some 139070 ∧ kunstabgeltung .professor true textBetraegeKunst 1350 = none ∧
    kunstabgeltung .professor true textBetraegeKunst 1400 = some 278110 ∧ kunstabgeltung .professor true textBetraegeKunst 1700 = some 333740 ∧
    kunstabgeltung .professor true textBetraegeKunst 1900 = some 389370 ∧ kunstabgeltung .professor true textBetraegeKunst 2100 = some 444990 ∧
    kunstabgeltung .professor true textBetraegeKunst 2200 = some 500610 ∧ kunstabgeltung .professor false textBetraegeKunst 2000 = some 0 ∧
    staffel 100 = none := by decide

/-- § 51a Abs 5: Gemeinsam mit Bundes- oder Vertragslehrern, Universitätsassistenten oder Lehrbeauftragten abgehaltene Lehrveranstaltungen des
    künstlerischen Gesamtkonzepts zählen zur Hälfte (ab-, aufgerundet). @key p51a/abs5 -/
def halbeStunden (stunden : Nat) (gemeinsamMitLehrperson : Bool) : Nat × Nat :=
  if gemeinsamMitLehrperson then abUndAuf stunden 2 else (stunden, stunden)

/-- Fach einer Lehrveranstaltung: künstlerisch (zentrales oder anderes) oder wissenschaftlich. -/
inductive Fachart
  | kuenstlerisch | wissenschaftlich
  deriving DecidableEq, Repr

/-- § 51a Abs 12 bis 14: Künstlerische Lehrveranstaltungen zählen nach § 51a, wissenschaftliche (und künstlerisch-wissenschaftliche) nach § 51, auch
    außerhalb des Nominalfachs. @key p51a/abs12 @key p51a/abs13 @key p51a/abs14 -/
def zuordnung (f : Fachart) : String := match f with | .kuenstlerisch => "§ 51a" | .wissenschaftlich => "§ 51"

/-- § 51a Abs 15: Bei gemischter Lehre gebührt die Abgeltung nach § 51a nur mit mindestens zwölf künstlerischen Stunden; dann gilt für die
    wissenschaftliche Lehre die Untergrenze von drei Stunden (§ 51 Abs 4 Satz 2) nicht. Ergebnis: Anspruch nach § 51a und Untergrenze.
    @key p51a/abs15/satz1 @key p51a/abs15/satz2 -/
def gemischt (kuenstlerischeStunden : Nat) : Bool × Bool := if 1200 ≤ kuenstlerischeStunden then (true, false) else (false, true)

/-- § 51a Abs 16 Satz 1: Beide Abgeltungen zusammen höchstens `deckel` (Textbetrag 5 562,50 €). @key p51a/abs16/satz1 -/
def gesamtDeckel (deckel wissenschaftlich kunst : Nat) : Nat := min (wissenschaftlich + kunst) deckel

example : halbeStunden 301 true = (150, 151) ∧ halbeStunden 300 false = (300, 300) ∧ zuordnung .kuenstlerisch = "§ 51a" ∧
    zuordnung .wissenschaftlich = "§ 51" ∧ gemischt 1200 = (true, false) ∧ gemischt 1199 = (false, true) ∧
    gesamtDeckel 556250 400000 300000 = 556250 ∧ gesamtDeckel 556250 100000 200000 = 300000 := by decide

/-! ## Universitätsassistenten (§ 52) -/

/-- § 52 Abs 1 Satz 1: Lehrzulage in Cent je Monat, für die Dauer des Semesters. -/
def lehrzulageMonat : Nat := 57190

/-- § 52 Abs 1 Satz 2: Für den Anspruch gelten sechs Monate als ein Semester. @key p52/abs1/satz2 -/
def semesterMonate : Nat := 6

/-- § 52 Abs 1 und 7: Lehrzulage (je Monat) bei Beauftragung nach § 180b Abs 3, 5 und 7 BDG mit mindestens zwei Semesterstunden (`stunden`);
    Lehraufträge einer anderen Universität zählen dabei nur, wenn diese am Dienstort ist (`lehrauftrag`). @key p52/abs1/satz1
    @key p52/abs7/satz2 -/
def lehrzulage (assistent : Bool) (stunden lehrauftrag : Nat) (andereUniAmDienstort : Bool) : Nat :=
  if assistent && 200 ≤ stunden + (if andereUniAmDienstort then lehrauftrag else 0) then lehrzulageMonat else 0

/-- § 52 Abs 2, 3 und 7: Je weiterer Semesterstunde Kollegiengeldabgeltung mit dem geltenden Satz `satz` (Text 671,10 €). `s35`: Stunden nach
    § 180b Abs 3, 5; `s7`, `s11`: nach Abs 7 und 11; `lehrauftrag`: anderer Universitäten (zählen in Abs 3). Die ersten zwei Stunden nach Abs 3
    und 5 sind mit der Lehrzulage abgegolten (Abs 2). Mit weniger als zwei solchen Stunden sagt der Text nicht, welche Stunde eine „weitere“ ist
    (`none`). @key p52/abs2 @key p52/abs3 @key p52/abs7/satz1 -/
def weitereAbgeltung (satz s35 s7 s11 lehrauftrag : Nat) : Option (Nat × Nat) :=
  if s35 < 200 then none else some (abUndAuf (satz * (s35 + s7 + s11 + lehrauftrag - 200)) 100)

/-- § 52 Abs 3a: Alle Lehrveranstaltungen gehalten, aber nicht den ganzen Auszahlungszeitraum Anspruch auf Monatsbezüge: die ausfallenden Teile der
    Lehrzulage (`fehlendeMonate`) werden als höhere Kollegiengeldabgeltung ausgeglichen. @key p52/abs3a -/
def ausgleich (zurGaenzeGehalten : Bool) (fehlendeMonate : Nat) : Nat :=
  if zurGaenzeGehalten then lehrzulageMonat * fehlendeMonate else 0

/-- § 52 Abs 4: Mitwirkung nach § 180b Abs 2 BDG: anstelle der Abs 1 bis 3 je Semesterstunde `satz` (Text 335,50 €). @key p52/abs4 -/
def mitwirkung (satz stunden : Nat) : Nat × Nat := abUndAuf (satz * stunden) 100

/-- § 52 Abs 5: Nicht zur Gänze persönlich ausgeübt: anteilig zu kürzen. @key p52/abs5 -/
def nichtPersoenlich (betrag persoenlich gesamt : Nat) : Option (Nat × Nat) := gekuerzt betrag persoenlich gesamt

example : lehrzulage true 200 0 false = 57190 ∧ lehrzulage true 199 0 false = 0 ∧ lehrzulage true 100 100 true = 57190 ∧
    lehrzulage true 100 100 false = 0 ∧ lehrzulage false 400 0 false = 0 ∧ semesterMonate = 6 := by decide

example : weitereAbgeltung 67110 400 100 0 0 = some (201330, 201330) ∧ weitereAbgeltung 67110 199 200 0 0 = none ∧
    weitereAbgeltung 67110 200 100 100 100 = some (201330, 201330) ∧ weitereAbgeltung 67110 250 0 0 0 = some (33555, 33555) ∧
    weitereAbgeltung 67111 333 0 0 0 = some (89257, 89258) ∧ ausgleich true 2 = 114380 ∧ ausgleich false 2 = 0 ∧
    mitwirkung 33550 200 = (67100, 67100) ∧ mitwirkung 33551 150 = (50326, 50327) ∧ nichtPersoenlich 100000 1 2 = some (50000, 50000) := by decide

end AustrianLawLean.GehG.Kollegiengeld
