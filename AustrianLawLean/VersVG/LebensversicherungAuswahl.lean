/-!
# VersVG §§ 160, 161, 163, 164, 165, 168, 169, 171, 172, 174

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 160 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026596/NOR12026596.html
* § 161 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026597/NOR12026597.html
* § 163 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037703/NOR12037703.html
* § 164 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40138468/NOR40138468.html
* § 165 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026602/NOR12026602.html
* § 168 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026606/NOR12026606.html
* § 169 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026607/NOR12026607.html
* § 171 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026609/NOR12026609.html
* § 172 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037705/NOR12037705.html
* § 174 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40078522/NOR40078522.html
-/
namespace AustrianLawLean.VersVG.LebensversicherungAuswahl

namespace P160
/-- Vereinbarung einer vorherigen ärztlichen Untersuchung. Ein Anspruch kann nie allein aus dieser Vereinbarung abgeleitet werden. Unabhängige Anspruchsgrundlagen bleiben gesondert.
@key p160 „Die Vereinbarung, daß derjenige, auf dessen Person eine Versicherung genommen werden soll,…“ -/
def durchsetzbar (_vereinbart andereGrundlage : Bool) := andereGrundlage
theorem fall1 : durchsetzbar true false = false := by decide +kernel
theorem fall2 : durchsetzbar false false = false := by decide +kernel
theorem keineErweiterung (a : Bool) : durchsetzbar true a = durchsetzbar false a := rfl
end P160

namespace P161
/-- Versicherung auf die Person eines anderen. Deren Wissen und Verhalten werden jeweils bei entsprechender rechtlicher Relevanz für den Versicherungsnehmer einbezogen.
@key p161 „Soweit nach den Vorschriften dieses Bundesgesetzes die Kenntnis und das Verhalten des…“ -/
def einbeziehen (anderePerson kenntnisRelevant verhaltenRelevant : Bool) := (anderePerson && kenntnisRelevant,anderePerson && verhaltenRelevant)
theorem fall1 : einbeziehen true false true = (false,true) := by decide +kernel
theorem fall2 : einbeziehen false true true = (false,false) := by decide +kernel
end P161

namespace P163
/-- Rücktritt wegen Anzeigepflichtverletzung bei Abschluss. Dreijahresablauf ab Vertragsschluss extern bestimmt. Nur die zeitliche Sperre.
@key p163 „Wegen einer Verletzung der dem Versicherungsnehmer beim Abschluß des Vertrages obliegenden Anzeigepflicht…“ -/
def gesperrt (ablauf jetzt : Nat) (arglist : Bool) := decide (ablauf ≤ jetzt) && !arglist
theorem fall1 : gesperrt 3 3 false = true := by decide +kernel
theorem fall2 : gesperrt 3 3 true = false := by decide +kernel
theorem fall3 : gesperrt 3 2 false = false := by decide +kernel
end P163

namespace P164
/-- Vereinbarte Gefahrerhöhung und Geltendmachung nach Ablauf von drei Jahren seit Erhöhung. Arglist betrifft Einwilligungs- oder Anzeigepflicht.
@key p164/abs1 „Als Erhöhung der Gefahr gilt nur eine solche Änderung der Gefahrumstände, welche…“
@key p164/abs2 „Eine Erhöhung der Gefahr kann der Versicherer nicht mehr geltend machen, wenn…“ -/
def geltend (ausdruecklich geschrieben dreiJahreAbgelaufen arglist : Bool) := ausdruecklich && geschrieben && (!dreiJahreAbgelaufen || arglist)
theorem fall1 : geltend true true true false = false := by decide +kernel
theorem fall2 : geltend true true true true = true := by decide +kernel
theorem fall3 : geltend true false false false = false := by decide +kernel
end P164

namespace P165
/-- Kündigungsrecht des Nehmers zum Periodenschluss. Einmalprämie bei Todesfallkapitalversicherung mit gewisser Leistungspflicht.
@key p165/abs1 „Sind laufende Prämien zu entrichten, so kann der Versicherungsnehmer das Versicherungsverhältnis jederzeit…“
@key p165/abs2 „Ist eine Kapitalversicherung für den Todesfall in der Art genommen, daß der…“ -/
def recht (laufend todesfallKapital leistungGewiss : Bool) := laufend || (todesfallKapital && leistungGewiss)
theorem fall1 : recht false true true = true := by decide +kernel
theorem fall2 : recht false true false = false := by decide +kernel
end P165

namespace P168
/-- Rückfall der Leistung an den Nehmer bei fehlendem Rechtserwerb des bezugsberechtigten Dritten.
@key p168 „Wird bei einer Kapitalversicherung das Recht auf die Leistung des Versicherers von…“ -/
def rueckfall (kapital dritterErwirbt : Bool) := kapital && !dritterErwirbt
theorem fall1 : rueckfall true false = true := by decide +kernel
theorem fall2 : rueckfall true true = false := by decide +kernel
end P168

namespace P169
/-- Todesfallversicherung. Ausnahme bei krankhafter Störung mit Ausschluss freier Willensbestimmung, beides als geprüfte Eingaben.
@key p169 „Bei einer Versicherung für den Todesfall ist der Versicherer von der Verpflichtung…“ -/
def leistungsfrei (suizid krankhafteStoerung willensfreiheitAusgeschlossen : Bool) := suizid && !(krankhafteStoerung && willensfreiheitAusgeschlossen)
theorem fall1 : leistungsfrei true true true = false := by decide +kernel
theorem fall2 : leistungsfrei true false false = true := by decide +kernel
end P169

namespace P171
/-- Todesfall als Versicherungsfall. Ausgabe als fristgerechte Absendung oder keine Anzeigepflicht sowie Zuordnung der Pflichten an anderen Leistungsberechtigten.
@key p171/abs1 „Eine Anzeige vom Eintritt des Versicherungsfalles ist dem Versicherer nur zu machen,…“
@key p171/abs2 „Steht das Recht auf die Leistung einem anderen als dem Versicherungsnehmer zu,…“ -/
def pflicht (tod andererBerechtigt : Bool) (eintritt versand : Nat) := (!tod || decide (eintritt ≤ versand ∧ versand ≤ eintritt+3),andererBerechtigt)
theorem fall1 : pflicht true true 5 8 = (true,true) := by decide +kernel
theorem fall2 : pflicht true false 5 9 = (false,false) := by decide +kernel
end P171

namespace P172
/-- Möglichkeit einer Erhöhungsklausel bei ungewissem Ob und Wann und unerwarteter dauerhafter Bedarfsänderung gegenüber Kalkulationsgrundlagen. § 178f entsprechend separat zu prüfen.
@key p172 „Bietet eine Lebensversicherung Versicherungsschutz für ein Risiko, bei dem ungewiß ist, ob…“ -/
def klausel (obUngewiss wannUngewiss dauerhaft nichtVorhersehbar : Bool) := obUngewiss && wannUngewiss && dauerhaft && nichtVorhersehbar
theorem fall1 : klausel true true true true = true := by decide +kernel
theorem fall2 : klausel true true false true = false := by decide +kernel
end P172

namespace P174
/-- Verlangte Umwandlung. Rückkaufswert statt Umwandlung bei Unterschreiten der unter Berücksichtigung des Kostenverhältnisses vereinbarten Schwelle.
@key p174 „Im Vertrag kann vorgesehen werden, daß statt der begehrten Umwandlung der Rückkaufswert…“ -/
def rueckkauf (klausel : Bool) (nachUmwandlung grenze : Nat) := klausel && decide (nachUmwandlung < grenze)
theorem fall1 : rueckkauf true 99 100 = true := by decide +kernel
theorem fall2 : rueckkauf true 100 100 = false := by decide +kernel
end P174

end AustrianLawLean.VersVG.LebensversicherungAuswahl
