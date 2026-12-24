/-!
# VersVG §§ 116, 119, 120, 121, 122, 123, 124, 125, 127

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 116 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026539/NOR12026539.html
* § 119 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026542/NOR12026542.html
* § 120 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026543/NOR12026543.html
* § 121 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026544/NOR12026544.html
* § 122 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026545/NOR12026545.html
* § 123 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026546/NOR12026546.html
* § 124 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026547/NOR12026547.html
* § 125 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026548/NOR12026548.html
* § 127 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026550/NOR12026550.html
-/
namespace AustrianLawLean.VersVG.Tierversicherungsregeln

namespace P116
/-- Tier einschließlich Nottötung. Ausgabe Deckung und besonderer Schadenwert bei Tod infolge Krankheit oder Unfall. Sonst Wert offen.
@key p116/abs1 „Bei der Tierversicherung haftet der Versicherer für den Schaden, der durch den…“
@key p116/abs2 „Die Versicherung kann auch für den Schaden genommen werden, der durch eine…“ -/
def folgen (tod krankheitOderUnfall zusatzdeckung : Bool) (vorwert : Nat) : Bool × Option Nat := (tod || (krankheitOderUnfall && zusatzdeckung),if tod && krankheitOderUnfall then some vorwert else none)
theorem fall1 : folgen true true false 300 = (true,some 300) := by decide +kernel
theorem fall2 : folgen false true true 300 = (true,none) := by decide +kernel
end P116

namespace P119
/-- Tierversicherung. Restgrenze und Quote der künftigen Prämie bei positiver Versicherungssumme.
@key p119 „Der Versicherer haftet nach dem Eintritt eines Versicherungsfalles für den durch einen…“ -/
def restleistung (summe verbraucht folgeschaden : Nat) : Option (Nat × Rat) := if summe == 0 then none else some (min folgeschaden (summe-verbraucht),((summe-verbraucht : Nat) : Rat)/summe)
theorem fall1 : restleistung 100 25 90 = some (75,3/4) := by decide +kernel
theorem fall2 : restleistung 100 100 90 = some (0,0) := by decide +kernel
end P119

namespace P120
/-- Besichtigung oder Untersuchung jederzeit. Kosten der Untersuchung trägt der Versicherer. Ausgabe als Befugnis und dessen Kostenanteil in Geld.
@key p120 „Der Versicherer ist befugt, jederzeit auf seine Kosten eine Besichtigung und Untersuchung…“ -/
def besichtigung (versichertesTier : Bool) (_stunde kosten : Nat) := (versichertesTier,if versichertesTier then kosten else 0)
theorem fall1 : besichtigung true 2 50 = (true,50) := by decide +kernel
theorem fall2 : besichtigung true 16 50 = (true,50) := by decide +kernel
end P120

namespace P121
/-- Unverzügliche Anzeige auch bei bloßer Todesdeckung. Für erhebliche Erkrankung oder Unfall gelten Regeln der Versicherungsfallanzeige entsprechend.
@key p121 „Dem Versicherer ist außer dem Tod auch jede erhebliche Erkrankung sowie jeder…“ -/
def anzeigen (tod erheblicheKrankheit erheblicherUnfall _nurTod : Bool) := tod || erheblicheKrankheit || erheblicherUnfall
theorem fall1 : anzeigen false true false true = true := by decide +kernel
theorem fall2 : anzeigen false false false true = false := by decide +kernel
end P121

namespace P122
/-- Erhebliche Erkrankung oder Unfall. Unverzügliche Zuziehung erforderlich. Sachkundiger ersetzt Tierarzt nur bei Untunlichkeit.
@key p122 „Erkrankt das versicherte Tier oder erleidet es einen Unfall, so hat der…“ -/
def erfuellt (erheblich tierarztSofort untunlich sachkundigerSofort : Bool) := !erheblich || tierarztSofort || (untunlich && sachkundigerSofort)
theorem fall1 : erfuellt true false true true = true := by decide +kernel
theorem fall2 : erfuellt true false false true = false := by decide +kernel
end P122

namespace P123
/-- Fütterung, Pflege, Untersuchung und Behandlung kein § 63 Aufwand. Nur gesonderte erste tierärztliche Untersuchung bei Krankheit hälftig. Ausgabe Versichereranteil.
@key p123/abs1 „Die Kosten der Fütterung und der Pflege sowie die Kosten der tierärztlichen…“
@key p123/abs2 „Die Kosten der ersten tierärztlichen Untersuchung bei Erkrankung eines versicherten Tieres haben…“ -/
def anteil (ersteUntersuchungBeiKrankheit : Bool) (kosten : Nat) : Rat := if ersteUntersuchungBeiKrankheit then (kosten : Rat)/2 else 0
theorem fall1 : anteil true 75 = 75/2 := by decide +kernel
theorem fall2 : anteil false 75 = 0 := by decide +kernel
end P123

namespace P124
/-- Verweisung auf § 94 bei Tierentschädigung. Jahresbetrag nach gehemmter Monatsfrist ab Anzeige. Höhere Sonderzinspflicht als vorgegebener Jahresbetrag.
@key p124 „Die Verzinsung der Entschädigungsforderung des Versicherungsnehmers bestimmt sich nach § 94.…“ -/
def verzinsung (fristAbgelaufen : Bool) (betrag : Nat) (sonderzins : Rat) := max sonderzins (if fristAbgelaufen then (betrag : Rat)*4/100 else 0)
theorem fall1 : verzinsung true 100 3 = 4 := by decide +kernel
theorem fall2 : verzinsung true 100 7 = 7 := by decide +kernel
end P124

namespace P125
/-- Leistungsfreiheit nur bei kausaler schwerer Misshandlung oder Vernachlässigung mit Vorsatz oder grober Fahrlässigkeit. Verstoß gegen § 122 als Vernachlässigung.
@key p125 „Hat der Versicherungsnehmer das Tier vorsätzlich oder aus grober Fahrlässigkeit schwer mißhandelt…“ -/
def frei (schwereMisshandlung schwereVernachlaessigung verstoss122 grobOderVorsatz kausal : Bool) := (schwereMisshandlung || schwereVernachlaessigung || verstoss122) && grobOderVorsatz && kausal
theorem fall1 : frei false false true true true = true := by decide +kernel
theorem fall2 : frei true false false true false = false := by decide +kernel
end P125

namespace P127
/-- Fortbestand trotz Ende bei ursächlicher Erkrankung oder Unfall vor Ende. Tod nach Ende spätestens am vierzehnten Folgetag, Tagesmodell.
@key p127 „Endet das Versicherungsverhältnis, nachdem das versicherte Tier erkrankt ist oder einen Unfall…“ -/
def unberuehrt (vorherKausal : Bool) (ende tod : Nat) := vorherKausal && decide (ende < tod ∧ tod ≤ ende+14)
theorem fall1 : unberuehrt true 20 34 = true := by decide +kernel
theorem fall2 : unberuehrt true 20 35 = false := by decide +kernel
end P127

end AustrianLawLean.VersVG.Tierversicherungsregeln
