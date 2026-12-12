import AustrianLawLean.TEG.Verschollenheit
import AustrianLawLean.TEG.Todeszeitpunkt
import AustrianLawLean.EheG.Wiederverheiratung

/-!
# Fragen: Todeserklärung

Beispielfragen an die Module `TEG/Verschollenheit.lean`, `TEG/Todeszeitpunkt.lean` und `EheG/Wiederverheiratung.lean`.
Die Antworten gelten im Modell (siehe Dateikopf der Module, besonders die Lesarten der Fristrechnung). Neben der Frist
verlangt jede Todeserklärung, dass der Mensch verschollen ist (ernstliche Zweifel an seinem Fortleben, § 1 Abs 1 TEG);
das entscheidet das Gericht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Todeserklaerung

/-! ## Todeserklärung und Verschollenheit -/

open TEG.Verschollenheit in
/-- **Frage:** Mein Vater, geboren am 1. Juli 1966, ist im Sommer 2015 spurlos verschwunden; seither gibt es keine
    Nachricht von ihm. Ist die Frist für eine Todeserklärung im Jahr 2026 abgelaufen? **Antwort:** Ja. Nach § 3 Abs 1
    TEG müssen seit dem Ende des Jahres der letzten Nachricht (2015) zehn Jahre verstrichen sein, das ist mit Ablauf
    des 31. Dezember 2025 der Fall; am 31. Dezember 2025 war die Frist noch nicht abgelaufen. Ob er verschollen ist,
    also ernstliche Zweifel an seinem Fortleben bestehen, entscheidet das Gericht. -/
theorem frage_vater_seit_2015 :
    frist3 ⟨1966, 7, 1⟩ 2015 ⟨2026, 1, 1⟩ = true ∧ frist3 ⟨1966, 7, 1⟩ 2015 ⟨2025, 12, 31⟩ = false := by
  decide

open TEG.Verschollenheit in
/-- **Frage:** Meine Großmutter, geboren am 1. März 1940, ist seit 2018 verschwunden. Muss man zehn Jahre warten, bis
    die Frist für die Todeserklärung abgelaufen ist? **Antwort:** Nein. Wer zur Zeit der Todeserklärung das 80.
    Lebensjahr vollendet hätte, kann schon nach fünf Jahren seit dem Ende des Jahres der letzten Nachricht für tot
    erklärt werden (§ 3 Abs 1 TEG): ab dem 1. Jänner 2024 statt ab dem 1. Jänner 2029. -/
theorem frage_grossmutter :
    frist3 ⟨1940, 3, 1⟩ 2018 ⟨2024, 1, 1⟩ = true ∧ frist3 ⟨1940, 3, 1⟩ 2018 ⟨2023, 12, 31⟩ = false := by
  decide

open TEG.Verschollenheit in
/-- **Frage:** Ein Kind, geboren am 1. September 2010, ist 2012 verschwunden. Kann es im Jahr 2023, nach zehn Jahren,
    nach der allgemeinen Regel für tot erklärt werden? **Antwort:** Nein. Nach § 3 Abs 2 TEG darf niemand nach § 3 Abs 1
    vor dem Ende des Jahres für tot erklärt werden, in dem er das 25. Lebensjahr vollendet hätte; das ist Ende 2035.
    Die Frist ist erst ab dem 1. Jänner 2036 abgelaufen. -/
theorem frage_kind_2012 :
    frist3 ⟨2010, 9, 1⟩ 2012 ⟨2023, 1, 1⟩ = false ∧ frist3 ⟨2010, 9, 1⟩ 2012 ⟨2035, 12, 31⟩ = false ∧
    frist3 ⟨2010, 9, 1⟩ 2012 ⟨2036, 1, 1⟩ = true := by
  decide

open TEG.Verschollenheit in
/-- **Frage:** Ein Kleinflugzeug ist am 5. April 2026 über dem Meer abgestürzt, ein Passagier bleibt verschollen. Ist die
    Frist für seine Todeserklärung im Juli 2026 abgelaufen? **Antwort:** Ja, ab dem 6. Juli 2026. Nach § 6 TEG genügen
    drei Monate seit der Zerstörung des Luftfahrzeugs; das Modell rechnet die Frist bis zum 5. Juli 2026 (Lesart nach
    § 902 Abs 2 ABGB), am 5. Juli ist sie noch nicht abgelaufen. -/
theorem frage_flugzeug :
    frist6 ⟨some ⟨2026, 4, 5⟩, ⟨2026, 4, 4⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 6⟩ = true ∧
    frist6 ⟨some ⟨2026, 4, 5⟩, ⟨2026, 4, 4⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 5⟩ = false := by
  decide

open TEG.Todeszeitpunkt in
/-- **Frage:** Ein Ehepaar kommt bei einem Lawinenunglück ums Leben; es lässt sich nicht beweisen, wer von beiden zuerst
    gestorben ist. Erbt einer vom anderen? **Antwort:** Nein. Nach § 11 TEG wird vermutet, dass beide gleichzeitig
    gestorben sind, und nach dem OGH (RS0037876) können Ehegatten, von denen das vermutet wird, einander nicht beerbt
    haben. Steht dagegen fest, dass einer am Vortag des anderen starb, hat der andere ihn überlebt und kann ihn beerben,
    wenn er zum Erben berufen ist. -/
theorem frage_lawine :
    ueberlebt (reihenfolge none none none) = false ∧ ueberlebt (tausche (reihenfolge none none none)) = false ∧
    ueberlebt (reihenfolge (some ⟨2026, 2, 15⟩) (some ⟨2026, 2, 14⟩) none) = true := by
  decide

open EheG.Wiederverheiratung in
/-- **Frage:** Mein Mann wurde für tot erklärt, ich habe wieder geheiratet. Nun taucht er wieder auf, und das Gericht
    hebt die Todeserklärung auf. Ist meine neue Ehe nichtig? **Antwort:** Nein, nicht deshalb, solange nicht beide
    Ehegatten der neuen Ehe bei der Eheschließung wussten, dass er lebt (§ 43 Abs 1 EheG). Die frühere Ehe bleibt
    aufgelöst (§ 43 Abs 2). Wusste ich es nicht, kann ich die Aufhebung der neuen Ehe begehren (§ 44 Abs 1). Solange die
    Todeserklärung nicht aufgehoben ist, liefert das Modell für die frühere Ehe „offen“ (`fruehereEheAufgeloest` mit
    `false`; Rechtssatz RS0056367, siehe `EheG/Wiederverheiratung.lean`). -/
theorem frage_wiederverheiratung :
    neueEhe ⟨.todeserklaerung, true, false, false⟩ = .nichtNichtigDeshalb ∧
    fruehereEheAufgeloest ⟨.todeserklaerung, true, false, false⟩ true = .ja ∧
    aufhebungBegehrbar ⟨.todeserklaerung, true, false, false⟩ = true ∧
    fruehereEheAufgeloest ⟨.todeserklaerung, true, false, false⟩ false = .offen := by
  decide

end AustrianLawLean.Fragen.Todeserklaerung
