import AustrianLawLean.SbgLVBG.Urlaub
import AustrianLawLean.SbgLVBG.Dienstverhinderung
import AustrianLawLean.SbgLVBG.Abfertigung
import AustrianLawLean.SbgLVBG.Freistellung

/-!
# Fragen: Vertragsbedienstete des Landes Salzburg (Urlaub, Krankenstand, Abfertigung, Pflegefreistellung)

Beispielfragen an die Module unter `SbgLVBG`. Die Antworten gelten im Modell, mit den genannten Annahmen und für die am
26. Dezember 2026 gelesene Fassung; ab dem 1. Juli 2027 entfallen diese Bestimmungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgLandesbedienstete

open AustrianLawLean.SbgLVBG.Urlaub in
/-- **Frage:** Sie sind seit 2016 im Vertragsdienst des Landes Salzburg, Vollzeit, und werden am 10. August 2026 43 Jahre alt.
Haben Sie 2026 in Salzburg schon 240 Stunden Urlaub?
**Antwort:** Nein. In Salzburg sind es 2026 bei einem Geburtstag nach dem 30. Juni 220 Stunden. -/
theorem frage_sbg_urlaub_43 : grundausmass 2026 ⟨1983, 8, 10⟩ ⟨2016, 1, 1⟩ = some 440 := by decide

open AustrianLawLean.SbgLVBG.Urlaub in
/-- **Frage:** Sie haben im Vertragsdienst des Landes Salzburg Urlaub aus 2024 nicht verbraucht. Sie waren weder in Karenz noch
verhindert, und der Dienstgeber hat Sie zum Verbrauch aufgefordert und auf den Verfall hingewiesen. Ist der Urlaub am
2. Jänner 2026 verfallen?
**Antwort:** Ja. In Salzburg verfällt er, wenn Sie ihn nicht bis Ende des Folgejahres verbrauchen. Ein Jahr mehr gibt es, wenn
dienstliche Gründe oder eine ärztlich bescheinigte Krankheit den Verbrauch unmöglich machten. -/
theorem frage_urlaub_verfall : verfallen 2024 0 .nein true .ja ⟨2026, 1, 2⟩ = some .ja := by decide +kernel

open AustrianLawLean.SbgLVBG.Urlaub in
/-- **Frage:** Sie werden im März 2025 im Salzburger Landesdienst aus eigenem Verschulden entlassen und haben 40 Stunden Urlaub,
der nicht verfallen ist. Bekommen Sie dafür eine Urlaubsentschädigung?
**Antwort:** Ja. In Salzburg bleibt Ihnen die Entschädigung, auch wenn Sie den Anspruch auf den Urlaub selbst verlieren. -/
theorem frage_entschaedigung_entlassung :
    gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .verschuldeteEntlassung 80 .nein = some .ja := by decide

open AustrianLawLean.SbgLVBG.Dienstverhinderung in
/-- **Frage:** Sie sind seit sechs Jahren im Vertragsdienst des Landes Salzburg, hatten noch keinen Krankenstand und sind ohne
eigenes Verschulden den 60. Tag krank. Bekommen Sie noch den vollen Bezug?
**Antwort:** Ja. In Salzburg läuft der volle Bezug ab fünf Dienstjahren bis zu 91 Kalendertage. Danach gibt es für die gleiche
Zeit die Hälfte. -/
theorem frage_krank_voll : bezugAmTag .keine 72 60 = .voll := by decide

open AustrianLawLean.SbgLVBG.Dienstverhinderung in
/-- **Frage:** Sie beginnen am 1. März 2025 im Salzburger Landesdienst und werden am 10. März ohne eigenes Verschulden krank.
Müssen Sie erst 14 Tage im Dienst gewesen sein, damit das Land weiterzahlt?
**Antwort:** Nein, bei einem Beginn ab 2016 gilt das Salzburger Landesbediensteten-Gehaltsgesetz, das keine Wartezeit kennt. Die
14 Tage stehen nur im älteren Recht für früher begründete Dienstverhältnisse. -/
theorem frage_krank_wartezeit :
    stufe ⟨2025, 3, 10⟩ ⟨2025, 3, 1⟩ none false .nein .keine 0 1 = some (some .voll) := by decide +kernel

open AustrianLawLean.SbgLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis zum Land Salzburg begann 1998. Sie kündigen 2025 selbst, ohne einen der gesetzlichen
Ausnahmegründe. Bekommen Sie in Salzburg eine Abfertigung?
**Antwort:** Nein. Bei eigener Kündigung entfällt sie in Salzburg. Ausnahmen gibt es etwa nach der Geburt eines Kindes oder bei
bestimmten Pensionen. -/
theorem frage_selbstkuendigung :
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ (.eigeneKuendigung .nein false) 329 = some .keiner := by decide

open AustrianLawLean.SbgLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis zum Land Salzburg begann 2005 und wird 2025 vom Land gekündigt. Bekommen Sie die Abfertigung
nach der Staffel für Salzburger Vertragsbedienstete?
**Antwort:** Nein. Bei Dienstbeginn ab 2003 gilt in Salzburg die betriebliche Mitarbeitervorsorge. -/
theorem frage_neue_abfertigung :
    anspruch ⟨2005, 1, 1⟩ ⟨2025, 6, 30⟩ .dienstgeberKuendigung 246 = some .mitarbeitervorsorge := by decide

open AustrianLawLean.SbgLVBG.Freistellung in
/-- **Frage:** Sie arbeiten Vollzeit im Salzburger Landesdienst und haben 2025 die erste Woche Pflegefreistellung verbraucht. Ihr
12-jähriges Kind, das bei Ihnen wohnt, ist wieder krank. Haben Sie noch eine Woche?
**Antwort:** Ja. In Salzburg haben Sie bis zu eine weitere Woche im Kalenderjahr. -/
theorem frage_sbg_zweite_woche : pflegeRest ⟨2025, 3, 1⟩ 40 80 true 12 false = some 80 := by decide

open AustrianLawLean.SbgLVBG.Freistellung in
/-- **Frage:** Ihnen steht Geld für eine Leistung zu, die Sie am 1. März 2023 im Salzburger Landesdienst erbracht haben. Sie
fordern es erst am 2. März 2026. Ist der Anspruch verjährt?
**Antwort:** Offen. Die drei Jahre enden an einem Sonntag. Ob sich das Ende in Salzburg auf den Montag verschiebt, ist nicht
geklärt. -/
theorem frage_verjaehrung_sonntag :
    rechtzeitigGeltend ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ false = some .offen := by decide +kernel

end AustrianLawLean.Fragen.SbgLandesbedienstete
