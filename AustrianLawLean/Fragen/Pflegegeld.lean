import AustrianLawLean.BPGG.Einstufung
import AustrianLawLean.BPGG.Anpassung

/-!
# Fragen: Pflegegeld

Beispielfragen an die Module `BPGG/Einstufung.lean` und `BPGG/Anpassung.lean`. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pflegegeld

/-! ## Pflegegeld: Einstufung, Zuschläge und jährliche Anpassung -/

open BPGG.Pflegegeld BPGG.Einstufung in
/-- **Frage:** Meine Mutter (78) kommt bei Körperpflege, Essen und Anziehen allein zurecht. Sie braucht aber
    Hilfe beim Einkaufen, Putzen, Wäschewaschen, Heizen und bei Wegen außer Haus. Bekommt sie dafür
    Pflegegeld?
    **Antwort:** Nein. Die Einstufungsverordnung rechnet für jede dieser fünf Hilfsverrichtungen fix zehn
    Stunden im Monat (§ 2 Abs 3 EinstV), zusammen 50 Stunden; Stufe 1 verlangt mehr als 65 Stunden (§ 4
    Abs 2 BPGG). Erst wenn mehr als 15 Stunden Betreuung im Monat dazukommen (etwa beim Anziehen), reicht es
    für Stufe 1. Annahmen: Die Begutachtung stellt keine Betreuung fest, und es gibt weder einen
    Erschwerniszuschlag (etwa bei Demenz) noch eine Mindesteinstufung (etwa bei Blindheit); mit diesen kann
    es anders ausgehen. -/
theorem frage_nur_hilfe :
    stufe { minutenMonat := hilfeMinuten alleHilfe } = .keine ∧
    stufe { minutenMonat := stunden 15 + 1 + hilfeMinuten alleHilfe } = .s1 := by
  decide

open BPGG.Pflegegeld BPGG.Einstufung in
/-- **Frage:** Mein Vater hat Demenz. Das Gutachten stellt ohne Zuschläge 80 Stunden Pflegebedarf im Monat
    fest und bejaht, dass sich seine Defizite in Summe als schwere Verhaltensstörung äußern. Bekommt er mehr
    als Stufe 1?
    **Antwort:** Ja. Ab dem 15. Geburtstag kommen bei einer schweren geistigen oder psychischen Behinderung,
    insbesondere einer Demenz, 45 Stunden Erschwerniszuschlag dazu (§ 4 Abs 5 und 6 BPGG, § 1 Abs 6 EinstV).
    Mit 125 Stunden ist das Stufe 3. Bleibt die Verhaltensstörung offen, liegt die Stufe im Modell zwischen
    1 und 3. -/
theorem frage_demenz_zuschlag :
    einstufen (demenzFall .ja) = .fest .s3 ∧ einstufen (demenzFall .offen) = .offen .s1 .s3 := by
  decide

open BPGG.Pflegegeld BPGG.Einstufung in
/-- **Frage:** Unsere Tochter hat zwei schwere, voneinander unabhängige Funktionseinschränkungen und wird
    bald 15. Ihr Pflegebedarf ohne Zuschlag bleibt bei 100 Stunden im Monat. Kann das Pflegegeld mit dem
    15. Geburtstag sinken?
    **Antwort:** Ja, im Modell. Bis zum 15. Geburtstag zählen 75 Stunden Erschwerniszuschlag (§ 8
    Kinder-EinstV), zusammen 175 Stunden, Stufe 4. Ab dann gibt es nur noch den Zuschlag von 45 Stunden, und
    nur bei einer schweren Verhaltensstörung (§ 1 Abs 6 EinstV): Stufe 3, ohne sie Stufe 2. Annahme: Der Grundbedarf
    bleibt gleich; mit 15 endet aber auch der Abzug des natürlichen Pflegebedarfs nach der
    Kinder-Einstufungsverordnung, der Grundbedarf kann also steigen. -/
theorem frage_fuenfzehnter_geburtstag :
    einstufen (jugendFall 14 .nein) = .fest .s4 ∧ einstufen (jugendFall 15 .ja) = .fest .s3 ∧
    einstufen (jugendFall 15 .nein) = .fest .s2 := by
  decide

open BPGG.Pflegegeld BPGG.Einstufung in
/-- **Frage:** Ich bin blind (Visus 1/60). Das Gutachten stellt 150 Stunden Pflegebedarf im Monat und einen
    außergewöhnlichen Pflegeaufwand fest. Werden die 150 Stunden zur Mindesteinstufung für Blinde (Stufe 4)
    dazugezählt, sodass ich über 180 Stunden und damit auf Stufe 5 komme?
    **Antwort:** Nein. Blinde Personen haben mindestens Stufe 4 (§ 4a Abs 5 BPGG). Ergibt die Beurteilung nach
    § 4 eine höhere Stufe, gebührt diese (§ 4a Abs 7); eine Addition der Stunden zur Mindesteinstufung ist
    nach den Gesetzesmaterialien, die der OGH in RS0113680 wiedergibt, nicht zulässig; mehr als Stufe 4 gibt es nur
    mit mehr als 180 Stunden und den weiteren Merkmalen der Stufen 5 bis 7 (RS0113661, zum Wiener Recht). 150 Stunden ergeben nach § 4 Stufe 3 (Stufe 5 verlangt mehr als
    180 Stunden), es bleibt also bei Stufe 4; die verbotene Addition hätte Stufe 5 ergeben. -/
theorem frage_blind_keine_addition :
    einstufen (erwachsen { minutenMonat := stunden 150, ausserordentlicherAufwand := true }
      blinderBefund) = .fest .s4 ∧
    additionGegenprobe { minutenMonat := stunden 150, ausserordentlicherAufwand := true } 4 = .s5 := by
  decide

open BPGG.Pflegegeld BPGG.Einstufung in
/-- **Frage:** Unser Sohn ist zwei Jahre alt und blind. Bekommt er schon wegen der Blindheit mindestens
    Stufe 4?
    **Antwort:** Nein, nach der Rechtsprechung nicht. § 4a Abs 5 BPGG nennt kein Mindestalter, aber der OGH
    stellt bei Kindern vor dem dritten Geburtstag nur auf den konkreten Pflegebedarf ab, nicht auf eine
    Diagnose (RS0113004, zuletzt 2026). Ab dem dritten Geburtstag gilt die Mindeststufe 4. -/
theorem frage_blindes_kleinkind :
    mindestAus 2 blinderBefund false false = 0 ∧ mindestAus 3 blinderBefund false false = 4 := by
  decide

open BPGG.Anpassung in
/-- **Frage:** Das Pflegegeld der Stufe 3 beträgt 2026 monatlich 592,60 Euro. Steigt es 2027 auf mehr als
    610 Euro?
    **Antwort:** Ja, nach der Rechnung des § 5 Abs 2 BPGG voraussichtlich (festgestellt ist der Betrag noch nicht): 592,60 Euro mal dem Anpassungsfaktor 1,034 für
    2027 (BGBl. II Nr. 308/2026), auf volle 10 Cent gerundet (§ 18 Abs 4), ergibt 612,70 Euro. Festgestellt
    wird der Betrag erst durch die Verordnung nach § 5 Abs 3, die am 10. Dezember 2026 noch nicht
    kundgemacht war. -/
theorem frage_pflegegeld_2027 :
    anpassen 1034 59260 = 61270 ∧ 61000 < anpassen 1034 59260 := by
  decide

end AustrianLawLean.Fragen.Pflegegeld
