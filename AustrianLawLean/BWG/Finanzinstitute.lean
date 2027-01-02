import AustrianLawLean.BWG.Niederlassung
import AustrianLawLean.BWG.Auslandstaetigkeit

/-!
# CRR-Finanzinstitute im Binnenmarkt, Tochter- und Enkelunternehmen (§§ 11, 13, 13a, 14 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 11 (`NOR40263585`), § 13 (`NOR40263586`), § 13a (`NOR40234619`), § 14 (`NOR40234620`).

Zitate:
* **§ 11 Abs 1 Z 3:** „das Mutterunternehmen hält mindestens 90 vH der mit den Anteilen oder Aktien des Tochterunternehmens
  verbundenen Stimmrechte;“
* **§ 11 Abs 6:** „Finanzinstitute gemäß Abs. 1, die in Österreich im Wege des freien Dienstleistungsverkehrs“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** §§ 11 und 13 seit 20. Juli 2024, §§ 13a und 14 seit 29. Mai 2021.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: VwGH, VfGH und Justiz zu §§ 11, 13, 13a und 14, je 0 Treffer.

## Spannungen

**Reine Wortlautfragen:**
* § 11 Abs 6 nennt nur „Finanzinstitute gemäß Abs. 1“, Abs 5 „gemäß Abs. 1 oder Abs. 2“. Für ein Institut mit mehreren
  Mutterunternehmen im freien Dienstleistungsverkehr ist die Liste des Abs 6 daher `offen`.
* § 11 Abs 3 Satz 1 lässt die Behörde des Herkunftstaats „folgende Mitteilungen der zuständigen Behörden des Herkunftmitgliedstaates“
  übermitteln.

## Befunde

Für Finanzinstitute aus anderen Mitgliedstaaten ist die Entgegennahme von Einlagen (Nummer 1 des Anhangs I) nicht vom
Pass erfasst.

**Annahmen:** Für mehrere Mutterunternehmen ist die Stimmrechtsschwelle erfüllt, wenn eines allein 90 vH hält; halten sie sie
nur zusammen, ist das `offen`. Anteile in Hundertstel Prozent.

## Nicht modelliert

* @nicht-modelliert p11/abs3/satz1, p11/abs3/z1, p11/abs3/z2, p11/abs3/z3, p11/abs4: Mitteilungen der Heimataufsicht.
* @nicht-modelliert p11/abs3/z4, p11/abs3/z5: Inhalt der Mitteilung; die Anzeigepflicht für Änderungen folgt in p11/abs3/z6/satz2.
* @nicht-modelliert p11/abs3/z6/satz1, p13/abs3/satz1: Namen der Leiter und Übermittlung durch die Behörde.
* @nicht-modelliert p13a/abs3/satz2, p13a/abs3/z1, p13a/abs3/z2, p13a/abs3/z3, p13a/abs3/z4, p13a/abs3/z5, p13a/abs3/z6, p14/abs2/satz2, p14/abs2/z1, p14/abs2/z2, p14/abs2/z3, p14/abs2/z4, p14/abs2/z5, p14/abs2/z6, p13a/abs5/satz2, p14/abs4/satz2: Inhalt der Anzeigen (Beilagen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 13, 13a, 14 BWG: Voraussetzungen des Finanzinstitute-Passes für Tochter und Enkel, Vorschriften, Anzeigen | `bwg_finanzinstitut_tochter`, `bwg_finanzinstitut_vorschriften`, `bwg_finanzinstitut_tabelle`, `bwg_finanzinstitut_grenzen`

namespace AustrianLawLean.BWG.Finanzinstitute

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Niederlassung (Weg)

/-- Die Richtung. -/
inductive Richtung where
  /-- Aus einem anderen Mitgliedstaat nach Österreich (§§ 11, 13). -/
  | herein
  /-- Aus Österreich in einen Mitgliedstaat (§§ 13a, 14). -/
  | hinaus
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 11 Abs 1 bzw. § 13a Abs 1 (Z 1 bis 5) für die unmittelbare Tochter. -/
structure Tochterlage where
  /-- Z 1: jedes Mutterunternehmen ist als CRR-Kreditinstitut zugelassen und hat dort seinen Sitz. -/
  mutterZugelassenMitSitz : Bool
  /-- Mehrere Mutterunternehmen (Abs 2). -/
  mehrereMuetter : Bool
  /-- Z 2: die Tätigkeiten werden im Staat tatsächlich ausgeübt. -/
  tatsaechlichAusgeuebt : Bool
  /-- Z 3: höchster Stimmrechtsanteil eines Mutterunternehmens (Hundertstel Prozent). -/
  anteilHoechste : Nat
  /-- Anteil aller Mutterunternehmen zusammen. -/
  anteilZusammen : Nat
  /-- Z 4: umsichtige Geschäftsführung glaubhaft gemacht. -/
  umsichtigGlaubhaft : Wertung
  /-- Z 4: gesamtschuldnerische Bürgschaft mit Zustimmung der Behörde. -/
  buergschaftMitZustimmung : Bool
  /-- Z 5: in die konsolidierte Aufsicht einbezogen. -/
  konsolidiertEinbezogen : Bool
  deriving DecidableEq, Repr

/-- Z 3: Stimmrechtsanteil ab 90 vH. -/
def neunzigProzent (l : Tochterlage) : Wertung :=
  if 9000 ≤ l.anteilHoechste then .ja
  else if l.mehrereMuetter ∧ 9000 ≤ l.anteilZusammen then .offen
  else .nein

/-- § 11 Abs 1 und 2, § 13a Abs 1 und 2: Sind die Voraussetzungen der Tochter erfüllt? * @key p11/abs1/z1
    * @key p11/abs1/z2
    * @key p11/abs1/z3
    * @key p11/abs1/z4
    * @key p11/abs1/z5
    * @key p11/abs2/satz1
    * @key p11/abs2/z1
    * @key p11/abs2/z2
    * @key p13a/abs1/z1
    * @key p13a/abs1/z2
    * @key p13a/abs1/z3
    * @key p13a/abs1/z4
    * @key p13a/abs1/z5
    * @key p13a/abs2/satz1
    * @key p13a/abs2/z1
    * @key p13a/abs2/z2 -/
def tochterVoraussetzungen (l : Tochterlage) : Wertung :=
  (Wertung.ofBool (l.mutterZugelassenMitSitz && l.tatsaechlichAusgeuebt && l.buergschaftMitZustimmung &&
    l.konsolidiertEinbezogen)).und ((neunzigProzent l).und l.umsichtigGlaubhaft)

/-- Wem ist die umsichtige Geschäftsführung glaubhaft zu machen (`true`: der FMA, sonst der Aufnahmebehörde)? Und wessen
    Zustimmung braucht die Bürgschaft (`true`: FMA)? -/
def glaubhaftUndZustimmung : Richtung → Bool × Bool
  | .herein => (true, false)
  | .hinaus => (false, true)

/-- § 11 Abs 1 Satz 1, § 13 Abs 1: Welche Tätigkeiten des Anhangs I trägt der Pass? Herein nur Nummer 2 bis 17, hinaus der
    ganze Anhang (Nummer 1 bis 17). * @key p11/abs1/satz1
    * @key p13a/abs1/satz1 -/
def taetigkeitErfasst (r : Richtung) (nummer : Nat) : Bool := match r with
  | .herein => decide (2 ≤ nummer ∧ nummer ≤ 17)
  | .hinaus => decide (1 ≤ nummer ∧ nummer ≤ 17)

/-- § 11 Abs 1, § 13a Abs 1: Darf das Finanzinstitut die Tätigkeit ausüben? Berechtigung nach dem Heimatrecht, erfasste
    Tätigkeit, Voraussetzungen. -/
def tochterDarf (r : Richtung) (nummer : Nat) (nachHeimatrechtBerechtigt : Bool) (l : Tochterlage) : Wertung :=
  (Wertung.ofBool (taetigkeitErfasst r nummer && nachHeimatrechtBerechtigt)).und (tochterVoraussetzungen l)

/-- Die Lage des Enkelunternehmens (§§ 13, 14). -/
structure Enkellage where
  /-- Die Zwischengesellschaft erfüllt die Voraussetzungen des § 11 bzw. § 13a. -/
  zwischen : Wertung
  /-- § 13 Abs 2 Z 1: das Mutterfinanzinstitut ist in seinem Staat als Finanzinstitut berechtigt; § 14 Z 1: Mutterfinanzinstitut
      und Enkel in Österreich. -/
  berechtigt : Bool
  /-- Z 2: die Tätigkeiten werden vom Enkelunternehmen dort tatsächlich ausgeübt. -/
  tatsaechlichAusgeuebt : Bool
  /-- Z 3: das übergeordnete Institut ist CRR-Kreditinstitut mit Sitz dort. -/
  obersteZugelassen : Bool
  /-- Z 3: durchgerechneter Anteil (Hundertstel Prozent). -/
  anteilDurchgerechnet : Nat
  /-- Z 4: umsichtige Geschäftsführung glaubhaft gemacht. -/
  umsichtigGlaubhaft : Wertung
  /-- Z 4: Bürgschaft des obersten Instituts und der Zwischengesellschaft mit Zustimmung. -/
  buergschaftMitZustimmung : Bool
  /-- Z 5: in die konsolidierte Aufsicht einbezogen. -/
  konsolidiertEinbezogen : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 1 und 2, § 14 Abs 1: Sind die Voraussetzungen des Enkels erfüllt? * @key p13/abs1/satz1
    * @key p13/abs2/satz1
    * @key p13/abs2/z1
    * @key p13/abs2/z2
    * @key p13/abs2/z3
    * @key p13/abs2/z4
    * @key p13/abs2/z5
    * @key p14/abs1/satz1
    * @key p14/abs1/z1
    * @key p14/abs1/z2
    * @key p14/abs1/z3
    * @key p14/abs1/z4
    * @key p14/abs1/z5 -/
def enkelVoraussetzungen (l : Enkellage) : Wertung :=
  l.zwischen.und ((Wertung.ofBool (l.berechtigt && l.tatsaechlichAusgeuebt && l.obersteZugelassen &&
    decide (9000 ≤ l.anteilDurchgerechnet) && l.buergschaftMitZustimmung && l.konsolidiertEinbezogen)).und l.umsichtigGlaubhaft)

/-- § 13 Abs 1 Satz 2: Der Enkel muss im Sitzstaat zu den Tätigkeiten berechtigt sein. * @key p13/abs1/satz2 -/
def enkelDarf (r : Richtung) (nummer : Nat) (nachHeimatrechtBerechtigt : Bool) (l : Enkellage) : Wertung :=
  (Wertung.ofBool (taetigkeitErfasst r nummer && nachHeimatrechtBerechtigt)).und (enkelVoraussetzungen l)

/-! ## Welche österreichischen Vorschriften gelten (§ 11 Abs 5, 6; § 13 Abs 4, 5) -/

/-- Welche Tätigkeit das Institut erbringt. -/
inductive Taetigkeit where
  /-- § 1 Abs 1 Z 2 bis 8, 11 oder 15 bis 17. -/
  | bankgeschaeftNummern
  /-- § 1 Abs 2, ohne Z 1. -/
  | finanzinstitutOhneZ1
  /-- § 1 Abs 2 Z 1. -/
  | finanzinstitutZ1
  deriving DecidableEq, Repr

/-- Die genannten Vorschriftengruppen. -/
inductive Regel where
  /-- §§ 34 bis 39a, 39e und 94. -/
  | paragraphen34bis39a39e94
  /-- § 39 Abs 3. -/
  | paragraph39Abs3
  /-- § 41. -/
  | paragraph41
  /-- §§ 44 Abs 3 bis 6, 60 bis 63, 74 bis 75 (bis auf § 75 auch bei Z 1). -/
  | pruefungUndMeldung
  /-- § 75. -/
  | paragraph75
  /-- Verordnung (EU) Nr. 575/2013. -/
  | crr
  /-- Übrige in § 69 genannte Gesetze, Verordnungen und Bescheide. -/
  | paragraph69
  deriving DecidableEq, Repr

/-- Gilt die Gruppe in der Zweigstelle (Abs 5 / Abs 4)? * @key p11/abs5/satz1
    * @key p11/abs5/z1
    * @key p11/abs5/z2
    * @key p11/abs5/z3
    * @key p11/abs5/s1
    * @key p13/abs4/satz1
    * @key p13/abs4/z1
    * @key p13/abs4/z2
    * @key p13/abs4/z3
    * @key p13/abs4/s1 -/
def giltZweigstelle : Taetigkeit → Regel → Wertung
  | .bankgeschaeftNummern, .paragraphen34bis39a39e94 => .ja
  | .bankgeschaeftNummern, .paragraph39Abs3 => .ja
  | .bankgeschaeftNummern, .paragraph41 => .ja
  | .bankgeschaeftNummern, .pruefungUndMeldung => .ja
  | .bankgeschaeftNummern, .paragraph75 => .ja
  | .bankgeschaeftNummern, .crr => .offen
  | .bankgeschaeftNummern, .paragraph69 => .ja
  | .finanzinstitutOhneZ1, .paragraphen34bis39a39e94 => .offen
  | .finanzinstitutOhneZ1, .paragraph39Abs3 => .ja
  | .finanzinstitutOhneZ1, .paragraph41 => .ja
  | .finanzinstitutOhneZ1, .pruefungUndMeldung => .offen
  | .finanzinstitutOhneZ1, .paragraph75 => .offen
  | .finanzinstitutOhneZ1, .crr => .offen
  | .finanzinstitutOhneZ1, .paragraph69 => .ja
  | .finanzinstitutZ1, .paragraphen34bis39a39e94 => .offen
  | .finanzinstitutZ1, .paragraph39Abs3 => .ja
  | .finanzinstitutZ1, .paragraph41 => .ja
  | .finanzinstitutZ1, .pruefungUndMeldung => .offen
  | .finanzinstitutZ1, .paragraph75 => .ja
  | .finanzinstitutZ1, .crr => .offen
  | .finanzinstitutZ1, .paragraph69 => .ja

/-- Gilt die Gruppe im Dienstleistungsverkehr (§ 11 Abs 6, § 13 Abs 5)? `mehrereMuetterNachAbs2`: Für sie nennt § 11 Abs 6 nichts.
    * @key p11/abs6/satz1
    * @key p11/abs6/z1
    * @key p11/abs6/z2
    * @key p11/abs6/s1
    * @key p13/abs5/satz1
    * @key p13/abs5/z1
    * @key p13/abs5/z2
    * @key p13/abs5/s1 -/
def giltDienstleistung (mehrereMuetterNachAbs2 : Bool) (t : Taetigkeit) (r : Regel) (nachParagraph13 : Bool) : Wertung :=
  if mehrereMuetterNachAbs2 ∧ !nachParagraph13 then .offen
  else match t, r with
    | .bankgeschaeftNummern, .paragraphen34bis39a39e94 => .ja
    | .bankgeschaeftNummern, .paragraph39Abs3 => .ja
    | .bankgeschaeftNummern, .paragraph69 => .ja
    | .bankgeschaeftNummern, .crr => if nachParagraph13 then .offen else .ja
    | .bankgeschaeftNummern, .paragraph41 => .offen
    | .bankgeschaeftNummern, .pruefungUndMeldung => .offen
    | .bankgeschaeftNummern, .paragraph75 => .offen
    | .finanzinstitutOhneZ1, .paragraph39Abs3 => .ja
    | .finanzinstitutZ1, .paragraph39Abs3 => .ja
    | .finanzinstitutOhneZ1, .paragraph69 => .ja
    | .finanzinstitutZ1, .paragraph69 => .ja
    | .finanzinstitutOhneZ1, .crr => if nachParagraph13 then .offen else .ja
    | .finanzinstitutZ1, .crr => if nachParagraph13 then .offen else .ja
    | .finanzinstitutOhneZ1, .paragraphen34bis39a39e94 => .offen
    | .finanzinstitutOhneZ1, .paragraph41 => .offen
    | .finanzinstitutOhneZ1, .pruefungUndMeldung => .offen
    | .finanzinstitutOhneZ1, .paragraph75 => .offen
    | .finanzinstitutZ1, .paragraphen34bis39a39e94 => .offen
    | .finanzinstitutZ1, .paragraph41 => .offen
    | .finanzinstitutZ1, .pruefungUndMeldung => .offen
    | .finanzinstitutZ1, .paragraph75 => .offen

/-! ## Anzeigen und Änderungen -/

/-- § 11 Abs 3 letzter Satz, § 13 Abs 3 Satz 2: Wurde die Änderung (Z 4 bis 6) rechtzeitig angezeigt? Nach § 9 Abs 5 ein Monat
    vorher. * @key p11/abs3/z6/satz2
    * @key p13/abs3/satz2 -/
def aenderungHerein (angezeigt durchfuehrung : Datum) : Bool :=
  AustrianLawLean.BWG.Niederlassung.aenderungRechtzeitigAngezeigt angezeigt durchfuehrung

/-- § 13a Abs 3 letzter Satz und Abs 6, § 14 Abs 2 und 5: Änderungen der Angaben sind wie nach § 10 Abs 5 anzuzeigen.
    * @key p13a/abs3/s1
    * @key p13a/abs6/satz2
    * @key p14/abs2/s1
    * @key p14/abs5/satz2 -/
def aenderungHinaus (angezeigt durchfuehrung : Datum) : Bool :=
  AustrianLawLean.BWG.Auslandstaetigkeit.aenderungRechtzeitig angezeigt durchfuehrung

/-- § 13a Abs 3 und 5, § 14 Abs 2 und 4: Muss angezeigt werden (Zweigstelle oder erstmaliger Dienstleistungsverkehr)?
    * @key p13a/abs3/satz1
    * @key p13a/abs5/satz1
    * @key p14/abs2/satz1
    * @key p14/abs4/satz1 -/
def anzeigepflicht (weg : Weg) (errichtetZweigstelle erstmalsDienstleistung : Bool) : Bool := match weg with
  | .zweigstelle => errichtetZweigstelle
  | .dienstleistung => erstmalsDienstleistung

/-- § 13a Abs 4, § 14 Abs 3: wie § 10 Abs 3: Übermittlung ohne Zweifel, binnen drei Monaten. * @key p13a/abs4
    * @key p14/abs3 -/
def uebermittlungZweigstelle (zweifel : Wertung) (alleAngaben tag : Datum) : Wertung × Wertung :=
  (AustrianLawLean.BWG.Auslandstaetigkeit.uebermittlungPflicht zweifel,
    AustrianLawLean.BWG.Auslandstaetigkeit.uebermittlungRechtzeitig alleAngaben tag)

/-- § 13a Abs 6 Satz 1, § 14 Abs 5 Satz 1: Übermittlung der Dienstleistungsanzeige binnen eines Monats. * @key p13a/abs6/satz1
    * @key p14/abs5/satz1 -/
def uebermittlungDienstleistung (eingelangt tag : Datum) : Wertung :=
  AustrianLawLean.BWG.Auslandstaetigkeit.dienstleistungUebermitteltRechtzeitig eingelangt tag

/-! ## Beispiele -/

private def gut : Tochterlage := ⟨true, false, true, 9000, 9000, .ja, true, true⟩
private def enkel : Enkellage := ⟨.ja, true, true, true, 9000, .ja, true, true⟩

/-- **Tochter:** alle fünf Voraussetzungen, 90 vH als Untergrenze; mehrere Mutterunternehmen nur zusammen `offen`; herein ohne
    Nummer 1. -/
theorem bwg_finanzinstitut_tochter :
    tochterDarf .herein 2 true gut = .ja ∧ tochterDarf .herein 1 true gut = .nein ∧ tochterDarf .herein 18 true gut = .nein ∧
    tochterDarf .hinaus 1 true gut = .ja ∧ tochterDarf .hinaus 0 true gut = .nein ∧ tochterDarf .herein 2 false gut = .nein ∧
    tochterVoraussetzungen { gut with anteilHoechste := 8999 } = .nein ∧
    tochterVoraussetzungen { gut with mehrereMuetter := true, anteilHoechste := 6000, anteilZusammen := 9500 } = .offen ∧
    tochterVoraussetzungen { gut with mehrereMuetter := true, anteilHoechste := 6000, anteilZusammen := 8999 } = .nein ∧
    tochterVoraussetzungen { gut with mutterZugelassenMitSitz := false } = .nein ∧
    tochterVoraussetzungen { gut with tatsaechlichAusgeuebt := false } = .nein ∧
    tochterVoraussetzungen { gut with buergschaftMitZustimmung := false } = .nein ∧
    tochterVoraussetzungen { gut with konsolidiertEinbezogen := false } = .nein ∧
    tochterVoraussetzungen { gut with umsichtigGlaubhaft := .offen } = .offen ∧
    glaubhaftUndZustimmung .herein = (true, false) ∧ glaubhaftUndZustimmung .hinaus = (false, true) ∧
    enkelDarf .herein 2 true enkel = .ja ∧ enkelDarf .herein 1 true enkel = .nein ∧ enkelDarf .hinaus 1 true enkel = .ja ∧
    enkelDarf .herein 2 false enkel = .nein ∧ enkelVoraussetzungen { enkel with zwischen := .offen } = .offen ∧
    enkelVoraussetzungen { enkel with zwischen := .nein } = .nein ∧ enkelVoraussetzungen { enkel with berechtigt := false } = .nein ∧
    enkelVoraussetzungen { enkel with tatsaechlichAusgeuebt := false } = .nein ∧
    enkelVoraussetzungen { enkel with obersteZugelassen := false } = .nein ∧
    enkelVoraussetzungen { enkel with anteilDurchgerechnet := 8999 } = .nein ∧
    enkelVoraussetzungen { enkel with buergschaftMitZustimmung := false } = .nein ∧
    enkelVoraussetzungen { enkel with konsolidiertEinbezogen := false } = .nein ∧
    enkelVoraussetzungen { enkel with umsichtigGlaubhaft := .nein } = .nein := by
  decide

/-- **Vorschriften:** Zweigstelle mit Meldungen, Dienstleistung nur mit dem Kern; Anzeigen und Fristen. -/
theorem bwg_finanzinstitut_vorschriften :
    giltZweigstelle .bankgeschaeftNummern .pruefungUndMeldung = .ja ∧ giltZweigstelle .bankgeschaeftNummern .paragraph75 = .ja ∧
    giltZweigstelle .finanzinstitutOhneZ1 .paragraph75 = .offen ∧ giltZweigstelle .finanzinstitutZ1 .paragraph75 = .ja ∧
    giltZweigstelle .finanzinstitutOhneZ1 .paragraph41 = .ja ∧
    giltDienstleistung false .bankgeschaeftNummern .paragraphen34bis39a39e94 false = .ja ∧
    giltDienstleistung false .bankgeschaeftNummern .paragraph41 false = .offen ∧
    giltDienstleistung false .bankgeschaeftNummern .crr false = .ja ∧ giltDienstleistung false .bankgeschaeftNummern .crr true = .offen ∧
    giltDienstleistung false .finanzinstitutOhneZ1 .paragraph39Abs3 false = .ja ∧
    giltDienstleistung false .finanzinstitutZ1 .paragraphen34bis39a39e94 false = .offen ∧
    giltDienstleistung true .bankgeschaeftNummern .paragraphen34bis39a39e94 false = .offen ∧
    giltDienstleistung true .bankgeschaeftNummern .paragraphen34bis39a39e94 true = .ja ∧
    aenderungHerein ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = true ∧ aenderungHerein ⟨2027, 5, 2⟩ ⟨2027, 6, 1⟩ = false ∧
    aenderungHinaus ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = true ∧ aenderungHinaus ⟨2027, 5, 2⟩ ⟨2027, 6, 1⟩ = false ∧
    anzeigepflicht .zweigstelle true false = true ∧ anzeigepflicht .zweigstelle false true = false ∧
    anzeigepflicht .dienstleistung false true = true ∧ anzeigepflicht .dienstleistung true false = false ∧
    uebermittlungZweigstelle .nein ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = (.ja, .ja) ∧
    uebermittlungZweigstelle .ja ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = (.nein, .nein) ∧
    uebermittlungDienstleistung ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ uebermittlungDienstleistung ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by
  decide +kernel

/-- **Geltungstabelle:** Je Tätigkeitsgruppe die Vorschriften in der Zweigstelle (§ 11 Abs 5, § 13 Abs 4) und im
    Dienstleistungsverkehr (§ 11 Abs 6, § 13 Abs 5), in der Reihenfolge §§ 34 bis 39a, § 39 Abs 3, § 41, Prüfung und Meldung,
    § 75, CRR, § 69. -/
theorem bwg_finanzinstitut_tabelle :
    let r : List Regel := [.paragraphen34bis39a39e94, .paragraph39Abs3, .paragraph41, .pruefungUndMeldung, .paragraph75, .crr,
      .paragraph69]
    r.map (giltZweigstelle .bankgeschaeftNummern) = [.ja, .ja, .ja, .ja, .ja, .offen, .ja] ∧
    r.map (giltZweigstelle .finanzinstitutOhneZ1) = [.offen, .ja, .ja, .offen, .offen, .offen, .ja] ∧
    r.map (giltZweigstelle .finanzinstitutZ1) = [.offen, .ja, .ja, .offen, .ja, .offen, .ja] ∧
    r.map (fun x => giltDienstleistung false .bankgeschaeftNummern x false) = [.ja, .ja, .offen, .offen, .offen, .ja, .ja] ∧
    r.map (fun x => giltDienstleistung false .finanzinstitutOhneZ1 x false) = [.offen, .ja, .offen, .offen, .offen, .ja, .ja] ∧
    r.map (fun x => giltDienstleistung false .finanzinstitutZ1 x false) = [.offen, .ja, .offen, .offen, .offen, .ja, .ja] ∧
    r.map (fun x => giltDienstleistung false .bankgeschaeftNummern x true) = [.ja, .ja, .offen, .offen, .offen, .offen, .ja] ∧
    r.map (fun x => giltDienstleistung false .finanzinstitutOhneZ1 x true) = [.offen, .ja, .offen, .offen, .offen, .offen, .ja] ∧
    r.map (fun x => giltDienstleistung false .finanzinstitutZ1 x true) = [.offen, .ja, .offen, .offen, .offen, .offen, .ja] := by
  decide

/-- **Grenzen der Tochter:** 90 vH zusammen mit mehreren Müttern ist offen, die Nummer 17 trägt noch, ohne glaubhafte
    Geschäftsführung darf die Tochter nicht. -/
theorem bwg_finanzinstitut_grenzen :
    let l : Tochterlage := ⟨true, true, true, 8999, 9000, .ja, true, true⟩
    neunzigProzent l = .offen ∧ taetigkeitErfasst .herein 17 = true ∧
    taetigkeitErfasst .hinaus 17 = true ∧ taetigkeitErfasst .hinaus 18 = false ∧
    tochterDarf .herein 2 true { l with anteilHoechste := 9000, umsichtigGlaubhaft := .nein } = .nein := by
  decide

end AustrianLawLean.BWG.Finanzinstitute
