/-!
# Seeversicherung (§§ 830–833 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 830 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022367/NOR12022367.html
* § 831 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022368/NOR12022368.html
* § 832 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022369/NOR12022369.html
* § 833 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022370/NOR12022370.html
-/
namespace AustrianLawLean.UGB.ZeitversicherungUndHafenwahl
namespace P830


/-- Zeitversicherung nach Abs. 1. Minuten auf der lokalen Zeitskala am Schiffsstandort. Letzter Fristtag extern bestimmt, Ende exklusiv.
@key p830/abs1 „Ist die Dauer der Versicherung nach Tagen, Wochen, Monaten oder…“
@key p830/abs2 „Bei der Berechnung der Zeit ist der Ort, wo sich…“ -/
def versichert (vertragstag letzterTag lokaleMinute : Nat) :=
  decide (vertragstag * 1440 + 720 ≤ lokaleMinute ∧ lokaleMinute < letzterTag * 1440 + 720)
theorem ende (v e : Nat) : versichert v e (e * 1440 + 720) = false := by simp [versichert]
example : versichert 0 1 719 = false := by decide
example : versichert 0 1 720 = true := by decide

end P830
namespace P831


inductive Ende where
  | ankunftNaechsterZielhafen | loeschungsende | verschollenheitsfrist
  deriving DecidableEq
/-- Schiff auf Zeit. Erklärung nur bei Mitteilung vor Reiseantritt. Ausgabe enthält Verlängerungsende, Prämienende für die Verlängerung und Ausschluss der Berufung auf Verschollenheit.
@key p831/abs1 „Ist im Falle der Versicherung des Schiffes auf Zeit das…“
@key p831/abs2 „Im Falle der Verlängerung hat der Versicherte für deren Dauer…“
@key p831/abs3 „Ist die Verlängerung ausgeschlossen, so kann der Versicherer, wenn die…“ -/
def folgen (unterwegs gegenabrede rechtzeitigAusgeschlossen loeschung verschollen fristRagtHinaus : Bool) :
    Option Ende × Option Ende × Bool :=
  if gegenabrede || rechtzeitigAusgeschlossen then (none, none, verschollen && fristRagtHinaus)
  else if unterwegs then
    let e := if loeschung then Ende.loeschungsende else Ende.ankunftNaechsterZielhafen
    (some e, some (if verschollen then .verschollenheitsfrist else e), false)
  else (none,none,false)
theorem ausschluss (u l v f : Bool) : (folgen u true false l v f).1 = none := rfl
example : folgen true false false true false false = (some .loeschungsende,some .loeschungsende,false) := rfl
example : folgen true false true false true true = (none,none,true) := rfl

end P831
namespace P832


/-- Wahlbefugnis unter bezeichneten Häfen. Eingaben sind Listen unterschiedlicher Hafenkennungen. Reihenfolge separat nach § 833.
@key p832 „Bei einer Versicherung nach einem oder dem anderen unter mehreren…“ -/
def befugt (alternativ : Bool) (bezeichnet gewaehlt : List Nat) : Bool :=
  gewaehlt.all (fun h => bezeichnet.contains h) && (!alternativ || decide (gewaehlt.length ≤ 1))
theorem fremd (h : Nat) (a : Bool) : befugt a [] [h] = false := rfl
example : befugt true [1,2] [1,2] = false := by decide
example : befugt false [1,2] [1,2] = true := by decide

end P832
namespace P833


/-- Mehrhafenfahrt. Explizit festgestellte Vereinbarung vor nicht widerlegter Policenreihenfolge, sonst nautische Reihenfolge. Teilfolge erlaubt Auslassungen.
@key p833/abs1 „Ist die Versicherung nach mehreren Häfen geschlossen oder dem Versicherten…“
@key p833/abs2 „Die in der Police enthaltene Reihenfolge wird, soweit nicht ein…“ -/
def zulaessig (vereinbart police : Option (List Nat)) (nautisch besucht : List Nat) : Prop :=
  besucht.Sublist (vereinbart.getD (police.getD nautisch))
theorem auslassen (v p : Option (List Nat)) (n : List Nat) : zulaessig v p n [] := List.nil_sublist _
example : zulaessig none (some [1,2,3]) [] [1,3] := by unfold zulaessig; decide
example : ¬ zulaessig (some [1,2]) (some [2,1]) [] [2,1] := by unfold zulaessig; decide

end P833

end AustrianLawLean.UGB.ZeitversicherungUndHafenwahl
