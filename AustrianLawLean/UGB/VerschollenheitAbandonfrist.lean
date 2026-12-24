/-!
# Seeversicherung, Verschollenheit und Abandonfrist (§§ 862–865 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 862 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022399/NOR12022399.html
* § 863 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022400/NOR12022400.html
* § 864 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022401/NOR12022401.html
* § 865 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022402/NOR12022402.html
-/
namespace AustrianLawLean.UGB.VerschollenheitAbandonfrist
namespace P862

inductive Strecke where
  | europa (segel : Bool)
  | gemischt (jenseitsEinesKaps : Bool)
  | ausserEuropa (durchschnittMonate : Rat)

/-- @key p862/abs2/z1 „bei Segelschiffen sechs, bei Dampfschiffen vier Monate“
@key p862/abs2/z2 „neun Monate“ diesseits beider Kaps, sonst zwölf
@key p862/abs2/z3 „nicht über zwei oder nicht über drei oder mehr als drei Monate“
Nur Segel- und Dampfschiffe. Nichtnegative Durchschnittsdauer und geografische Einordnung vorausgesetzt. -/
def monate : Strecke → Nat
  | .europa segel => if segel then 6 else 4
  | .gemischt fern => if fern then 12 else 9
  | .ausserEuropa d => if d ≤ 2 then 6 else if d ≤ 3 then 9 else 12

/-- @key p862/abs3 „Im Zweifel ist die längere Frist abzuwarten.“ Paarweiser Vergleich möglicher Strecken. -/
def zweifel (a b : Strecke) := max (monate a) (monate b)

/-- @key p862/abs1 „Reise angetreten“, „Bestimmungshafen nicht erreicht“ und „keine Nachrichten“ innerhalb der maßgeblichen Frist. -/
def verschollen (abgegangen abgelaufen ankunftInFrist nachrichtInFrist : Bool) :=
  abgegangen && abgelaufen && !ankunftInFrist && !nachrichtInFrist

theorem laenger (a b : Strecke) : monate a ≤ zweifel a b := Nat.le_max_left _ _
theorem nachrichtSperrt (a b c : Bool) : verschollen a b c true = false := by simp [verschollen]
example : monate (.ausserEuropa 2) = 6 := by decide +kernel
example : monate (.ausserEuropa 3) = 9 := by decide +kernel
example : monate (.ausserEuropa (7/2)) = 12 := by decide +kernel
example : zweifel (.europa false) (.gemischt false) = 9 := rfl
example : verschollen true true false false = true := rfl

end P862

namespace P863

/-- @key p863 „von dem Tage an, bis zu welchem die letzte Nachricht reicht“ und „nach sicherer Nachricht zuletzt befunden“.
Ausgabe als Bezugstag und Ausgangspunkt zur erneuten Streckenbestimmung. Bei Nachrichten seit Abgang sind Berichtstag und letzter sicherer Ort getrennt vom Eingangstag vorgegeben. -/
def bezug {Ort : Type} (abgang : Nat × Ort) (letzte : Option (Nat × Ort)) : Nat × Ort :=
  letzte.getD abgang

theorem ohneNachricht {Ort : Type} (a : Nat × Ort) : bezug a none = a := rfl
theorem neueBasis {Ort : Type} (a b : Nat × Ort) (t : Nat) (o : Ort) :
    bezug a (some (t,o)) = bezug b (some (t,o)) := rfl
example : bezug (1,"A") (some (8,"B")) = (8,"B") := rfl
example : bezug (1,"A") none = (1,"A") := rfl

end P863

namespace P864

inductive Fall where
  | verschollen (zielEuropa : Bool)
  | aufbringungAnhaltungNehmung (unfallImGebiet : Bool)

/-- @key p864/abs2 „sechs Monate“ bei europäischem Ziel im Verschollenheitsfall oder europäischem Unfallgebiet im anderen Fall, „übrigen Fällen ... neun Monate“.
Gebiet umfasst europäische Häfen und Meere einschließlich aller Häfen und Teile des Mittelmeeres, Schwarzen und Asowschen Meeres. -/
def monate : Fall → Nat
  | .verschollen e | .aufbringungAnhaltungNehmung e => if e then 6 else 9

/-- @key p864/abs2 „Ablaufe der in den §§ 861, 862 bezeichneten Fristen“
@key p864/abs3 „Bei der Rückversicherung ... Ablaufe des Tages“ der Erklärung gegenüber dem Rückversicherten.
some nur bei Rückversicherung mit bekanntem Tagesende. -/
def beginn (regelablauf : Nat) (rueckversicherungTagesende : Option Nat) :=
  rueckversicherungTagesende.getD regelablauf

/-- @key p864/abs1 „innerhalb der Abandonfrist zugegangen“
Kalendergerecht ermitteltes Fenster vom ersten eingeschlossenen bis zum ersten ausgeschlossenen Zeitpunkt. -/
def rechtzeitig (start ende zugang : Nat) := decide (start ≤ zugang ∧ zugang < ende)

theorem fristArten (f : Fall) : monate f = 6 ∨ monate f = 9 := by
  cases f with
  | verschollen e | aufbringungAnhaltungNehmung e => cases e <;> decide
theorem ablauf (s e : Nat) : rechtzeitig s e e = false := by simp [rechtzeitig]
example : monate (.verschollen false) = 9 := rfl
example : monate (.aufbringungAnhaltungNehmung true) = 6 := rfl
example : beginn 1 (some 4) = 4 := rfl
example : rechtzeitig 4 10 9 = true := by decide

end P864

namespace P865

/-- @key p865/abs1 „Nach dem Ablaufe ... unstatthaft“ und „unbeschadet“ sonstiger Ersatzrechte.
@key p865/abs2 „im Falle der Verschollenheit ... Ersatz eines Totalschadens“
Nach versäumter Frist. Ausgabe als Abandonbefugnis und besondere Befugnis zur Totalschadensforderung vor Wiederauftauchen. Sonstige Ansprüche gesondert prüfen. -/
def nachFrist (verschollen : Bool) : Bool × Bool := (false, verschollen)

/-- @key p865/abs2 „wieder zum Vorscheine“, „Totalverlust nicht vorliegt“, „auf Verlangen ... gegen Verzicht“ auf Rechte nach § 859.
Nach Versäumung bei Verschollenheit und erfolgter Zahlung. true bedeutet Rückerstattung der Versicherungssumme gegen Verzicht und Beschränkung auf etwaigen Teilschaden. -/
def rueckerstattung (wiedergefunden keinTotalverlustFestgestellt verlangen verzicht859 : Bool) :=
  wiedergefunden && keinTotalverlustFestgestellt && verlangen && verzicht859

theorem ausgeschlossen (v : Bool) : (nachFrist v).1 = false := rfl
theorem ohneVerzicht (w k v : Bool) : rueckerstattung w k v false = false := by simp [rueckerstattung]
example : nachFrist true = (false,true) := rfl
example : rueckerstattung true true true true = true := rfl
example : rueckerstattung true false true true = false := rfl
example : rueckerstattung true true false true = false := rfl

end P865


/-- Fall mit unverändertem europäischem Ziel. Der letzte sichere Standort
ergibt nun eine gemischte Strecke diesseits beider Kaps. Die Verschollenheitsfrist
beträgt ab Tag 8 neun Monate. Die anschließende Abandonfrist bleibt sechs Monate. -/
theorem neue_strecke :
    let alt := (1, P862.Strecke.europa false)
    let neu := P863.bezug alt (some (8, .gemischt false))
    P862.monate alt.2 = 4 ∧ neu.1 = 8 ∧ P862.monate neu.2 = 9 ∧
      P864.monate (.verschollen true) = 6 := by decide +kernel

end AustrianLawLean.UGB.VerschollenheitAbandonfrist
