/-!
# Seeversicherung, Abandon und Schiffsschaden (§§ 870–873 UGB)

RIS, UGB (10001702), CC BY 4.0. Bearbeitete Quellen
* § 870 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022407/NOR12022407.html
* § 871 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022408/NOR12022408.html
* § 872 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022409/NOR12022409.html
* § 873 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022410/NOR12022410.html
-/
namespace AustrianLawLean.UGB.SeeversicherungAbandon
namespace P870

/-- @key p870/abs1 „auch nach der Abandonerklärung“ bis der Versicherer selbst imstande ist, für Rettung und Abwendung größerer Nachteile zu sorgen. Inhalt nach § 819 vorausgesetzt. -/
def weiterSorgen (versichererKannSelbst : Bool) : Bool := !versichererKannSelbst

/-- @key p870/abs2 „sofort anzeigen“ und „auf Verlangen“ erforderliche Hilfe zur Erlangung oder Verwertung.
Ausgabe als Paar aus Anzeigepflicht und Hilfspflicht bei Kenntnis vom Wiederauftauchen. -/
def wiederfund (kenntnis hilfeVerlangt : Bool) : Bool × Bool :=
  (kenntnis, kenntnis && hilfeVerlangt)

/-- @key p870/abs3 „Kosten ... ersetzen“ und „auf Verlangen“ angemessener Vorschuss.
Ersatzfähige Kosten und angemessene Höhe sind Eingaben. Getrennte Ansprüche ohne Abrechnung. -/
def leistungen (kosten angemessen : Nat) (verlangt : Bool) : Nat × Nat :=
  (kosten, if verlangt then angemessen else 0)

theorem hilfeSetztAnzeigeVoraus (k v : Bool) (h : (wiederfund k v).2 = true) :
    (wiederfund k v).1 = true := (Bool.and_eq_true_iff.mp h).1
theorem kostenBleiben (k a : Nat) (v : Bool) : (leistungen k a v).1 = k := rfl
example : weiterSorgen true = false := rfl
example : wiederfund true false = (true,false) := rfl
example : wiederfund true true = (true,true) := rfl
example : leistungen 12 5 false = (12,0) := rfl

end P870

namespace P871

/-- @key p871 „Rechtmäßigkeit des Abandons anerkennt“, „auf dessen Verlangen und auf dessen Kosten“.
Bei vorausgesetztem Rechtsübergang nach § 868 wird der Umfang des Verlangens durch die jeweils angeforderten Urkunden bestimmt. -/
inductive Urkunde where
  | oeffentlichBeglaubigterAbandonrevers
  | gegenstandsbezogeneUrkunde

/-- @key p871 „Abandonrevers ... erteilen“ und die einschlägigen „Urkunden ausliefern“.
Ausgabe bezeichnet die geschuldeten Dokumente auf Kosten des Versicherers. -/
def geschuldet (anerkannt : Bool) (verlangt : Urkunde → Bool) (u : Urkunde) : Bool :=
  anerkannt && verlangt u

theorem ohneAnerkennung (v : Urkunde → Bool) (u : Urkunde) : geschuldet false v u = false := rfl
theorem umfang (v : Urkunde → Bool) (u : Urkunde) : geschuldet true v u = v u := by simp [geschuldet]
example : geschuldet true (fun _ => true) .oeffentlichBeglaubigterAbandonrevers = true := rfl
example : geschuldet true (fun _ => false) .gegenstandsbezogeneUrkunde = false := rfl

end P871

namespace P872

/-- @key p872 „nach den §§ 709, 710 zu ermittelnden Betrage der Ausbesserungskosten“ nur „soweit ... dem Versicherer zur Last fallen“.
Teilschaden am Schiff. Positionen nach Ermittlung und Aufteilung gemäß §§ 709, 710. Jede Position trägt ein Deckungsmerkmal. -/
def schaden : List (Nat × Bool) → Nat
  | [] => 0
  | (betrag, gedeckt) :: rest => (if gedeckt then betrag else 0) + schaden rest

theorem ausgeschlossen (b : Nat) (r : List (Nat × Bool)) :
    schaden ((b,false)::r) = schaden r := by simp [schaden]
theorem gedeckt (b : Nat) (r : List (Nat × Bool)) :
    schaden ((b,true)::r) = b + schaden r := rfl
example : schaden [(20,true),(50,false),(3,true)] = 23 := rfl
example : schaden [(50,false)] = 0 := rfl
example : schaden [] = 0 := rfl

end P872

namespace P873

/-- @key p873/abs1 „Reparaturunfähigkeit oder Reparaturunwürdigkeit“ nach § 479, „auf dem im § 530 vorgeschriebenen Wege festgestellt“. Befugnis zum öffentlichen Verkauf von Schiff oder Wrack. -/
def befugnis (unfaehig unwuerdig verfahren530 : Bool) : Bool :=
  (unfaehig || unwuerdig) && verfahren530

/-- @key p873/abs1 „im Falle des Verkaufs“ Unterschied zwischen Versicherungswert und Reinerlös.
@key p873/abs2 „erst mit dem Verkaufe“ und Haftung „für den Eingang des Kaufpreises“.
Bei bestehender Verkaufsbefugnis bedeutet none noch kein Verkauf. Ausgabe ist Schaden, Gefahrende durch Verkauf und Haftung für Kaufpreiseingang. Schaden im Modell mindestens null. -/
def folgen (wert : Nat) : Option Nat → Option Nat × Bool × Bool
  | none => (none,false,false)
  | some netto => (some (wert - netto),true,true)

/-- @key p873/abs3 „Versicherungswert, gleichviel ob er taxiert ist oder nicht, außer Betracht“.
Für die Reparaturunwürdigkeit zählt der unabhängig ermittelte unbeschädigte Wert. -/
def vergleichswert (unbeschaedigt _versicherungswert : Nat) (_taxiert : Bool) := unbeschaedigt

theorem verfahrenNoetig (a b : Bool) : befugnis a b false = false := by simp [befugnis]
theorem unabhaengig (u a b : Nat) (x y : Bool) :
    vergleichswert u a x = vergleichswert u b y := rfl
example : befugnis false true true = true := rfl
example : folgen 100 none = (none,false,false) := rfl
example : folgen 100 (some 60) = (some 40,true,true) := rfl
example : folgen 100 (some 110) = (some 0,true,true) := rfl

end P873


/-- Das Ende der fortgesetzten Rettungspflicht beseitigt bei Kenntnis
des Wiederfunds die Anzeigepflicht im Modell nicht. -/
theorem anzeige_nach_uebernahme (v : Bool) :
    P870.weiterSorgen true = false ∧ (P870.wiederfund true v).1 = true := ⟨rfl,rfl⟩

end AustrianLawLean.UGB.SeeversicherungAbandon
