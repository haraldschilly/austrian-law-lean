/-!
# VersVG §§ 109, 110, 111, 112, 113, 115

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 109 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026531/NOR12026531.html
* § 110 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026532/NOR12026532.html
* § 111 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026533/NOR12026533.html
* § 112 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026534/NOR12026534.html
* § 113 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037692/NOR12037692.html
* § 115 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026537/NOR12026537.html
-/
namespace AustrianLawLean.VersVG.Hageldeckung

namespace P109
/-- Hagelversicherung. Unmittelbare Einwirkung auf versicherte Bodenerzeugnisse und kausaler Schaden erforderlich.
@key p109 „Bei der Hagelversicherung haftet der Versicherer für den Schaden, der an den…“ -/
def gedeckt (versichertesErzeugnis hagelKausal : Bool) := versichertesErzeugnis && hagelKausal
theorem fall1 : gedeckt true true = true := by decide +kernel
theorem fall2 : gedeckt true false = false := by decide +kernel
end P109

namespace P110
/-- Hagelanzeige nach Tagesnummern. Absendung spätestens am vierten Folgetag.
@key p110 „Der Pflicht zur Anzeige des Versicherungsfalles wird genügt, wenn die Anzeige binnen…“ -/
def gewahrt (ereignis absendung : Nat) := decide (ereignis ≤ absendung ∧ absendung ≤ ereignis+4)
theorem fall1 : gewahrt 5 9 = true := by decide +kernel
theorem fall2 : gewahrt 5 10 = false := by decide +kernel
end P110

namespace P111
/-- Änderungen an betroffenen Bodenerzeugnissen. Unaufschiebbarkeit nach ordnungsgemäßer Wirtschaft bewertet.
@key p111 „Bis zur Feststellung des Schadens darf der Versicherungsnehmer an den vom Hagelschlag…“ -/
def zulaessig (festgestellt einwilligung unaufschiebbar : Bool) := festgestellt || einwilligung || unaufschiebbar
theorem fall1 : zulaessig false false true = true := by decide +kernel
theorem fall2 : zulaessig false false false = false := by decide +kernel
end P111

namespace P112
/-- Zweiter Hagelschaden. none bezeichnet fehlende Anwendbarkeit der besonderen Restgrenze.
@key p112 „Tritt nach dem Eintritt eines Versicherungsfalles in derselben Versicherungsperiode ein neuer Versicherungsfall…“ -/
def betrag (gleichePeriode : Bool) (rest schaden : Nat) : Option Nat := if gleichePeriode then some (min rest schaden) else none
theorem fall1 : betrag true 20 80 = some 20 := by decide +kernel
theorem fall2 : betrag false 20 80 = none := by decide +kernel
end P112

namespace P113
/-- Kündigungszeitpunkt nach Versicherungsfall. Eingaben sind Wirkungstag ab Versicherungsfall und Ende seiner Periode.
@key p113 „Nach dem Eintritt eines Versicherungsfalles ist jeder Teil berechtigt, das Versicherungsverhältnis zu…“ -/
def zeitpunkt (versicherer : Bool) (wirkung ende : Nat) := if versicherer then decide (wirkung = ende) else decide (wirkung ≤ ende)
theorem fall1 : zeitpunkt true 5 6 = false := by decide +kernel
theorem fall2 : zeitpunkt false 5 6 = true := by decide +kernel
theorem fall3 : zeitpunkt true 6 6 = true := by decide +kernel
end P113

namespace P115
/-- Entsprechende Anwendung der Veräußerungsregeln beim Erwerb des Bezugsrechts an versicherten Bodenerzeugnissen.
@key p115 „Erwirbt jemand auf Grund eines Fruchtnießungsrechtes, eines Pachtvertrages oder eines ähnlichen Verhältnisses…“ -/
def verweisung (bezugsrecht fruchtgenuss pacht aehnlich : Bool) := bezugsrecht && (fruchtgenuss || pacht || aehnlich)
theorem fall1 : verweisung true false true false = true := by decide +kernel
theorem fall2 : verweisung false true false false = false := by decide +kernel
end P115

end AustrianLawLean.VersVG.Hageldeckung
