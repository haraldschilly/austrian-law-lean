import AustrianLawLean.KrntLSchG.Berufsschulpflicht
import AustrianLawLean.KrntLSchG.Fachschule
import AustrianLawLean.OoeLFSchG.Berufsschulpflicht
import AustrianLawLean.OoeLFSchG.Fachschule

/-!
# Fragen: Landwirtschaftliche Berufs- und Fachschulen in Kärnten und Oberösterreich

Beispielfragen an die Module `KrntLSchG` und `OoeLFSchG`. Die Tatsachen sind in den Fragen genannt; die Annahmen stehen in den Dateiköpfen.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zu landwirtschaftlichen Berufs- und Fachschulen in Kärnten und Oberösterreich (Schulpflicht, Schulweg, Aufnahme, Attest) | `frage_krnt_18`, `frage_krnt_schulweg`, `frage_ooe_vorher_erfuellt`, `frage_ooe_zeugnis`

namespace AustrianLawLean.Fragen.LandwirtschaftsschulenKrntOoe

open AustrianLawLean.KrntLSchG.Berufsschulpflicht
open AustrianLawLean.Grundlagen.Wertung
namespace Ooe
export AustrianLawLean.OoeLFSchG.Berufsschulpflicht (pflicht musterLehrling zeugnisVerlangbar)
end Ooe

/-! ## Kärnten -/

/-- **Frage:** Ich mache in Kärnten eine Lehre in der Landwirtschaft, habe die Berufsschulpflicht noch nicht erfüllt (weder in einer
    früheren Lehre noch durch eine Fachschule) und werde am 10. Mai 2027 18 Jahre alt. Muss ich danach noch in die Berufsschule?
    **Antwort:** Ja. Seit 23. Dezember 2026 dauert die Berufsschulpflicht in Kärnten die ganze Lehrzeit, soweit sie nicht schon erfüllt ist;
    eine Altersgrenze gibt es nicht mehr (§ 21 K-LSchG in der Fassung LGBl. Nr. 94/2026). -/
theorem frage_krnt_18 : pflichtAm ⟨2027, 5, 11⟩ musterLehrling = some .besteht := by decide

/-- **Frage:** Ich mache in Kärnten eine Lehre in der Landwirtschaft und brauche mit dem Bus 95 Minuten zur Berufsschule. Im
    Schülerheim ist kein Platz frei. Muss man mich wegen des Schulweges befreien?
    **Antwort:** Voraussichtlich nein, nicht wegen des Weges. Das Gesetz nennt bis zu zwei Stunden als zumutbar, wenn es um die Zuweisung zu
    einer Schule geht (§ 23 Abs 4 K-LSchG). Bei der Befreiung (§ 25 Abs 2) steht keine Zahl; hier wird derselbe Maßstab angenommen. Andere Gründe, die in Ihrer Person liegen, können trotzdem zu einer Befreiung führen. -/
theorem frage_krnt_schulweg :
    befreiung ⟨true, true, .nein, Wertung.nicht (schulwegZumutbar (some 95)), true, .nein⟩ = .nichtErfuellt := by decide

/-- **Frage:** Ich habe mich in Kärnten an einer landwirtschaftlichen Fachschule beworben und mein ärztliches Zeugnis ist fünf Wochen alt.
    Reicht es?
    **Antwort:** Nein. Das Zeugnis darf nicht älter als vier Wochen sein (§ 31 Abs 5 K-LSchG). -/
theorem frage_krnt_attest :
    AustrianLawLean.KrntLSchG.Fachschule.voraussetzungenNach31 .mitBerufsschulpflicht
      { AustrianLawLean.KrntLSchG.Fachschule.musterBewerber with zeugnisAlterTage := 35 } = .nein := by decide

/-! ## Oberösterreich -/

/-- **Frage:** Ich mache in Oberösterreich eine Lehre in der Land- und Forstwirtschaft und habe die Berufsschulpflicht schon vor
    Lehrbeginn erfüllt. Muss ich während der Lehre noch in die Berufsschule?
    **Antwort:** Nein. Wer die Pflicht vor Beginn der Lehre erfüllt hat, muss die Berufsschule nicht mehr besuchen (§ 5 Abs 1 Oö. LFSchG). -/
theorem frage_ooe_vorher_erfuellt :
    Ooe.pflicht { Ooe.musterLehrling with vorherErfuellt := true } = .erfuelltVorLehrzeit := rfl

/-- **Frage:** Ich gehe in Oberösterreich in eine landwirtschaftliche Berufsschule und bin seit vier Tagen krank. Darf der Schulleiter
    ein ärztliches Attest verlangen?
    **Antwort:** Ja. Bei einer Erkrankung von mehr als drei Tagen darf er ein Zeugnis verlangen (§ 8 Abs 2 Oö. LFSchG). -/
theorem frage_ooe_zeugnis : Ooe.zeugnisVerlangbar 4 = .ja := rfl

/-- **Frage:** Ich bin berufsschulpflichtig, spreche gut Deutsch und will in Oberösterreich an einer öffentlichen landwirtschaftlichen Fachschule nur
    als außerordentlicher Schüler dabei sein. Geht das?
    **Antwort:** Nein. Berufsschulpflichtige werden nur dann außerordentlich aufgenommen, wenn die ordentliche Aufnahme an mangelnden
    Deutschkenntnissen scheitert (§ 26 Oö. LFSchG). -/
theorem frage_ooe_ausserordentlich :
    AustrianLawLean.OoeLFSchG.Fachschule.ausserordentlich .ja .ja true false = .nein := rfl

end AustrianLawLean.Fragen.LandwirtschaftsschulenKrntOoe
