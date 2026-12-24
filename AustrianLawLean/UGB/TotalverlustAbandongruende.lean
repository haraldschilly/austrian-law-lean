/-!
# Seeversicherung, Totalverlust und Abandongründe (§§ 858–861 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 858 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022395/NOR12022395.html
* § 859 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022396/NOR12022396.html
* § 860 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022397/NOR12022397.html
* § 861 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022398/NOR12022398.html
-/
namespace AustrianLawLean.UGB.TotalverlustAbandongruende
namespace P858

/-- @key p858 „Im Falle des Totalverlustes“ voller Betrag vorbehaltlich der „nach § 800 ... zu machenden Abzüge“.
Grundbetrag vor §§ 859 und 860. Abzüge vorab nach § 800 bestimmt, Untergrenze null. -/
def grundbetrag (summe abzug800 : Nat) := summe - abzug800

theorem voll (s : Nat) : grundbetrag s 0 = s := rfl
theorem monoton (s a b : Nat) (h : a ≤ b) : grundbetrag s b ≤ grundbetrag s a := by
  unfold grundbetrag
  omega
example : grundbetrag 100 15 = 85 := rfl
example : grundbetrag 100 100 = 0 := rfl
example : grundbetrag 100 110 = 0 := rfl

end P858

namespace P859

inductive Zeitpunkt where
  | vorZahlung
  | nachZahlung

/-- @key p859/abs1 „Erlös des Geretteten“ vor Zahlung in Abzug
@key p859/abs3 „nachträglich Gerettete“ steht dem Versicherer zu, bei Unterversicherung „nur ein verhältnismäßiger Teil“.
Bei Totalverlust. Eingabe vor Zahlung als Erlös, nach Zahlung als Wert des Geretteten. Ausgabe als Abzug und nachträglicher Anspruch, ohne Rundung. Positiver Versicherungswert erforderlich. -/
def rettung (zeit : Zeitpunkt) (summe wert gerettet : Nat) : Option (Rat × Rat) :=
  if wert = 0 then none else
  let betrag := (gerettet : Rat) * min summe wert / wert
  match zeit with
  | .vorZahlung => some (betrag, 0)
  | .nachZahlung => some (0, betrag)

/-- @key p859/abs2 „Mit der Zahlung der Versicherungssumme“ Übergang der Rechte des Versicherten an der Sache. -/
def uebergang (zahlung : Option Nat) (jetzt : Nat) : Bool :=
  zahlung.any (fun t => decide (t ≤ jetzt))

theorem keineDoppelrolle (z : Zeitpunkt) (s w g : Nat) (a b : Rat)
    (h : rettung z s w g = some (a,b)) : a = 0 ∨ b = 0 := by
  cases z <;> unfold rettung at h <;> split at h <;> simp_all
theorem abZahlung (t : Nat) : uebergang (some t) t = true := by simp [uebergang, Option.any]
example : rettung .vorZahlung 50 100 21 = some (21/2,0) := by decide +kernel
example : rettung .nachZahlung 50 100 21 = some (0,21/2) := by decide +kernel
example : rettung .nachZahlung 100 100 21 = some (0,21) := by decide +kernel
example : uebergang (some 7) 6 = false := by decide

end P859

namespace P860

inductive Grundlage where
  | verkaufAufReise (reinerloes : Nat)
  | opferGrosseHaverei (verguetung : Nat)
  | ersatz541oder658 (verguetung : Nat)
  | sonstige

/-- @key p860 „Totalverlust in Ansehung des imaginären Gewinns“ und „Überschuß in Abzug“.
Voraussetzung nach § 856 extern geprüft. Vergleich mit dem Versicherungswert der Güter, nicht der Versicherungssumme des Gewinns. -/
def ueberschuss (gueterwert : Nat) : Grundlage → Nat
  | .verkaufAufReise n | .opferGrosseHaverei n | .ersatz541oder658 n => n - gueterwert
  | .sonstige => 0

/-- @key p860 „von der Versicherungssumme des imaginären Gewinns“.
Restbetrag nach diesem Abzug, im Modell mindestens null. -/
def rest (gewinnsumme gueterwert : Nat) (g : Grundlage) :=
  gewinnsumme - ueberschuss gueterwert g

theorem wertgrenze (s w n : Nat) (h : n ≤ w) :
    rest s w (.verkaufAufReise n) = s := by simp [rest, ueberschuss, Nat.sub_eq_zero_of_le h]
theorem gleichbehandlung (s w n : Nat) :
    rest s w (.opferGrosseHaverei n) = rest s w (.ersatz541oder658 n) := rfl
example : rest 30 100 (.verkaufAufReise 110) = 20 := rfl
example : rest 30 100 (.opferGrosseHaverei 100) = 30 := rfl
example : rest 30 100 (.ersatz541oder658 140) = 0 := rfl

end P860

namespace P861

inductive Gebiet where
  | europa
  | diesseits
  | jenseits

/-- @key p861/abs1/z2 „sechs, neun oder zwölf Monaten“
@key p861/abs1/z2/lita europäischer Hafen oder europäisches Meer einschließlich „Mittelländischen, Schwarzen und Asowschen Meeres“ samt Häfen
@key p861/abs1/z2/litb andere Gewässer „diesseits“ beider Kaps
@key p861/abs1/z2/litc „jenseits“ mindestens eines Kaps -/
def monate : Gebiet → Nat
  | .europa => 6
  | .diesseits => 9
  | .jenseits => 12

/-- @key p861/abs1 „zum vollen Betrage gegen Abtretung“ der Rechte
@key p861/abs1/z1 „wenn das Schiff verschollen ist“
@key p861/abs1/z2 Bedrohung durch Embargo, Aufbringung durch kriegführende Macht, hoheitliche Anhaltung oder Seeräuberei ohne Freigabe während der Frist
@key p861/abs2 „von dem Tage an“ der Unfallanzeige durch den Versicherten.
Nur Abandongrund. Die Kalenderfunktion liefert den ersten Zeitpunkt nach Fristablauf aus Anzeigetag und Monatszahl. Freigabe als erster Freigabezeitpunkt, none bei ausbleibender Freigabe. -/
def grund (verschollen bedrohtDurchGenanntenFall : Bool) (gebiet : Gebiet)
    (anzeige freigabe : Option Nat) (jetzt : Nat) (ablauf : Nat → Nat → Nat) : Bool :=
  verschollen || (bedrohtDurchGenanntenFall &&
    match anzeige with
    | none => false
    | some t =>
      let ende := ablauf t (monate gebiet)
      decide (t ≤ jetzt ∧ ende ≤ jetzt) && !(freigabe.any (fun f => decide (f < ende))))

theorem verschollenGenuegt (b : Bool) (g : Gebiet) (a f : Option Nat) (j : Nat) (k : Nat → Nat → Nat) :
    grund true b g a f j k = true := rfl
theorem ohneAnzeige (b : Bool) (g : Gebiet) (f : Option Nat) (j : Nat) (k : Nat → Nat → Nat) :
    grund false b g none f j k = false := by simp [grund]
-- Testuhr mit Monatsindizes für gleichbleibenden Kalendertag
example : grund false true .europa (some 1) none 7 Nat.add = true := by decide
example : grund false true .diesseits (some 1) none 7 Nat.add = false := by decide
example : grund false true .jenseits (some 1) (some 12) 13 Nat.add = false := by decide
example : grund false true .jenseits (some 1) (some 13) 13 Nat.add = true := by decide

end P861


/-- Fall einer Unterversicherung ohne Ersparnisse nach § 800.
Bei halber Deckung mindert ein vor Zahlung erzielter Rettungserlös
von 20 den Grundbetrag von 50 um 10. -/
theorem rettung_vor_zahlung :
    (P859.rettung .vorZahlung 50 100 20).map
      (fun p => (P858.grundbetrag 50 0 : Rat) - p.1) = some 40 := by decide +kernel

end AustrianLawLean.UGB.TotalverlustAbandongruende
