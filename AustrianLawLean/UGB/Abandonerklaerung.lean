/-!
# UGB §§ 866, 867, 868, 869

RIS, Gesetzesnummer 10001702, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.UGB.Abandonerklaerung

/- § 866 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022403/NOR12022403.html -/
namespace P866

/-- @key p866/abs1 „ohne Vorbehalt oder Bedingung“ und ganzer zur Unfallzeit der Seegefahr ausgesetzter Gegenstand
@key p866/abs2 „nur den verhältnismäßigen Teil“ bei Unterversicherung
@key p866/abs3 „unwiderruflich“
Anteile als Brüche des exponierten Gegenstands. Prüfung der Mindestdeckung der Erklärung, ohne Prüfung weiterer Normen. Ein späterer Widerrufsversuch bleibt unbeachtlich. -/
def erfuellt (vorbehalt bedingung _widerruf : Bool) (summe wert anteil nenner : Nat) : Bool :=
  !vorbehalt && !bedingung && decide (0 < wert ∧ 0 < nenner ∧ anteil ≤ nenner ∧
    min summe wert * nenner ≤ anteil * wert)

theorem unwiderruflich (v b : Bool) (s w a n : Nat) :
    erfuellt v b false s w a n = erfuellt v b true s w a n := rfl
theorem vorbehaltSperrt (b r : Bool) (s w a n : Nat) :
    erfuellt true b r s w a n = false := by simp [erfuellt]
example : erfuellt false false false 50 100 1 2 = true := by decide
example : erfuellt false false false 51 100 1 2 = false := by decide
example : erfuellt false true false 100 100 1 1 = false := by decide

end P866

/- § 867 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022404/NOR12022404.html -/
namespace P867

/-- @key p867 „sich nicht bestätigen“ oder „zur Zeit der Mitteilung ... nicht mehr bestehen“
Bei sonst gültiger Erklärung bleiben später eingetretene Ausschlussumstände für die Bindung beider Teile außer Betracht. -/
def bindend (bestaetigt beiMitteilung _spaetererAusschluss : Bool) := bestaetigt && beiMitteilung

theorem spaeterUnbeachtlich (b m : Bool) : bindend b m true = bindend b m false := rfl
theorem voraussetzungen (b m s : Bool) : bindend b m s = true ↔ b = true ∧ m = true := by simp [bindend]
example : bindend false true false = false := rfl
example : bindend true false false = false := rfl
example : bindend true true true = true := rfl

end P867

/- § 868 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022405/NOR12022405.html -/
namespace P868

/-- @key p868/abs1 „alle Rechte“ am Gegenstand
@key p868/abs2 „dinglichen Rechte“ zur Zeit der Erklärung, ausgenommen aufgrund gedeckter Gefahren.
Je Recht bei wirksamer Erklärung. Ausgabe als Rechtsübergang und Gewährpflicht. -/
def rechte (eigenesGegenstandsrecht dinglicheLast gedeckteGefahr : Bool) : Bool × Bool :=
  (eigenesGegenstandsrecht, dinglicheLast && !gedeckteGefahr)

/-- @key p868/abs3 „Nettofracht“ der Unfallreise, „erst nach der Abandonerklärung verdient“
@key p868/abs4 „selbständig versichert“
Eingabe ist der nach Distanzfrachtregeln bestimmte spätere Nettoanteil. Ausgabe als Zuweisung an den Schiffsversicherer und vom Frachtversicherer zu tragender entsprechender Verlust. -/
def fracht (schiffAbandonniert separat : Bool) (anteil : Nat) : Nat × Nat :=
  if schiffAbandonniert then (anteil, if separat then anteil else 0) else (0,0)

theorem ausnahme (e d : Bool) : (rechte e d true).2 = false := by simp [rechte]
theorem gleichlauf (s : Bool) (n : Nat) : (fracht s true n).1 = (fracht s true n).2 := by cases s <;> rfl
example : rechte true true false = (true,true) := rfl
example : fracht true false 20 = (20,0) := rfl
example : fracht false true 20 = (0,0) := rfl

end P868

/- § 869 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022406/NOR12022406.html -/
namespace P869

/-- @key p869/abs1 „angemessene Frist zu deren Prüfung abgelaufen“ und bei Verschollenheit glaubhafte Bescheinigungen über Abgangszeit und Nichtankunft während der Verschollenheitsfrist.
Fristablauf bezogen auf vollständige Mitteilung. Nur Schranke des Abs. 1. -/
def pruefung (urkunden frist verschollen abgang nichtangekommen : Bool) :=
  urkunden && frist && (!verschollen || (abgang && nichtangekommen))

inductive Anzeige where
  | erfolgt
  | ausstehend
  | nachgeholt (zeit : Nat)

/-- @key p869/abs2 „soweit er dazu imstande ist“ Anzeige anderer Versicherungen, Bodmereischulden und sonstiger Belastungen bei Erklärung. Status anhand des geschuldeten Umfangs vorgegeben.
Ausgabe als Verweigerungsrecht und besonderer Fristbeginn bei Nachholung. none trifft keine Aussage zum regulären Fristbeginn. -/
def folgen (status : Anzeige) (zahlungsfrist : Bool) : Bool × Option Nat :=
  match status with
  | .erfolgt => (false,none)
  | .ausstehend => (true,none)
  | .nachgeholt t => (false,if zahlungsfrist then some t else none)

theorem abgangNoetig (u f n : Bool) : pruefung u f true false n = false := by simp [pruefung]
theorem nachholung (t : Nat) : folgen (.nachgeholt t) true = (false,some t) := rfl
example : pruefung true true false false false = true := rfl
example : pruefung true true true true false = false := rfl
example : folgen .ausstehend false = (true,none) := rfl
example : folgen (.nachgeholt 7) false = (false,none) := rfl

end P869

end AustrianLawLean.UGB.Abandonerklaerung
