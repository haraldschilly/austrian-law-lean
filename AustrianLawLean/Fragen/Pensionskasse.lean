import AustrianLawLean.PKG.Abfindung
import AustrianLawLean.PKG.Gemeinschaft
import AustrianLawLean.PKG.Kuendigung
import AustrianLawLean.PKG.Information
import AustrianLawLean.PKG.Kosten
import AustrianLawLean.PKG.Standardprodukt

/-!
# Fragen: Pensionskasse

Beispielfragen an die Module von AP 168 (Pensionskassengesetz, PKG). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Beträge wie 9 300 Euro, 300 Euro und 100 Euro sind **Grundbeträge** des Gesetzes; der geltende, valorisierte Wert
steht in einer Kundmachung der FMA, die das Modell nicht kennt. Fragen mit Zahlen rechnen deshalb mit dem Grundbetrag oder
mit der Fassung ab 2028 (20 000 Euro). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pensionskasse

/-! ## Abfindung einer kleinen Pension -/

open PKG.Abfindung in
/-- **Frage:** Ab 2028 hat meine künftige Pension einen Barwert von 15 000,00 Euro, den mein Arbeitgeber finanziert hat, und
    10 000,00 Euro stammen aus meinen Eigenbeiträgen. Kann ich sie abfinden lassen, wenn die Grenze 20 000,00 Euro beträgt?
    **Antwort:** Ja, in der Lesart des Modells zählen ab 2028 nur die Beiträge des Arbeitgebers (15 000,00 Euro, § 1 Abs 2 Z 1
    PKG in der Fassung ab 2028). Zum Vergleich, bei derselben (nur angenommenen) Grenze: Nach der Fassung bis 2027 zählte der
    Gesamtbarwert von 25 000,00 Euro, und die Abfindung wäre unzulässig. Die Grenze von 20 000,00 Euro ist der Grundbetrag ab 2028;
    der Betrag, der bis 2027 gilt (Grundbetrag 9 300 Euro, valorisiert), steht in einer Kundmachung der FMA, die das Modell nicht
    kennt (`fassung2028_gegen_2026`). -/
theorem frage_abfindung_eigenbeitraege :
    abfindung2028 grenze2028 false ⟨1500000, 1000000⟩ false false = .zulaessigBarwertGrenze ∧
    abfindung2027 (some 2000000) ⟨1500000, 1000000⟩ false false = .unzulaessig := by
  decide

/-! ## Wechsel in eine andere Veranlagungs- und Risikogemeinschaft -/

open PKG.Gemeinschaft in
/-- **Frage:** Ich war bei meiner Pensionskasse schon dreimal in eine andere Veranlagungs- und Risikogemeinschaft gewechselt
    (Sub-VG zählen mit). Darf ich bis Ende 2027 noch ein viertes Mal wechseln, wenn der Pensionskassenvertrag das Wechseln
    vorsieht und ich nachweislich informiert wurde? **Antwort:** Nein, höchstens drei Wechsel (§ 12 Abs 7 Z 2 PKG); bis 2027
    zählen Wechsel der VRG und der Sub-VG gleich, ab 2028 nur noch die VRG-Wechsel (`subvg_beliebig_oft_2028`). Eine
    Voraussetzung, die das Modell nicht prüft: ob die Zusage eine unbeschränkte Nachschusspflicht des Arbeitgebers hat. -/
theorem frage_wechsel_vierter :
    wechsel .bis2027 false .andereVRG 3 true true true = .unzulaessigZuOft ∧
    wechsel .ab2028 false .andereSubVG 3 true true true = .zulaessig := by
  decide

/-! ## Kündigung des Pensionskassenvertrags -/

open PKG.Kuendigung in
/-- **Frage:** Mein Arbeitgeber kündigt den Pensionskassenvertrag mit Zugang am 15. März 2027; das Geschäftsjahr der
    Pensionskasse endet am 31. Dezember. Wirkt die Kündigung erst zum 31. Dezember 2028? **Antwort:** Ja, die Frist von einem
    Jahr endet am 15. März 2028, die Kündigung wirkt zum ersten Bilanzstichtag danach, dem 31. Dezember 2028 (§ 17 Abs 2
    PKG; Fristende nach § 902 ABGB, Modellannahme). Bei Zugang am 31. Dezember 2026 wäre es der 31. Dezember 2027
    (`kuendigung_grenze`). -/
theorem frage_kuendigung_bilanzstichtag :
    kuendigungWirksam ⟨2027, 3, 15⟩ 12 31 = ⟨2028, 12, 31⟩ ∧ kuendigungWirksam ⟨2026, 12, 31⟩ 12 31 = ⟨2027, 12, 31⟩ := by
  decide

/-! ## Kürzung der Pension -/

open PKG.Information in
/-- **Frage:** Meine Pensionskasse hat mir am 15. Jänner 2027 mitgeteilt, dass sie meine Pension kürzt. Darf die Kürzung
    schon für den April 2027 wirken? **Antwort:** Nein, in der Lesart des Modells erst für Zeiträume nach dem Ende des dritten
    Monats nach der Information, also ab 1. Mai 2027 (§ 19 Abs 4 PKG); ob mit „Ende des dritten Monats“ der Monatsletzte des
    dritten Monats nach der Information gemeint ist, ist eine Lesart (Issue-Kandidat, keine Rechtsprechung dazu). -/
theorem frage_kuerzung :
    kuerzungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 4, 30⟩ = false ∧ kuerzungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 5, 1⟩ = true := by
  decide

/-! ## Kosten bei der Übertragung -/

open PKG.Kosten in
/-- **Frage:** Ich scheide aus und die Pensionskasse berechnet für die Übertragung meines Unverfallbarkeitsbetrags von
    12 345,60 Euro einen Kostenbeitrag. Darf er 123,45 Euro betragen, wenn der Höchstbetrag der Grundbetrag von 300 Euro ist?
    **Antwort:** Ja, höchstens 1,0 vH des Betrags, abgerundet auf ganze Cent: 123,45 Euro (§ 16a Abs 2 PKG); mehr als 300 Euro
    wären es erst ab 30 000,00 Euro Unverfallbarkeitsbetrag. 300 Euro ist der Grundbetrag; den geltenden valorisierten
    Höchstbetrag kennt das Modell nicht (`kostenbeitrag_ub_grenze`). -/
theorem frage_kostenbeitrag :
    hoechstKostenbeitragUnverfallbarkeit (some grundbetragUnverfallbarkeitCent) 1234560 = some 12345 ∧
    hoechstKostenbeitragUnverfallbarkeit (some grundbetragUnverfallbarkeitCent) 3000100 = some 30000 := by
  decide

open PKG.Standardprodukt in
/-- **Frage:** Ab 1. Jänner 2028 gibt es ein Standardprodukt zur Übertragung von Vorsorgeansprüchen. Kann ich meine
    Abfertigung schon mit einer Beendigung meines Arbeitsverhältnisses am 31. Dezember 2027 kostenfrei dorthin übertragen?
    **Antwort:** Nein, in der Lesart des Modells: der Rechtsanspruch nach § 17 Abs 4 BMSVG in der Fassung ab 2028 besteht bei einer
    Beendigung ab dem 1. Jänner 2028 (und nicht in den Fällen des § 14 Abs 2 BMSVG; die Übertragung ist freiwillig,
    `anspruch_uebertragung_stichtag`). § 73 Abs 43 BMSVG nennt nur den 1. Jänner 2028 als Inkrafttreten, eine Übergangsregel
    steht dort nicht; ob eine Beendigung am 31. Dezember 2027 mit Verfügungsfrist in 2028 erfasst ist, bleibt offen. Die
    bis 2027 geltende Überweisung an eine Pensionskasse, bei der man schon Berechtigter ist (§ 17 Abs 1 Z 4 lit b BMSVG), bleibt
    davon unberührt. -/
theorem frage_standardprodukt :
    anspruchUebertragung ⟨2027, 12, 31⟩ false = false ∧ anspruchUebertragung ⟨2028, 1, 1⟩ false = true := by
  decide

end AustrianLawLean.Fragen.Pensionskasse
