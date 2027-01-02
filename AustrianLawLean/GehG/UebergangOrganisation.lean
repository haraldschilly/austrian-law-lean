import AustrianLawLean.GehG.Verwendungsaenderung
import AustrianLawLean.GehG.ExekutivAenderung

/-!
# Bundesbeamte: Übergang bei Organisationsänderungen, Behördenreform im BMI und Bildungsdirektionen (§§ 113e, 113h, 113j GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 113e (`NOR40060397`), § 113h (`NOR40145405`), § 113j (`NOR40230334`).

Personenkreis: Beamtinnen und Beamte des Bundes mit Funktionszulage oder Fixgehalt; nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 113e Abs 2 Satz 1 GehG:** „Der Anspruch auf den Fortbezug nach Abs. 1 endet spätestens nach drei Jahren.“
* **§ 113j Abs 2 GehG:** „Ansprüche nach Abs. 1 enden spätestens mit Ablauf des 31. Dezember 2026.“
* **§ 113h Abs 5 GehG:** „Die Abs. 1 bis 4 sind nur auf jene Beamtinnen und Beamte anzuwenden, deren Versetzung oder Verwendungsänderung bis zum 30. Juni 2013 erfolgt ist.“

## Rechtsprechung

Nicht abgefragt.

## Spannungen

### § 113e Abs 4 mit § 36 Abs 5: drei Jahre ab der Abberufung oder ab dem Ende des Fortbezugs
**Art:** Wortlaut
**Wortlaut:** § 113e Abs 4 Z 1 ersetzt nur den Tag der Zuweisung (§ 36 Abs 1) durch das Ende des Fortbezugs, nicht die Abberufung in § 36 Abs 5 (‚spätestens drei Jahre nach der Abberufung‘). Dauert der Fortbezug drei Jahre, wäre die Ergänzungszulage nach dieser Lesart nie zu zahlen.
**Rechtsprechung:** nicht abgefragt.
**Modell:** Offen, sobald seit der Abberufung 36 Monate vergangen, seit dem Ende des Fortbezugs aber noch keine 36 (`ergaenzungNachFortbezug` gibt `none`).

**Bloße Wortlautfragen:**
* § 113e Abs 2 endet „spätestens nach drei Jahren“; das Modell zählt ab der Betrauung mit dem neuen Arbeitsplatz und nimmt den Tag vor dem Jahrestag als letzten Tag.
* § 113h Abs 1 sagt nichts darüber, was bis zum Ende der Frist des § 113e Abs 2 zur Funktionszulage gilt; das Modell rechnet dort keine Ergänzungszulage.

## Annahmen

* Beträge in Cent je Monat; die Funktionszulagen und Nebengebührensummen sind Eingaben.
* Die Ergänzungszulage nach dem Fortbezug ist für den Allgemeinen Verwaltungsdienst (§ 36) und den Exekutivdienst (§ 77, `GehG.ExekutivAenderung.ergaenzungszulage77`) gerechnet, für den Militärischen Dienst (§ 94) nicht.

## Nicht modelliert

* Welche Organisationsänderungen welche Arbeitsplätze betreffen (Eingaben), und die Anwendung der §§ 15 Abs 4, 5 und 15a Abs 2 auf den Differenzausgleich nach § 113h Abs 4.
* § 113h Abs 1: die ruhegenussfähige Ergänzungszulage an Stelle der §§ 36 und 77 in ihrer Bemessung nach Abs 2 ist gerechnet, deren Ruhegenusswirkung nicht.

@nicht-modelliert 10008163/p113h/abs4: Anwendung von § 15 Abs 4 und 5 (Auszahlung, Ruhen) und § 15a Abs 2 (Teilzeit) auf den Differenzausgleich, nicht eigens gerechnet

## Mutationsprüfung

Geprüft am 2. Jänner 2027 mit `tools/mutiere.py`. Überlebende sind gleichwertig (verschobener Grenztag in `letzterTag`, an dem beide Zweige denselben Tag ergeben) ändern nur unbenutzte Werte des Musters `keinEreignis` oder vertauschen in `ergaenzungNachFortbezug` gleichwirkende Ausschlussgründe des § 77.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113e, 113h, 113j GehG (Fortbezug der Funktionszulage, BMI-Reform, Bildungsdirektionen) | `gehg_uebergang_bildungsdirektion_beendet`, `gehg_uebergang_bmi_beendet`

namespace AustrianLawLean.GehG.UebergangOrganisation

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Verwendungsaenderung (Ausschlussgruende musterAusschluss ergaenzungszulage36)

/-! ## Voraussetzungen (§ 113e Abs 1) -/

/-- § 113e Abs 1: Die Organisationsänderung und die Betroffenheit. -/
structure Reorganisation where
  straffungAlsZiel : Bool
  dienststelleAufgeloest : Bool
  organisationseinheitenVerringert : Bool
  betroffeneArbeitsplaetze : Nat
  arbeitsplaetzeGesamt : Nat
  betroffeneBedienstete : Nat
  niedrigerBewerteterArbeitsplatz : Bool
  ausschliesslichAusDiesemGrund : Bool
  deriving DecidableEq, Repr

def musterReorganisation : Reorganisation := ⟨true, true, false, 0, 100, 0, true, true⟩

/-- § 113e Abs 1: Gebührt der Fortbezug dem Grunde nach? Straffung als Ziel, mindestens eine aufgelöste Dienststelle oder verringerte Organisationseinheiten mit mindestens
    20 % der Arbeitsplätze oder 50 Bediensteten, niedriger bewerteter Arbeitsplatz ausschließlich deshalb.
    @key 10008163/p113e/abs1/satz1 @key 10008163/p113e/abs1/z1 @key 10008163/p113e/abs1/z2/satz1 @key 10008163/p113e/abs1/z2/lita @key 10008163/p113e/abs1/z2/litb
    @key 10008163/p113e/abs1/z2/s1 @key 10008163/p113e/abs1/s1 -/
def erfasst (r : Reorganisation) : Bool :=
  r.straffungAlsZiel && r.niedrigerBewerteterArbeitsplatz && r.ausschliesslichAusDiesemGrund &&
  (r.dienststelleAufgeloest || (r.organisationseinheitenVerringert &&
    ((decide (0 < r.arbeitsplaetzeGesamt) && decide (r.arbeitsplaetzeGesamt ≤ r.betroffeneArbeitsplaetze * 5)) || decide (50 ≤ r.betroffeneBedienstete))))

example : erfasst musterReorganisation = true ∧ erfasst { musterReorganisation with straffungAlsZiel := false } = false ∧
    erfasst { musterReorganisation with niedrigerBewerteterArbeitsplatz := false } = false ∧ erfasst { musterReorganisation with ausschliesslichAusDiesemGrund := false } = false ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false } = false ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false, organisationseinheitenVerringert := true, betroffeneArbeitsplaetze := 20 } = true ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false, organisationseinheitenVerringert := true, betroffeneArbeitsplaetze := 19 } = false ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false, organisationseinheitenVerringert := true, arbeitsplaetzeGesamt := 0 } = false ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false, organisationseinheitenVerringert := true, betroffeneBedienstete := 50 } = true ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false, organisationseinheitenVerringert := true, betroffeneBedienstete := 49 } = false ∧
    erfasst { musterReorganisation with dienststelleAufgeloest := false, betroffeneBedienstete := 50 } = false := by decide

example : erfasst { musterReorganisation with dienststelleAufgeloest := false, organisationseinheitenVerringert := true, arbeitsplaetzeGesamt := 1, betroffeneArbeitsplaetze := 1 } = true := by decide

/-! ## Vorzeitiges Ende (§ 113e Abs 2 und 3) -/

/-- § 113e Abs 2 Z 1 bis 4: Ereignisse, die den Fortbezug beenden können. `funktionsgruppe…`: Nummern der Funktionsgruppen. -/
structure Ereignisse where
  hoehereOderGleicheFunktionsgruppeErreicht : Bool
  vertretbarAbberufen : Bool
  dauerndGleichwertigBetraut : Bool
  aufforderungOderAngebotAbgelehnt : Bool
  funktionsgruppeAngeboten : Nat
  funktionsgruppeNun : Nat
  funktionsgruppeBisher : Nat
  erfuelltAusschreibung : Bool
  entfernungKm : Nat
  befristungsEndeGekommen : Bool
  deriving DecidableEq, Repr

def keinEreignis : Ereignisse := ⟨false, false, false, false, 5, 3, 5, true, 0, false⟩

/-- § 113e Abs 2 Z 3 mit Abs 3: Zählt die Ablehnung? Die Funktion ist höher als die jetzige, höchstens die bisherige Funktionsgruppe, die Ausschreibungsbedingungen sind
    erfüllt und der Dienstort ist nicht weiter als 50 km entfernt.
    @key 10008163/p113e/abs3/satz1 @key 10008163/p113e/abs3/z1 @key 10008163/p113e/abs3/z2 @key 10008163/p113e/abs3/z3 -/
def ablehnungZaehlt (e : Ereignisse) : Bool :=
  e.aufforderungOderAngebotAbgelehnt && decide (e.funktionsgruppeNun < e.funktionsgruppeAngeboten) && decide (e.funktionsgruppeAngeboten ≤ e.funktionsgruppeBisher) &&
  e.erfuelltAusschreibung && decide (e.entfernungKm ≤ 50)

example : ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true } = true ∧ ablehnungZaehlt keinEreignis = false ∧
    ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true, funktionsgruppeAngeboten := 3 } = false ∧
    ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true, funktionsgruppeAngeboten := 4 } = true ∧
    ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true, funktionsgruppeAngeboten := 6 } = false ∧
    ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true, erfuelltAusschreibung := false } = false ∧
    ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true, entfernungKm := 50 } = true ∧
    ablehnungZaehlt { keinEreignis with aufforderungOderAngebotAbgelehnt := true, entfernungKm := 51 } = false := by decide

/-- § 113e Abs 2 Satz 2: Endet der Fortbezug vorzeitig?
    @key 10008163/p113e/abs2/satz2 @key 10008163/p113e/abs2/z1 @key 10008163/p113e/abs2/z2 @key 10008163/p113e/abs2/z3 @key 10008163/p113e/abs2/z4 -/
def endetVorzeitig (e : Ereignisse) : Bool :=
  e.hoehereOderGleicheFunktionsgruppeErreicht || (e.vertretbarAbberufen && !e.dauerndGleichwertigBetraut) || ablehnungZaehlt e || e.befristungsEndeGekommen

example : endetVorzeitig keinEreignis = false ∧ endetVorzeitig { keinEreignis with hoehereOderGleicheFunktionsgruppeErreicht := true } = true ∧
    endetVorzeitig { keinEreignis with vertretbarAbberufen := true } = true ∧ endetVorzeitig { keinEreignis with vertretbarAbberufen := true, dauerndGleichwertigBetraut := true } = false ∧
    endetVorzeitig { keinEreignis with aufforderungOderAngebotAbgelehnt := true } = true ∧ endetVorzeitig { keinEreignis with befristungsEndeGekommen := true } = true := by decide

/-! ## Dauer und Höhe -/

/-- § 113e Abs 2 Satz 1 und § 113j Abs 1 Z 1 und Abs 2: Letzter Tag des Fortbezugs ohne vorzeitiges Ende: drei Jahre ab der Betrauung, bei der Einrichtung der
    Bildungsdirektionen fünf, höchstens bis 31. Dezember 2026. @key 10008163/p113e/abs2/satz1 @key 10008163/p113j/abs1/satz1 @key 10008163/p113j/abs1/z1 @key 10008163/p113j/abs2 -/
def letzterTag (bildungsdirektion : Bool) (betrauung : Datum) : Datum :=
  let e := Datum.vortag (Datum.plusJahre betrauung (if bildungsdirektion then 5 else 3))
  if bildungsdirektion && Datum.lt ⟨2026, 12, 31⟩ e then ⟨2026, 12, 31⟩ else e

example : letzterTag false ⟨2025, 4, 1⟩ = ⟨2028, 3, 31⟩ ∧ letzterTag true ⟨2019, 1, 1⟩ = ⟨2023, 12, 31⟩ ∧ letzterTag true ⟨2025, 4, 1⟩ = ⟨2026, 12, 31⟩ ∧
    letzterTag true ⟨2022, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧ letzterTag true ⟨2022, 1, 2⟩ = ⟨2026, 12, 31⟩ := by decide +kernel

example : letzterTag true ⟨2021, 4, 1⟩ = ⟨2026, 3, 31⟩ := by decide +kernel

/-- § 113e Abs 1 bis 3 und § 113j: Fortbezug der Funktionszulage oder des Fixgehalts am Tag `tag`, in Cent je Monat. `none`: die Bestimmung greift nicht oder der Tag
    liegt vor der Betrauung; `some 0`: Anspruch beendet. `bisherigeJeweils`: was bei weiterer Betrauung mit dem bisherigen Arbeitsplatz gebührte.
    @key 10008163/p113e/abs1/s1 @key 10008163/p113j/abs1/satz1 -/
def fortbezug (r : Reorganisation) (e : Ereignisse) (bildungsdirektion : Bool) (betrauung tag : Datum) (bisherigeJeweils : Nat) : Option Nat :=
  if !erfasst r && !bildungsdirektion then none
  else if bildungsdirektion && !(r.niedrigerBewerteterArbeitsplatz) then none
  else if Datum.lt tag betrauung then none
  else if endetVorzeitig e || Datum.lt (letzterTag bildungsdirektion betrauung) tag then some 0
  else some bisherigeJeweils

example : fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 80000 ∧
    fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2028, 3, 31⟩ 80000 = some 80000 ∧
    fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2028, 4, 1⟩ 80000 = some 0 ∧
    fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2025, 3, 31⟩ 80000 = none ∧
    fortbezug musterReorganisation { keinEreignis with befristungsEndeGekommen := true } false ⟨2025, 4, 1⟩ ⟨2026, 1, 1⟩ 80000 = some 0 ∧
    fortbezug { musterReorganisation with straffungAlsZiel := false } keinEreignis false ⟨2025, 4, 1⟩ ⟨2026, 1, 1⟩ 80000 = none ∧
    fortbezug { musterReorganisation with straffungAlsZiel := false } keinEreignis true ⟨2025, 4, 1⟩ ⟨2026, 12, 31⟩ 80000 = some 80000 ∧
    fortbezug musterReorganisation keinEreignis true ⟨2025, 4, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 0 ∧
    fortbezug { musterReorganisation with niedrigerBewerteterArbeitsplatz := false } keinEreignis true ⟨2025, 4, 1⟩ ⟨2026, 1, 1⟩ 80000 = none := by decide +kernel

example : fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2025, 4, 1⟩ 80000 = some 80000 := by decide +kernel

/-- Befund: Nach dem 31. Dezember 2026 gibt es keinen Fortbezug aus Anlass der Bildungsdirektionen mehr (Beispiel: Betrauung 2025). -/
theorem gehg_uebergang_bildungsdirektion_beendet :
    fortbezug musterReorganisation keinEreignis true ⟨2025, 4, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 0 ∧
    fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 80000 := by decide +kernel

/-! ## Ergänzungszulage nach dem Fortbezug (§ 113e Abs 4, § 113j Abs 1 Z 2) -/

/-- Welche Ergänzungszulage nach dem Fortbezug in Frage kommt (§ 113e Abs 4 nennt §§ 36, 77 und 94). -/
inductive Dienst where
  | allgemeineVerwaltung | exekutivdienst | andere
  deriving DecidableEq, Repr

/-- Lage nach dem Ende des Fortbezugs. -/
structure NachFortbezug where
  dienst : Dienst
  /-- § 113e Abs 4 Z 3 lit a: beendet nach Abs 2 Z 1. -/
  beendetDurchEinstufung : Bool
  /-- § 113e Abs 4 Z 3 lit b: beendet nach Abs 2 Z 3 in einer Weise, die auch die Ergänzungszulage beendet hätte. -/
  beendetWieErgaenzung : Wertung
  ausschluss : Ausschlussgruende
  erloschen : Bool
  monateSeitFortbezugsende : Nat
  monateSeitAbberufung : Nat
  deriving DecidableEq, Repr

def musterNachFortbezug : NachFortbezug := ⟨.allgemeineVerwaltung, false, .nein, musterAusschluss, false, 0, 24⟩

/-- § 113e Abs 4 und § 113j Abs 1 Z 2: Die Ergänzungszulage ab dem Ende des Fortbezugs (§ 36 mit den Maßgaben: Beginn am Ende des Fortbezugs, Vergleich mit der
    bisherigen Funktion; `GehG.Verwendungsaenderung.ergaenzungszulage36`, im Exekutivdienst § 77, `GehG.ExekutivAenderung.ergaenzungszulage77`); bei Bildungsdirektionen 100 % statt 90, 75 und 50 %, und nur bis 31. Dezember 2026.
    `basisBisher`: die Zulage der Funktion, von der abberufen wurde. `none`: anderer Dienst (etwa Militär, § 94), offen nach Z 3 lit b oder wegen § 36 Abs 5 bzw. § 77 Abs 2.
    @key 10008163/p113e/abs4/satz1 @key 10008163/p113e/abs4/satz2 @key 10008163/p113e/abs4/z1 @key 10008163/p113e/abs4/z2 @key 10008163/p113e/abs4/z3/satz1
    @key 10008163/p113e/abs4/z3/lita @key 10008163/p113e/abs4/z3/litb @key 10008163/p113j/abs1/z2 -/
def ergaenzungNachFortbezug (n : NachFortbezug) (bildungsdirektion : Bool) (tag : Datum) (basisBisher neu : Nat) : Option Nat :=
  if bildungsdirektion && Datum.lt ⟨2026, 12, 31⟩ tag then some 0
  else if n.dienst = .andere then none
  else if n.beendetDurchEinstufung then some 0
  else if n.beendetWieErgaenzung = .ja then some 0
  else if n.beendetWieErgaenzung = .offen then none
  else if 36 ≤ n.monateSeitAbberufung && n.monateSeitFortbezugsende < 36 then none
  else
    let z := if n.dienst = .exekutivdienst then
        GehG.ExekutivAenderung.ergaenzungszulage77 true .nein n.ausschluss.ueberstellt n.ausschluss.neuerHoeher n.ausschluss.fruehererHoeherMitErgaenzung n.erloschen
          n.monateSeitFortbezugsende basisBisher neu
      else ergaenzungszulage36 true .nein n.ausschluss n.erloschen n.monateSeitFortbezugsende basisBisher neu
    if bildungsdirektion then z.map (fun w => if w = 0 then 0 else basisBisher - neu) else z

example : ergaenzungNachFortbezug musterNachFortbezug false ⟨2026, 1, 1⟩ 100000 20000 = some 72000 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with monateSeitFortbezugsende := 12 } false ⟨2026, 1, 1⟩ 100000 20000 = some 60000 ∧
    ergaenzungNachFortbezug musterNachFortbezug true ⟨2026, 12, 31⟩ 100000 20000 = some 80000 ∧
    ergaenzungNachFortbezug musterNachFortbezug true ⟨2027, 1, 1⟩ 100000 20000 = some 0 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with beendetDurchEinstufung := true } false ⟨2026, 1, 1⟩ 100000 20000 = some 0 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with beendetWieErgaenzung := .ja } false ⟨2026, 1, 1⟩ 100000 20000 = some 0 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with beendetWieErgaenzung := .offen } false ⟨2026, 1, 1⟩ 100000 20000 = none ∧
    ergaenzungNachFortbezug { musterNachFortbezug with dienst := .andere } false ⟨2026, 1, 1⟩ 100000 20000 = none ∧
    ergaenzungNachFortbezug { musterNachFortbezug with dienst := .exekutivdienst } false ⟨2026, 1, 1⟩ 100000 20000 = some 72000 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with dienst := .exekutivdienst, ausschluss := { musterAusschluss with ohneDreiJahre := true } } false ⟨2026, 1, 1⟩ 100000 20000 = some 72000 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with ausschluss := { musterAusschluss with ohneDreiJahre := true } } false ⟨2026, 1, 1⟩ 100000 20000 = some 0 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with monateSeitAbberufung := 36 } false ⟨2026, 1, 1⟩ 100000 20000 = none ∧
    ergaenzungNachFortbezug { musterNachFortbezug with monateSeitAbberufung := 36, monateSeitFortbezugsende := 36 } false ⟨2026, 1, 1⟩ 100000 20000 = some 0 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with ausschluss := { musterAusschluss with ueberstellt := true } } true ⟨2026, 1, 1⟩ 100000 20000 = some 0 := by decide +kernel

example : ergaenzungNachFortbezug { musterNachFortbezug with monateSeitAbberufung := 35 } false ⟨2026, 1, 1⟩ 100000 20000 = some 72000 ∧
    ergaenzungNachFortbezug { musterNachFortbezug with monateSeitAbberufung := 36, monateSeitFortbezugsende := 35 } false ⟨2026, 1, 1⟩ 100000 20000 = none := by decide +kernel

/-! ## Behördenreform im Innenministerium (§ 113h) -/

/-- § 113h Abs 1: die betroffene Person und die Maßnahme. -/
structure BmiMassnahme where
  /-- Exekutivdienst oder Allgemeiner Verwaltungsdienst der Sicherheitsverwaltung. -/
  erfassteGruppe : Bool
  /-- Wegen der Zusammenführung zu Landespolizeidirektionen. -/
  inFolgeDerReform : Bool
  /-- Versetzung nach § 38 BDG, Verwendungsänderung nach § 40 Abs 2 BDG oder niedrigere Funktionsgruppe. -/
  versetztOderGeaendertOderAbgewertet : Bool
  tag : Datum
  deriving DecidableEq, Repr

def musterBmi : BmiMassnahme := ⟨true, true, true, ⟨2012, 9, 1⟩⟩

/-- § 113h Abs 1 und 5: Greift die Bestimmung? @key 10008163/p113h/abs1 @key 10008163/p113h/abs5 -/
def bmiErfasst (m : BmiMassnahme) : Bool :=
  m.erfassteGruppe && m.inFolgeDerReform && m.versetztOderGeaendertOderAbgewertet && Datum.le m.tag ⟨2013, 6, 30⟩

example : bmiErfasst musterBmi = true ∧ bmiErfasst { musterBmi with erfassteGruppe := false } = false ∧ bmiErfasst { musterBmi with inFolgeDerReform := false } = false ∧
    bmiErfasst { musterBmi with versetztOderGeaendertOderAbgewertet := false } = false ∧ bmiErfasst { musterBmi with tag := ⟨2013, 6, 30⟩ } = true ∧
    bmiErfasst { musterBmi with tag := ⟨2013, 7, 1⟩ } = false := by decide +kernel

/-- § 113h Abs 3: Differenzausgleich am Tag `tag`: der Überschuss der früheren Nebengebühren (§§ 18, 19a, 19b, 40a, 82, 82a, 83) über die neuen, höchstens sechs Jahre.
    `none`: die Bestimmung greift nicht. @key 10008163/p113h/abs3/satz1 @key 10008163/p113h/abs3/z1 @key 10008163/p113h/abs3/z2 @key 10008163/p113h/abs3/s1/satz1 @key 10008163/p113h/abs3/s1/satz2 -/
def bmiDifferenzausgleich (m : BmiMassnahme) (tag : Datum) (summeBisher summeNeu : Nat) : Option Nat :=
  if !bmiErfasst m || Datum.lt tag m.tag then none
  else if Datum.lt (Datum.vortag (Datum.plusJahre m.tag 6)) tag then some 0
  else some (summeBisher - summeNeu)

example : bmiDifferenzausgleich musterBmi ⟨2018, 8, 31⟩ 90000 50000 = some 40000 ∧ bmiDifferenzausgleich musterBmi ⟨2018, 9, 1⟩ 90000 50000 = some 0 ∧
    bmiDifferenzausgleich musterBmi ⟨2013, 1, 1⟩ 40000 50000 = some 0 ∧ bmiDifferenzausgleich musterBmi ⟨2012, 8, 31⟩ 90000 50000 = none := by decide +kernel

example : bmiDifferenzausgleich musterBmi ⟨2012, 9, 1⟩ 90000 50000 = some 40000 := by decide +kernel

/-- § 113h Abs 1 und 2: Ergänzungszulage an Stelle der Zulagen nach § 36 und § 77 ab dem Ende der dreijährigen Frist des § 113e Abs 2, Unterschied zwischen der
    bisherigen und der neuen Funktionszulage, längstens drei Jahre. `none`: vorher rechnet der Absatz nichts.
    @key 10008163/p113h/abs2/satz1 @key 10008163/p113h/abs2/satz2 -/
def bmiErgaenzung (m : BmiMassnahme) (tag : Datum) (bisher neu : Nat) : Option Nat :=
  if !bmiErfasst m || Datum.lt tag (Datum.plusJahre m.tag 3) then none
  else if Datum.lt (Datum.vortag (Datum.plusJahre m.tag 6)) tag then some 0
  else some (bisher - neu)

example : bmiErgaenzung musterBmi ⟨2015, 8, 31⟩ 90000 50000 = none ∧ bmiErgaenzung musterBmi ⟨2015, 9, 1⟩ 90000 50000 = some 40000 ∧
    bmiErgaenzung musterBmi ⟨2018, 8, 31⟩ 90000 50000 = some 40000 ∧ bmiErgaenzung musterBmi ⟨2018, 9, 1⟩ 90000 50000 = some 0 := by decide +kernel

/-- Befund: Für keine Maßnahme bis zum 30. Juni 2013 gebührt 2027 noch etwas (Beispiel mit dem spätesten Tag). -/
theorem gehg_uebergang_bmi_beendet :
    bmiDifferenzausgleich { musterBmi with tag := ⟨2013, 6, 30⟩ } ⟨2027, 1, 1⟩ 90000 50000 = some 0 ∧
    bmiErgaenzung { musterBmi with tag := ⟨2013, 6, 30⟩ } ⟨2027, 1, 1⟩ 90000 50000 = some 0 := by decide +kernel

end AustrianLawLean.GehG.UebergangOrganisation
