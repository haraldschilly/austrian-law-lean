import AustrianLawLean.GehG.MilitaerZulagen
import AustrianLawLean.GehG.Verwendungsaenderung

/-!
# Bundesbeamte, Militärischer Dienst: Verwendungsänderung, Versetzung und Ergänzungszulagen (§§ 93, 94, 94a GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 93 (`NOR40249947`), § 94 (`NOR40189541`), § 94a (`NOR40274340`).

Personenkreis: Beamtinnen und Beamte des Bundes des Militärischen Dienstes (Militärpersonen); nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete.

Zitate:
* **§ 93 Abs 1 Z 1 GehG:** „eine niedrigere Funktionszulage vorgesehen, so gebührt der Militärperson für die Zeit nach dem Ablauf des Monats, in dem die Zuweisung erfolgt ist, anstelle der bisherigen Funktionszulage die für die neue Funktion vorgesehene Funktionszulage“.
* **§ 93 Abs 9 Satz 1 GehG:** „der der Funktionsgruppe 1 der Verwendungsgruppe M BUO 1 oder M ZUO 1 zugeordnet ist“.
* **§ 94 Abs 5 Satz 1 GehG:** „Der Anspruch auf Ergänzungszulage nach den Abs. 1 oder 2 erlischt spätestens drei Jahre nach der Abberufung.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze „GehG 1956 §93“ und „§94“): keine Treffer; § 94a nicht abgefragt. Ra 2016/12/0044 zu § 94a Abs 1 Z 1 lit b siehe `GehG.MilitaerZulagen`.

## Spannungen

### § 93 Abs 9 nennt die Verwendungsgruppen M BUO 1 und M ZUO 1
**Art:** Wortlaut.
**Wortlaut:** Die Schutzregel für Zugskommandanten verlangt einen Arbeitsplatz der Funktionsgruppe 1 „der Verwendungsgruppe M BUO 1 oder M ZUO 1“; das Gesetz kennt sonst M BUO und M ZUO (§ 94 Abs 11 erwähnt die Überleitung der Gruppen M BUO 2 und M ZUO 2).
**Rechtsprechung:** keine Treffer.
**Modell:** Sind alle übrigen Voraussetzungen erfüllt, ist die Antwort offen (`zugskommandantSchutz`).

**Bloße Wortlautfragen:**
* § 93 Abs 10 verlangt einen Arbeitsplatz, der „lediglich eine Funktionsgruppe niedriger bewertet ist“; darüber hinausgehende Abwertungen sind nicht erfasst.
* § 94 Abs 1 zählt „im ersten Jahr nach der Zuweisung“, Abs 5 drei Jahre „nach der Abberufung“; gerechnet sind die Prozentsätze ab der Zuweisung und das Erlöschen ab der Abberufung.
* § 94a Abs 3 Satz 1 nennt für M ZO 1 die Funktionsgruppen 5 bis 7, § 91 Abs 4 dagegen nur 5 und 6; gerechnet ist je nach Wortlaut des eigenen Paragrafen.

## Annahmen

* Zeiten in vollendeten Monaten oder Jahren, Beträge in Cent je Monat, gerundet kaufmännisch.
* Für die Wahrung wird nur die nicht schriftlich zugestimmte Herabstufung betrachtet; bei vom Beamten zu vertretenden Gründen bleibt die neue Einstufung (Abs 4).

## Nicht modelliert

@nicht-modelliert p93/abs11: Abberufungen von Kompaniekommandanten bis 31. Dezember 1998 richten sich nach der Fassung BGBl. I Nr. 123/1998, die nicht gelesen ist

## Mutationsprüfung

`tools/mutiere.py`, 2. Jänner 2027: 130 gültige Mutanten, 121 getötet, 9 überlebt. Für `gewahrteGruppe` und `abgegolten94a` sind danach Beispiele ergänzt (nicht neu mutiert); `zeitanteil94a` mit vertauschten Argumenten ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 93, 94, 94a GehG (Verwendungsänderung, Ergänzungszulagen) | `gehg_mil_wahrung_nie_unter_neu`, `gehg_mil_ergaenzung_sinkt`

namespace AustrianLawLean.GehG.MilitaerAenderung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (MGruppe)
open BDG.Verwaltungsdienst (Grund vertretenNach141a)

/-! ## Wirksamkeit (§ 93 Abs 1 und 7) -/

/-- § 93 Abs 1 und 7: Ab wann wirken die besoldungsrechtlichen Folgen? Nach Ablauf des Monats der Zuweisung; bei Wirksamkeit mit einem Monatsersten mit diesem.
    @key p93/abs1/satz1 @key p93/abs7 -/
def folgenAb (zuweisung : Datum) : Datum := GehG.Verwendungsaenderung.folgenAb zuweisung

/-- § 93 Abs 1 Z 1 und 2: Bei niedrigerer neuer Funktionszulage gebührt diese, ohne neue entfällt die bisherige; `none`: Abs 1 senkt nichts.
    @key p93/abs1/z1 @key p93/abs1/z2 -/
def zulageNachAbs1 (bisher : Nat) (neu : Option Nat) : Option Nat := GehG.Verwendungsaenderung.zulageNachAbs1 bisher neu

example : folgenAb ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧ folgenAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ zulageNachAbs1 500 (some 300) = some 300 ∧ zulageNachAbs1 500 none = some 0 ∧
    zulageNachAbs1 500 (some 600) = none := by decide

/-! ## Wahrung (§ 93 Abs 2 bis 4, 6 und 6a) -/

/-- § 93 Abs 2 Z 1 bis 3: Die Funktionsgruppe, deren Zulage gewahrt bleibt (M ZCh: keine).
    @key p93/abs2/z1 @key p93/abs2/z2 @key p93/abs2/z3 -/
def wahrungsFunktionsgruppe : MGruppe → Option Nat
  | .mbo1 | .mzo1 => some 2
  | .mbo2 | .mzo2 | .mzo3 => some 3
  | .mbuo | .mzuo => some 3
  | .mzch => none

example : [MGruppe.mbo1, .mzo1, .mbo2, .mzo2, .mzo3, .mbuo, .mzuo, .mzch].map wahrungsFunktionsgruppe =
    [some 2, some 2, some 3, some 3, some 3, some 3, some 3, none] := by decide

/-- § 93 Abs 2 bis 4 und 6: Die Funktionsgruppe (0 = keine Funktionszulage), deren Zulage bei Abberufung gewahrt bleibt. `bisher`: Gruppe des alten, `neu`: des zugewiesenen
    Arbeitsplatzes (`none`: kein neuer), `zugestimmt`: schriftliche Zustimmung, `vertreten`: ob die Gründe zu vertreten sind (Abs 4: dann tritt die Grundlaufbahn an die Stelle
    der geschützten Gruppe, es bleibt die neue Einstufung). `nachAbs6`: Fall des Abs 6: keine Wahrung. `none`: offen.
    @key p93/abs2/satz1 @key p93/abs2/s1 @key p93/abs3/satz1 @key p93/abs3/z1 @key p93/abs3/z2 @key p93/abs4 @key p93/abs6/satz2 -/
def gewahrteGruppe (g : MGruppe) (bisher : Nat) (neu : Option Nat) (zugestimmt nachAbs6 : Bool) (vertreten : Wertung) : Option Nat :=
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

example : gewahrteGruppe .mbo1 4 (some 1) false false .nein = some 2 ∧ gewahrteGruppe .mbo1 4 (some 3) false false .nein = some 3 ∧
    gewahrteGruppe .mbo1 4 (some 1) true false .nein = some 1 ∧ gewahrteGruppe .mbo1 1 (some 0) false false .nein = some 0 ∧
    gewahrteGruppe .mbo2 2 (some 1) false false .nein = some 1 ∧ gewahrteGruppe .mbuo 5 none false false .nein = some 3 ∧
    gewahrteGruppe .mbuo 2 none false false .nein = some 0 ∧ gewahrteGruppe .mzch 5 none false false .nein = some 0 ∧
    gewahrteGruppe .mbo1 4 (some 1) false false .ja = some 1 ∧ gewahrteGruppe .mbo1 4 none false false .ja = some 0 ∧
    gewahrteGruppe .mbo1 4 (some 1) false false .offen = none ∧ gewahrteGruppe .mbo1 4 (some 1) false true .nein = some 1 := by decide

example : gewahrteGruppe .mbo1 2 (some 1) false false .nein = some 2 ∧ gewahrteGruppe .mbo1 4 none false true .nein = some 0 := by decide

/-- Befund: Ohne schriftliche Zustimmung ist die gewahrte Gruppe nie niedriger als die neue Zuordnung. -/
theorem gehg_mil_wahrung_nie_unter_neu (g : MGruppe) (b n : Nat) (a : Bool) (v : Wertung) (r : Nat) (h : gewahrteGruppe g b (some n) false a v = some r) : n ≤ r := by
  cases a <;> cases v <;> simp [gewahrteGruppe] at h <;> omega

/-- § 93 Abs 5: Sind die Gründe zu vertreten? Organisationsänderungen, nicht vorsätzliche Krankheit und Bewerbung auf eine höhere Funktionsgruppe nicht; sonst Wertung.
    @key p93/abs5/satz1 @key p93/abs5/z1 @key p93/abs5/z2 @key p93/abs5/z3 -/
def vertretenNach93 (g : Grund) : Wertung := vertretenNach141a g

example : vertretenNach93 .organisationsaenderung = .nein ∧ vertretenNach93 (.krankheit true) = .ja ∧ vertretenNach93 (.bewerbungHoeher true) = .nein := by decide

/-- § 93 Abs 6 Satz 1: Welche Wahrung entfällt: Ende einer befristeten Ernennung oder Betrauung nach § 152b Abs 2 Z 2 BDG ohne Weiterbestellung, Abberufung aus
    Funktionsgruppe 7 bis 9 von M BO 1 oder einer nicht dauernden Betrauung nach § 152c Abs 11 und 12 BDG. Dann gebührt ab dem nächstfolgenden Monatsersten
    das neue Fixgehalt oder Gehalt samt Funktionszulage.
    @key p93/abs6/satz1 -/
def faelltUnterAbs6 (befristungOhneWeiterbestellung abberufungFg7bis9BO1 abberufungNichtDauernd : Bool) : Bool :=
  befristungOhneWeiterbestellung || abberufungFg7bis9BO1 || abberufungNichtDauernd

example : faelltUnterAbs6 true false false = true ∧ faelltUnterAbs6 false true false = true ∧ faelltUnterAbs6 false false true = true ∧ faelltUnterAbs6 false false false = false := by decide

/-- § 93 Abs 6a: Bleibt eine gewahrte Gruppe bei neuerlichen Änderungen erhalten? Solange dieselbe Verwendungsgruppe, keine schriftliche Zustimmung und nicht zu vertretende Gründe.
    @key p93/abs6a -/
def wahrungBleibt (gleicheVerwendungsgruppe zugestimmtNiedriger : Bool) (vertreten : Wertung) : Wertung :=
  GehG.Verwendungsaenderung.wahrungBleibt gleicheVerwendungsgruppe zugestimmtNiedriger vertreten

/-- § 93 Abs 8: Wird der Bescheid im Verfahren aufgehoben, gebührt der Bezug des bisherigen Arbeitsplatzes; Nachzahlung je Monat.
    @key p93/abs8 -/
def nachzahlungJeMonat (bisher gezahlt : Nat) : Nat := GehG.Verwendungsaenderung.nachzahlungJeMonat bisher gezahlt

example : wahrungBleibt true false .nein = .ja ∧ wahrungBleibt true true .nein = .nein ∧ wahrungBleibt false false .nein = .nein ∧ nachzahlungJeMonat 500 300 = 200 := by decide

/-- § 93 Abs 9: Zugskommandant mindestens acht Jahre, nicht zu vertretende Abberufung, ständig auf einem Arbeitsplatz der Funktionsgruppe 1: Funktionszulage der
    Funktionsgruppe 2. Der Text nennt M BUO 1 und M ZUO 1, die das Gesetz sonst nicht kennt: sind die übrigen Voraussetzungen erfüllt, ist die Antwort offen.
    Auch Abberufungen vor der Überleitung in den Militärischen Dienst zählen (Satz 2).
    @key p93/abs9/satz1 @key p93/abs9/satz2 -/
def zugskommandantSchutz (unteroffiziersGruppe : Bool) (jahre : Nat) (zuVertreten : Bool) (arbeitsplatzFg1 staendig : Bool) : Wertung :=
  if !unteroffiziersGruppe || decide (jahre < 8) || zuVertreten || !arbeitsplatzFg1 || !staendig then .nein else .offen

example : zugskommandantSchutz true 8 false true true = .offen ∧ zugskommandantSchutz true 7 false true true = .nein ∧ zugskommandantSchutz false 8 false true true = .nein ∧
    zugskommandantSchutz true 8 true true true = .nein ∧ zugskommandantSchutz true 8 false false true = .nein ∧ zugskommandantSchutz true 8 false true false = .nein := by decide

/-- § 93 Abs 10: Kompanie-, Bataillons- oder Regimentskommandant mindestens fünf Jahre, nicht zu vertretende Abberufung, ständig auf einem nur eine Funktionsgruppe niedriger
    bewerteten Arbeitsplatz: es bleibt die Funktionszulage der alten Gruppe.
    @key p93/abs10 -/
def kommandantSchutz (jahre : Nat) (zuVertreten staendig : Bool) (alteFg neueFg : Nat) : Bool :=
  decide (5 ≤ jahre) && !zuVertreten && staendig && decide (neueFg + 1 = alteFg)

example : kommandantSchutz 5 false true 4 3 = true ∧ kommandantSchutz 4 false true 4 3 = false ∧ kommandantSchutz 5 true true 4 3 = false ∧
    kommandantSchutz 5 false false 4 3 = false ∧ kommandantSchutz 5 false true 4 2 = false ∧ kommandantSchutz 5 false true 4 4 = false := by decide

/-! ## Ergänzungszulage (§ 94) -/

/-- § 94 Abs 10: Gründe, aus denen keine Ergänzungszulage gebührt. -/
structure Ausschlussgruende where
  /-- Z 1: Überstellung in eine andere Besoldungs- oder Verwendungsgruppe. -/
  ueberstellt : Bool
  /-- Z 2: neuer Arbeitsplatz einer höheren Verwendungsgruppe. -/
  neuerHoeher : Bool
  /-- Z 3: während der ganzen früheren höherwertigen Tätigkeit Ergänzungszulage nach § 94a. -/
  fruehererMitErgaenzung94a : Bool
  /-- Fälle des § 152b Abs 2 Z 2 und Abs 8 BDG: Z 3 gilt nicht. -/
  fall152b : Bool
  deriving DecidableEq, Repr

def musterAusschluss : Ausschlussgruende := ⟨false, false, false, false⟩

/-- § 94 Abs 10 Z 1 bis 3: Ist die Ergänzungszulage ausgeschlossen?
    @key p94/abs10/satz1 @key p94/abs10/z1 @key p94/abs10/z2 @key p94/abs10/z3 @key p94/abs10/s1 -/
def ergaenzungAusgeschlossen (a : Ausschlussgruende) : Bool :=
  a.ueberstellt || a.neuerHoeher || (a.fruehererMitErgaenzung94a && !a.fall152b)

example : ergaenzungAusgeschlossen musterAusschluss = false ∧ ergaenzungAusgeschlossen { musterAusschluss with ueberstellt := true } = true ∧
    ergaenzungAusgeschlossen { musterAusschluss with neuerHoeher := true } = true ∧ ergaenzungAusgeschlossen { musterAusschluss with fruehererMitErgaenzung94a := true } = true ∧
    ergaenzungAusgeschlossen { musterAusschluss with fruehererMitErgaenzung94a := true, fall152b := true } = false := by decide

/-- § 94 Abs 5 und 6: Ist der Anspruch erloschen? Spätestens drei Jahre nach der Abberufung; früher bei Einstufung in dieselbe oder höhere Funktionsgruppe oder wenn eine
    Aufforderung zur Bewerbung unter den Voraussetzungen des Abs 6 (gleiche Verwendungs- und Funktionsgruppe, Ernennungs- und Ausbildungsbedingungen, Zumutbarkeit bei
    anderem Dienstort) nicht befolgt wird.
    @key p94/abs5/satz1 @key p94/abs5/satz2 @key p94/abs5/z1 @key p94/abs5/z2 @key p94/abs6/satz1 @key p94/abs6/z1 @key p94/abs6/z2 @key p94/abs6/z3 -/
def erlischt (monateSeitAbberufung : Nat) (eingestuftGleichOderHoeher aufforderungNichtBefolgt gleicheGruppe erfuelltBedingungen zumutbarOderSelbesOrt : Bool) : Bool :=
  decide (36 ≤ monateSeitAbberufung) || eingestuftGleichOderHoeher || (aufforderungNichtBefolgt && gleicheGruppe && erfuelltBedingungen && zumutbarOderSelbesOrt)

example : erlischt 35 false false false false false = false ∧ erlischt 36 false false false false false = true ∧ erlischt 0 true false false false false = true ∧
    erlischt 0 false true true true true = true ∧ erlischt 0 false false true true true = false ∧ erlischt 0 false true false true true = false ∧
    erlischt 0 false true true false true = false ∧ erlischt 0 false true true true false = false := by decide

/-- § 94 Abs 1, 2, 5, 7, 8 und 10: Die Ergänzungszulage in Cent je Monat: 90, 75 und 50 % des Unterschieds zwischen `basisBisher` und `neu` im ersten bis dritten Jahr. `basisBisher`:
    bisherige Funktionszulage oder Fixgehalt nach der Bemessungsbasis der Abs 7 und 8 (`bemessungsbasis`); `neu`: neue Zulage, neuer Monatsbezug ohne Teuerungszulage oder neues
    Fixgehalt (0, wenn keine Zulage vorgesehen ist). `some 0`: keine; vertreten offen ergibt `none`.
    @key p94/abs1/satz1 @key p94/abs1/satz2 @key p94/abs1/z1 @key p94/abs1/z2 @key p94/abs1/z3 @key p94/abs1/s1/satz1 @key p94/abs1/s1/satz2
    @key p94/abs2/satz1 @key p94/abs2/z1 @key p94/abs2/z2 @key p94/abs2/s1 -/
def ergaenzungszulage94 (vertreten : Wertung) (aus : Ausschlussgruende) (erloschen : Bool) (monate basisBisher neu : Nat) : Option Nat :=
  if vertreten = .offen then none
  else if vertreten = .ja || ergaenzungAusgeschlossen aus || erloschen then some 0
  else some (rundeKaufm ((basisBisher - neu) * GehG.Verwendungsaenderung.prozent monate) 100)

example : ergaenzungszulage94 .nein musterAusschluss false 0 100000 20000 = some 72000 ∧ ergaenzungszulage94 .nein musterAusschluss false 12 100000 20000 = some 60000 ∧
    ergaenzungszulage94 .nein musterAusschluss false 24 100000 0 = some 50000 ∧ ergaenzungszulage94 .nein musterAusschluss false 36 100000 0 = some 0 ∧
    ergaenzungszulage94 .nein musterAusschluss true 0 100000 0 = some 0 ∧ ergaenzungszulage94 .ja musterAusschluss false 0 100000 0 = some 0 ∧
    ergaenzungszulage94 .offen musterAusschluss false 0 100000 0 = none ∧ ergaenzungszulage94 .nein { musterAusschluss with ueberstellt := true } false 0 100000 0 = some 0 := by decide

/-- Befund: Die Ergänzungszulage sinkt mit der Zeit seit der Zuweisung. -/
theorem gehg_mil_ergaenzung_sinkt (m : Nat) : GehG.Verwendungsaenderung.prozent (m + 1) ≤ GehG.Verwendungsaenderung.prozent m :=
  GehG.Verwendungsaenderung.gehg_aenderung_ergaenzung_sinkt m

/-- § 94 Abs 7 und 8: Die Bemessungsbasis der bisherigen Zulage: waren alle Mehrleistungen abgegolten und sind sie es neu nicht, 69,11 % der Funktionszulage oder 86,35 % des Fixgehalts.
    @key p94/abs7/satz1 @key p94/abs7/z1 @key p94/abs7/z2 @key p94/abs7/s1 @key p94/abs8/satz1 @key p94/abs8/z1 @key p94/abs8/z2 @key p94/abs8/s1 -/
def bemessungsbasis (bisherigeFix bisherAllesAbgegolten neuAbgegolten : Bool) (bisher : Nat) : Nat :=
  GehG.Verwendungsaenderung.bemessungsbasis bisherigeFix bisherAllesAbgegolten neuAbgegolten bisher

/-- § 94 Abs 9: Die Ergänzungszulagen nach Abs 7 und 8 sind Nebengebühren für Mehrleistungen nicht zugrunde zu legen.
    @key p94/abs9 -/
def grundlageFuerNebengebuehren (nachAbs7oder8 : Bool) : Wertung := GehG.Verwendungsaenderung.grundlageFuerNebengebuehren nachAbs7oder8

/-- § 94 Abs 11: Mit der Überleitung aus M BUO 2 oder M ZUO 2 erlischt der Anspruch nach Abs 1.
    @key p94/abs11 -/
def erlischtMitUeberleitung (ausBuo2 : Bool) : Wertung := if ausBuo2 then .ja else .offen

example : bemessungsbasis false true false 100000 = 69110 ∧ bemessungsbasis true true false 100000 = 86350 ∧ bemessungsbasis false false false 100000 = 100000 ∧
    grundlageFuerNebengebuehren true = .nein ∧ erlischtMitUeberleitung true = .ja ∧ erlischtMitUeberleitung false = .offen := by decide

/-! ## Ergänzungszulage für vorübergehende Verwendungen (§ 94a) -/

/-- Der Sachverhalt. -/
structure Voruebergehend where
  /-- Z 1 lit a: betraut nach § 152b Abs 2 oder § 152c Abs 11 in Verbindung mit Abs 12 Satz 1 BDG. -/
  befristeteFunktion : Bool
  /-- Z 1 lit b: betraut, ohne dauernd oder nach § 152b Abs 1 oder 2 oder § 152c Abs 11 BDG betraut zu sein. -/
  nurVoruebergehend : Bool
  von : Datum
  bis : Datum
  /-- Arbeitsplatzinhalt gleich geblieben (sonst oder bei neuem Arbeitsplatz: Bewertungsverfahren nach § 147 BDG). -/
  inhaltGleich : Bool
  bewertungsverfahren : Bool
  /-- Projektarbeitsplatz: ob die Kriterien der Z 1 und 2 erfüllt sind (`projektKriterien`); `none`: kein Projektarbeitsplatz. -/
  projekt : Option Bool
  deriving DecidableEq, Repr

def musterVoruebergehend : Voruebergehend := ⟨false, true, ⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩, true, false, none⟩

/-- § 94a Abs 1 und 1a: Voraussetzungen ohne die Höhe: befristete Funktion (lit a) oder mehr als sechs Monate (lit b); Inhalt gleich oder Bewertungsverfahren; ein
    Projektarbeitsplatz braucht Bewertungsverfahren und Kriterien.
    @key p94a/abs1/satz1 @key p94a/abs1/z1/satz1 @key p94a/abs1/z1/lita @key p94a/abs1/z1/litb @key p94a/abs1a/satz1 @key p94a/abs1a/satz2 -/
def voraussetzungen94a (v : Voruebergehend) : Bool :=
  (v.befristeteFunktion || (v.nurVoruebergehend && lt (vortag (plusMonate v.von 6)) v.bis)) &&
    match v.projekt with
    | none => v.inhaltGleich || v.bewertungsverfahren
    | some kriterien => v.bewertungsverfahren && kriterien

example : voraussetzungen94a musterVoruebergehend = true ∧ voraussetzungen94a { musterVoruebergehend with bis := ⟨2027, 6, 30⟩ } = false ∧
    voraussetzungen94a { musterVoruebergehend with befristeteFunktion := true, nurVoruebergehend := false, bis := ⟨2027, 2, 1⟩ } = true ∧
    voraussetzungen94a { musterVoruebergehend with nurVoruebergehend := false } = false ∧
    voraussetzungen94a { musterVoruebergehend with inhaltGleich := false } = false ∧
    voraussetzungen94a { musterVoruebergehend with inhaltGleich := false, bewertungsverfahren := true } = true ∧
    voraussetzungen94a { musterVoruebergehend with projekt := some true } = false ∧
    voraussetzungen94a { musterVoruebergehend with projekt := some true, bewertungsverfahren := true } = true ∧
    voraussetzungen94a { musterVoruebergehend with projekt := some false, bewertungsverfahren := true } = false := by decide +kernel

/-- § 94a Abs 1a Z 1 und 2: Projektarbeitsplatz: Dauer sechs Monate bis zwei Jahre, in begründeten Ausnahmefällen bis sechs Monate länger; Deckung im Personalplan.
    @key p94a/abs1a/satz3 @key p94a/abs1a/z1 @key p94a/abs1a/z2 -/
def projektKriterien (monate : Nat) (begruendeteAusnahme personalplanDeckt : Bool) : Bool :=
  GehG.Verwendungsaenderung.projektKriterien monate begruendeteAusnahme personalplanDeckt

example : projektKriterien 6 false true = true ∧ projektKriterien 25 false true = false ∧ projektKriterien 30 true true = true := by decide

/-- § 94a Abs 1 Z 2, Abs 2 und 5 und § 97 Abs 2: Die Ergänzungszulage in Cent. `hoehererMonatsbezugBeiDauer`: bei dauernder Betrauung höherer Monatsbezug (Z 2). `art`: Z 1 Fixgehalt (mit
    Ausschluss nach Abs 5), Z 2 höhere Funktionszulage oder Z 3 weder Fixgehalt noch Zulage (nicht in der Ausbildungsphase). `some 0`: keine.
    @key p94a/abs1/z2 @key p94a/abs2/satz1 @key p94a/abs2/z1/satz1 @key p94a/abs2/z1/lita @key p94a/abs2/z1/litb @key p94a/abs2/z2/satz1 @key p94a/abs2/z2/lita
    @key p94a/abs2/z2/litb @key p94a/abs2/z2/s1 @key p94a/abs2/z3 @key p94a/abs5 -/
def ergaenzungszulage94a (v : Voruebergehend) (hoehererMonatsbezugBeiDauer ausbildungsphaseGesperrt : Bool) (art : GehG.Verwendungsaenderung.Art36b) : Nat :=
  if voraussetzungen94a v && hoehererMonatsbezugBeiDauer && !ausbildungsphaseGesperrt then GehG.Verwendungsaenderung.betrag36b art else 0

example : ergaenzungszulage94a musterVoruebergehend true false (.hoehereZulage 10000 50000 3000) = 37000 ∧
    ergaenzungszulage94a musterVoruebergehend true false (.fixgehalt 800000 1206250 false) = 406250 ∧
    ergaenzungszulage94a musterVoruebergehend true false (.fixgehalt 800000 1206250 true) = 0 ∧
    ergaenzungszulage94a musterVoruebergehend true false (.ohneZulage 30000 1000 false) = 29000 ∧
    ergaenzungszulage94a musterVoruebergehend true false (.ohneZulage 30000 1000 true) = 0 ∧
    ergaenzungszulage94a musterVoruebergehend true true (.hoehereZulage 10000 50000 0) = 0 ∧
    ergaenzungszulage94a musterVoruebergehend false false (.hoehereZulage 10000 50000 0) = 0 ∧
    ergaenzungszulage94a { musterVoruebergehend with bis := ⟨2027, 3, 1⟩ } true false (.hoehereZulage 10000 50000 0) = 0 := by decide +kernel

/-- § 94a Abs 3 Satz 1: Durch die Ergänzungszulage aller Mehrleistungen abgegolten: M BO 1 Gruppen 5 bis 9, M ZO 1 Gruppen 5 bis 7, M BO 2, M ZO 2 und M ZO 3 Gruppen 8 und 9.
    @key p94a/abs3/satz1 -/
def abgegolten94a (g : MGruppe) (fg : Nat) : Bool :=
  match g with
  | .mbo1 => 5 ≤ fg && fg ≤ 9
  | .mzo1 => 5 ≤ fg && fg ≤ 7
  | .mbo2 | .mzo2 | .mzo3 => fg == 8 || fg == 9
  | _ => false

example : abgegolten94a .mbo1 9 = true ∧ abgegolten94a .mbo1 10 = false ∧ abgegolten94a .mbo1 4 = false ∧ abgegolten94a .mzo1 7 = true ∧ abgegolten94a .mzo1 8 = false ∧
    abgegolten94a .mzo3 9 = true ∧ abgegolten94a .mbo2 7 = false ∧ abgegolten94a .mbuo 8 = false := by decide

example : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10].filter (abgegolten94a .mbo1) = [5, 6, 7, 8, 9] ∧ [1, 2, 3, 4, 5, 6, 7, 8, 9].filter (abgegolten94a .mzo1) = [5, 6, 7] ∧
    [1, 2, 3, 4, 5, 6, 7, 8, 9].filter (abgegolten94a .mbo2) = [8, 9] := by decide

/-- § 94a Abs 3 Satz 2: Der Anteil für zeitliche Mehrleistungen entspricht dem bei Ernennung (§ 87 Abs 4 oder § 91 Abs 4); höchstens die Ergänzungszulage.
    @key p94a/abs3/satz2 @key p94a/abs3/satz3 -/
def zeitanteil94a (zulage mehrleistungsAnteilBeiErnennung : Nat) : Nat := GehG.Verwendungsaenderung.zeitanteil36b zulage mehrleistungsAnteilBeiErnennung

example : zeitanteil94a 40000 145390 = 40000 ∧ zeitanteil94a 400000 145390 = 145390 := by decide

end AustrianLawLean.GehG.MilitaerAenderung
