import AustrianLawLean.GehG.MilitaerGehalt
import AustrianLawLean.GehG.MilitaerZulagen
import AustrianLawLean.GehG.MilitaerAenderung
import AustrianLawLean.GehG.PostBeamte
import AustrianLawLean.GehG.KrankenpflegeGehalt

/-!
# Fragen: Gehalt im Militär, bei der Post und im Krankenpflegedienst des Bundes

Beispielfragen an die Module zu den §§ 85 bis 112 des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete und nicht Landes- oder
Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteMilitaer

/-! ## Militär -/

open GehG.MilitaerGehalt in
/-- **Frage:** Ich bin Militärperson auf Zeit in Österreich, mein befristetes Dienstverhältnis läuft nach sechs Jahren ab. Bekomme ich eine Abfertigung?
    **Antwort:** Ja, drei Monatsbezüge, wenn Sie zu diesem Zeitpunkt in keinem weiteren Dienstverhältnis zu einer Gebietskörperschaft stehen (§ 90 Gehaltsgesetz). Nehmen Sie binnen 36 Monaten nach dem Ausscheiden keine Berufsförderung in Anspruch und stehen Sie in keinem Dienstverhältnis zu einer Gebietskörperschaft, wird es das Doppelte. Werden Sie binnen sechs Monaten als Beamtin oder Beamter aufgenommen, müssen Sie die Abfertigung zurückzahlen. -/
theorem gehg_frage_abfertigung_zeitsoldat :
    abfertigung true false .ablauf 6 300000 none = some 900000 ∧ abfertigung true false .ablauf 6 300000 (some (false, false)) = some 1800000 ∧
    abfertigung true true .ablauf 6 300000 none = some 0 ∧ rueckzuerstatten ⟨2027, 3, 31⟩ ⟨2027, 9, 30⟩ = .ja := by
  decide +kernel

open GehG.MilitaerAenderung in
/-- **Frage:** Ich bin Berufsoffizier der Verwendungsgruppe M BO 1 in Österreich. Mein Posten wird umorganisiert und ich bekomme einen schlechter bewerteten, ohne dass ich zugestimmt habe. Verliere ich meine Funktionszulage?
    **Antwort:** Nicht ganz. Hatten Sie mindestens Funktionsgruppe 2, bleibt Ihnen mindestens die Zulage dieser Gruppe (§ 93 Gehaltsgesetz). Dazu kommt höchstens drei Jahre lang eine Ergänzungszulage von 90, dann 75, dann 50 Prozent des Unterschieds zwischen alter und neuer Zulage (§ 94). Waren mit der alten Zulage alle Mehrleistungen abgegolten und sind sie es jetzt nicht mehr, zählt dabei nur ein Teil von ihr. Die Ergänzungszulage kann auch früher enden, etwa wenn Sie sich trotz Aufforderung nicht auf einen passenden Posten bewerben. -/
theorem gehg_frage_organisationsaenderung :
    gewahrteGruppe .mbo1 4 (some 1) false false (vertretenNach93 .organisationsaenderung) = some 2 ∧
    ergaenzungszulage94 .nein musterAusschluss false 0 100000 20000 = some 72000 ∧ ergaenzungszulage94 .nein musterAusschluss false 24 100000 20000 = some 40000 ∧
    ergaenzungszulage94 .nein musterAusschluss false 36 100000 20000 = some 0 := by
  decide

open GehG.MilitaerZulagen in
/-- **Frage:** Ich bin Militärperson in Österreich und vertrete zwei Wochen lang jemanden auf einem höher bewerteten Posten. Bekomme ich dafür eine Abgeltung?
    **Antwort:** Nein. Die Funktions- und die Verwendungsabgeltung brauchen mindestens 29 aufeinanderfolgende Kalendertage (§§ 95 und 96 Gehaltsgesetz). Mehrere unmittelbar aufeinanderfolgende Vertretungen auf wechselnden Posten zählen dafür zusammen. -/
theorem gehg_frage_vertretung_kurz :
    abgeltungHalbe { musterFunktionsfall with bis := ⟨2027, 1, 14⟩ } = some 0 ∧ durchgehendeMindestdauer [14, 15] = true ∧ durchgehendeMindestdauer [14] = false := by
  decide +kernel

/-! ## Post -/

open GehG.PostBeamte in
/-- **Frage:** Ich bin Beamtin bei der Österreichischen Post, Verwendungsgruppe PT 5, und seit sechs Jahren in der höchsten Gehaltsstufe. Was bekomme ich zusätzlich?
    **Antwort:** Die große außerordentliche Vorrückung von 147 Euro und die kleine Dienstalterszulage von 111 Euro im Monat (§ 104 Gehaltsgesetz). Nach weiteren zwei Jahren in dieser Stufe steigt die Dienstalterszulage auf 222 Euro. Für Leitungsfunktionen nach § 103 Abs 5 gilt das nicht. -/
theorem gehg_frage_post_daz :
    avo .post 5 72 false = some 14700 ∧ daz .post 5 72 false = some 11100 ∧ daz .post 5 96 false = some 22200 ∧ daz .post 5 96 true = some 0 := by
  decide

open GehG.PostBeamte in
/-- **Frage:** Ich bin Beamter bei der Post in Österreich und dauernd mit einer Verwendung betraut, die eine Dienstzulage bringt. Wie hoch ist sie?
    **Antwort:** Das ist offen: das Gesetz enthält zwar Beträge, sie werden aber nach dem Poststrukturgesetz durch Verordnung angepasst. Für die Post gilt seit 15. September 2026 die Post-Bezügeverordnung 2026. Den Betrag finden Sie dort; ohne ihn rechnet das Modell nichts. -/
theorem gehg_frage_post_dienstzulage :
    dienstzulage true true false false none = none := by
  decide

/-! ## Krankenpflege -/

open GehG.KrankenpflegeGehalt in
/-- **Frage:** Ich bin Bundesbeamtin im Krankenpflegedienst in Österreich, Verwendungsgruppe K 1, seit 20 Monaten in Gehaltsstufe 4, und arbeite halbtags. Wie hoch ist meine Belastungsvergütung?
    **Antwort:** 131,50 Euro im Monat. Voll wären es 263 Euro, ab dem 19. Monat der Stufe 4, und bei Teilzeit nach dem BDG, dem Mutterschutz- oder dem Väter-Karenzgesetz gebührt der Anteil (§ 112 Gehaltsgesetz). Bei mehr als einem Monat Abwesenheit kann die Vergütung ruhen. -/
theorem gehg_frage_pflege_verguetung :
    verguetung true true .k1 4 20 = some 26300 ∧ verguetungBeiTeilzeit true false false 26300 20 40 = 13150 := by
  decide

end AustrianLawLean.Fragen.GehaltBeamteMilitaer
