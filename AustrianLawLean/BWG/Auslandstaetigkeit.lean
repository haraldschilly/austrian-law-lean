import AustrianLawLean.BWG.Niederlassung
import AustrianLawLean.BWG.Geltungsausnahme
import AustrianLawLean.Grundlagen.Datum

/-!
# Österreichische Kreditinstitute in Mitgliedstaaten (§§ 10, 10a BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 10 (`NOR40163704`), § 10a (`NOR40254328`).

Zitate:
* **§ 10 Abs 3:** „Sofern die FMA in Anbetracht des Vorhabens keinen Grund hat, die Angemessenheit der Verwaltungsstrukturen und der
  Finanzlage des Kreditinstitutes anzuzweifeln, hat sie die Angaben gemäß Abs. 2 längstens binnen drei Monaten nach Einlangen aller
  Angaben der zuständigen Behörde des Aufnahmemitgliedstaates zu übermitteln“
* **§ 10 Abs 5:** „Das Kreditinstitut hat der FMA jede Änderung der Bedingungen der Angaben nach Abs. 2 Z 2 bis 4 und Abs. 4 Z 2
  bis 6 mindestens einen Monat vor deren Durchführung schriftlich anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 10 seit 2. August 2014, § 10a Abs 2 seit 1. August 2023 (EU-UmgrG, BGBl. I Nr. 78/2023).

## Rechtsprechung

Abgefragt am 2. Jänner 2027: VwGH, VfGH und Justiz zu §§ 10 und 10a, je 0 Treffer.

## Spannungen

Keine.

## Befunde

Für die Übermittlung der Angaben über eine neue Zweigstelle hat die FMA drei Monate, für den Dienstleistungsverkehr einen Monat.

**Annahmen:** Die Fristen der FMA laufen ab dem Einlangen aller Angaben; fällt ihr Ende auf ein Wochenende, ist eine Erledigung am
nächsten Werktag `offen`. Ob das Institut bis dahin tätig werden darf, sagt § 10 nicht.

## Nicht modelliert

* @nicht-modelliert p10/abs4/satz1, p10/abs4/z1, p10/abs4/z2, p10/abs4/z3, p10/abs4/z4, p10/abs4/z5, p10/abs4/z6, p10/abs4/z7, p10/abs4/z8, p10/abs4/s1/satz1, p10/abs4/s1/satz2, p10/abs4/s1/satz3: Auskunftspflichten der FMA gegenüber der Behörde des Aufnahmestaats.
* @nicht-modelliert p10/abs8: Meldung der FMA an Kommission und EBA.
* @nicht-modelliert p10a/abs2: sinngemäße Anwendung des EU-UmgrG; dieses Gesetz ist nicht modelliert.
* @nicht-modelliert p10a/abs3/satz1: Wirksamwerden nach dem Personalstatut der übernehmenden Gesellschaft.
* @nicht-modelliert p10a/abs3/satz2: Anmeldung beim Gericht am Sitz der übernehmenden Gesellschaft; welches Gericht, folgt allein aus dem Sitz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 10a BWG: Anzeige und Fristen bei Zweigstelle und Dienstleistung in anderen Mitgliedstaaten, grenzüberschreitende Spaltung | `bwg_ausland_zweigstelle`, `bwg_ausland_dienstleistung`, `bwg_ausland_fristtage`

namespace AustrianLawLean.BWG.Auslandstaetigkeit

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.BWG.Geltungsausnahme

/-- § 10 Abs 1: Darf das Kreditinstitut dort auf diesem Weg tätig werden? Soweit die Konzession dazu berechtigt.
    * @key p10/abs1 -/
def taetigkeitImPass (s : Sonderstellung) (konzessionDeckt : Bool) : Wertung := unter s (Wertung.ofBool konzessionDeckt)

/-- § 10 Abs 2: Muss die Zweigstellenerrichtung angezeigt werden und ist die Anzeige vollständig? `angaben`: Mitgliedstaat,
    Geschäftsplan, Anschrift, Namen der Geschäftsleiter. * @key p10/abs2/satz1
    * @key p10/abs2/satz2
    * @key p10/abs2/z1
    * @key p10/abs2/z2
    * @key p10/abs2/z3
    * @key p10/abs2/z4 -/
def zweigstellenanzeigeVollstaendig (mitgliedstaat geschaeftsplan anschrift geschaeftsleiterNamen : Bool) : Bool :=
  mitgliedstaat && geschaeftsplan && anschrift && geschaeftsleiterNamen

/-- Ist ein Behördenhandeln am Tag `tag` binnen `monate` Monaten nach `ab`? Fällt das Ende auf ein Wochenende, ist der Montag
    danach `offen`. -/
def binnenMonaten (ab : Datum) (monate : Nat) (tag : Datum) : Wertung :=
  if Datum.lt tag ab then .offen
  else
    let ende := ab.plusMonate monate
    if Datum.le tag ende then .ja
    else if 5 ≤ Datum.wochentag ende ∧ Datum.le tag (ende.plusTage (7 - Datum.wochentag ende)) then .offen
    else .nein

/-- § 10 Abs 3: Muss die FMA die Angaben an die Behörde des Aufnahmestaats übermitteln? Nur ohne Grund zum Zweifel.
    * @key p10/abs3 -/
def uebermittlungPflicht (zweifelAnStrukturenOderFinanzlage : Wertung) : Wertung := zweifelAnStrukturenOderFinanzlage.nicht

/-- § 10 Abs 3: Ist die Übermittlung (und der Bescheid an das Institut) rechtzeitig? Drei Monate ab Einlangen aller Angaben.
    * @key p10/abs3 -/
def uebermittlungRechtzeitig (alleAngabenEingelangt tag : Datum) : Wertung := binnenMonaten alleAngabenEingelangt 3 tag

/-- Die Angaben, deren Änderung das Institut anzeigen muss oder nicht. -/
inductive Angabe where
  /-- Abs 2 Z 1: der Mitgliedstaat. -/
  | abs2z1
  /-- Abs 2 Z 2 bis 4: Geschäftsplan, Anschrift, Namen. -/
  | abs2z2bis4
  /-- Abs 4 Z 1: Eigenmittel. -/
  | abs4z1
  /-- Abs 4 Z 2 bis 6. -/
  | abs4z2bis6
  /-- Abs 4 Z 7 und 8. -/
  | abs4z7bis8
  deriving DecidableEq, Repr

/-- § 10 Abs 5 Satz 1: Muss die Änderung vorher schriftlich angezeigt werden? Für die anderen Angaben sagt der Satz nichts:
    `offen`. * @key p10/abs5/satz1 -/
def aenderungAnzuzeigen (s : Sonderstellung) : Angabe → Wertung
  | .abs2z1 => unter s .offen
  | .abs2z2bis4 => unter s .ja
  | .abs4z1 => unter s .offen
  | .abs4z2bis6 => unter s .ja
  | .abs4z7bis8 => unter s .offen

/-- § 10 Abs 5: Frist des Instituts: mindestens einen Monat vorher (wie bei § 9 Abs 5), die der FMA: drei Monate.
    * @key p10/abs5/satz1 -/
def aenderungRechtzeitig (angezeigt durchfuehrung : Datum) : Bool :=
  AustrianLawLean.BWG.Niederlassung.aenderungRechtzeitigAngezeigt angezeigt durchfuehrung

/-- § 10 Abs 5 Satz 2: Übermittelt die FMA die Angaben binnen drei Monaten? * @key p10/abs5/satz2 -/
def aenderungUebermitteltRechtzeitig (eingelangt tag : Datum) : Wertung := binnenMonaten eingelangt 3 tag

/-- § 10 Abs 6: Muss erstmaliger Dienstleistungsverkehr angezeigt werden? * @key p10/abs6 -/
def dienstleistungAnzeigepflicht (s : Sonderstellung) (erstmals : Bool) : Wertung := unter s (Wertung.ofBool erstmals)

/-- § 10 Abs 7: Übermittelt die FMA die Anzeige binnen eines Monats? * @key p10/abs7 -/
def dienstleistungUebermitteltRechtzeitig (eingelangt tag : Datum) : Wertung := binnenMonaten eingelangt 1 tag

/-- § 10a Abs 1: Darf das Institut grenzüberschreitend Vermögen auf diesen Partner abspalten oder von ihm übernehmen? Ein
    CRR-Kreditinstitut nach dem Recht eines anderen Mitgliedstaats mit Sitz, Hauptverwaltung oder Hauptniederlassung in der
    Gemeinschaft. * @key p10a/abs1 -/
def grenzueberschreitendeSpaltung (s : Sonderstellung) (partnerCrrKreditinstitut nachRechtEinesAnderenMitgliedstaats
    sitzOderHauptverwaltungOderNiederlassungInDerGemeinschaft : Bool) : Wertung :=
  unter s (Wertung.ofBool (partnerCrrKreditinstitut && nachRechtEinesAnderenMitgliedstaats &&
    sitzOderHauptverwaltungOderNiederlassungInDerGemeinschaft))

/-- **Zweigstelle:** Anzeige mit allen vier Angaben, Übermittlung ohne Zweifel binnen drei Monaten; Änderungen einen Monat vorher,
    nur für die genannten Angaben. -/
theorem bwg_ausland_zweigstelle :
    let a : Datum := ⟨2027, 3, 1⟩
    taetigkeitImPass .keine true = .ja ∧ taetigkeitImPass .keine false = .nein ∧ taetigkeitImPass .foerderKreditinstitut true = .nein ∧
    taetigkeitImPass .investmentgeschaeft true = .offen ∧
    zweigstellenanzeigeVollstaendig true true true true = true ∧ zweigstellenanzeigeVollstaendig false true true true = false ∧
    zweigstellenanzeigeVollstaendig true false true true = false ∧ zweigstellenanzeigeVollstaendig true true false true = false ∧
    zweigstellenanzeigeVollstaendig true true true false = false ∧
    uebermittlungPflicht .nein = .ja ∧ uebermittlungPflicht .ja = .nein ∧ uebermittlungPflicht .offen = .offen ∧
    uebermittlungRechtzeitig a ⟨2027, 6, 1⟩ = .ja ∧ uebermittlungRechtzeitig a ⟨2027, 6, 2⟩ = .nein ∧
    uebermittlungRechtzeitig a ⟨2027, 2, 28⟩ = .offen ∧
    uebermittlungRechtzeitig ⟨2027, 4, 3⟩ ⟨2027, 7, 3⟩ = .ja ∧ uebermittlungRechtzeitig ⟨2027, 4, 3⟩ ⟨2027, 7, 5⟩ = .offen ∧
    uebermittlungRechtzeitig ⟨2027, 4, 3⟩ ⟨2027, 7, 6⟩ = .nein ∧ uebermittlungRechtzeitig ⟨2027, 4, 4⟩ ⟨2027, 7, 5⟩ = .offen ∧
    aenderungAnzuzeigen .keine .abs2z2bis4 = .ja ∧ aenderungAnzuzeigen .keine .abs4z2bis6 = .ja ∧
    aenderungAnzuzeigen .keine .abs2z1 = .offen ∧ aenderungAnzuzeigen .keine .abs4z1 = .offen ∧
    aenderungAnzuzeigen .keine .abs4z7bis8 = .offen ∧ aenderungAnzuzeigen .foerderKreditinstitut .abs2z2bis4 = .nein ∧
    aenderungRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ = true ∧ aenderungRechtzeitig ⟨2027, 5, 2⟩ ⟨2027, 6, 1⟩ = false ∧
    aenderungUebermitteltRechtzeitig a ⟨2027, 6, 1⟩ = .ja ∧ aenderungUebermitteltRechtzeitig a ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

/-- **Dienstleistung und Spaltung:** nur das erstmalige Tätigwerden ist anzuzeigen, die FMA übermittelt binnen eines Monats; die
    Spaltung braucht alle drei Merkmale. -/
theorem bwg_ausland_dienstleistung :
    dienstleistungAnzeigepflicht .keine true = .ja ∧ dienstleistungAnzeigepflicht .keine false = .nein ∧
    dienstleistungUebermitteltRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    dienstleistungUebermitteltRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    grenzueberschreitendeSpaltung .keine true true true = .ja ∧ grenzueberschreitendeSpaltung .keine false true true = .nein ∧
    grenzueberschreitendeSpaltung .keine true false true = .nein ∧ grenzueberschreitendeSpaltung .keine true true false = .nein ∧
    grenzueberschreitendeSpaltung .investmentgeschaeft true true true = .offen := by
  decide +kernel

/-- **Fristtage genau:** Der Tag des Einlangens zählt mit; endet die Frist an einem Freitag, ist der Samstag danach schon zu
    spät. -/
theorem bwg_ausland_fristtage :
    binnenMonaten ⟨2027, 1, 9⟩ 3 ⟨2027, 1, 9⟩ = .ja ∧ binnenMonaten ⟨2027, 1, 9⟩ 3 ⟨2027, 4, 10⟩ = .nein := by
  decide +kernel

end AustrianLawLean.BWG.Auslandstaetigkeit
