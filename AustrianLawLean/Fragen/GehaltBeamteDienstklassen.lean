import AustrianLawLean.GehG.Dienstklassen
import AustrianLawLean.GehG.DienstklassenZulagen
import AustrianLawLean.GehG.Unteroffiziersfunktion

/-!
# Fragen: Dienstklassen, Pflegedienstzulage und Unteroffiziersfunktion der Bundesbeamten

Beispielfragen an die Module zu den §§ 118 bis 132a des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete und nicht Landes-
oder Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteDienstklassen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gehalt in den Dienstklassen -/

open GehG.DienstklassenZulagen GehG.Dienstklassen in
/-- **Frage:** Ich bin Bundesbeamtin in Österreich in der Allgemeinen Verwaltung, in der Dienstklasse III bis IX. Wie hoch ist meine Verwaltungsdienstzulage?
    **Antwort:** In den Dienstklassen III bis V sind es 232,50 Euro im Monat, in den Dienstklassen VI bis IX 296,20 Euro (§ 120 Gehaltsgesetz). Beziehen Sie das Gehalt der Vorrückungsklasse, kommt es auf die Dienstklasse an, als die Ihre Gehaltsstufe gilt: In der Verwendungsgruppe A ist das ab der Stufe 12 die Dienstklasse VI (§ 118 Abs 4a). Solange Sie Anspruch auf die Heeresdienstzulage haben, gebührt sie nicht. -/
theorem gehg_frage_verwaltungsdienstzulage :
    verwaltungsdienstzulage 3 false = some 23250 ∧ verwaltungsdienstzulage 5 false = some 23250 ∧ verwaltungsdienstzulage 6 false = some 29620 ∧
    verwaltungsdienstzulage 9 false = some 29620 ∧ verwaltungsdienstzulage 4 true = some 0 ∧
    verwaltungsdienstzulage (geltendeDienstklasse .a 11) false = some 23250 ∧ verwaltungsdienstzulage (geltendeDienstklasse .a 12) false = some 29620 := by
  decide

open GehG.DienstklassenZulagen in
/-- **Frage:** Ich bin Bundesbeamter in Österreich im Dienstklassensystem und erledige nur vorübergehend Aufgaben einer höheren Verwendungsgruppe. Ab wann bekomme ich dafür Geld?
    **Antwort:** Erst wenn Sie diese Dienste mindestens 29 aufeinanderfolgende Kalendertage leisten; dann gebührt eine nicht ruhegenussfähige Verwendungsabgeltung (§ 122 Gehaltsgesetz). Die Höhe richtet sich nach den Regeln für die Verwendungszulage. Bei dauernder Verwendung gibt es stattdessen die Verwendungszulage. -/
theorem gehg_frage_verwendungsabgeltung :
    verwendungsabgeltung122 false ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ (some 10000) = some 10000 ∧
    verwendungsabgeltung122 false ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ (some 10000) = some 0 ∧
    verwendungsabgeltung122 true ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ (some 10000) = some 0 := by
  decide +kernel

open GehG.Dienstklassen in
/-- **Frage:** Ich bin Bundesbeamtin der Verwendungsgruppe C in Österreich und sitze in der höchsten Gehaltsstufe meiner Dienstklasse, aus der es keine Zeitvorrückung mehr gibt. Bekomme ich eine Dienstalterszulage?
    **Antwort:** Ja, wenn Sie kein Gehalt der Vorrückungsklasse beanspruchen können: nach zwei Jahren in dieser Stufe ein Vorrückungsbetrag, nach vier Jahren zweieinhalb (§ 119 Gehaltsgesetz). In den Verwendungsgruppen A und B sind es erst nach vier Jahren eineinhalb. -/
theorem gehg_frage_dienstalterszulage :
    dienstalterszulage119 .c true false 24 10000 = 10000 ∧ dienstalterszulage119 .c true false 48 10000 = 25000 ∧
    dienstalterszulage119 .a true false 47 10000 = 0 ∧ dienstalterszulage119 .a true false 48 10000 = 15000 ∧
    dienstalterszulage119 .c true true 48 10000 = 0 := by
  decide

/-! ## Pflegedienst und Unteroffiziersfunktion -/

open GehG.Unteroffiziersfunktion in
/-- **Frage:** Ich bin Bundesbeamtin in Österreich im Krankenpflegefachdienst in der Dienstklasse III, berechtigt zu dieser Tätigkeit und auch so eingesetzt. Wie hoch ist meine Pflegedienstzulage?
    **Antwort:** Bis zur Gehaltsstufe 9 sind es 210,70 Euro im Monat, ab der Gehaltsstufe 10 252,90 Euro (§ 123 Gehaltsgesetz). Für höhere Dienstklassen nennt das Gesetz keine Stufen, das ist offen. -/
theorem gehg_frage_pflegedienstzulage :
    pflegedienstzulage123 true true .krankenpflegefachdienst 3 9 = some 21070 ∧ pflegedienstzulage123 true true .krankenpflegefachdienst 3 10 = some 25290 ∧
    pflegedienstzulage123 true true .krankenpflegefachdienst 4 10 = none := by
  decide

open GehG.Unteroffiziersfunktion in
/-- **Frage:** Ich bin Beamter in Österreich in Unteroffiziersfunktion und habe als Sanitätsunteroffizier die Prüfung für den Sanitätsdienst abgelegt, aber keine Berufsberechtigung nach dem GuKG. Bekomme ich die Pflegedienstzulage?
    **Antwort:** Ja, bei einschlägiger Verwendung: Sie zählen dann wie Beamte des Krankenpflegefachdienstes, in der Dienstklasse III also 210,70 Euro bis Stufe 9 und 252,90 Euro ab Stufe 10 (§ 131 Abs 3 Gehaltsgesetz). Ob die Prüfung auch die Berechtigung für die Chargenzulage ersetzt, sagt das Gesetz nicht. -/
theorem gehg_frage_sanitaetsunteroffizier :
    pflegedienstzulage131 true true .sanitaetsunteroffizierPruefung 3 9 = some 21070 ∧
    pflegedienstzulage131 true true .sanitaetsunteroffizierPruefung 3 10 = some 25290 ∧
    chargenzulage131 true false true (some .station) = none := by
  decide

end AustrianLawLean.Fragen.GehaltBeamteDienstklassen
