import AustrianLawLean.WienADG.Geltendmachung

/-!
# Fragen: Wiener Antidiskriminierungsgesetz (Geltendmachung)

Beispielfragen zu Schadenersatz und Klage nach dem Wiener Antidiskriminierungsgesetz (§ 4, § 4a). Die Antworten
gelten für die Fassung ab 2026-12-16 und, wo das Gesetz es sagt, für die Fassung bis 2026-12-15.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienADG

open AustrianLawLean.WienADG.Geltendmachung
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Ich wurde in Wien wegen meiner Behinderung benachteiligt und habe am 10. Jänner 2027 ein
Schlichtungsverfahren beantragt. Es ist abgeschlossen: keine Einigung, und ich habe die Bestätigung. Mein Anspruch wird
nicht nach dem Amtshaftungsgesetz entschieden. Darf ich klagen?
**Antwort:** Ja. Die Klage ist zulässig, weil das Schlichtungsverfahren durchgeführt wurde, keine Einigung innerhalb
von drei Monaten erzielt wurde und die Bestätigung beiliegt (§ 4a Abs 1 und 2). -/
theorem frage_wadg_klage_schlichtung :
    klagevoraussetzungen
      { nachAHG := false, schlichtungAbgeschlossen := true,
        einigungInnerhalbDreiMonate := false, bestaetigungVorhanden := true } = .zulaessig := by
  decide

/-- **Frage:** In Wien hat mein Schlichtungsverfahren wegen einer Diskriminierung innerhalb von drei Monaten zu einer Einigung geführt. Mein Anspruch wird
nicht nach dem Amtshaftungsgesetz entschieden. Kann ich danach noch klagen? **Antwort:** Nein. Eine Einigung innerhalb von drei Monaten ab Einleitung macht die Klage
unzulässig (§ 4a Abs 2 Satz 1). -/
theorem frage_wadg_klage_einigung :
    klagevoraussetzungen
      { nachAHG := false, schlichtungAbgeschlossen := true,
        einigungInnerhalbDreiMonate := true, bestaetigungVorhanden := false } = .unzulaessig := by
  decide

/-- **Frage:** Ich wurde in Wien am 1. Juni 2026 wegen meiner Herkunft auf einem Amt belästigt. Habe ich für die Klage sicher drei Jahre Zeit?
**Antwort:** Das ist offen. Bis 15. Dezember 2026 betrug die Frist ein Jahr, seit 16. Dezember 2026 sind es drei Jahre, und
das Gesetz sagt nicht, was für frühere Vorfälle gilt. Ein Jahr steht Ihnen jedenfalls zu; gehen Sie davon aus, dass es mit
dem Vorfall begonnen hat, und beantragen Sie vorher die Schlichtung (§ 4a). -/
theorem frage_wadg_belaestigung_alt :
    verjaehrungJahre .belaestigung ⟨2026, 6, 1⟩ = none := by
  decide

/-- **Frage:** Ich wurde am 1. März 2027 in Wien wegen meiner ethnischen Zugehörigkeit benachteiligt, in einem Bereich, für
den das Wiener Antidiskriminierungsgesetz gilt. Mein Vermögensschaden beträgt 200 Euro, und das Gericht hält 500 Euro
Entschädigung für angemessen. Kann ich insgesamt 1 200 Euro verlangen?
**Antwort:** Ja. Zum Schaden von 200 Euro kommt eine Entschädigung für die persönliche Beeinträchtigung, die mindestens
1 000 Euro beträgt (§ 4 Abs 1). -/
theorem frage_wadg_schadenersatz_mindestbetrag :
    anspruchGesamt 20000 50000 = 120000 := by
  decide

/-- **Frage:** Ich wurde in Wien am 20. Dezember 2026 wegen meiner Herkunft auf einem Amt belästigt. Gilt für meine Klage eine Verjährungsfrist von drei Jahren?
**Antwort:** Ja. Wann sie beginnt, sagt das Gesetz nicht; rechnen Sie vorsichtshalber ab dem Vorfall. Vor der Klage
brauchen Sie ein Schlichtungsverfahren, das die Frist hemmt, und nach Zustellung der Bestätigung bleiben Ihnen mindestens
drei Monate (§ 4a). -/
theorem frage_wadg_belaestigung_neu :
    verjaehrungJahre .belaestigung ⟨2026, 12, 20⟩ = some 3 := by
  decide

end AustrianLawLean.Fragen.WienADG
