/-!
# Seeversicherung und Teilschäden nach §§ 878 bis 881 UGB

RIS, UGB (10001702), CC BY 4.0. Quellen der bearbeiteten Normtexte
* § 878 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022415/NOR12022415.html
* § 879 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022416/NOR12022416.html
* § 880 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022417/NOR12022417.html
* § 881 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022418/NOR12022418.html

Eigenständiges Rechenmodell. Beträge in derselben Einheit, ohne Rundung.
Die rechtliche Einordnung der Eingaben und die Ermittlung des Schadens
nach § 875 sind vorausgesetzt. Ein negatives Ergebnis nach Abzug des
Überschusses wird im Modell auf null begrenzt. Die Berechnung nach § 881
setzt die vorherige Berücksichtigung von § 800 voraus.
-/
namespace AustrianLawLean.UGB.SeeversicherungTeilschaden

namespace P878

/-- @key p878/abs1 „bedungenen oder in deren Ermangelung der üblichen Fracht“
@key p878/abs2 „ebensovielen Prozenten der Taxe“
Bei Teilverlust in Geldeinheiten. Nur die nach § 793 Abs. 4 maßgebliche Taxe wird als some eingegeben. Ungültige Bezugsgrößen ergeben none. -/
def schaden (bedungen : Option Nat) (ueblich verloren : Nat) (taxe : Option Nat) : Option Rat :=
  let basis := bedungen.getD ueblich
  if basis = 0 ∨ verloren > basis then none else
    match taxe with
    | none => some (verloren : Rat)
    | some t => some ((t : Rat) * verloren / basis)

theorem vorrang (b u v w : Nat) (t : Option Nat) :
    schaden (some b) u v t = schaden (some b) w v t := rfl
theorem ohneTaxe (b v : Nat) (h : b ≠ 0) (k : v ≤ b) :
    schaden none b v none = some (v : Rat) := by simp [schaden,h,Nat.not_lt.mpr k]
example : schaden none 3 1 (some 10) = some (10/3 : Rat) := by decide +kernel
example : schaden (some 40) 60 10 (some 80) = some 20 := by decide +kernel
example : schaden none 0 0 (some 5) = none := by decide +kernel

end P878

namespace P879

inductive Fall where
  | beschaedigt
  | teilweiseFehlend (ueberschuss860 : Nat)

/-- @key p879/abs1 „in beschädigtem Zustand“ Anteil Schaden nach § 875 am Versicherungswert
@key p879/abs2 „nicht angelangten Teiles“ Anteil am Wert aller Güter
@key p879/abs3 „imaginären Gewinns“ und „Überschuß in Abzug“
Je Fall ein gesonderter Anteil. Überschuss bei fehlenden Voraussetzungen null. Ausgabe mit Untergrenze null. -/
def betrag (fall : Fall) (gewinn : Bool) (versichert teil gesamt : Nat) : Option Rat :=
  if gesamt = 0 ∨ teil > gesamt then none else
  let brutto := (versichert : Rat) * teil / gesamt
  match fall with
  | .beschaedigt => some brutto
  | .teilweiseFehlend u => some (if gewinn then max 0 (brutto - u) else brutto)

theorem provision (v t g a b : Nat) :
    betrag (.teilweiseFehlend a) false v t g = betrag (.teilweiseFehlend b) false v t g := rfl
theorem gleichBeiBeschaedigung (v t g : Nat) :
    betrag .beschaedigt true v t g = betrag .beschaedigt false v t g := rfl
example : betrag .beschaedigt true 100 1 4 = some 25 := by decide +kernel
example : betrag (.teilweiseFehlend 7) true 100 1 4 = some 18 := by decide +kernel
example : betrag (.teilweiseFehlend 7) false 100 1 4 = some 25 := by decide +kernel
example : betrag (.teilweiseFehlend 30) true 100 1 4 = some 0 := by decide +kernel

end P879

namespace P880

/-- @key p880 „Bodmerei- oder Havereigeldern“, „Ausfalle“ infolge „späterer Unfälle“.
Teilweiser Verlust vorausgesetzt. Vergleich der Deckung desselben Gegenstands mit und ohne die späteren Unfälle unter sonst gleichen Umständen. Nur der zusätzliche Fehlbetrag zählt. -/
def ausfall (forderung ohneUnfall mitUnfall : Nat) : Nat :=
  (forderung - mitUnfall) - (forderung - ohneUnfall)

theorem volleDeckung (f o m : Nat) (h : f ≤ m) : ausfall f o m = 0 := by
  unfold ausfall
  omega
theorem nurMehrverlust (f o m : Nat) (h : o ≤ f) : ausfall f o m = o - m := by
  unfold ausfall
  omega
example : ausfall 100 120 80 = 20 := rfl
example : ausfall 100 90 80 = 10 := rfl
example : ausfall 100 70 70 = 0 := rfl

end P880

namespace P881

/-- @key p881 „vollständig zu vergüten“, „unbeschadet der Vorschrift des § 800“, „verhältnismäßigen Teil“
Eingabe ist der nichtnegative Schaden nach §§ 872 bis 880 nach Ausscheidung einschlägiger Ersparnisse nach § 800. Unterversicherung proportional gemäß § 792. Kein Mehrersatz bei Überdeckung. -/
def ersatz (netto : Rat) (summe wert : Nat) : Option Rat :=
  if wert = 0 ∨ netto < 0 then none
  else if summe < wert then some (netto * summe / wert) else some netto

theorem voll (n : Rat) (s w : Nat) (h : w ≠ 0) (k : w ≤ s) (a : ¬ n < 0) :
    ersatz n s w = some n := by simp [ersatz,h,Nat.not_lt.mpr k,a]
theorem keinNenner (n : Rat) (s : Nat) : ersatz n s 0 = none := by simp [ersatz]
example : ersatz 10 1 3 = some (10/3 : Rat) := by decide +kernel
example : ersatz 40 100 100 = some 40 := by decide +kernel
example : ersatz 40 120 100 = some 40 := by decide +kernel

end P881


/-- Fallbeispiel. Von 40 Einheiten Fracht gehen 10 verloren. Die maßgebliche
Taxe beträgt 80. Ohne Ersparnisse und bei einer Deckung von 60 aus 80
verbleiben 15 Einheiten Ersatz. -/
theorem fracht_mit_unterversicherung :
    (P878.schaden (some 40) 40 10 (some 80)).bind
      (fun schaden => P881.ersatz schaden 60 80) = some 15 := by decide +kernel

end AustrianLawLean.UGB.SeeversicherungTeilschaden
