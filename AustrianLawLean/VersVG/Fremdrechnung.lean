/-!
# VersVG §§ 78, 79, 80

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 78 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026498/NOR12026498.html
* § 79 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026499/NOR12026499.html
* § 80 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026500/NOR12026500.html
-/
namespace AustrianLawLean.VersVG.Fremdrechnung

namespace P78
/-- Bei Fremdrechnung sind auch Wissen und Verhalten des Versicherten in dem für den Nehmer relevanten Umfang zu prüfen. Ausnahmen nach § 79 separat.
@key p78 „Soweit nach den Vorschriften dieses Bundesgesetzes die Kenntnis und das Verhalten des…“ -/
def einbeziehen (fremd wissenRelevant verhaltenRelevant : Bool) := (fremd && wissenRelevant,fremd && verhaltenRelevant)
theorem fall1 : einbeziehen true true false = (true,false) := by decide +kernel
theorem fall2 : einbeziehen false true true = (false,false) := by decide +kernel
end P78

namespace P79
/-- Kenntnisausnahme. Bei fehlendem nicht offengelegtem Auftrag kann der Versicherer den Einwand fehlenden Wissens zurückweisen. Unmöglichkeit rechtzeitiger Benachrichtigung bleibt eigenständig.
@key p79/abs1 „Auf die Kenntnis des Versicherten kommt es nicht an, wenn der Vertrag…“
@key p79/abs2 „Hat der Versicherungsnehmer den Vertrag ohne Auftrag des Versicherten abgeschlossen und beim…“ -/
def ausnahme (ohneWissen untunlich ohneAuftrag angezeigt einwandAbgelehnt : Bool) := untunlich || (ohneWissen && !(ohneAuftrag && !angezeigt && einwandAbgelehnt))
theorem fall1 : ausnahme true false true false true = false := by decide +kernel
theorem fall2 : ausnahme true true true false true = true := by decide +kernel
end P79

namespace P80
/-- Versicherung für eigene Rechnung mangels anderer Umstände und Sonderverweisung bei offener Interessenlage. Ausgabe als Eigenvermutung und spezielle Verweisung der zweiten Regel.
@key p80/abs1 „Ergibt sich aus den Umständen nicht, daß die Versicherung für einen anderen…“
@key p80/abs2 „Ist die Versicherung für Rechnung „wen es angeht“ genommen oder ist sonst…“ -/
def zuordnung (fremdErkennbar offen fremdesInteresseFestgestellt : Bool) := (!fremdErkennbar && !(offen && fremdesInteresseFestgestellt),offen && fremdesInteresseFestgestellt)
theorem fall1 : zuordnung false true true = (false,true) := by decide +kernel
theorem fall2 : zuordnung false false false = (true,false) := by decide +kernel
end P80

end AustrianLawLean.VersVG.Fremdrechnung
