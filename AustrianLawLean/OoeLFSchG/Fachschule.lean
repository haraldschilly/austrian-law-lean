import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Land- und forstwirtschaftliches Schulgesetz (Oö. LFSchG): Aufnahme in die Fachschule (§§ 21, 25 und 26)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Land- und forstwirtschaftliches Schulgesetz, Gesetzesnummer `10000543`: § 19
(`LOO40005968`, seit 1. September 2005), § 21 (`LOO40005969`, seit 1. September 2005), § 25 (`LOO12007884`, seit 12. Juni 1997), § 26
(`LOO12007885`, seit 12. Juni 1997); abgerufen am 1. Jänner 2027.

Zitate:
* **§ 21 Abs 1 Z 2**: „Erfüllung der allgemeinen Schulpflicht, für Fachschulen im Sinn des § 19 Abs. 5 Z. 3 oder 4 die Erfüllung der ersten
  acht Jahre der allgemeinen Schulpflicht“
* **§ 21 Abs 1 Z 3**: „für Fachschulen im Sinn des § 19 Abs. 5 Z. 5 darüber hinaus eine abgeschlossene Berufsausbildung oder eine mindestens
  zweijährig erfolgte Schulausbildung nach Erfüllung der allgemeinen Schulpflicht.“
* **§ 21 Abs 2 Z 2**: „die körperliche Eignung durch die Vorlage eines ärztlichen Zeugnisses, das nicht älter als vier Wochen ist und die
  erforderliche Eignung zweifelsfrei feststellt.“
* **§ 26 Satz 2**: „Berufsschulpflichtige sind nur dann als außerordentliche Schüler aufzunehmen, wenn ihre Aufnahme als ordentliche Schüler
  wegen mangelnder Kenntnis der Unterrichtssprache nicht zulässig ist (§ 25 Abs. 1 Z. 2).“

## Geltungsbeginn

Das Ergebnis mit Stichtag wird ab 1. September 2005 gerechnet (Fassung von § 21); vor diesem Tag `none`.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Normsuche ‚Oö. Land- und forstwirtschaftliches Schulgesetz‘, Verfassungsgerichtshof, Oberster Gerichtshof, Verwaltungsgerichtshof und
Landesverwaltungsgerichte, nur Rechtssätze): kein Rechtssatz gefunden.

## Lesarten

* **Vier Wochen (§ 21 Abs 2 Z 2)**: Altersgrenze des Zeugnisses, keine Handlungsfrist; 28 Tage sind noch nicht älter, 29 sind es.
* **Fachschule nach der Berufsschulpflicht (§ 19 Abs 5 Z 1)**: Diese Fachschulen können erst nach Erfüllung der Berufsschulpflicht besucht
  werden; das Modell führt das als zusätzliche Voraussetzung.

## Für welche Schulen die §§ 25 und 26 gelten

§§ 25 und 26 stehen im III. Hauptstück, das laut Überschrift die öffentlichen Berufs- und Fachschulen betrifft. § 93 Abs 1 Z 4 wendet die
§§ 22 bis 70 auch auf Privatschulen mit Öffentlichkeitsrecht an, mit den Abweichungen beim Aufnahmevertrag (§ 93 Abs 2, § 84).
`ordentlich`, `bewilligungImUnterrichtsjahr` und `ausserordentlich` gelten für diese beiden Arten, nicht für andere Privatschulen.

## Nicht modelliert

* Einstufungsprüfung beim Übertritt (§ 24a), Höchstdauer und Wiederaufnahme (§ 43 Abs 2, § 44 Abs 4, § 47 Abs 7).
* § 1 (ausgenommen sind etwa Fachschulen für Forstpersonal), § 20 Abs 3 (Unterrichtsausmaß), § 24 (Übertritt aus einem anderen Bundesland)
  und § 98 (Schulversuche).
* § 21 Abs 1 Z 2 zweiter Halbsatz (Übertritt aus der ersten Schulstufe einer Berufsschule in die zweite Schulstufe).
* §§ 22 bis 24a (Eignungsfeststellung, Übertritt), § 26a (Anmeldung, Reihung), § 25 Abs 2 Satz 1 mit § 71 Abs 5 im Einzelnen.
* Verordnungen unter dem Gesetz: nicht gelesen.

@nicht-modelliert 10000543/p21/t1: Überschrift
@nicht-modelliert 10000543/p21/abs3: entfallen

## Befunde

* **Außerordentlich nur wegen der Sprache** (`pflichtig_nur_sprache`): Berufsschulpflichtige werden außerordentlich nur aufgenommen, wenn die
  ordentliche Aufnahme an der Unterrichtssprache scheitert.
* **Das Zeugnis** (`altes_zeugnis_nie`): Mit einem Zeugnis, das älter als vier Wochen ist, ist die Voraussetzung bei keiner Art erfüllt.
-/

-- Modultabelle: §§ 21, 25 und 26 Oö. Land- und forstwirtschaftliches Schulgesetz (Aufnahme in die Fachschule, ordentliche und außerordentliche Schüler) | `pflichtig_nur_sprache`, `altes_zeugnis_nie`

namespace AustrianLawLean.OoeLFSchG.Fachschule

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Die Arten der Fachschule nach ihrem Aufbau (§ 19 Abs 5). -/
inductive Art where
  /-- Z 1: erst nach Erfüllung der Berufsschulpflicht. -/
  | nachBerufsschulpflicht
  /-- Z 2: auch die Berufsschulpflicht kann erfüllt werden. -/
  | mitBerufsschulpflicht
  /-- Z 3: das neunte Schuljahr kann erfüllt werden. -/
  | mitNeuntemSchuljahr
  /-- Z 4: neuntes Schuljahr und Berufsschulpflicht. -/
  | mitNeuntemUndBerufsschule
  /-- Z 5: weiterführende Fachschule. -/
  | weiterfuehrend
  deriving DecidableEq, Repr

/-- Tatsachen über den Aufnahmewerber (Pflichtfelder). -/
structure Bewerber where
  /-- § 21 Abs 2 Z 1: positiver Schulerfolg oder Eignungsfeststellung (geistige Eignung). -/
  geistigeEignungNachgewiesen : Bool
  /-- § 21 Abs 2 Z 2: Alter des ärztlichen Zeugnisses in Tagen. -/
  zeugnisAlterTage : Nat
  /-- § 21 Abs 2 Z 2: das Zeugnis stellt die Eignung zweifelsfrei fest. -/
  zeugnisStelltEignungFest : Bool
  /-- § 21 Abs 1 Z 2: allgemeine Schulpflicht erfüllt. -/
  allgemeineSchulpflichtErfuellt : Bool
  /-- § 21 Abs 1 Z 2: die ersten acht Jahre der allgemeinen Schulpflicht erfüllt. -/
  achtJahreErfuellt : Bool
  /-- § 19 Abs 5 Z 1: Berufsschulpflicht erfüllt. -/
  berufsschulpflichtErfuellt : Bool
  /-- § 21 Abs 1 Z 3: abgeschlossene Berufsausbildung. -/
  berufsausbildungAbgeschlossen : Bool
  /-- § 21 Abs 1 Z 3: Monate Schulausbildung nach der allgemeinen Schulpflicht. -/
  schulausbildungDanachMonate : Nat

/-- Die körperliche Eignung ist nachgewiesen (§ 21 Abs 2 Z 2).

@key 10000543/p21/abs2 -/
def koerperlichNachgewiesen (b : Bewerber) : Bool := b.zeugnisStelltEignungFest && decide (b.zeugnisAlterTage ≤ 28)

/-- Die Vorbildung für die Art (§ 21 Abs 1 Z 2 und 3, § 19 Abs 5 Z 1). -/
def vorbildungErfuellt : Art → Bewerber → Bool
  | .nachBerufsschulpflicht, b => b.allgemeineSchulpflichtErfuellt && b.berufsschulpflichtErfuellt
  | .mitBerufsschulpflicht, b => b.allgemeineSchulpflichtErfuellt
  | .mitNeuntemSchuljahr, b => b.achtJahreErfuellt
  | .mitNeuntemUndBerufsschule, b => b.achtJahreErfuellt
  | .weiterfuehrend, b =>
      b.allgemeineSchulpflichtErfuellt && (b.berufsausbildungAbgeschlossen || decide (24 ≤ b.schulausbildungDanachMonate))

/-- Die Aufnahmevoraussetzungen des § 21 (körperliche und geistige Eignung, Vorbildung).

@key 10000543/p21/abs1 -/
def voraussetzungenNach21 (a : Art) (b : Bewerber) : Bool :=
  b.geistigeEignungNachgewiesen && koerperlichNachgewiesen b && vorbildungErfuellt a b

/-- Die Voraussetzungen am `stichtag`; vor der Fassung `none`. -/
def voraussetzungenAm (stichtag : Datum) (a : Art) (b : Bewerber) : Option Bool :=
  if stichtag.lt ⟨2005, 9, 1⟩ then none else some (voraussetzungenNach21 a b)

/-- Aufnahme als ordentlicher Schüler an einer öffentlichen Schule oder einer Privatschule mit Öffentlichkeitsrecht (§ 25 Abs 1, § 93
    Abs 1 Z 4): Voraussetzungen, Unterrichtssprache, gesundheitliche und körperliche Eignung.
    `ja` heißt nur: diese drei Bedingungen; Reihung und Plätze (§ 26a Abs 3) sind nicht geprüft.

@key 10000543/p25/abs1 -/
def ordentlich (voraussetzungen : Bool) (sprache gesundheit : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool voraussetzungen) (Wertung.und sprache gesundheit)

/-- Aufnahme während des Unterrichtsjahres (§ 25 Abs 2). -/
inductive Bewilligung where
  /-- Keine Bewilligung nötig: Zuweisung nach § 9 Abs 3 oder § 71 Abs 5. -/
  | nichtNoetig
  /-- Die Bewilligung ist zu erteilen: wichtige Gründe. -/
  | zuErteilen
  /-- Bewilligung nötig; der Satz nennt nur, wann sie zu erteilen ist, nicht wann sie zu versagen ist. -/
  | noetigOffen
  deriving DecidableEq, Repr

/-- § 25 Abs 2.

@key 10000543/p25/abs2 -/
def bewilligungImUnterrichtsjahr (zugewiesen : Bool) (wichtigeGruende : Wertung) : Bewilligung :=
  if zugewiesen then .nichtNoetig
  else if wichtigeGruende = .ja then .zuErteilen
  else .noetigOffen

/-- Aufnahme als außerordentlicher Schüler an einer öffentlichen Schule oder einer Privatschule mit Öffentlichkeitsrecht (§ 26, § 93 Abs 1
    Z 4): Eignung nach Alter und geistiger Reife und wichtige Gründe; Berufsschulpflichtige nur,
    wenn die ordentliche Aufnahme wegen mangelnder Kenntnis der Unterrichtssprache nicht zulässig ist.

@key 10000543/p26 -/
def ausserordentlich (geeignet gruende : Wertung) (berufsschulpflichtig spracheFehlt : Bool) : Wertung :=
  if berufsschulpflichtig && !spracheFehlt then .nein else Wertung.und geeignet gruende

/-! ## Beweise -/

/-- Ein Zeugnis, das älter als vier Wochen ist, erfüllt die Voraussetzungen bei keiner Art. -/
theorem altes_zeugnis_nie (a : Art) (b : Bewerber) (h : 28 < b.zeugnisAlterTage) : voraussetzungenNach21 a b = false := by
  have : koerperlichNachgewiesen b = false := by
    simp [koerperlichNachgewiesen, Nat.not_le.mpr h]
  simp [voraussetzungenNach21, this]

/-- Berufsschulpflichtige ohne Sprachmangel werden nicht außerordentlich aufgenommen (§ 26 Satz 2, „nur dann“). -/
theorem pflichtig_nur_sprache (g r : Wertung) : ausserordentlich g r true false = .nein := rfl

/-! ## Beispiele -/

/-- Bewerberin mit allen Nachweisen außer dem Abschluss der Berufsschulpflicht und der Berufsausbildung. -/
def musterBewerberin : Bewerber := ⟨true, 14, true, true, true, false, false, 0⟩

example : voraussetzungenNach21 .mitBerufsschulpflicht musterBewerberin = true := by decide
example : voraussetzungenNach21 .nachBerufsschulpflicht musterBewerberin = false := by decide
example : voraussetzungenNach21 .nachBerufsschulpflicht { musterBewerberin with berufsschulpflichtErfuellt := true } = true := by decide
example : voraussetzungenNach21 .mitNeuntemSchuljahr { musterBewerberin with allgemeineSchulpflichtErfuellt := false } = true := by decide
example : voraussetzungenNach21 .mitNeuntemUndBerufsschule { musterBewerberin with achtJahreErfuellt := false } = false := by decide
example : voraussetzungenNach21 .weiterfuehrend musterBewerberin = false := by decide
example : voraussetzungenNach21 .weiterfuehrend { musterBewerberin with schulausbildungDanachMonate := 23 } = false := by decide
example : voraussetzungenNach21 .weiterfuehrend { musterBewerberin with schulausbildungDanachMonate := 24 } = true := by decide
example : voraussetzungenNach21 .weiterfuehrend { musterBewerberin with berufsausbildungAbgeschlossen := true } = true := by decide
example : voraussetzungenNach21 .mitBerufsschulpflicht { musterBewerberin with zeugnisAlterTage := 28 } = true := by decide
example : voraussetzungenNach21 .mitBerufsschulpflicht { musterBewerberin with zeugnisAlterTage := 29 } = false := by decide
example : voraussetzungenNach21 .mitBerufsschulpflicht { musterBewerberin with geistigeEignungNachgewiesen := false } = false := by decide
example : voraussetzungenAm ⟨2005, 8, 31⟩ .mitBerufsschulpflicht musterBewerberin = none := by decide
example : voraussetzungenAm ⟨2005, 9, 1⟩ .mitBerufsschulpflicht musterBewerberin = some true := by decide

example : ordentlich true .ja .ja = .ja := rfl
example : ordentlich true .nein .ja = .nein := rfl
example : ordentlich true .ja .offen = .offen := rfl
example : bewilligungImUnterrichtsjahr true .nein = .nichtNoetig := rfl
example : bewilligungImUnterrichtsjahr false .ja = .zuErteilen := rfl
example : bewilligungImUnterrichtsjahr false .nein = .noetigOffen := rfl
example : ausserordentlich .ja .ja true true = .ja := rfl
example : ausserordentlich .ja .ja false false = .ja := rfl
example : ausserordentlich .nein .ja false false = .nein := rfl

end AustrianLawLean.OoeLFSchG.Fachschule
