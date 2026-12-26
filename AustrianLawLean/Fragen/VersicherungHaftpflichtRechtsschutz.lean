import AustrianLawLean.VersVG.Geschaedigter
import AustrianLawLean.VersVG.HaftpflichtMeldung
import AustrianLawLean.VersVG.Rechtsschutz

/-!
# Fragen: Haftpflicht- und Rechtsschutzversicherung

Beispielfragen zu `VersVG.Haftpflicht`, `VersVG.HaftpflichtMeldung`, `VersVG.Geschaedigter` und `VersVG.Rechtsschutz` (§§ 149 bis 158p VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungHaftpflichtRechtsschutz

open AustrianLawLean.Grundlagen (Datum)

open VersVG.HaftpflichtMeldung in
/-- **Frage:** Sie haben mit dem Fahrrad jemanden verletzt und haben eine Haftpflichtversicherung. Wann müssen Sie das melden? **Antwort:** Schicken Sie die Meldung binnen einer Woche ab, auch wenn noch niemand Geld verlangt. Verlangt der Verletzte dann etwas, müssen Sie das wieder binnen einer Woche melden. Eine Klage oder ein Strafverfahren gegen Sie melden Sie sofort. Eine verspätete Meldung kostet Sie den Schutz nur, wenn der Vertrag das vorsieht, und nicht bei leichter Fahrlässigkeit. -/
theorem frage_unfall_melden :
    rechtzeitigGemeldet .vorfall ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ false = .ja ∧ rechtzeitigGemeldet .vorfall ⟨2026, 10, 5⟩ ⟨2026, 10, 13⟩ false = .nein ∧
    mussMelden .forderung [.vorfall] = .ja ∧ rechtzeitigGemeldet .verfahren ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ false = .nein ∧ leistungsfreiheitMoeglich false false = false ∧
    VersVG.Obliegenheit.folge { zeitpunkt := .nachVersicherungsfall, verschulden := .leichteFahrlaessigkeit } = .keineLeistungsfreiheit := by decide +kernel

open VersVG.Haftpflicht in
/-- **Frage:** Jemand verlangt von Ihnen Schadenersatz, aber Sie sind nicht schuld. Hilft Ihre Haftpflichtversicherung trotzdem? **Antwort:** Ja, wenn der Vertrag einen solchen Schaden deckt. Sie muss die Forderung abwehren und zahlt die nötigen Kosten dafür, auch einen Prozess. Verlangt sie selbst, dass prozessiert wird, zahlt sie diese Kosten sogar zusätzlich zur Versicherungssumme. Einen Strafverteidiger zahlt sie nach dem Gesetz nur, wenn sie ihn verlangt hat. -/
theorem frage_unberechtigte_forderung :
    schutz true ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 5, 4⟩ true none = .abwehrOderBefreiung ∧ traegtKosten true true .abwehr = true ∧
    zahlt (some 10000000) ⟨10000000, 0, 2000000, 0, 0⟩ = 12000000 ∧ traegtKosten true true (.strafverteidigung false) = false := by decide

open VersVG.Haftpflicht in
/-- **Frage:** Sie haben einen Schaden verursacht und wollen ihn gleich selbst bezahlen oder schriftlich anerkennen. Verlieren Sie dadurch den Schutz der Haftpflichtversicherung? **Antwort:** Durch das Bezahlen nicht, Sie bekommen aber höchstens ersetzt, was Sie wirklich geschuldet haben. Mit dem Anerkenntnis warten Sie besser: Verbietet es der Vertrag, können Sie den Schutz verlieren, wenn Sie grob fahrlässig oder absichtlich dagegen verstoßen. Anders ist es, wenn die Weigerung offenbar unbillig wäre oder der Versicherer den Schutz zu Unrecht abgelehnt hat. Nur zu sagen, dass Sie schuld sind, ist noch kein solches Anerkenntnis. -/
theorem frage_selbst_bezahlen :
    klauselGreift .bezahlt ⟨2026, 5, 4⟩ false false = false ∧ klauselGreift .anerkannt ⟨2026, 5, 4⟩ false false = true ∧ klauselGreift .anerkannt ⟨2026, 5, 4⟩ true false = false ∧
    klauselGreift .anerkannt ⟨2026, 5, 4⟩ false true = false ∧ giltGegenVersicherer false false none 800000 500000 = .fest 500000 ∧ stehtFest .schuldEingestanden = false := by decide

open VersVG.Geschaedigter in
/-- **Frage:** Jemand hat Ihnen einen Schaden zugefügt und ist jetzt insolvent. Er hat eine Haftpflichtversicherung. Bekommen Sie Ihr Geld? **Antwort:** Meist ja, soweit seine Versicherung den Schaden deckt. Was sie zahlen muss, ist für Sie reserviert und nicht für die anderen Gläubiger. Sie können dafür den Insolvenzverwalter klagen. Reicht die Versicherungssumme nicht für alle Geschädigten, bekommen Sie nur Ihren Anteil. -/
theorem frage_schaediger_insolvent :
    zugriff false true false = .absonderung ∧ zahlungWirkt false false .andererGlaeubiger = false ∧ anteil 30000000 60000000 40000000 = 20000000 := by decide

open VersVG.Geschaedigter in
/-- **Frage:** Ein Unternehmer, der eine Haftpflichtversicherung haben muss, hat Sie geschädigt, aber die Prämie nicht bezahlt. Gehen Sie leer aus? **Antwort:** Meist nicht. Der Versicherer haftet Ihnen trotzdem, aber höchstens mit der gesetzlichen Mindestsumme, nur für das versicherte Risiko und nicht, soweit eine andere Haftpflichtversicherung des Unternehmers haftet. Sie bekommen nichts von ihm, wenn der Vertrag beendet war und seit der Meldung an die Behörde mehr als ein Monat vergangen ist. In der Regel müssen Sie zuerst den Unternehmer klagen und die Klage dem Versicherer sofort melden. Bei einem Unfall mit dem Auto gelten eigene Regeln: Dort können Sie den Versicherer direkt klagen. -/
theorem frage_praemie_nicht_bezahlt :
    haftung true true beispiel = .fest 40000000 ∧ haftung true true { beispiel with imRisiko := false } = .fest 0 ∧ haftung true true { beispiel with andere := 90000000 } = .fest 0 ∧
    nochGedeckt true ⟨2026, 10, 5⟩ (some ⟨2026, 10, 12⟩) ⟨2026, 11, 13⟩ = .ausgeschlossen ∧ haftung true false beispiel = .fest 0 ∧
    zugriff false false false = .zuerstTitel ∧ zugriff true false false = .direktklage ∧ nachVerstoss true 0 500000 300000 (.klage false) = some 300000 := by decide

open VersVG.Rechtsschutz in
/-- **Frage:** Sie haben eine Rechtsschutzversicherung und müssen klagen. Dürfen Sie Ihren Anwalt selbst aussuchen? **Antwort:** Ja, für ein Verfahren vor Gericht oder einer Verwaltungsbehörde. Der Vertrag darf Sie auf Anwälte am Ort des Gerichts beschränken; gibt es dort keine vier, dürfen Sie auch einen aus dem Sprengel des Landesgerichts nehmen. Ein Anwalt von auswärts geht trotzdem, wenn er verbindlich erklärt, wie ein ortsansässiger zu verrechnen. Für ein bloßes Anwaltsschreiben haben Sie die freie Wahl nur bei einem Interessenkonflikt des Versicherers. -/
theorem frage_anwalt_aussuchen :
    freieWahl .verfahren false .rechtsanwalt = true ∧ darfAblehnen true 10 false .amOrt = .nein ∧ darfAblehnen true 3 false .imSprengel = .nein ∧
    darfAblehnen true 10 true .auswaerts = .nein ∧ freieWahl .ausserhalb false .rechtsanwalt = false ∧ freieWahl .ausserhalb true .rechtsanwalt = true := by decide

open VersVG.Rechtsschutz in
/-- **Frage:** Sie haben Ihrer Rechtsschutzversicherung einen Fall gemeldet und hören nichts. Was gilt? **Antwort:** Sie muss binnen zwei Wochen zusagen oder mit Begründung ablehnen. In dieser Zeit darf sie höchstens zwei Wochen mehr verlangen oder nötige Unterlagen nachfordern; dann beginnen die zwei Wochen neu. Antwortet sie zu spät, zahlt sie die Kosten, die nach Ablauf der Frist bis zu ihrer Ablehnung entstehen, wenn der Fall zum versicherten Bereich gehört. -/
theorem frage_rechtsschutz_schweigt :
    antwortRechtzeitig ⟨2026, 10, 5⟩ keinSchritt ⟨2026, 10, 19⟩ = .ja ∧ antwortRechtzeitig ⟨2026, 10, 5⟩ keinSchritt ⟨2026, 10, 20⟩ = .nein ∧
    antwortRechtzeitig ⟨2026, 10, 5⟩ ⟨some ⟨⟨2026, 10, 19⟩, 14⟩, none⟩ ⟨2026, 11, 2⟩ = .ja ∧
    antwortRechtzeitig ⟨2026, 10, 5⟩ ⟨none, some ⟨⟨2026, 10, 12⟩, true, some ⟨2026, 10, 12⟩⟩⟩ ⟨2026, 10, 27⟩ = .ja ∧
    zahltWegenVerspaetung true ⟨2026, 10, 19⟩ (some ⟨2026, 11, 10⟩) ⟨2026, 11, 2⟩ = true ∧ zahltWegenVerspaetung false ⟨2026, 10, 19⟩ none ⟨2026, 11, 2⟩ = false := by decide +kernel

open VersVG.Rechtsschutz in
/-- **Frage:** Ihre Rechtsschutzversicherung will nicht zahlen, weil Ihre Klage aussichtslos sei. Müssen Sie das hinnehmen? **Antwort:** Nicht ohne Weiteres. Sie können ein Verfahren mit Sachverständigen verlangen; der Vertrag muss es vorsehen, und der Versicherer muss Sie in Textform, etwa per E-Mail, darauf hinweisen. Fehlt das Verfahren im Vertrag, kann er sich nicht auf die schlechten Aussichten berufen. Fehlt nur der Hinweis, gilt dasselbe, außer ein Anwalt vertritt Sie schon. Sie können auch gleich auf Deckung klagen. -/
theorem frage_aussichtslos :
    bedarfAnerkannt ⟨2020, 1, 1⟩ .vorgehen true none false = .ja ∧ bedarfAnerkannt ⟨2020, 1, 1⟩ .vorgehen false none true = .ja ∧ bedarfAnerkannt ⟨2020, 1, 1⟩ .vorgehen true none true = .nein ∧
    bedarfAnerkannt ⟨2020, 1, 1⟩ .vorgehen true (some (.text true)) false = .nein := by decide

end AustrianLawLean.Fragen.VersicherungHaftpflichtRechtsschutz
