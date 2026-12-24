/-!
# UGB §§ 823, 824, 825, 826, 827, 828, 829

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 823 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022360/NOR12022360.html
* § 824 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022361/NOR12022361.html
* § 825 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022362/NOR12022362.html
* § 826 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022363/NOR12022363.html
* § 827 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022364/NOR12022364.html
* § 828 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022365/NOR12022365.html
* § 829 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022366/NOR12022366.html
-/
namespace AustrianLawLean.UGB.Gefahrzeitraum

namespace P823
/-- Reiseversicherung Schiff. none bei fehlender Ladung und fehlendem Ballast. Löschungsende bei ungebührlicher Verzögerung bereits korrigiert. Neue Beladung kann das Ende vorziehen.
@key p823/abs1 „Bei der Versicherung des Schiffes für eine Reise beginnt die Gefahr für…“
@key p823/abs2 „Wird die Löschung von dem Versicherten ungebührlich verzögert, so endet die Gefahr…“
@key p823/abs3 „Wird vor der Beendigung der Löschung für eine neue Reise Ladung oder…“ -/
def zeitraum (ladung : Option Nat) (abfahrt loeschende : Nat) (neueLadung : Option Nat) := (ladung.getD abfahrt,min loeschende (neueLadung.getD loeschende))
theorem fall1 : zeitraum none 3 10 none = (3,10) := by decide +kernel
theorem fall2 : zeitraum (some 1) 3 10 (some 8) = (1,8) := by decide +kernel
end P823

namespace P824
/-- Beginn beim Verlassen des Landes zwecks Einladung. Ende beim Landgang am Ziel, bei zurechenbarer ungebührlicher Verzögerung hypothetisches Ende. Ortsübliche Leichterbenutzung eingeschlossen.
@key p824/abs1 „Sind Güter, imaginärer Gewinn oder die von verschifften Gütern zu verdienende Provision…“
@key p824/abs2 „Wird die Löschung von dem Versicherten oder bei der Versicherung von Gütern…“
@key p824/abs3 „Bei der Einladung und Ausladung trägt der Versicherer die Gefahr der ortsgebräuchlichen…“ -/
def zeitraum (abLand anLand ohneVerzug : Nat) (provision verzugVersicherter verzugPerson821Z5 : Bool) := (abLand,if verzugVersicherter || (!provision && verzugPerson821Z5) then ohneVerzug else anLand)
theorem fall1 : zeitraum 1 9 7 true false true = (1,9) := by decide +kernel
theorem fall2 : zeitraum 1 9 7 false false true = (1,7) := by decide +kernel
end P824

namespace P825
/-- Je Anteil. Zeitfenster der jeweiligen Vergleichsversicherung sind vorgeprüft. Überfahrtsgelder folgen dem Schiff. Zusatzschranke nur bei Schiffsunfall.
@key p825/abs1 „Bei der Versicherung der Fracht beginnt und endet die Gefahr in Ansehung…“
@key p825/abs2 „Bei der Versicherung von Überfahrtsgeldern beginnt und endet die Gefahr mit demselben…“
@key p825/abs3 „Der Versicherer von Fracht- und Überfahrtsgeldern haftet für einen Unfall, von dem…“ -/
def zeitlich (passage schiffsunfall schiffsfenster gueterfenster eigenladung vertrag landVerlassen : Bool) := (if passage || schiffsunfall then schiffsfenster else gueterfenster) && (!schiffsunfall || (if eigenladung then landVerlassen else vertrag))
theorem fall1 : zeitlich false true true false true true false = false := by decide +kernel
theorem fall2 : zeitlich false false false true false false false = true := by decide +kernel
theorem fall3 : zeitlich true true true false false true false = true := by decide +kernel
end P825

namespace P826
/-- Ende der hypothetischen Sachdeckung extern bestimmt. Eigenausgabe betrifft Havereigelder. Einheitliche Zeitpunkte.
@key p826 „Bei der Versicherung von Bodmerei- und Havereigeldern beginnt die Gefahr mit dem…“ -/
def zeitraum (selbstVerausgabt : Bool) (vorschuss verwendung sachende : Nat) := (if selbstVerausgabt then verwendung else vorschuss,sachende)
theorem fall1 : zeitraum true 1 4 8 = (4,8) := by decide +kernel
theorem fall2 : zeitraum false 1 4 8 = (1,8) := by decide +kernel
end P826

namespace P827
/-- Ununterbrochener Lauf im bereits ermittelten Zeitraum einschließlich Not- und Zwischenhafen, gedecktem Wendehafen und vorübergehendem Landaufenthalt gemäß Norm. § 829 separat.
@key p827/abs1 „Die begonnene Gefahr läuft für den Versicherer während der bedungenen Zeit oder…“
@key p827/abs2 „Müssen die Güter einstweilen gelöscht werden oder wird das Schiff zur Ausbesserung…“ -/
def lauf (beginn ende jetzt : Nat) (_aufenthaltNach827 : Bool) := decide (beginn ≤ jetzt ∧ jetzt < ende)
theorem fall1 : lauf 2 8 4 true = true := by decide +kernel
theorem fall2 : lauf 2 8 8 true = false := by decide +kernel
theorem stetig (a b t : Nat) : lauf a b t true = lauf a b t false := rfl
end P827

namespace P828
/-- Nach Aufgabe der Reise nach Gefahrbeginn. Endhafen ersetzt Ziel, außer bei Weitertransport der Güter zum ursprünglichen Ziel. Ausgabe Hafenkennung und zusätzliche Kosten auch bei Landtransport.
@key p828/abs1 „Wird nach dem Beginne der Gefahr die versicherte Reise freiwillig oder gezwungen…“
@key p828/abs2 „Werden die Güter, nachdem die Reise des Schiffes aufgegeben ist, in anderer…“ -/
def folgen (abbruch ziel : Nat) (weiterZumZiel : Bool) (loeschung lager mehrkosten : Nat) := if weiterZumZiel then (ziel,loeschung+lager+mehrkosten) else (abbruch,0)
theorem fall1 : folgen 1 2 true 4 5 6 = (2,15) := by decide +kernel
theorem fall2 : folgen 1 2 false 4 5 6 = (1,0) := by decide +kernel
end P828

namespace P829
/-- Fortdauer nach §§ 827,828 nur unter Wahrung beider selbständig geprüften Haftungsausschlüsse.
@key p829 „Die Vorschriften der §§ 827, 828 gelten nur unbeschadet der Vorschriften der…“ -/
def deckung (fortdauer ausschluss814 ausschluss816 : Bool) := fortdauer && !ausschluss814 && !ausschluss816
theorem fall1 : deckung true false false = true := by decide +kernel
theorem fall2 : deckung true true false = false := by decide +kernel
theorem fall3 : deckung true false true = false := by decide +kernel
end P829

end AustrianLawLean.UGB.Gefahrzeitraum
