import AustrianLawLean.NOeSHAG.Berechtigung
import AustrianLawLean.NOeSHAG.Einsatz
import AustrianLawLean.NOeSHAG.Kuerzung
import AustrianLawLean.NOeSHAG.Leistungen
import AustrianLawLean.NOeSHAG.Deckel
import AustrianLawLean.NOeSHAG.Ruhen

/-!
# Fragen: Sozialhilfe in Niederösterreich (Anspruch, Einsatz, Kürzung, Höhe)

Beispielfragen an die Module `NOeSHAG.Berechtigung`, `NOeSHAG.Einsatz`, `NOeSHAG.Kuerzung`, `NOeSHAG.Leistungen`, `NOeSHAG.Deckel` und `NOeSHAG.Ruhen`. Die
Antworten gelten im Modell (siehe Dateiköpfe), nach der seit 2026 geltenden Fassung. Beträge in den Fragen sind Beispiele; die wirklichen
Richtsätze setzt die Verordnung der Landesregierung fest. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeNiederoesterreich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie sind subsidiär schutzberechtigt und in Niederösterreich in Not. Bekommen Sie Sozialhilfe des Landes?
    **Antwort:** Nein. In Niederösterreich sind Sie davon ausgeschlossen. Sie bekommen Leistungen aus der Grundversorgung. -/
theorem subsidiaer_kein_anspruch :
    NOeSHAG.Berechtigung.anspruch ⟨2026, 7, 1⟩ ⟨.ja, true, .ja, .subsidiaerSchutzberechtigt, ⟨false, 0, false⟩⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind aus Deutschland und seit April 2026 in Niederösterreich. Sie haben hier nie gearbeitet und gehören nicht zur Familie einer erwerbstätigen Person. Bekommen Sie im Juli Sozialhilfe?
    **Antwort:** Nein. In Niederösterreich bekommen Unionsbürger ohne Arbeit in den ersten drei Monaten und auch danach keine Sozialhilfe. Anders kann es sein, wenn Sie seit fünf Jahren hier sind und ein Daueraufenthaltsrecht haben; dann ist die Frage offen. -/
theorem unionsbuerger_ohne_arbeit :
    NOeSHAG.Berechtigung.personenkreis ⟨2026, 7, 15⟩ (.ewr .nein ⟨2026, 4, 1⟩ .ja .ja) = .nein := by decide +kernel

/-- **Frage:** Sie leben seit 2019 rechtmäßig in Niederösterreich mit einem Aufenthaltstitel, den das Sozialhilfegesetz nicht nennt. Sind Sie deshalb ausgeschlossen?
    **Antwort:** Offen. In Niederösterreich ist die Aufzählung im Gesetz nur beispielhaft. Wenn Sie dauerhaft niedergelassen sind, gehören Sie nach fünf Jahren dazu. Ob das bei Ihnen so ist, muss geprüft werden. -/
theorem anderer_titel :
    NOeSHAG.Berechtigung.personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2019, 1, 1⟩ .offen .offen) = .offen ∧
      NOeSHAG.Berechtigung.personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2019, 1, 1⟩ .offen .ja) = .ja := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich Ihr Arbeitsverhältnis selbst gekündigt, es endete am 31. März 2026. Gelten Sie für die Sozialhilfe am 15. April als arbeitsbereit?
    **Antwort:** Nein. In Niederösterreich gilt das in den ersten vier Wochen nach dem Ende. Ausgenommen sind Personen, von denen die Arbeit nicht verlangt werden darf, etwa nach dem Pensionsalter. Ab dem 29. April zählt wieder Ihre Bereitschaft. -/
theorem selbstkuendigung :
    NOeSHAG.Einsatz.bereit ⟨2026, 4, 15⟩ (some ⟨2026, 3, 31⟩) false .ja = some .nein ∧
      NOeSHAG.Einsatz.bereit ⟨2026, 4, 29⟩ (some ⟨2026, 3, 31⟩) false .ja = some .ja := by decide +kernel

/-- **Frage:** Ihr Kind wird in Niederösterreich am 1. Juli 2026 drei Jahre alt, und es gibt keinen Betreuungsplatz. Müssen Sie ab dann arbeiten, um Sozialhilfe zu bekommen?
    **Antwort:** Ja, das darf verlangt werden. Die Ausnahme in Niederösterreich gilt nur, solange das Kind noch keine drei Jahre alt ist. Ob Ihnen eine bestimmte Stelle zumutbar ist oder ein anderer wichtiger Grund vorliegt, ist damit nicht gesagt. -/
theorem kind_drei_jahre :
    NOeSHAG.Einsatz.arbeitVerlangbar ⟨2026, 7, 1⟩
        ⟨.ja, true, false, some ⟨2023, 7, 1⟩, true, 0, false, false, false, false, false, false, .nein⟩ = some .ja ∧
      NOeSHAG.Einsatz.arbeitVerlangbar ⟨2026, 6, 30⟩
        ⟨.ja, true, false, some ⟨2023, 7, 1⟩, true, 0, false, false, false, false, false, false, .nein⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich Schmerzengeld auf demselben Konto wie Ihr Erspartes. Zählt das Schmerzengeld für die Sozialhilfe als Vermögen?
    **Antwort:** Ja. In Niederösterreich bleibt es nur außer Betracht, wenn es klar getrennt angelegt ist und die Bank das bestätigt. Ein Schonvermögen bleibt Ihnen in jedem Fall. -/
theorem schmerzengeld_vermischt :
    NOeSHAG.Einsatz.einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 2000000, false⟩ = some 2000000 ∧
      NOeSHAG.Einsatz.einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 2000000, true⟩ = some 0 := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich nach dem Zuspruch der Sozialhilfe eine zumutbare Stelle abgelehnt und es nach einer Woche bereut. Endet die Kürzung damit?
    **Antwort:** Nein. In Niederösterreich wird die Sozialhilfe um die Hälfte gekürzt, mindestens drei Monate lang. Beginnt die Kürzung am 1. März 2026 und gibt es keine Sperre des Arbeitsmarktservice, läuft sie bis Ende Mai. -/
theorem weigerung_eine_woche :
    NOeSHAG.Kuerzung.kuerzungsende .arbeitskraft ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 8⟩ 0 = some ⟨2026, 6, 1⟩ ∧
      NOeSHAG.Kuerzung.gekuerzt ⟨2026, 2, 1⟩ true .arbeitskraft .ja 80000 = some 40000 := by decide +kernel

/-- **Frage:** Sie lehnen in Niederösterreich eine zumutbare Stelle ab, bevor Ihnen Sozialhilfe zugesprochen wurde. Wird Ihre Sozialhilfe um die Hälfte gekürzt?
    **Antwort:** Nein. In Niederösterreich trifft diese Kürzung nur Zeiträume, für die schon eine Leistung zugesprochen ist. Wer nicht arbeitsbereit ist, hat dann aber keinen Anspruch. -/
theorem vor_zuspruch :
    NOeSHAG.Kuerzung.kuerzungTrifft ⟨2026, 7, 1⟩ false .arbeitskraft .ja = some .nein := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich eine Sperre beim Arbeitslosengeld. Gleicht die Sozialhilfe das aus?
    **Antwort:** Nein. In Niederösterreich bekommen Sie höchstens so viel, wie Ihnen ohne die Sperre zustünde, außer die Arbeit darf von Ihnen gar nicht verlangt werden. Während der Sperre gelten Sie außerdem als nicht arbeitsbereit. -/
theorem ams_sperre :
    NOeSHAG.Kuerzung.beiAmsSperre ⟨2026, 7, 1⟩ false 100000 70000 0 = some 30000 ∧
      NOeSHAG.Kuerzung.beiAmsSperre ⟨2026, 7, 1⟩ true 100000 70000 0 = some 100000 := by decide +kernel

/-- **Frage:** Sie zahlen in Niederösterreich 500 Euro Miete, der Höchstbetrag für das Wohnen ist 400 Euro, und Sie bekommen 150 Euro Wohnzuschuss. Bleiben Ihnen nur 250 Euro Sozialhilfe für das Wohnen?
    **Antwort:** Ja. In Niederösterreich wird der Zuschuss vom Höchstbetrag abgezogen. Läge die Miete bei 300 Euro, würde der Zuschuss von den 300 Euro abgezogen. -/
theorem wohnzuschuss :
    NOeSHAG.Leistungen.wohnbetrag 40000 50000 15000 = 25000 := by decide

/-- **Frage:** Sie leben in Niederösterreich zu dritt als Erwachsene in einem Haushalt, niemand ist vom Arbeitseinsatz befreit. Bekommen Sie zusammen mehr als 175 Prozent des Richtsatzes an Geld?
    **Antwort:** Nein. In Niederösterreich wird dann anteilig auf 175 Prozent gekürzt. Bei sehr vielen Erwachsenen kann die Untergrenze je Person diesen Deckel überschreiten. -/
theorem drei_erwachsene :
    NOeSHAG.Deckel.summeMit (NOeSHAG.Deckel.faktor 1000 [⟨420, 280, false⟩, ⟨420, 280, false⟩, ⟨270, 180, false⟩])
      [⟨420, 280, false⟩, ⟨420, 280, false⟩, ⟨270, 180, false⟩] = 1750 := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich eine Behinderung, aber keinen Behindertenpass. Bekommen Sie den Zuschlag zur Sozialhilfe?
    **Antwort:** Nein. In Niederösterreich braucht der Zuschlag von 18 Prozent den Behindertenpass und gilt ab dessen Gültigkeit. -/
theorem zuschlag_ohne_pass :
    NOeSHAG.Leistungen.zuschlagBehinderung none ⟨2026, 7, 1⟩ = 0 := by decide

/-- **Frage:** Sie bekommen in Niederösterreich seit 1. März 2026 erstmals und ohne Unterbrechung Sozialhilfe und fangen am 1. April zu arbeiten an. Bleibt ein Teil des Lohns anrechnungsfrei?
    **Antwort:** Ja. In Niederösterreich bleiben 35 Prozent des Nettoeinkommens frei, höchstens zwölf Monate lang. Für eine gemeinnützige Hilfstätigkeit gilt das nicht. -/
theorem freibetrag_nach_einem_monat :
    NOeSHAG.Leistungen.freibetragBerechtigt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true false = some true ∧
      NOeSHAG.Leistungen.freibetrag 100000 12 = 35000 := by decide +kernel

/-- **Frage:** Ihre befristete Sozialhilfe in Niederösterreich lief am 31. März 2026 aus, den neuen Antrag stellen Sie am 4. Mai. Geht es ohne Lücke weiter?
    **Antwort:** Ja, wenn die Voraussetzungen weiter vorliegen und Sie die Verspätung nicht verschuldet haben. In Niederösterreich reicht dafür ein Antrag innerhalb von sechs Wochen nach dem Ende. -/
theorem verspaeteter_antrag :
    NOeSHAG.Leistungen.weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 4⟩ .ja .nein false = some .ja := by decide +kernel

/-- **Frage:** Sie sind in Niederösterreich vom 10. März bis 5. Mai 2026 im Spital, das die Krankenkasse bezahlt. Ruht Ihre Sozialhilfe für März?
    **Antwort:** Nein. In Niederösterreich ruht sie weder im Monat der Aufnahme noch im Monat der Entlassung. Für April ruht sie, außer beim Wohnen, wenn Sie bald wieder dort wohnen oder das Behalten der Wohnung wirtschaftlich sinnvoll ist. -/
theorem spital_maerz :
    NOeSHAG.Ruhen.ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (NOeSHAG.Ruhen.monatsZahl ⟨2026, 3, 1⟩) = some false ∧
      NOeSHAG.Ruhen.ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (NOeSHAG.Ruhen.monatsZahl ⟨2026, 4, 1⟩) = some true := by
  decide +kernel

/-- **Frage:** Sie waren in diesem Jahr zehn Tage im Ausland und bekommen Sozialhilfe in Niederösterreich. Ruht sie deshalb?
    **Antwort:** Nein, solange Sie im Kalenderjahr insgesamt nicht länger als zwei Wochen im Ausland sind. Werden es in Niederösterreich mehr, kann die Sozialhilfe ruhen. -/
theorem zehn_tage_ausland : NOeSHAG.Ruhen.ruhtAusland 10 10 = some .nein := by decide

end AustrianLawLean.Fragen.SozialhilfeNiederoesterreich
