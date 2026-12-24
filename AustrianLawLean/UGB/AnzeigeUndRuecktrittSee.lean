/-!
# UGB §§ 806, 807, 808, 809, 810, 811, 812

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 806 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022343/NOR12022343.html
* § 807 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022344/NOR12022344.html
* § 808 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022345/NOR12022345.html
* § 809 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022346/NOR12022346.html
* § 810 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022347/NOR12022347.html
* § 811 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022348/NOR12022348.html
* § 812 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022349/NOR12022349.html
-/
namespace AustrianLawLean.UGB.AnzeigeUndRuecktrittSee

namespace P806
/-- Je erheblichem Umstand bei Vertragsschluss für eigene oder fremde Rechnung. Vertreterwissen nur bei Abschluss durch ihn.
@key p806/abs1 „Der Versicherungsnehmer ist sowohl im Falle der Versicherung für eigene Rechnung als…“
@key p806/abs2 „Wenn der Vertrag für den Versicherungsnehmer durch einen Vertreter abgeschlossen wird, so…“ -/
def anzeigen (erheblich nehmerWeiss vertreterSchliesst vertreterWeiss : Bool) := erheblich && (nehmerWeiss || (vertreterSchliesst && vertreterWeiss))
theorem fall1 : anzeigen true false true true = true := by decide +kernel
theorem fall2 : anzeigen false true true true = false := by decide +kernel
end P806

namespace P807
/-- Fremdrechnung. Rechtzeitiges Wissen umfasst mögliche Benachrichtigung ohne außergewöhnliche Maßnahmen. Auftragsausnahme betrifft nur den Versicherten.
@key p807/abs1 „Im Falle der Versicherung für fremde Rechnung müssen dem Versicherer bei dem…“
@key p807/abs2 „Die Kenntnis des Versicherten oder eines Zwischenbeauftragten kommt jedoch nicht in Betracht,…“
@key p807/abs3 „Die Kenntnis des Versicherten kommt auch dann nicht in Betracht, wenn die…“ -/
def zusaetzlich (versicherterRechtzeitig zwischenpersonRechtzeitig ohneAuftrag ohneWissen mangelAngezeigt : Bool) := zwischenpersonRechtzeitig || (versicherterRechtzeitig && !(ohneAuftrag && ohneWissen && mangelAngezeigt))
theorem fall1 : zusaetzlich true false true true true = false := by decide +kernel
theorem fall2 : zusaetzlich true true true true true = true := by decide +kernel
end P807

namespace P808
/-- Unterlassene Anzeige eines erheblichen Umstands. Arglistiges Entziehen nur bei relevanter Person und ursächlicher Unkenntnis.
@key p808/abs1 „Der Versicherer kann von dem Vertrage zurücktreten, wenn den Vorschriften der §§…“
@key p808/abs2 „Der Rücktritt ist ausgeschlossen, wenn der Versicherer den nicht angezeigten Umstand kannte…“ -/
def grund (unterlassen pflichtwidrig arglistig versichererWusste schuldlos : Bool) := unterlassen && (pflichtwidrig || arglistig) && !versichererWusste && !schuldlos
theorem fall1 : grund true false true false false = true := by decide +kernel
theorem fall2 : grund true true false false true = false := by decide +kernel
end P808

namespace P809
/-- Rücktritt wegen unrichtiger Anzeige. Kenntnis betrifft die Unrichtigkeit, Verschulden die Falschangabe.
@key p809/abs1 „Der Versicherer kann von dem Vertrag auch dann zurücktreten, wenn über einen…“
@key p809/abs2 „Der Rücktritt ist ausgeschlossen, wenn die Unrichtigkeit dem Versicherer bekannt war oder…“ -/
def ruecktritt (erheblich unrichtig kenntnis verschulden : Bool) := erheblich && unrichtig && !kenntnis && verschulden
theorem fall1 : ruecktritt true true false true = true := by decide +kernel
theorem fall2 : ruecktritt true true true true = false := by decide +kernel
end P809

namespace P810
/-- Rücktrittsausdehnung auf übrige Gegenstände nur bei negativem hypothetischem Vertragsschluss zu gleichen Bedingungen.
@key p810 „Liegen die Voraussetzungen, unter denen der Versicherer zum Rücktritte berechtigt ist, in…“ -/
def ausdehnung (teilrecht haetteGleichAbgeschlossen : Bool) := teilrecht && !haetteGleichAbgeschlossen
theorem fall1 : ausdehnung true true = false := by decide +kernel
theorem fall2 : ausdehnung true false = true := by decide +kernel
end P810

namespace P811
/-- Teilmodell Frist und Fortbestand der Entschädigung bei vorherigem gedecktem Unfall. Wochengrenze ab vollständiger Kenntnis extern berechnet, erster ausgeschlossener Zeitpunkt. Prämie und Rückabwicklung separat.
@key p811/abs1 „Der Rücktritt kann nur innerhalb einer Woche erfolgen. Die Frist beginnt mit…“
@key p811/abs2 „Der Rücktritt erfolgt durch Erklärung gegenüber dem Versicherungsnehmer. Tritt der Versicherer zurück,…“
@key p811/abs3 „Tritt der Versicherer zurück, nachdem ein Unfall, für den der Versicherer haftet,…“ -/
def pruefung (kenntnis erklaerung grenze : Nat) (gegenueberNehmer vorherGedeckt einflussEintritt einflussUmfang : Bool) := (gegenueberNehmer && decide (kenntnis ≤ erklaerung ∧ erklaerung < grenze), vorherGedeckt && !einflussEintritt && !einflussUmfang)
theorem fall1 : pruefung 1 7 8 true true false false = (true,true) := by decide +kernel
theorem fall2 : pruefung 1 8 8 true true true false = (false,false) := by decide +kernel
end P811

namespace P812
/-- Prämienpflicht des Versicherungsnehmers. Ohne abweichende Vereinbarung sofort nach Abschluss, bei verlangter Police Zug um Zug. none für gesonderte Vereinbarung.
@key p812/abs1 „Die Prämie ist, sofern nicht ein anderes vereinbart ist, sofort nach dem…“
@key p812/abs2 „Zur Zahlung der Prämie ist der Versicherungsnehmer verpflichtet.…“ -/
def faellig (abweichend policeVerlangt ausgeliefert : Bool) : Option Bool := if abweichend then none else some (!policeVerlangt || ausgeliefert)
theorem fall1 : faellig false true false = some false := by decide +kernel
theorem fall2 : faellig false false false = some true := by decide +kernel
theorem fall3 : faellig true false false = none := by decide +kernel
end P812

end AustrianLawLean.UGB.AnzeigeUndRuecktrittSee
