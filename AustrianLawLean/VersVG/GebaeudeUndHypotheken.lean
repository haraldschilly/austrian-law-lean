/-!
# VersVG §§ 94, 95, 97, 98, 104, 105, 107, 108

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 94 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026514/NOR12026514.html
* § 95 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026515/NOR12026515.html
* § 97 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026517/NOR12026517.html
* § 98 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026518/NOR12026518.html
* § 104 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026524/NOR12026524.html
* § 105 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026525/NOR12026525.html
* § 107 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026527/NOR12026527.html
* § 108 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037691/NOR12037691.html
-/
namespace AustrianLawLean.VersVG.GebaeudeUndHypotheken

namespace P94
/-- Grundverzinsung nach Ablauf des Monats ab Anzeige. Fristende bereits um schuldhaft verursachte Feststellungshindernisse bereinigt, höhere Sonderzinsen gesondert. Jahresbetrag ohne Tageszählung.
@key p94/abs1 „Die Entschädigung ist nach Ablauf eines Monates seit der Anzeige des Versicherungsfalles…“
@key p94/abs2 „Der Lauf der im Abs. 1 bezeichneten Frist ist gehemmt, solange infolge…“ -/
def jahreszins (fristAbgelaufen : Bool) (betrag : Nat) : Rat := if fristAbgelaufen then (betrag : Rat)*4/100 else 0
theorem fall1 : jahreszins true 125 = 5 := by decide +kernel
theorem fall2 : jahreszins false 125 = 0 := by decide +kernel
end P94

namespace P95
/-- Folgeschaden und künftige Prämie proportional zur verbleibenden Summe bei positivem Ausgangswert.
@key p95 „Der Versicherer haftet nach dem Eintritt eines Versicherungsfalles für den durch einen…“ -/
def leistung (summe verbraucht schaden praemie : Nat) : Option (Nat × Rat) := if summe == 0 then none else some (min schaden (summe-verbraucht),(praemie : Rat)*(summe-verbraucht : Nat)/summe)
theorem fall1 : leistung 100 60 50 10 = some (40,4) := by decide +kernel
theorem fall2 : leistung 100 100 10 5 = some (0,0) := by decide +kernel
end P95

namespace P97
/-- Nur die besondere Zahlungsschranke bei Wiederherstellungsbindung des Gebäudes.
@key p97 „Ist der Versicherer nach den Versicherungsbestimmungen nur verpflichtet, die Entschädigungssumme zur Wiederherstellung…“ -/
def zahlungGesperrt (gebunden verwendungGesichert : Bool) := gebunden && !verwendungGesichert
theorem fall1 : zahlungGesperrt true false = true := by decide +kernel
theorem fall2 : zahlungGesperrt false false = false := by decide +kernel
end P97

namespace P98
/-- Bei Wiederherstellungsbindung vor Wiederherstellung. Gleiche Schranke bei Übertragung und Vollstreckung. Werk- oder Liefergläubiger müssen Wiederherstellung übernommen oder bewirkt haben.
@key p98 „Im Falle des § 97 kann die Forderung des Versicherungsnehmers auf die…“ -/
def erlaubt (erwerber werkOderLieferglaeubiger barvorschuss zweckgemaessVerwendet : Bool) := erwerber || werkOderLieferglaeubiger || (barvorschuss && zweckgemaessVerwendet)
theorem fall1 : erlaubt false false true false = false := by decide +kernel
theorem fall2 : erlaubt false false true true = true := by decide +kernel
end P98

namespace P104
/-- Zahlung nach §§ 102 und 103. Umfang des Hypothekenübergangs und Sperre gegenüber weiterhin geschütztem gleich- oder nachrangigem Gläubiger.
@key p104 „Soweit der Versicherer auf Grund der Vorschriften der §§ 102 und 103…“ -/
def uebergang (hypothek zahlung : Nat) (gleichOderNachrang leistungBleibt nachteil : Bool) := (min hypothek zahlung,gleichOderNachrang && leistungBleibt && nachteil)
theorem fall1 : uebergang 80 40 true true true = (40,true) := by decide +kernel
theorem fall2 : uebergang 80 40 true false true = (40,false) := by decide +kernel
end P104

namespace P105
/-- Fälle nach §§ 102 und 103. Schutz des berechtigten Hypothekeninteresses bis zur anderweitigen Versicherung. Schriftlicher Antrag beim Versicherer bis einschließlich Fristende.
@key p105 „Im Fall des § 102 Abs. 1 Satz 2, Abs. 2 Satz…“ -/
def abschlussOderFortsetzung (sonderfall anderweitig schriftlich praemienzusage : Bool) (antrag letzterTag : Nat) := sonderfall && !anderweitig && schriftlich && praemienzusage && decide (antrag ≤ letzterTag)
theorem fall1 : abschlussOderFortsetzung true false true true 4 4 = true := by decide +kernel
theorem fall2 : abschlussOderFortsetzung true false true true 5 4 = false := by decide +kernel
end P105

namespace P107
/-- Ausgabe als Bestätigungspflicht und Auskunftspflicht über Schutz und Summe gegenüber Hypothekargläubiger.
@key p107 „Der Versicherer ist verpflichtet, einem Hypothekargläubiger, der seine Hypothek angemeldet hat, die…“ -/
def pflichten (angemeldet verlangt : Bool) := (angemeldet,angemeldet && verlangt)
theorem fall1 : pflichten true false = (true,false) := by decide +kernel
theorem fall2 : pflichten true true = (true,true) := by decide +kernel
end P107

namespace P108
/-- Unzulässige Abweichung von § 96 und Ausschluss der Rechte nach §§ 101 bis 107b für eigene Hypotheken des Nehmers.
@key p108/abs1 „Von § 96 darf durch Vereinbarung nur in der Weise abgewichen werden,…“
@key p108/abs2 „Die durch die Vorschriften der §§ 101 bis 107b begründeten Rechte können…“ -/
def sperren (abweichung gleicheKuendigung eigeneHypothek : Bool) := (abweichung && !gleicheKuendigung,eigeneHypothek)
theorem fall1 : sperren true false true = (true,true) := by decide +kernel
theorem fall2 : sperren true true false = (false,false) := by decide +kernel
end P108

end AustrianLawLean.VersVG.GebaeudeUndHypotheken
