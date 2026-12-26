import AustrianLawLean.VersVG.Schiff
import AustrianLawLean.VersVG.Tier

/-!
# Fragen: Versicherte Tiere und verschickte Ware

Beispielfragen zu `VersVG.Tier`, `VersVG.Transport` und `VersVG.Schiff` (§§ 116 bis 148 VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungTierTransport

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Tier in
/-- **Frage:** Ihr versichertes Pferd ist schwer krank. Müssen Sie den Tierarzt holen, und wer zahlt ihn? **Antwort:** Ja, sofort, und auch den Versicherer müssen Sie gleich verständigen. Die erste Untersuchung zahlen Sie und der Versicherer nach dem Gesetz je zur Hälfte, die weitere Behandlung zahlen Sie, wenn der Vertrag nichts anderes sagt. Holen Sie grob fahrlässig niemanden und stirbt das Pferd deshalb, bekommen Sie nichts. -/
theorem frage_pferd_krank :
    hilfeGeholt true .niemand = false ∧ mussMelden true false true = true ∧ anteilVersicherer 12000 .ersteBeiKrankheit = 6000 ∧
    anteilVersicherer 12000 .behandlung = 0 ∧ freiNach125 (schwerVernachlaessigt false true .niemand) .kunde .groberFahrlaessigkeit false = .ja := by decide

open VersVG.Tier in
/-- **Frage:** Ihre versicherte Kuh hat sich so schwer verletzt, dass sie getötet werden muss. Dürfen Sie das ohne den Versicherer entscheiden? **Antwort:** Nur wenn Sie nicht auf seine Antwort warten können. Lassen Sie sich vom Tierarzt vor der Tötung beides bestätigen: dass sie notwendig ist und dass sie nicht warten kann. Dann muss der Versicherer es gelten lassen. Hätten Sie warten können und haben Sie weder Gutachten noch Einwilligung, bekommen Sie nichts. -/
theorem frage_kuh_nottoetung :
    nottoetungGedeckt false true false .keines = true ∧ nottoetungGedeckt false true true .tierarzt = true ∧
    nottoetungGedeckt false true true .keines = false ∧ nottoetungGedeckt true true true .keines = true := by decide

open VersVG.Tier in
/-- **Frage:** Sie verkaufen Ihr versichertes Pferd. Ist es beim Käufer weiter versichert? **Antwort:** Nein, der Vertrag endet für dieses Pferd, außer es geht als Teil Ihres Hofes mit dem Hof über. Sie zahlen trotzdem die Prämie für die laufende Versicherungsperiode. Stirbt es bis zu deren Ende oder binnen zwei Wochen nach dem Verkauf an einem Mangel, für den Sie nach dem Gesetz einstehen müssen, zahlt Ihr Versicherer, was Sie dem Käufer deshalb schulden, höchstens die Versicherungssumme. -/
theorem frage_pferd_verkauft :
    vertragEndet .kauf false = .ja ∧ vertragEndet .kauf true = .nein ∧ praemieGeschuldet ⟨2026, 5, 4⟩ ⟨2026, 1, 1⟩ = true ∧
    nachVerkauf ⟨2026, 5, 4⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 1⟩ true 500000 800000 = some 500000 ∧
    nachVerkauf ⟨2026, 12, 28⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 11⟩ true 500000 800000 = some 500000 ∧
    nachVerkauf ⟨2026, 5, 4⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 20⟩ true 500000 800000 = some 0 := by decide

open VersVG.Transport in
/-- **Frage:** Ihre versicherte Ware kommt kaputt an, weil sie schlecht verpackt war. Zahlt die Transportversicherung? **Antwort:** Nach dem Gesetz nein. Schäden durch schlechte Verpackung und Verderb sind ausgenommen, außer soweit ein versicherter Unfall die Reise ungewöhnlich verzögert hat. Beweisen muss den Ausschluss nach dem Gesetz der Versicherer; Vertragsbedingungen können ihm das erleichtern. Sie müssen nur zeigen, dass der Schaden während der Reise entstand. -/
theorem frage_schlecht_verpackt :
    haftung false { beispiel with ursache := .verpackung } = 0 ∧ haftung false { beispiel with ursache := .verpackung, durchVerzoegerung := 200000 } = 200000 ∧
    kundeBeweist .ausschluss = false ∧ kundeBeweist .zeitraum = true := by decide

open VersVG.Transport in
/-- **Frage:** Ihre Ware war beim Absenden 10.000 Euro wert. Am Ziel wäre sie 15.000 Euro wert, kommt aber beschädigt an und bringt nur 5.000. Wie viel zahlt die Transportversicherung? **Antwort:** Nach dem Gesetz rund 6.667 Euro. Am Ziel sind zwei Drittel des Werts verloren, und diesen Anteil bekommen Sie vom Wert beim Absenden. Ist nur die Hälfte versichert, bekommen Sie auch nur die Hälfte. -/
theorem frage_ware_beschaedigt :
    entschaedigung 1000000 1000000 1500000 500000 = some 666666 ∧ entschaedigung 500000 1000000 1500000 500000 = some 333333 := by decide

open VersVG.Transport in
/-- **Frage:** Sie sind mit Ihrer Transportversicherung nach einem Schaden unzufrieden. Können Sie deswegen kündigen? **Antwort:** Nach dem Gesetz nicht. Bei der Feuer- und der Hagelversicherung geht das, bei der Transportversicherung hat der Oberste Gerichtshof es 2014 abgelehnt. Schauen Sie im Vertrag nach, ob er Ihnen ein solches Recht gibt. -/
theorem frage_transportversicherung_kuendigen : darfKuendigen .schaden = some false := by decide

open VersVG.Schiff in
/-- **Frage:** Sie stoßen mit Ihrem versicherten Schiff auf der Donau durch eine kleine Unachtsamkeit am Steuer mit einem anderen zusammen. Zahlt Ihre Schiffsversicherung? **Antwort:** Nach dem Gesetz ja, bis zur Versicherungssumme, und zwar auch, was Sie dem anderen ersetzen müssen. Bei grober Fahrlässigkeit zahlt sie nichts, ebenso wenn der Unfall daher kommt, dass Ihr Schiff beim Losfahren nicht fahrtüchtig, schlecht ausgerüstet oder zu schwach besetzt war, oder nur von Abnützung und Alter. Ist das Schiff zu niedrig versichert, gibt es weniger. -/
theorem frage_schiff_zusammenstoss :
    haftung 10000000 zusammenstoss = 5000000 ∧ haftung 10000000 { zusammenstoss with verschulden := .groberFahrlaessigkeit } = 0 ∧
    haftung 10000000 { zusammenstoss with untauglichLosgefahren := true } = 0 ∧ haftung 10000000 { zusammenstoss with nurAbnuetzung := true } = 0 := by decide

end AustrianLawLean.Fragen.VersicherungTierTransport
