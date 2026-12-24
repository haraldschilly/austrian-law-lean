/-!
# VersVG §§ 180, 181, 182, 183, 185, 186, 187

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 180 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026619/NOR12026619.html
* § 181 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026620/NOR12026620.html
* § 182 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026621/NOR12026621.html
* § 183 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026622/NOR12026622.html
* § 185 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026624/NOR12026624.html
* § 186 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037726/NOR12037726.html
* § 187 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026626/NOR12026626.html
-/
namespace AustrianLawLean.VersVG.UnfallUndGeltung

namespace P180
/-- Bei vereinbarter Kapitalzahlung werden §§ 166 bis 168 auf die Unfallversicherung verwiesen. Auswahl der Normnummern.
@key p180 „Ist als Leistung des Versicherers die Zahlung eines Kapitals vereinbart, so gelten…“ -/
def verweisung (kapital : Bool) (norm : Nat) := kapital && decide (166 ≤ norm ∧ norm ≤ 168)
theorem fall1 : verweisung true 168 = true := by decide +kernel
theorem fall2 : verweisung true 169 = false := by decide +kernel
theorem fall3 : verweisung false 167 = false := by decide +kernel
end P180

namespace P181
/-- Leistungsfreiheit und gesonderte Unwirksamkeit der Drittbezeichnung. Bei Nehmer und bezeichnetem Dritten bedeutet qualifiziert vorsätzlich und widerrechtlich herbeigeführt.
@key p181/abs1 „Der Versicherer ist von der Verpflichtung zur Leistung frei, wenn der von…“
@key p181/abs2 „Ist ein Dritter als Bezugsberechtigter bezeichnet, so gilt die Bezeichnung als nicht…“ -/
def folgen (betroffenerVorsatz fall179Abs3 nehmerQualifiziert dritterQualifiziert : Bool) := (betroffenerVorsatz || (fall179Abs3 && nehmerQualifiziert),dritterQualifiziert)
theorem fall1 : folgen false false false true = (false,true) := by decide +kernel
theorem fall2 : folgen false true true false = (true,false) := by decide +kernel
end P181

namespace P182
/-- Zuordnung von Anzeige, Auskunft und Belegbeschaffung an bezugsberechtigten Dritten mit eigenem Leistungsrecht.
@key p182 „Die Pflicht zur Anzeige des Versicherungsfalles obliegt dem bezugsberechtigten Dritten, wenn ihm…“ -/
def drittpflicht (bezugsberechtigt leistungsrecht : Bool) := bezugsberechtigt && leistungsrecht
theorem fall1 : drittpflicht true true = true := by decide +kernel
theorem fall2 : drittpflicht true false = false := by decide +kernel
end P182

namespace P183
/-- Abwendung und Minderung im möglichen Umfang, nur zumutbare Weisungen verbindlich. Nachteilige Abweichung unbeachtlich.
@key p183 „Der Versicherungsnehmer hat für die Abwendung und Minderung der Folgen des Unfalles…“ -/
def erfuellt (moeglichesGetan weisung unbillig befolgt _nachteiligeAbrede : Bool) := moeglichesGetan && (!weisung || unbillig || befolgt)
theorem fall1 : erfuellt true true true false true = true := by decide +kernel
theorem fall2 : erfuellt true true false false false = false := by decide +kernel
end P183

namespace P185
/-- Gebotene Teilbeträge der Unfallfeststellung und der Ermittlung des Umfangs der Leistungspflicht, je Posten bereits abgegrenzt.
@key p185 „Der Versicherer hat dem Versicherungsnehmer die Kosten, welche durch die Ermittlung und…“ -/
def kosten (posten : List (Nat × Bool)) := ((posten.filter Prod.snd).map Prod.fst).sum
theorem fall1 : kosten [(20,true),(10,false)] = 20 := by decide +kernel
theorem fall2 : kosten [] = 0 := by decide +kernel
end P185

namespace P186
/-- Nur Ausschluss des Anwendungsbereichs des VersVG bei See- und Rückversicherung.
@key p186 „Die Vorschriften dieses Bundesgesetzes sind auf die Seeversicherung und auf die Rückversicherung…“ -/
def ausgeschlossen (see rueck : Bool) := see || rueck
theorem fall1 : ausgeschlossen true false = true := by decide +kernel
theorem fall2 : ausgeschlossen false true = true := by decide +kernel
theorem fall3 : ausgeschlossen false false = false := by decide +kernel
end P186

namespace P187
/-- Nur Ausnahme von Beschränkungen der Vertragsfreiheit. Laufende Schadenversicherung bei Gattungsbezeichnung und späterer Einzelaufgabe nach Entstehung.
@key p187/abs1 „Die in diesem Bundesgesetz vorgesehenen Beschränkungen der Vertragsfreiheit sind bei der Transportversicherung…“
@key p187/abs2 „Das gleiche gilt von einer Schadensversicherung, die in der Weise genommen wird,…“ -/
def ausnahme (guetertransport kredit kursverlust schadensversicherung nurGattung spaetereEinzelaufgabe : Bool) := guetertransport || kredit || kursverlust || (schadensversicherung && nurGattung && spaetereEinzelaufgabe)
theorem fall1 : ausnahme false false false true true true = true := by decide +kernel
theorem fall2 : ausnahme false false false true true false = false := by decide +kernel
end P187

end AustrianLawLean.VersVG.UnfallUndGeltung
