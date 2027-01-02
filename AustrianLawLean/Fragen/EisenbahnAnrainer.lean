import AustrianLawLean.EisbG.Anrainer
import AustrianLawLean.EisbG.Vorarbeiten
import AustrianLawLean.EisbG.Bahnbereich

/-!
# Fragen: Wohnen an der Bahn, Bahnübergang und Vorarbeiten

Beispielfragen an die Module `EisbG.Anrainer`, `EisbG.Vorarbeiten` und `EisbG.Bahnbereich` (Eisenbahngesetz 1957, §§ 40a bis 50). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Die Frage ist jeweils eine Frage nach dem Gesetz, keine Entscheidung eines Einzelfalls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EisenbahnAnrainer

/-! ## Gartenhütte nahe am Gleis -/

open AustrianLawLean.EisbG.Anrainer in
/-- **Frage:** Darf ich in Österreich auf meinem Grund eine Gartenhütte acht Meter von der Mitte des äußersten Gleises einer Hauptbahn einfach bauen? **Antwort:** Nein.
    Bei Hauptbahnen dürfen bahnfremde Anlagen bis zu zwölf Meter von der Gleismitte nicht errichtet werden (§ 42 Abs 1 EisbG). Keine Bewilligung der Behörde ist nötig, wenn Sie sich mit dem
    Eisenbahnunternehmen einigen; sonst muss die Behörde eine Ausnahme bewilligen, wenn das Vorhaben mit den öffentlichen Verkehrsinteressen vereinbar ist (§ 42 Abs 3; VwGH Ro 2023/03/0036).
    Fragen Sie vor dem Bauen beim Eisenbahnunternehmen an. -/
theorem frage_gartenhuette :
    bauverbotAm .hauptbahn false true (.strecke 800) false = .verboten ∧ ausnahmeVomBauverbot .offen true = .nichtErforderlich ∧
    ausnahmeVomBauverbot .ja false = .zuErteilen := by
  decide

/-! ## Vermessung auf dem eigenen Grund -/

open AustrianLawLean.EisbG.Vorarbeiten in
/-- **Frage:** Darf die Bahn in Österreich auf meinem Grund für einen Bauentwurf vermessen, ohne eine Bewilligung zu haben, wenn sie mich am 8. März 2027 nachweislich für den 5. April 2027 verständigt hat?
    **Antwort:** Ja, wenn die Arbeiten zur Vorbereitung des Bauvorhabens erforderlich sind (§ 40a Abs 1 EisbG); vier Wochen Vorlauf sind eingehalten (§ 40a Abs 2). Widersprechen Sie, darf die Bahn
    erst weitermachen, wenn die Behörde auf Antrag eines Beteiligten entschieden hat (§ 40a Abs 3; VwGH Ra 2017/03/0069); bei Hauptbahnen ist das der Verkehrsminister, bei anderen Bahnen der Landeshauptmann (§ 12). Schäden durch die Arbeiten muss die Bahn Ihnen ersetzen.
    Halten Sie den Zustand Ihres Grundstücks vorher fest. -/
theorem frage_vermessung :
    verstaendigtRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ true = true ∧ betretenHeute .ja .ja (verstaendigtRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ true) = .zuDulden ∧
    behoerdeEntscheidetUeberZulaessigkeit true true = true ∧ schadenErsatzpflicht true true = true := by
  decide +kernel

/-! ## Baum am Bahndamm -/

open AustrianLawLean.EisbG.Anrainer in
/-- **Frage:** Muss ich in Österreich einen von selbst gewachsenen Baum auf meinem Grund selbst fällen, wenn er auf die Bahnstrecke nebenan zu stürzen droht und den Betrieb gefährdet? **Antwort:** Nein.
    Gefährdungen durch Naturereignisse wie natürlichen Pflanzenwuchs hat das Eisenbahnunternehmen zu beseitigen (§ 45 EisbG); Sie müssen das dulden und bekommen sonst einen Duldungsauftrag der Behörde.
    Die Beseitigung geht auf Kosten des Unternehmens (VwGH Ra 2022/03/0044); für Selbstgepflanztes gilt das nicht (VwGH 2004/03/0024). Ob Sie haften, wenn der Baum Schaden anrichtet, richtet sich nach § 1319b ABGB. Melden Sie die Gefahr sofort dem Eisenbahnunternehmen. -/
theorem frage_baum :
    naturgefahr true .ja .ja false false = .unternehmenBeseitigt ∧ naturgefahr true .ja .ja true true = .unternehmenBeseitigtUndDuldungsauftrag := by
  decide

/-! ## Abkürzung über die Gleise -/

open AustrianLawLean.EisbG.Bahnbereich in
/-- **Frage:** Darf ich in Österreich als Abkürzung zum Bahnhof abseits jedes Übergangs und ohne Erlaubniskarte quer über die Gleise gehen? **Antwort:** Nein.
    Eisenbahnanlagen dürfen Sie außerhalb der dafür bestimmten Stellen nur mit einer Erlaubniskarte oder als berechtigtes Organ betreten (§ 47 EisbG); im Verkehrsraum einer öffentlichen
    Straße gilt das nicht. Nehmen Sie den Übergang oder die Unterführung. -/
theorem frage_abkuerzung :
    betreten false false false false = false ∧ betreten false true false false = true := by
  decide

/-! ## Kamera am Bahnübergang -/

open AustrianLawLean.EisbG.Bahnbereich in
/-- **Frage:** Darf in Österreich ein Bild von mir gespeichert bleiben, wenn mich eine Kamera am Bahnübergang erfasst hat, obwohl ich korrekt gehalten habe? **Antwort:** Nein.
    Personen, die keine Verwaltungsübertretung begangen haben, sind ohne unnötigen Verzug so unkenntlich zu machen, dass man sie nicht mehr erkennen kann (§ 50 Abs 2 EisbG). Fotografieren darf die
    Behörde zur Feststellung eines Rotlichtverstoßes, zu schnellen Fahrens und des Missachtens von „Halt“ (§ 50 Abs 1). Bei Zweifeln wenden Sie sich an die Behörde, die die Anlage verwendet: die Bezirksverwaltungsbehörde, in manchen Städten die Landespolizeidirektion. -/
theorem frage_kamera :
    personendaten true false = .unkenntlichMachen ∧ kameraErlaubt .bezirksverwaltungsbehoerde false true true .rotlicht false false = true := by
  decide

end AustrianLawLean.Fragen.EisenbahnAnrainer
