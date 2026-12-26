import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.SbgWFG.Rueckzahlung
import AustrianLawLean.SbgWFG.Mietwohnung
import AustrianLawLean.SbgWFG.Wohnbeihilfe
import AustrianLawLean.SbgWFG.Vertrag
import AustrianLawLean.SbgWFG.Wohnbedarf
import AustrianLawLean.SbgWFG.Einkommen
import AustrianLawLean.SbgWFG.Einstellung
import AustrianLawLean.SbgWFG.Eigentum

/-!
# Fragen: Wohnbauförderung in Salzburg

Alltagsfragen an die Module zum Salzburger Wohnbauförderungsgesetz 2025. Die Antworten gelten im Modell (siehe die Dateiköpfe):
Sie beschreiben nur die dort modellierten Voraussetzungen, nicht die Verordnungen, Richtlinien und Förderhöhen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungSalzburg

open AustrianLawLean.SbgWFG

/-! ## Haushalt und Wohnfläche -/

/-- **Frage:** Sie sind im vierten Monat schwanger, haben darüber eine ärztliche Bestätigung und beantragen in Salzburg selbst
    eine Wohnbauförderung. Zählt das Kind schon mit?
    **Antwort:** Ja. In Salzburg zählt es, wenn die Schwangerschaft seit mehr als drei Monaten besteht. Genau drei Monate nach dem Beginn
    genügt noch nicht, am Tag danach schon. -/
theorem frage_ungeborenes_kind :
    Personen.ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ = false ∧
    Personen.ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = true ∧
    Personen.ungeborenesKindZaehlt false true ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = false ∧
    Personen.ungeborenesKindZaehlt true false ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = false := by decide

/-- **Frage:** Sie sind in Salzburg ein Ehepaar unter 45 und haben drei Kinder. Kann eine Wohnung mit 100 m² gefördert werden?
    **Antwort:** Ja. In Salzburg sind für Paare unter 45 zunächst 90 m² vorgesehen, ab dem dritten Kind kommen je 10 m² dazu. Mehr als 150 m²
    werden nicht gefördert. -/
theorem frage_wachsende_familie :
    Personen.flaecheWachsendeFamilie 2 0 = 90 ∧ Personen.flaecheWachsendeFamilie 3 0 = 100 ∧
    Personen.flaecheWachsendeFamilie 20 0 = 150 := by decide

/-- **Frage:** Sie erziehen in Salzburg allein zwei Kinder, sonst lebt niemand bei Ihnen. Werden 90 m² Wohnfläche gefördert?
    **Antwort:** Offen. In Salzburg sind sicher 80 m² förderbar. Ob das zweite Kind 10 m² dazubringt, sagt das Gesetz nicht klar. -/
theorem frage_alleinerzieherin : Personen.flaecheAlleinerzieher 2 0 = (80, 90) := by decide

/-! ## Rückzahlung -/

/-- **Frage:** Sie lösen nach zehn Jahren Ihren Vertrag über die Förderung einer Eigentumswohnung in Salzburg nach dem Gesetz
    von 2025 auf. Der Zuschuss war 30.000 Euro und nicht zurückzuzahlen. Müssen Sie alles zurückgeben?
    **Antwort:** Nein. In Salzburg sind es 18.000 Euro, der Teil für die noch offene Zeit. Die Förderung läuft 25 Jahre, davon sind noch 15
    offen. -/
theorem frage_rueckzahlung_eigentum :
    Rueckzahlung.foerderungsdauerMonate false = 300 ∧
    Rueckzahlung.rueckforderung .aufgeloest .empfaenger true false 3000000 300 120 = some (1800000, 1800000) := by decide

/-- **Frage:** Sie haben in Salzburg für eine Mietwohnanlage einen Zuschuss bekommen, den Sie nicht zurückzahlen mussten. Kann es
    sein, dass Sie nun mehr zurückzahlen müssen, als Sie bekommen haben?
    **Antwort:** Ja. Lösen Sie den Vertrag in Salzburg vorzeitig auf oder kündigt ihn das Land, ist das Eineinhalbfache des Teils für die
    offene Zeit zu zahlen. Ganz am Anfang sind das 150 %. Übernehmen die Mieter die Wohnung über Mietkauf, entfällt der
    Aufschlag. -/
theorem frage_eineinhalbfach :
    Rueckzahlung.rueckforderung .laeuft .empfaenger false false 3000000 300 0 = none ∧
    Rueckzahlung.rueckforderung .aufgeloest .empfaenger false false 3000000 300 0 = some (4500000, 4500000) ∧
    Rueckzahlung.rueckforderung .gekuendigt .empfaenger false false 3000000 300 0 = some (4500000, 4500000) ∧
    Rueckzahlung.rueckforderung .aufgeloest .empfaenger false true 3000000 300 0 = some (3000000, 3000000) ∧
    Rueckzahlung.rueckforderung .gekuendigt .mieter false false 3000000 300 0 = none := by decide

/-! ## Mieten und Beihilfe -/

/-- **Frage:** Sie gründen mit jemandem, der noch nicht zu Ihrer Familie gehört, erstmals einen Haushalt und mieten im August 2026
    eine geförderte Wohnung in Salzburg. Ist Ihr Vertrag auf vier Jahre befristet?
    **Antwort:** Nein. In Salzburg sind es seit dem 16. Juli 2026 fünf Jahre. Das gilt auch, wenn die Wohnung noch nach einem früheren Gesetz
    zugesichert wurde. -/
theorem frage_hausstand :
    Mietwohnung.hausstandBefristungJahre ⟨2026, 8, 1⟩ false = some 5 ∧
    Mietwohnung.hausstandBefristungJahre ⟨2026, 8, 1⟩ true = some 5 := by decide

/-- **Frage:** Darf Ihr Vermieter in einer nach dem Gesetz von 2025 geförderten Wohnung in Salzburg vier Bruttomonatsmieten
    Kaution verlangen?
    **Antwort:** Nein. In Salzburg sind höchstens drei Bruttomonatsmieten erlaubt. -/
theorem swfg_frage_kaution :
    Mietwohnung.kautionZulaessig 240000 60000 false = false ∧ Mietwohnung.kautionZulaessig 180000 60000 false = true ∧
    Mietwohnung.kautionZulaessig 180000 60000 true = false := by decide

/-- **Frage:** Sie bekommen in Salzburg Wohnbeihilfe, und Ihnen ist ein Fünftel Ihres Einkommens zumutbar. Kann Ihnen trotzdem
    mehr als ein Viertel des Einkommens an Wohnkosten bleiben?
    **Antwort:** Ja. In Salzburg gilt die Grenze von einem Viertel nur für bestimmte Teile der Miete auf der geförderten Fläche. Beispiel: 600
    Euro dieser Teile, 80 statt 65 m² und 1.500 Euro Einkommen. Sie bekommen 187,50 Euro und zahlen 412,50 Euro selbst. -/
theorem frage_eigenanteil :
    Wohnbeihilfe.hoehe ⟨2026, 1, 1⟩ Wohnbeihilfe.beispielAufwand 80 65 0 150000 20 none = some 18750 ∧
    150000 * 25 / 100 < 60000 - 18750 := by decide

/-- **Frage:** Sie haben in Salzburg erst spät um Wohnbeihilfe angesucht. Bekommen Sie sie für das ganze letzte Jahr
    nachgezahlt?
    **Antwort:** Nein. In Salzburg gibt es sie höchstens für sechs Monate vor dem Ansuchen. Dafür muss Sie ein unvorhergesehenes oder
    unabwendbares Ereignis ohne Ihr Verschulden gehindert haben, und Sie müssen das glaubhaft machen. -/
theorem frage_rueckwirkend :
    Wohnbeihilfe.rueckwirkendZulaessig ⟨2025, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .ja = .nein ∧
    Wohnbeihilfe.rueckwirkendZulaessig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .ja = .ja ∧
    Wohnbeihilfe.rueckwirkendZulaessig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .nein = .nein := by decide

/-! ## Vertrag und Kündigung -/

/-- **Frage:** Sie haben die Zusage für Ihre Salzburger Förderung vom 2. März 2026 noch nicht unterschrieben. Gilt sie im April 2027
    noch?
    **Antwort:** Nein. In Salzburg gilt die Zusage als widerrufen, wenn Sie sie nicht innerhalb von zwölf Monaten schriftlich annehmen. -/
theorem frage_zusicherung : Vertrag.annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel

/-- **Frage:** Ihre Salzburger Wohnbauförderung für eine Eigentumswohnung wurde 2019 nach dem Gesetz von 2015 zugesagt. Gelten für
    eine Kündigung die neuen Regeln von 2025?
    **Antwort:** Ja. In Salzburg gelten dafür die neuen Regeln, auch für das Einkommen, die Fläche und die Frage, wer begünstigt ist. Die
    übrigen Voraussetzungen der Förderung richten sich weiter nach dem Gesetz von 2015. -/
theorem frage_altfall :
    Vertrag.gilt2025 .kuendigung .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .beguenstigt .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .einkommen .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .wohnnutzflaeche .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .foerderungsvoraussetzungen .eigentum ⟨2019, 6, 1⟩ false = .nein := by decide

/-! ## Wohnbedarf, Einkommen, Einstellung und Errichtung -/

/-- **Frage:** Sie wohnen in Salzburg zur Miete und wollen 2026 eine Eigentumswohnung kaufen. Müssen Sie Ihren Wohnbedarf noch
    begründen?
    **Antwort:** Nein. In Salzburg nimmt das Gesetz den Bedarf beim Wechsel von der Miete ins Eigentum an. Die übrigen Voraussetzungen
    bleiben. -/
theorem frage_wohnbedarf_miete_eigentum :
    Wohnbedarf.wohnbedarf ⟨2026, 3, 1⟩ Wohnbedarf.beispielLage = some .ja := by decide

/-- **Frage:** Zählt in Salzburg das Ferialgehalt Ihres Kindes zum Einkommen für die Wohnbauförderung?
    **Antwort:** Nein. In Salzburg ist Geld aus Ferialarbeit dafür kein Einkommen, die Familienbeihilfe auch nicht. -/
theorem frage_ferialjob :
    Einkommen.einnahmeZaehlt .ferialbeschaeftigung = false ∧ Einkommen.einnahmeZaehlt .familienbeihilfe = false := by decide

/-- **Frage:** Sie leben in Salzburg getrennt, haben einen Unterhaltsanspruch gegen Ihren Ehemann, fordern ihn aber nicht ein
    und bekommen nichts. Wird Ihnen für die Wohnbauförderung trotzdem Unterhalt angerechnet?
    **Antwort:** Ja. In Salzburg werden dann in der Regel 250 Euro im Monat angerechnet. Es gibt eine gesetzliche Ausnahme. Ohne Anspruch
    wird nichts angerechnet. -/
theorem frage_unterhalt_nicht_verfolgt :
    Einkommen.unterhaltEhegatte Einkommen.beispielEhegatte = some 25000 ∧
    Einkommen.unterhaltEhegatte { Einkommen.beispielEhegatte with ausnahme14 := true } = some 0 ∧
    Einkommen.unterhaltEhegatte { Einkommen.beispielEhegatte with anspruch := false } = some 0 := by decide

/-- **Frage:** Sie ziehen am 10. März 2026 aus Ihrer geförderten Wohnung in Salzburg aus und melden den Hauptwohnsitz ab. Endet die
    Wohnbeihilfe schon am 10. März?
    **Antwort:** Nein. In Salzburg endet sie erst mit Beginn des Folgemonats, also ab dem 1. April. -/
theorem frage_auszug :
    Einstellung.einstellungAm ⟨2026, 3, 10⟩ { Einstellung.beispielLage with hauptwohnsitzGemeldet := false } =
      some ⟨2026, 4, 1⟩ := by decide

/-- **Frage:** Sie beziehen in Salzburg Wohnbeihilfe. Ihre Pension wird rückwirkend zuerkannt, dadurch ändert sich das
    Haushaltseinkommen. Müssen Sie deshalb Beihilfe zurückzahlen?
    **Antwort:** Nein. In Salzburg ist die rückwirkend zuerkannte Pension ausgenommen. Zurückzahlen müssen Sie aber, wenn Sie die Beihilfe aus
    einem anderen Grund gegen die Vorschriften bezogen haben. -/
theorem frage_pension_rueckwirkend :
    Einstellung.zurueckzuzahlen .nein true true = .nein ∧ Einstellung.zurueckzuzahlen .ja true true = .ja := by decide

/-- **Frage:** Sie wollen in Salzburg ein Haus auf Ihrem eigenen, unbebauten Grundstück mit 700 m² bauen. Kann das gefördert
    werden?
    **Antwort:** Nein. In Salzburg muss das geförderte Grundstück kleiner als 700 m² sein. Flächen zur Erschließung oder für die ganze Anlage
    zählen dabei nicht mit. -/
theorem frage_grundstueck_700 :
    Eigentum.ergebnis ⟨2026, 3, 10⟩ { Eigentum.beispielAntrag with grundstueckM2 := 700 } = some .nein ∧
    Eigentum.ergebnis ⟨2026, 3, 10⟩ { Eigentum.beispielAntrag with grundstueckM2 := 699 } = some .ja := by decide +kernel

/-- **Frage:** Sie haben in Salzburg den Baubeginn am 10. März 2025 angezeigt. Ist Ihr Ansuchen um Förderung am 11. März 2026 noch
    rechtzeitig?
    **Antwort:** Nein. In Salzburg darf die Anzeige höchstens zwölf Monate zurückliegen. -/
theorem frage_zwoelf_monate :
    Eigentum.zwoelfMonate ⟨2026, 3, 11⟩ (some ⟨2025, 3, 10⟩) = .nein := by decide +kernel

/-- **Frage:** Sie haben in Salzburg eine Objektförderung beantragt und vor dem Förderungsvertrag zu bauen begonnen, ohne
    Zustimmung des Landes. War das zulässig?
    **Antwort:** Nein. In Salzburg braucht ein solcher früher Baubeginn die Zustimmung der Landesregierung. Mit Zustimmung wäre er zulässig. -/
theorem frage_vorzeitiger_baubeginn :
    Wohnbedarf.baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2026, 1, 1⟩ true ⟨2026, 5, 1⟩ = some .ja ∧
    Wohnbedarf.baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2026, 1, 1⟩ false ⟨2026, 5, 1⟩ = some .nein := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungSalzburg
