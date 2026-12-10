import AustrianLawLean.LAG.Arbeitszeit
import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.LAG.Kuendigung
import AustrianLawLean.LAG.Abfertigung
import AustrianLawLean.LAG.Dienstwohnung

/-!
# Fragen: Landarbeitsgesetz (Land- und Forstwirtschaft)

Beispielfragen an die Module von AP 163 (`LAG/`). Die Antworten gelten im Modell (siehe Dateikopf der Module); das LAG 2021 ist ein unmittelbar anwendbares Bundesgesetz. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitsG

open AustrianLawLean.Grundlagen

/-! ## Arbeitszeit -/

/-- **Frage:** Ich arbeite auf einem Gutsbetrieb in der Landwirtschaft. Darf mich der Betrieb ohne besondere Vereinbarung an einem Tag zehn Stunden normal arbeiten lassen, wenn ich in der Woche
    insgesamt 40 Stunden arbeite?
    **Antwort:** Nein. Nach dem LAG beträgt die tägliche Normalarbeitszeit grundsätzlich höchstens neun Stunden (§ 153 Abs 3); zehn Stunden gehen nur auf einer besonderen Grundlage, etwa einem Kollektivvertrag oder
    einer Einarbeitung (so das Modell). Neun Stunden bei 40 Wochenstunden sind zulässig. -/
theorem frage_zehn_stunden_ohne_grundlage :
    LAG.Arbeitszeit.normalarbeitszeitZulaessig .regel 10 40 = false ∧
    LAG.Arbeitszeit.normalarbeitszeitZulaessig .regel 9 40 = true ∧
    LAG.Arbeitszeit.normalarbeitszeitZulaessig .kollektivvertragZehn 10 40 = true := by
  decide

/-! ## Urlaub -/

/-- **Frage:** Ich arbeite seit genau 25 Jahren im selben Landwirtschaftsbetrieb. Habe ich 36 Werktage Urlaub?
    **Antwort:** Ja. Das Urlaubsausmaß beträgt 30 Werktage und erhöht sich nach Vollendung des 25. Jahres auf 36 (§ 98 Abs 1 LAG). Das ist nach 300 Monaten Dienstzeit der Fall; nach 24 Jahren und
    11 Monaten (299 Monate) sind es noch 30. Auch Vordienstzeiten bei anderen können die Schwelle früher erreichen (§ 99 Abs 2 und 3, Lesart des Modells). -/
theorem frage_urlaub_nach_25_jahren :
    LAG.Urlaub.ausmass 300 = 36 ∧ LAG.Urlaub.ausmass 299 = 30 := by
  decide

/-! ## Kündigung -/

/-- **Frage:** Ich arbeite seit zwölf Jahren in einem Forstbetrieb und bekomme am 20. November 2026 die Kündigung des Betriebs. Endet mein Arbeitsverhältnis erst am 31. März 2027?
    **Antwort:** Ja. Nach zwölf vollendeten Arbeitsjahren beträgt die Frist drei Monate (§ 107 Abs 2 LAG); sie endet am 20. Februar 2027, und die Arbeitgeberin kann nur zum Ende eines Kalendervierteljahres kündigen,
    also zum 31. März 2027 (Lesart der Fristberechnung). Ein Kollektivvertrag kann nach den Regeln des § 107 abweichen (nicht modelliert). Nur bei weniger als zwei vollendeten Arbeitsjahren genügen sechs Wochen: Dann wäre bei Zugang bis 19. November 2026 der 31. Dezember 2026 der Termin gewesen. -/
theorem frage_kuendigung_zwoelf_jahre :
    LAG.Kuendigung.agFrist 12 = .monate 3 ∧
    LAG.Kuendigung.fruehesterTermin ⟨2026, 11, 20⟩ (.monate 3) .kalendervierteljahr = ⟨2027, 3, 31⟩ ∧
    LAG.Kuendigung.fruehesterTermin ⟨2026, 11, 19⟩ (.wochen 6) .kalendervierteljahr = ⟨2026, 12, 31⟩ := by
  decide +kernel

/-! ## Dienstwohnung -/

/-- **Frage:** Ich wohne mit meiner Familie in einer Dienstwohnung des Betriebs, mein Arbeitsverhältnis endet am 31. März 2027. Muss ich die Wohnung schon nach einem Monat räumen?
    **Antwort:** Nein. Wer einen eigenen Haushalt führt, hat drei Monate nach Beendigung Zeit (§ 21 Abs 2 LAG), hier bis zum 30. Juni 2027; nur wer keinen eigenen Haushalt führt, muss binnen einem Monat räumen
    (bis zum 30. April 2027). Droht Obdachlosigkeit, hat das Exekutionsgericht einen Aufschub der zwangsweisen Räumung von höchstens drei Monaten zu bewilligen (Abs 3); das ist nicht modelliert. -/
theorem frage_dienstwohnung_raeumung :
    LAG.Dienstwohnung.raeumungsfrist false true false = .binnenMonaten 3 ∧
    LAG.Dienstwohnung.raeumungEnde ⟨2027, 3, 31⟩ (.binnenMonaten 3) = some ⟨2027, 6, 30⟩ ∧
    LAG.Dienstwohnung.raeumungEnde ⟨2027, 3, 31⟩ (.binnenMonaten 1) = some ⟨2027, 4, 30⟩ := by
  decide +kernel

/-! ## Abfertigung -/

/-- **Frage:** Mein Arbeitsverhältnis in der Landwirtschaft (NÖ) hat im März 2014 begonnen. Habe ich nach 13 Jahren bei Kündigung durch den Betrieb Anspruch auf Abfertigung nach § 111 LAG (52 Prozent des Jahresentgelts)?
    **Antwort:** Nein. § 111 LAG (Abfertigung alt) gilt nur für Arbeitsverhältnisse, auf die bis zum Ablauf des 31. Dezember 2019 die Ausführungsbestimmung zu § 31 LAG 1984 anwendbar war, solange kein Übertritt nach § 96 erfolgt ist; das waren
    nach § 285 Abs 17 Z 2 LAG 1984 nur Arbeitsverhältnisse mit Beginn vor dem Stichtag des Landesausführungsgesetzes (NÖ: 1. Jänner 2003, Art. VIII Abs 2 der Übergangsbestimmungen zur 19. NÖ Landarbeitsordnungs-Novelle). Wer 2014 oder 2021 beginnt,
    hat die Abfertigung neu (betriebliche Mitarbeitervorsorge, §§ 93 ff LAG, § 86 Abs 1) und kann nach der Beendigung über sie verfügen (§ 95). Für ein Arbeitsverhältnis seit 2002 wären es nach 25 vollen Arbeitsjahren 100 Prozent
    (Ausnahmen in Abs 2; die Stichtage der anderen Länder sind im Modell Parameter). -/
theorem frage_abfertigung_beginn_2021 :
    LAG.Abfertigung.system ⟨2021, 1, 1⟩ ⟨2003, 1, 1⟩ false false = .mitarbeitervorsorge ∧
    LAG.Abfertigung.system ⟨2014, 3, 1⟩ ⟨2003, 1, 1⟩ false false = .mitarbeitervorsorge ∧
    LAG.Abfertigung.system ⟨2002, 3, 1⟩ ⟨2003, 1, 1⟩ false false = .abfertigungAlt ∧
    LAG.Abfertigung.prozent 25 = 100 := by
  decide

end AustrianLawLean.Fragen.LandarbeitsG
