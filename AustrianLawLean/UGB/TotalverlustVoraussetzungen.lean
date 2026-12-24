/-!
# Seeversicherung, Voraussetzungen des Totalverlusts (§§ 854–857 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 854 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022391/NOR12022391.html
* § 855 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022392/NOR12022392.html
* § 856 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022393/NOR12022393.html
* § 857 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022394/NOR12022394.html
-/
namespace AustrianLawLean.UGB.TotalverlustVoraussetzungen
namespace P854

inductive Befund where
  | unrettbarGesunken
  | urspruenglicheBeschaffenheitZerstoert
  | gutePrise
  | sonstigerUntergang
  | entzogen (aussichtAufWiedererlangung : Bool)
  | keinGenannterGrund

/-- @key p854 „zugrunde gegangen“ oder „ohne Aussicht auf Wiedererlangung entzogen“.
Die ausdrücklich genannten Beispiele und sonstige rechtlich eingeordnete Befunde gelten für Schiff oder Güter. -/
def total : Befund → Bool
  | .entzogen aussicht => !aussicht
  | .keinGenannterGrund => false
  | _ => true

/-- @key p854 „einzelne Teile des Wrackes oder des Inventars gerettet“ schließen den Totalverlust des Schiffes nicht aus. -/
def schiff (b : Befund) (_einzelteileGerettet : Bool) := total b

theorem einzelneTeile (b : Befund) : schiff b true = schiff b false := rfl
theorem entzug (a : Bool) : total (.entzogen a) = true ↔ a = false := by cases a <;> decide
example : schiff .unrettbarGesunken true = true := rfl
example : total (.entzogen true) = false := rfl
example : total .gutePrise = true := rfl
example : total .urspruenglicheBeschaffenheitZerstoert = true := rfl

end P854

namespace P855

/-- @key p855 „wenn die ganze Fracht verlorengegangen ist“
Frachtbeträge in derselben Einheit. Fehlende positive Ausgangsfracht und überhöhter Verlust ergeben keine Klassifikation. -/
def total (fracht verlust : Nat) : Option Bool :=
  if fracht = 0 ∨ verlust > fracht then none else some (decide (verlust = fracht))

theorem genauDann (f v : Nat) : total f v = some true ↔ 0 < f ∧ v = f := by
  unfold total
  split <;> simp <;> omega
theorem teilweise (f v : Nat) (h : v < f) : total f v = some false := by
  unfold total
  split <;> simp <;> omega
example : total 100 100 = some true := rfl
example : total 100 99 = some false := rfl
example : total 0 0 = none := rfl
example : total 100 101 = none := rfl

end P855

namespace P856

inductive Interesse where
  | imaginaererGewinn
  | provision

inductive Ankunft where
  | keine
  | teilweise
  | vollstaendig
  | nochUngeklaert

/-- @key p856 „von der Ankunft der Güter am Bestimmungsort erwartet“ und „den Bestimmungsort nicht erreicht“
Nur ankunftsabhängige Interessen. Die betrachtete versicherte Gütermenge ist vorgegeben. Ungeklärter Verbleib bleibt offen. Bei Teilankunft gesonderte Schadensprüfung. -/
def total (_art : Interesse) : Ankunft → Option Bool
  | .keine => some true
  | .nochUngeklaert => none
  | _ => some false

theorem gleichlauf (a : Ankunft) : total .imaginaererGewinn a = total .provision a := by cases a <;> rfl
theorem nurNichtankunft (i : Interesse) (a : Ankunft) :
    total i a = some true ↔ a = .keine := by cases a <;> simp [total]
example : total .provision .nochUngeklaert = none := rfl
example : total .imaginaererGewinn .keine = some true := rfl
example : total .provision .teilweise = some false := rfl

end P856

namespace P857

/-- @key p857 „entweder von einem Totalverlust“ betroffen oder infolge anderer Unfälle „zur Deckung jener Gelder nichts übriggeblieben“
Für die Gesamtheit der maßgeblichen Gegenstände bei Bodmerei- oder Havereigeldern. Kausalität der Beschädigungen, Verbodmungen oder sonstigen Belastungen für den Deckungsausfall ist gesondert beurteilt. -/
def total (gegenstaendeTotalverlust andererUnfallKausal : Bool) (restdeckung : Nat) :=
  gegenstaendeTotalverlust || (andererUnfallKausal && decide (restdeckung = 0))

theorem restSchliesstZweitenFallAus (k : Bool) (r : Nat) (h : r > 0) :
    total false k r = false := by simp [total, Nat.ne_of_gt h]
theorem kausalitaet (k : Bool) : total false k 0 = k := by simp [total]
example : total true false 0 = true := rfl
example : total false true 0 = true := rfl
example : total false true 1 = false := rfl
example : total false false 0 = false := rfl

end P857


/-- Das unrettbar gesunkene Schiff ist hier der einzige verbodmete Gegenstand.
Die Rettung einzelner Wrackteile ändert die erste Alternative des § 857 nicht. -/
theorem einzige_sicherheit (teile : Bool) :
    P857.total (P854.schiff .unrettbarGesunken teile) false 0 = true := rfl

end AustrianLawLean.UGB.TotalverlustVoraussetzungen
