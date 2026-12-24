/-!
# VersVG §§ 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 81 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026501/NOR12026501.html
* § 82 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026502/NOR12026502.html
* § 83 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026503/NOR12026503.html
* § 84 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026504/NOR12026504.html
* § 85 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026505/NOR12026505.html
* § 86 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026506/NOR12026506.html
* § 87 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026507/NOR12026507.html
* § 88 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026508/NOR12026508.html
* § 89 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026509/NOR12026509.html
* § 90 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026510/NOR12026510.html
* § 91 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026511/NOR12026511.html
* § 92 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026512/NOR12026512.html
* § 93 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12026513/NOR12026513.html
-/
namespace AustrianLawLean.VersVG.FeuerdeckungUndWert

namespace P81
/-- Feuerantrag an Abwesenden. Frist ab Absendung, abweichende wirksame fixe Dauer in Tagen. Kalenderende und § 862a ABGB separat.
@key p81/abs1 „Bei der Feuerversicherung erlischt ein dem Versicherer gemachter Antrag auf Abschließung, Verlängerung…“
@key p81/abs2 „Wird der Antrag einem Abwesenden gemacht, so beginnt die Frist mit der…“
@key p81/abs3 „Abweichende Bestimmungen sind nichtig. An die Stelle der Frist von zwei Wochen…“ -/
def fristTage (fixeDauer : Option Nat) := fixeDauer.getD 14
theorem fall1 : fristTage none = 14 := by decide +kernel
theorem fall2 : fristTage (some 21) = 21 := by decide +kernel
end P81

namespace P82
/-- Grundtatbestand je ursächlich festgestellter Feuergefahr vor weiteren Ausnahmen.
@key p82 „Der Versicherer haftet für den durch Brand, Explosion oder Blitzschlag entstehenden Schaden.…“ -/
def gefahr (brand explosion blitz : Bool) := brand || explosion || blitz
theorem fall1 : gefahr false false true = true := by decide +kernel
theorem fall2 : gefahr false false false = false := by decide +kernel
end P82

namespace P83
/-- Je versicherter Sache bei Brand, entsprechend Explosion oder Blitzschlag. Maßnahmen umfassen Löschen, Niederreißen und Ausräumen.
@key p83/abs1 „Im Falle eines Brandes hat der Versicherer den durch die Zerstörung oder…“
@key p83/abs2 „Diese Vorschriften sind auf die Haftung des Versicherers für den durch Explosion…“ -/
def grund (einwirkung unvermeidlicheFolge massnahme abhanden : Bool) := einwirkung || unvermeidlicheFolge || massnahme || abhanden
theorem fall1 : grund false false true false = true := by decide +kernel
theorem fall2 : grund false false false false = false := by decide +kernel
end P83

namespace P84
/-- Ausschluss nur für Brand oder Explosion. Militärmaßnahme setzt Anordnung durch Befehlshaber im Krieg oder nach Kriegszustandserklärung voraus.
@key p84 „Der Versicherer haftet nicht, wenn der Brand oder die Explosion durch ein…“ -/
def ausschluss (brandOderExplosion erdbeben qualifizierteMassnahme : Bool) := brandOderExplosion && (erdbeben || qualifizierteMassnahme)
theorem fall1 : ausschluss true false true = true := by decide +kernel
theorem fall2 : ausschluss false true true = false := by decide +kernel
end P84

namespace P85
/-- Erweiterung der Inbegriffsversicherung auf fremde Rechnung bei familiärer oder dienstlicher Beziehung und örtlicher Bindung.
@key p85 „Ist die Versicherung für einen Inbegriff von Sachen genommen worden, so erstreckt…“ -/
def erweiterung (familie dienst haushalt berufAmOrt : Bool) := (familie || dienst) && (haushalt || berufAmOrt)
theorem fall1 : erweiterung false true false true = true := by decide +kernel
theorem fall2 : erweiterung true false false false = false := by decide +kernel
end P85

namespace P86
/-- Haushalts- und Gebrauchsgegenstände, Arbeitsgeräte und Maschinen. Ersatzbeschaffung gleicher Art abzüglich Minderwert alt gegen neu. Übermäßiger Abzug als Eingabefehler.
@key p86 „Als Versicherungswert gilt bei Haushalts- und sonstigen Gebrauchsgegenständen, bei Arbeitsgerätschaften und Maschinen…“ -/
def wert (neu minderung : Nat) : Option Nat := if minderung ≤ neu then some (neu-minderung) else none
theorem fall1 : wert 100 30 = some 70 := by decide +kernel
theorem fall2 : wert 20 25 = none := by decide +kernel
end P86

namespace P87
/-- Bewegliche Sachen. Geltung der Taxe für den Vertragsabschluss. Eine Wertfestlegung zum Versicherungsfall ist unwirksam.
@key p87 „Ist bei der Versicherung beweglicher Sachen eine Taxe vereinbart, so gilt die…“ -/
def taxeBindet (beiEintritt erheblichZuHoch : Bool) := !beiEintritt && !erheblichZuHoch
theorem fall1 : taxeBindet false false = true := by decide +kernel
theorem fall2 : taxeBindet true false = false := by decide +kernel
end P87

namespace P88
/-- Gebäudewert nach örtlichem Bauwert und zustandsbedingtem Abzug einschließlich Alter und Abnützung.
@key p88 „Als Versicherungswert gilt bei Gebäuden der ortsübliche Bauwert unter Abzug eines dem…“ -/
def wert (bauwert abzug : Nat) : Option Nat := if abzug ≤ bauwert then some (bauwert-abzug) else none
theorem fall1 : wert 500 60 = some 440 := by decide +kernel
theorem fall2 : wert 500 500 = some 0 := by decide +kernel
end P88

namespace P89
/-- Entgangener Gewinn. Keine Taxe. Nur genehmigte Berechnungsregel, andernfalls keine Berechnung auf dieser Grundlage.
@key p89/abs1 „Bei der Versicherung des durch den Eintritt des Versicherungsfalles entgehenden Gewinnes kann…“
@key p89/abs2 „Mit Genehmigung der Aufsichtsbehörde können in den Versicherungsbedingungen Bestimmungen über die Berechnung…“ -/
def ersatz (taxe genehmigt : Bool) (rechnung wirklich : Nat) : Option Nat := if genehmigt && !taxe then some (min rechnung wirklich) else none
theorem fall1 : ersatz false true 90 70 = some 70 := by decide +kernel
theorem fall2 : ersatz true true 90 70 = none := by decide +kernel
end P89

namespace P90
/-- Gleiche Sache, Gewinn und sonstiger Schaden getrennt versichert. Je Mitteilung an beide Versicherer müssen Unverzüglichkeit, Identität und Summe geprüft sein.
@key p90/abs1 „Wer in Ansehung derselben Sache bei einem Versicherer für entgehenden Gewinn, bei…“
@key p90/abs2 „In der Mitteilung ist der Versicherer, bei welchem die andere Versicherung genommen…“ -/
def erfuellt (anErsten anZweiten : Bool) := anErsten && anZweiten
theorem fall1 : erfuellt true true = true := by decide +kernel
theorem fall2 : erfuellt true false = false := by decide +kernel
end P90

namespace P91
/-- Gebäudeversicherung nach § 39. Mindestende eines Kalendermonats vorab berechnet.
@key p91 „Bei der Gebäudeversicherung muß die im Falle einer nicht rechtzeitigen Zahlung der…“ -/
def ausreichend (monatsende gesetztesEnde : Nat) := decide (monatsende ≤ gesetztesEnde)
theorem fall1 : ausreichend 31 30 = false := by decide +kernel
theorem fall2 : ausreichend 31 31 = true := by decide +kernel
end P91

namespace P92
/-- Gesetzliche Wahrung durch Absendung bis zum dritten Folgetag. Nachteilige Verkürzung unbeachtlich, günstigere Regeln separat.
@key p92/abs1 „Der Pflicht zur Anzeige des Versicherungsfalles wird genügt, wenn die Anzeige binnen…“
@key p92/abs2 „Der Versicherer kann sich auf eine Vereinbarung, welche die Dauer oder die…“ -/
def gewahrt (eintritt versand : Nat) := decide (eintritt ≤ versand ∧ versand ≤ eintritt+3)
theorem fall1 : gewahrt 5 8 = true := by decide +kernel
theorem fall2 : gewahrt 5 9 = false := by decide +kernel
end P92

namespace P93
/-- Gebäudeveränderung vor Feststellung. Freigabe durch Einwilligung oder gebotene Maßnahme nach § 62 oder im öffentlichen Interesse.
@key p93 „Der Versicherungsnehmer darf bis zur Feststellung des an einem Gebäude entstehenden Schadens…“ -/
def erlaubt (festgestellt einwilligung pflicht62 oeffentlichGeboten : Bool) := festgestellt || einwilligung || pflicht62 || oeffentlichGeboten
theorem fall1 : erlaubt false false false true = true := by decide +kernel
theorem fall2 : erlaubt false false false false = false := by decide +kernel
end P93

end AustrianLawLean.VersVG.FeuerdeckungUndWert
