import AustrianLawLean.SbgGVBG.Reisegebuehren
import AustrianLawLean.SbgGVBG.Kinderdienst
import AustrianLawLean.SbgGVBG.Befoerderung

/-!
# Fragen: Fahrtkosten, Dienstreisen, Zulagen im Kinderdienst und Beförderung bei Salzburger Gemeinden

Beispielfragen zum Salzburger Gemeinde-Vertragsbedienstetengesetz 2001. Die Antworten gelten im Modell (siehe die Dateiköpfe),
für Zeitpunkte im Jahr 2027 und für Vertragsbedienstete von Gemeinden, die unter das Gesetz fallen (nicht die Landeshauptstadt
Salzburg). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindedienstSbgReise

open AustrianLawLean
open AustrianLawLean.Grundlagen

/-- **Frage:** Ich arbeite fünf Tage pro Woche bei einer Salzburger Gemeinde, wohne 20 km vom Dienstort, habe einen Antrag
    gestellt und kein Jobticket. Bekomme ich einen Fahrtkostenzuschuss?
**Antwort:** Ja, ein Prozent des Gehalts der Dienstklasse V, Gehaltsstufe 2, das sind 35,81 € im Monat (§ 103 Abs 4). -/
theorem frage_gemeindedienstsbgreise_sbg_fahrtkostenzuschuss :
    SbgGVBG.Fahrtkosten.zuschussCent ⟨2027, 3, 1⟩ SbgGVBG.Fahrtkosten.musterWeg = some (358120 / 100) := by decide +kernel

/-- **Frage:** Meine Salzburger Gemeinde hat mir ein Jobticket gewährt, ich wohne 40 km entfernt. Bekomme ich daneben noch den
    Fahrtkostenzuschuss?
**Antwort:** Nein. Für Zeiträume mit Jobticket gibt es keinen Fahrtkostenzuschuss (§ 103 Abs 1). -/
theorem frage_sbg_jobticket_und_zuschuss :
    SbgGVBG.Fahrtkosten.zuschussPromille ⟨2027, 3, 1⟩
      { SbgGVBG.Fahrtkosten.musterWeg with meter := 40000, jobticketGewaehrt := true } = some 0 := by decide +kernel

/-- **Frage:** Ich fahre für meine Salzburger Gemeinde mit dem eigenen Auto 100 km auf Dienstreise; meine Vorgesetzte hat vorher
    bestätigt, dass die öffentlichen Verkehrsmittel nicht zweckmäßig sind. Bekomme ich 50 Cent je Kilometer?
**Antwort:** Ja, also 50 € (§ 105 Abs 5 und 6). -/
theorem frage_sbg_kilometergeld :
    SbgGVBG.Reisegebuehren.kilometergeldCent ⟨2027, 3, 1⟩ .pkw 100 0
      (SbgGVBG.Reisegebuehren.eigenesFahrzeug .ja true false) = some 5000 := by decide +kernel

/-- **Frage:** Ich nehme für eine Dienstfahrt mein eigenes Auto, ohne dass vorher jemand in meiner Salzburger Gemeinde bestätigt
    hat, dass Bus und Bahn nicht passen. Bekomme ich das Kilometergeld?
**Antwort:** Nein. Die Bestätigung muss vor Antritt der Reise vorliegen (§ 105 Abs 5). -/
theorem frage_sbg_ohne_bestaetigung :
    SbgGVBG.Reisegebuehren.eigenesFahrzeug .ja false false = .nein := by decide

/-- **Frage:** Meine Dienstreise in Salzburg endete am 10. März 2027. Reicht es, den Antrag auf Reisegebühren am 15. Mai 2027 zu
    stellen, wenn niemand die Frist verlängert hat?
**Antwort:** Nein. Der Antrag war bis Ende April zu stellen, sonst verfällt der Anspruch (§ 105 Abs 11). -/
theorem frage_sbg_reiseantrag_frist :
    SbgGVBG.Reisegebuehren.antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 5, 15⟩ none = some .nein := by decide +kernel

/-- **Frage:** Ich leite vollbeschäftigt einen Kindergarten einer Salzburger Gemeinde mit drei Gruppen. Beträgt meine
    Leiterzulage 140 € im Monat, wie es im Gesetz steht?
**Antwort:** Nein. Seit Juli 2026 sind es nach der Verordnung der Landesregierung 202,10 € (§ 73 Abs 1, § 78). -/
theorem frage_sbg_leiterzulage :
    SbgGVBG.Kinderdienst.leiterzulageCent ⟨2027, 3, 1⟩ 3 = some 20210 := by decide +kernel

/-- **Frage:** Ich vertrete in einem Salzburger Gemeindekindergarten die Leiterin durchgehend für drei Wochen. Bekomme ich deren
    Zulagen?
**Antwort:** Ja. Ab 21 aufeinander folgenden Kalendertagen (§ 73 Abs 2a). -/
theorem frage_sbg_vertretung_kindergarten :
    SbgGVBG.Kinderdienst.vertretungGebuehrt 21 = true := by decide

/-- **Frage:** Ich habe bei meiner Salzburger Gemeinde seit Jahren sehr gute Arbeit geleistet. Muss ich befördert werden?
**Antwort:** Nein. Auf eine Beförderung besteht kein Rechtsanspruch (§ 79 Abs 6). -/
theorem frage_sbg_befoerderung_anspruch :
    SbgGVBG.Befoerderung.befoerdert .ja ≠ .ja := by decide

/-- **Frage:** Kann mich eine Salzburger Gemeinde schon im März 2027 mit Wirkung ab 1. April befördern?
**Antwort:** Nein. Beförderungen werden nur zu den Terminen 1. Jänner und 1. Juli vorgenommen; zurückwirken dürfen sie höchstens
sechs Monate, aber nicht vorausgreifen (§ 79 Abs 3 Gem-VBG). -/
theorem frage_sbg_befoerderung_april :
    SbgGVBG.Befoerderung.terminZulaessig ⟨2027, 4, 1⟩ ⟨2027, 3, 15⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.GemeindedienstSbgReise
