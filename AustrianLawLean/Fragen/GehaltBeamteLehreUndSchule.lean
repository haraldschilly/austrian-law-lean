import AustrianLawLean.GehG.LehrpersonenGehalt
import AustrianLawLean.GehG.Universitaetsgehalt
import AustrianLawLean.GehG.Kollegiengeld
import AustrianLawLean.GehG.HochschulGehalt
import AustrianLawLean.GehG.Leiterzulage

/-!
# Fragen: Gehalt an Schulen und Hochschulen

Beispielfragen an die Module zu den §§ 48 bis 58 des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes an Universitäten, Pädagogischen
Hochschulen und Schulen, nicht Vertragsbedienstete und nicht Landeslehrpersonen). Die Antworten gelten im Modell (siehe Dateikopf der Module);
Stand ist der 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteLehreUndSchule

/-! ## Dienstalterszulage und Dienstzulagen an Schulen -/

open GehG.LehrpersonenGehalt in
/-- **Frage:** Ich bin in Österreich beamtete Bundeslehrerin der Verwendungsgruppe L 1 und seit vier Jahren in der höchsten Gehaltsstufe. Bekomme ich die kleine und die große Dienstalterszulage nebeneinander?
    **Antwort:** Nein. Die Dienstalterszulage beginnt nach zwei Jahren mit 140,30 Euro und erhöht sich nach vier Jahren auf 559,10 Euro im Monat (§ 56 Gehaltsgesetz). Gehemmte Zeiten zählen dabei nicht. -/
theorem gehg_frage_daz_lehrperson :
    dienstalterszulage .l1 23 = 0 ∧ dienstalterszulage .l1 24 = 14030 ∧ dienstalterszulage .l1 48 = 55910 := by
  decide

open GehG.Leiterzulage in
/-- **Frage:** Ich leitete in Österreich als beamtete Bundeslehrerin eine Schule, und meine Funktion endete, weil ein Schulcluster errichtet wurde. Bekomme ich meine bisherige Leiterzulage weiter?
    **Antwort:** Ja, sechs Jahre lang. Drei Jahre ist sie so hoch wie am Tag vor der Errichtung, dann 90, 75 und 50 Prozent (§ 57 Abs 12 Gehaltsgesetz). Sie endet früher, etwa wenn Sie wieder eine leitende Funktion übernehmen oder in eine andere Besoldungsgruppe überstellt werden. -/
theorem gehg_frage_zulage_nach_cluster :
    nachClusterProzent 3 none = 100 ∧ nachClusterProzent 4 none = 90 ∧ nachClusterProzent 6 none = 50 ∧ nachClusterProzent 7 none = 0 ∧
    nachClusterProzent 2 (some .leitungsplanstelle) = 0 ∧ nachClusterProzent 2 (some .andereBesoldungsgruppe) = 0 := by
  decide

open GehG.LehrpersonenGehalt in
/-- **Frage:** Ich bin in Österreich beamtete Lehrerin der Verwendungsgruppe L 2b 1 und unterrichte mit der Hälfte meiner Lehrverpflichtung Fremdsprachen an einer Mittelschule. Bekomme ich dafür eine Dienstzulage?
    **Antwort:** Ja, aber nur anteilig. Die volle Zulage beträgt 114,20 Euro im Monat, bei halber Verwendung also 57,10 Euro (§ 58 Abs 4 und 7 Gehaltsgesetz). An einer Polytechnischen Schule wäre der volle Betrag 208 Euro. -/
theorem gehg_frage_fremdsprachenzulage :
    fremdsprachenzulageL2b1 .l2b1 true true false = 11420 ∧ anteiligeZulage 11420 1 2 = some (5710, 5710) ∧
    fremdsprachenzulageL2b1 .l2b1 true false true = 20800 := by
  decide

/-! ## Universität und Pädagogische Hochschule -/

open GehG.Universitaetsgehalt in
/-- **Frage:** Ich bin in Österreich beamtete Universitätsassistentin ohne Habilitation und genau sechs Jahre in dieser Funktion. Steht mir die Dienstzulage für längere Verwendung zu?
    **Antwort:** Nein, noch nicht. Sie setzt eine Verwendungsdauer von mehr als sechs Jahren voraus (§ 49 Abs 2 Gehaltsgesetz). Zeiten als Vertragsassistentin zählen mit, bei Teilzeit zu 75 Prozent. -/
theorem gehg_frage_dienstzulage_assistenz :
    dienstzulageAssistent .assistent 72 0 false = .nein ∧ dienstzulageAssistent .assistent 73 0 false = .ja := by
  decide

open GehG.Kollegiengeld in
/-- **Frage:** Ich bin in Österreich beamteter Universitätsprofessor in einem wissenschaftlichen Fach und halte in beiden Semestern je zwei Semesterstunden Lehrveranstaltungen. Bekomme ich eine Kollegiengeldabgeltung?
    **Antwort:** Nein. Unter drei Semesterstunden gebührt keine, sofern die Lehre nicht neben mindestens zwölf Stunden in einem künstlerischen Fach steht (§§ 51 Abs 4 und 51a Abs 15 Gehaltsgesetz). Ab drei Stunden gibt es den Grundbetrag mit Abschlägen. Lehren Sie in den beiden Semestern verschieden viel, zählt der Durchschnitt des Studienjahres (§ 51 Abs 7). -/
theorem gehg_frage_kollegiengeld :
    kollegiengeld .professor true true textGrundbetrag 200 = (0, 0) ∧ kollegiengeld .professor true true 100000 300 = (37500, 37500) ∧
    durchschnitt 200 200 = (200, 200) ∧ durchschnitt 200 600 = (400, 400) ∧ gemischt 1200 = (true, false) ∧ kollegiengeld .professor true false 100000 200 = (25000, 25000) := by
  decide

open GehG.HochschulGehalt in
/-- **Frage:** Ich bin an einer Pädagogischen Hochschule in Österreich beamtete Hochschullehrperson der Gruppe PH 2 in Vollzeit, leite kein Institut und habe überwiegend keine besonderen Aufgaben. Bekomme ich für 336 Lehrveranstaltungsstunden eine Lehrvergütung?
    **Antwort:** Ja. Ab mehr als 320 Stunden gibt es je 32 überzählige Stunden 60,50 Euro im Monat, angebrochene Einheiten anteilig, hier 30,25 Euro (§ 54d Gehaltsgesetz). Stunden an der Praxisschule zählen dabei nicht. -/
theorem gehg_frage_lehrverguetung :
    lehrverguetung .ph2 lageMuster 33600 0 = some (3025, 3025) ∧ lehrverguetung .ph2 lageMuster 32000 0 = some (0, 0) ∧
    lehrverguetung .ph2 lageMuster 33600 1600 = some (0, 0) := by
  decide

end AustrianLawLean.Fragen.GehaltBeamteLehreUndSchule
