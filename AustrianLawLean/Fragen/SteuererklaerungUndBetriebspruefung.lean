import AustrianLawLean.BAO.Aussenpruefung147
import AustrianLawLean.BAO.Beistand158
import AustrianLawLean.BAO.Erklaerung133
import AustrianLawLean.BAO.Nachschau144
import AustrianLawLean.BAO.Offenlegung138

/-!
# Fragen: Steuererklärung und Betriebsprüfung

Beispielfragen an die Module zu den §§ 133 bis 160 BAO. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuererklaerungUndBetriebspruefung

/-! ## Steuererklärung -/

open AVG.Fristen BAO.Erklaerung133 in
/-- **Frage:** Sie müssen für 2026 eine Einkommensteuererklärung abgeben und haben keine Steuerberatung. Haben Sie bis
    Ende Juni 2027 Zeit?
    **Antwort:** Ja, wenn Sie über FinanzOnline abgeben: bis Mittwoch, 30. Juni 2027. Auf Papier dürfen Sie nur abgeben,
    wenn Ihnen die elektronische Übermittlung mangels Technik nicht zumutbar ist, dann bis Freitag, 30. April 2027.
    Sind Sie nicht erklärungspflichtig, können Sie die Arbeitnehmerveranlagung noch fünf Jahre lang beantragen. -/
theorem frage_erklaerungsfrist_2026 :
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2026 false none = some (tagNr 2027 4 30) ∧
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2026 true none = some (tagNr 2027 6 30) := by
  decide

open AVG.Fristen BAO.Erklaerung133 in
/-- **Frage:** Ihr Antrag auf Fristverlängerung wird Ihnen am Montag, 3. Mai 2027, abgewiesen, und das Finanzamt gibt
    Ihnen nur Zeit bis Freitag, 7. Mai. Reicht diese Nachfrist?
    **Antwort:** Nein. Die Nachfrist muss mindestens eine Woche betragen, also mindestens bis Montag, 10. Mai 2027. Die
    Abweisung verkürzt aber nicht Ihre gesetzliche Frist: Über FinanzOnline haben Sie jedenfalls bis 30. Juni 2027 Zeit. -/
theorem frage_nachfrist_zu_kurz :
    bao_nachfristGenuegt kalender2026 ⟨2027, 5, 3⟩ (tagNr 2027 5 7) = false ∧
    bao_nachfristGenuegt kalender2026 ⟨2027, 5, 3⟩ (tagNr 2027 5 10) = true ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 6 30) (.abgewiesen ⟨2027, 5, 3⟩ (some (tagNr 2027 5 7))) =
      .fruehestens (tagNr 2027 6 30) := by
  decide

open AVG.Fristen BAO.Erklaerung133 in
/-- **Frage:** Ihre Steuerberatung hat Sie zur Quote angemeldet. Haben Sie für die Einkommensteuererklärung 2025 bis
    Ende März 2027 Zeit?
    **Antwort:** Ja, bis Mittwoch, 31. März 2027, und mit einer Verlängerung durch das Finanzamt bis 30. Juni 2027. Das
    gilt nicht, wenn Sie nur Lohneinkünfte erklären oder die Erklärung abberufen wurde. Gehört eine betriebliche
    Feststellung zur Erklärung, muss sie schon bis Montag, 1. Februar 2027, eingereicht sein. -/
theorem frage_quote_2025 :
    bao_quotenfrist kalender2026 bao_quoteMuster none = some (tagNr 2027 3 31) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with verlaengert := true } none = some (tagNr 2027 6 30) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with nurLohnsteuereinkuenfte := true } none = none ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with abberufen := true } none = none ∧
    bao_quotenfrist kalender2026
      { bao_quoteMuster with art := .feststellung188, betrieblicheFeststellung := true } none =
      some (tagNr 2027 2 1) := by
  decide

open AVG.Fristen BAO.Offenlegung138 in
/-- **Frage:** Sie merken nach der Abgabe, dass eine Einnahme fehlt und die Steuer deshalb zu niedrig sein kann. Die
    Verjährung läuft noch. Müssen Sie das melden?
    **Antwort:** Ja, und zwar unverzüglich beim Finanzamt. Ob die Meldung Sie auch als Selbstanzeige vor Strafe schützt,
    ist eine eigene Frage. -/
theorem frage_fehler_nachtraeglich :
    bao_anzeigepflicht139 bao_erkenntnisMuster = .ja ∧
    bao_anzeigepflicht139 { bao_erkenntnisMuster with erkannt := 101 } = .nein := by
  decide

/-! ## Betriebsprüfung -/

open AVG.Fristen BAO.Aussenpruefung147 in
/-- **Frage:** Das Jahr 2023 wurde schon einmal geprüft. Darf das Finanzamt es ohne Ihre Zustimmung noch einmal
    prüfen?
    **Antwort:** Nein, grundsätzlich nicht. Ausnahmen gibt es nur aus bestimmten Gründen, etwa um Voraussetzungen einer
    Wiederaufnahme oder bisher nicht geprüfte Abgaben zu prüfen. Für Prüfungen im Auftrag der Finanzstrafbehörde gilt
    diese Schranke nicht. -/
theorem frage_zweite_pruefung :
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 15) false true false none none = some false ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 15) false true false (some .wiederaufnahmeVoraussetzungen) none
      = some true ∧
    bao_auftragZulaessig .aussenpruefung (tagNr 2027 1 15) false true false (some .neueAbgabenart) none = some true ∧
    bao_auftragZulaessig .finanzstrafpruefung (tagNr 2027 1 15) false true false none none = some true := by
  decide

open AVG.Fristen BAO.Aussenpruefung147 in
/-- **Frage:** Die Betriebsprüfung wird erst drei Tage vorher angekündigt. Ist das schon ein Rechtsverstoß?
    **Antwort:** Offen. Die Prüfung soll möglichst eine Woche vorher angekündigt werden. Drei Tage allein machen sie noch
    nicht rechtswidrig. -/
theorem frage_ankuendigung_kurz :
    bao_ankuendigung .aussenpruefung (some (tagNr 2027 3 1)) (tagNr 2027 3 4) .nein = .kuerzer ∧
    bao_ankuendigung .aussenpruefung (some (tagNr 2027 2 25)) (tagNr 2027 3 4) .nein = .eineWocheVorher := by
  decide

open BAO.Nachschau144 in
/-- **Frage:** Ein Organ der Abgabenbehörde kommt zur Nachschau. Darf es Ihre Schränke durchsuchen oder Unterlagen
    mitnehmen?
    **Antwort:** Nein, die Nachschau erlaubt das nicht. Erlaubt sind Betreten, Besichtigen, Unterlagen verlangen und
    Einsicht nehmen. Bei Verdacht eines Finanzvergehens gibt es andere Befugnisse. -/
theorem frage_nachschau_durchsuchen :
    bao_erlaubt144 .durchsuchen = false ∧ bao_erlaubt144 .unterlagenMitnehmen = false ∧
    bao_erlaubt144 .einsichtNehmen = true ∧ bao_erlaubt144 .unterlagenVerlangen = true := by
  decide

/-! ## Grundbuch -/

open BAO.Beistand158 in
/-- **Frage:** Können Sie als Käufer ohne Unbedenklichkeitsbescheinigung als Eigentümer ins Grundbuch kommen?
    **Antwort:** Ja, aber nur, wenn stattdessen eine Erklärung über die selbst berechnete Grunderwerbsteuer vorliegt.
    Ohne beides werden Sie nicht als Eigentümer eingetragen. Eine bloße Vormerkung geht auch ohne. -/
theorem frage_grundbuch_ohne_bescheinigung :
    bao_eintragung160 { bao_eintragMuster with selbstberechnungsErklaerung := true } = true ∧
    bao_eintragung160 bao_eintragMuster = false ∧
    bao_eintragung160 { bao_eintragMuster with ausgenommen := true } = true := by
  decide

end AustrianLawLean.Fragen.SteuererklaerungUndBetriebspruefung
