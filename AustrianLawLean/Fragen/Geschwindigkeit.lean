import AustrianLawLean.StVO.Geschwindigkeit

/-!
# Fragen: Zu schnell gefahren

Beispielfragen an `StVO/Geschwindigkeit.lean`: Strafstufen des § 99 StVO, Entziehung der Lenkberechtigung nach §§ 7 und 26
FSG und schwere Verstöße in der Probezeit nach § 4 FSG. Die Antworten gelten im Modell (siehe Dateikopf des Moduls), für eine
erste Übertretung ohne Alkohol, wenn nichts anderes steht. „Führerschein weg“ heißt: Die Lenkberechtigung ist zu entziehen;
ausgesprochen wird die Entziehung nach § 26 Abs 3 FSG erst, wenn das Strafverfahren in erster Instanz durch Strafbescheid
abgeschlossen ist (§ 26 Abs 4 FSG). Die genannten Geschwindigkeiten sind die festgestellten, nach Abzug einer Messtoleranz
(Messtoleranzen sind nicht modelliert). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Geschwindigkeit

/-! ## Zu schnell gefahren -/

open StVO.Geschwindigkeit in
/-- **Frage:** Ich bin im Ortsgebiet mit 90 km/h statt 50 km/h geblitzt worden, zum ersten Mal und nüchtern. Ist der Führerschein weg?
    **Antwort:** Nein, wenn keine besonderen Umstände dazukommen (etwa Schule, Schutzweg, Hauseinfahrten; Wertung nach § 7 Abs 3 Z 3 FSG verneint): 40 km/h zu schnell sind eine Übertretung nach § 99 Abs 2d StVO (200 bis 5000 Euro), aber noch keine bestimmte Tatsache nach § 7 Abs 3 Z 4 FSG, die verlangt „mehr als 40 km/h“. Mit 91 km/h wären es § 99 Abs 2e StVO (400 bis 6000 Euro) und ein Monat Entziehung (§ 26 Abs 3 Z 1 FSG). -/
theorem frage_ortsgebiet_90 :
    zulaessig .ortsgebiet = 50 ∧
    strafstufe .ortsgebiet 40 = .abs2d ∧ strafrahmen .abs2d = (200, 5000) ∧
    entziehungMitWertung .ortsgebiet 40 gemessenErstmals .nein = .fest .keineBestimmteTatsache ∧
    strafstufe .ortsgebiet 41 = .abs2e ∧ strafrahmen .abs2e = (400, 6000) ∧
    entziehungMitWertung .ortsgebiet 41 gemessenErstmals .nein = .fest (.dauer (.fix 1)) := by
  decide

open StVO.Geschwindigkeit in
/-- **Frage:** In einer Zone mit 30 km/h (verordnet, im Ortsgebiet) bin ich mit 71 km/h gemessen worden, zum ersten Mal und nüchtern. Ist der Führerschein weg?
    **Antwort:** Ja, die Lenkberechtigung ist für einen Monat zu entziehen, wenn keine besonderen Umstände nach § 7 Abs 3 Z 3 FSG dazukommen: Maßgeblich ist die jeweils zulässige Höchstgeschwindigkeit, hier 30 km/h, also 41 km/h zu schnell, § 99 Abs 2e StVO und § 7 Abs 3 Z 4 FSG. Mit 70 km/h (40 zu schnell) wäre es nur § 99 Abs 2d StVO ohne Entziehung. -/
theorem frage_dreissiger_zone :
    zulaessig .ortsgebiet (some 30) = 30 ∧
    strafstufe .ortsgebiet (71 - zulaessig .ortsgebiet (some 30)) = .abs2e ∧
    entziehungMitWertung .ortsgebiet (71 - zulaessig .ortsgebiet (some 30)) gemessenErstmals .nein = .fest (.dauer (.fix 1)) ∧
    strafstufe .ortsgebiet (70 - zulaessig .ortsgebiet (some 30)) = .abs2d ∧
    entziehungMitWertung .ortsgebiet (70 - zulaessig .ortsgebiet (some 30)) gemessenErstmals .nein = .fest .keineBestimmteTatsache := by
  decide

open StVO.Geschwindigkeit in
/-- **Frage:** Auf der Autobahn bin ich mit 180 km/h statt 130 km/h geblitzt worden. Verliere ich den Führerschein?
    **Antwort:** Nein, wenn keine besonderen Umstände nach § 7 Abs 3 Z 3 FSG dazukommen: Außerhalb des Ortsgebiets liegt die Schwelle bei „mehr als 50 km/h“; 50 km/h zu schnell sind § 99 Abs 2d StVO. Bei 181 km/h wären es § 99 Abs 2e StVO und ein Monat Entziehung, bei 201 km/h (71 zu schnell) § 99 Abs 2f StVO und mindestens drei Monate (§ 26 Abs 3 Z 2 FSG). -/
theorem frage_autobahn_180 :
    strafstufe .autobahn (180 - zulaessig .autobahn) = .abs2d ∧
    entziehungMitWertung .autobahn (180 - zulaessig .autobahn) gemessenErstmals .nein = .fest .keineBestimmteTatsache ∧
    entziehungMitWertung .autobahn (181 - zulaessig .autobahn) gemessenErstmals .nein = .fest (.dauer (.fix 1)) ∧
    strafstufe .autobahn (201 - zulaessig .autobahn) = .abs2f ∧
    entziehungMitWertung .autobahn (201 - zulaessig .autobahn) gemessenErstmals .nein = .fest (.dauer (.mindestens 3)) := by
  decide

open StVO.Geschwindigkeit in
/-- **Frage:** Die Polizei hat mich nicht gemessen, sondern nur geschätzt: im Ortsgebiet etwa 100 km/h statt 50 km/h, in einer Straße mit vielen Hauseinfahrten und parkenden Autos. Ist der Führerschein weg?
    **Antwort:** Offen: Ohne technisches Hilfsmittel greift § 7 Abs 3 Z 4 FSG nicht. Es kommt darauf an, ob die Behörde die Umstände als geeignet wertet, besonders gefährliche Verhältnisse herbeizuführen (§ 7 Abs 3 Z 3 FSG); dann sind es mindestens sechs Monate (§ 26 Abs 2a FSG). In einem solchen Fall (rund doppelte Geschwindigkeit im Ortsgebiet, Hauseinfahrten, abgestellte Fahrzeuge) hat der VwGH das bejaht (2002/11/0135, aus dem Jahr 2004, als Z 3 noch keine „jedenfalls“-Schwelle hatte); die Messung ist für Z 3 nicht wesentlich. Ob die geschätzte Geschwindigkeit erwiesen ist, sagt das Modell nicht. -/
theorem frage_geschaetzt_hauseinfahrten :
    entziehungMitWertung .ortsgebiet 50 { gemessenErstmals with technischGemessen := false } .offen =
      .offen .keineBestimmteTatsache (.dauer (.mindestens 6)) ∧
    entziehungMitWertung .ortsgebiet 50 { gemessenErstmals with technischGemessen := false } .ja = .fest (.dauer (.mindestens 6)) := by
  decide

open StVO.Geschwindigkeit in
/-- **Frage:** Auf der Autobahn bin ich mit 225 km/h statt 130 km/h unterwegs gewesen; gemessen hat niemand, die Polizei ist nur hinterhergefahren (ohne geeichten Tachometer). Hilft mir das?
    **Antwort:** Nein, wenn die Überschreitung um 95 km/h erwiesen ist: Mehr als 90 km/h außerhalb des Ortsgebiets gelten „jedenfalls“ als Verhalten, das geeignet ist, besonders gefährliche Verhältnisse herbeizuführen (§ 7 Abs 3 Z 3 lit a FSG). Dafür ist keine technische Messung verlangt, und eine weitere Wertung braucht es nicht: mindestens sechs Monate (§ 26 Abs 2a FSG), dazu § 99 Abs 2f StVO (500 bis 7500 Euro). -/
theorem frage_autobahn_225_ohne_messung :
    225 - zulaessig .autobahn = 95 ∧
    entziehungMitWertung .autobahn 95 { gemessenErstmals with technischGemessen := false } .offen = .fest (.dauer (.mindestens 6)) ∧
    strafstufe .autobahn 95 = .abs2f ∧ strafrahmen .abs2f = (500, 7500) := by
  decide

open StVO.Geschwindigkeit in
/-- **Frage:** Ich habe einen Probeführerschein und bin auf einer Freilandstraße mit 140 km/h statt 100 km/h geblitzt worden. Muss ich zur Nachschulung?
    **Antwort:** Nein: Ein schwerer Verstoß nach § 4 Abs 6 Z 2 lit b FSG verlangt auf Freilandstraßen „mehr als 40 km/h“. Mit 141 km/h wäre es einer: Nachschulung, und die Probezeit verlängert sich um ein Jahr (§ 4 Abs 3 FSG). Im Ortsgebiet reichen schon 21 km/h zu viel. -/
theorem frage_probefuehrerschein_freiland :
    schwererVerstossProbezeit .freilandstrasse (140 - zulaessig .freilandstrasse) gemessenErstmals = false ∧
    schwererVerstossProbezeit .freilandstrasse (141 - zulaessig .freilandstrasse) gemessenErstmals = true ∧
    schwererVerstossProbezeit .ortsgebiet 21 gemessenErstmals = true := by
  decide

end AustrianLawLean.Fragen.Geschwindigkeit
