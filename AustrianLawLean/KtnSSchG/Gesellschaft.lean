import AustrianLawLean.KtnSSchG.Betrieb

/-!
# Kärntner Schischulgesetz: Schilehrertätigkeit durch Gesellschaften (§ 3a)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10000216. Dokumentnummer: § 3a
(`LKT40016789`) (ab 9. 8. 2022).

* **§ 3a Abs 1 K-SSchG:** „Juristische Personen und eingetragene Personengesellschaften können die Schilehrertätigkeit ausüben, wenn sie einen Geschäftsführer bestellt haben, der die persönlichen Voraussetzungen (§ 3) erfüllt.“
* **§ 3a Abs 2 K-SSchG:** Der Geschäftsführer muss Gesellschafter, Organmitglied oder Arbeitnehmer sein, „seiner Bestellung nachweislich zugestimmt haben und über eine seiner Verwendung entsprechende Anordnungsbefugnis verfügen“.
* **§ 3a Abs 4 K-SSchG:** „Die Gründung der Gesellschaft und das Vorliegen der Voraussetzungen sind der Landesregierung vier Wochen vor Aufnahme der Tätigkeit anzuzeigen.“

## Geltungsbeginn

Die Funktionen geben für einen Tag vor dem 9. August 2022 `none` aus. Die frühere Fassung hatte die Absätze 1 bis 3
gleichlautend, aber keinen Abs 4 (Umgründung durch den Bewilligungsinhaber).

## Rechtsprechung

Abfrage im RIS am 26. Dezember 2026 (Normsuche ‚SchischulG Krnt‘: VwGH sieben Rechtssätze, Justiz keine; VfGH ein Rechtssatz,
G 184/88 zu § 1 des Gesetzes von 1966): zu § 3a keine Entscheidung.

## Befunde

* **Die Anordnungsbefugnis ist auch beim Gesellschafter verlangt (`ktn_gf_befugnis`):** **Lesart:** Die Zustimmung und
  die Befugnis in Abs 2 gelten für alle drei Stellungen, nicht nur für den Arbeitnehmer.

## Nicht modelliert

* § 3a Abs 3 (Aufgaben und Verantwortung des Geschäftsführers).
* Die Untersagung der Tätigkeit nach Abs 4 Satz 3 binnen vier Monaten: `KtnSSchG.Betrieb.untersagung`.
* Die Bewilligung der Gesellschaft (§§ 1, 5) und die sachlichen Anforderungen (§ 4) im Einzelnen (Eingabe `par4` bei der Umgründung).
* Die persönlichen Voraussetzungen des § 3 selbst (`KtnSSchG.Schischulbewilligung`): Eingabe.

@nicht-modelliert 10000216/p3a/abs3: Aufgaben und Verantwortung wie beim Inhaber; kein eigener Tatbestand.
@nicht-modelliert 10000216/p3a/abs4/satz3: die Untersagung steht in `KtnSSchG.Betrieb.untersagung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3a Kärntner Schischulgesetz (Geschäftsführer einer Gesellschaft, Anzeige der Umgründung) | `ktn_gf_befugnis`, `ktn_gesellschaft_anzeige_grenze`

namespace AustrianLawLean.KtnSSchG.Gesellschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSSchG.Betrieb (inkraft)

/-- Die Stellung des Geschäftsführers zur Gesellschaft (§ 3a Abs 2). -/
inductive Stellung where
  /-- Persönlich haftender Gesellschafter der eingetragenen Personengesellschaft. -/
  | haftenderGesellschafter
  /-- Mitglied des zur gesetzlichen Vertretung berufenen Organs. -/
  | organ
  | arbeitnehmer
  /-- Keines davon, etwa ein bloßer Auftragnehmer oder Kommanditist. -/
  | sonstige
  deriving DecidableEq, Repr

structure Geschaeftsfuehrer where
  stellung : Stellung
  /-- Er hat seiner Bestellung nachweislich zugestimmt. -/
  zugestimmt : Bool
  /-- Er hat die seiner Verwendung entsprechende Anordnungsbefugnis. -/
  anordnungsbefugnis : Wertung
  /-- Er erfüllt die persönlichen Voraussetzungen des § 3. -/
  par3 : Wertung

/-- § 3a Abs 1 und 2: Genügt dieser Geschäftsführer, damit die Gesellschaft die Schilehrertätigkeit ausüben kann? Geprüft
    ist nur diese Voraussetzung; die Bewilligung (§§ 1, 5) und die sachlichen Anforderungen (§ 4) sind nicht geprüft.
    **Lesart:** Zustimmung und Anordnungsbefugnis (Abs 2) gelten für alle drei Stellungen, nicht nur für den Arbeitnehmer.
    `none` vor dem 9. 8. 2022.

    @key 10000216/p3a/abs1
    @key 10000216/p3a/abs2 -/
def geschaeftsfuehrerGenuegt (tag : Datum) (g : Geschaeftsfuehrer) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (und (ofBool (g.stellung != .sonstige && g.zugestimmt)) (und g.anordnungsbefugnis g.par3))

/-- § 3a Abs 4 Satz 1 und 3: Darf ein Bewilligungsinhaber nach Gründung oder Umgründung einer Gesellschaft weiter ausüben?
    Wenn die Voraussetzungen nach Abs 2 vorliegen. **Lesart:** ‚Der Geschäftsführer‘ des Abs 2 ist der des Abs 1, er muss also auch
    die persönlichen Voraussetzungen (§ 3) erfüllen. `par4`: die sachlichen Anforderungen des § 4 liegen vor. Fehlen sie, hat die
    Landesregierung nach Satz 3 zu untersagen; ob die Tätigkeit bis dahin erlaubt ist, ist `offen`.

    @key 10000216/p3a/abs4/satz1 -/
def weiterNachUmgruendung (tag : Datum) (bewilligungsinhaber : Bool) (g : Geschaeftsfuehrer) (par4 : Wertung) : Option Wertung :=
  (geschaeftsfuehrerGenuegt tag g).map fun w => und (und (ofBool bewilligungsinhaber) w) (oder par4 offen)

/-- § 3a Abs 4 Satz 2: Ist die Anzeige vier Wochen (28 Tage) vor der Aufnahme der Tätigkeit erstattet? Rückwärtsfrist wie
    `KtnSSchG.Betrieb.verlegungRechtzeitig`: Fällt der 28. Tag davor auf einen freien Tag, ist der Zeitraum ab dem
    vorangehenden Werktag `offen`.

    @key 10000216/p3a/abs4/satz2 -/
def anzeigeRechtzeitig (kalender : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (anzeige aufnahme : Datum) :
    Option Wertung :=
  AustrianLawLean.KtnSSchG.Betrieb.verlegungRechtzeitig kalender anzeige aufnahme

/-! ## Sätze und Beispiele -/

def beispielGf : Geschaeftsfuehrer := ⟨.organ, true, ja, ja⟩

/-- Ohne Anordnungsbefugnis auch kein haftender Gesellschafter. -/
theorem ktn_gf_befugnis :
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ beispielGf = some ja ∧
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ { beispielGf with stellung := .haftenderGesellschafter } = some ja ∧
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ { beispielGf with stellung := .arbeitnehmer } = some ja ∧
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ { beispielGf with stellung := .sonstige } = some nein ∧
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ { beispielGf with stellung := .haftenderGesellschafter, anordnungsbefugnis := nein }
      = some nein ∧
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ { beispielGf with zugestimmt := false, par3 := offen } = some nein ∧
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ { beispielGf with par3 := offen } = some offen ∧
    geschaeftsfuehrerGenuegt ⟨2022, 8, 8⟩ beispielGf = none ∧
    weiterNachUmgruendung ⟨2026, 1, 1⟩ true beispielGf ja = some ja ∧
    weiterNachUmgruendung ⟨2026, 1, 1⟩ true beispielGf nein = some offen ∧
    weiterNachUmgruendung ⟨2026, 1, 1⟩ true beispielGf offen = some offen ∧
    weiterNachUmgruendung ⟨2026, 1, 1⟩ false beispielGf ja = some nein := by
  decide

/-- Aufnahme am 1. Dezember 2026: Der 28. Tag davor ist der 3. November, ein Dienstag. -/
theorem ktn_gesellschaft_anzeige_grenze :
    anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 11, 3⟩ ⟨2026, 12, 1⟩ = some ja ∧
    anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 11, 4⟩ ⟨2026, 12, 1⟩ = some nein ∧
    -- Aufnahme am 6. Dezember 2026: Der 28. Tag davor ist Sonntag, der 8. November.
    anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 11, 6⟩ ⟨2026, 12, 6⟩ = some ja ∧
    anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 11, 8⟩ ⟨2026, 12, 6⟩ = some offen ∧
    anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 11, 9⟩ ⟨2026, 12, 6⟩ = some nein := by
  decide

end AustrianLawLean.KtnSSchG.Gesellschaft
