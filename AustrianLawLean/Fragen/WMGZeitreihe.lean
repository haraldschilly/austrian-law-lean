import AustrianLawLean.WMG.Zeitreihe

/-!
# Fragen: Wiener Mindestsicherung 2017 bis 2026

Beispielfragen an das Modul von AP 161 (`WMG/Zeitreihe.lean`). Die Antworten gelten im Modell (siehe Dateikopf des Moduls).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WMGZeitreihe

/-! ## Mindeststandards im Lauf der Jahre -/

open WMG.Zeitreihe in
/-- **Frage:** Ich bin über 25, lebe allein in Wien und beziehe seit 2017 Mindestsicherung. Ist mein Mindeststandard seither
    jedes Jahr gestiegen?
    **Antwort:** Ja, von 844,46 Euro im Jahr 2017 auf 1 229,89 Euro im Jahr 2026, in jedem Jahr ein Stück; 2026 aber nur um
    1,7 Prozent. -/
theorem frage_alleinstehend_jedes_jahr_mehr :
    jahrespaare.all (fun p => steigt (wert p.1 .alleinstehend) (wert p.2 .alleinstehend)) = true ∧
    wert 2017 .alleinstehend = some 84446 ∧ wert 2026 .alleinstehend = some 122989 := by
  decide

open WMG.Zeitreihe in
/-- **Frage:** Wir sind ein Paar (beide über 25) und haben 2023 je 790,23 Euro Mindeststandard bekommen. Haben wir 2024 weniger
    bekommen, weil der Prozentsatz für Paare von 75 auf 70 Prozent gesenkt wurde?
    **Antwort:** Nein, der Betrag je Person stieg 2024 auf 809,09 Euro. Der Prozentsatz sank zwar (70 statt 75 Prozent), aber vom
    höheren Mindeststandard der Alleinstehenden (1 155,84 statt 1 053,64 Euro). -/
theorem frage_paar_2024_nicht_weniger :
    wert 2023 .paar = some 79023 ∧ wert 2024 .paar = some 80909 ∧
    steigt (wert 2023 .paar) (wert 2024 .paar) = true ∧
    wert 2023 .alleinstehend = some 105364 ∧ wert 2024 .alleinstehend = some 115584 := by
  decide

open WMG.Zeitreihe in
/-- **Frage:** Ich bin 30 und wohne mit anderen Erwachsenen in einer Wohngemeinschaft in Wien. Bekomme ich 2026 mindestens so
    viel Mindeststandard wie 2025?
    **Antwort:** Nein, weniger: Die Verordnung 2025 nennt die Wohngemeinschaft nicht; es gilt die Zeile der Alleinstehenden mit
    1 209,01 Euro, weil nach § 8 Abs 2 Z 1 lit a WMG Alleinstehende die Volljährigen einer Bedarfsgemeinschaft nach § 7 Abs 2 Z 1
    sind und diese auch die Wohngemeinschaft umfasst. 2026 gibt es für
    Wohngemeinschaften eine eigene Zeile mit 860,92 Euro, also 348,09 Euro im Monat weniger. -/
theorem frage_wg_2026_weniger :
    wert 2025 .wohngemeinschaft = some 120901 ∧ wert 2026 .wohngemeinschaft = some 86092 ∧
    steigt (wert 2025 .wohngemeinschaft) (wert 2026 .wohngemeinschaft) = false ∧ 120901 - 86092 = 34809 := by
  decide

/-! ## Vergleich mit der Ausgleichszulage und dem Höchstsatz -/

open WMG.Zeitreihe in
/-- **Frage:** Die Ausgleichszulage (Richtsatz für Alleinstehende) stieg 2026 um 2,7 Prozent. Ist die Wiener Mindestsicherung für
    Alleinstehende 2026 gleich stark gestiegen?
    **Antwort:** Nein, nur um 1,7 Prozent (von 1 209,01 auf 1 229,89 Euro): Der Richtsatz stieg von 1 273,99 auf 1 308,39 Euro,
    der Abzug für die Krankenversicherung von 64,98 auf 78,50 Euro. § 8 Abs 6 Satz 1 WMG sagt, der Mindeststandard erhöhe
    sich „mit dem gleichen Prozentsatz wie der Ausgleichszulagenrichtsatz“; ob der Abzug vorgeht, ist offen (siehe Modul). -/
theorem frage_2026_wie_richtsatz :
    promillePlus 120901 122989 = 17 ∧ promillePlus 127399 130839 = 27 ∧
    richtsatz 2025 = some 127399 ∧ richtsatz 2026 = some 130839 ∧ kvAbzug 2025 = some 6498 ∧ kvAbzug 2026 = some 7850 := by
  decide

open WMG.Mindeststandards WMG.Zeitreihe in
/-- **Frage:** Wir sind ein Paar in Wien. Lag unser Mindeststandard 2021 über dem Höchstsatz, den das Sozialhilfe-Grundsatzgesetz
    für Personen in Haushaltsgemeinschaft vorsieht (70 Prozent)?
    **Antwort:** Ja, im Zahlenvergleich: 712,10 Euro je Person gegenüber 664,62 Euro (70 Prozent von 949,46 Euro). Den Absatz der
    Verordnung mit diesem Betrag hat der Verfassungsgerichtshof aufgehoben (VfGH G 270/2022); wie sich das auf Leistungen für
    2021 auswirkt, ist nicht modelliert. -/
theorem frage_paar_2021_ueber_hoechstsatz :
    wert 2021 .paar = some 71210 ∧ rund 94946 700 = 66462 ∧
    ueberHoechstsatz true .paar hoechstPaarPromille 2021 = some true := by
  decide

end AustrianLawLean.Fragen.WMGZeitreihe
