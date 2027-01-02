import AustrianLawLean.GehG.Verwendungsaenderung
import AustrianLawLean.GehG.ExekutivGehalt

/-!
# Bundesbeamte, Exekutivdienst: Verwendungsänderung, Versetzung und Ergänzungszulagen (§§ 76 bis 77a GehG 1956)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`)
§ 76 (`NOR40249938`), § 77 (`NOR40133959`), § 77a (`NOR40274338`).

Personenkreis: Beamtinnen und Beamte des Bundes des Exekutivdienstes. Nicht Vertragsbedienstete, nicht Landes- oder Gemeindebedienstete. Die dienstrechtliche
Wahrung der Einstufung (§§ 145b, 145d BDG) steht in `BDG.ExekutivMilitaer`; hier geht es um die Geldleistung.

Zitate:
* **§ 76 Abs 8 GehG:** „Solange der Beamte des Exekutivdienstes der betreffenden Verwendungsgruppe angehört und er nicht schriftlich einer niedrigeren Einstufung zustimmt,
  bleibt eine auf Grund der Wahrungsbestimmungen der Abs. 3 oder 4 Z 1 oder auf Grund des Abs. 7 für die Bemessung der Funktionszulage heranzuziehende Funktionsgruppe
  auch bei neuerlichen Verwendungsänderungen oder Versetzungen gewahrt“
* **§ 77 Abs 1 GehG:** „Sind für die Abberufung von einem Arbeitsplatz Gründe maßgebend, die der Beamte des Exekutivdienstes nicht zu vertreten hat, gebührt ihm bei
  Anwendung des § 76 Abs. 1 bis 4 zusätzlich eine ruhegenußfähige Ergänzungszulage.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (VwGH, Rechtssätze unter „GehG §76“: 4 Treffer, alle gelesen; „GehG §77“: 4 Treffer, nur Kopfdaten).
* **VwGH 2013/12/0024 (ECLI:AT:VWGH:2013:2013120024.X02):** Die Wahrung nach § 76 Abs 3 findet auf die Ergänzungszulage nach § 77a keine Anwendung (`ergaenzungszulage77a`
  rechnet ohne sie).
* **VwGH 2012/12/0141 (ECLI:AT:VWGH:2013:2012120141.X01):** § 145b Abs 1 BDG wahrt eine Einstufung, § 76 Abs 3 GehG eine Geldleistung.

## Spannungen

**Bloße Wortlautfragen:**
* § 77 Abs 9 nennt die „Ergänzungszulage nach Abs. 2“; Abs 2 regelt nur das Erlöschen, die Bemessung steht in Abs 1. So schon die Kundmachung
  BGBl. I Nr. 7/2003, offenbar nach dem Muster des § 36 Abs 8. Gerechnet ist der Satz als Bemessungsregel für Abs 1.
* § 77 Abs 8 ordnet die Anwendung des § 32 an, den das geltende Gesetz nicht mehr enthält (in Kraft bis 31. Dezember 2002). Abs 8 trat mit
  diesem Tag in Kraft; § 74b in derselben Novelle verweist ausdrücklich auf § 32 „in der am 31. 12. 2002 geltenden Fassung“, Abs 8 nicht. Die Prozentsätze sind als Funktion geführt, ihre
  Anwendung hängt an der Eingabe, ob § 32 weiterwirkt.

## Annahmen

* Die Monate seit der Zuweisung zählen ab 0 (erster Monat); der Ablauf der drei Jahre ist das Erlöschen.
* Beträge in Cent, kaufmännisch gerundet.
* Die Fristen des § 77a (sechs Monate, zwei Jahre) sind in ganzen Monaten und Tagen wie in `GehG.Verwendungsaenderung.voraussetzungen36b` gerechnet.

## Nicht modelliert

* Die dienstrechtliche Bewertung der Arbeitsplätze nach § 143 BDG.

@nicht-modelliert p77/abs8/s1/satz2: Einrechnung von Fixgehalts- und § 32 Abs 4 Zeiten in die Anspruchsdauer; Folge: die Dauer ist als Jahreszahl einzugeben

## Mutationsprüfung

117 Mutanten, 103 gültig, 101 getötet. Die zwei überlebenden sind gleichwertig: das zweite Argument der aufgerufenen Funktion `erlischt` wirkt ohne Abberufung nach § 141a nicht,
und `zeitanteil77a` ist ein Minimum (Argumente vertauschbar).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 77, 77a GehG 1956 | `gehg_exek_wahrung_e1_e2a`, `gehg_exek_ergaenzung77_sinkt`

namespace AustrianLawLean.GehG.ExekutivAenderung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm)
open BDG.ExekutivMilitaer (EGruppe)
open BDG.Verwaltungsdienst (Grund vertretenNach141a)
open GehG.Verwendungsaenderung (Ausschlussgruende musterAusschluss Voruebergehend musterVoruebergehend)

/-! ## Wirksamkeit und Wahrung (§ 76) -/

/-- § 76 Abs 1 und 2: Die besoldungsrechtlichen Folgen wirken nach Ablauf des Monats der Zuweisung; erfolgt die Änderung mit einem Monatsersten, mit diesem.
    @key p76/abs1/satz1 @key p76/abs2 -/
def folgenAb (zuweisung : Datum) : Datum := GehG.Verwendungsaenderung.folgenAb zuweisung

/-- § 76 Abs 1 Z 1 und 2: Bei niedrigerer neuer Funktionszulage gebührt diese, ohne neue entfällt die bisherige. `none`: Abs 1 senkt nichts.
    @key p76/abs1/z1 @key p76/abs1/z2 -/
def zulageNachAbs1 (bisher : Nat) (neu : Option Nat) : Option Nat := GehG.Verwendungsaenderung.zulageNachAbs1 bisher neu

example : folgenAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ folgenAb ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧ zulageNachAbs1 500 (some 300) = some 300 ∧ zulageNachAbs1 500 none = some 0 := by decide

/-- § 76 Abs 3 Z 1 und 2: Die Funktionsgruppe, deren Zulage gewahrt bleibt, je Verwendungsgruppe (E 2b und E 2c: keine).
    @key p76/abs3/z1 @key p76/abs3/z2 -/
def wahrungsFunktionsgruppe : EGruppe → Option Nat
  | .e1 => some 3 | .e2a => some 5 | .e2b | .e2c => none

/-- § 76 Abs 3 bis 5: Die Funktionsgruppe (0 = keine Funktionszulage), deren Zulage bei Abberufung gewahrt bleibt. `bisher`: Funktionsgruppe des alten Arbeitsplatzes;
    `neu`: die des zugewiesenen (`none`: kein neuer Arbeitsplatz, Abs 4); `zugestimmt`: schriftliche Zustimmung zur niedrigeren Einstufung; `vertreten`: Abs 5, wer die
    Gründe zu vertreten hat, bekommt keine Wahrung (Grundlaufbahn an ihrer Stelle); `ausgeschlossen`: Fälle der Abs 7 und 10. `none`: offen.
    @key p76/abs3/satz1 @key p76/abs3/s1 @key p76/abs4/satz1 @key p76/abs4/z1 @key p76/abs4/z2 @key p76/abs5 @key p76/abs7/satz2 @key p76/abs10/satz2 -/
def gewahrteGruppe (g : EGruppe) (bisher : Nat) (neu : Option Nat) (zugestimmt ausgeschlossen : Bool) (vertreten : Wertung) : Option Nat :=
  if ausgeschlossen then some (neu.getD 0)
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

example : gewahrteGruppe .e1 7 (some 1) false false .nein = some 3 ∧ gewahrteGruppe .e1 2 (some 1) false false .nein = some 1 ∧
    gewahrteGruppe .e1 3 (some 1) false false .nein = some 3 ∧ gewahrteGruppe .e2a 5 (some 2) false false .nein = some 5 ∧
    gewahrteGruppe .e2a 4 (some 2) false false .nein = some 2 ∧ gewahrteGruppe .e2b 5 (some 0) false false .nein = some 0 ∧
    gewahrteGruppe .e1 7 none false false .nein = some 3 ∧ gewahrteGruppe .e1 2 none false false .nein = some 0 ∧
    gewahrteGruppe .e1 7 (some 1) true false .nein = some 1 ∧ gewahrteGruppe .e1 7 (some 1) false false .ja = some 1 ∧
    gewahrteGruppe .e1 7 (some 1) false false .offen = none ∧ gewahrteGruppe .e1 7 (some 1) false true .nein = some 1 ∧
    gewahrteGruppe .e1 7 none false true .offen = some 0 ∧ gewahrteGruppe .e1 7 none false false .ja = some 0 := by decide

/-- § 76 Abs 6: Hat die Person die Gründe zu vertreten? Organisationsänderungen, nicht vorsätzliche Krankheit und Bewerbung auf eine höhere Funktionsgruppe sind es
    nicht; sonst entscheidet die Wertung. Gleiche Regel wie § 141a Abs 4 BDG.
    @key p76/abs6/satz1 @key p76/abs6/z1 @key p76/abs6/z2 @key p76/abs6/z3 -/
def vertreten (g : Grund) : Wertung := vertretenNach141a g

example : vertreten .organisationsaenderung = .nein ∧ vertreten (.krankheit false) = .nein ∧ vertreten (.krankheit true) = .ja ∧
    vertreten (.bewerbungHoeher true) = .nein := by decide

/-- § 76 Abs 7 und 10: Keine Wahrung nach den Abs 3 und 4, wenn eine nicht dauernde Betrauung nach § 145b Abs 9 und 10 BDG endet oder eine befristete Ernennung nach
    § 145d Abs 1 BDG ohne Weiterbestellung endet oder von der Funktionsgruppe 12 abberufen wird. Ab dem nächsten Monatsersten gebührt das neue Gehalt samt Zulage.
    @key p76/abs7/satz1 @key p76/abs10/satz1 -/
def wahrungAusgeschlossen (endeKabinettOderBetrauung befristungOderFg12Ende : Bool) : Wertung :=
  if endeKabinettOderBetrauung || befristungOderFg12Ende then .ja else .offen

/-- § 76 Abs 8: Bleibt eine gewahrte Funktionsgruppe bei neuerlichen Änderungen? Solange dieselbe Verwendungsgruppe, keine schriftliche Zustimmung und nicht zu
    vertretende Gründe.
    @key p76/abs8 -/
def wahrungBleibt (gleicheVerwendungsgruppe zugestimmtNiedriger : Bool) (vertretenWertung : Wertung) : Wertung :=
  GehG.Verwendungsaenderung.wahrungBleibt gleicheVerwendungsgruppe zugestimmtNiedriger vertretenWertung

/-- § 76 Abs 9: Wird der Bescheid im Verfahren aufgehoben, gebührt für die Zeit mit geringerem Bezug der Bezug des bisherigen Arbeitsplatzes; Nachzahlung je Monat.
    @key p76/abs9 -/
def nachzahlungJeMonat (bisher gezahlt : Nat) : Nat := GehG.Verwendungsaenderung.nachzahlungJeMonat bisher gezahlt

example : wahrungAusgeschlossen true false = .ja ∧ wahrungAusgeschlossen false true = .ja ∧ wahrungAusgeschlossen false false = .offen ∧
    wahrungBleibt true false .nein = .ja ∧ wahrungBleibt true true .nein = .nein ∧ wahrungBleibt false false .nein = .nein ∧
    nachzahlungJeMonat 500 300 = 200 := by decide

/-- Befund: In E 1 bleibt die Zulage der Funktionsgruppe 3, in E 2a die der Funktionsgruppe 5 gewahrt, auch bei niedrigerer neuer Einstufung; in E 2b nichts. -/
theorem gehg_exek_wahrung_e1_e2a :
    gewahrteGruppe .e1 7 (some 1) false false .nein = some 3 ∧ gewahrteGruppe .e2a 7 (some 1) false false .nein = some 5 ∧
    gewahrteGruppe .e2b 0 (some 0) false false .nein = some 0 := by decide

/-! ## Ergänzungszulage (§ 77) -/

/-- § 77 Abs 2 und 3: Ist der Anspruch erloschen? Spätestens drei Jahre nach der Abberufung (`monateSeitAbberufung`; die Prozentsätze des Abs 1 zählen ab der
    Zuweisung), vorher bei Einstufung in dieselbe oder höhere Funktionsgruppe, oder wenn eine Aufforderung zur Bewerbung nicht
    befolgt wird (dieselbe Verwendungs- und Funktionsgruppe, Erfordernisse erfüllt, Bewerbung bei anderem Dienstort zumutbar).
    @key p77/abs2/satz1 @key p77/abs2/satz2 @key p77/abs2/z1 @key p77/abs2/z2 @key p77/abs3/satz1 @key p77/abs3/z1 @key p77/abs3/z2 @key p77/abs3/z3 -/
def erlischt (monateSeitAbberufung : Nat)
    (eingestuftGleichOderHoeher aufforderungNichtBefolgt gleicheGruppe erfuelltBedingungen zumutbarOderSelbesOrt : Bool) : Bool :=
  GehG.Verwendungsaenderung.erlischt monateSeitAbberufung false false eingestuftGleichOderHoeher aufforderungNichtBefolgt gleicheGruppe erfuelltBedingungen zumutbarOderSelbesOrt

example : erlischt 0 true false false false false = true ∧ erlischt 0 false true true true true = true ∧ erlischt 0 false true false true true = false ∧
    erlischt 0 false true true false true = false ∧ erlischt 0 false true true true false = false ∧ erlischt 0 false false true true true = false ∧
    erlischt 35 false false false false false = false ∧ erlischt 36 false false false false false = true := by decide

/-- § 77 Abs 4 und 9: Die Bemessungsbasis der bisherigen Zulage: waren alle Mehrleistungen abgegolten und ist das neu nicht so, 69,11 % der Funktionszulage oder 86,35 % des
    Fixgehalts.
    @key p77/abs4/satz1 @key p77/abs4/z1 @key p77/abs4/z2 @key p77/abs4/s1 @key p77/abs9/satz1 @key p77/abs9/z1 @key p77/abs9/z2 @key p77/abs9/s1 -/
def bemessungsbasis (bisherigeFix bisherAllesAbgegolten neuAbgegolten : Bool) (bisher : Nat) : Nat :=
  GehG.Verwendungsaenderung.bemessungsbasis bisherigeFix bisherAllesAbgegolten neuAbgegolten bisher

/-- § 77 Abs 1, 2 und 6: Die Ergänzungszulage in Cent je Monat: 90 %, 75 % und 50 % des Unterschieds zwischen bisheriger (Bemessungs-)Zulage `basisBisher` und neuer
    Zulage `neu` (0, wenn keine vorgesehen ist) im ersten bis dritten Jahr; keine bei Überstellung, höherer Verwendungsgruppe oder früherer Tätigkeit mit Ergänzungszulage nach § 77a.
    `vertretenWertung`: offen ergibt `none`. @key p77/abs1/satz1 @key p77/abs1/satz2 @key p77/abs1/z1 @key p77/abs1/z2 @key p77/abs1/z3 @key p77/abs1/s1/satz1
    @key p77/abs1/s1/satz2 @key p77/abs2/satz1 @key p77/abs6/satz1 @key p77/abs6/z1 @key p77/abs6/z2 @key p77/abs6/z3 -/
def ergaenzungszulage77 (exekutivdienst : Bool) (vertretenWertung : Wertung) (ueberstellt neuerHoeher fruehererMitErgaenzung77a erloschen : Bool)
    (monate basisBisher neu : Nat) : Option Nat :=
  GehG.Verwendungsaenderung.ergaenzungszulage36 exekutivdienst vertretenWertung
    { musterAusschluss with ueberstellt := ueberstellt, neuerHoeher := neuerHoeher, fruehererHoeherMitErgaenzung := fruehererMitErgaenzung77a }
    erloschen monate basisBisher neu

example : ergaenzungszulage77 true .nein false false false false 0 100000 20000 = some 72000 ∧ ergaenzungszulage77 true .nein false false false false 12 100000 20000 = some 60000 ∧
    ergaenzungszulage77 true .nein false false false false 24 100000 0 = some 50000 ∧ ergaenzungszulage77 true .nein false false false false 36 100000 0 = some 0 ∧
    ergaenzungszulage77 true .nein true false false false 0 100000 0 = some 0 ∧ ergaenzungszulage77 true .nein false true false false 0 100000 0 = some 0 ∧
    ergaenzungszulage77 true .nein false false true false 0 100000 0 = some 0 ∧ ergaenzungszulage77 true .nein false false false true 0 100000 0 = some 0 ∧
    ergaenzungszulage77 true .ja false false false false 0 100000 0 = some 0 ∧ ergaenzungszulage77 true .offen false false false false 0 100000 0 = none ∧
    ergaenzungszulage77 false .nein false false false false 0 100000 0 = none ∧ bemessungsbasis false true false 100000 = 69110 ∧
    bemessungsbasis true false false 100000 = 86350 := by decide

/-- § 77 Abs 5: Die Ergänzungszulage nach Abs 4 ist Nebengebühren für zeit- oder mengenmäßige Mehrleistungen nicht zugrunde zu legen.
    @key p77/abs5 -/
def grundlageFuerNebengebuehren (nachAbs4 : Bool) : Wertung := GehG.Verwendungsaenderung.grundlageFuerNebengebuehren nachAbs4

/-- § 77 Abs 7: In den Fällen des § 76 Abs 10 ist die Ergänzungszulage der Prozentsatz des Unterschieds zwischen dem bisherigen höheren Fixgehalt und dem jeweiligen
    Monatsbezug ohne Teuerungszulage. Nur die Höhe: Ob sie gebührt (nicht zu vertretende Gründe nach Abs 1, kein Erlöschen nach Abs 2, kein Ausschluss nach Abs 6),
    beantwortet `ergaenzungszulage77` mit dem Fixgehalt als `basisBisher` und dem Monatsbezug als `neu`.
    @key p77/abs7 -/
def ergaenzungszulage77Abs7 (monate bisherigesFixgehalt monatsbezugOhneTeuerung : Nat) : Nat :=
  rundeKaufm ((bisherigesFixgehalt - monatsbezugOhneTeuerung) * GehG.Verwendungsaenderung.prozent monate) 100

example : ergaenzungszulage77Abs7 0 1200000 700000 = 450000 ∧ ergaenzungszulage77Abs7 12 1200000 700000 = 375000 ∧ ergaenzungszulage77Abs7 36 1200000 700000 = 0 ∧
    grundlageFuerNebengebuehren true = .nein ∧ grundlageFuerNebengebuehren false = .offen := by decide

/-- § 77 Abs 8: Die Prozentsätze, in denen die Ergänzungszulage nach Abs 7 bei Bezug im letzten Monat des Aktivstands ruhegenussfähig ist, nach der Anspruchsdauer in Jahren.
    § 32 fehlt im geltenden Gesetz: `paragraf32WirktWeiter` ist die Eingabe dazu. `none`: offen, oder weniger als vier Jahre (der Text nennt nichts).
    @key p77/abs8/satz1 @key p77/abs8/z1 @key p77/abs8/z2 @key p77/abs8/z3 @key p77/abs8/z4 @key p77/abs8/z5 @key p77/abs8/z6 @key p77/abs8/s1/satz1 -/
def ruhegenussfaehig77Abs8 (paragraf32WirktWeiter : Wertung) (letzterMonatBezogen : Bool) (jahre : Nat) : Option Nat :=
  if paragraf32WirktWeiter != .ja || !letzterMonatBezogen then none
  else if jahre < 4 then none else some (min 100 (50 + 10 * (jahre - 4)))

example : ruhegenussfaehig77Abs8 .ja true 4 = some 50 ∧ ruhegenussfaehig77Abs8 .ja true 5 = some 60 ∧ ruhegenussfaehig77Abs8 .ja true 8 = some 90 ∧
    ruhegenussfaehig77Abs8 .ja true 9 = some 100 ∧ ruhegenussfaehig77Abs8 .ja true 12 = some 100 ∧ ruhegenussfaehig77Abs8 .ja true 3 = none ∧
    ruhegenussfaehig77Abs8 .offen true 9 = none ∧ ruhegenussfaehig77Abs8 .nein true 9 = none ∧ ruhegenussfaehig77Abs8 .ja false 9 = none := by decide

/-- Befund: Die Ergänzungszulage sinkt mit der Zeit seit der Zuweisung und endet nach drei Jahren. -/
theorem gehg_exek_ergaenzung77_sinkt :
    ergaenzungszulage77 true .nein false false false false 11 100000 0 = some 90000 ∧ ergaenzungszulage77 true .nein false false false false 12 100000 0 = some 75000 ∧
    ergaenzungszulage77 true .nein false false false false 36 100000 0 = some 0 := by decide

/-! ## Ergänzungszulage für vorübergehende Verwendungen (§ 77a) -/

/-- § 77a Abs 1 Z 1: Die Art der Betrauung. -/
inductive Betrauung where
  /-- lit a: nach § 145b Abs 8 in Verbindung mit Abs 9 erster Satz BDG (Kabinett, Büro eines obersten Organs). -/
  | kabinett145b
  /-- lit b: nicht dauernde Betrauung; `v` enthält Dauer und Arbeitsplatz. -/
  | voruebergehend (v : Voruebergehend)
  | andere
  deriving DecidableEq, Repr

/-- § 77a Abs 1 und 1a: Liegen die Voraussetzungen vor? Betrauung nach Z 1, höherer Monatsbezug bei dauernder Betrauung (Z 2) und gleich gebliebener Arbeitsplatz oder
    Bewertungsverfahren.
    @key p77a/abs1/satz1 @key p77a/abs1/z1/satz1 @key p77a/abs1/z1/lita @key p77a/abs1/z1/litb @key p77a/abs1/z2 @key p77a/abs1a/satz1 @key p77a/abs1a/satz2 -/
def voraussetzungen77a (b : Betrauung) (hoehererMonatsbezugBeiDauer gleicherArbeitsplatz bewertungsverfahren : Bool) : Bool :=
  hoehererMonatsbezugBeiDauer && match b with
    | .kabinett145b => gleicherArbeitsplatz || bewertungsverfahren
    | .voruebergehend v => GehG.Verwendungsaenderung.voraussetzungen36b v
    | .andere => false

example : voraussetzungen77a .kabinett145b true true false = true ∧ voraussetzungen77a .kabinett145b true false true = true ∧
    voraussetzungen77a .kabinett145b true false false = false ∧ voraussetzungen77a .kabinett145b false true false = false ∧
    voraussetzungen77a (.voruebergehend musterVoruebergehend) true false false = true ∧
    voraussetzungen77a (.voruebergehend { musterVoruebergehend with bis := ⟨2027, 6, 30⟩ }) true true false = false ∧
    voraussetzungen77a .andere true true true = false := by decide +kernel

/-- § 77a Abs 1a Satz 3 und Z 1, 2: Zusätzliche Kriterien für Projektarbeitsplätze (Dauer sechs Monate bis zwei Jahre, ausnahmsweise sechs Monate länger; Deckung im
    Personalplan). @key p77a/abs1a/satz3 @key p77a/abs1a/z1 @key p77a/abs1a/z2 -/
def projektKriterien (monate : Nat) (begruendeteAusnahme personalplanDeckt : Bool) : Bool :=
  GehG.Verwendungsaenderung.projektKriterien monate begruendeteAusnahme personalplanDeckt

example : projektKriterien 6 false true = true ∧ projektKriterien 5 false true = false ∧ projektKriterien 25 false true = false ∧ projektKriterien 25 true true = true ∧
    projektKriterien 12 false false = false := by decide

/-- § 77a Abs 2: Welche Ziffer. -/
inductive Art77a where
  /-- Z 1: bei Betrauung nach § 145d Abs 1 BDG gebührte ein Fixgehalt; `monatsbezug`, `verguetungen` (§§ 82 bis 83) der Person. -/
  | fixgehalt (monatsbezug verguetungen fix : Nat)
  /-- Z 2: höhere Funktionszulage. -/
  | hoehereZulage (eigene hoehere ergaenzung77 : Nat)
  /-- Z 3: weder Fixgehalt noch Funktionszulage. -/
  | ohneZulage (neue ergaenzung77 : Nat) (inAusbildungsphase : Bool)
  deriving DecidableEq, Repr

/-- § 77a Abs 2 Z 1 bis 3: Die Höhe in Cent.
    @key p77a/abs2/satz1 @key p77a/abs2/z1/satz1 @key p77a/abs2/z1/lita @key p77a/abs2/z1/litb @key p77a/abs2/z2/satz1 @key p77a/abs2/z2/lita @key p77a/abs2/z2/litb
    @key p77a/abs2/z2/s1 @key p77a/abs2/z3 -/
def betrag77a : Art77a → Nat
  | .fixgehalt m v f => f - (m + v)
  | .hoehereZulage e h ez => (h - e) - ez
  | .ohneZulage n ez ausb => if ausb then 0 else n - ez

/-- § 77a Abs 1 bis 2: Die Ergänzungszulage in Cent je Monat; `some 0`: Voraussetzungen fehlen; `none`: nicht Exekutivdienst. -/
def ergaenzungszulage77a (exekutivdienst : Bool) (b : Betrauung) (hoehererMonatsbezug gleicherArbeitsplatz bewertungsverfahren : Bool) (a : Art77a) : Option Nat :=
  if !exekutivdienst then none
  else if voraussetzungen77a b hoehererMonatsbezug gleicherArbeitsplatz bewertungsverfahren then some (betrag77a a) else some 0

example : ergaenzungszulage77a true .kabinett145b true true false (.fixgehalt 400000 20000 1206250) = some 786250 ∧
    ergaenzungszulage77a true .kabinett145b true true false (.hoehereZulage 30000 100000 20000) = some 50000 ∧
    ergaenzungszulage77a true .kabinett145b true true false (.ohneZulage 100000 20000 false) = some 80000 ∧
    ergaenzungszulage77a true .kabinett145b true true false (.ohneZulage 100000 20000 true) = some 0 ∧
    ergaenzungszulage77a true .kabinett145b false true false (.ohneZulage 100000 0 false) = some 0 ∧
    ergaenzungszulage77a false .kabinett145b true true false (.ohneZulage 100000 0 false) = none ∧
    ergaenzungszulage77a true .kabinett145b true false true (.ohneZulage 100000 20000 false) = some 80000 ∧
    ergaenzungszulage77a true .kabinett145b true false false (.ohneZulage 100000 20000 false) = some 0 := by decide +kernel

/-- § 77a Abs 3: In den Funktionsgruppen 8 bis 12 der Verwendungsgruppe E 1 gelten alle Mehrleistungen abgegolten; als Zeitanteil gilt der Anteil, der sich bei einer
    Ernennung ergäbe (§ 74 Abs 4 oder § 74a Abs 4).
    @key p77a/abs3/satz1 @key p77a/abs3/satz2 -/
def abgegolten77a (g : EGruppe) (fg : Nat) : Bool := g == .e1 && decide (8 ≤ fg) && decide (fg ≤ 12)

/-- § 77a Abs 3 Satz 2: Der Zeitanteil, höchstens die Ergänzungszulage selbst. -/
def zeitanteil77a (zulage mehrleistungsAnteilBeiErnennung : Nat) : Nat := GehG.Verwendungsaenderung.zeitanteil36b zulage mehrleistungsAnteilBeiErnennung

example : abgegolten77a .e1 8 = true ∧ abgegolten77a .e1 12 = true ∧ abgegolten77a .e1 13 = false ∧ abgegolten77a .e1 7 = false ∧ abgegolten77a .e2a 9 = false ∧ zeitanteil77a 10000 3000 = 3000 ∧
    zeitanteil77a 2000 3000 = 2000 := by decide

end AustrianLawLean.GehG.ExekutivAenderung
