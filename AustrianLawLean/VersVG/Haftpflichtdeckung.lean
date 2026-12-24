/-!
# VersVG §§ 149, 152, 155, 157

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 149 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026572/NOR12026572.html
* § 152 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026575/NOR12026575.html
* § 155 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026578/NOR12026578.html
* § 157 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40119969/NOR40119969.html
-/
namespace AustrianLawLean.VersVG.Haftpflichtdeckung

namespace P149
/-- Haftpflicht. Verantwortlichkeit für innerhalb der Versicherungszeit eingetretene Tatsache. Höhe der geschuldeten Drittleistung vorausgesetzt.
@key p149 „Bei der Haftpflichtversicherung ist der Versicherer verpflichtet, dem Versicherungsnehmer die Leistung zu…“ -/
def ersatz (beginn ende tatsache leistung : Nat) (verantwortlich : Bool) := if verantwortlich && decide (beginn ≤ tatsache ∧ tatsache < ende) then leistung else 0
theorem fall1 : ersatz 1 5 4 90 true = 90 := by decide +kernel
theorem fall2 : ersatz 1 5 5 90 true = 0 := by decide +kernel
end P149

namespace P152
/-- Leistungsfreiheit bei vorsätzlicher und widerrechtlicher Herbeiführung der haftungsbegründenden Tatsache durch den Nehmer.
@key p152 „Der Versicherer haftet nicht, wenn der Versicherungsnehmer vorsätzlich den Eintritt der Tatsache,…“ -/
def frei (vorsatz widerrechtlich : Bool) := vorsatz && widerrechtlich
theorem fall1 : frei true true = true := by decide +kernel
theorem fall2 : frei true false = false := by decide +kernel
end P152

namespace P155
/-- Rente bei positivem Kapitalwert. Ausgabe als anteilige Leistung und Sicherheitsleistungspflicht bei gesetzlicher Verpflichtung.
@key p155/abs1 „Ist der Versicherungsnehmer dem Dritten zur Gewährung einer Rente verpflichtet, so kann…“
@key p155/abs2 „Hat der Versicherungsnehmer für die von ihm geschuldete Rente dem Dritten kraft…“ -/
def leistung (summe kapital rente : Nat) (sicherheit : Bool) : Option (Rat × Bool) := if kapital == 0 then none else some ((rente : Rat)*min summe kapital/kapital,sicherheit)
theorem fall1 : leistung 50 100 10 true = some (5,true) := by decide +kernel
theorem fall2 : leistung 100 100 10 false = some (10,false) := by decide +kernel
end P155

namespace P157
/-- Abgesonderte Befriedigung des Dritten aus der Entschädigungsforderung bei eröffnetem Insolvenzverfahren, begrenzt auf beide Forderungen.
@key p157 „Ist über das Vermögen des Versicherungsnehmers ein Insolvenzverfahren eröffnet, so kann der…“ -/
def betrag (eroeffnet : Bool) (anspruch entschaedigung : Nat) := if eroeffnet then min anspruch entschaedigung else 0
theorem fall1 : betrag true 70 50 = 50 := by decide +kernel
theorem fall2 : betrag false 70 50 = 0 := by decide +kernel
end P157

end AustrianLawLean.VersVG.Haftpflichtdeckung
