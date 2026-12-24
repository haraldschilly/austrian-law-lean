/-!
# UGB §§ 898, 899, 900

RIS, Gesetzesnummer 10001702, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.UGB.SeeversicherungVeraeusserung

/- § 898 · https://offenesrecht.at/#/code/einheit/10965 -/
/-! UGB § 898 · NOR12022435 · Wahlrecht bei Zahlungsunfähigkeit. Zeitpunkte in gleicher Auflösung. Optionale Sicherheit ist bereits als genügend für die Erfüllung beurteilt. Die Wahl bezeichnet genau eine Alternative. -/
namespace P898

inductive Wahl where
  | ruecktrittGanzePraemieZurueck
  | ruecktrittGanzePraemieEinbehalten
  | neuAufKostenVersicherer
  deriving DecidableEq

/-- @key p898 „zahlungsunfähig geworden“, „nach seiner Wahl“, „genügende Sicherheit“ bevor Rücktritt oder Neuversicherung erfolgt. -/
def ausuebung (insolvent : Bool) (sicherheit : Option Nat) (zeit : Nat) (w : Wahl) : Option Wahl :=
  if insolvent && !(sicherheit.any (fun s => decide (s < zeit))) then some w else none

theorem sperre (s t : Nat) (h : s < t) (w : Wahl) :
    ausuebung true (some s) t w = none := by simp [ausuebung, Option.any, h]
theorem freieWahl (t : Nat) (w : Wahl) : ausuebung true none t w = some w := rfl

end P898

/- § 899 · https://offenesrecht.at/#/code/einheit/10970 -/
/-! UGB § 899 · NOR12022436 · Veräußerung durch den Versicherten bzw. entsprechende Anwendung bei Zwangsversteigerung. Monatsfristen sind extern berechnet. Die Verweisung auf §§ 406 bis 408 BGB wird nicht aufgelöst. Geprüft werden einzelne Rechtsfolgen. -/
namespace P899

inductive Praemie where
  | gesamtschuld
  | erwerberBefreit
  deriving DecidableEq

/-- @key p899/abs1 „während der Dauer seines Eigentums“ und „als Gesamtschuldner“
@key p899/abs4 „Kündigt der Erwerber, so haftet er für die Prämie nicht.“
@key p899/abs5 „Bei einer Zwangsversteigerung“ entsprechende Anwendung.
Erste Komponente betrifft den Eintritt für das betrachtete Recht oder die Pflicht. -/
def eintritt (entstandenImEigentum wirksamGekuendigt : Bool) : Bool × Praemie :=
  (entstandenImEigentum, if wirksamGekuendigt then .erwerberBefreit else .gesamtschuld)

/-- @key p899/abs2 „erst dann ... wenn er von ihr Kenntnis erlangt“
@key p899/abs3 „haftet nicht“ für ohne Veräußerung ausgebliebene Gefahren.
Ausgaben: Kenntnisschwelle erfüllt, Haftungsausschluss nach Abs. 3. -/
def versicherer (kenntnis auchOhneVerkauf : Bool) : Bool × Bool :=
  (kenntnis, !auchOhneVerkauf)

/-- @key p899/abs4 „ohne Einhaltung einer Kündigungsfrist“, „innerhalb eines Monats nach dem Erwerb“, sonst Monat ab Kenntnis.
Grenzen sind jeweils die ersten ausgeschlossenen Zeitpunkte. Bei ausstehender Kenntnis ist die verlängerte Frist noch offen. Prüfung ab Erwerb. -/
def fristOffen (bekanntBeiErwerb : Bool) (jetzt grenzeErwerb : Nat)
    (grenzeKenntnis : Option Nat) : Bool :=
  if bekanntBeiErwerb then decide (jetzt < grenzeErwerb)
  else match grenzeKenntnis with
    | none => true
    | some g => decide (jetzt < g)

theorem befreiung (e : Bool) : (eintritt e true).2 = .erwerberBefreit := rfl
theorem kenntnisMassgeblich (t a b : Nat) (g : Option Nat) :
    fristOffen false t a g = fristOffen false t b g := rfl

end P899

/- § 900 · https://offenesrecht.at/#/code/einheit/10974 -/
/-! UGB § 900 · NOR12022437 · Anwendungsbereich des § 899 und besondere zeitliche Begrenzung bei Veräußerung. Reisezeitraum nach § 823 ist Eingabe. Keine Aussage über sonstige Beendigungsgründe. -/
namespace P900

inductive Objekt where
  | schiffspart
  | schiffEinzelreise
  | schiffZeitOderMehrere
  deriving DecidableEq

/-- @key p900/abs1 „Versicherung einer Schiffspart“
@key p900/abs2 „nur ... wenn das Schiff während einer Reise veräußert wird“, „nur bis zur Entlöschung des Schiffes im nächsten Bestimmungshafen“.
Ausgaben: § 899 anwendbar, besondere Entlöschungsgrenze gilt. -/
def folgen (o : Objekt) (aufReise : Bool) : Bool × Bool :=
  match o with
  | .schiffspart => (true, false)
  | .schiffEinzelreise => (aufReise, false)
  | .schiffZeitOderMehrere => (aufReise, aufReise)

theorem grenze (o : Objekt) (r : Bool) (h : (folgen o r).2 = true) :
    o = .schiffZeitOderMehrere ∧ r = true := by cases o <;> simp_all [folgen]
theorem partUnabhaengig (r : Bool) : folgen .schiffspart r = folgen .schiffspart false := rfl

end P900

end AustrianLawLean.UGB.SeeversicherungVeraeusserung
