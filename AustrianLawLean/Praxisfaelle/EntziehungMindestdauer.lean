import AustrianLawLean.StVO.Geschwindigkeit

/-!
# Praxisfall 11: Entziehung der Lenkberechtigung nach der zweiten Raserei binnen vier Jahren, Mindestdauer drei Monate, ausgesprochen zwölf

Der VwGH weist die Revision gegen die Entziehung für zwölf Monate zurück: Die Mindestentziehungsdauer beträgt drei Monate (zweite Geschwindigkeitsüberschreitung nach § 7 Abs 3 Z 4 FSG binnen vier Jahren), und die Prognose von zwölf Monaten ist nach dem VwGH nicht unvertretbar (Randzahl 20). Das Modell kommt auf dieselben Zahlen; die Prognose ist Parameter.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ra 2025/11/0054, 8. 7. 2026 (Beschluss, Zurückweisung der Revision)
* **ECLI:** ECLI:AT:VWGH:2026:RA2025110054.L00
* **RIS-Dokumentnummer:** JWT_2025110054_20260708L00
* **Angewandter Rechtssatz:** Stammrechtssatz VwGH Ra 2023/11/0148, 16. 12. 2025, RS 1 (`ECLI:AT:VWGH:2025:RA2023110148.L01`); gleichlautend Ra 2025/11/0054, 8. 7. 2026 (`…L01`); die Entscheidung verweist auf ständige Rechtsprechung (Ra 2023/11/0148, Ro 2025/11/0004, Ra 2021/11/0059, Ra 2023/11/0135, Ra 2026/01/0011). Wortlaut: „Die Behörde hat bei Vorliegen der in § 26 Abs. 1 bis 3 FSG umschriebenen Voraussetzungen - unter Entfall der gemäß § 7 Abs. 4 FSG sonst vorgesehenen Wertung - jedenfalls eine Entziehung der Lenkberechtigung für den jeweils vorgesehenen fixen Zeitraum oder Mindestzeitraum auszusprechen“. Und: „[…] die Behörde darf über eine solche Mindestentziehungszeit nur insoweit hinausgehen, als der Betreffende noch im maßgeblichen Entscheidungszeitpunkt für einen die Mindestentziehungsdauer überschreitenden Zeitraum verkehrsunzuverlässig ist“.
* **Tragende Stelle (RIS-Volltext, Randzahl 20):** „Im Revisionsfall hatte das Verwaltungsgericht nach § 26 Abs. 3 zweiter Satz FSG von einer Mindestentziehungsdauer von drei Monaten auszugehen, da die für die gegenständliche Entziehung anlassgebende am 2. November 2024 begangene Übertretung iSd § 7 Abs. 3 Z 4 FSG den unbestrittenen Feststellungen zufolge die zweite innerhalb von vier Jahren war.“

## Sachverhalt

Person A lenkte am 2. November 2024 außerhalb des Ortsgebiets einen Pkw und überschritt die zulässige Höchstgeschwindigkeit von 100 km/h um 54 km/h; die Überschreitung wurde durch Lasermessung festgestellt (rechtskräftige Bestrafung nach § 99 Abs 2e StVO). Person A war am 21. Oktober 2022 wegen einer gleichartigen Übertretung (im Ortsgebiet um mehr als 40 km/h) bestraft worden; diese Übertretung liegt innerhalb von vier Jahren vor der Tat vom 2. November 2024. Weitere Qualifikationen nach § 26 Abs 3 FSG liegen nicht vor, ein Alkoholdelikt gehört nicht zum Sachverhalt.

## Wertungen des Gerichts

* Die Behörde und das Landesverwaltungsgericht prognostizierten, dass Person A erst zwölf Monate ab dem vorläufigen Führerscheinentzug am 2. November 2024 (bis 2. November 2025) wieder verkehrszuverlässig sein wird; Grundlagen sind weitere einschlägige Übertretungen, erneutes Fehlverhalten zwei Tage nach der Abnahme des Führerscheins und der persönliche Eindruck in der mündlichen Verhandlung (Randzahlen 9 und 20). Der VwGH hält das für vertretbar (Randzahl 20). Im Modell: `prognoseMonate := 12`.
* Die Prognose ist Rechtsfrage, die Gesamtabwägung ist Einzelfall (Randzahlen 19 und 21); das Modell nimmt sie als Parameter.

## Ergebnis

Spruch: Die Revision wird zurückgewiesen (Beschluss nach § 34 VwGG); es bleibt bei der Entziehung der Lenkberechtigung für zwölf Monate, weil die Revision keine Unvertretbarkeit der Prognose aufzeigt. Modell: Aus 54 km/h außerorts, Lasermessung und einer früheren, nicht qualifizierten Übertretung binnen vier Jahren folgt die Mindestdauer von drei Monaten (`Entziehung.dauer (.mindestens 3)`); mit der Prognose von zwölf Monaten ergibt `ausgesprocheneDauer` zwölf Monate. Übereinstimmung. Gegenstück: Bei Prognose null Monate bleibt es bei den drei Monaten, und ohne frühere Übertretung wäre die Dauer nach dem Modell ein Monat (fix).

## Verwendete Module

* `AustrianLawLean.StVO.Geschwindigkeit`: `Strassenart`, `Umstaende`, `entziehung`, `Entziehung`
* `AustrianLawLean.FSG.Entziehung`: `EntziehungsDauer`, `ausgesprocheneDauer`

## Nicht nachgerechnet

* Dass die Tat von 2022 und die Wiederholung im Vierjahreszeitraum liegen (Eingabe `fruehereZ4BinnenVierJahren`), die Bindung an die rechtskräftige Bestrafung und die Frage, ob eine bindende Strafentscheidung für die zweite Fahrt am 4. 11. 2024 (Lenken trotz abgenommenen Führerscheins) nötig ist (Randzahlen 22 und 23).
* Die Begleitmaßnahmen (erweiterte Nachschulung, verkehrspsychologische Stellungnahme, amtsärztliches Gutachten), die Berechnung des Fristbeginns ab Abnahme des Führerscheins und die Entziehungen vor 2022.
* Die Frage der Doppelverwertung der Vorstrafe: Das Gericht verneint sie (Randzahl 20); im Modell steigt nur die Mindestdauer wegen der Wiederholung, die Prognose ist ein getrennter Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.EntziehungMindestdauer

open AustrianLawLean.StVO.Geschwindigkeit AustrianLawLean.FSG.Entziehung

/-- Die Umstände der Tat vom 2. November 2024: technisch gemessen, eine frühere gleichartige, nicht qualifizierte Übertretung binnen vier Jahren, kein Alkoholdelikt. -/
def umstaende : Umstaende :=
  { gemessenErstmals with technischGemessen := true, fruehereZ4BinnenVierJahren := some false }

/-- Die Überschreitung in km/h auf der Freilandstraße mit 100 km/h (Lasermessung). -/
def ueberschreitung : Nat := 54

/-- **Frage:** Person A überschreitet außerhalb des Ortsgebiets die erlaubten 100 km/h um 54 km/h (Lasermessung) und hatte binnen vier Jahren schon eine gleichartige, nicht qualifizierte Übertretung. Beträgt die Mindestentziehung drei Monate, und wird bei einer Prognose von zwölf Monaten genau zwölf Monate entzogen? **Antwort:** Ja, mindestens drei Monate, und bei der Prognose von zwölf Monaten genau zwölf (die Mindestdauer nach dem VwGH in Ra 2025/11/0054, Randzahl 20; die zwölf Monate hat das Landesverwaltungsgericht prognostiziert und der VwGH nicht als unvertretbar beanstandet; das Modell kommt zu denselben Zahlen). -/
theorem entziehung_wie_entschieden :
    entziehung .freilandstrasse ueberschreitung umstaende = Entziehung.dauer (EntziehungsDauer.mindestens 3) ∧
    ausgesprocheneDauer (EntziehungsDauer.mindestens 3) 12 = some 12 := by
  decide

/-- **Frage:** Wäre die Entziehung bei einer Prognose von null Monaten bei drei Monaten geblieben, und wäre sie bei erstmaliger Übertretung gleicher Höhe ein Monat fix gewesen? **Antwort:** Ja, bei Prognose null Monate drei Monate (die Mindestdauer wird jedenfalls ausgesprochen), bei erstmaliger Übertretung ohne Qualifikation ein Monat fix (Gegenstück zur Entscheidung Ra 2025/11/0054, dort ist die Wiederholung der Grund der Mindestdauer von drei Monaten). -/
theorem entziehung_gegenstueck :
    ausgesprocheneDauer (EntziehungsDauer.mindestens 3) 0 = some 3 ∧
    entziehung .freilandstrasse ueberschreitung { gemessenErstmals with technischGemessen := true } =
      Entziehung.dauer (EntziehungsDauer.fix 1) := by
  decide

end AustrianLawLean.Praxisfaelle.EntziehungMindestdauer
