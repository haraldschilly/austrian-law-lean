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

/-- **Frage:** Sie arbeiten fünf Tage pro Woche bei einer Salzburger Gemeinde, wohnen 20 km vom Dienstort, haben einen Antrag
gestellt und kein Jobticket. Bekommen Sie einen Fahrtkostenzuschuss?
**Antwort:** Ja, ein Prozent des Gehalts der Dienstklasse V, Gehaltsstufe 2, das sind 35,81 € im Monat (§ 103 Abs 4). -/
theorem frage_gemeindedienstsbgreise_sbg_fahrtkostenzuschuss :
    SbgGVBG.Fahrtkosten.zuschussCent ⟨2027, 3, 1⟩ SbgGVBG.Fahrtkosten.musterWeg = some (358120 / 100) := by decide +kernel

/-- **Frage:** Ihre Salzburger Gemeinde hat Ihnen ein Jobticket gewährt, Sie wohnen 40 km entfernt. Bekommen Sie daneben noch
den Fahrtkostenzuschuss?
**Antwort:** Nein. Für Zeiträume mit Jobticket gibt es keinen Fahrtkostenzuschuss (§ 103 Abs 1). -/
theorem frage_sbg_jobticket_und_zuschuss :
    SbgGVBG.Fahrtkosten.zuschussPromille ⟨2027, 3, 1⟩
      { SbgGVBG.Fahrtkosten.musterWeg with meter := 40000, jobticketGewaehrt := true } = some 0 := by decide +kernel

/-- **Frage:** Sie fahren für Ihre Salzburger Gemeinde mit dem eigenen Auto 100 km auf Dienstreise; Ihre Vorgesetzte hat vorher
bestätigt, dass die öffentlichen Verkehrsmittel nicht zweckmäßig sind. Bekommen Sie 50 Cent je Kilometer?
**Antwort:** Ja, also 50 € (§ 105 Abs 5 und 6). -/
theorem frage_sbg_kilometergeld :
    SbgGVBG.Reisegebuehren.kilometergeldCent ⟨2027, 3, 1⟩ .pkw 100 0
      (SbgGVBG.Reisegebuehren.eigenesFahrzeug .ja true false) = some 5000 := by decide +kernel

/-- **Frage:** Sie nehmen für eine Dienstfahrt Ihr eigenes Auto, ohne dass vorher jemand in Ihrer Salzburger Gemeinde bestätigt
hat, dass Bus und Bahn nicht passen. Bekommen Sie das Kilometergeld?
**Antwort:** Nein. Die Bestätigung muss vor Antritt der Reise vorliegen (§ 105 Abs 5). -/
theorem frage_sbg_ohne_bestaetigung :
    SbgGVBG.Reisegebuehren.eigenesFahrzeug .ja false false = .nein := by decide

/-- **Frage:** Ihre Dienstreise in Salzburg endete am 10. März 2027. Reicht es, den Antrag auf Reisegebühren am 15. Mai 2027 zu
stellen, wenn niemand die Frist verlängert hat?
**Antwort:** Nein. Der Antrag war bis Ende April zu stellen, sonst verfällt der Anspruch (§ 105 Abs 11). -/
theorem frage_sbg_reiseantrag_frist :
    SbgGVBG.Reisegebuehren.antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 5, 15⟩ none = some .nein := by decide +kernel

/-- **Frage:** Sie leiten vollbeschäftigt einen Kindergarten einer Salzburger Gemeinde mit drei Gruppen. Beträgt Ihre Leiterzulage 140 € im
Monat, wie es im Gesetz steht?
**Antwort:** Nein. Seit Juli 2026 sind es nach der Verordnung der Landesregierung 202,10 € (§ 73 Abs 1, § 78). -/
theorem frage_sbg_leiterzulage :
    SbgGVBG.Kinderdienst.leiterzulageCent ⟨2027, 3, 1⟩ 3 = some 20210 := by decide +kernel

/-- **Frage:** Sie vertreten in einem Salzburger Gemeindekindergarten die Leiterin durchgehend für drei Wochen. Bekommen Sie
deren Zulagen?
**Antwort:** Ja. Ab 21 aufeinander folgenden Kalendertagen (§ 73 Abs 2a). -/
theorem frage_sbg_vertretung_kindergarten :
    SbgGVBG.Kinderdienst.vertretungGebuehrt 21 = true := by decide

/-- **Frage:** Sie haben bei Ihrer Salzburger Gemeinde seit Jahren sehr gute Arbeit geleistet. Müssen Sie befördert werden?
**Antwort:** Nein. Auf eine Beförderung besteht kein Rechtsanspruch (§ 79 Abs 6). -/
theorem frage_sbg_befoerderung_anspruch :
    SbgGVBG.Befoerderung.befoerdert .ja ≠ .ja := by decide

/-- **Frage:** Kann eine Salzburger Gemeinde Sie mit 1. April befördern?
**Antwort:** Nein. Beförderungen gibt es nur zum 1. Jänner und zum 1. Juli (§ 79 Abs 3). -/
theorem frage_sbg_befoerderung_april :
    SbgGVBG.Befoerderung.terminZulaessig ⟨2027, 4, 1⟩ ⟨2027, 3, 15⟩ = false := by decide +kernel

end AustrianLawLean.Fragen.GemeindedienstSbgReise
