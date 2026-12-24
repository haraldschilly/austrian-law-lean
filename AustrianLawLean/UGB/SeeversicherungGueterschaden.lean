/-!
# Seeversicherung, Ausbesserung und Güterschäden (§§ 874–877 UGB)

RIS, UGB (10001702), CC BY 4.0. Bearbeitete Quellen
* § 874 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022411/NOR12022411.html
* § 875 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022412/NOR12022412.html
* § 876 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022413/NOR12022413.html
* § 877 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022414/NOR12022414.html
-/
namespace AustrianLawLean.UGB.SeeversicherungGueterschaden
namespace P874

/-- @key p874/abs1 „erst später erhebliche Schäden“ und „ohne sein Verschulden unbekannt“
Nur die Ausnahme nach Beginn der Ausbesserung, § 873 im Übrigen vorausgesetzt. -/
def ausnahme (erstSpaeterEntdeckt erheblich unverschuldet : Bool) : Bool :=
  erstSpaeterEntdeckt && erheblich && unverschuldet

/-- @key p874/abs2 „bereits aufgewendeten Ausbesserungskosten“ soweit „ein höherer Erlös erzielt“.
Mehrerlös nur soweit durch die Ausbesserung verursacht. -/
def verguetung (rechtNachtraeglichAusgeuebt : Bool) (kosten mehrerloes : Nat) : Nat :=
  if rechtNachtraeglichAusgeuebt then min kosten mehrerloes else 0

theorem verschulden (s e : Bool) : ausnahme s e false = false := by simp [ausnahme]
theorem grenzen (k m : Nat) : verguetung true k m ≤ k ∧ verguetung true k m ≤ m :=
  ⟨Nat.min_le_left k m, Nat.min_le_right k m⟩
example : ausnahme true true true = true := rfl
example : verguetung true 50 30 = 30 := rfl
example : verguetung false 50 30 = 0 := rfl

end P874

namespace P875

/-- @key p875/abs1 „Vergleichung des Bruttowertes“ im Bestimmungshafen und „ebenso viele Prozente des Versicherungswertes“
Unbeschädigter Vergleichswert gemäß § 658 Abs. 1 als Eingabe. Nur Wertminderungen, ohne Rundung. -/
def schaden (versicherungswert intakt beschaedigt : Nat) : Option Rat :=
  if intakt = 0 ∨ beschaedigt > intakt then none
  else some ((versicherungswert : Rat) * (intakt - beschaedigt : Nat) / intakt)

/-- @key p875/abs2 „öffentlichen Verkauf“ oder „wenn der Versicherer einwilligt, durch Abschätzung“ -/
def wertnachweis (oeffentlicherVerkauf schaetzung einwilligung : Bool) : Bool :=
  oeffentlicherVerkauf || (schaetzung && einwilligung)

/-- @key p875/abs3 „außerdem die Besichtigungs-, Abschätzungs- und Verkaufskosten“ -/
def zusatzkosten (besichtigung schaetzung verkauf : Nat) := besichtigung + schaetzung + verkauf

theorem keineBasis (v b : Nat) : schaden v 0 b = none := by simp [schaden]
theorem schaetzungAllein (e : Bool) : wertnachweis false true e = e := by simp [wertnachweis]
example : schaden 80 100 75 = some 20 := by decide +kernel
example : schaden 10 3 2 = some (10/3 : Rat) := by decide +kernel
example : wertnachweis true false false = true := rfl
example : zusatzkosten 1 2 3 = 6 := rfl

end P875

namespace P876

/-- @key p876 „ebensovielen Prozenten des Versicherungswerts“ wie Wertanteil der auf der Reise verlorenen Güter.
Nur echter Teilverlust. Werte in derselben Einheit, keine Rundung. -/
def teilschaden (versicherung gesamt verloren : Nat) : Option Rat :=
  if 0 < verloren ∧ verloren < gesamt then some ((versicherung : Rat) * verloren / gesamt) else none

theorem keinVerlust (v g : Nat) : teilschaden v g 0 = none := by simp [teilschaden]
theorem keinTotalverlust (v g : Nat) : teilschaden v g g = none := by simp [teilschaden]
example : teilschaden 80 100 25 = some 20 := by decide +kernel
example : teilschaden 10 3 1 = some (10/3 : Rat) := by decide +kernel
example : teilschaden 80 25 26 = none := by decide +kernel

end P876

namespace P877

/-- @key p877/abs1 „Reinerlöse“ nach Abzug der „Fracht, der Zölle und Verkaufskosten“ im Vergleich zum Versicherungswert.
Unfallbedingter Verkauf auf der Reise vorausgesetzt. Vorzeichenbehafteter Nettoerlös, Schaden im Modell mindestens null. -/
def schaden (wert erloes fracht zoelle kosten : Nat) : Nat :=
  wert + fracht + zoelle + kosten - erloes

/-- @key p877/abs2 „erst mit dem Verkaufe“ und „haftet ... für den Eingang des Kaufpreises“
@key p877/abs3 „§§ 834 bis 838 bleiben unberührt“
Für den erfassten Unfallverkauf. Erstes Feld zeigt das Ende der übernommenen Gefahr, zweites die Haftung für den Kaufpreiseingang ab Verkauf. Andere Beendigungsgründe separat prüfen. -/
def verkaufsfolgen (verkaufszeit jetzt : Nat) : Bool × Bool :=
  (decide (verkaufszeit ≤ jetzt), decide (verkaufszeit ≤ jetzt))

theorem gedeckt (w e f z k : Nat) (h : w + f + z + k ≤ e) :
    schaden w e f z k = 0 := Nat.sub_eq_zero_of_le h
theorem beiVerkauf (t : Nat) : verkaufsfolgen t t = (true,true) := by simp [verkaufsfolgen]
example : schaden 100 80 5 3 2 = 30 := rfl
example : schaden 100 120 5 3 2 = 0 := rfl
example : verkaufsfolgen 8 7 = (false,false) := by decide

end P877


/-- Ein Viertel Wertminderung und ein Viertel Teilverlust ergeben bei
gleichem Versicherungswert im Beispiel den gleichen Grundschaden. -/
theorem gleicher_grundschaden :
    P875.schaden 80 100 75 = P876.teilschaden 80 100 25 := by decide +kernel

end AustrianLawLean.UGB.SeeversicherungGueterschaden
