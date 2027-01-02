import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner landwirtschaftliches Schulgesetz 1993 (K-LSchG): Aufnahme in die Fachschule (§§ 29 und 31)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner landwirtschaftliches Schulgesetz 1993 - K-LSchG, Gesetzesnummer `20000034`: § 29
(`LKT40002257`, seit 25. Februar 1993), § 31 (`LKT40014870`, seit 1. September 2020); abgerufen am 1. Jänner 2027. Die Änderung durch
LGBl. Nr. 94/2026 betrifft §§ 29 und 31 nicht.

Dazu Kärntner landwirtschaftliche Schulverordnung, Gesetzesnummer `20000290`: § 7 (`LKT40011084`, seit 13. August 2016), abgerufen am
2. Jänner 2027. Die letzte Änderung der Verordnung (LGBl. Nr. 71/2026, kundgemacht am 5. November 2026, im Landesgesetzblatt gelesen) betrifft
§ 7 nicht.

Zitate:
* **§ 31 Abs 1 lit b**: „erfolgreicher Abschluss der ersten Schulstufe der Berufsschule der gleichen Fachrichtung, wenn das
  Unterrichtsausmaß in dieser Schulstufe mindestens 600 Unterrichtsstunden beträgt“
* **§ 31 Abs 1 lit c**: „bei Nichterfüllen der Voraussetzungen im Sinne der lit. b eine einjährige Berufstätigkeit oder ein einjähriger
  Schulbesuch nach Erfüllung der allgemeinen Schulpflicht sowie die erfolgreiche Ablegung einer Eignungsprüfung.“
* **§ 31 Abs 5**: „Die körperliche Eignung ist durch die Vorlage eines ärztlichen Zeugnisses nachzuweisen, welches nicht älter als vier
  Wochen ist und die erforderliche Eignung feststellt.“
* **§ 29 Abs 5 lit a**: „für Fachschulen im Sinne des Abs 4 lit a mit mindestens 1300 und höchstens 1500 Unterrichtsstunden, verteilt auf ein
  oder zwei Schulstufen,“

* **§ 7 Abs 4 der Schulverordnung**: „Aufnahmevoraussetzung in die Fachschule für Erwachsene ist: ein Lehrabschluss oder die erfolgreiche
  Absolvierung der 11. Schulstufe einer mittleren oder höheren Schule; bei fehlendem positiven Abschluss ist die Ablegung einer
  Eignungsprüfung gemäß § 8 notwendig.“

## Geltungsbeginn

Das Ergebnis mit Stichtag wird ab 1. September 2020 gerechnet (Fassung von § 31); vor diesem Tag `none`.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`K-LSchG`, Verfassungsgerichtshof, Oberster Gerichtshof, Verwaltungsgerichtshof und Landesverwaltungsgerichte, nur Rechtssätze): kein Rechtssatz gefunden.

## Lesarten

* **Vier Wochen (§ 31 Abs 5)**: Das ist eine Altersgrenze des Zeugnisses, keine Frist für eine Handlung. Ein Zeugnis, das 28 Tage alt ist,
  ist nicht älter als vier Wochen; ab 29 Tagen ist es älter. Eine Verlängerung wegen eines Wochenendes rechnet das Modell nicht.
* **Ein Jahr Berufstätigkeit oder Schulbesuch (§ 31 Abs 1 lit c)**: Eingabe, nicht aus Daten gerechnet.
* **Vorbildung bei § 29 Abs 4 lit d** (Fachschule für Erwachsene): § 7 Abs 4 der Schulverordnung nennt den Lehrabschluss oder die 11.
  Schulstufe, ohne positiven Abschluss eine Eignungsprüfung. § 31 Abs 4 lit b verlangt eine Schulausbildung nach der allgemeinen
  Schulpflicht oder einen Lehrabschluss. Wer nur die Prüfung bestanden hat und weder das eine noch das andere hat, ist `offen`.
* **„Bei fehlendem positiven Abschluss“ (§ 7 Abs 4 der Schulverordnung)**: Irgendeine Schulausbildung nach der allgemeinen Schulpflicht
  zusammen mit der Eignungsprüfung genügt im Modell. Gegenlesart: Die Prüfung ersetzt nur den positiven Abschluss der 11. Schulstufe.

## Nicht modelliert

* Eignungsprüfung (§§ 33 bis 35), Aufnahmsprüfung beim Übertritt in eine höhere Schulstufe (§ 36a) und Höchstdauer des Besuches (§ 60
  Abs 2).
* Das Aufnahmeverfahren (§§ 32 bis 35: Anmeldung, Reihung, Eignungsprüfung) und die Zahl der Plätze.
* Von der Schulverordnung (`20000290`) nur § 7 Abs 4; die Anmeldefrist (§ 7 Abs 1 bis 3), die Eignungsprüfung (§ 8) und der Rest sind
  nicht modelliert. Die im RIS mitgeführte
  Durchführungsverordnung zur Gefahren- und Feuerpolizeiordnung (`20000922`) betrifft den Brandschutz, nicht die Aufnahme.
* § 5 Abs 3 bis 9 (wann eine öffentliche Fachschule ablehnen darf: Voraussetzungen, Überfüllung, Unterrichtssprache; Zeugnis der früheren
  Schule; Privatschulen) und § 6 (außerordentliche Schüler).
* § 32 Abs 5: für Privatschulen gelten die Regeln des Aufnahmeverfahrens nicht; eine Aufnahme trotz fehlender Aufnahmevoraussetzungen ist
  rechtsunwirksam.
* § 1 Abs 3 (ausgenommene Schulen, etwa für Forstpersonal) und § 112 (Verordnung der Landesregierung bei Katastrophen).
* § 29 Abs 2, 3 und 6 (Organisationsform), § 30 (Lehrplan).

@nicht-modelliert 20000034/p29@LKT40002257/t1: Überschrift
@nicht-modelliert 20000034/p29@LKT40002257/abs1: Fachbereiche der Fachschulen, ohne Rechtsfolge für Aufnahmewerber
@nicht-modelliert 20000034/p29@LKT40002257/abs2: ganzjährige oder saisonmäßige Führung und Zahl der Schulstufen (im RIS ist Abs 3 hier mitgeführt), Organisation

## Befunde

* **Lit c ist der zweite Weg** (`ohne_berufsschule_pruefung_noetig`): Bei der Fachschule, die die Berufsschule voraussetzt, ersetzt ein
  Jahr Berufstätigkeit oder Schule den Berufsschulabschluss nur zusammen mit einer bestandenen Eignungsprüfung.
* **Das Zeugnis** (`zeugnis_aelter_vier_wochen_nie`): Mit einem Zeugnis, das älter als vier Wochen ist, ist die Voraussetzung bei keiner Art erfüllt.
-/

-- Modultabelle: §§ 29 und 31 Kärntner landwirtschaftliches Schulgesetz 1993 (Aufnahmevoraussetzungen und Unterrichtsausmaß der Fachschulen) | `ohne_berufsschule_pruefung_noetig`, `zeugnis_aelter_vier_wochen_nie`

namespace AustrianLawLean.KrntLSchG.Fachschule

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Die Arten der Fachschule nach ihrem Aufbau (§ 29 Abs 4). -/
inductive Art where
  /-- lit a: setzt den Besuch der Berufsschule voraus. -/
  | setztBerufsschuleVoraus
  /-- lit b: auch die Berufsschulpflicht kann erfüllt werden. -/
  | mitBerufsschulpflicht
  /-- lit c: neuntes Schuljahr und Berufsschulpflicht können erfüllt werden. -/
  | mitNeuntemSchuljahr
  /-- lit d: baut auf Berufsausbildung oder Schulausbildung nach der allgemeinen Schulpflicht auf. -/
  | aufbauend
  deriving DecidableEq, Repr

/-- Tatsachen über den Aufnahmewerber (Pflichtfelder). -/
structure Bewerber where
  /-- § 31 Abs 5: Alter des ärztlichen Zeugnisses in Tagen. -/
  zeugnisAlterTage : Nat
  /-- § 31 Abs 5: das Zeugnis stellt die erforderliche körperliche Eignung fest. -/
  zeugnisStelltEignungFest : Bool
  /-- § 31 Abs 1 lit b: erste Schulstufe der Berufsschule der gleichen Fachrichtung ohne „Nicht genügend“ abgeschlossen. -/
  berufsschuleStufe1Erfolgreich : Bool
  /-- § 31 Abs 1 lit b: Unterrichtsstunden dieser Schulstufe. -/
  berufsschuleStufe1Stunden : Nat
  /-- § 31 Abs 1 lit c: ein Jahr Berufstätigkeit oder Schulbesuch nach der allgemeinen Schulpflicht. -/
  einJahrDanach : Bool
  /-- § 31 Abs 1 lit c, Abs 3 lit c: Eignungsprüfung bestanden. -/
  eignungspruefungBestanden : Bool
  /-- § 31 Abs 2 lit b: allgemeine Schulpflicht erfüllt. -/
  allgemeineSchulpflichtErfuellt : Bool
  /-- § 31 Abs 3 lit b: die ersten acht Jahre der allgemeinen Schulpflicht erfolgreich erfüllt. -/
  achtJahreErfolgreich : Bool
  /-- § 31 Abs 4 lit b, § 7 Abs 4 der Schulverordnung: Lehrabschluss. -/
  lehrabschluss : Bool
  /-- § 7 Abs 4 der Schulverordnung: 11. Schulstufe einer mittleren oder höheren Schule erfolgreich absolviert. -/
  elfteSchulstufeErfolgreich : Bool
  /-- § 31 Abs 4 lit b: eine Schulausbildung nach der allgemeinen Schulpflicht ist erfolgt (auch ohne positiven Abschluss). -/
  schulausbildungDanach : Bool

/-- Die körperliche Eignung ist nachgewiesen (§ 31 Abs 5): das Zeugnis stellt sie fest und ist höchstens 28 Tage alt.

@key 20000034/p31@LKT40014870/abs5 -/
def koerperlichNachgewiesen (b : Bewerber) : Bool := b.zeugnisStelltEignungFest && decide (b.zeugnisAlterTage ≤ 28)

/-- Die Voraussetzungen der Art, ohne die körperliche Eignung.

@key 20000034/p31@LKT40014870/abs1
@key 20000034/p31@LKT40014870/abs2
@key 20000034/p31@LKT40014870/abs3
@key 20000034/p31@LKT40014870/abs4 -/
def vorbildungErfuellt : Art → Bewerber → Wertung
  | .setztBerufsschuleVoraus, b =>
      Wertung.ofBool ((b.berufsschuleStufe1Erfolgreich && decide (600 ≤ b.berufsschuleStufe1Stunden))
        || (b.einJahrDanach && b.eignungspruefungBestanden))
  | .mitBerufsschulpflicht, b => Wertung.ofBool b.allgemeineSchulpflichtErfuellt
  | .mitNeuntemSchuljahr, b => Wertung.ofBool (b.achtJahreErfolgreich || b.eignungspruefungBestanden)
  | .aufbauend, b =>
      if b.lehrabschluss || b.elfteSchulstufeErfolgreich then .ja
      else if !b.eignungspruefungBestanden then .nein
      else if b.schulausbildungDanach then .ja
      else .offen

/-- Sind die Aufnahmevoraussetzungen des § 31 erfüllt? `ja` heißt nur: diese Voraussetzungen; Verfahren und Plätze sind nicht geprüft. -/
def voraussetzungenNach31 (a : Art) (b : Bewerber) : Wertung :=
  Wertung.und (Wertung.ofBool (koerperlichNachgewiesen b)) (vorbildungErfuellt a b)

/-- Die Voraussetzungen am `stichtag`; vor der Fassung `none`. -/
def voraussetzungenAm (stichtag : Datum) (a : Art) (b : Bewerber) : Option Wertung :=
  if stichtag.lt ⟨2020, 9, 1⟩ then none else some (voraussetzungenNach31 a b)

/-- Liegt das Unterrichtsausmaß in den Pflichtgegenständen in den Grenzen des § 29 Abs 5 (Schulstufen: höchstens vier, § 29 Abs 3)? `stufen`
    ist die Zahl der Schulstufen,
    `ersteStufe` die Stunden der ersten (nur für lit c).

@key 20000034/p29@LKT40002257/abs4 -/
def ausmassInGrenzen (a : Art) (stunden stufen ersteStufe : Nat) : Bool :=
  match a with
  | .setztBerufsschuleVoraus => decide (1300 ≤ stunden ∧ stunden ≤ 1500 ∧ 1 ≤ stufen ∧ stufen ≤ 2)
  | .mitBerufsschulpflicht => decide (1800 ≤ stunden ∧ stunden ≤ 2100 ∧ 2 ≤ stufen ∧ stufen ≤ 4)
  | .mitNeuntemSchuljahr => decide (2800 ≤ stunden ∧ stunden ≤ 6000 ∧ 2 ≤ stufen ∧ stufen ≤ 4 ∧ 1300 ≤ ersteStufe)
  | .aufbauend => decide (500 ≤ stunden ∧ 1 ≤ stufen ∧ stufen ≤ 4)

/-! ## Beweise -/

/-- Ein Zeugnis, das älter als vier Wochen ist, erfüllt die Voraussetzungen bei keiner Art. -/
theorem zeugnis_aelter_vier_wochen_nie (a : Art) (b : Bewerber) (h : 28 < b.zeugnisAlterTage) : voraussetzungenNach31 a b = .nein := by
  have : koerperlichNachgewiesen b = false := by
    simp [koerperlichNachgewiesen, Nat.not_le.mpr h]
  unfold voraussetzungenNach31
  rw [this]
  cases vorbildungErfuellt a b <;> rfl

/-- Ohne bestandene Eignungsprüfung genügt ein Jahr Berufstätigkeit nicht (§ 31 Abs 1 lit c: „sowie“). -/
theorem ohne_berufsschule_pruefung_noetig (b : Bewerber) (h1 : b.berufsschuleStufe1Erfolgreich = false)
    (h2 : b.eignungspruefungBestanden = false) : voraussetzungenNach31 .setztBerufsschuleVoraus b = .nein := by
  have : vorbildungErfuellt .setztBerufsschuleVoraus b = .nein := by
    simp [vorbildungErfuellt, h1, h2, Wertung.ofBool]
  unfold voraussetzungenNach31
  rw [this]
  cases koerperlichNachgewiesen b <;> rfl

/-! ## Beispiele -/

/-- Bewerber mit zwei Wochen altem Zeugnis, erster Schulstufe mit 600 Stunden und erfüllter Schulpflicht. -/
def musterBewerber : Bewerber := ⟨14, true, true, 600, false, false, true, false, false, false, false⟩

example : voraussetzungenNach31 .setztBerufsschuleVoraus musterBewerber = .ja := by decide
example : voraussetzungenNach31 .setztBerufsschuleVoraus { musterBewerber with berufsschuleStufe1Stunden := 599 } = .nein := by decide
example : voraussetzungenNach31 .setztBerufsschuleVoraus
    { musterBewerber with berufsschuleStufe1Stunden := 599, einJahrDanach := true, eignungspruefungBestanden := true } = .ja := by decide
example : voraussetzungenNach31 .mitBerufsschulpflicht musterBewerber = .ja := by decide
example : voraussetzungenNach31 .mitNeuntemSchuljahr musterBewerber = .nein := by decide
example : voraussetzungenNach31 .mitNeuntemSchuljahr { musterBewerber with eignungspruefungBestanden := true } = .ja := by decide
example : voraussetzungenNach31 .aufbauend musterBewerber = .nein := by decide
example : voraussetzungenNach31 .aufbauend { musterBewerber with lehrabschluss := true } = .ja := by decide
example : voraussetzungenNach31 .aufbauend { musterBewerber with elfteSchulstufeErfolgreich := true } = .ja := by decide
example : voraussetzungenNach31 .aufbauend { musterBewerber with schulausbildungDanach := true, eignungspruefungBestanden := true } = .ja := by decide
example : voraussetzungenNach31 .aufbauend { musterBewerber with schulausbildungDanach := true } = .nein := by decide
example : voraussetzungenNach31 .aufbauend { musterBewerber with eignungspruefungBestanden := true } = .offen := by decide
example : voraussetzungenNach31 .mitBerufsschulpflicht { musterBewerber with zeugnisAlterTage := 28 } = .ja := by decide
example : voraussetzungenNach31 .mitBerufsschulpflicht { musterBewerber with zeugnisAlterTage := 29 } = .nein := by decide
example : voraussetzungenNach31 .mitBerufsschulpflicht { musterBewerber with zeugnisStelltEignungFest := false } = .nein := by decide
example : voraussetzungenAm ⟨2020, 8, 31⟩ .mitBerufsschulpflicht musterBewerber = none := by decide
example : voraussetzungenAm ⟨2020, 9, 1⟩ .mitBerufsschulpflicht musterBewerber = some .ja := by decide

example : ausmassInGrenzen .setztBerufsschuleVoraus 1300 1 0 = true := by decide
example : ausmassInGrenzen .setztBerufsschuleVoraus 1501 2 0 = false := by decide
example : ausmassInGrenzen .mitBerufsschulpflicht 1800 2 0 = true := by decide
example : ausmassInGrenzen .mitBerufsschulpflicht 1800 1 0 = false := by decide
example : ausmassInGrenzen .mitNeuntemSchuljahr 2800 2 1300 = true := by decide
example : ausmassInGrenzen .mitNeuntemSchuljahr 2800 2 1299 = false := by decide
example : ausmassInGrenzen .aufbauend 499 1 0 = false := by decide
example : ausmassInGrenzen .aufbauend 500 1 0 = true := by decide
example : ausmassInGrenzen .aufbauend 500 0 0 = false := by decide
example : ausmassInGrenzen .mitBerufsschulpflicht 1800 5 0 = false := by decide

end AustrianLawLean.KrntLSchG.Fachschule
