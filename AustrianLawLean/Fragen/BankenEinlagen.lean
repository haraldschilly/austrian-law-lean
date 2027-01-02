import AustrianLawLean.ESAEG.Deckung
import AustrianLawLean.ESAEG.Erstattung
import AustrianLawLean.FMGwG.Sorgfaltspflichten
import AustrianLawLean.BWG.Sparbuch
import AustrianLawLean.BWG.Bankgeheimnis

/-!
# Fragen: Banken und Einlagen

Beispielfragen an die Module von AP 141 (Einlagensicherung, Sparbuch, Bankgeheimnis, Geldwäsche-Sorgfaltspflichten).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und Personen sind erfunden.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: fünf Fragen zu Einlagensicherung, Sparbuch, Bankgeheimnis, Sorgfaltspflichten | `frage_einlagensicherung_130000`, `frage_auszahlungsfrist`, `frage_sparbuch_losungswort`, `frage_bankgeheimnis`, `frage_sparbuch_einzahlung`

namespace AustrianLawLean.Fragen.BankenEinlagen

open Grundlagen

/-! ## Einlagensicherung -/

open ESAEG.Deckung in
/-- **Frage:** Meine Bank geht in Konkurs. Ich habe dort 130 000 Euro (40 000 Euro auf dem Girokonto, 90 000 Euro auf
    dem Sparbuch). Bekomme ich alles zurück?
    **Antwort:** Nein, nur 100 000 Euro. Die Sicherungseinrichtung erstattet die gedeckten Einlagen bis zu 100 000 Euro
    je Einleger und Institut; Girokonto und Sparbuch werden zusammengezählt (§ 7 Abs 1 Z 5, § 13 ESAEG). Hätte ich
    bei einer zweiten Bank noch einmal 30 000 Euro, wären die dort getrennt gesichert. -/
theorem frage_einlagensicherung_130000 :
    erstattungCent (erstattungsfaehigCent [⟨4000000, true⟩, ⟨9000000, true⟩]) 0 false 0 = 10000000 ∧
    erstattungCent (erstattungsfaehigCent [⟨3000000, true⟩]) 0 false 0 = 3000000 := by
  decide

open ESAEG.Erstattung in
/-- **Frage:** Die Bank wird am Mittwoch, 9. Dezember 2026, für zahlungsunfähig erklärt. Muss die Sicherungseinrichtung
    bis zum 18. Dezember zahlen, wenn die Feiertage am 25. und 26. Dezember liegen?
    **Antwort:** Ja, im Grundfall: sieben Arbeitstage nach dem Sicherungsfall, hier Freitag, der 18. Dezember 2026
    (§ 13 Abs 1 ESAEG; „Arbeitstag“ Montag bis Freitag ohne Feiertage ist eine Lesart des Modells). Nein, wenn der
    Anspruch strittig ist oder ein Rechtsstreit läuft: dann ist die Auszahlung aufgeschoben. Läuft ein Strafverfahren, ist
    sie ausgesetzt (§ 14 ESAEG). -/
theorem frage_auszahlungsfrist :
    auszahlungsfrist [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 9⟩ false none = .binnenArbeitstagen ⟨2026, 12, 18⟩ ∧
    auszahlungsfrist [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 9⟩ false (some .rechtsstreit)
      = .offenBisAnerkennungOderEntscheidung ∧
    auszahlungsfrist [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 9⟩ true none = .ausgesetzt := by
  decide

/-! ## Sparbuch -/

open BWG.Sparbuch in
/-- **Frage:** Mein Bruder hat mein Sparbuch ohne Namen (9 999 Euro) und kennt das Losungswort. Bekommt er das Geld?
    Und wenn auf dem Sparbuch 20 000 Euro wären?
    **Antwort:** Ja, bei 9 999 Euro, wenn er sich ausweist und das Losungswort nennt, wenn das Sparbuch nicht auf den
    Namen des identifizierten Kunden lautet und nicht gesperrt ist (§ 32 Abs 4 Z 1 BWG). Nein, bei 20 000 Euro: ab
    15 000 Euro darf nur an den identifizierten Kunden ausbezahlt werden, das Losungswort allein genügt nicht
    (§ 32 Abs 4 Z 2 BWG). Hat die Bank innerhalb der letzten vier Wochen eine Verlustmeldung bekommen, gibt es in beiden Fällen nichts
    (§ 31 Abs 4 BWG). -/
theorem frage_sparbuch_losungswort :
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, true, false, false, false, false, false⟩ = .gegenLosungswort ∧
    auszahlung ⟨2000000, false⟩ ⟨true, true, false, false, true, false, false, false, false, false⟩ = .nichtBerechtigt ∧
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, true, true, false, false, false, false⟩ = .gehemmt := by
  decide

/-! ## Bankgeheimnis -/

open BWG.Bankgeheimnis in
/-- **Frage:** Darf meine Bank meinem Nachbarn sagen, wie viel Geld ich auf dem Konto habe, wenn ich nichts dazu gesagt
    habe? Und dem Abhandlungsgericht, wenn ich gestorben bin?
    **Antwort:** Nein, dem Nachbarn nicht: Das Bankgeheimnis gilt zeitlich unbegrenzt gegenüber jedem Dritten (§ 38
    Abs 1 BWG). Ja, dem Abhandlungsgericht nach dem Tod des Kunden: dafür gilt eine Ausnahme (§ 38 Abs 2 Z 3 BWG), und ein
    Mitinhaber kann das nicht verhindern (OGH RS0130973). Auch meine bloß mündliche Zustimmung genügt nicht: Sie braucht
    Form (schriftlich oder elektronisch bestätigt, § 38 Abs 2 Z 5 BWG). -/
theorem frage_bankgeheimnis :
    pruefung dritterOhneGrund = .geheimnisGilt ∧
    pruefung { dritterOhneGrund with anfrager := .abhandlung, kundeVerstorben := true } = .darfOffenbaren (.abs2 3) ∧
    pruefung { dritterOhneGrund with zustimmung :=
      { vorhanden := true, ausdruecklich := true, faelleUmschrieben := true, form := .formlos,
        fernkommunikationVereinbart := false } } = .geheimnisGilt := by
  decide

/-! ## Geldwäsche: Wann muss ich mich ausweisen? -/

open FMGwG.Sorgfaltspflichten in
/-- **Frage:** Ich zahle 16 000 Euro in bar auf mein bestehendes Sparbuch ein. Muss die Bank meine Identität prüfen?
    Und bei 14 999 Euro?
    **Antwort:** Ja, bei 16 000 Euro: Bei der Einzahlung auf eine Spareinlage ab 15 000 Euro sind die Sorgfaltspflichten
    anzuwenden (§ 5 Z 3 FM-GwG); dazu gehört die Feststellung und Überprüfung der Identität (§ 6 Abs 1 Z 1), ob bei einem schon
    identifizierten Kunden erneut ausgewiesen werden muss, sagt das Modell nicht. Nein, bei 14 999 Euro, wenn sonst nichts auffällt: Unter der Schwelle gibt es
    keinen Anlass (wohl aber bei Verdacht auf Geldwäscherei). -/
theorem frage_sparbuch_einzahlung :
    sorgfaltspflichtenAnzuwenden (.einzahlungSpareinlage 1600000) false false = true ∧
    sorgfaltspflichtenAnzuwenden (.einzahlungSpareinlage 1499900) false false = false ∧
    sorgfaltspflichtenAnzuwenden (.einzahlungSpareinlage 1499900) true false = true := by
  decide

end AustrianLawLean.Fragen.BankenEinlagen
