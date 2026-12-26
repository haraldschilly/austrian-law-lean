import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Schischulgesetz: Vertretung, Lehrkräfte, Fortbildung, Anzeigen (§§ 7, 8, 9, 9a, 10, 11)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10000216. Dokumentnummern: § 7
`LKT40016792`, § 8 `LKT40016793`, § 9 `LKT40016794`, § 9a `LKT40016795`, § 10 `LKT40016796`, § 11 `LKT40016797` (alle ab 9. 8. 2022).

* **§ 7 Abs 1 K-SSchG:** „Ist der Bewilligungsinhaber zumindest 14 Tage nachweislich verhindert, so hat er für eine Vertretung iSd Abs. 2 bis 6 zu sorgen. Die Vertretung endet spätestens mit Ablauf der laufenden Schisaison.“
* **§ 7 Abs 4 K-SSchG:** Nach dem Ausscheiden darf „längstens jedoch einen Monat“ weiter unterrichtet werden; bei Ausscheiden „zwischen Mai und Oktober“ ist „längstens bis 1. Dezember dieses Jahres“ zu bestellen.
* **§ 9 Abs 2 K-SSchG:** Zum Ausbildungslehrgang ist zuzulassen, wer „das 15. Lebensjahr vollendet“ hat; zur Abschlussprüfung (Abs 3), wer „das 16. Lebensjahr vollendet“ hat.
* **§ 9a Abs 2 lit a K-SSchG:** Zum Lehrgang der Unternehmerprüfung: „das 23. Lebensjahr vollendet“.
* **§ 10 Abs 1 K-SSchG:** Fortbildung „mindestens alle zwei Jahre“; Abs 3: wessen Teilnahme „länger als zwei Jahre zurückliegt“, darf nicht zur Unterweisung verwendet werden.
* **§ 11 Abs 2 K-SSchG:** Eine Verlegung ist „vier Wochen im Voraus anzuzeigen“; die Landesregierung hat sie „innerhalb von vier Monaten zu untersagen, wenn die Voraussetzungen des § 4 nicht vorliegen“.

## Geltungsbeginn

Die Funktionen geben für einen Tag vor dem 9. August 2022 (LGBl Nr 69/2022) `none` aus. Die früheren Fassungen sind nicht
gelesen.

## Befunde

* **Nach dem Ausscheiden im Sommer bis 1. Dezember (`ktn_nachfolger_grenze`):** Scheidet der Geschäftsführer oder Leiter von
  Mai bis Oktober aus, ist bis 1. Dezember zu bestellen, sonst gilt ein Monat; die Landesregierung kann ihn verlängern.
  **Lesarten:** Dass bis zum 1. Dezember auch ohne Nachfolger unterrichtet werden darf, sagt Satz 2 nicht ausdrücklich; die vier
  Monate des § 11 Abs 2 laufen ab der Anzeige.
* **Fortbildung auf den Tag (`ktn_fortbildung_grenze`):** Am zweiten Jahrestag ist die Teilnahme noch nicht länger als zwei Jahre
  her, am Tag danach schon; die Verhinderung nach Abs 2 (unabwendbar, unvorhergesehen, ohne Verschulden; dann ist der
  nächste Lehrgang zu besuchen) hebt das Verbot auf. **Lesarten:** Der Zeitablauf wird nicht auf einen Werktag verschoben; ein
  Geburtstag am 29. Februar zählt nach `Datum.vollendetAmAnfang`.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Krnt‘ bei Vwgh, Lvwg und Justiz): keine Entscheidung zu den hier
modellierten Bestimmungen in der geltenden Fassung.

## Nicht modelliert

* § 7 Abs 3 (Anzeigen), Abs 5 und 6 (Tod: `KtnSSchG.Erloeschen`; Gesellschaften nach Abs 6 nicht modelliert, § 3a steht in
  `KtnSSchG.Gesellschaft`), § 8 Abs 5 bis 7 (Sicherheit, Erste Hilfe).
* § 9 Abs 4, 5 und § 9a Abs 3 (Anerkennung); die Zulassungen und der Ersatz des Lehrganges nach § 9a Abs 2a stehen in
  `KtnSSchG.Ausbildung`.
* § 11 Abs 1, 3, 5 (persönliche Leitung, Unfall, Schitouren) und Abs 4.
* § 7 Abs 1 Satz 2 (die Vertretung endet mit Ablauf der Schisaison): nicht modelliert; das Gesetz nennt nur ihren Beginn (1. Dezember).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9, 9a, 10, 11 Kärntner Schischulgesetz (Vertretung, Lehrkräfte, Ausbildungsalter, Fortbildung, Anzeigen) | `ktn_nachfolger_grenze`, `ktn_fortbildung_grenze`, `ktn_alter_grenze`, `ktn_verlegung_grenze`

namespace AustrianLawLean.KtnSSchG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der modellierten Fassungen der §§ 7 bis 11. -/
def inkraft : Datum := ⟨2022, 8, 9⟩

/-- Die Gründe einer Vertretung nach § 7 Abs 2. -/
inductive Vertretungsgrund where
  /-- lit a: vorübergehend erkrankt oder anderweitig verhindert. -/
  | verhindert
  /-- lit b: Fortbildungslehrgang. -/
  | fortbildung
  /-- lit c: besondere Aufgaben des Schisports im Interesse Kärntens. -/
  | sportaufgabe
  /-- Ein anderer Grund. -/
  | sonstig
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Muss der Inhaber für eine Vertretung sorgen? Ab 14 Tagen nachweislicher Verhinderung. `none` vor dem 9. 8. 2022. -/
def vertretungPflicht (tag : Datum) (tageVerhindert : Nat) : Option Bool :=
  if Datum.lt tag inkraft then none else some (decide (14 ≤ tageVerhindert))

/-- § 7 Abs 2: Ist die Vertretung zulässig? Der Vertreter erfüllt § 3, und ein Grund der lit a bis c liegt vor. -/
def vertretungZulaessig (tag : Datum) (grund : Vertretungsgrund) (vertreterErfuelltPar3 : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (und vertreterErfuelltPar3 (ofBool (decide (grund ≠ .sonstig))))

/-- § 7 Abs 4 Sätze 1 und 2: Bis zu welchem Tag darf ohne neuen Geschäftsführer oder Leiter unterrichtet werden, wenn er am
    `ausscheiden` ausscheidet? Ein Monat; bei Ausscheiden zwischen Mai und Oktober bis 1. Dezember. Die Verlängerung nach
    Satz 3 (bis 1. Dezember, Ermessen) ist `verlaengertBis`. `none` vor dem 9. 8. 2022. **Lesart:** ‚zwischen Mai und Oktober‘
    schließt beide Monate ein. -/
def nachfolgeFrist (ausscheiden : Datum) : Option Datum :=
  if Datum.lt ausscheiden inkraft then none
  else some <|
    if 5 ≤ ausscheiden.monat ∧ ausscheiden.monat ≤ 10 then ⟨ausscheiden.jahr, 12, 1⟩ else ausscheiden.plusMonate 1

/-- § 7 Abs 4 Satz 3: Bis zu welchem Tag kann die Landesregierung die Monatsfrist verlängern? Bis zum Beginn der folgenden
    Schisaison (1. Dezember). Liegt dieser nicht nach dem Ende der Monatsfrist (Ausscheiden im November), ist nicht sicher,
    welcher 1. Dezember gemeint ist: `none` (eine Verlängerung verkürzt nie). Ebenso `none` vor dem 9. 8. 2022. -/
def verlaengertBis (ausscheiden : Datum) : Option Datum :=
  if Datum.lt ausscheiden inkraft then none
  else
    let d : Datum := if ausscheiden.monat = 12 then ⟨ausscheiden.jahr + 1, 12, 1⟩ else ⟨ausscheiden.jahr, 12, 1⟩
    if Datum.le d (ausscheiden.plusMonate 1) then none else some d

/-- § 7 Abs 4: Ist der Nachfolger, der am `bestellt` bestellt wird, rechtzeitig? Bis zum rechnerischen Ende `ja`; fällt es auf
    einen freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen` (der Text ordnet keine Verschiebung an). Danach bis
    zum Verlängerungsende zählt, ob die Landesregierung verlängert hat (`verlaengert`, Satz 3). Bei Ausscheiden im
    November ist eine verlängerte Bestellung bis zum 1. Dezember des Folgejahres `offen`. -/
def bestellungRechtzeitig (ausscheiden bestellt : Datum) (verlaengert : Wertung) : Option Wertung :=
  (nachfolgeFrist ausscheiden).map fun ende =>
    let grund : Wertung :=
      if Datum.le bestellt ende then ja
      else if Datum.le bestellt (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 ende) then offen
      else nein
    let spaet : Wertung :=
      match verlaengertBis ausscheiden with
      | some d => if Datum.le bestellt d then verlaengert else nein
      -- Ausscheiden im November: welcher 1. Dezember gemeint ist, sagt der Text nicht sicher.
      | none => if Datum.le bestellt ⟨ausscheiden.jahr + 1, 12, 1⟩ then und verlaengert offen else nein
    oder grund spaet

/-- Was die Lehrkraft nach § 8 nachweist. -/
inductive Stufe where
  /-- Schilehrer; `voraussetzungen`: § 3 Abs 1 Z 3, 5 und 9 (verläßlich, geeignet, Deutschkenntnisse). -/
  | schilehrer (voraussetzungen : Wertung)
  /-- Diplomschilehrer, Schiführer, Landesschilehrer oder Spartenprüfung, je im Bereich der Ausbildung. -/
  | sparte (imEigenenBereich : Bool) (voraussetzungen : Wertung)
  /-- Anwärter: erster Teil der Landesschilehrerausbildung und Verläßlichkeit. -/
  | anwaerter (ersterTeil : Bool) (verlaesslich : Wertung)
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2: Darf der Inhaber die Person als Lehrkraft verwenden? Anwärter nur als Hilfskraft bei Mangel an
    Lehrkräften. **Offene Lesart:** Die Voraussetzungen des § 3 Abs 1 Z 3, 5 und 9 nennt Abs 1 nur für Schilehrer; fehlen sie
    bei Diplomschilehrern und den anderen geprüften Personen, ist das Ergebnis `offen`. Daneben gilt § 10 Abs 3
    (`unterweisungErlaubt`), den diese Funktion nicht prüft. `none` vor dem 9. 8. 2022. -/
def lehrkraft (tag : Datum) (s : Stufe) (mangel : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some <| match s with
    | .schilehrer v => v
    | .sparte bereich v => if bereich then (if v = ja then ja else offen) else nein
    | .anwaerter teil verl => und (ofBool teil) (und verl mangel)

/-- § 8 Abs 3: Schitouren außerhalb des Übungsgebietes nur mit Schiführerprüfung. Geprüft ist nur diese Voraussetzung
    (`true` heißt nicht, dass auch die Verwendung nach § 10 Abs 3 erlaubt ist). -/
def tourFuehren (tag : Datum) (schifuehrerpruefung : Bool) : Option Bool :=
  if Datum.lt tag inkraft then none else some schifuehrerpruefung

/-- Die drei Altersgrenzen der Ausbildung (§§ 9 Abs 2, 3 und 9a Abs 2 lit a). -/
inductive Zulassung where
  /-- Ausbildungslehrgang zum Schilehrer (15). -/
  | lehrgang
  /-- Abschlussprüfung (16). -/
  | abschlusspruefung
  /-- Lehrgang der Unternehmerprüfung (23). -/
  | unternehmer
  deriving DecidableEq, Repr

/-- Das Mindestalter in vollendeten Lebensjahren. -/
def Zulassung.alter : Zulassung → Nat
  | .lehrgang => 15
  | .abschlusspruefung => 16
  | .unternehmer => 23

/-- § 9 Abs 2, 3, § 9a Abs 2: Ist das Alter am `tag` erreicht? Die übrigen Voraussetzungen (Staatsbürgerschaft, Fertigkeiten,
    Diplomschilehrerprüfung) sind nicht geprüft. `none` vor dem 9. 8. 2022. -/
def alterErreicht (z : Zulassung) (geburt tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (Datum.vollendetAmAnfang geburt tag z.alter)

/-- § 10 Abs 3: Darf die Lehrkraft am `tag` unterweisen, wenn ihre letzte Fortbildung am `letzte` war? Nicht, wenn sie länger
    als zwei Jahre zurückliegt, außer bei unverschuldeter Verhinderung (Abs 2). `none` vor dem 9. 8. 2022. -/
def unterweisungErlaubt (letzte tag : Datum) (verhindert : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (if Datum.le tag (letzte.plusJahre 2) then ja else verhindert)

/-- § 11 Abs 2 Satz 3: Ist die Verlegung spätestens vier Wochen (28 Tage) vor `verlegung` angezeigt? Rückwärtsfrist: fällt der
    28. Tag davor auf einen freien Tag, ist der Zeitraum ab dem vorangehenden Werktag `offen`. `none` vor dem 9. 8. 2022. -/
def verlegungRechtzeitig (kalender : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (anzeige verlegung : Datum) :
    Option Wertung :=
  if Datum.lt anzeige inkraft || Datum.lt verlegung ⟨2000, 1, 1⟩ then none
  else
    let letzter := verlegung.toTag - 28
    some (AustrianLawLean.Grundlagen.Fristende.Ende.rechtzeitig
      (AustrianLawLean.Grundlagen.Fristende.Ende.aus
        (AustrianLawLean.Grundlagen.Fristende.vorangehenderTagAvg kalender letzter) letzter) anzeige.toTag)

/-- § 11 Abs 2 Satz 4 (ebenso § 3a Abs 4): Ist eine Untersagung am `tag` noch innerhalb der vier Monate ab der Anzeige? Die
    Behörde hat nur zu untersagen, wenn die Voraussetzungen fehlen. Endet die Frist an einem freien Tag, ist der Zeitraum bis
    zum nächsten Werktag `offen`. `none` vor dem 9. 8. 2022. -/
def untersagung (anzeige tag : Datum) (voraussetzungenFehlen : Wertung) : Option Wertung :=
  if Datum.lt anzeige inkraft then none
  else
    let ende := anzeige.plusMonate 4
    let innerhalb : Wertung :=
      if Datum.le tag ende then ja
      else if Datum.le tag (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 ende) then offen
      else nein
    some (und innerhalb voraussetzungenFehlen)

/-! ## Sätze und Beispiele -/

/-- Ausscheiden im Mai oder Oktober: bis 1. Dezember; im November oder April: ein Monat. -/
theorem ktn_nachfolger_grenze :
    nachfolgeFrist ⟨2026, 5, 1⟩ = some ⟨2026, 12, 1⟩ ∧ nachfolgeFrist ⟨2026, 10, 31⟩ = some ⟨2026, 12, 1⟩ ∧
    nachfolgeFrist ⟨2026, 4, 30⟩ = some ⟨2026, 5, 30⟩ ∧ nachfolgeFrist ⟨2026, 11, 1⟩ = some ⟨2026, 12, 1⟩ ∧
    nachfolgeFrist ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧ nachfolgeFrist ⟨2022, 8, 8⟩ = none ∧
    verlaengertBis ⟨2027, 1, 15⟩ = some ⟨2027, 12, 1⟩ ∧ verlaengertBis ⟨2026, 12, 15⟩ = some ⟨2027, 12, 1⟩ ∧
    verlaengertBis ⟨2026, 11, 15⟩ = none ∧ verlaengertBis ⟨2026, 10, 31⟩ = some ⟨2026, 12, 1⟩ ∧ verlaengertBis ⟨2022, 8, 8⟩ = none := by
  decide

/-- 14 Tage: Vertretungspflicht; die Gründe der lit a bis c, sonst keine Vertretung. -/
theorem ktn_vertretung_beispiele :
    vertretungPflicht ⟨2026, 1, 1⟩ 13 = some false ∧ vertretungPflicht ⟨2026, 1, 1⟩ 14 = some true ∧
    vertretungZulaessig ⟨2026, 1, 1⟩ .fortbildung ja = some ja ∧ vertretungZulaessig ⟨2026, 1, 1⟩ .sonstig ja = some nein ∧
    vertretungZulaessig ⟨2026, 1, 1⟩ .verhindert offen = some offen ∧ vertretungZulaessig ⟨2026, 1, 1⟩ .sportaufgabe nein = some nein := by
  decide

/-- Fortbildung: bis zum zweiten Jahrestag erlaubt, danach nur bei unverschuldeter Verhinderung. -/
theorem ktn_fortbildung_grenze :
    unterweisungErlaubt ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ nein = some ja ∧
    unterweisungErlaubt ⟨2025, 1, 10⟩ ⟨2027, 1, 11⟩ nein = some nein ∧
    unterweisungErlaubt ⟨2025, 1, 10⟩ ⟨2027, 1, 11⟩ ja = some ja ∧
    unterweisungErlaubt ⟨2025, 1, 10⟩ ⟨2027, 1, 11⟩ offen = some offen := by
  decide

/-- Alter: am Geburtstag erreicht (15, 16, 23), am Tag davor nicht. -/
theorem ktn_alter_grenze :
    alterErreicht .lehrgang ⟨2011, 3, 3⟩ ⟨2026, 3, 2⟩ = some false ∧ alterErreicht .lehrgang ⟨2011, 3, 3⟩ ⟨2026, 3, 3⟩ = some true ∧
    alterErreicht .abschlusspruefung ⟨2010, 3, 3⟩ ⟨2026, 3, 3⟩ = some true ∧ alterErreicht .abschlusspruefung ⟨2010, 3, 4⟩ ⟨2026, 3, 3⟩ = some false ∧
    alterErreicht .unternehmer ⟨2003, 3, 3⟩ ⟨2026, 3, 3⟩ = some true ∧ alterErreicht .unternehmer ⟨2003, 3, 4⟩ ⟨2026, 3, 3⟩ = some false := by
  decide +kernel

/-- Verlegung am 25. Jänner 2027: der 28. Tag davor ist Montag, der 28. Dezember 2026. Liegt er auf einem Sonntag
    (Verlegung am 24. Jänner 2027: 27. Dezember), ist eine Anzeige nach dem 23. Dezember `offen`. Untersagung binnen
    vier Monaten. -/
theorem ktn_verlegung_grenze :
    verlegungRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 12, 28⟩ ⟨2027, 1, 25⟩ = some ja ∧
    verlegungRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 12, 29⟩ ⟨2027, 1, 25⟩ = some nein ∧
    verlegungRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 12, 27⟩ ⟨2027, 1, 24⟩ = some offen ∧
    untersagung ⟨2026, 9, 1⟩ ⟨2027, 1, 1⟩ ja = some ja ∧ untersagung ⟨2026, 9, 1⟩ ⟨2027, 1, 4⟩ ja = some offen ∧
    untersagung ⟨2026, 9, 1⟩ ⟨2027, 1, 5⟩ ja = some nein ∧ untersagung ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ nein = some nein := by
  decide +kernel

/-- Lehrkräfte: Anwärter nur mit erstem Teil, verläßlich und bei Mangel; Spartenprüfung nur im eigenen Bereich. Touren außerhalb des
    Übungsgebietes nur mit Schiführerprüfung. -/
example :
    lehrkraft ⟨2026, 1, 1⟩ (.schilehrer ja) nein = some ja ∧ lehrkraft ⟨2026, 1, 1⟩ (.schilehrer offen) nein = some offen ∧
    lehrkraft ⟨2026, 1, 1⟩ (.sparte false ja) ja = some nein ∧ lehrkraft ⟨2026, 1, 1⟩ (.sparte true ja) nein = some ja ∧
    lehrkraft ⟨2026, 1, 1⟩ (.sparte true nein) nein = some offen ∧ lehrkraft ⟨2026, 1, 1⟩ (.anwaerter true ja) ja = some ja ∧
    lehrkraft ⟨2026, 1, 1⟩ (.anwaerter true ja) nein = some nein ∧ lehrkraft ⟨2026, 1, 1⟩ (.anwaerter false ja) ja = some nein ∧
    lehrkraft ⟨2026, 1, 1⟩ (.anwaerter true nein) ja = some nein ∧ lehrkraft ⟨2022, 8, 8⟩ (.schilehrer ja) ja = none ∧
    tourFuehren ⟨2026, 1, 1⟩ false = some false ∧ tourFuehren ⟨2026, 1, 1⟩ true = some true := by
  decide

/-- Ausscheiden im November: nach der Monatsfrist ohne Verlängerung `nein`, mit Verlängerung `offen` bis zum 1. Dezember
    des Folgejahres. -/
theorem ktn_nachfolger_november :
    bestellungRechtzeitig ⟨2026, 11, 15⟩ ⟨2027, 3, 1⟩ ja = some offen ∧
    bestellungRechtzeitig ⟨2026, 11, 15⟩ ⟨2027, 3, 1⟩ nein = some nein ∧
    bestellungRechtzeitig ⟨2026, 11, 15⟩ ⟨2027, 12, 2⟩ ja = some nein := by
  decide +kernel

/-- Nachfolger: Ausscheiden am 7. November 2026 bis Montag, den
    7. Dezember; das Ende am 6. Dezember 2026 (Sonntag, Ausscheiden 6. November) lässt den 7. `offen`. -/
example :
    bestellungRechtzeitig ⟨2026, 11, 7⟩ ⟨2026, 12, 7⟩ nein = some ja ∧ bestellungRechtzeitig ⟨2026, 11, 7⟩ ⟨2026, 12, 9⟩ nein = some nein ∧
    bestellungRechtzeitig ⟨2026, 11, 6⟩ ⟨2026, 12, 7⟩ nein = some offen ∧ bestellungRechtzeitig ⟨2026, 11, 6⟩ ⟨2026, 12, 9⟩ nein = some nein ∧
    bestellungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩ ja = some ja ∧ bestellungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩ offen = some offen ∧
    bestellungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩ nein = some nein ∧ bestellungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 12, 2⟩ ja = some nein := by
  decide +kernel

end AustrianLawLean.KtnSSchG.Betrieb
