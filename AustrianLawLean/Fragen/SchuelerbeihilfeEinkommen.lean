import AustrianLawLean.SchBG.Einkommen
import AustrianLawLean.SchBG.Unterrichtsmonate

/-!
# Fragen zur Schülerbeihilfe: Einkommen und Unterrichtsmonate (§§ 3 bis 6, 9, 23a SchBG)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuelerbeihilfeEinkommen

open AustrianLawLean.SchBG.Einkommen AustrianLawLean.SchBG.Unterrichtsmonate

/-- **Frage:** Ich habe im Sommer bei einem Ferialjob 4 000 Euro verdient. Zählt das bei meiner Schulbeihilfe im
    Schuljahr 2026/27 mit?
    **Antwort:** Nein, soweit die Arbeit als Ferialarbeit gilt und Sie zusammen mit Stipendien ohne Gegenleistung nicht
    über 7 005 Euro im Jahr kommen (§ 4 Abs 4 SchBG). Ferialarbeit ist Arbeit nur in den Ferien oder überwiegend in den Sommerferien und
    höchstens zwei Wochen außerhalb davon. Bei Lohn zählt das Kalenderjahr vor dem Antrag (§ 4 Abs 2): für einen
    Antrag 2026 also 2025. -/
theorem frage_ferialjob : ausserBetracht 2026 ⟨true, 400000, 0, 0⟩ = some 400000 := by decide

/-- **Frage:** Mein Sommerjob hat drei Wochen länger gedauert als die Sommerferien. Ist er noch Ferialarbeit?
    **Antwort:** Nein. Außerhalb der Sommerferien dürfen es höchstens zwei Wochen sein (§ 4 Abs 4 Z 1 SchBG).
    Angenommen: Die Arbeit lag überwiegend, aber nicht ganz in Ferien, und drei Wochen (21 Tage) außerhalb der
    Sommerferien. -/
theorem frage_ferialjob_zu_lang : istFerialarbeit false true 21 = false := by decide

/-- **Frage:** Mein Vater verdient seit heuer viel weniger, voraussichtlich für länger als ein Jahr. Wird dann mit dem
    neuen Einkommen gerechnet?
    **Antwort:** Ja, wenn die Verminderung mindestens 10 Prozent gegenüber dem sonst maßgeblichen Einkommen (§ 3
    Abs 3) beträgt, mindestens ein Jahr dauern wird und nicht nur
    von Sonderzahlungen, Zulagen oder der Saison kommt (§ 3 Abs 4 SchBG). Beispiel: 30 000 auf 24 000 Euro, 18 Monate. -/
theorem frage_einkommen_gesunken : schaetzungPflicht 2026 3000000 2400000 18 .andere = some true := by decide

/-- **Frage:** Ich arbeite im Winter beim Skilift und im Sommer weniger. Wird deshalb das Einkommen geschätzt?
    **Antwort:** Nein. Saisonal bedingte Schwankungen führen nicht zur Schätzung (§ 3 Abs 4 SchBG). -/
theorem frage_saison : schaetzungPflicht 2026 1500000 500000 24 .saisonal = some false := by decide

/-- **Frage:** Zählen mein 13. und 14. Gehalt als Einkommen?
    **Antwort:** Ja, bis auf 620 Euro. Von den sonstigen Bezügen nach § 67 Abs 1 EStG gelten höchstens 620 Euro nicht
    als Einkünfte; steuerfreie Zulagen und Zuschläge nach § 68 EStG zählen gar nicht (§ 23a SchBG). Beispiel: 3 000 Euro
    Sonderzahlungen, davon bleiben 620 Euro außer Ansatz. Angenommen: Freibetrag, nicht Freigrenze (Lesart). -/
theorem frage_sonderzahlungen : keineEinkuenfte 2026 300000 0 = some 62000 := by decide

/-- **Frage:** Wir sind eine pauschalierte Landwirtschaft ohne Veranlagung, Einheitswert 20 000 Euro. Wird für die
    Schülerbeihilfe mehr gerechnet als im Steuerrecht?
    **Antwort:** Ja. Es kommen 4 000 Euro dazu: zehn Prozent des Einheitswerts und, ohne Veranlagung, noch einmal zehn
    Prozent (§ 6 SchBG). -/
theorem frage_pauschalierte_landwirtschaft :
    ausgleich 2026 true (.landForst 2000000 false) = some 400000 := by decide

/-- **Frage:** Unsere Schule hat nur neun Monate Unterricht. Bekomme ich weniger Schulbeihilfe?
    **Antwort:** Ja, neun Zehntel, wenn jeder der neun Monate mindestens zur Hälfte Unterricht hat (§ 9 Abs 5 SchBG).
    Nicht, wenn das Unterrichtsjahr nur wegen der Matura, einer Diplom- oder Abschlussprüfung
    oder einer Ferialpraxis verkürzt ist. -/
theorem frage_neun_monate : zehntel 2026 (List.replicate 9 ⟨30, 30⟩) false = some 9 := by decide

/-- **Frage:** Unterricht ist von September bis Juni, im September aber nur eine Woche. Wird gekürzt?
    **Antwort:** Nein, nach dem Bundesverwaltungsgericht (BVwG 21. 5. 2015, W128 2100151-1): Wird in zehn Monaten
    unterrichtet, kommt es auf halbe Monate nicht an. Ein Höchstgericht hat das, soweit gefunden, nicht entschieden. -/
theorem frage_kurzer_september :
    zehntel 2026 (⟨30, 7⟩ :: List.replicate 9 ⟨30, 30⟩) false = some 10 := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeEinkommen
