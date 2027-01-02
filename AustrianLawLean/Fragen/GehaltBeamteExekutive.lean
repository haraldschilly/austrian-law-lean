import AustrianLawLean.GehG.ExekutivGehalt
import AustrianLawLean.GehG.ExekutivAenderung
import AustrianLawLean.GehG.ExekutivVerguetungen

/-!
# Fragen: Gehalt und Zulagen im Exekutivdienst des Bundes

Beispielfragen an die Module zu den §§ 72 bis 83a des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes im Exekutivdienst, nicht Vertragsbedienstete und nicht
Landes- oder Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteExekutive

/-! ## Monatsbezug -/

open GehG.ExekutivGehalt GehG.ExekutivVerguetungen in
/-- **Frage:** Ich bin Polizistin oder Polizist in Österreich, Beamtin oder Beamter des Bundes, Verwendungsgruppe E 2b, Gehaltsstufe 5, exekutivdienstfähig und im Exekutivdienst verwendet. Was steht mir monatlich zu?
    **Antwort:** Gehalt 2.674,50 Euro, Wachdienstzulage 130,10 Euro, Grundvergütung für Gefährdung 7,30 Prozent des Referenzbetrags (das sind 257,13 Euro) und 155,90 Euro für wachespezifische Belastungen (§§ 72, 81 bis 83 Gehaltsgesetz). Eine höhere Gefährdungsvergütung gibt es je nach Verwendung durch Verordnung. Dienstalterszulage, Nachtdienste, Überstunden und Sonderzahlungen kommen dazu. Gerechnet ist ohne Teilzeit und Ruhen. -/
theorem gehg_frage_exek_monatsbezug :
    gehalt .e2b 5 = some 267450 ∧ wachdienstzulage true .e2b 0 true false false false = some 13010 ∧
    verguetung82 musterGefaehrdung 352235 0 = some 25713 ∧ wachespezifisch true .e2b 0 40 40 = some 15590 := by
  decide

/-! ## Nachtdienst -/

open GehG.ExekutivVerguetungen in
/-- **Frage:** Ich bin Bundesbeamtin oder Bundesbeamter im Exekutivdienst in Österreich und arbeite von 22 bis 6 Uhr. Was bringt ein solcher Nachtdienst?
    **Antwort:** Je Stunde in der Nacht 1,025 Promille des Referenzbetrags, das sind rund 3,61 Euro, für acht Stunden rund 28,88 Euro (§ 82a Gehaltsgesetz). Wenn Sie im Kalenderjahr mindestens 15 Nachtdienste leisten, kommen je Nachtdienst eineinhalb Stunden Zeitguthaben dazu. Ein Nachtdienst zählt dafür nur, wenn Sie mindestens vier Stunden in der Nachtzeit arbeiten und im selben Monat Anspruch auf die Gefährdungsvergütung haben. Gerechnet ist mit einem Referenzbetrag von 3.522,35 Euro. -/
theorem gehg_frage_exek_nachtdienst :
    nachtverguetung true 352235 480 = some 2888 ∧ zeitguthabenMinuten true 15 = some 1350 ∧ nachtdienst 240 true = true ∧ nachtdienst 240 false = false := by
  decide

open GehG.ExekutivVerguetungen in
/-- **Frage:** Ich bin Bundesbeamter oder Bundesbeamtin im Exekutivdienst in Österreich und habe das Zeitguthaben aus Nachtdiensten nicht verbraucht. Verfällt es?
    **Antwort:** Nein, es wird abgegolten: Verbraucht werden kann es bis neun Monate nach dem Entstehen, etwa bei Entstehen am 1. April 2027 bis 31. Dezember 2027. Danach erhalten Sie statt der Stunden je Nachtdienst 7,377 Promille des Referenzbetrags, bei 3.522,35 Euro also 25,98 Euro. Auf Antrag bekommen Sie das auch schon früher statt des Zeitguthabens (§ 82b Gehaltsgesetz). -/
theorem gehg_frage_exek_zeitguthaben :
    verbrauchBis ⟨2027, 4, 1⟩ = ⟨2027, 12, 31⟩ ∧ abgeltungJeNachtdienst 352235 false false ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ = 2598 ∧
    abgeltungJeNachtdienst 352235 false false ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = 0 ∧ abgeltungJeNachtdienst 352235 false true ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ = 2598 := by
  decide +kernel

/-! ## Abberufung -/

open GehG.ExekutivAenderung in
/-- **Frage:** Ich bin Bundesbeamter oder Bundesbeamtin im Exekutivdienst in Österreich, Verwendungsgruppe E 1. Eine Organisationsänderung nimmt mir meine Funktion in Funktionsgruppe 7. Verliere ich die Zulage ganz?
    **Antwort:** Nein. Die Funktionszulage der Funktionsgruppe 3 bleibt Ihnen, wenn Sie nicht schriftlich einer niedrigeren Einstufung zustimmen. Dazu kommt drei Jahre lang eine Ergänzungszulage von 90, 75 und 50 Prozent des Unterschieds (§§ 76 und 77 Gehaltsgesetz). Sie entfällt etwa bei einer Überstellung oder wenn Sie früher wieder gleich hoch eingestuft werden. Haben Sie die Gründe selbst zu vertreten, gibt es beides nicht. -/
theorem gehg_frage_exek_abberufung :
    gewahrteGruppe .e1 7 (some 1) false false .nein = some 3 ∧ vertreten .organisationsaenderung = .nein ∧
    ergaenzungszulage77 true .nein false false false false 0 100000 20000 = some 72000 ∧
    ergaenzungszulage77 true .nein false false false false 12 100000 20000 = some 60000 ∧
    ergaenzungszulage77 true .nein false false false false 24 100000 20000 = some 40000 ∧
    gewahrteGruppe .e1 7 (some 1) false false .ja = some 1 ∧ ergaenzungszulage77 true .ja false false false false 0 100000 20000 = some 0 := by
  decide

/-! ## Dienstunfall -/

open GehG.ExekutivVerguetungen in
/-- **Frage:** Ich bin Bundesbeamtin oder Bundesbeamter im Exekutivdienst in Österreich und kann nach einem Dienstunfall nicht mehr im Exekutivdienst arbeiten. Behalte ich die Wachdienstzulage und die Gefährdungsvergütung?
    **Antwort:** Die Wachdienstzulage ja, wenn Sie den Unfall im Exekutivdienst erlitten haben (§ 81 Abs 1 Gehaltsgesetz). Die Gefährdungsvergütung setzt dagegen Exekutivdienstfähigkeit voraus und entfällt. Ist die Fähigkeit nur vorübergehend eingeschränkt und Sie werden weiter dienstlich verwendet, bekommen Sie mindestens so viel wie vor dem Unfall (§ 82 Abs 6a). -/
theorem gehg_frage_exek_dienstunfall :
    wachdienstzulage true .e2b 0 false true false false = some 13010 ∧
    verguetung82 { musterGefaehrdung with exekutivdienstfaehig := false } 352235 0 = some 0 ∧
    verguetung82 { musterGefaehrdung with exekutivdienstfaehig := false, vorDienstunfall := some 30000 } 352235 0 = some 30000 := by
  decide

/-! ## Vorzeitiger Ruhestand -/

open GehG.ExekutivVerguetungen in
/-- **Frage:** Ich bin Bundesbeamter oder Bundesbeamtin im Exekutivdienst in Österreich und werde wegen dauernder Dienstunfähigkeit in den Ruhestand versetzt. Wird meine Pension weniger gekürzt?
    **Antwort:** Ja, wenn Sie mindestens 180 Monate tatsächlich im Exekutivdienst waren: dann sind es statt 0,28 nur 0,196 Prozentpunkte je Monat vor dem 65. Lebensjahr, höchstens für 36 Monate, und mit längerer Dienstzeit weniger, mindestens 0,112 (§ 83a Gehaltsgesetz). Als Exekutivdienstmonat zählt nur ein Monat, für den eine Gefährdungsvergütung von mindestens 7,31 Prozent gebührte; die Grundvergütung von 7,30 Prozent des Referenzbetrags allein reicht dafür nicht. Beruht die Dienstunfähigkeit überwiegend auf einem Dienstunfall mit Versehrtenrente, entfällt die Kürzung nach dem Pensionsgesetz überhaupt. -/
theorem gehg_frage_exek_ruhestand :
    kuerzungProMonat 180 = some 1960 ∧ kuerzungProMonat 600 = some 1120 ∧ kuerzung true true false 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = some 70560 ∧
    zaehltMonat (verguetungsSatz .grund 352235 0) 352235 = false ∧ kuerzung true true true 180 ⟨1975, 7, 15⟩ ⟨2027, 1, 1⟩ = some 0 := by
  decide +kernel

end AustrianLawLean.Fragen.GehaltBeamteExekutive
