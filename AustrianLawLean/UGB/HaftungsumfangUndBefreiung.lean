/-!
# Seeversicherung (§§ 840–844 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 840 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022377/NOR12022377.html
* § 841 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022378/NOR12022378.html
* § 842 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022379/NOR12022379.html
* § 843 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022380/NOR12022380.html
* § 844 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022381/NOR12022381.html
-/
namespace AustrianLawLean.UGB.HaftungsumfangUndBefreiung
namespace P840


/-- Je Unfall. Kosten nach § 834 Nr. 3 und 4 gesondert. Frühere Aufwendungen, Havereibeiträge und persönliche Beitragspflichten nach Abs. 3 mindern die neue Grenze nicht. Unterversicherung separat.
@key p840/abs1 „Der Versicherer haftet für den Schaden nur bis zur Höhe…“
@key p840/abs2 „Er hat jedoch die im § 834, Nr. 3, 4,…“
@key p840/abs3 „Sind infolge eines Unfalls solche Kosten bereits aufgewendet, zum Beispiel…“ -/
def gesamt (summe schaden kosten34 _frueherePosten : Nat) := min summe schaden + kosten34
theorem neueGrenze (s d k a b : Nat) : gesamt s d k a = gesamt s d k b := rfl
example : gesamt 100 130 20 70 = 120 := rfl
example : gesamt 100 80 10 0 = 90 := rfl

end P840
namespace P841


/-- Befreiungszahlung nach Unfall und rechtzeitiger Erklärung. Entzogener Anteil ist der darauf entfallende Summenbetrag. Ausgabe als Zahlung, fortbestehender Kostenersatz und Anspruch auf die Sache. Nur Rettung, Erhaltung und Wiederherstellung vor Zugang.
@key p841/abs1 „Der Versicherer ist nach dem Eintritt eines Unfalls berechtigt, sich…“
@key p841/abs2 „War zur Zeit des Eintritt des Unfalls ein Teil der…“
@key p841/abs3 „Der Versicherer erlangt durch Zahlung der Versicherungssumme keinen Anspruch auf…“
@key p841/abs4 „Ungeachtet der Zahlung der Versicherungssumme bleibt der Versicherer zum Ersatze…“ -/
def folgen (summe entzogen zugang : Nat) (kosten : List (Nat × Nat)) :=
  (summe - entzogen, ((kosten.filter (fun p => decide (p.1 < zugang))).map Prod.snd).sum, false)
theorem keinSachanspruch (s e t : Nat) (k : List (Nat × Nat)) : (folgen s e t k).2.2 = false := rfl
example : folgen 100 20 4 [(3,10),(4,7)] = (80,10,false) := by decide
example : folgen 100 0 2 [] = (100,0,false) := rfl

end P841
namespace P842


/-- Ausschlussfrist für die Erklärung nach § 841. Tagesnummer der vollständigen Anzeige mit Beschaffenheit, unmittelbaren Folgen und allen sonstigen bekannten Umständen. none bei fehlendem Fristbeginn. Nur Prüfung der Obergrenze.
@key p842 „Der Versicherer muß seinen Entschluß, von dem im § 841…“ -/
def rechtzeitig (anzeige : Option Nat) (erklaerung : Nat) : Option Bool :=
  anzeige.map (fun t => decide (erklaerung ≤ t + 3))
theorem letzterTag (t : Nat) : rechtzeitig (some t) (t+3) = some true := by simp [rechtzeitig]
example : rechtzeitig (some 6) 10 = some false := by decide
example : rechtzeitig none 8 = none := rfl

end P842
namespace P843


/-- Nur Unterversicherung. Betrag nach § 834 in einheitlichen Geldwerten. Außerhalb des Anwendungsbereichs keine Berechnung.
@key p843 „Ist nicht zum vollen Werte versichert, so haftet der Versicherer…“ -/
def quote (summe wert betrag : Nat) : Option Rat :=
  if summe < wert then some ((betrag : Rat) * summe / wert) else none
theorem volleDeckung (w b : Nat) : quote w w b = none := by simp [quote]
example : quote 1 3 10 = some (10/3 : Rat) := by decide +kernel
example : quote 0 0 10 = none := by decide +kernel

end P843
namespace P844


inductive Folge where
  | teilschaden (hoehe : Nat)
  | totalverlust
/-- Bestehende Ersatzpflicht bei anschließendem Schaden aus nicht gedeckter Gefahr. Keine Entscheidung über den späteren Schaden selbst.
@key p844 „Die Verpflichtung des Versicherers, einen Schaden zu ersetzen, wird dadurch…“ -/
def verbleibend (bestehendePflicht : Nat) (_spaeter : Folge) := bestehendePflicht
theorem unabhaengig (p : Nat) (a b : Folge) : verbleibend p a = verbleibend p b := rfl
example : verbleibend 80 .totalverlust = 80 := rfl
example : verbleibend 20 (.teilschaden 30) = 20 := rfl

end P844

end AustrianLawLean.UGB.HaftungsumfangUndBefreiung
