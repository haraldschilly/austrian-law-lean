import AustrianLawLean.WrFeuerpolG.Kehrpflicht

/-!
# Fragen: Wiener Feuerpolizeigesetz 2015, Überprüfung, Befund und Wiederinbetriebnahme

Beispielfragen an das Modul `WrFeuerpolG.Kehrpflicht` (Fassung vom 2. Jänner 2027, RIS). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrFeuerpolG

open AustrianLawLean.Grundlagen AustrianLawLean.WrFeuerpolG.Kehrpflicht

/-- **Frage:** Darf ich in Wien eine Abgasanlage im Mai wieder in Betrieb nehmen, die den Winter über nicht benützt war, wenn die Rauchfangkehrerin keinen positiven Befund ausgestellt hat?
**Antwort:** Nein. Die Wiederinbetriebnahme einer nicht benützten Abgasanlage ist ohne positiven Befund untersagt (§ 16 Abs 2 Satz 3). Der Befund kann auch durch einen Bescheid der Behörde ersetzt werden (§ 16 Abs 3). -/
theorem frage_wiederinbetriebnahme_ohne_befund : untersagt false true false = true := by decide

/-- **Frage:** Ist in Wien ein Befund über die Verbrennungsluftzufuhr vom 4. Jänner 2027 für eine Überprüfung am 5. April 2027 noch aktuell genug?
**Antwort:** Ja, was das Alter angeht: Der Befund über die Verbrennungsluftzufuhr darf zum Zeitpunkt der Überprüfung nicht älter als dreizehn Wochen sein, das sind 91 Tage; am 6. April 2027 wäre er zu alt. Er muss außerdem positiv, schlüssig, auf dem Stand der Technik und von einer befugten Person sein (§ 14 Abs 2 Z 2 WFPolG 2015). -/
theorem frage_befund_91_tage : befundAktuell ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = some true := by decide

/-- **Frage:** Reicht es in Wien, wenn die Rauchfangkehrerin die Termine für 2027 am 1. März ankündigt, und der erste Termin ist am 29. März?
**Antwort:** Ja, 28 Tage Abstand reichen für die Terminliste, bei 27 Tagen wäre es zu spät. In Häusern mit mehr als zwei Wohneinheiten ist die Hauptkehrung außerdem spätestens eine Woche vorher gesondert anzuschlagen (§ 14 Abs 6 WFPolG 2015, § 17 Abs 1 Wiener Kehrverordnung). -/
theorem frage_ankuendigung_vier_wochen : ankuendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some true := by decide

/-- **Frage:** Ich habe in Wien die Überprüfung meines Rauchfangs nicht durchführen lassen. Wie hoch kann die Geldstrafe sein?
**Antwort:** Bis zu 21 000 Euro; ist die Strafe uneinbringlich, eine Ersatzfreiheitsstrafe bis zu sechs Wochen (§ 23 Abs 3). Das ist die Obergrenze, nicht der übliche Betrag. Dieser Rahmen gilt seit 1. März 2024; was davor galt, ist hier nicht geprüft. -/
theorem frage_geldstrafe_obergrenze : geldstrafeHoechstCent ⟨2027, 1, 2⟩ = some 2100000 := by decide

end AustrianLawLean.Fragen.WrFeuerpolG
