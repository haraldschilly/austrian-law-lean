/-!
# GmbHG §§ 19, 21, 24a

RIS, Gesetzesnummer 10001720, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.GmbHG.GeschaeftsfuehrungErgaenzung

/- § 19 · https://offenesrecht.at/#/code/einheit/10380 -/
/-! GmbHG § 19 · NOR12023006 · Die wirksame Vertretung durch die Geschäftsführer ist Voraussetzung. Geprüft wird das Handeln im Gesellschaftsnamen. Die Beurteilung der Umstände ist Eingabe. -/
namespace P19

/-- @key p19 „ausdrücklich im Namen der Gesellschaft“,
„ob die Umstände ergeben, daß es nach dem Willen der Beteiligten für die Gesellschaft geschlossen werden sollte“ -/
def gesellschaftsgeschaeft (ausdruecklich ausUmstaenden : Bool) : Bool :=
  ausdruecklich || ausUmstaenden

/-- @key p19 „berechtigt und verpflichtet“
Erfasst die Zurechnung aus dieser Norm bei sonst wirksamem Rechtsgeschäft. -/
def zurechnung (wirksamVertreten ausdruecklich ausUmstaenden : Bool) : Bool :=
  wirksamVertreten && gesellschaftsgeschaeft ausdruecklich ausUmstaenden

theorem formenGleichwertig (w : Bool) : zurechnung w true false = zurechnung w false true := rfl
theorem keineOffenlegung (w : Bool) : zurechnung w false false = false := by cases w <;> rfl

end P19

/- § 21 · https://offenesrecht.at/#/code/einheit/10384 -/
/-! GmbHG § 21 · NOR12023008 · Geschäftsführung im Innenverhältnis. Geprüft werden ausschließlich die Verbote der Abs. 1 und 2. Die Eingaben beschreiben die einschlägige gesellschaftsvertragliche Regelung. -/
namespace P21

inductive Ordnung where
  | gesetzlich
  | jederAllein
  | sonstige

/-- @key p21/abs1 „Sind mehrere Geschäftsführer vorhanden“,
„keiner allein“, „es sei denn, daß Gefahr im Verzug ist“ -/
def alleinverbot (mehrere : Bool) (ordnung : Ordnung) (gefahr : Bool) : Bool :=
  match ordnung with
  | .gesetzlich => mehrere && !gefahr
  | _ => false

/-- @key p21/abs2 „jeder Geschäftsführer für sich allein“,
„Widerspruch erhebt“, „es sei denn, daß der Gesellschaftsvertrag etwas anderes bestimmt“ -/
def unterbleiben (ordnung : Ordnung) (widerspruch abweichung : Bool) : Bool :=
  match ordnung with
  | .jederAllein => widerspruch && !abweichung
  | _ => false

theorem gefahrAusnahme (m : Bool) (o : Ordnung) : alleinverbot m o true = false := by
  cases o <;> simp [alleinverbot]

theorem getrennteRegime (m g w a : Bool) (o : Ordnung) :
    ¬ (alleinverbot m o g = true ∧ unterbleiben o w a = true) := by
  cases o <;> simp [alleinverbot, unterbleiben]

end P21

/- § 24a · https://offenesrecht.at/#/code/einheit/10388 -/
/-! GmbHG § 24a · NOR12160326 · Auskunft gegenüber der Gesellschaft nach Beendigung der Organstellung. Die Eingaben sind rechtlich ermittelte Zeitpunkte. Die Kalenderfunktion liefert den ersten ausgeschlossenen Zeitpunkt nach fünf Jahren. Zumutbarkeit ist eine Wertung. -/
namespace P24a

/-- @key p24a „für die Dauer von fünf Jahren nach Beendigung ihrer Organstellung“,
„im Rahmen des Zumutbaren“, „Geschäfte und Vermögenswerte der Gesellschaft aller Art“
beginn ist der erste Zeitpunkt nach dem Ausscheiden. -/
def auskunft (nachFuenfJahren : Nat → Nat) (beginn anfrage : Nat)
    (gesellschaft zumutbar geschaeft vermoegenswert : Bool) : Bool :=
  decide (beginn ≤ anfrage ∧ anfrage < nachFuenfJahren beginn) &&
    gesellschaft && zumutbar && (geschaeft || vermoegenswert)

theorem nachFrist (f : Nat → Nat) (b t : Nat) (g z s v : Bool) (h : f b ≤ t) :
    auskunft f b t g z s v = false := by
  simp [auskunft, Nat.not_lt_of_ge h]

theorem unzumutbar (f : Nat → Nat) (b t : Nat) (g s v : Bool) :
    auskunft f b t g false s v = false := by simp [auskunft]

theorem gleicheReichweite (f : Nat → Nat) (b t : Nat) (g z : Bool) :
    auskunft f b t g z true false = auskunft f b t g z false true := rfl

end P24a

end AustrianLawLean.GmbHG.GeschaeftsfuehrungErgaenzung
