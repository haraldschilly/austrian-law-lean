/-!
# FAGG §§ 13, 17

RIS, Gesetzesnummer 20008847, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.FAGG.RuecktrittUndAkzessorischeVertraege

/- § 13 · https://offenesrecht.at/#/code/einheit/10230 -/
/-! FAGG § 13 · NOR40162339. Ausübung eines bestehenden Rücktrittsrechts. Die Fristgrenzen, die Eindeutigkeit der Erklärung und die Beurteilung der Unverzüglichkeit sind vorgegeben. Die Rücktrittsfunktion nach § 13a ist gesondert zu prüfen. -/
namespace P13
/-- Fortlaufende Tagesnummer ab gemeinsamem Bezugstag. -/
structure Datum where
  tag : Nat

inductive Form where
  | muster
  | andere

/-- @key p13/abs1 „an keine bestimmte Form gebunden“,
„innerhalb der Frist abgesendet“
Geprüft wird die Absendung im vorgegebenen Zeitfenster. Eine bloße Überschreitung
dieses Fensters sagt nichts über die Wirksamkeit einer vorzeitigen Erklärung aus. -/
def imFenster (von bis versand : Datum) (_form : Form) : Prop :=
  von.tag ≤ versand.tag ∧ versand.tag ≤ bis.tag

/-- @key p13/abs2 „auf der Website des Unternehmers“,
„unverzüglich eine Bestätigung“, „auf einem dauerhaften Datenträger“
Nur die Bestätigungspflicht aus dieser Bestimmung wird geprüft. -/
def bestaetigungErfuellt (ueberAngebot versandt unverzueglich dauerhaft : Bool) : Bool :=
  !ueberAngebot || (versandt && unverzueglich && dauerhaft)

theorem formUnabhaengig (a b d : Datum) :
    imFenster a b d .muster ↔ imFenster a b d .andere := Iff.rfl

theorem letzterTag (a b : Datum) (h : a.tag ≤ b.tag) (f : Form) :
    imFenster a b b f := ⟨h, Nat.le_refl _⟩

theorem danach (a b d : Datum) (h : b.tag < d.tag) (f : Form) :
    ¬ imFenster a b d f := fun zusage => Nat.not_le_of_lt h zusage.2

theorem webBestaetigung (v u d : Bool) :
    bestaetigungErfuellt true v u d = true ↔ v = true ∧ u = true ∧ d = true := by
  cases v <;> cases u <;> cases d <;> decide

end P13

/- § 17 · https://offenesrecht.at/#/code/einheit/10372 -/
/-! FAGG § 17 · NOR40162343 · Akzessorietät und wirksamer Rücktritt nach § 11 Abs. 1 sind Eingaben. Die Ausnahme vom Lastenverbot begründet für sich allein keinen Zahlungsanspruch. -/
namespace P17

/-- @key p17 „so gilt der Rücktritt auch für einen akzessorischen Vertrag“ -/
def erstreckt (ruecktritt11 akzessorisch : Bool) : Bool := ruecktritt11 && akzessorisch

/-- @key p17 „Außer den in §§ 15 und 16 angeführten Zahlungen“,
„keine sonstigen Lasten“
Eingabe ist eine aus dem erfassten Rücktritt resultierende Last. -/
def lastVerboten (ruecktritt11 akzessorisch zahlung15oder16 : Bool) : Bool :=
  erstreckt ruecktritt11 akzessorisch && !zahlung15oder16

theorem nurBeiErstreckung (r a z : Bool) (h : lastVerboten r a z = true) :
    erstreckt r a = true := (Bool.and_eq_true _ _ |>.mp h).1

theorem ausnahme (r a : Bool) : lastVerboten r a true = false := by simp [lastVerboten]

end P17

end AustrianLawLean.FAGG.RuecktrittUndAkzessorischeVertraege
