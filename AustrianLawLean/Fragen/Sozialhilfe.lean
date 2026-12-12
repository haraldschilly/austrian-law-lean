import AustrianLawLean.SHGG.Bezugsberechtigung
import AustrianLawLean.SHGG.Hoechstsaetze
import AustrianLawLean.WMG.Mindeststandards
import AustrianLawLean.WMG.Anrechnung
import AustrianLawLean.WMG.Gesamtleistung
import AustrianLawLean.WWBG.Wohnbeihilfe

/-!
# Fragen: Sozialhilfe und Wohnbeihilfe

Beispielfragen an die Module von AP 37. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialhilfe

/-! ## Wer bekommt Sozialhilfe? -/

open SHGG.Bezugsberechtigung in
/-- **Frage:** Ich bin aus Serbien, lebe seit vier Jahren mit einer „Niederlassungsbewilligung“ dauerhaft in
    Österreich und brauche Geld zum Leben. Habe ich nach dem Sozialhilfe-Grundsatzgesetz Anspruch?
    **Antwort:** Nein, dauerhaft niedergelassene Fremde bekommen Sozialhilfe erst nach fünf Jahren
    rechtmäßigem Aufenthalt (§ 4 Abs 1 SHG-G); nach fünf Jahren wären Sie berechtigt. Vorher nur, wenn
    das Unions- oder Völkerrecht die Gleichstellung zwingend verlangt und das im Einzelfall festgestellt
    wurde. -/
theorem frage_vier_jahre_niedergelassen :
    pruefen { status := .fremder true 4 false } = .nichtBerechtigt ∧
    pruefen { status := .fremder true 5 false } = .berechtigt := by
  decide

open SHGG.Bezugsberechtigung in
/-- **Frage:** Ich habe in Österreich einen Asylantrag gestellt, das Verfahren läuft noch. Kann ich Sozialhilfe
    beantragen?
    **Antwort:** Nein, Asylwerber sind von der Sozialhilfe auszuschließen (§ 4 Abs 2 Z 2 SHG-G). Für sie gilt
    die Grundversorgung, die hier nicht modelliert ist. -/
theorem frage_asylwerber :
    pruefen { status := .asylwerber } = .ausgeschlossen := by
  decide

/-! ## Mindestsicherung in Wien -/

open WMG.Mindeststandards WMG.Anrechnung in
/-- **Frage:** Ich bin 30, lebe allein in Wien, habe weder Einkommen noch Vermögen und erfülle alle
    Voraussetzungen. Wie viel Wiener Mindestsicherung bekomme ich 2026 im Monat?
    **Antwort:** Ja, Sie haben Anspruch auf den Mindeststandard von 1 229,89 Euro im Monat; darin steckt ein
    Grundbetrag für das Wohnen von 307,47 Euro (WMG-VO 2026). -/
theorem frage_wien_alleinstehend :
    vo2026 .alleinstehend = 122989 ∧ grundbetrag2026 .alleinstehend = 30747 ∧
    anspruch {} (vo2026 .alleinstehend) 0 1 0 = .monatlich 122989 := by
  decide

open WMG.Mindeststandards WMG.Anrechnung in
/-- **Frage:** Ich bin alleinstehend in Wien und habe 8 000 Euro auf dem Sparbuch. Bekomme ich Wiener
    Mindestsicherung?
    **Antwort:** Nein, nicht sofort: Der Vermögensfreibetrag beträgt 7 379,34 Euro (das Sechsfache des
    Mindeststandards, WMG-VO 2026); die übersteigenden 620,66 Euro sind vorrangig einzusetzen (§ 12 WMG). Wie
    die Anrechnung im Einzelnen läuft, sagt das Modell nicht. -/
theorem frage_wien_ersparnisse :
    anspruch {} (vo2026 .alleinstehend) 0 1 800000 = .vermoegenUeberFreibetrag 62066 := by
  decide

open WMG.Mindeststandards WMG.Gesamtleistung in
/-- **Frage:** Ich lebe allein in Wien und bekomme 2026 Mindestsicherung. Mein angerechnetes Einkommen liegt 4,99 Euro unter
    dem Mindeststandard von 1 229,89 Euro, Mietbeihilfe steht mir keine zu. Bekomme ich die 4,99 Euro?
    **Antwort:** Nein, ein Anspruch besteht erst ab einem errechneten Mindestbetrag von fünf Euro im Monat (§ 4 Abs 2 WMG); liegt
    das Einkommen genau fünf Euro unter dem Mindeststandard, gibt es die fünf Euro. Im Modell sind Einkommen und Leistung
    zusammen der Mindeststandard, solange Leistung fließt; an der Schwelle kostet ein Cent mehr Einkommen 4,99 Euro. -/
theorem frage_wien_unter_fuenf_euro :
    ergebnis (vo2026 .alleinstehend) 122490 0 .offen = .keineLeistung ∧
    ergebnis (vo2026 .alleinstehend) 122489 0 .offen = .leistung 500 0 := by
  decide

open WMG.Mindeststandards WMG.Gesamtleistung in
/-- **Frage:** Ich lebe allein in Wien, mein angerechnetes Einkommen ist 1 224,89 Euro im Monat, meine Restmiete 700 Euro. Ich
    bekomme 5,00 Euro Mindestsicherung und 360,31 Euro Mietbeihilfe. Verliere ich die Mietbeihilfe, wenn mein Einkommen um fünf
    Euro auf 1 229,89 Euro steigt?
    **Antwort:** Ja, im Modell: Die Mietbeihilfe ist die Obergrenze von 667,78 Euro minus der Grundbetrag von 307,47 Euro. Mit
    1 229,89 Euro erreicht das Einkommen den Mindeststandard 2026; es gibt keine Leistung nach § 8 Abs 1 WMG und damit nach dem
    Wortlaut des § 9 Abs 2 WMG (`LWI40017912`: „Anspruchsberechtigt sind Bedarfsgemeinschaften, die eine Leistung nach § 8 Abs. 1 erhalten.“)
    auch keine Mietbeihilfe. Das Landesverwaltungsgericht Wien hat am 3. April 2026 so für ein Einkommen über dem
    Mindeststandard entschieden (VGW-141/086/2746/2026); für ein Einkommen genau in Höhe des Mindeststandards, wie hier, ist das
    keine Entscheidung, und ein Höchstgericht hat es nicht entschieden; es folgt aus dem Wortlaut und wird von § 4 Abs 1 WWBG
    („erreicht oder übersteigt“) mit den Erläuterungen dazu gestützt: Wer ein Einkommen genau in Höhe des Mindeststandards
    hat, soll statt der Mietbeihilfe Wohnbeihilfe beziehen. Dafür kommt Wohnbeihilfe in Frage (§ 4 Abs 1 WWBG; ob
    sie zusteht, hängt vom Haushaltseinkommen nach § 7 WWBG ab, das anders definiert ist als das angerechnete Einkommen). Zusammen mit dem
    Einkommen sind das 1 229,89 statt 1 590,20 Euro. -/
theorem frage_wien_mietbeihilfe_weg :
    WMG.Mietbeihilfe.mietbeihilfe true 70000 1 1 (grundbetrag2026 .alleinstehend)
      (WMG.Mietbeihilfe.obergrenze .alleinstehend) = 36031 ∧
    ergebnis (vo2026 .alleinstehend) 122489 36031 .offen = .leistung 500 36031 ∧
    ergebnis (vo2026 .alleinstehend) 122989 36031 .offen = .keineLeistung := by
  decide

open WMG.Mindeststandards WMG.Gesamtleistung in
/-- **Frage:** Ich lebe allein in Wien, mein angerechnetes Einkommen liegt 3,89 Euro unter dem Mindeststandard 2026, meine
    Mietbeihilfe würde 292,53 Euro betragen. Bekomme ich die 3,89 Euro und die Mietbeihilfe?
    **Antwort:** Offen. § 4 Abs 2 WMG (`LWI40012397`) lässt den Anspruch ab einem errechneten Mindestbetrag von fünf Euro „einschließlich
    Mietbeihilfe“ entstehen; zählt die Summe, gibt es 296,42 Euro. Verlangt man, dass schon die Leistung nach § 8 Abs 1 allein
    fünf Euro erreicht, damit eine Mietbeihilfe nach § 9 Abs 2 zusteht, gibt es nichts. Eine Entscheidung dazu ist nicht
    gefunden. -/
theorem frage_wien_mietbeihilfe_offen :
    ergebnis (vo2026 .alleinstehend) 122600 29253 .offen = .offen ∧
    (ergebnis (vo2026 .alleinstehend) 122600 29253 .ja).betrag = some 29642 ∧
    (ergebnis (vo2026 .alleinstehend) 122600 29253 .nein).betrag = some 0 := by
  decide

/-! ## Wohnbeihilfe in Wien -/

open WWBG.Wohnbeihilfe in
/-- **Frage:** Ich lebe allein in einer 50 Quadratmeter großen Wiener Mietwohnung (Hauptmietzins samt
    Betriebskosten und Steuer 650 Euro) und habe 1 500 Euro netto im Monat. Bekomme ich Wohnbeihilfe?
    **Antwort:** Ja, im Modell 166,57 Euro monatlich: anrechenbar sind höchstens 60 Quadratmeter mal 8,67 Euro
    (Richtwert 6,67 Euro plus zwei Euro, Stand der Annahme) gleich 520,20 Euro, zumutbar sind 353,63 Euro
    (§§ 6, 7 WWBG). Seit 1. April 2026 liegt der Wiener Richtwert um höchstens ein Prozent höher (§ 5 Abs 2
    RichtWG); der tatsächliche Betrag hängt vom aktuellen Richtwert ab. -/
theorem frage_wohnbeihilfe_allein :
    wohnbeihilfe {} {} { aufwand := 65000, flaeche := 50 } 122989 667 200 150000 false
      = .beihilfe 16657 := by
  decide +kernel

open WWBG.Wohnbeihilfe in
/-- **Frage:** Ich bekomme Wiener Mindestsicherung. Kann ich daneben Wohnbeihilfe beantragen?
    **Antwort:** Nein, für Zeiträume, in denen Leistungen nach dem Wiener Mindestsicherungsgesetz bezogen
    werden, besteht kein Anspruch auf Wohnbeihilfe (§ 3 Abs 5 WWBG); die Mietbeihilfe der Mindestsicherung
    deckt den Wohnbedarf ab. -/
theorem frage_wohnbeihilfe_neben_mindestsicherung :
    wohnbeihilfe { keinHeimKeinMindestsicherungsbezug := false } {} { aufwand := 65000, flaeche := 50 }
      122989 667 200 150000 false = .nichtAnspruchsberechtigt := by
  decide +kernel

/-! ## Höchstgrenze für Haushalte -/

open SHGG.Hoechstsaetze in
/-- **Frage:** Drei Erwachsene wohnen in einer Haushaltsgemeinschaft und beziehen Sozialhilfe. Darf das Land
    ihnen zusammen mehr als 175 Prozent des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende
    auszahlen?
    **Antwort:** Nein, die Summe der Geldleistungen an die Volljährigen einer Haushaltsgemeinschaft ist mit
    175 Prozent begrenzt (§ 5 Abs 4 SHG-G); die Einzelsätze (70, 70 und 45 Prozent) ergäben 185 Prozent und
    werden anteilig gekürzt. -/
theorem frage_drei_erwachsene_deckel :
    promilleErwachsene 3 = 1850 ∧ gedeckelt 100000 (hoechstsatz 100000 3 false 0 0) = 175000 := by
  decide

end AustrianLawLean.Fragen.Sozialhilfe
