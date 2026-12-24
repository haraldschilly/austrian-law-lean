/-!
# UGB §§ 801, 802, 803, 804, 805

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 801 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022338/NOR12022338.html
* § 802 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022339/NOR12022339.html
* § 803 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022340/NOR12022340.html
* § 804 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022341/NOR12022341.html
* § 805 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022342/NOR12022342.html
-/
namespace AustrianLawLean.UGB.VersicherungswertUndRegress

namespace P801
/-- Gewinn oder Provision. Basis ist Taxe oder Güterwert nach § 799. Expliziter Anteil als Betrag nur bei Taxierung.
@key p801/abs1 „Bei der Versicherung von Gütern ist der imaginäre Gewinn oder die Provision,…“
@key p801/abs2 „Ist im Falle der Mitversicherung des imaginären Gewinns der Versicherungswert taxiert, aber…“
@key p801/abs3 „Die Vorschriften des Abs. 2 kommen auch im Falle der Mitversicherung der…“ -/
def mitversichert (vereinbart provision : Bool) (basis : Nat) (fest : Option Rat) : Rat := if vereinbart then fest.getD ((basis : Rat) * (if provision then 2 else 10) / 100) else 0
theorem fall1 : mitversichert true true 100 none = 2 := by decide +kernel
theorem fall2 : mitversichert true false 100 none = 10 := by decide +kernel
theorem fall3 : mitversichert false false 100 none = 0 := by decide +kernel
end P801

namespace P802
/-- Selbständig versicherter Gewinn oder Provision. Nur vermutete Taxe bei fehlender Taxierung und Zweifel.
@key p802 „Ist der imaginäre Gewinn oder die Provision selbständig versichert, der Versicherungswert jedoch…“ -/
def taxe (taxiert zweifel : Bool) (summe : Nat) : Option Nat := if !taxiert && zweifel then some summe else none
theorem fall1 : taxe false true 80 = some 80 := by decide +kernel
theorem fall2 : taxe true true 80 = none := by decide +kernel
end P802

namespace P803
/-- Bodmereigelder einschließlich Prämie versicherbar. Berufung auf Vermutung für Schiff, Fracht und Ladung bei fehlender Bezeichnung.
@key p803/abs1 „Die Bodmereigelder können einschließlich der Bodmereiprämie für den Bodmereigläubiger versichert werden.…“
@key p803/abs2 „Ist bei der Versicherung von Bodmereigeldern nicht angegeben, welche Gegenstände verbodmet sind,…“ -/
def vermutung (bezeichnet alleVerbodmet versicherer : Bool) := !bezeichnet && (alleVerbodmet || versicherer)
theorem fall1 : vermutung false false true = true := by decide +kernel
theorem fall2 : vermutung false false false = false := by decide +kernel
end P803

namespace P804
/-- Vorbehalte §§ 775,777 extern. Übergang nach Erfüllung, beglaubigte Urkunde auf Kosten des Versicherers bei Verlangen und Verantwortlichkeit für Beeinträchtigung übergegangener Rechte.
@key p804/abs1 „Hat der Versicherer seine Verpflichtungen erfüllt, so tritt er, soweit er einen…“
@key p804/abs2 „Der Versicherte ist verpflichtet, dem Versicherer, wenn er es verlangt, auf dessen…“
@key p804/abs3 „Der Versicherte ist verantwortlich für jede Handlung, durch die er jene Rechte…“ -/
def folgen (erfuellt : Bool) (ersatz drittanspruch : Nat) (verlangen beeintraechtigt : Bool) := let n := if erfuellt then min ersatz drittanspruch else 0; (n,decide (0 < n) && verlangen,decide (0 < n) && beeintraechtigt)
theorem fall1 : folgen true 40 90 true false = (40,true,false) := by decide +kernel
theorem fall2 : folgen false 40 90 true true = (0,false,false) := by decide +kernel
end P804

namespace P805
/-- Schaden bei Forderung mit seegefährdeter Sicherheit. Ausgabe Abtretungsumfang und Erfordernis vorheriger Schuldnerverfolgung.
@key p805/abs1 „Ist eine Forderung versichert, zu deren Deckung eine den Gefahren der See…“
@key p805/abs2 „Der Versicherte ist nicht verpflichtet, die ihm gegen den Schuldner zustehenden Rechte…“ -/
def abtretung (erfuellt : Bool) (rechte ersatz : Nat) := (if erfuellt then min rechte ersatz else 0,false)
theorem fall1 : abtretung true 90 40 = (40,false) := by decide +kernel
theorem fall2 : abtretung false 90 40 = (0,false) := by decide +kernel
end P805

end AustrianLawLean.UGB.VersicherungswertUndRegress
