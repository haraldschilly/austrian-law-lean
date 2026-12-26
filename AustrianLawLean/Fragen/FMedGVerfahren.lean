import AustrianLawLean.FMedG.Verfahren

/-!
# Fragen: Beratung und Zustimmung bei der Fortpflanzungsmedizin

Beispielfragen an `FMedG/Verfahren.lean` (Österreich). Die Antworten gelten im Modell (siehe Dateikopf des Moduls, besonders die Lesart
zum Zeitpunkt der Zustimmung und die Uhrzeit, die das Modell nicht kennt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FMedGVerfahren

/-! ## Zustimmung und Einbringen -/

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Sie haben in Österreich eine Kinderwunschbehandlung. Ihr Partner unterschreibt die Zustimmung einen Tag nach dem
    Beginn. Ist das in Ordnung, wenn alles andere passt?
    **Antwort:** Nein. In Österreich muss die Zustimmung schon beim Beginn der Behandlung vorliegen. Das Gesetz nennt diesen
    Zeitpunkt nicht ausdrücklich, das ist eine Auslegung. -/
theorem frage_zustimmung_nach_beginn :
    maengel { muster with zustimmungZweiter := ⟨2027, 3, 19⟩ } = [.zustimmungNachBeginn] := by
  decide

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Sie unterschreiben in Österreich die Zustimmung zur Kinderwunschbehandlung am Tag des Beginns, noch vor dem
    ersten Behandlungsschritt. Reicht das, wenn alles andere passt?
    **Antwort:** Ja. Der Tag des Beginns genügt, wenn Sie vorher unterschreiben. -/
theorem frage_zustimmung_am_beginntag :
    maengel { muster with zustimmungErster := ⟨2027, 3, 18⟩ } = [] := by
  decide

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Ihre Zustimmung zur Kinderwunschbehandlung in Österreich stammt vom 1. März 2024. Der Embryo soll am 20. März
    2027 eingesetzt werden. Gilt die Zustimmung noch?
    **Antwort:** Nein. In Österreich darf die Zustimmung beim Einsetzen nicht älter als zwei Jahre sein. -/
theorem frage_zustimmung_zu_alt :
    Mangel.zustimmungZuAlt ∈ maengel { muster with zustimmungErster := ⟨2024, 3, 1⟩ } := by
  decide

end AustrianLawLean.Fragen.FMedGVerfahren
