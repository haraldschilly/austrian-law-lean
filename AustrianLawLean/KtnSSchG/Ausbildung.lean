import AustrianLawLean.KtnSSchG.Betrieb

/-!
# Kärntner Schischulgesetz: Zulassung zu Lehrgängen und Prüfungen (§§ 9, 9a)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10000216. Dokumentnummern: § 9
(`LKT40016794`), § 9a (`LKT40016795`) (ab 9. 8. 2022). Die Altersgrenzen allein stehen in `KtnSSchG.Betrieb.alterErreicht`.

* **§ 9 Abs 2 K-SSchG:** „Zu einem Ausbildungslehrgang nach Abs. 1 sind Personen zuzulassen, die das 15. Lebensjahr vollendet haben, die Staatsbürgerschaft eines Mitgliedstaates der Europäischen Union besitzen und jene Fertigkeiten im Schilauf haben, die einen erfolgreichen Abschluß der in Aussicht genommenen Ausbildung erwarten lassen.“
* **§ 9 Abs 3 K-SSchG:** „Zur Abschlussprüfung sind, sofern die sonstigen Voraussetzungen gemäß Abs. 1 und 2 vorliegen, Personen zuzulassen, die das 16. Lebensjahr vollendet haben.“
* **§ 9a Abs 2 K-SSchG:** Zum Lehrgang der Unternehmerprüfung sind Personen zuzulassen, die „das 23. Lebensjahr vollendet haben“, die EU-Staatsbürgerschaft besitzen und „die Diplomschilehrerprüfung erfolgreich abgelegt haben“.
* **§ 9a Abs 2a K-SSchG:** „Anstelle des Lehrganges gemäß Abs. 1 kann der Nachweis erbracht werden durch“ eine kaufmännische Ausbildung, ein einschlägiges Studium oder „mindestens fünf Jahre Berufserfahrung als Geschäftsführer einer GmbH oder als umsatzsteuerpflichtiger Einzelunternehmer“.

## Geltungsbeginn

Die Funktionen geben für einen Tag vor dem 9. August 2022 `none` aus. Davor lag das Mindestalter für den Lehrgang bei 16
Jahren, und § 9a kannte den Ersatz des Lehrganges (Abs 2a) nicht.

## Rechtsprechung

Abfrage im RIS am 26. Dezember 2026 (Normsuche ‚SchischulG Krnt‘: VwGH sieben Rechtssätze, Justiz keine; VfGH ein Rechtssatz,
G 184/88 zu § 1 des Gesetzes von 1966): zu den §§ 9 und 9a keine Entscheidung.

## Befunde

* **Mit 15 zum Lehrgang, mit 16 zur Abschlussprüfung (`ktn_lehrgang_grenze`):** Wer mit 15 den Lehrgang besucht, muss
  mit der Prüfung bis zum 16. Geburtstag warten.
* **Fünf Jahre Geschäftsführung ersetzen den Unternehmerlehrgang (`ktn_ersatz_grenze`):** vier nicht.

## Nicht modelliert

* § 9 Abs 1 (Veranstalter, Verordnung), Abs 3 Satz 1 (wer als Schilehrer gilt), Abs 4 und 5 (Gleichwertigkeit und
  Anerkennung).
* § 9a Abs 1 (Lehrgang), Abs 3 (Anerkennung). Der Text sagt nicht, ob der Ersatz nach Abs 2a die Abschlussprüfung
  oder nur den Besuch des Lehrganges betrifft; `ersatzNachweis` prüft nur den Ersatz des Lehrganges.
* Die Gleichstellung nach § 1a steckt in der Eingabe `euStaatsbuerger`.

@nicht-modelliert 10000216/p9/abs1: Veranstalter der Lehrgänge und Verordnungsermächtigung.
@nicht-modelliert 10000216/p9/abs3/satz1: wer als Schilehrer gilt; Statusfolge ohne Rechenregel.
@nicht-modelliert 10000216/p9/abs4: Ermessen der Landesregierung bei der Gleichwertigkeit.
@nicht-modelliert 10000216/p9/abs5: Verweis auf das Berufsqualifikationen-Anerkennungsgesetz.
@nicht-modelliert 10000216/p9a/abs1: Veranstalter, Inhalt und Verordnungsermächtigung.
@nicht-modelliert 10000216/p9a/abs3: Anerkennung nach § 9 Abs 4 und 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 9a Kärntner Schischulgesetz (Zulassung zu Lehrgang, Abschlussprüfung und Unternehmerlehrgang, Ersatz des Lehrganges) | `ktn_lehrgang_grenze`, `ktn_ersatz_grenze`

namespace AustrianLawLean.KtnSSchG.Ausbildung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSSchG.Betrieb (inkraft alterErreicht)

/-- § 9 Abs 2: Ist zum Ausbildungslehrgang zuzulassen? 15 Jahre, EU-Staatsbürgerschaft (samt Gleichgestellten) und
    Fertigkeiten, die den Abschluss erwarten lassen. `none` vor dem 9. 8. 2022.

    @key 10000216/p9/abs2 -/
def zulassungLehrgang (geburt tag : Datum) (euStaatsbuerger : Bool) (fertigkeiten : Wertung) : Option Wertung :=
  (alterErreicht .lehrgang geburt tag).map fun alt => und (ofBool (alt && euStaatsbuerger)) fertigkeiten

/-- § 9 Abs 3 Satz 2: Ist zur Abschlussprüfung zuzulassen? 16 Jahre und die Voraussetzungen der Abs 1 und 2
    (Staatsbürgerschaft, Fertigkeiten, der Lehrgang selbst nach Abs 1).

    @key 10000216/p9/abs3/satz2 -/
def zulassungAbschlusspruefung (geburt tag : Datum) (euStaatsbuerger lehrgang : Bool) (fertigkeiten : Wertung) :
    Option Wertung :=
  (alterErreicht .abschlusspruefung geburt tag).map fun alt =>
    und (ofBool (alt && euStaatsbuerger && lehrgang)) fertigkeiten

/-- § 9a Abs 2: Ist zum Lehrgang der Unternehmerprüfung zuzulassen? 23 Jahre, EU-Staatsbürgerschaft und die
    Diplomschilehrerprüfung.

    @key 10000216/p9a/abs2 -/
def zulassungUnternehmerlehrgang (geburt tag : Datum) (euStaatsbuerger diplomschilehrerpruefung : Bool) : Option Bool :=
  (alterErreicht .unternehmer geburt tag).map fun alt => alt && euStaatsbuerger && diplomschilehrerpruefung

/-- § 9a Abs 2a: Ersetzt ein anderer Nachweis den Unternehmerlehrgang? Kaufmännische Ausbildung, einschlägiges Studium
    oder fünf Jahre als Geschäftsführer einer GmbH oder als umsatzsteuerpflichtiger Einzelunternehmer, gezählt in
    vollendeten Monaten. **Lesart:** ‚oder‘ zählt Zeiten beider Tätigkeiten nicht zwingend zusammen; reichen nur beide
    gemeinsam, ist das Ergebnis `offen`. `none` vor dem 9. 8. 2022.

    @key 10000216/p9a/abs2a -/
def ersatzNachweis (tag : Datum) (kaufmaennisch studium : Bool) (monateGmbH monateEinzel : Nat) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some <|
    if kaufmaennisch || studium || 60 ≤ monateGmbH || 60 ≤ monateEinzel then ja
    else if 60 ≤ monateGmbH + monateEinzel then offen
    else nein

/-! ## Sätze und Beispiele -/

/-- Am 15. Geburtstag zum Lehrgang, erst am 16. zur Abschlussprüfung. -/
theorem ktn_lehrgang_grenze :
    zulassungLehrgang ⟨2011, 12, 1⟩ ⟨2026, 11, 30⟩ true ja = some nein ∧
    zulassungLehrgang ⟨2011, 12, 1⟩ ⟨2026, 12, 1⟩ true ja = some ja ∧
    zulassungLehrgang ⟨2011, 12, 1⟩ ⟨2026, 12, 1⟩ false ja = some nein ∧
    zulassungLehrgang ⟨2011, 12, 1⟩ ⟨2026, 12, 1⟩ true offen = some offen ∧
    zulassungAbschlusspruefung ⟨2011, 12, 1⟩ ⟨2027, 11, 30⟩ true true ja = some nein ∧
    zulassungAbschlusspruefung ⟨2011, 12, 1⟩ ⟨2027, 12, 1⟩ true true ja = some ja ∧
    zulassungAbschlusspruefung ⟨2011, 12, 1⟩ ⟨2027, 12, 1⟩ true false ja = some nein ∧
    zulassungAbschlusspruefung ⟨2011, 12, 1⟩ ⟨2027, 12, 1⟩ false true ja = some nein ∧
    zulassungLehrgang ⟨2000, 1, 1⟩ ⟨2022, 8, 8⟩ true ja = none := by
  decide

/-- Der Unternehmerlehrgang verlangt 23 Jahre, EU-Staatsbürgerschaft und die Diplomschilehrerprüfung. -/
theorem ktn_unternehmer_grenze :
    zulassungUnternehmerlehrgang ⟨2003, 12, 1⟩ ⟨2026, 11, 30⟩ true true = some false ∧
    zulassungUnternehmerlehrgang ⟨2003, 12, 1⟩ ⟨2026, 12, 1⟩ true true = some true ∧
    zulassungUnternehmerlehrgang ⟨2003, 12, 1⟩ ⟨2026, 12, 1⟩ true false = some false ∧
    zulassungUnternehmerlehrgang ⟨2003, 12, 1⟩ ⟨2026, 12, 1⟩ false true = some false ∧
    zulassungUnternehmerlehrgang ⟨1990, 1, 1⟩ ⟨2022, 8, 8⟩ true true = none := by
  decide

/-- 60 Monate reichen, 59 nicht; 30 und 30 bleiben offen. -/
theorem ktn_ersatz_grenze :
    ersatzNachweis ⟨2026, 1, 1⟩ false false 60 0 = some ja ∧ ersatzNachweis ⟨2026, 1, 1⟩ false false 0 60 = some ja ∧
    ersatzNachweis ⟨2026, 1, 1⟩ false false 59 0 = some nein ∧ ersatzNachweis ⟨2026, 1, 1⟩ false false 30 30 = some offen ∧
    ersatzNachweis ⟨2026, 1, 1⟩ false false 30 29 = some nein ∧ ersatzNachweis ⟨2026, 1, 1⟩ true false 0 0 = some ja ∧
    ersatzNachweis ⟨2026, 1, 1⟩ false true 0 0 = some ja ∧ ersatzNachweis ⟨2022, 8, 8⟩ true true 90 90 = none := by
  decide

end AustrianLawLean.KtnSSchG.Ausbildung
