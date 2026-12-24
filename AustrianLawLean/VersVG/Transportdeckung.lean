/-!
# VersVG §§ 130, 132, 134, 135, 136, 139, 141, 142, 145, 146, 148

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 130 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026553/NOR12026553.html
* § 132 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026555/NOR12026555.html
* § 134 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026557/NOR12026557.html
* § 135 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026558/NOR12026558.html
* § 136 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026559/NOR12026559.html
* § 139 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026562/NOR12026562.html
* § 141 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026564/NOR12026564.html
* § 142 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026565/NOR12026565.html
* § 145 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026568/NOR12026568.html
* § 146 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026569/NOR12026569.html
* § 148 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026571/NOR12026571.html
-/
namespace AustrianLawLean.VersVG.Transportdeckung

namespace P130
/-- Vom Nehmer verursachter Schaden. Ausnahme für nur leicht fahrlässige Schiffsführung.
@key p130 „Der Versicherer haftet nicht für einen Schaden, der vom Versicherungsnehmer vorsätzlich oder…“ -/
def ausschluss (vorsatz grob leicht fehlerhafteFuehrung : Bool) := vorsatz || grob || (leicht && !fehlerhafteFuehrung)
theorem fall1 : ausschluss false false true true = false := by decide +kernel
theorem fall2 : ausschluss false true false true = true := by decide +kernel
end P130

namespace P132
/-- Kausale Mängel bei Reisebeginn oder ausschließliche Abnützung beziehungsweise Alter, Fäulnis oder Wurmfraß.
@key p132/abs1 „Bei der Versicherung eines Schiffes haftet der Versicherer nicht für einen Schaden,…“
@key p132/abs2 „Das gleiche gilt von einem Schaden, der nur eine Folge der Abnützung…“ -/
def ausschluss (untauglich ausruestungMangel besatzungMangel nurAbnutzung nurAlterFaeulnisWurm : Bool) := untauglich || ausruestungMangel || besatzungMangel || nurAbnutzung || nurAlterFaeulnisWurm
theorem fall1 : ausschluss false false true false false = true := by decide +kernel
theorem fall2 : ausschluss false false false false false = false := by decide +kernel
end P132

namespace P134
/-- Annahme durch Frachtführer zur Beförderung oder bei Verzögerung zur Verwahrung. Ende mit Ablieferung oder bei Hindernis rechtmäßiger Hinterlegung oder Verkauf.
@key p134/abs1 „Die Versicherung von Gütern erstreckt sich auf die ganze Dauer der versicherten…“
@key p134/abs2 „Die Versicherung beginnt mit dem Zeitpunkt, in welchem die Güter vom Frachtführer…“ -/
def zeitraum (annahme ablieferung : Nat) (rechtmaessigerErsatzBeiHindernis : Option Nat) := (annahme,rechtmaessigerErsatzBeiHindernis.getD ablieferung)
theorem fall1 : zeitraum 2 9 (some 6) = (2,6) := by decide +kernel
theorem fall2 : zeitraum 2 9 none = (2,9) := by decide +kernel
end P134

namespace P135
/-- Vor- oder Nachlauf der Eisenbahnbeförderung. Erfasst bei Durchführung durch Bahn oder unter ihrer Verantwortung.
@key p135 „Unter die Versicherung gegen die Gefahren der Beförderung von Gütern auf Eisenbahnen…“ -/
def einbezogen (zubringerOderNachlauf bahnSelbst bahnVerantwortlich : Bool) := zubringerOderNachlauf && (bahnSelbst || bahnVerantwortlich)
theorem fall1 : einbezogen true false true = true := by decide +kernel
theorem fall2 : einbezogen true false false = false := by decide +kernel
end P135

namespace P136
/-- Binnengewässer. Einbeziehung ortsüblicher Leichter bei Ein- oder Ausladung.
@key p136 „Sind Güter gegen die Gefahren der Beförderung auf Binnengewässern versichert, so trägt…“ -/
def einbezogen (binnen einOderAusladung ortsueblich : Bool) := binnen && einOderAusladung && ortsueblich
theorem fall1 : einbezogen true true true = true := by decide +kernel
theorem fall2 : einbezogen true true false = false := by decide +kernel
end P136

namespace P139
/-- Zeitversicherung. Vor Fahrt gegenüber Versicherer erklärter Ausschluss. Ende bei Löschung nach § 138 vorgegeben.
@key p139 „Ist ein auf Zeit versichertes Schiff beim Ablauf der vereinbarten Versicherungszeit unterwegs,…“ -/
def ende (unterwegs vorherAusgeschlossen loeschung : Bool) (vertrag ankunft ende138 : Nat) := if unterwegs && !vorherAusgeschlossen then (if loeschung then ende138 else ankunft) else vertrag
theorem fall1 : ende true false true 1 4 6 = 6 := by decide +kernel
theorem fall2 : ende true true true 1 4 6 = 1 := by decide +kernel
end P139

namespace P141
/-- Schiffswert zu Beginn bleibt. Bei ausbesserungsfähigem Schiff Schaden gemäß vorab ermittelten §§ 709 und 710 Kosten.
@key p141/abs1 „Als Versicherungswert des Schiffes gilt der Wert, den das Schiff beim Beginn…“
@key p141/abs2 „Bei einer Beschädigung des Schiffes gelten, falls das Schiff ausbesserungsfähig ist, die…“ -/
def werte (anfang _spaeter kosten : Nat) (ausbesserbar : Bool) : Nat × Option Nat := (anfang,if ausbesserbar then some kosten else none)
theorem fall1 : werte 80 100 30 true = (80,some 30) := by decide +kernel
theorem fall2 : werte 80 40 30 false = (80,none) := by decide +kernel
end P141

namespace P142
/-- Güterversicherung. Sperre der Kündigung aus diesem Grund und Befreiung von der entsprechenden Anzeige.
@key p142 „Bei der Versicherung von Gütern ist der Versicherer nicht berechtigt, das Versicherungsverhältnis…“ -/
def ausnahme (willensunabhaengigeErhoehung veraeusserung : Bool) := willensunabhaengigeErhoehung || veraeusserung
theorem fall1 : ausnahme false true = true := by decide +kernel
theorem fall2 : ausnahme false false = false := by decide +kernel
end P142

namespace P145
/-- Befreiung durch Summenzahlung nach Versicherungsfall. Ersatzfähige Rettungs-, Minderungs- oder Wiederherstellungskosten bleiben vor Erklärungszugang geschuldet.
@key p145 „Der Versicherer ist nach dem Eintritt eines Versicherungsfalles berechtigt, sich durch Zahlung…“ -/
def restkosten (zugang : Nat) (posten : List (Nat × Nat)) := ((posten.filter (fun p => decide (p.1 < zugang))).map Prod.snd).sum
theorem fall1 : restkosten 4 [(3,20),(4,10)] = 20 := by decide +kernel
theorem fall2 : restkosten 4 [(5,7)] = 0 := by decide +kernel
end P145

namespace P146
/-- Unverzügliche Unfallanzeige in Binnenschifffahrt unabhängig vom Entschädigungsanspruch bei Gefahrrelevanz.
@key p146 „Bei der Versicherung gegen die Gefahren der Binnenschiffahrt hat der Versicherungsnehmer jeden…“ -/
def anzeigen (schiff ladung erheblich _anspruch : Bool) := (schiff || ladung) && erheblich
theorem fall1 : anzeigen true false true false = true := by decide +kernel
theorem fall2 : anzeigen true true false true = false := by decide +kernel
end P146

namespace P148
/-- Ausnahme vom Nachteilsverbot in § 67 Abs. 1 Satz 2. Nur Prüfung der Anwendbarkeit dieses Satzes bei ansonsten erfülltem § 67.
@key p148 „Die Vorschrift des § 67 Abs. 1 Satz 2 ist auf die…“ -/
def nachteilssperre (transport nachteil : Bool) := !transport && nachteil
theorem fall1 : nachteilssperre true true = false := by decide +kernel
theorem fall2 : nachteilssperre false true = true := by decide +kernel
end P148

end AustrianLawLean.VersVG.Transportdeckung
