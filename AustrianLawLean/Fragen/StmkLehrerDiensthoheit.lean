import AustrianLawLean.StLLDAG.Verordnung
import AustrianLawLean.StMuLG.Besoldung

/-!
# Fragen: Steirische Landeslehrer und Musiklehrer (Geltung, Lehrverpflichtung, Schulleitung)

Beispielfragen an die Module `StLLDAG` (Gesetz und Verordnung) und `StMuLG` (Musiklehrergesetz). Die Antworten gelten im Modell
nach der Fassung vom 2. Jänner 2027; Geltungsbeginn und offene Punkte stehen in den Köpfen der Module.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkLehrerDiensthoheit

open StLLDAG StLLDAG.Verordnung StMuLG

/-- **Frage:** Eine Gemeinde in der Steiermark hat mich 2026 als Musiklehrerin aufgenommen. Gilt für mich das alte Steiermärkische Musiklehrergesetz von 1991?
    **Antwort:** Nein. Nach § 1 des Steiermärkischen Musiklehrergesetzes (20000210) gilt es nur für Personen, die bis zum 31. Juli 2014 von einer Gemeinde
    aufgenommen wurden und keine Erklärung nach § 14 des Musiklehrergesetzes 2014 abgegeben haben. Für spätere Aufnahmen gibt es das Musiklehrergesetz 2014. -/
theorem frage_musik_geltung :
    geltungsbereichFestgestellt ⟨true, false, false⟩ = false ∧
    geltungsbereichFestgestellt ⟨true, true, false⟩ = true := by
  decide

/-- **Frage:** Ich leite in der Steiermark eine einzige Musikschule mit 320 Gesamtwochenstunden. Die Gemeinde hat mich vor dem 31. Juli 2014 aufgenommen, und ich habe keine Erklärung nach dem Musiklehrergesetz 2014 abgegeben. Muss ich 12 Wochenstunden unterrichten?
    **Antwort:** Ja. Nach § 8 Abs 7 des Steiermärkischen Musiklehrergesetzes (20000210) beträgt die Lehrverpflichtung der Leitung
    18 Wochenstunden bis 150 Gesamtwochenstunden der Musikschule und 12 ab 151; der eigene Unterricht der Leitung zählt dafür nicht.
    Für eine gemeinsame Leitung mehrerer Musikschulen gilt nach § 8a Abs 3 eine Ausnahme (bis zu fünf Wochenstunden), die hier nicht modelliert ist. -/
theorem frage_musik_leitung :
    geltungsbereichFestgestellt musterPerson = true ∧ leiterLehrverpflichtung 320 = 12 ∧ leiterLehrverpflichtung 150 = 18 := by
  decide

/-- **Frage:** Kann ich in der Steiermark bei der Bewerbung um die Leitung einer land- und forstwirtschaftlichen Schule mehr als 1.000 Punkte erreichen?
    **Antwort:** Nein. Nach § 1 Abs 1 (20000194) sind höchstens 1.000 Punkte erreichbar: Die Höchstpunkte der drei Gruppen (450, 400 und 150)
    ergeben genau das. -/
theorem frage_schulleitung_hoechstens_1000 (b : Bewertung) (h1 : b.z1 ≤ 450) (h2 : b.z2 ≤ 400) (h3 : b.z3 ≤ 150) :
    b.gesamt ≤ 1000 ∧ hoechstBewertung.gesamt = 1000 :=
  ⟨gesamt_hoechstens_1000 b h1 h2 h3, hoechstBewertung_gesamt⟩

/-- **Frage:** Ich bewerbe mich in der Steiermark um die Leitung einer land- und forstwirtschaftlichen Schule und liege beim Vorrückungsstichtag erst an zehnter Stelle. Bekomme ich dafür Punkte?
    **Antwort:** Nein. Nach § 2 der Verordnung (20000558) bekommt die Person mit dem frühesten Vorrückungsstichtag 50 Punkte, die nächste 40, jede weitere
    10 weniger, ohne Punkteabzüge; ab der sechsten Stelle sind es daher 0. -/
theorem frage_vorrueckung_zehnter_rang : vorrueckungPunkte 10 = some 0 :=
  vorrueckung_endet_bei_null 10 (by decide)

end AustrianLawLean.Fragen.StmkLehrerDiensthoheit
