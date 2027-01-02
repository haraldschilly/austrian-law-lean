import AustrianLawLean.EisbG.Baugenehmigung
import AustrianLawLean.EisbG.Betrieb
import AustrianLawLean.EisbG.Einstellung
import AustrianLawLean.EisbG.Vorkehrungen

/-!
# Fragen: Bahnbau, Stilllegung und Unfall

Beispielfragen an die Module `EisbG.Baugenehmigung`, `EisbG.Vorkehrungen`, `EisbG.Einstellung` und `EisbG.Betrieb` (Eisenbahngesetz 1957, §§ 19 bis 31e). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Die Frage ist jeweils eine Frage nach dem Gesetz, keine Entscheidung eines Einzelfalls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EisenbahnVorhaben

/-! ## Neue Bahnstrecke in der Nachbarschaft -/

open AustrianLawLean.EisbG.Baugenehmigung in
/-- **Frage:** In Österreich soll neben Ihrem Grundstück eine neue Bahnstrecke gebaut werden. Ihr Grund wird nicht gebraucht, liegt nicht im Bauverbots- oder Feuerbereich, muss im Gefährdungsbereich
    nicht verändert oder beschränkt werden, und Schäden daran sind nicht zu befürchten; Sie haben auch kein Wasser- oder Bergwerksrecht. Sind Sie wegen des Lärms Partei im
    Baugenehmigungsverfahren? **Antwort:** Nein. Parteien sind neben dem Bauwerber nur Eigentümer und dinglich Berechtigte betroffener Liegenschaften sowie Wasser- und
    Bergwerksberechtigte (§ 31e EisbG). Schutz vor Lärm, der Leben oder Gesundheit gefährdet, schreibt die Behörde von Amts wegen vor (VwGH Ro 2024/03/0005). Anders kann es sein,
    wenn Schäden an Ihrem Grundstück zu befürchten sind, etwa Setzungsrisse; dann ist es offen (`parteiNach31e`). -/
theorem frage_bahnnachbar :
    parteiNach31e .eigentuemer ⟨false, false, false, false⟩ false = .nein ∧ parteiNach31e .sonstiger ⟨false, false, false, false⟩ false = .nein ∧
    parteiNach31e .eigentuemer ⟨false, false, false, false⟩ true = .offen ∧ parteiNach31e .eigentuemer ⟨true, false, false, false⟩ false = .ja := by
  decide

/-! ## Zaun zwischen Bahn und Garten -/

open AustrianLawLean.EisbG.Vorkehrungen in
/-- **Frage:** In Österreich ist zwischen der Bahn und Ihrem Grundstück aus Sicherheitsgründen ein Zaun nötig; vereinbart ist dazu nichts. Müssen Sie ihn bezahlen? **Antwort:** Nein. Herstellen,
    erhalten und erneuern muss ihn das Eisenbahnunternehmen auf seine Kosten, soweit er aus Sicherheitsgründen erforderlich ist (§ 20a EisbG); das stellt die Behörde im
    Baugenehmigungsverfahren fest. Wird später eine Abweichung vom bestehenden Zustand nötig, zahlt, wer sie verursacht hat. Eine andere Vereinbarung geht vor (`zaunkosten`). -/
theorem frage_zaun :
    zaunkosten false none .ja = .eisenbahn ∧ zaunkosten false (some .andere) .ja = .verursacher ∧ zaunkosten true none .ja = .nachVereinbarung := by
  decide

/-! ## Stilllegung einer Nebenbahn -/

open AustrianLawLean.EisbG.Einstellung in
/-- **Frage:** In Österreich will das Eisenbahnunternehmen die Nebenbahn, mit der Sie pendeln, dauernd einstellen und hat erst seit zwei Monaten öffentlich nach Übernehmern gesucht. Darf die
    Behörde das schon bewilligen? **Antwort:** Nein. Vorher muss eine öffentliche Suche von mindestens drei Monaten, bei der verbindliche Angebote eingeholt werden, erfolglos geblieben sein
    (§ 28 Abs 4 EisbG), und die Weiterführung muss wirtschaftlich nicht mehr zumutbar sein. Partei in diesem Verfahren ist nur das antragstellende Unternehmen, nicht Fahrgäste oder
    Interessenten (VwGH 2011/03/0190, 2012/03/0030). Wenden Sie sich an Gemeinde oder Land: Der Landeshauptmann ist anzuhören, wenn er nicht selbst zuständig ist. -/
theorem frage_einstellung :
    bewilligungDauernd .vernetzteNebenbahn true .ja ⟨.ja, true, 2, true⟩ = .vorNachweisUnzulaessig ∧
    bewilligungDauernd .vernetzteNebenbahn true .ja ⟨.ja, true, 3, true⟩ = .zuErteilen ∧
    bewilligungDauernd .vernetzteNebenbahn true .nein ⟨.ja, true, 3, true⟩ = .keineErteilungspflicht := by
  decide

/-! ## Nach der Stilllegung -/

open AustrianLawLean.EisbG.Vorkehrungen in
/-- **Frage:** In Österreich ist die Bahnstrecke hinter Ihrem Haus dauernd eingestellt, aber noch nicht aufgelassen. Muss der Inhaber weiter dafür sorgen, dass durch den Bahndamm an Ihrem Eigentum
    kein Schaden entsteht? **Antwort:** Ja. Bis zur Auflassung gilt § 19 Abs 2 EisbG auch für den Inhaber der eingestellten Bahn (§ 29 Abs 1 EisbG; VwGH Ro 2021/03/0031), auch für
    Leben und Gesundheit. Aufgelassen ist sie erst, wenn die Behörde das rechtskräftig festgestellt hat (§ 29 Abs 4 EisbG). Wenden Sie sich bei Gefahr an die Eisenbahnbehörde. -/
theorem frage_sicherungspflicht :
    pflichten ⟨false, false, true⟩ = [.keineSchaedenAnGut] ∧ pflichten ⟨false, false, false⟩ = [] := by
  decide

/-! ## Nach einem tödlichen Unfall -/

open AustrianLawLean.EisbG.Betrieb in
/-- **Frage:** Sie sind in Österreich Triebfahrzeugführer oder anderer Betriebsbediensteter und wurden in direktem Zusammenhang mit Ihrer Tätigkeit unmittelbar Zeuge eines Unfalls, bei dem eine
    Person getötet oder augenscheinlich schwer verletzt wurde. Müssen Sie 72 Stunden von jeder Arbeit freigestellt werden? **Antwort:** Ja, außer geschulte Kräfte stellen Ihre
    psychologische und medizinische Eignung fest; dann kann davon abgesehen werden (§ 21b Abs 3 EisbG). Die 72 Stunden laufen erst ab dem Zeitpunkt, ab dem Sie keine Aufgaben zum
    Unfall mehr haben. Notfallpsychologische Betreuung ist Ihnen jedenfalls anzubieten. -/
theorem frage_unfallzeuge :
    freistellung true true true false = .freistellen 72 ∧ freistellung true true true true = .absehenMoeglich ∧
    notfallpsychologieAnzubieten true true true = true ∧ freistellungEndeStunde 15 = 87 := by
  decide

end AustrianLawLean.Fragen.EisenbahnVorhaben
