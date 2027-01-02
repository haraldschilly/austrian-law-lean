import AustrianLawLean.KtnVolksbefragung.Anordnung
import AustrianLawLean.KtnVolksbefragung.Antrag
import AustrianLawLean.KtnVolksbefragung.Kosten

/-!
# Fragen: Landesvolksbefragung in Kärnten (K-VbefrG und Bauschbetrag-Verordnung)

Beispielfragen an die Module `KtnVolksbefragung.Anordnung`, `KtnVolksbefragung.Antrag` und `KtnVolksbefragung.Kosten`. Die Antworten gelten
im Modell, mit den dort genannten Lesarten (Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksbefragungKaernten

open AustrianLawLean.KtnVolksbefragung

/-- **Frage:** Ich sammle in Kärnten Unterschriften für eine Landesvolksbefragung. Zählt eine Bestätigung der Gemeinde vom 31. 12. 2025, wenn
    ich den Antrag im Mai 2027 einreiche?
    **Antwort:** Nein. Eine Bestätigung ist nur gültig, wenn sie nicht vor dem 1. Jänner des Vorjahres der Antragstellung erteilt wurde
    (§ 3 Abs 2 K-VbefrG); für einen Antrag 2027 ist das der 1. Jänner 2026. Eine Bestätigung vom 1. 1. 2026 zählt. -/
theorem frage_ktnvbefr_bestaetigung :
    Antrag.bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2025, 12, 31⟩ = some false ∧
    Antrag.bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2026, 1, 1⟩ = some true := by
  decide

/-- **Frage:** Reichen in Kärnten 7 499 gültige Unterstützungserklärungen für den Antrag auf eine Landesvolksbefragung?
    **Antwort:** Nein, mindestens 7 500 sind nötig (§ 3 Abs 2 und 4 K-VbefrG); mit 7 500 reicht es. -/
theorem frage_ktnvbefr_zahl :
    Antrag.antragGenug 7499 = false ∧ Antrag.antragGenug 7500 = true := by
  decide

/-- **Frage:** Darf die Landesvolksbefragung in Kärnten an einem Sonntag stattfinden, an dem zugleich eine Gemeinderatswahl ist?
    **Antwort:** Nein, an einem Sonntag mit Wahl in einen allgemeinen Vertretungskörper darf die Volksbefragung nicht stattfinden
    (§ 2 Abs 3 K-VbefrG). Ein Sonntag ohne Wahl reicht. -/
theorem frage_ktnvbefr_abstimmungstag :
    Anordnung.abstimmungstagZulaessig ⟨2027, 1, 3⟩ true = false ∧
    Anordnung.abstimmungstagZulaessig ⟨2027, 1, 3⟩ false = true := by
  decide

/-- **Frage:** Reicht es, wenn der Bürgermeister in Kärnten die Verordnung über eine Landesvolksbefragung am Montag, 25. Jänner 2027, kundmacht,
    obwohl am Sonntag, 7. März 2027, abgestimmt wird?
    **Antwort:** Nein. Er muss sie spätestens sechs Wochen vor dem Abstimmungstag ortsüblich kundmachen, hier bis Sonntag, 24. Jänner; dass das
    ein Sonntag ist, verschiebt die Frist nicht (§ 2 Abs 6 und § 18b K-VbefrG). -/
theorem frage_ktnvbefr_kundmachung :
    Anordnung.kundmachungRechtzeitig ⟨2027, 1, 24⟩ ⟨2027, 3, 7⟩ = .ja ∧
    Anordnung.kundmachungRechtzeitig ⟨2027, 1, 25⟩ ⟨2027, 3, 7⟩ = .nein := by
  decide

/-- **Frage:** Bekommt eine Gemeinde in Kärnten für eine Landesvolksbefragung im Jahr 2027 vom Land 45 000 Euro, wenn 30 000 Personen im
    Wählerverzeichnis stehen?
    **Antwort:** Ja. Der Kostenersatz ist ein Bauschbetrag von 1,50 Euro je Person im abgeschlossenen Wählerverzeichnis (§ 18 Abs 3 K-VbefrG und
    § 1 der Bauschbetrag-Verordnung). -/
theorem frage_ktnvbefr_bauschbetrag :
    Kosten.bauschbetragFuer ⟨2027, 3, 7⟩ 30000 = some 4500000 := by
  decide

/-- **Frage:** Darf die Frage einer Landesvolksbefragung in Kärnten einen Zusatz wie „zum Schutz der Natur“ enthalten, der für die eine Seite spricht?
    **Antwort:** Nein. Die Frage darf keine wertende Beifügung haben (§ 2 Abs 2 K-VbefrG); der VfGH hat eine Verordnung aufgehoben, deren Frage
    nur den Schutz der Natur und des Landschaftsbildes hervorhob (V218/2025, 9. 12. 2025). -/
theorem frage_ktnvbefr_wertung :
    Anordnung.verordnungPruefung { Anordnung.beispielVerordnung with formulierung := .nein } = .nein := by
  decide

end AustrianLawLean.Fragen.VolksbefragungKaernten
