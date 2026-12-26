import AustrianLawLean.KOVG.Krankenversicherung
import AustrianLawLean.KOVG.Auszahlung
import AustrianLawLean.KOVG.Verfahren

/-!
# Fragen: Kriegsopferversorgung, Versicherung, Auszahlung und Verfahren

Beispielfragen an die Module `KOVG/Krankenversicherung.lean`,
`KOVG/Auszahlung.lean` und `KOVG/Verfahren.lean`. Die Antworten gelten im Modell nach der Fassung vom 26. Dezember 2026
(Annahmen und Lesarten im Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KriegsopferVerfahren

open AustrianLawLean.KOVG AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie beziehen in Österreich eine Witwenrente nach dem Kriegsopferversorgungsgesetz und sind schon über Ihren Beruf bei
einem Träger der gesetzlichen Krankenversicherung versichert. Sind Sie trotzdem in der Krankenversicherung der
Kriegshinterbliebenen?
**Antwort:** Nein. Wer schon nach anderen Vorschriften bei einem solchen Träger versichert ist, ist in Österreich davon
ausgenommen. -/
theorem frage_kovg_doppelt_versichert :
    Krankenversicherung.versicherung ⟨2026, 1, 1⟩ .witwe true = some .keine := by decide

/-- **Frage:** Sie leben in Österreich mit einer zweiten nach dem Kriegsopferversorgungsgesetz versicherten Person in einem Haushalt
und sind nicht die Hauptversicherte. Zahlen Sie einen eigenen Beitrag?
**Antwort:** Nein. Leben mehrere Versicherte in einem Haushalt, zahlt in Österreich nur die hauptversicherte Person. -/
theorem frage_zwei_im_haushalt :
    Krankenversicherung.beitragPflichtTausendstelCent ⟨2026, 1, 1⟩ 100000 true false = some 0 := by decide

/-- **Frage:** Sie sind in Österreich ohne Grund nicht zu einer stationären Untersuchung für Ihre Kriegsopferrente erschienen und
wurden nie auf die Folgen hingewiesen. Darf die Rente deshalb eingestellt werden?
**Antwort:** Nein. In Österreich müssen Sie vorher nachweislich auf die Folgen aufmerksam gemacht worden sein. -/
theorem frage_ohne_belehrung :
    Auszahlung.darfEingestellt ⟨2026, 1, 1⟩ ⟨.stationaer, true, .nein, false, .ja, .ja⟩ = some .nein := by decide

/-- **Frage:** Sie bekommen in Österreich 800 Euro Rentengebührnisse nach dem Kriegsopferversorgungsgesetz, darin 20 Euro Kleider-
und Wäschepauschale. Bekommen Sie im Mai 800 Euro Sonderzahlung?
**Antwort:** Nein, es sind 780 Euro. In Österreich zählt das Kleider- und Wäschepauschale bei der Sonderzahlung nicht mit. -/
theorem frage_kovg_sonderzahlung :
    Auszahlung.sonderzahlungCent ⟨2026, 5, 1⟩ true false 80000 2000 = some 78000 := by decide

/-- **Frage:** Ein österreichischer Bescheid über Ihren Versorgungsanspruch als Kriegsopfer wurde Ihnen am 6. März 2026 zugestellt. Ist
Ihre Beschwerde vom 18. April 2026 noch rechtzeitig?
**Antwort:** Nein. In Österreich endet die Frist von sechs Wochen hier am Freitag, dem 17. April 2026. -/
theorem frage_kovg_beschwerde_frist :
    Verfahren.fristWahrt ⟨2026, 3, 6⟩ ⟨2026, 4, 18⟩ true .beschwerde false = some .nein := by decide +kernel

/-- **Frage:** Die österreichische Behörde ändert am 10. Mai 2026 von sich aus einen alten Bescheid über Ihre Kriegsopferrente zu Ihren
Gunsten ab. Die Ansprüche waren seit 2015 fällig. Bekommen Sie alles seit 2015 nachgezahlt?
**Antwort:** Nein, in Österreich geht die Nachzahlung höchstens drei Jahre zurück, gerechnet ab dem neuen Bescheid. Was in diesen
drei Jahren fällig war, wird ab der Fälligkeit nachgezahlt. -/
theorem frage_kovg_nachzahlung :
    Verfahren.nachzahlungAb ⟨2015, 1, 1⟩ ⟨2026, 5, 10⟩ = some ⟨2023, 5, 10⟩ := by decide

end AustrianLawLean.Fragen.KriegsopferVerfahren
