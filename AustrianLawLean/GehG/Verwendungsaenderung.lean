import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.BDG.Verwaltungsdienst

/-!
# Bundesbeamte, Allgemeiner Verwaltungsdienst: Verwendungsänderung, Versetzung und Ergänzungszulagen (§§ 35 bis 36b GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 35 (`NOR40249898`), § 36 (`NOR40201501`), § 36a (`NOR12117389`), § 36b (`NOR40274336`).

Personenkreis: Beamtinnen und Beamte des Bundes im Allgemeinen Verwaltungsdienst, nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 35 Abs 1 Z 1 GehG:** Bei niedrigerer Funktionszulage „gebührt ihm für die Zeit nach dem Ablauf des Monats, in dem die Zuweisung erfolgt ist, anstelle der bisherigen
  Funktionszulage die für die neue Funktion vorgesehene Funktionszulage“.
* **§ 35 Abs 5 GehG:** „Gründe, die von der Beamtin oder vom Beamten nicht zu vertreten sind, sind insbesondere“ Organisationsänderungen, nicht vorsätzlich herbeigeführte
  Krankheit oder Gebrechen und bestimmte Bewerbungen auf höher zugeordnete Arbeitsplätze.
* **§ 36 Abs 5 Satz 1 GehG:** „Der Anspruch auf Ergänzungszulage nach den Abs. 1 oder 2 erlischt spätestens drei Jahre nach der Abberufung.“

## Rechtsprechung

Abgefragt (VwGH): § 36 (4 Treffer, nur Kopfdaten gesehen, Text nicht gelesen); §§ 35, 36a und 36b nicht abgefragt.

## Spannungen

**Bloße Wortlautfragen:**
* § 35 Abs 5 nennt eine vorsätzlich herbeigeführte Krankheit nicht unter den nicht zu vertretenden Gründen; das Modell folgt der Regel für § 141a BDG (`BDG.Verwaltungsdienst.vertretenNach141a`: zu vertreten).
* § 36 Abs 1 spricht von „im ersten Jahr nach der Zuweisung“, Abs 5 von drei Jahren „nach der Abberufung“; gerechnet sind die Prozentsätze ab der Zuweisung und das Erlöschen ab der Abberufung (`erlischt`).

## Annahmen

* Beträge in Cent je Monat, gerundet kaufmännisch. Die Funktionszulage der neuen und der bisherigen Funktion sind Eingaben (siehe `GehG.Funktionszulage`).

## Nicht modelliert

* § 35 Abs 8 rechnet nur den Unterschiedsbetrag eines Monats.

@nicht-modelliert p36b/abs3/satz3: Redaktionsvermerk zur Aufhebung
@nicht-modelliert p36b/abs5/satz2: Redaktionsvermerk zur Aufhebung

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`: 175 Mutanten, 163 gültig, alle getötet. `gehg_aenderung_ergaenzung_sinkt` hat keinen brechenden Mutanten
(Verschiebungen um eins erhalten die Monotonie); `folgenAb` und `vertretenNach35` reichen an andere Funktionen weiter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35 bis 36b GehG (Wahrung, Ergänzungszulagen bei Verwendungsänderung) | `gehg_aenderung_ergaenzung_sinkt`, `gehg_aenderung_wahrung_nie_unter_neu`

namespace AustrianLawLean.GehG.Verwendungsaenderung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm wirksamAb)
open GehG.Gehaltsschema (Verwendungsgruppe)
open BDG.Verwaltungsdienst (Grund vertretenNach141a)

/-! ## Wirksamkeit (§ 35 Abs 1 und 7) -/

/-- § 35 Abs 1 und 7: Ab wann wirken die besoldungsrechtlichen Folgen? Nach Ablauf des Monats der Zuweisung; bei Wirksamkeit mit einem Monatsersten mit diesem.
    @key p35/abs1/satz1 @key p35/abs7 -/
def folgenAb (zuweisung : Datum) : Datum := wirksamAb zuweisung

example : folgenAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ folgenAb ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧ folgenAb ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide

/-- § 35 Abs 1 Z 1 und 2: Bei niedrigerer neuer Funktionszulage gebührt diese, ohne neue Funktionszulage entfällt die bisherige. `none`: Abs 1 senkt nichts
    (neue Zulage nicht niedriger).
    @key p35/abs1/z1 @key p35/abs1/z2 -/
def zulageNachAbs1 (bisher : Nat) (neu : Option Nat) : Option Nat :=
  match neu with
  | none => some 0
  | some n => if n < bisher then some n else none

example : zulageNachAbs1 500 (some 300) = some 300 ∧ zulageNachAbs1 500 none = some 0 ∧ zulageNachAbs1 500 (some 500) = none ∧ zulageNachAbs1 500 (some 900) = none := by decide

/-! ## Wahrung (§ 35 Abs 2 bis 4, 6 und 6a) -/

/-- § 35 Abs 2 Z 1 bis 4: Die Funktionsgruppe, deren Zulage gewahrt bleibt, je Verwendungsgruppe (für A 5 bis A 7 keine).
    @key p35/abs2/z1 @key p35/abs2/z2 @key p35/abs2/z3 @key p35/abs2/z4 -/
def wahrungsFunktionsgruppe : Verwendungsgruppe → Option Nat
  | .a1 | .a1Bachelor => some 2 | .a2 => some 3 | .a3 => some 3 | .a4 => some 2 | _ => none

example : wahrungsFunktionsgruppe .a1 = some 2 ∧ wahrungsFunktionsgruppe .a1Bachelor = some 2 ∧ wahrungsFunktionsgruppe .a2 = some 3 ∧
    wahrungsFunktionsgruppe .a3 = some 3 ∧ wahrungsFunktionsgruppe .a4 = some 2 ∧ wahrungsFunktionsgruppe .a5 = none ∧ wahrungsFunktionsgruppe .a7 = none := by decide

/-- § 35 Abs 2, 3 und 4: Die Funktionsgruppe (0 = keine Funktionszulage), deren Zulage bei Abberufung gewahrt bleibt. `bisher`: die Funktionsgruppe des alten Arbeitsplatzes,
    `neu`: die des zugewiesenen (`none`: kein neuer Arbeitsplatz), `zugestimmt`: schriftliche Zustimmung zur niedrigeren Einstufung, `vertreten`: ob die Gründe vom
    Beamten zu vertreten sind. `nachAbs6`: Fall des Abs 6 (befristete Funktion endet, Funktionsgruppe 7 bis 9): keine Wahrung. `none`: offen.
    @key p35/abs2/satz1 @key p35/abs2/s1 @key p35/abs3/satz1 @key p35/abs3/z1 @key p35/abs3/z2 @key p35/abs4 @key p35/abs6/satz2 -/
def gewahrteGruppe (g : Verwendungsgruppe) (bisher : Nat) (neu : Option Nat) (zugestimmt nachAbs6 : Bool) (vertreten : Wertung) : Option Nat :=
  if nachAbs6 then some (neu.getD 0)
  else match vertreten with
  | .offen => none
  | .ja => some (neu.getD 0)
  | .nein =>
    let w := match wahrungsFunktionsgruppe g with
      | some s => if s ≤ bisher then s else 0
      | none => 0
    match neu with
    | none => some w
    | some n => some (if zugestimmt then n else max n w)

example : gewahrteGruppe .a1 4 (some 1) false false .nein = some 2 ∧ gewahrteGruppe .a1 4 (some 3) false false .nein = some 3 ∧ gewahrteGruppe .a1 4 (some 1) true false .nein = some 1 ∧
    gewahrteGruppe .a1 2 (some 1) false false .nein = some 2 ∧ gewahrteGruppe .a1 1 (some 0) false false .nein = some 0 ∧ gewahrteGruppe .a2 2 (some 1) false false .nein = some 1 ∧
    gewahrteGruppe .a2 3 none false false .nein = some 3 ∧ gewahrteGruppe .a2 2 none false false .nein = some 0 ∧ gewahrteGruppe .a6 5 none false false .nein = some 0 ∧
    gewahrteGruppe .a1 4 (some 1) false false .ja = some 1 ∧ gewahrteGruppe .a1 4 none false false .ja = some 0 ∧ gewahrteGruppe .a1 4 (some 1) false false .offen = none ∧
    gewahrteGruppe .a1 4 (some 1) false true .nein = some 1 ∧ gewahrteGruppe .a1 4 none false true .offen = some 0 := by decide

/-- Befund: Die gewahrte Gruppe ist nie niedriger als die neue Zuordnung, wenn nicht schriftlich zugestimmt wurde. -/
theorem gehg_aenderung_wahrung_nie_unter_neu (g : Verwendungsgruppe) (b n : Nat) (a : Bool) (v : Wertung) (r : Nat) (h : gewahrteGruppe g b (some n) false a v = some r) : n ≤ r := by
  cases a <;> cases v <;> simp [gewahrteGruppe] at h <;> omega

/-- § 35 Abs 5: Sind die Gründe vom Beamten zu vertreten? Organisationsänderungen, nicht vorsätzliche Krankheit und Bewerbung auf eine höhere Funktionsgruppe sind es
    nicht; bei sonstigen Gründen entscheidet die Wertung. Gleiche Regel wie § 141a Abs 4 BDG 1979.
    @key p35/abs5/satz1 @key p35/abs5/z1 @key p35/abs5/z2 @key p35/abs5/z3 -/
def vertretenNach35 (g : Grund) : Wertung := vertretenNach141a g

example : vertretenNach35 .organisationsaenderung = .nein ∧ vertretenNach35 (.krankheit false) = .nein ∧ vertretenNach35 (.bewerbungHoeher true) = .nein := by decide

/-- § 35 Abs 6: Endet eine befristete Ernennung oder Betrauung ohne Weiterbestellung, oder Abberufung aus Funktionsgruppe 7 bis 9 oder einer nicht dauernden Betrauung nach
    § 141a Abs 9 und 10 BDG: ab dem nächstfolgenden Monatsersten gebührt das neue Fixgehalt oder Gehalt samt Funktionszulage; Abs 2 und 3 gelten nicht (auch bei Wirkung am Monatsersten: Abs 7).
    @key p35/abs6/satz1 -/
def wahrungNachAbs6Ausgeschlossen (endeBefristungOderAbberufungFg7bis9 : Bool) : Wertung := if endeBefristungOderAbberufungFg7bis9 then .ja else .offen

/-- § 35 Abs 6a: Bleibt eine gewahrte Funktionsgruppe bei neuerlichen Verwendungsänderungen erhalten? Ja, solange dieselbe Verwendungsgruppe, keine schriftliche Zustimmung
    und nicht zu vertretende Gründe.
    @key p35/abs6a -/
def wahrungBleibt (gleicheVerwendungsgruppe zugestimmtNiedriger : Bool) (vertreten : Wertung) : Wertung :=
  if !gleicheVerwendungsgruppe || zugestimmtNiedriger then .nein else Wertung.nicht vertreten

example : wahrungNachAbs6Ausgeschlossen true = .ja ∧ wahrungNachAbs6Ausgeschlossen false = .offen ∧ wahrungBleibt true false .nein = .ja ∧
    wahrungBleibt true false .ja = .nein ∧ wahrungBleibt true false .offen = .offen ∧ wahrungBleibt false false .nein = .nein ∧ wahrungBleibt true true .nein = .nein := by decide

/-- § 35 Abs 8: Wird der Bescheid im Verfahren aufgehoben, gebührt für die Zeit mit geringerem Bezug der Bezug des bisherigen Arbeitsplatzes; Nachzahlung je Monat.
    @key p35/abs8 -/
def nachzahlungJeMonat (bisher gezahlt : Nat) : Nat := bisher - gezahlt

example : nachzahlungJeMonat 500 300 = 200 ∧ nachzahlungJeMonat 300 500 = 0 := by decide

/-! ## Ergänzungszulage (§ 36) -/

/-- § 36 Abs 10: Gründe, aus denen keine Ergänzungszulage gebührt. -/
structure Ausschlussgruende where
  /-- Z 1: Überstellung in eine andere Besoldungs- oder Verwendungsgruppe. -/
  ueberstellt : Bool
  /-- Z 2: neuer Arbeitsplatz einer höheren Verwendungsgruppe. -/
  neuerHoeher : Bool
  /-- Z 2a: Tätigkeit nach § 141 Abs 1a BDG ohne drei Jahre in Funktionsgruppe 7 bis 9 oder gleichwertig am Tag des Endens. -/
  ohneDreiJahre : Bool
  /-- Z 3: während der ganzen früheren höherwertigen Tätigkeit Ergänzungszulage nach § 36b oder § 12i. -/
  fruehererHoeherMitErgaenzung : Bool
  /-- Fälle des § 141 Abs 2 Z 2 und Abs 8 BDG: Z 3 gilt nicht. -/
  fall141Abs2Z2oderAbs8 : Bool
  deriving DecidableEq, Repr

def musterAusschluss : Ausschlussgruende := ⟨false, false, false, false, false⟩

/-- § 36 Abs 10 Z 1 bis 3: Ist die Ergänzungszulage ausgeschlossen?
    @key p36/abs10/satz1 @key p36/abs10/z1 @key p36/abs10/z2 @key p36/abs10/z2a @key p36/abs10/z3 @key p36/abs10/s1 -/
def ergaenzungAusgeschlossen (a : Ausschlussgruende) : Bool :=
  a.ueberstellt || a.neuerHoeher || a.ohneDreiJahre || (a.fruehererHoeherMitErgaenzung && !a.fall141Abs2Z2oderAbs8)

example : ergaenzungAusgeschlossen musterAusschluss = false ∧ ergaenzungAusgeschlossen { musterAusschluss with ueberstellt := true } = true ∧
    ergaenzungAusgeschlossen { musterAusschluss with neuerHoeher := true } = true ∧ ergaenzungAusgeschlossen { musterAusschluss with ohneDreiJahre := true } = true ∧
    ergaenzungAusgeschlossen { musterAusschluss with fruehererHoeherMitErgaenzung := true } = true ∧
    ergaenzungAusgeschlossen { musterAusschluss with fruehererHoeherMitErgaenzung := true, fall141Abs2Z2oderAbs8 := true } = false := by decide

/-- § 36 Abs 1 Z 1 bis 3 und Abs 5 Satz 1: Der Prozentsatz nach Monaten seit der Zuweisung (0 = erster Monat); nach drei Jahren erlischt der Anspruch.
    @key p36/abs1/z1 @key p36/abs1/z2 @key p36/abs1/z3 @key p36/abs5/satz1 -/
def prozent (monateSeitZuweisung : Nat) : Nat :=
  if monateSeitZuweisung < 12 then 90 else if monateSeitZuweisung < 24 then 75 else if monateSeitZuweisung < 36 then 50 else 0

example : prozent 0 = 90 ∧ prozent 11 = 90 ∧ prozent 12 = 75 ∧ prozent 23 = 75 ∧ prozent 24 = 50 ∧ prozent 35 = 50 ∧ prozent 36 = 0 := by decide

/-- § 36 Abs 5 und 6: Ist der Anspruch erloschen? Spätestens drei Jahre nach der Abberufung (`monateSeitAbberufung`; die Prozentsätze zählen dagegen ab der
    Zuweisung), vorher bei Einstufung in dieselbe oder höhere Funktionsgruppe (in Fällen der Abberufung nach § 141 Abs 1a BDG
    nur bei weiterer Betrauung als Generalsekretär oder Sprecher), oder wenn eine Aufforderung zur Bewerbung unter den Voraussetzungen des Abs 6 nicht befolgt wird (nicht
    in den Fällen des § 141 Abs 1a).
    @key p36/abs5/satz2 @key p36/abs5/z1 @key p36/abs5/z2 @key p36/abs5/s1 @key p36/abs6/satz1 @key p36/abs6/z1 @key p36/abs6/z2 @key p36/abs6/z3 -/
def erlischt (monateSeitAbberufung : Nat) (abberufung141Abs1a weitereBetrauungGsOderSprecher eingestuftGleichOderHoeher aufforderungNichtBefolgt gleicheGruppe erfuelltBedingungen zumutbarOderSelbesOrt : Bool) : Bool :=
  decide (36 ≤ monateSeitAbberufung) ||
  (eingestuftGleichOderHoeher && (!abberufung141Abs1a || weitereBetrauungGsOderSprecher)) ||
  (!abberufung141Abs1a && aufforderungNichtBefolgt && gleicheGruppe && erfuelltBedingungen && zumutbarOderSelbesOrt)

example : erlischt 0 false false true false false false false = true ∧ erlischt 0 true false true false false false false = false ∧
    erlischt 0 true true true false false false false = true ∧ erlischt 0 false false false true true true true = true ∧
    erlischt 0 false false false true false true true = false ∧ erlischt 0 false false false true true false true = false ∧
    erlischt 0 false false false true true true false = false ∧ erlischt 0 true false false true true true true = false ∧ erlischt 0 false false false false true true true = false ∧
    erlischt 35 false false false false false false false = false ∧ erlischt 36 false false false false false false false = true := by decide

/-- § 36 Abs 7 und 8: Die Bemessungsbasis der bisherigen Zulage: Waren alle Mehrleistungen abgegolten und sind sie es neu nicht, dann 69,11 % der Funktionszulage
    oder 86,35 % des Fixgehalts.
    @key p36/abs7/satz1 @key p36/abs7/z1 @key p36/abs7/z2 @key p36/abs7/s1 @key p36/abs8/satz1 @key p36/abs8/z1 @key p36/abs8/z2 @key p36/abs8/s1 -/
def bemessungsbasis (bisherigeFix bisherAllesAbgegolten neuAbgegolten : Bool) (bisher : Nat) : Nat :=
  if bisherigeFix then (if neuAbgegolten then bisher else rundeKaufm (bisher * 8635) 10000)
  else if bisherAllesAbgegolten && !neuAbgegolten then rundeKaufm (bisher * 6911) 10000 else bisher

example : bemessungsbasis false true false 100000 = 69110 ∧ bemessungsbasis false false false 100000 = 100000 ∧ bemessungsbasis false true true 100000 = 100000 ∧
    bemessungsbasis true true false 100000 = 86350 ∧ bemessungsbasis true true true 100000 = 100000 := by decide

/-- § 36 Abs 1, 2, 5 und 10: Die Ergänzungszulage in Cent je Monat. `basisBisher`: die bisherige (Bemessungs-)Zulage oder das Fixgehalt; `neu`: neue Funktionszulage,
    neuer Monatsbezug oder Fixgehalt (0, wenn keine Funktionszulage vorgesehen ist). `some 0`: keine; `vertreten`: offen ergibt `none`.
    @key p36/abs1/satz1 @key p36/abs1/satz2 @key p36/abs1/s1/satz1 @key p36/abs1/s1/satz2 @key p36/abs2/satz1 @key p36/abs2/z1 @key p36/abs2/z2 @key p36/abs2/s1 -/
def ergaenzungszulage36 (avd : Bool) (vertreten : Wertung) (aus : Ausschlussgruende) (erloschen : Bool) (monate basisBisher neu : Nat) : Option Nat :=
  if !avd || vertreten = .offen then none
  else if vertreten = .ja || ergaenzungAusgeschlossen aus || erloschen then some 0
  else some (rundeKaufm ((basisBisher - neu) * prozent monate) 100)

example : ergaenzungszulage36 true .nein musterAusschluss false 0 100000 20000 = some 72000 ∧ ergaenzungszulage36 true .nein musterAusschluss false 12 100000 20000 = some 60000 ∧
    ergaenzungszulage36 true .nein musterAusschluss false 24 100000 0 = some 50000 ∧ ergaenzungszulage36 true .nein musterAusschluss false 36 100000 0 = some 0 ∧
    ergaenzungszulage36 true .nein musterAusschluss true 0 100000 0 = some 0 ∧ ergaenzungszulage36 true .ja musterAusschluss false 0 100000 0 = some 0 ∧
    ergaenzungszulage36 true .offen musterAusschluss false 0 100000 0 = none ∧ ergaenzungszulage36 false .nein musterAusschluss false 0 100000 0 = none ∧
    ergaenzungszulage36 true .nein { musterAusschluss with ueberstellt := true } false 0 100000 0 = some 0 := by decide

/-- Befund: Die Ergänzungszulage sinkt mit der Zeit seit der Zuweisung. -/
theorem gehg_aenderung_ergaenzung_sinkt (m : Nat) : prozent (m + 1) ≤ prozent m := by
  unfold prozent
  repeat' split
  all_goals omega

/-- § 36 Abs 9: Die Ergänzungszulagen nach Abs 7 und 8 sind Nebengebühren für zeit- oder mengenmäßige Mehrleistungen nicht zugrunde zu legen.
    @key p36/abs9 -/
def grundlageFuerNebengebuehren (nachAbs7oder8 : Bool) : Wertung := if nachAbs7oder8 then .nein else .offen

example : grundlageFuerNebengebuehren true = .nein ∧ grundlageFuerNebengebuehren false = .offen := by decide

/-! ## Überleitungs-Ergänzungszulage (§ 36a) -/

/-- § 36a Abs 1 und 2: Bei dauernder Betrauung mit einem Arbeitsplatz nach § 254 Abs 16 BDG (Abs 2: auch Beamte von Dienststellen nach § 254 Abs 16, für die § 31 Abs 4 gilt,
    sowie dorthin Dienstzugeteilte) gebührt die Differenz zwischen altem und neuem Bezug, solange der neue niedriger ist. Alt: Gehalt, Verwaltungsdienstzulage, Verwendungszulage,
    Mehrleistungs-Nebengebühren, Dienstalters- und Teuerungszulage nach der früheren Beförderungspraxis; neu: Gehalt, Funktions-, Verwendungs-, Dienstalters- und Teuerungszulage.
    @key p36a/abs1/satz1 @key p36a/abs1/satz4 @key p36a/abs1/z1 @key p36a/abs1/z2 @key p36a/abs2 -/
def ergaenzung36a (erfasst : Bool) (alterBezug neuerBezug : Nat) : Option Nat := if erfasst then some (alterBezug - neuerBezug) else none

example : ergaenzung36a true 500000 450000 = some 50000 ∧ ergaenzung36a true 450000 500000 = some 0 ∧ ergaenzung36a false 500000 450000 = none := by decide

/-- § 36a Abs 1 Satz 2 und 3: Alle Mehrleistungen gelten abgegolten; 30,89 % davon für zeitliche Mehrleistungen.
    @key p36a/abs1/satz2 @key p36a/abs1/satz3 -/
def zeitlicheAbgeltung36a (zulage : Nat) : Nat := rundeKaufm (zulage * 3089) 10000

example : zeitlicheAbgeltung36a 50000 = 15445 := by decide

/-! ## Ergänzungszulage für vorübergehende Verwendungen (§ 36b) -/

/-- Der Sachverhalt. -/
structure Voruebergehend where
  /-- Betraut, ohne dauernd oder nach § 141 Abs 1, 1a, 2 Z 1 oder § 141a Abs 9 BDG betraut zu sein. -/
  nurVoruebergehend : Bool
  /-- Beginn und (letzter) Tag der Betrauung. -/
  von : Datum
  bis : Datum
  /-- Der Arbeitsplatzinhalt ist gleich geblieben (sonst oder bei neu eingerichtetem Arbeitsplatz nötig: Bewertungsverfahren nach § 137 BDG). -/
  inhaltGleich : Bool
  bewertungsverfahren : Bool
  /-- Projektarbeitsplatz (Abs 1a Satz 3) und ob die Kriterien der Z 1 und 2 erfüllt sind (`projektKriterien`); `none`: kein Projektarbeitsplatz. -/
  projekt : Option Bool
  deriving DecidableEq, Repr

def musterVoruebergehend : Voruebergehend := ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩, true, false, none⟩

/-- § 36b Abs 1 und 1a: Die Voraussetzungen ohne die Höhe: mehr als sechs Monate, Inhalt gleich oder Bewertungsverfahren;
    ein Projektarbeitsplatz braucht das Bewertungsverfahren und zusätzlich die Kriterien der Z 1 und 2.
    @key p36b/abs1 @key p36b/abs1a/satz1 @key p36b/abs1a/satz2 -/
def voraussetzungen36b (v : Voruebergehend) : Bool :=
  v.nurVoruebergehend && lt (vortag (plusMonate v.von 6)) v.bis &&
    match v.projekt with
    | none => v.inhaltGleich || v.bewertungsverfahren
    | some kriterien => v.bewertungsverfahren && kriterien

example : voraussetzungen36b musterVoruebergehend = true ∧ voraussetzungen36b { musterVoruebergehend with bis := ⟨2027, 6, 30⟩ } = false ∧
    voraussetzungen36b { musterVoruebergehend with inhaltGleich := false } = false ∧
    voraussetzungen36b { musterVoruebergehend with inhaltGleich := false, bewertungsverfahren := true } = true ∧
    voraussetzungen36b { musterVoruebergehend with projekt := some true } = false ∧
    voraussetzungen36b { musterVoruebergehend with projekt := some true, bewertungsverfahren := true } = true ∧
    voraussetzungen36b { musterVoruebergehend with projekt := some false, bewertungsverfahren := true } = false ∧
    voraussetzungen36b { musterVoruebergehend with nurVoruebergehend := false } = false := by decide +kernel

/-- § 36b Abs 1a Z 1 und 2: Projektarbeitsplatz: Dauer sechs Monate bis zwei Jahre, in begründeten Ausnahmefällen bis sechs Monate länger; Deckung im Personalplan.
    Nur zusätzliche Kriterien für Projektarbeitsplätze.
    @key p36b/abs1a/satz3 @key p36b/abs1a/z1 @key p36b/abs1a/z2 -/
def projektKriterien (monate : Nat) (begruendeteAusnahme personalplanDeckt : Bool) : Bool :=
  decide (6 ≤ monate) && decide (monate ≤ if begruendeteAusnahme then 30 else 24) && personalplanDeckt

example : projektKriterien 6 false true = true ∧ projektKriterien 5 false true = false ∧ projektKriterien 24 false true = true ∧ projektKriterien 25 false true = false ∧
    projektKriterien 30 true true = true ∧ projektKriterien 31 true true = false ∧ projektKriterien 12 false false = false := by decide

/-- § 36b Abs 2 und 5 Satz 1: Welche Ziffer. -/
inductive Art36b where
  /-- Z 1: Im Fall einer dauernden Betrauung gebührte ein Fixgehalt: Differenz zum Monatsbezug. -/
  | fixgehalt (monatsbezug fix : Nat) (verwendungszulageNach34Abs4und7 : Bool)
  /-- Z 2: Funktionszulage vorhanden, bei Betrauung höhere: Differenz abzüglich Ergänzungszulage nach § 36. -/
  | hoehereZulage (eigene hoehere ergaenzung36 : Nat)
  /-- Z 3: weder Fixgehalt noch Funktionszulage, nicht in der Ausbildungsphase. -/
  | ohneZulage (neue ergaenzung36 : Nat) (inAusbildungsphase : Bool)
  deriving DecidableEq, Repr

/-- § 36b Abs 2 Z 1 bis 3 und Abs 5: Die Höhe in Cent.
    @key p36b/abs2/satz1 @key p36b/abs2/z1/satz1 @key p36b/abs2/z1/lita @key p36b/abs2/z1/litb @key p36b/abs2/z2/satz1 @key p36b/abs2/z2/lita
    @key p36b/abs2/z2/litb @key p36b/abs2/z2/s1 @key p36b/abs2/z3 @key p36b/abs5/satz1 -/
def betrag36b : Art36b → Nat
  | .fixgehalt m f aus => if aus then 0 else f - m
  | .hoehereZulage e h ez => (h - e) - ez
  | .ohneZulage n ez ausb => if ausb then 0 else n - ez

example : betrag36b (.fixgehalt 800000 1206250 false) = 406250 ∧ betrag36b (.fixgehalt 800000 1206250 true) = 0 ∧ betrag36b (.hoehereZulage 10000 50000 5000) = 35000 ∧
    betrag36b (.ohneZulage 30000 1000 false) = 29000 ∧ betrag36b (.ohneZulage 30000 1000 true) = 0 ∧ betrag36b (.hoehereZulage 50000 10000 0) = 0 := by decide

/-- § 36b Abs 1 und § 39 Abs 2: Die Ergänzungszulage in Cent; setzt voraus, dass bei dauernder Betrauung ein höherer Monatsbezug gebührte und die Ausbildungsphase ohne
    Ausnahme nach § 39 Abs 2 nicht entgegensteht. `some 0`: keine.
    @key p36b/abs1 -/
def ergaenzungszulage36b (v : Voruebergehend) (hoehererMonatsbezugBeiDauer ausbildungsphaseGesperrt : Bool) (a : Art36b) : Nat :=
  if voraussetzungen36b v && hoehererMonatsbezugBeiDauer && !ausbildungsphaseGesperrt then betrag36b a else 0

example : ergaenzungszulage36b musterVoruebergehend true false (.hoehereZulage 10000 50000 0) = 40000 ∧
    ergaenzungszulage36b musterVoruebergehend true true (.hoehereZulage 10000 50000 0) = 0 ∧
    ergaenzungszulage36b musterVoruebergehend false false (.hoehereZulage 10000 50000 0) = 0 ∧
    ergaenzungszulage36b { musterVoruebergehend with bis := ⟨2027, 3, 1⟩ } true false (.hoehereZulage 10000 50000 0) = 0 := by decide +kernel

/-- § 36b Abs 3: In Funktionsgruppe 5 bis 9 (A 1) oder 8 (A 2) gelten durch die Ergänzungszulage alle Mehrleistungen abgegolten.
    @key p36b/abs3/satz1 -/
def abgegolten36b (g : Verwendungsgruppe) (fg : Nat) : Bool :=
  match g with
  | .a1 | .a1Bachelor => 5 ≤ fg && fg ≤ 9
  | .a2 => fg = 8
  | _ => false

example : abgegolten36b .a1 5 = true ∧ abgegolten36b .a1 9 = true ∧ abgegolten36b .a1 4 = false ∧ abgegolten36b .a1 10 = false ∧ abgegolten36b .a2 8 = true ∧
    abgegolten36b .a2 7 = false ∧ abgegolten36b .a1Bachelor 6 = true ∧ abgegolten36b .a3 8 = false := by decide

/-- § 36b Abs 3 Satz 2: Der Anteil für zeitliche Mehrleistungen entspricht dem, der sich bei Ernennung ergäbe (§ 30 Abs 4: 30,89 % der Zulage; § 31 Abs 4: 13,65 % des Fixgehalts);
    höchstens die Ergänzungszulage.
    @key p36b/abs3/satz2 -/
def zeitanteil36b (zulage mehrleistungsAnteilBeiErnennung : Nat) : Nat := min zulage mehrleistungsAnteilBeiErnennung

example : zeitanteil36b 40000 145390 = 40000 ∧ zeitanteil36b 400000 145390 = 145390 := by decide

end AustrianLawLean.GehG.Verwendungsaenderung
