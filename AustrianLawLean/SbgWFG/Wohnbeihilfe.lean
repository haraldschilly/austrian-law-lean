import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Wohnbeihilfe und erweiterte Wohnbeihilfe (§§ 31 bis 34 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 25. Dezember 2026. § 31 (`LSB40028972`), § 32
(`LSB40028973`), § 33 (`LSB40028974`), § 34 (`LSB40028975`), alle in Kraft seit 1. Jänner 2025. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 31 Abs 2 (`LSB40028972`, Auszug):** „Keine Wohnbeihilfe wird in den Fällen des § 25 Abs 2 Z 2 bis 4 gewährt, wobei hinsichtlich der Z 4 bei Überlassung im Rahmen eines „Housing First“ eine einmalige Gewährung bis zur Dauer eines Jahres zulässig ist.“
* **§ 32 Abs 1 (`LSB40028973`, Auszug):** „Die Wohnbeihilfe wird in Höhe der Differenz des maßgeblichen Wohnungsaufwandes zum zumutbaren Wohnungsaufwand gewährt“, „der auf die förderbare Wohnnutzfläche (§ 11) entfällt“.
* **§ 32 Abs 2 Satz 1 (`LSB40028973`, Auszug):** „Der maßgebliche Wohnungsaufwand setzt sich zusammen aus:“ 1. „dem für die
  Bau-, Grund- und Aufschließungskosten tatsächlich festgelegten Mietentgelt,“ 2. „dem nach gesetzlichen Vorschriften zu
  leistenden, mit den Mietern vereinbarten oder durch Gericht festgesetzten Erhaltungs- und Verbesserungsbeitrag,“ 3. „der
  Rücklage im Sinn des § 14 WGG.“
* **§ 32 Abs 2 (`LSB40028973`, Auszug):** „Der maßgebliche Wohnungsaufwand vermindert sich um anderweitige Zuschüsse, die zur Minderung der Belastung durch den Wohnungsaufwand gewährt werden.“
* **§ 32 Abs 3 (`LSB40028973`, Auszug):** „Der Hundertsatz darf 25 % des Haushaltseinkommens nicht übersteigen.“
* **§ 32 Abs 4 (`LSB40028973`, Auszug):** Die Landesregierung kann „einen Mindestbetrag festsetzen, bei dessen Unterschreitung keine Auszahlung erfolgt.“
* **§ 33 Abs 1 (`LSB40028974`, Auszug):** „die Wohnung, ausgenommen die Wohnnutzfläche, der Ausstattungskategorie A (§ 15a MRG) entspricht“.
* **§ 34 Abs 1 (`LSB40028975`, Auszug):** „Die (erweiterte) Wohnbeihilfe darf jeweils höchstens auf die Dauer von drei Jahren, frühestens ab Beginn des Monats gewährt werden, in dem das Ansuchen gestellt wird und die Hauptwohnsitzmeldung für die betreffende Wohnung vorliegt.“
  „Die rückwirkende Gewährung einer (erweiterten) Wohnbeihilfe für die Zeit von längstens sechs Monaten vor Antragstellung ist zulässig“.
* **§ 34 Abs 3 (`LSB40028975`, Auszug):** „Die Einstellung wird mit Beginn des auf die Änderung folgenden Kalendermonats wirksam.“
* **§ 34 Abs 5 (`LSB40028975`, Auszug):** „unverzüglich, längstens jedoch innerhalb eines Monats nach Bekanntwerden zu melden“.
* **§ 34 Abs 6 (`LSB40028975`, Auszug):** „innerhalb einer Frist von vier Wochen zu erfolgen.“ „kann Ratenzahlung verteilt auf höchstens drei Jahre gewährt werden.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025; §§ 31 bis 34 sind seither unverändert. Nach § 50 Abs 1 Z 2 hat für laufende Wohnbeihilfen
keine neue Berechnung zu erfolgen, und für Zeiträume, die vor 2025 begonnen haben, gilt das S.WFG 2015; § 34 gilt nach § 50 Abs 1
Z 1 auch für die Auszahlung, Einstellung und Rückzahlung von Altfällen. `hoehe` nimmt den Beginn des Gewährungszeitraums als
`stichtag` und gibt davor `none`.

## Rechtsprechung

Abgefragt (25. 12. 2026), siehe `SbgWFG.Personen`: keine Entscheidung zu diesen Bestimmungen.

## Befunde

* **Vom maßgeblichen Aufwand bleibt höchstens ein Viertel des Einkommens** (`massgeblicher_rest_hoechstens_viertel`): Weil der
  Hundertsatz 25 % nicht übersteigt, deckt die Beihilfe den Aufwand, der auf die förderbare Fläche entfällt, bis auf höchstens ein
  Viertel des Einkommens (ein Mindestbetrag nach Abs 4 kann das bei kleinen Beträgen durchbrechen).
* **Der tatsächliche Eigenanteil kann höher sein** (`eigenanteil_ueber_viertel`): Mehrfläche zählt nicht; bei 600 € maßgeblichem
  Aufwand, 80 m² statt 65 m² und 1.500 € Einkommen bleiben 412,50 € davon, also 27,5 %. Betriebskosten und andere Teile der
  Miete gehören nicht zum maßgeblichen Aufwand und kommen dazu.
* **Eine Meldefrist (unverzüglich, längstens jedoch innerhalb eines Monats) rückt vom Samstag auf den Montag** (`meldefrist_samstag`).

## Nicht modelliert

* Die Verordnungen (Hundertsatz, Mindest- und Höchstbeträge, Obergrenze des Mietzinses); § 31 Abs 2 Satz 1 (Subsidiarität gegenüber
  anderen Ansprüchen) als eigene Prüfung.
* Die erweiterte Höhe (§ 33 Abs 2 und 3), Empfänger, Einstellung, Rückzahlungsgründe, Absehen und Abschreibung (§ 34 Abs 2, 3, 4,
  6 bis 8) stehen in `SbgWFG.Einstellung`; `hoehe` hier rechnet § 32.
* Die Fristberechnung der Rückzahlung: § 34 Abs 6 nennt keinen Beginn der vier Wochen; `rueckzahlungsEnde` nimmt ihn als Eingabe.

## Lesarten

* **Lesart: ‚auf die förderbare Wohnnutzfläche entfällt‘ ist der Flächenanteil** des Aufwandes (Aufwand mal förderbare durch
  tatsächliche Fläche, höchstens der ganze Aufwand), ohne Rundungsregel (Cent abgerundet).
* **Lesart: Die anderen Zuschüsse werden vor der Differenz abgezogen**, und die Differenz ist nie negativ.
* **Lesart: Die Meldefrist ist eine offene Lesart der Verschiebung** (§ 33 Abs 2 AVG oder Art 5 EuFrÜb).
-/

-- Modultabelle: §§ 31, 32, 33, 34 SWFG 2025 | `massgeblicher_rest_hoechstens_viertel`, `rueckwirkend_sechs_monate`

namespace AustrianLawLean.SbgWFG.Wohnbeihilfe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5)
open AustrianLawLean.SbgWFG.Personen (gilt)

/-- § 31 Abs 2 Satz 2: Die Vermietung nach § 25 Abs 2 Z 2 bis 4. -/
inductive Ueberlassung where
  /-- § 25 Abs 2 Z 1: an begünstigte Personen. -/
  | beguenstigt
  /-- § 25 Abs 2 Z 2: zur Weitergabe an Dienstnehmer. -/
  | weitergabeDienstnehmer
  /-- § 25 Abs 2 Z 3: an Dienstnehmer des Förderungswerbers. -/
  | dienstnehmer
  /-- § 25 Abs 2 Z 4: Überlassung über eine gemeinnützige Betreuungsorganisation; `housingFirst` sagt, ob im Rahmen „Housing First“. -/
  | betreuung (housingFirst : Bool)
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Satz 2: Ist Wohnbeihilfe für diese Überlassung möglich? Bei Housing First einmalig bis zu einem Jahr
    (`monate`, bisher gewährte `schonGewaehrt`). -/
def wohnbeihilfeMoeglich : Ueberlassung → Bool → Nat → Bool
  | .beguenstigt, _, _ => true
  | .betreuung true, schonGewaehrt, monate => !schonGewaehrt && decide (monate ≤ 12)
  | _, _, _ => false

/-- § 32 Abs 2 Satz 1: die drei Bestandteile des maßgeblichen Wohnungsaufwandes, in Cent. Betriebskosten, Verwaltung und andere
    Teile der Miete gehören nicht dazu. Ausgangspunkt ist der Mietzins nach § 15 MRG bzw den §§ 13, 14, 39 Abs 8 und 18 WGG
    (Satz 3; die Aufteilung selbst rechnet das Modell nicht). -/
structure Wohnungsaufwand where
  /-- Z 1: das für die Bau-, Grund- und Aufschließungskosten tatsächlich festgelegte Mietentgelt. -/
  mietentgeltBauGrundCent : Nat
  /-- Z 2: der Erhaltungs- und Verbesserungsbeitrag. -/
  erhaltungsbeitragCent : Nat
  /-- Z 3: die Rücklage im Sinn des § 14 WGG. -/
  ruecklageCent : Nat
  deriving Repr

/-- § 32 Abs 2 Satz 1: die Summe der drei Bestandteile. -/
def Wohnungsaufwand.summeCent (a : Wohnungsaufwand) : Nat :=
  a.mietentgeltBauGrundCent + a.erhaltungsbeitragCent + a.ruecklageCent

/-- § 32 Abs 1: der auf die förderbare Fläche entfallende Aufwand. -/
def massgeblich (aufwandCent flaecheM2 foerderbarM2 : Nat) : Nat :=
  if flaecheM2 ≤ foerderbarM2 then aufwandCent else aufwandCent * foerderbarM2 / flaecheM2

/-- § 32 Abs 3: der zumutbare Wohnungsaufwand: `satz` Prozent des Haushaltseinkommens, höchstens 25. Ein höherer Satz ist
    kein zulässiger Verordnungswert (`none`). -/
def zumutbar (einkommenCent satz : Nat) : Option Nat :=
  if 25 < satz then none else some (einkommenCent * satz / 100)

/-- § 32 Abs 1, 2 und 4: die Wohnbeihilfe in Cent. `zuschuesse` sind andere Zuschüsse, `mindestbetrag` der Mindestbetrag der
    Verordnung (`none`: keiner festgesetzt). Vor 2025 oder bei einem Satz über 25 gibt es keine Aussage. -/
def hoehe (stichtag : Datum) (aufwand : Wohnungsaufwand) (flaecheM2 foerderbarM2 zuschuesse einkommenCent satz : Nat)
    (mindestbetrag : Option Nat) : Option Nat :=
  if !gilt stichtag then none
  else (zumutbar einkommenCent satz).map fun z =>
    let d := massgeblich aufwand.summeCent flaecheM2 foerderbarM2 - zuschuesse - z
    if mindestbetrag.any (fun m => decide (d < m)) then 0 else d

/-- § 33 Abs 1 Z 1 bis 4: die Voraussetzungen der erweiterten Wohnbeihilfe. `nahestehend25` ist der Fall des § 25 Abs 2
    letzter Satz (Vermietung an Nahestehende). -/
def erweiterteVoraussetzungen (kategorieA hauptwohnsitz schriftlicherVertrag nahestehend25 aufgeschluesselt : Bool)
    (mietzinsInObergrenze : Wertung) : Wertung :=
  if !kategorieA || !hauptwohnsitz || !schriftlicherVertrag || nahestehend25 || !aufgeschluesselt then .nein
  else mietzinsInObergrenze

/-! ### Zeiträume (§ 34) -/

/-- § 34 Abs 1: Frühester Beginn ist der Erste des Monats, in dem beides vorliegt (Ansuchen und Hauptwohnsitzmeldung). -/
def fruehesterBeginn (ansuchen meldung : Datum) : Datum :=
  let spaeter := if Datum.lt ansuchen meldung then meldung else ansuchen
  ⟨spaeter.jahr, spaeter.monat, 1⟩

/-- § 34 Abs 1: Ist der begehrte `beginn` zulässig? Ab dem frühesten Beginn (`fruehesterBeginn`) ja. Davor gibt es
    nach Satz 2 Rückwirkung bis zu sechs Monate vor der Antragstellung, wenn glaubhaft gemacht wird, dass ein
    unvorhergesehenes oder unabwendbares Ereignis ohne Verschulden hinderte; die sechs Monate werden vom Antrag
    zurückgerechnet und nicht auf einen Werktag verschoben. Fehlt im begehrten Monat die Hauptwohnsitzmeldung, sagt
    Satz 2 nichts dazu, ob er sie ersetzt (`offen`). -/
def rueckwirkendZulaessig (beginn antrag meldung : Datum) (glaubhaft : Wertung) : Wertung :=
  if Datum.le (fruehesterBeginn antrag meldung) beginn then .ja
  else if Datum.lt beginn (monateZurueck antrag 6) then .nein
  else if Datum.le ⟨antrag.jahr, antrag.monat, 1⟩ beginn then .offen
  else if Datum.le ⟨meldung.jahr, meldung.monat, 1⟩ beginn then glaubhaft
  else Wertung.und glaubhaft .offen

/-- § 34 Abs 1: Höchstdauer je Gewährung: drei Jahre, vom ersten Tag `beginn` bis zum letzten Tag `letzterTag`. -/
def dauerZulaessig (beginn letzterTag : Datum) : Bool := Datum.lt letzterTag (beginn.plusJahre 3)

/-- § 34 Abs 3: Einstellung mit Beginn des auf die Änderung folgenden Kalendermonats. -/
def einstellungAb (aenderung : Datum) : Datum :=
  let n := aenderung.plusMonate 1
  ⟨n.jahr, n.monat, 1⟩

/-- § 34 Abs 5: Ende der Meldefrist von einem Monat nach Bekanntwerden; offen ist der Tag nur, wo die
    Verschiebung nach § 33 Abs 2 AVG und nach dem EuFrÜb auseinandergehen (etwa Karfreitag, 24. Dezember). -/
def meldefristEnde (bekannt : Datum) : Ende := endeAvgOderArt5 (bekannt.plusMonate 1)

/-- § 34 Abs 6: Ende der Rückzahlungsfrist von vier Wochen; ohne bekannten Beginn keine Aussage. -/
def rueckzahlungsEnde (beginn : Option Datum) : Option Ende :=
  beginn.map fun d => endeAvgOderArt5 (d.plusTage 28)

/-- § 34 Abs 6: Raten höchstens auf drei Jahre ab `beginn`, wenn die Unmöglichkeit glaubhaft gemacht wird. -/
def ratenZulaessig (beginn letzteRate : Datum) (glaubhaft : Wertung) : Wertung :=
  if Datum.lt (beginn.plusJahre 3) letzteRate then .nein else glaubhaft

/-! ## Sätze -/

/-- § 32 Abs 3: Weil der Satz höchstens 25 % ist, deckt eine nicht durch den Mindestbetrag gekürzte Beihilfe den maßgeblichen
    Aufwand (nach Zuschüssen) bis auf höchstens ein Viertel des Einkommens. -/
theorem massgeblicher_rest_hoechstens_viertel (a : Wohnungsaufwand) (f ff z e s h : Nat) (t : Datum)
    (hh : hoehe t a f ff z e s none = some h) : massgeblich a.summeCent f ff - z ≤ h + e * 25 / 100 := by
  unfold hoehe zumutbar at hh
  by_cases ht : gilt t = true
  · by_cases hs : 25 < s
    · simp [ht, hs] at hh
    · simp [ht, hs] at hh
      have : e * s / 100 ≤ e * 25 / 100 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left e (by omega))
      omega
  · simp [ht] at hh

/-- Maßgeblicher Aufwand 600 € aus 480 € Mietentgelt, 90 € Erhaltungsbeitrag und 30 € Rücklage (Beispiel). -/
def beispielAufwand : Wohnungsaufwand := { mietentgeltBauGrundCent := 48000, erhaltungsbeitragCent := 9000, ruecklageCent := 3000 }

/-- § 32 Abs 2: Jeder der drei Bestandteile zählt. -/
theorem aufwand_drei_bestandteile :
    beispielAufwand.summeCent = 60000 ∧ (Wohnungsaufwand.summeCent ⟨1, 20, 300⟩) = 321 := by decide

/-- Aufwand 600 €, förderbar 65 von 80 m², 1.500 € Einkommen mit 20 %: 187,50 € Beihilfe. Ein Mindestbetrag von 200 €
    nimmt sie weg; über 25 % keine Aussage; vor 2025 keine Aussage. -/
theorem swfg_hoehe_beispiele :
    hoehe ⟨2026, 1, 1⟩ beispielAufwand 80 65 0 150000 20 none = some 18750 ∧
    hoehe ⟨2026, 1, 1⟩ beispielAufwand 80 65 0 150000 20 (some 20000) = some 0 ∧
    hoehe ⟨2026, 1, 1⟩ beispielAufwand 80 65 0 150000 20 (some 18750) = some 18750 ∧
    hoehe ⟨2026, 1, 1⟩ beispielAufwand 60 65 5000 150000 20 none = some 25000 ∧
    hoehe ⟨2026, 1, 1⟩ beispielAufwand 80 65 0 150000 26 none = none ∧
    hoehe ⟨2024, 12, 1⟩ beispielAufwand 80 65 0 150000 20 none = none := by decide

/-- § 32 Abs 1: Die Mehrfläche zählt nicht, deshalb bleibt bei 1.500 € Einkommen mehr als ein Viertel (375 €) selbst zu tragen. -/
theorem eigenanteil_ueber_viertel :
    hoehe ⟨2026, 1, 1⟩ beispielAufwand 80 65 0 150000 20 none = some 18750 ∧ 60000 - 18750 = 41250 ∧
    150000 * 25 / 100 < 41250 := by decide

/-- § 31 Abs 2: Dienstnehmerwohnungen und Betreuung ohne Housing First nie; Housing First einmal bis zwölf Monate. -/
theorem wohnbeihilfe_ueberlassung :
    wohnbeihilfeMoeglich .beguenstigt false 36 = true ∧ wohnbeihilfeMoeglich .dienstnehmer false 1 = false ∧
    wohnbeihilfeMoeglich .weitergabeDienstnehmer false 1 = false ∧
    wohnbeihilfeMoeglich (.betreuung false) false 6 = false ∧ wohnbeihilfeMoeglich (.betreuung true) false 12 = true ∧
    wohnbeihilfeMoeglich (.betreuung true) false 13 = false ∧ wohnbeihilfeMoeglich (.betreuung true) true 6 = false := by
  decide

/-- § 33 Abs 1: Jede der Voraussetzungen wirkt einzeln; die Obergrenze bleibt offen, wenn sie nicht entschieden ist. -/
theorem erweiterte_je_voraussetzung :
    erweiterteVoraussetzungen true true true false true .ja = .ja ∧
    erweiterteVoraussetzungen false true true false true .ja = .nein ∧
    erweiterteVoraussetzungen true false true false true .ja = .nein ∧
    erweiterteVoraussetzungen true true false false true .ja = .nein ∧
    erweiterteVoraussetzungen true true true true true .ja = .nein ∧
    erweiterteVoraussetzungen true true true false false .ja = .nein ∧
    erweiterteVoraussetzungen true true true false true .offen = .offen := by decide

/-- § 34 Abs 1: Erster des späteren der beiden Monate; rückwirkend bis sechs Monate nur mit Glaubhaftmachung, sieben nie; höchstens
    drei Jahre je Gewährung. -/
theorem rueckwirkend_sechs_monate :
    fruehesterBeginn ⟨2026, 3, 20⟩ ⟨2026, 3, 5⟩ = ⟨2026, 3, 1⟩ ∧
    fruehesterBeginn ⟨2026, 3, 20⟩ ⟨2026, 4, 5⟩ = ⟨2026, 4, 1⟩ ∧
    rueckwirkendZulaessig ⟨2026, 8, 31⟩ ⟨2026, 8, 31⟩ ⟨2025, 1, 1⟩ .nein = .ja ∧
    rueckwirkendZulaessig ⟨2026, 2, 28⟩ ⟨2026, 8, 31⟩ ⟨2025, 1, 1⟩ .ja = .ja ∧
    rueckwirkendZulaessig ⟨2026, 2, 28⟩ ⟨2026, 8, 31⟩ ⟨2025, 1, 1⟩ .offen = .offen ∧
    rueckwirkendZulaessig ⟨2026, 2, 27⟩ ⟨2026, 8, 31⟩ ⟨2025, 1, 1⟩ .ja = .nein ∧
    dauerZulaessig ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ = true ∧ dauerZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = false := by decide

/-- § 34 Abs 1: Antrag am 20. März mit Meldung: der 1. März ist zulässig, der 28. Februar nur mit Glaubhaftmachung; fehlt
    die Meldung bis April, bleibt der März offen. -/
theorem antragsmonat :
    rueckwirkendZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ ⟨2026, 3, 5⟩ .nein = .ja ∧
    rueckwirkendZulaessig ⟨2026, 2, 28⟩ ⟨2026, 3, 20⟩ ⟨2025, 1, 1⟩ .nein = .nein ∧
    rueckwirkendZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ ⟨2026, 4, 2⟩ .nein = .offen := by decide

/-- § 34 Abs 3: Auch eine Änderung am Monatsersten wirkt erst ab dem nächsten Monat. -/
theorem einstellung_folgemonat :
    einstellungAb ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ ∧ einstellungAb ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ := by decide

/-- § 34 Abs 5: Bekanntwerden am 3. Mai 2026, ein Monat später ist Mittwoch, 3. Juni 2026: ein Werktag, das Ende steht fest. -/
theorem meldefrist_werktag : meldefristEnde ⟨2026, 5, 3⟩ = .am (Datum.toTag ⟨2026, 6, 3⟩) := by decide +kernel

/-- § 34 Abs 5: Bekanntwerden am 6. Mai 2026: der rechnerische letzte Tag ist Samstag, 6. Juni; beide Regeln rücken auf Montag, 8. -/
theorem meldefrist_samstag : meldefristEnde ⟨2026, 5, 6⟩ = .am (Datum.toTag ⟨2026, 6, 8⟩) := by decide +kernel

/-- § 34 Abs 6: Ohne Beginn keine Aussage; Raten auf höchstens 36 Monate, wenn die Unmöglichkeit glaubhaft gemacht wird, darüber nie. -/
theorem rueckzahlung_frist_raten :
    rueckzahlungsEnde none = none ∧ ratenZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ .ja = .ja ∧ ratenZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩ .ja = .nein ∧
    ratenZulaessig ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ .offen = .offen := by decide

end AustrianLawLean.SbgWFG.Wohnbeihilfe
