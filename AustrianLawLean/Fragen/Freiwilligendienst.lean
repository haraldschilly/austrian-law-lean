import AustrianLawLean.FreiwG.Dienste
import AustrianLawLean.FreiwG.Sozialjahr
import AustrianLawLean.ZDG.Freiwilligendienst
import AustrianLawLean.FLAG.Freiwilligendienst

/-!
# Fragen: Freiwilligendienste

Beispielfragen an die Module zum Freiwilligengesetz (`FreiwG/Dienste.lean`, `FreiwG/Sozialjahr.lean`), zu § 12c ZDG
(`ZDG/Freiwilligendienst.lean`) und zu § 2 Abs 1 lit l FLAG (`FLAG/Freiwilligendienst.lean`). Beträge für 2026. Die
Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Freiwilligendienst

/-! ## Freiwilligendienste -/

open FreiwG.Sozialjahr Grundlagen.Wertung in
/-- **Frage:** Ich bin 16 Jahre alt. Darf ich ein Freiwilliges Sozialjahr machen?
    **Antwort:** Offen: Unter 17 Jahren hängt es an der „besonderen Eignung“, die das Modell nicht entscheidet (§ 7 FreiwG); bis 31. August 2023 war das erst ab 16 Jahren möglich, seither gibt es keine Untergrenze mehr. Mit 17 Jahren ist das Alter jedenfalls erfüllt. Annahmen: zehn Monate im Inland, keine abgeschlossene Berufsausbildung, noch kein Sozialjahr, nie bei der Einsatzstelle erwerbstätig. -/
theorem frage_mit_sechzehn :
    { muster with alter := 16 }.teilnahme = .offen ∧ { muster with alter := 17 }.teilnahme = .ja := by decide

open ZDG.Freiwilligendienst in
/-- **Frage:** Ich bin zivildienstpflichtig. Ersetzt ein Freiwilliges Sozialjahr von neun Monaten den Zivildienst?
    **Antwort:** Nein. § 12c Abs 1 ZDG verlangt einen Dienst von durchgehend mindestens zehn Monaten bei einem anerkannten Träger; mit zehn Monaten und einer Vereinbarung, die der Zivildienstserviceagentur vor dem Zuweisungsbescheid vorliegt, ginge es. Annahme: Der Träger ist anerkannt, die Vereinbarung ist ohne Formmangel und wird vor dem Zuweisungsbescheid vorgelegt. -/
theorem frage_neun_monate_statt_zivildienst :
    { musterVereinbarung with durchgehendMonate := 9 }.wirkt = .nein ∧ musterVereinbarung.wirkt = .ja := by decide

open FreiwG.Sozialjahr in
/-- **Frage:** Ich mache ein Freiwilliges Sozialjahr von zehn Monaten. Habe ich mehr als 20 freie Tage (Freistellung)?
    **Antwort:** Ja, 21 Tage: 25 Tage gebühren für zwölf Monate, bei zehn Monaten anteilig 20,83 Tage, auf ganze Tage aufgerundet (§ 13 Abs 1 FreiwG; die anteilige Rechnung ist eine Lesart des Modells, gestützt auf die Materialien: „Bei einer Dauer des Freiwilligen Sozialjahres von weniger als 12 Monaten besteht ein aliquoter Anspruch.“). Das Gesetz sagt „Tagen“, die Materialien „Arbeitstagen“; das Modell zählt Tage, wie das Gesetz. -/
theorem frage_freistellung_zehn_monate : freistellungstage 10 = 21 ∧ 20 < freistellungstage 10 := by decide

open FreiwG.Dienste ASVG.Pflichtversicherung in
/-- **Frage:** Mein Träger zahlt mir 2026 im Freiwilligen Sozialjahr 400 Euro Taschengeld im Monat. Ist das genug?
    **Antwort:** Nein. Der Träger muss mindestens 75 % des Monatsbetrags nach § 5 Abs 2 ASVG zahlen (§ 8 Abs 4 Z 6 FreiwG), 2026 also mindestens 413,33 Euro (75 % von 551,10 Euro), höchstens 551,10 Euro. Nur bei einer Einsatzstelle im Ausland (Abschnitt 4) genügen 10 %. -/
theorem frage_taschengeld_400 :
    taschengeldZulaessig .sozialjahr .inland false grenze2026 40000 = false ∧
    taschengeldZulaessig .sozialjahr .inland false grenze2026 41333 = true ∧
    taschengeldZulaessig .gedenkdienst .ausland false grenze2026 40000 = true := by decide

open FLAG.Freiwilligendienst FreiwG.Dienste in
/-- **Frage:** Unsere Tochter ist 20 und macht ein Freiwilliges Umweltschutzjahr. Gibt es dafür Familienbeihilfe?
    **Antwort:** Ja, nach § 2 Abs 1 lit l FLAG für volljährige Kinder in einem Dienst nach dem Freiwilligengesetz (oder im Europäischen Solidaritätskorps), solange sie das 24. Lebensjahr nicht vollendet haben. Annahmen: Wohnsitz im Bundesgebiet und die übrigen Voraussetzungen (Haushalt, Einkommen) sind erfüllt; geprüft ist nur der Grund nach lit l. -/
theorem frage_familienbeihilfe_umweltschutzjahr :
    litL 20 (.dienst .umweltschutzjahr) = true ∧ litL 24 (.dienst .umweltschutzjahr) = false := by decide

open FreiwG.Dienste in
/-- **Frage:** Ich mache einen Gedenkdienst an einer Gedenkstätte im Ausland. Bekomme ich wie im Freiwilligen Sozialjahr die Fahrtkosten (Klimaticket) ersetzt?
    **Antwort:** Nein. § 13a FreiwG gilt für Sozialjahr, Umweltschutzjahr und den Gedenkdienst im Inland; ein Gedenkdienst im Ausland hat keinen Anspruch. Wird er nach einem Notstand im Inland fortgesetzt (§ 27 Z 2 FreiwG), ist er ab dann ein Einsatz im Inland (zweiter Teil des Satzes). -/
theorem frage_gedenkdienst_freifahrt :
    freifahrt .gedenkdienst .ausland false = false ∧ freifahrt .gedenkdienst .inland false = true := by decide

end AustrianLawLean.Fragen.Freiwilligendienst
