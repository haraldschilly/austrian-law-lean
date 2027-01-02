import AustrianLawLean.GehG.UebergangBezuege
import AustrianLawLean.GehG.UebergangOrganisation
import AustrianLawLean.GehG.UebergangWohnung

/-!
# Fragen: Übergangsrecht im Gehalt der Bundesbeamten

Beispielfragen an die Module zu den §§ 112a bis 113j des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete und nicht
Landes- oder Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteUebergang

/-! ## Fahrtkostenzuschuss und Zulagen -/

open GehG.UebergangBezuege in
/-- **Frage:** Ich bin Bundesbeamtin in Österreich und habe das Pendlerpauschale seit März 2027, erkläre es aber erst im Jahr 2029. Bekomme ich den Fahrtkostenzuschuss rückwirkend?
    **Antwort:** Ja. Langt Ihre Erklärung oder Ihr Einkommensteuerbescheid bis 31. Dezember 2029 beim Arbeitgeber ein, gebührt er ab März 2027 (§ 113i Abs 7 Gehaltsgesetz). Kommt die Erklärung später, gilt nur der Tag der Abgabe. -/
theorem gehg_frage_fahrtkosten_rueckwirkend :
    beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2029, 12, 31⟩ = some ⟨2027, 3, 1⟩ ∧
    beginnRueckwirkend .erklaerung ⟨2027, 3, 1⟩ ⟨2030, 1, 2⟩ = some ⟨2030, 1, 2⟩ := by decide +kernel

open GehG.UebergangOrganisation in
/-- **Frage:** Ich bin Bundesbeamter in Österreich mit Funktionszulage; meine Dienststelle wird aufgelöst, um die Organisation zu straffen, und nur deshalb bekomme ich seit April 2025 einen niedriger bewerteten Arbeitsplatz. Behalte ich die Zulage?
    **Antwort:** Ja, vorläufig. Sie gebührt in der Höhe weiter, die für Ihren alten Arbeitsplatz gälte, längstens drei Jahre (§ 113e Gehaltsgesetz). Sie endet früher, etwa wenn Sie eine gleich hoch oder höher eingestufte Funktion erhalten oder eine zumutbare Funktion ablehnen. -/
theorem gehg_frage_fortbezug :
    fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 80000 ∧
    fortbezug musterReorganisation keinEreignis false ⟨2025, 4, 1⟩ ⟨2028, 4, 1⟩ 80000 = some 0 := by decide +kernel

open GehG.UebergangOrganisation in
/-- **Frage:** Ich bin Bundesbeamtin und kam bei der Einrichtung der Bildungsdirektionen in Österreich auf einen niedriger bewerteten Arbeitsplatz. Bekomme ich 2027 noch die frühere Funktionszulage?
    **Antwort:** Nein. Diese Ansprüche enden spätestens mit Ablauf des 31. Dezember 2026 (§ 113j Abs 2 Gehaltsgesetz). -/
theorem gehg_frage_bildungsdirektion :
    fortbezug musterReorganisation keinEreignis true ⟨2019, 1, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 0 ∧
    fortbezug musterReorganisation keinEreignis true ⟨2025, 4, 1⟩ ⟨2027, 1, 1⟩ 80000 = some 0 := by decide +kernel

/-! ## Dienstwohnung im Ausland -/

open GehG.UebergangWohnung in
/-- **Frage:** Ich bin Bundesbeamter der Republik Österreich im Auslandsdienst, wohne mit meiner Ehefrau und einem Kind in einer Dienstwohnung im Ausland. Wie viele Quadratmeter zählen für die Vergütung?
    **Antwort:** 93 Quadratmeter: 60 für Sie, 21 für die Ehefrau und 12 für das Kind (§ 112e Abs 3 Gehaltsgesetz). Für eine eingetragene Partnerin oder einen Partner gilt dasselbe. -/
theorem gehg_frage_auslandswohnung_flaeche : wohnnutzflaeche true 1 = 93 := by decide

end AustrianLawLean.Fragen.GehaltBeamteUebergang
