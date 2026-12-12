import AustrianLawLean.PartG.MeldungFristen

/-!
# Fragen: Meldefristen der Parteien an den Rechnungshof

Beispielfragen an `PartG.MeldungFristen` (Vertiefung zu den Fristen des Parteiengesetzes 2012). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienMeldung

/-! ## Rechenschaftsbericht und Spendenmeldung -/

open Grundlagen PartG.Meldung PartG.MeldungFristen in
/-- **Frage:** Der Rechnungshof gewährt einer Partei für den Rechenschaftsbericht des Jahres 2026 eine Nachfrist. Kann er sie so lang machen, dass der Bericht erst im Jänner 2028 fällig wird?
    **Antwort:** Nein, das Gesetz erlaubt eine Nachfrist von „bis zu drei Monaten“ (§ 5 Abs 7 Satz 3 PartG), also höchstens bis 30. Dezember 2027 (ein Donnerstag); selbst eine längere Zusage ändert im Modell nichts (die Nachfrist wird bei drei Monaten gedeckelt), und das gilt für jede Zahl gewährter Monate. Die Veröffentlichung erfolgt am 1. Jänner 2028 (§ 10 Abs 3 PartG). Lesart: Die Nachfrist wird in ganzen Monaten an das Fristende 30. September angehängt (`PartG.MeldungFristen`, erster Befund). -/
theorem frage_nachfrist_bis_jaenner :
    (∀ m, (rechenschaftsberichtFristMitNachfrist 2026 m).le ⟨2027, 12, 30⟩ = true) ∧
    rechenschaftsberichtFristMitNachfrist 2026 3 = ⟨2027, 12, 30⟩ ∧
    veroeffentlichung 2026 = ⟨2028, 1, 1⟩ := by
  refine ⟨fun m => ?_, by decide, by decide⟩
  rw [frist_nachfrist_form]
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  exact Or.inr ⟨trivial, by omega⟩

open Grundlagen PartG.Meldung PartG.MeldungFristen in
/-- **Frage:** Eine Partei hat im Jahr 2032 (einem Schaltjahr) Einzelspenden über der Meldeschwelle erhalten. Muss sie diese dem Rechnungshof bis zum 28. Jänner 2033 melden, oder verschiebt das Schaltjahr die Frist?
    **Antwort:** Ja, bis 28. Jänner 2033 (ein Freitag), vier Wochen nach Ablauf des Kalenderjahres (§ 6 Abs 2 Satz 1 PartG, in der Fassung ab 1. Juli 2025; zum Übergangsjahr 2025 siehe `PartG.Meldung`). Im Modell ist der 28. Jänner für jedes Kalenderjahr der Stichtag; ob das Jahr ein Schaltjahr ist, ändert daran nichts, denn die vier Wochen berühren den Februar nicht. Ob ein Stichtag an einem Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt das Modell nicht (`PartG.Meldung`, „Nicht modelliert“); 2033 stellt sich die Frage nicht. -/
theorem frage_spendenmeldung_schaltjahr :
    spendenmeldungFrist 2032 = ⟨2033, 1, 28⟩ :=
  spendenmeldungFrist_allgemein 2032 (by decide)

end AustrianLawLean.Fragen.ParteienMeldung
